package io.github.sw1313.homefilter

import app.morphe.patcher.extensions.InstructionExtensions.addInstruction
import app.morphe.patcher.extensions.InstructionExtensions.addInstructions
import app.morphe.patcher.extensions.InstructionExtensions.replaceInstruction
import app.morphe.patcher.patch.*
import app.morphe.patcher.util.proxy.mutableTypes.MutableMethod
import com.android.tools.smali.dexlib2.Opcode
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction
import com.android.tools.smali.dexlib2.iface.reference.MethodReference

private const val ROOT = "Lapp/morphe/extension/"
private const val SHARED = ROOT + "shared/patches/components/"
private const val YT = ROOT + "youtube/patches/components/"
private const val CONTROL = YT + "HomeControl;"
private const val FILTER = SHARED + "BufferPhraseFilter;"
private const val GROUP = SHARED + "StringFilterGroup;"
private const val CONTEXT = SHARED + "ContextInterface;"
private const val CARD = "card(Ljava/lang/Object;" + CONTEXT + "Ljava/lang/CharSequence;[B)Z"

private fun incompatible(detail: String): Nothing = throw PatchException(
    "HomeFilter requires the official Morphe YouTube patches in the same run. " +
    "Select the official defaults in Expert mode. Missing or incompatible: $detail"
)

private fun target(type: String, signature: String): MutableMethod {
    val host = mutableClassDefByOrNull(type) ?: incompatible(type)
    return host.methods.singleOrNull {
        it.name + "(" + it.parameterTypes.joinToString("") + ")" + it.returnType == signature
    } ?: incompatible(type + "->" + signature)
}

private fun installFilter() {
    val method = target(FILTER, "isFiltered(" + CONTEXT +
        "Ljava/lang/String;Ljava/lang/String;Ljava/lang/CharSequence;[B" +
        SHARED + "BufferAsciiStrings;" + GROUP + SHARED + "Filter\$FilterContentType;I)Z")
    val code = method.implementation ?: incompatible("isFiltered implementation")
    val index = code.instructions.indexOfFirst {
        val ref = (it as? ReferenceInstruction)?.reference as? MethodReference
        ref?.definingClass == FILTER && ref.name == "reparseIfNeeded"
    }
    // The host has already checked the path. Keep its original branch target
    // on the first instruction, and re-use p3 only after the path test.
    if (index < 1 || code.instructions[index - 1].opcode != Opcode.RETURN) {
        incompatible("isFiltered path guard")
    }
    method.replaceInstruction(index, "iget-object p3, p0, ${FILTER}->startsWithFilter:$GROUP")
    method.addInstructions(index + 1, """
        if-ne p7, p3, :resume
        iget-object p3, p0, ${FILTER}->exceptions:${ROOT}shared/StringTrieSearch;
        invoke-virtual {p3, p4}, ${ROOT}shared/StringTrieSearch;->matches(Ljava/lang/Object;)Z
        move-result p3
        if-nez p3, :resume
        invoke-static {p0, p1, p4, p5}, ${CONTROL}->$CARD
        move-result p3
        if-eqz p3, :resume
        return p3
        :resume
        invoke-virtual {p0}, ${FILTER}->reparseIfNeeded()V
    """.trimIndent())
}

val homeFilterPatch = patch(
    name = "HomeFilter",
    description = "Filter subscribed channels on Home. Requires the official Morphe YouTube patches. " +
        "首页订阅频道过滤，需同时选择官方 YouTube 补丁。",
    default = false
) {
    compatibleWith(Compatibility(
        packageName = "com.google.android.youtube",
        name = "YouTube",
        targets = listOf(AppTarget("21.35.448"), AppTarget(null, isExperimental = true))
    ))
    extendWith("extensions/sw1313-homefilter.mpe")
    // Sources can run in either order. Wait for Morphe to merge its extension.
    finalize {
        installFilter()
        target(ROOT + "youtube/settings/preference/KeywordContentStatsPreferenceCategory;", "buildRows()V")
            .addInstruction(0, "invoke-static {p0}, ${CONTROL}->attach(Landroid/preference/PreferenceGroup;)V")
        target(YT + "KeywordContentFilter;", "onElementLoaded([B)[B")
            .addInstruction(0, "invoke-static {p0}, ${CONTROL}->observeChannel([B)V")
        target(ROOT + "shared/innertube/utils/AuthUtils;", "setRequestHeaders(Ljava/lang/String;Ljava/util/Map;)V")
            .addInstruction(0, "invoke-static {p0}, ${CONTROL}->subscriptionEvent(Ljava/lang/String;)V")
    }
}
