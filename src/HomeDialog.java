package app.morphe.extension.youtube.patches.components;
import android.app.Activity;
import android.content.*;
import android.content.res.ColorStateList;
import android.preference.Preference;
import android.view.*;
import android.widget.*;
import android.text.TextUtils;
import app.morphe.extension.shared.innertube.utils.AuthUtils;
import app.morphe.extension.shared.ui.CustomDialog;
import app.morphe.extension.shared.ui.CustomDialog.Builder;
import app.morphe.extension.shared.ui.Dim;
import app.morphe.extension.shared.theme.ThemeUtils;
import java.util.*;

final class HomeDialog implements HomeSync.State {
 final Activity a;
 final Preference row;
 final Object account=AuthUtils.getAccountEpoch();
 final SharedPreferences prefs;
 final Map<String,String> names=new HashMap<>();
 final Set<String> chosen;
 final CustomDialog dialog;
 final TextView status,count,value;
 final Button manage,importButton;
 final SeekBar slider;
 final Switch follow;
 boolean synced;
 long last;
 volatile boolean alive=true;
 volatile int revision;
 boolean loading;
 static void open(Activity a,Map<String,String> csv,Preference row){
  if(a.isDestroyed()||a.isFinishing())return;
  try{new HomeDialog(a,csv,row);}
  catch(Exception|LinkageError e){Toast.makeText(a,"无法打开频道过滤设置（"+e.getClass().getSimpleName()+"）",Toast.LENGTH_LONG).show();}
 }
 static int readRate(SharedPreferences p){
  Object raw=p.getAll().get("rate");try{return Math.max(0,Math.min(100,Integer.parseInt(String.valueOf(raw))));}catch(NumberFormatException bad){return 0;}
 }
 static void label(Preference row){
  try{HomeControl.summary(row);}catch(RuntimeException|LinkageError e){row.setSummary("设置首页过滤概率和订阅频道");}
 }
 HomeDialog(Activity a,Map<String,String> csv,Preference row){
  this.a=a;this.row=row;prefs=HomeControl.store(a);
  revision=HomeControl.startUpdate();
  synced=csv==null&&prefs.getBoolean("synced",false);
  last=csv==null?prefs.getLong("lastSync",0):0;
  if(csv!=null)names.putAll(csv);
  else{
   for(Map.Entry<String,?> e:prefs.getAll().entrySet())if(e.getKey().startsWith("UC")&&e.getValue() instanceof String)names.put(e.getKey(),(String)e.getValue());
   if(!synced)names.putAll(SubscriptionChoices.snapshot(account));
  }
  chosen=new HashSet<>(prefs.getStringSet("chosen",Collections.emptySet()));
  boolean all=csv==null&&prefs.getBoolean("follow",false);
  HomeSync.reconcile(chosen,names.keySet(),all);
  LinearLayout body=new LinearLayout(a);body.setOrientation(LinearLayout.VERTICAL);
  follow=CustomDialog.createSwitch(a,"屏蔽全部已关注作者",all);
  body.addView(follow,-1,-2);
  count=CustomDialog.createSecondaryText(a,"",14);body.addView(count,-1,-2);
  LinearLayout line=new LinearLayout(a);line.setGravity(Gravity.CENTER_VERTICAL);
  line.setPadding(0,Dim.dp20,0,0);
  line.addView(CustomDialog.createText(a,"过滤概率",16),new LinearLayout.LayoutParams(0,-2,1));
  value=CustomDialog.createBoldText(a,"",16);line.addView(value);body.addView(line,-1,-2);
  slider=new SeekBar(a);slider.setMax(100);slider.setProgress(readRate(prefs));
  slider.setContentDescription("过滤概率");slider.setMinimumHeight(Dim.dp40);
  ColorStateList color=ColorStateList.valueOf(ThemeUtils.getDialogTextColor());
  slider.setThumbTintList(color);slider.setProgressTintList(color);
  slider.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener(){
   public void onProgressChanged(SeekBar b,int n,boolean user){value.setText(n+"%");}
   public void onStartTrackingTouch(SeekBar b){}public void onStopTrackingTouch(SeekBar b){}
  });
  body.addView(slider,-1,-2);
  follow.setOnClickListener(v->{
   chosen.clear();if(follow.isChecked()){chosen.addAll(names.keySet());enableRate();}render();
  });
  status=CustomDialog.createSecondaryText(a,"",14);status.setPadding(0,Dim.dp12,0,Dim.dp4);status.setMinLines(1);
  body.addView(status,-1,-2);
  manage=CustomDialog.createButton(a,"选择频道",this::choose);
  importButton=CustomDialog.createButton(a,"导入 CSV",this::pick);
  body.addView(CustomDialog.createButtonRow(a,manage,importButton));
  dialog=new CustomDialog.Builder(a).setTitle("首页订阅频道过滤").setCancelButton("取消",()->{}).setOkButton("保存",this::save).build();
  dialog.addScrollableContent(body);
  dialog.getDialog().setOnDismissListener(d->alive=false);
  loading=csv==null;
  status.setText(loading?"正在读取订阅频道…":"已导入 "+names.size()+" 个频道，保存后生效。");
  render();dialog.show();
  if(loading)new Thread(this::load,"HomeFilter-Subscriptions").start();
 }
 void enableRate(){if(slider.getProgress()==0)slider.setProgress(100);}
 void render(){
  value.setText(slider.getProgress()+"%");
  String selection=names.isEmpty()?"尚无可选频道":"已选 "+chosen.size()+" 个，共 "+names.size()+" 个";
  count.setText(follow.isChecked()?"自动跟随订阅和取消订阅":selection);
  manage.setText(follow.isChecked()?"查看频道":"选择频道");
  CustomDialog.setEnabled(manage,!loading&&!names.isEmpty());
  CustomDialog.setEnabled(importButton,!loading);
  CustomDialog.setEnabled(dialog.getOkButton(),!loading&&current());
 }
 boolean current(){return account==AuthUtils.getAccountEpoch()&&!AuthUtils.isIncognito();}
 public boolean active(){return alive&&current()&&revision==HomeControl.revision;}
 public void status(int page,int n){a.runOnUiThread(()->{if(active()&&loading)status.setText("正在读取第 "+page+" 页，已获取 "+n+" 个频道…");});}
 void load(){
  try{
   Map<String,String> result=HomeSync.sync(account,this);
   a.runOnUiThread(()->finish(result,null,Collections.emptyMap()));
  }catch(Exception|LinkageError e){
   String msg=e instanceof HomeSync.Failure?e.getMessage():e instanceof java.io.IOException?"网络请求失败，请检查连接后重试。":"读取订阅失败（"+e.getClass().getSimpleName()+"）。";
   Map<String,String> partial=e instanceof HomeSync.Failure?((HomeSync.Failure)e).partial:Collections.emptyMap();
   a.runOnUiThread(()->finish(null,msg,partial));
  }
 }
 void finish(Map<String,String> result,String err,Map<String,String> partial){
  if(!alive||a.isFinishing()||a.isDestroyed())return;
  loading=false;
  if(!active()){
   status.setText(current()?"订阅状态已更新，请重新打开设置。":"账号已切换，请重新打开设置。");
   render();CustomDialog.setEnabled(dialog.getOkButton(),false);return;
  }
  if(result!=null){
   SyncResult.commit(this,a,result,HomeControl.scope());
   names.clear();names.putAll(result);synced=true;last=System.currentTimeMillis();
   HomeSync.reconcile(chosen,names.keySet(),follow.isChecked());
   status.setText(names.isEmpty()?"当前账号暂无订阅频道。":"已同步 "+names.size()+" 个订阅频道");
   if(row!=null)label(row);
  }else{
   if(!partial.isEmpty()){
    names.putAll(partial);
    if(follow.isChecked())chosen.addAll(partial.keySet());
    status.setText(err+"\n已识别 "+partial.size()+" 个频道，旧名单已保留。保存后合并。");
   }else status.setText(err+(names.isEmpty()?"\n暂无名单，当前无法过滤。":"\n正在使用本地的 "+names.size()+" 个频道。"));
   last=0;
  }
  render();
 }
 void save(){
  if(!active()||loading){Toast.makeText(a,"状态已变化，请重新打开设置。",Toast.LENGTH_SHORT).show();return;}
  HomeControl.startUpdate();HomeControl.save(prefs,names,chosen,follow.isChecked(),slider.getProgress(),synced,last);
  if(row!=null)label(row);
  Toast.makeText(a,slider.getProgress()==0?"已关闭首页订阅频道过滤":names.isEmpty()&&!synced?"已保存，加载到频道后生效":"已保存，刷新首页后生效",Toast.LENGTH_SHORT).show();
 }
 void pick(){
  try{
   HomeControl.Picker picker=new HomeControl.Picker();picker.row=row;
   a.getFragmentManager().beginTransaction().add(picker,"MorpheHomeImport").commitNow();
   picker.startActivityForResult(new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE).setType("*/*"),710);
   dialog.dismiss();
  }catch(Exception e){Toast.makeText(a,"无法打开文件选择器",Toast.LENGTH_SHORT).show();}
 }
 void choose(){new Choices();}
 final class Choices extends BaseAdapter {
  final List<String> sorted=new ArrayList<>(names.keySet()),visible=new ArrayList<>();
  final Set<String> pending=new HashSet<>(chosen);
  boolean auto=follow.isChecked();
  final Button all,none;
  final TextView total=CustomDialog.createSecondaryText(a,"",14);
  String query="";
  Choices(){
   Collections.sort(sorted,(x,y)->names.get(x).compareToIgnoreCase(names.get(y)));
   CustomDialog d=new CustomDialog.Builder(a).setTitle("选择订阅频道").setCancelButton("取消",()->{}).setOkButton("确定",()->{
    if(!active())return;
    chosen.clear();chosen.addAll(pending);follow.setChecked(auto);if(!chosen.isEmpty())enableRate();render();
   }).build();
   all=CustomDialog.createButton(a,"全选",()->{pending.addAll(visible);if(query.isEmpty())auto=true;refresh();});
   none=CustomDialog.createButton(a,"全不选",()->{pending.removeAll(visible);auto=false;refresh();});
   EditText search=CustomDialog.createSearchBar(a,"搜索频道",s->{query=s.trim().toLowerCase(Locale.ROOT);filter();});
   d.addContent(search,new LinearLayout.LayoutParams(-1,-2));
   d.addContent(CustomDialog.createButtonRow(a,all,none));total.setPadding(0,Dim.dp12,0,Dim.dp4);d.addContent(total);
   ListView list=new ListView(a);list.setDivider(null);list.setAdapter(this);
   list.setOnItemClickListener((parent,v,pos,id)->{String channel=visible.get(pos);if(!pending.add(channel)){pending.remove(channel);auto=false;}refresh();});
   d.addContent(list,new LinearLayout.LayoutParams(-1,0,1));
   filter();d.show();
   Window w=d.getDialog().getWindow();
   if(w!=null){w.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE|WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN);
    w.setLayout(w.getAttributes().width,(int)(a.getResources().getDisplayMetrics().heightPixels*0.82f));}
  }
  void filter(){
   visible.clear();for(String id:sorted)if(query.isEmpty()||names.get(id).toLowerCase(Locale.ROOT).contains(query)||id.toLowerCase(Locale.ROOT).contains(query))visible.add(id);
   all.setText(query.isEmpty()?"全选":"选中结果");none.setText(query.isEmpty()?"全不选":"取消结果");
   CustomDialog.setEnabled(all,!visible.isEmpty());CustomDialog.setEnabled(none,!visible.isEmpty());refresh();
  }
  void refresh(){total.setText(visible.isEmpty()?"没有匹配的频道":"已选 "+pending.size()+" / "+names.size()+(auto?"  ·  跟随新增订阅":""));notifyDataSetChanged();}
  public int getCount(){return visible.size();}
  public String getItem(int p){return visible.get(p);}
  public long getItemId(int p){return p;}
  public View getView(int p,View recycled,ViewGroup parent){
   CheckBox b=recycled instanceof CheckBox?(CheckBox)recycled:CustomDialog.createCheckBox(a,"",false);
   b.setClickable(false);b.setFocusable(false);b.setMinHeight(Dim.dp48);b.setMaxLines(2);b.setEllipsize(TextUtils.TruncateAt.END);
   String id=getItem(p);b.setText(names.get(id));b.setChecked(pending.contains(id));return b;
  }
 }
}
