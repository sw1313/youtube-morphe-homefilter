package app.morphe.extension.youtube.patches.components;
import static org.junit.Assert.*;
import org.junit.Test;
import java.util.*;

public class ParserTest {
 static String A="UC"+"A".repeat(22),B="UC"+"B".repeat(22),C="UC"+"C".repeat(22);
 static String page(String... ids){
  List<String> rows=new ArrayList<>();
  for(String s:ids)rows.add("{\"channelRenderer\":{\"channelId\":\""+s+"\",\"title\":{\"simpleText\":\"Name"+s.charAt(2)+"\"}}}");
  return "{\"contents\":["+String.join(",",rows)+"]}";
 }
 static HomeSync.State state=new HomeSync.State(){public boolean active(){return true;}public void status(int p,int n){}};
 static String continuation(String key){return "{\"continuationItemRenderer\":{\"continuationEndpoint\":{\"continuationCommand\":{\"token\":\""+key+"\"}}}}";}
 @Test public void pagination()throws Exception{
  String first=page(A).replace("]}",",{\"continuationItemRenderer\":{\"continuationEndpoint\":{\"continuationCommand\":{\"token\":\"next\"}}}}]}");
  String second="{\"onResponseReceivedActions\":[{\"appendContinuationItemsAction\":{\"continuationItems\":[{\"compactChannelRenderer\":{\"channelId\":\""+B+"\"}}]}}]}";
  assertEquals(Set.of(A,B),HomeSync.pages(token->new org.json.JSONObject(token==null?first:second),state).keySet());
  for(String bad:new String[]{first,"{}","{\"contents\":[{\"channelRenderer\":{}}]}","{\"error\":{}}","{\"contents\":[{\"futureRenderer\":{}}]}"}){
   try{HomeSync.pages(token->new org.json.JSONObject(token==null?first:bad),state);fail(bad);}catch(HomeSync.Failure expected){}
  }
  System.out.println("PASS pagination, duplicate token, incomplete response, server error, unknown format");
 }
 @Test public void emptyAfterLastUnsubscribe()throws Exception{
  assertTrue(HomeSync.pages(t->new org.json.JSONObject(page()),state).isEmpty());
  String empty="{\"contents\":{\"singleColumnBrowseResultsRenderer\":{\"tabs\":[{\"tabRenderer\":{\"selected\":true,\"endpoint\":{\"browseEndpoint\":{\"browseId\":\"FEchannels\"}},\"content\":{\"sectionListRenderer\":{\"contents\":[]}}}}]}}}";
  assertTrue(HomeSync.pages(t->new org.json.JSONObject(empty),state).isEmpty());
  System.out.println("PASS explicit empty result");
 }
 @Test public void invalidEmpty()throws Exception{
  for(String bad:new String[]{"{}","{\"contents\":[],\"alerts\":[{}]}","{\"contents\":[],\"continuation\":\"Y\"}","{\"contents\":[{\"backgroundPromoRenderer\":{}}]}","{\"contents\":{\"singleColumnBrowseResultsRenderer\":{\"tabs\":[]}}}"}){
   try{HomeSync.pages(t->new org.json.JSONObject(bad),state);fail(bad);}catch(HomeSync.Failure expected){}
  }
  System.out.println("PASS reject ambiguous empties");
 }
 @Test public void mixedPages() throws Exception{
  String nested="{\"compactChannelModel\":{\"data\":{\"name\":\"Alpha\",\"rendererContext\":{\"customInner\":{\"onTap\":{\"innertubeCommand\":{\"browseEndpoint\":{\"browseId\":\""+A+"\"}}}}}}}}";
  String first="{\"contents\":{\"singleColumnBrowseResultsRenderer\":{\"tabs\":[{\"tabRenderer\":{\"selected\":false,\"content\":"+continuation("other")+"}},{\"tabRenderer\":{\"selected\":true,\"content\":{\"contents\":["+nested+","+continuation("one")+","+continuation("two")+",{\"sortMenu\":"+continuation("sort")+"},{\"videoRenderer\":{\"channelRenderer\":{\"channelId\":\""+C+"\"}}}]}}}]}}}";
  List<String> calls=new ArrayList<>();
  Map<String,String> result=HomeSync.pages(t->{calls.add(t);return new org.json.JSONObject(t==null?first:t.equals("one")?page(B):page(C));},state);
  assertEquals(Arrays.asList(null,"one","two"),calls);assertEquals(Set.of(A,B,C),result.keySet());assertEquals("Alpha",result.get(A));
  System.out.println("PASS selected tab, nested channel, parallel continuations, menu excluded");
 }
 @Test public void ambiguousChannel()throws Exception{
  String conflict="{\"contents\":[{\"channelListItemRenderer\":{\"channelId\":\""+A+"\",\"endpoint\":{\"browseId\":\""+B+"\"}}}]}";
  try{HomeSync.pages(t->new org.json.JSONObject(conflict),state);fail();}catch(HomeSync.Failure e){assertTrue(e.getMessage().contains("channelListItemRenderer"));}
 }
 @Test public void androidChannelList() throws Exception {
  org.json.JSONArray rows=new org.json.JSONArray();
  for(int i=0;i<8;i++){
   String id=String.format(Locale.ROOT,"UC%022d",i);
   String browse="{\"browseEndpoint\":{\"browseId\":\""+id+"\"}}";
   if(i>=5)browse="{\"commandExecutorCommand\":{\"commands\":[{}, "+browse+"]}}";
   String data="{\"channelName\":{\"content\":\"Sample "+i+"\"},\"command\":{\"innertubeCommand\":"+browse+"},\"subscribeButtonViewModel\":{\"channelId\":\""+C+"\"}}";
   String model="{\"subscriptionsChannelPageListItemModel\":{\"channelListItemData\":"+data+"}}";
   rows.put(new org.json.JSONObject("{\"elementRenderer\":{\"newElement\":{\"type\":{\"componentType\":{\"model\":"+model+"}}}}}"));
  }
  String reload="{\"reloadContinuationData\":{\"continuation\":\"refresh\"}}";
  String shelf="{\"shelfRenderer\":{\"content\":{\"verticalListRenderer\":{\"items\":"+rows+"}}}}";
  String sections="{\"sectionListRenderer\":{\"contents\":["+shelf+"],\"continuations\":["+reload+"],\"header\":{\"chipBarModel\":{\"sortOptions\":["+reload+"]}}}}";
  String first="{\"contents\":{\"singleColumnBrowseResultsRenderer\":{\"tabs\":[{\"tabRenderer\":{\"selected\":true,\"content\":"+sections+"}}]}}}";
  Map<String,String> found=HomeSync.pages(t->{assertNull(t);return new org.json.JSONObject(first);},state);
  assertEquals(8,found.size());assertFalse(found.containsKey(C));
  for(int i=0;i<8;i++)assertEquals("Sample "+i,found.get(String.format(Locale.ROOT,"UC%022d",i)));
  System.out.println("PASS Android direct + executor, names, menus and reload markers");
 }
 @Test public void partialListNeverReplacesCache() throws Exception {
  String partial = page(A).replace("]}", ",{\"channelRenderer\":{}}]}");
  try {
   HomeSync.pages(t -> new org.json.JSONObject(partial), state);
   fail("Incomplete response must not be accepted as a full list");
  } catch (HomeSync.Failure e) {
   assertEquals(Set.of(A), e.partial.keySet());
  }
 }
 @Test public void reconcileFollowsOnlyWhenEnabled() {
  Set<String> chosen = new HashSet<>(Set.of(A, B));
  HomeSync.reconcile(chosen, Set.of(B, C), false);
  assertEquals(Set.of(B), chosen);
  HomeSync.reconcile(chosen, Set.of(B, C), true);
  assertEquals(Set.of(B, C), chosen);
 }
}
