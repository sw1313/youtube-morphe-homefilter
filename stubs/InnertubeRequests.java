package app.morphe.extension.youtube.patches.utils.requests;
import java.util.*;
import java.net.HttpURLConnection;
import app.morphe.extension.shared.requests.Route.CompiledRoute;
import org.json.*;
public class InnertubeRequests {
 public static native HttpURLConnection getAndroidConnection(CompiledRoute route,String ua,String version,int timeout,Map map)throws Exception;
 public static native JSONObject send(HttpURLConnection conn,byte[] body,String tag)throws Exception;
}
