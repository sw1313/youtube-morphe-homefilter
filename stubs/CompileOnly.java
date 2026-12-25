package app.morphe.extension.youtube.patches.components;
import android.app.*;
import android.content.*;
import android.preference.Preference;
import java.util.*;
class HomeControl {
 static volatile int revision;
 static native int startUpdate(); static native String scope();
 static native SharedPreferences store(Context c);
 static native void save(SharedPreferences prefs,Map m,Set s,boolean f,int i,boolean b,long t);
 static native void summary(Preference p);
 static class Picker extends Fragment { Preference row; }
}
class SubscriptionChoices {static native Map<String,String> snapshot(Object o);}
