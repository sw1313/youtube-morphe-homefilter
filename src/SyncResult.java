package app.morphe.extension.youtube.patches.components;
import android.content.*;
import java.util.*;
import org.json.*;
import app.morphe.extension.shared.innertube.utils.AuthUtils;

final class SyncResult {
    // Only an unambiguous first page can clear an existing list.
    static boolean empty(JSONObject response, int page, Set<String> tokens) {
        if (page != 1 || !tokens.isEmpty() || response.has("alerts") || response.has("error")
                || response.has("continuationContents") || response.has("onResponseReceivedActions")
                || response.has("onResponseReceivedEndpoints") || response.has("onResponseReceivedCommands")
                || response.has("continuations") || response.has("continuation")) return false;
        JSONArray rows = response.optJSONArray("contents");
        if (rows != null) return rows.length() == 0;
        JSONObject contents = response.optJSONObject("contents");
        if (contents == null) return false;
        JSONObject browse = contents.optJSONObject("singleColumnBrowseResultsRenderer");
        if (browse == null) return false;
        JSONArray tabs = browse.optJSONArray("tabs");
        if (tabs == null) return false;
        for (int i=0; i<tabs.length(); i++) {
            JSONObject holder=tabs.optJSONObject(i);
            JSONObject tab=holder==null?null:holder.optJSONObject("tabRenderer");
            if (tab==null || !tab.optBoolean("selected",false)) continue;
            JSONObject ep=tab.optJSONObject("endpoint");
            JSONObject target=ep==null?null:ep.optJSONObject("browseEndpoint");
            if (target==null || !"FEchannels".equals(target.optString("browseId"))) return false;
            JSONObject body=tab.optJSONObject("content");
            JSONObject list=body==null?null:body.optJSONObject("sectionListRenderer");
            if (list==null || list.has("continuations") || list.has("continuation")) return false;
            JSONArray sections=list.optJSONArray("contents");
            return sections!=null && sections.length()==0;
        }
        return false;
    }

    // Use only persisted choices. Toggling or moving a slider is still a draft until Save.
    static void commit(HomeSync.State state, Context context, Map<String,String> channels, String name) {
        synchronized (HomeControl.class) {
            if (!state.active() || name==null || AuthUtils.isIncognito() || AuthUtils.isNotLoggedIn()) return;
            SharedPreferences prefs=context.getSharedPreferences(name,Context.MODE_PRIVATE);
            boolean follow=prefs.getBoolean("follow",false);
            int rate=HomeDialog.readRate(prefs);
            Set<String> chosen=new HashSet<>(prefs.getStringSet("chosen",Collections.emptySet()));
            HomeSync.reconcile(chosen,channels.keySet(),follow);
            if (state.active()) HomeControl.save(prefs,channels,chosen,follow,rate,true,System.currentTimeMillis());
        }
    }
}
