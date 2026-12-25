.class public final synthetic Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;IILandroid/content/SharedPreferences;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;->f$0:Ljava/lang/Object;

    iput p2, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;->f$1:I

    iput p3, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;->f$2:I

    iput-object p4, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;->f$3:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;->f$0:Ljava/lang/Object;

    iget v1, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;->f$1:I

    iget v2, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;->f$2:I

    iget-object v3, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;->f$3:Landroid/content/SharedPreferences;

    invoke-static {v0, v1, v2, v3}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->lambda$3(Ljava/lang/Object;IILandroid/content/SharedPreferences;)V

    return-void
.end method
