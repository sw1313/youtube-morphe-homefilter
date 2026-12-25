.class public final synthetic Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;Landroid/app/Activity;Landroid/content/Intent;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda0;->f$0:Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;

    iput-object p2, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda0;->f$2:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda0;->f$0:Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;

    iget-object v1, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda0;->f$2:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;->lambda$0$app-morphe-extension-youtube-patches-components-HomeControl$Picker(Landroid/app/Activity;Landroid/content/Intent;)V

    return-void
.end method
