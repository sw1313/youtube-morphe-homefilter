package app.morphe.extension.shared.innertube.utils;
import java.util.Map;
public class AuthUtils {
    public static native Object getAccountEpoch();
    public static native boolean isIncognito();
    public static native boolean isNotLoggedIn();
    public static native Map<String, String> getRequestHeader();
}
