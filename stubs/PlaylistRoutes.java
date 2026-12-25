package app.morphe.extension.youtube.patches.utils.requests;
import app.morphe.extension.shared.requests.Route.CompiledRoute;
public class PlaylistRoutes {
 public static CompiledRoute BROWSE_PLAYLIST;
 public static native byte[] browsePlaylistBody(String s);
 public static native byte[] browseContinuationBody(String s);
 public static native String getUserAgent();
}
