package app.morphe.extension.shared.ui;

import android.app.Dialog;
import android.content.Context;
import android.view.View;
import android.widget.*;
import java.util.function.Consumer;

// Signatures only. Morphe supplies the implementation at runtime.
public class CustomDialog {
    public static class Builder {
        public Builder(Context context) {}
        public native Builder setTitle(CharSequence title);
        public native Builder setCancelButton(CharSequence label, Runnable click);
        public native Builder setOkButton(CharSequence label, Runnable click);
        public native CustomDialog build();
    }
    public static native TextView createBoldText(Context c, CharSequence text, float size);
    public static native TextView createSecondaryText(Context c, CharSequence text, float size);
    public static native TextView createText(Context c, CharSequence text, float size);
    public static native Button createButton(Context c, CharSequence title, Runnable click);
    public static native LinearLayout createButtonRow(Context c, Button... buttons);
    public static native CheckBox createCheckBox(Context c, CharSequence title, boolean checked);
    public static native Switch createSwitch(Context c, CharSequence title, boolean checked);
    public static native EditText createSearchBar(Context c, String hint, Consumer<String> onChange);
    public static native void setEnabled(View view, boolean enabled);
    public native void addContent(View view);
    public native void addContent(View view, LinearLayout.LayoutParams params);
    public native void addScrollableContent(View view);
    public native Dialog getDialog();
    public native Button getOkButton();
    public native void show();
    public native void dismiss();
}
