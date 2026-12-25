.class public final Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;
.super Landroid/app/Fragment;
.source "HomeControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/morphe/extension/youtube/patches/components/HomeControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Picker"
.end annotation


# instance fields
.field row:Landroid/preference/Preference;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 376
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic lambda$2(Landroid/app/Activity;)V
    .registers 3

    .line 389
    const-string v0, "\u8bf7\u9009 Takeout \u7684 subscriptions.csv"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method synthetic lambda$0$app-morphe-extension-youtube-patches-components-HomeControl$Picker(Landroid/app/Activity;Landroid/content/Intent;)V
    .registers 7

    .line 384
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_43

    .line 385
    :try_start_d
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_33

    .line 386
    :try_start_19
    invoke-static {v1}, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->read(Ljava/io/BufferedReader;)Ljava/util/Map;

    move-result-object v2

    .line 387
    new-instance v3, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1, v2}, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda1;-><init>(Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;Landroid/app/Activity;Ljava/util/Map;)V

    invoke-virtual {p1, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_25
    .catchall {:try_start_19 .. :try_end_25} :catchall_2e

    .line 388
    :try_start_25
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_33

    if-eqz p2, :cond_56

    :try_start_2a
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_43

    goto :goto_56

    :catchall_2e
    move-exception v0

    :try_start_2f
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    throw v0
    :try_end_33
    .catchall {:try_start_2f .. :try_end_33} :catchall_33

    :catchall_33
    move-exception v1

    if-nez v0, :cond_38

    move-object v0, v1

    goto :goto_3d

    :cond_38
    if-eq v0, v1, :cond_3d

    :try_start_3a
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3d
    :goto_3d
    if-eqz p2, :cond_42

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    :cond_42
    throw v0
    :try_end_43
    .catchall {:try_start_3a .. :try_end_43} :catchall_43

    :catchall_43
    move-exception p2

    if-eqz v0, :cond_4c

    if-eq v0, p2, :cond_4b

    :try_start_48
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4b
    move-object p2, v0

    :cond_4c
    throw p2
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_4d} :catch_4d

    :catch_4d
    move-exception p2

    .line 389
    new-instance p2, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda2;

    invoke-direct {p2, p1}, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 391
    :cond_56
    :goto_56
    return-void
.end method

.method synthetic lambda$1$app-morphe-extension-youtube-patches-components-HomeControl$Picker(Landroid/app/Activity;Ljava/util/Map;)V
    .registers 4

    .line 387
    iget-object v0, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;->row:Landroid/preference/Preference;

    invoke-static {p1, p2, v0}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->open(Landroid/app/Activity;Ljava/util/Map;Landroid/preference/Preference;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    .line 378
    invoke-super {p0, p1, p2, p3}, Landroid/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 379
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 380
    if-eqz v0, :cond_38

    const/16 v1, 0x2c6

    if-eq p1, v1, :cond_e

    goto :goto_38

    .line 381
    :cond_e
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 382
    const/4 p1, -0x1

    if-ne p2, p1, :cond_37

    if-eqz p3, :cond_37

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_29

    goto :goto_37

    .line 383
    :cond_29
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, v0, p3}, Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker$$ExternalSyntheticLambda0;-><init>(Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;Landroid/app/Activity;Landroid/content/Intent;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 391
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 392
    return-void

    .line 382
    :cond_37
    :goto_37
    return-void

    .line 380
    :cond_38
    :goto_38
    return-void
.end method
