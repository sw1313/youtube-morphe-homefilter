package app.morphe.extension.youtube.patches.components;
import app.morphe.extension.shared.Utils;
import app.morphe.extension.shared.innertube.utils.AuthUtils;
import app.morphe.extension.youtube.patches.utils.requests.*;
import java.util.*;
import java.util.regex.*;
import java.net.HttpURLConnection;
import java.nio.charset.StandardCharsets;
import org.json.*;

final class HomeSync {
 interface Request {JSONObject fetch(String token) throws Exception;}
 interface State {boolean active();void status(int page,int count);}
 static final class Failure extends Exception {
  final Map<String,String> partial;
  Failure(String message){this(message,Collections.emptyMap());}
  Failure(String message,Map<String,String> found){super(message);partial=found;}
 }
 static void reconcile(Set<String> selected,Set<String> ids,boolean all){
  selected.retainAll(ids);if(all)selected.addAll(ids);
 }
 static void check(Object account)throws Failure{
  if(AuthUtils.isIncognito()||AuthUtils.getAccountEpoch()!=account)throw new Failure("账号状态已变化，请重新打开设置。");
  if(AuthUtils.isNotLoggedIn())throw new Failure("尚未识别登录状态，请刷新 YouTube 首页后重试。");
 }
 static Map<String,String> sync(Object account,State state)throws Exception{
  check(account);
  final String version=Utils.getAppVersionName();
  return pages(token->{
   check(account);
   JSONObject body=new JSONObject(new String(token==null?PlaylistRoutes.browsePlaylistBody(""):PlaylistRoutes.browseContinuationBody(token),StandardCharsets.UTF_8));
   if(token==null)body.put("browseId","FEchannels");
   JSONObject client=body.getJSONObject("context").getJSONObject("client");
   String old=client.getString("clientVersion");
   String current=version==null||version.isEmpty()||"Unknown".equals(version)?old:version;
   client.put("clientVersion",current);
   String ua=PlaylistRoutes.getUserAgent().replace("/"+old+" ","/"+current+" ");
   Map<String,String> headers=AuthUtils.getRequestHeader();
   check(account);
   HttpURLConnection connection=InnertubeRequests.getAndroidConnection(PlaylistRoutes.BROWSE_PLAYLIST,ua,current,12000,headers);
   try{
    JSONObject result=InnertubeRequests.send(connection,body.toString().getBytes(StandardCharsets.UTF_8),"HomeFilter subscriptions");
    check(account);
    if(result==null)throw new Failure("YouTube 未返回订阅数据，请刷新首页后重试。");
    return result;
   }finally{connection.disconnect();}
  },state);
 }
 private static final Pattern ID=Pattern.compile("UC[A-Za-z0-9_-]{22}");
 private static final Pattern CHANNEL_PATH=Pattern.compile("(?:^|/)channel/(UC[A-Za-z0-9_-]{22})(?:[/?#]|$)");
 private static final Set<String> ROWS=new HashSet<>(Arrays.asList(
 "subscriptionsChannelPageListItemModel","channelRenderer","compactChannelRenderer","gridChannelRenderer","channelWithContextRenderer",
 "channelListItemRenderer","channelListItemWithContextRenderer","channelListItemViewModel","channelListItemModel",
 "channelListItem","channelViewModel","compactChannelModel","compactChannelViewModel","channelModel",
 "channelLockupViewModel","subscriptionChannelRenderer","subscriptionChannelViewModel","subscriptionChannelListItemRenderer"));
 static final class Page {
  final LinkedHashMap<String,String> channels=new LinkedHashMap<>();
  final Set<String> tokens=new LinkedHashSet<>();
  String invalid;boolean missingToken;
 }
 static Map<String,String> pages(Request request,State state)throws Exception{
  Map<String,String> all=new LinkedHashMap<>();
  Set<String> seen=new HashSet<>();
  ArrayDeque<String> queue=new ArrayDeque<>();
  String issue=null;
  for(int page=1;page<=250;page++){
   if(!state.active())throw new Failure("同步已取消。");
   state.status(page,all.size());
   String token=queue.poll();
   JSONObject response=request.fetch(token);
   if(!state.active())throw new Failure("同步已取消。");
   if(response==null||response.has("error"))throw new Failure("YouTube 返回了错误，未替换原名单。");
   Page p=new Page();
   for(String root:new String[]{"contents","continuationContents","onResponseReceivedActions","onResponseReceivedEndpoints","onResponseReceivedCommands"})
    scan(response.opt(root),p,0,false);
   if(p.invalid!=null&&issue==null)issue="第 "+page+" 页有未识别的频道（"+p.invalid+"）。";
   if(p.missingToken&&issue==null)issue="第 "+page+" 页缺少续页标记。";
   if(p.channels.isEmpty()&&issue==null){
    if(SyncResult.empty(response,page,p.tokens))return all;
    throw new Failure("第 "+page+" 页没有可确认的频道，已保留原名单。");
   }
   all.putAll(p.channels);
   for(String next:p.tokens){
    if(!seen.add(next)){if(queue.contains(next))continue;throw new Failure("第 "+page+" 页重复分页，已保留原名单。");}
    queue.add(next);
   }
   if(queue.isEmpty()){
    if(issue!=null)throw new Failure(issue,all);
    return all;
   }
  }
  throw new Failure("订阅分页超过上限，已保留原名单。");
 }
 static String text(Object o){
  if(o instanceof String)return ((String)o).trim();
  if(!(o instanceof JSONObject))return "";
  JSONObject j=(JSONObject)o;
  for(String k:new String[]{"simpleText","content","text"})if(j.opt(k) instanceof String)return j.optString(k).trim();
  JSONArray runs=j.optJSONArray("runs");StringBuilder b=new StringBuilder();
  if(runs!=null)for(int i=0;i<runs.length();i++)b.append(text(runs.opt(i)));
  return b.toString().trim();
 }
 static boolean skip(String k){
  return k.equals("menu")||k.equals("header")||k.equals("trackingParams")||k.equals("clickTrackingParams")||
    k.equals("chipCloudRenderer")||k.equals("sortFilterSubMenuRenderer")||k.equals("feedFilterChipBarRenderer")||
    k.equals("shelfHeaderRenderer")||k.equals("adSlotRenderer")||k.equals("backgroundPromoRenderer")||
    k.equals("sortFilterButton")||k.equals("filterBar")||k.equals("chips")||k.equals("topbar")||
    k.equals("videoRenderer")||k.equals("videoWithContextRenderer")||k.equals("compactVideoRenderer")||
    k.equals("playlistRenderer")||k.equals("reelItemRenderer")||k.equals("shortsLockupViewModel");
 }
 // Search only inside one channel card. Never infer subscriptions from arbitrary page IDs.
 static void collect(Object value,Set<String> out,int level){
  if(level>28||out.size()>1)return;
  if(value instanceof JSONArray){
   JSONArray array=(JSONArray)value;
   for(int i=0;i<array.length();i++)collect(array.opt(i),out,level+1);
  }else if(value instanceof JSONObject){
   JSONObject row=(JSONObject)value;
   Iterator<String> it=row.keys();while(it.hasNext()){
    String key=it.next();if(skip(key)||key.equals("thumbnail")||key.equals("thumbnails"))continue;
    Object v=row.opt(key);
    if(v instanceof String){
     String id=(String)v;
     if((key.equals("browseId")||key.equals("channelId")||key.equals("externalId")||key.equals("contentId")||key.equals("id")||key.equals("externalChannelId")||key.equals("channelExternalId"))&&ID.matcher(id).matches())out.add(id);
     if(key.equals("url")||key.equals("canonicalBaseUrl")){Matcher m=CHANNEL_PATH.matcher(id);if(m.find())out.add(m.group(1));}
    }else if(key.equals("channelIds")&&v instanceof JSONArray){
     JSONArray ids=(JSONArray)v;for(int i=0;i<ids.length();i++)if(ID.matcher(ids.optString(i)).matches())out.add(ids.optString(i));
    }else collect(v,out,level+1);
   }
  }
 }
 static void channel(JSONObject raw,String type,Page p){
  if(raw==null){p.invalid=type;return;}
  boolean mobile=type.equals("subscriptionsChannelPageListItemModel");
  JSONObject data=raw.optJSONObject(mobile?"channelListItemData":"data");
  if(mobile&&data==null){p.invalid=type;return;}
  if(data==null)data=raw;
  if(!data.optBoolean("subscribed",true))return;
  Set<String> ids=new LinkedHashSet<>();
  // The row command can contain a direct browse endpoint or a command executor.
  // Keep the button menus and notification options out of channel identity.
  collect(mobile?data.opt("command"):raw,ids,0);
  if(ids.size()!=1){p.invalid=type;return;}
  String id=ids.iterator().next(),name="";
  for(JSONObject item:new JSONObject[]{data,raw,data.optJSONObject("metadata"),data.optJSONObject("channel"),data.optJSONObject("channelInfo")}){
   if(item==null)continue;
   for(String key:new String[]{"title","channelName","name","displayName","channelTitle","headline","text","handle","primaryText"}){
    name=text(item.opt(key));if(!name.isEmpty())break;
   }
   if(!name.isEmpty())break;
  }
  if(name.isEmpty())p.channels.putIfAbsent(id,id);else p.channels.put(id,name);
 }
 static void scan(Object value,Page p,int depth,boolean paging)throws Failure{
  if(depth>70)throw new Failure("订阅列表嵌套过深，已保留原名单。");
  if(value instanceof JSONArray){JSONArray a=(JSONArray)value;for(int i=0;i<a.length();i++)scan(a.opt(i),p,depth+1,paging);return;}
  if(!(value instanceof JSONObject))return;
  JSONObject j=(JSONObject)value;
  JSONArray tabs=j.optJSONArray("tabs");
  if(tabs!=null)for(int i=0;i<tabs.length();i++){
   JSONObject w=tabs.optJSONObject(i),tab=w==null?null:w.optJSONObject("tabRenderer");
   if(tab!=null&&tab.optBoolean("selected",false)&&tab.has("content")){scan(tab.opt("content"),p,depth+1,false);return;}
  }
  Iterator<String> keys=j.keys();while(keys.hasNext()){
   String k=keys.next();if(skip(k))continue;
   Object obj=j.opt(k);JSONObject child=j.optJSONObject(k);
   if(ROWS.contains(k)){channel(child,k,p);continue;}
   if(k.equals("lockupViewModel")){
    if(child!=null&&child.optString("contentType").endsWith("CHANNEL"))channel(child,k,p);
    continue;
   }
   if(k.equals("continuationItemRenderer")){
    Page more=new Page();scan(obj,more,depth+1,true);
    if(more.tokens.isEmpty()||more.missingToken)p.missingToken=true;
    p.tokens.addAll(more.tokens);continue;
   }
   // Reload and sorting actions restart the list. They are not additional pages.
   if(k.equals("reloadContinuationData")||k.equals("chipBarModel"))continue;
   if(k.equals("nextContinuationData")||k.equals("continuationCommand")){
    String t=child==null?"":child.optString("token",child.optString("continuation",""));
    if(!t.isEmpty())p.tokens.add(t);else p.missingToken=true;
    continue;
   }
   if(!paging&&(k.equals("navigationEndpoint")||k.equals("onTap")||k.equals("commandContext")||k.equals("buttonRenderer")||k.equals("serviceEndpoint")||k.equals("sortMenu")))continue;
   scan(obj,p,depth+1,paging);
  }
 }
}
