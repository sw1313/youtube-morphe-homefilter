.class public final Lapp/morphe/extension/youtube/patches/components/HomeControl;
.super Ljava/lang/Object;
.source "HomeControl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/morphe/extension/youtube/patches/components/HomeControl$Events;,
        Lapp/morphe/extension/youtube/patches/components/HomeControl$Picker;
    }
.end annotation


# static fields
.field private static final PERIOD:J = 0x1499700L

.field private static final RETRY:J = 0x927c0L

.field private static final changes:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final hidden:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static volatile nextUpdate:J

.field private static volatile owner:Ljava/lang/Object;

.field private static volatile prefsName:Ljava/lang/String;

.field private static volatile rate:I

.field static volatile revision:I

.field private static volatile sample:Lapp/morphe/extension/youtube/patches/components/HomeSampler;


# direct methods
.method static bridge synthetic -$$Nest$sfgetchanges()Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    sget-object v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->changes:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetrevision()I
    .registers 1

    sget v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->revision:I

    return v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 28
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->changes:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 81
    const/4 v0, -0x1

    sput v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I

    .line 82
    const-string v0, ""

    invoke-static {v0}, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->get(Ljava/lang/String;)Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    move-result-object v0

    sput-object v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->sample:Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    .line 83
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->hidden:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/preference/PreferenceGroup;)V
    .registers 3

    .line 201
    :try_start_0
    new-instance v0, Landroid/preference/Preference;

    invoke-virtual {p0}, Landroid/preference/PreferenceGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 202
    const-string v1, "\u9996\u9875\u8ba2\u9605\u9891\u9053\u8fc7\u6ee4"

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 203
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setPersistent(Z)V

    .line 204
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSelectable(Z)V

    .line 205
    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setEnabled(Z)V

    .line 206
    const/16 v1, -0x32

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOrder(I)V

    const-string v1, "morphe_home_subscription_filter"
    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setKey(Ljava/lang/String;)V
    .line 207
    invoke-static {v0}, Lapp/morphe/extension/youtube/patches/components/HomeDialog;->label(Landroid/preference/Preference;)V

    .line 208
    new-instance v1, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda20;

    invoke-direct {v1}, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda20;-><init>()V

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 214
    invoke-virtual {p0, v0}, Landroid/preference/PreferenceGroup;->addPreference(Landroid/preference/Preference;)Z
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2c} :catch_2d
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_2c} :catch_2d

    goto :goto_2e

    .line 215
    :catch_2d
    move-exception p0

    :goto_2e
    nop

    .line 216
    return-void
.end method

.method private static declared-synchronized auto(I)V
    .registers 8

    const-class v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;

    monitor-enter v0

    .line 104
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 105
    sget-wide v3, Lapp/morphe/extension/youtube/patches/components/HomeControl;->nextUpdate:J

    cmp-long v3, v1, v3

    if-ltz v3, :cond_53

    sget v3, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I

    if-lez v3, :cond_53

    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->isIncognito()Z

    move-result v3

    if-eqz v3, :cond_18

    goto :goto_53

    .line 106
    :cond_18
    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->isNotLoggedIn()Z

    move-result v3

    if-eqz v3, :cond_26

    const-wide/32 v3, 0xea60

    add-long/2addr v1, v3

    sput-wide v1, Lapp/morphe/extension/youtube/patches/components/HomeControl;->nextUpdate:J
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_55

    monitor-exit v0

    return-void

    .line 107
    :cond_26
    :try_start_26
    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->getAccountEpoch()Ljava/lang/Object;

    move-result-object v3

    .line 108
    sget-object v4, Lapp/morphe/extension/youtube/patches/components/HomeControl;->owner:Ljava/lang/Object;
    :try_end_2c
    .catchall {:try_start_26 .. :try_end_2c} :catchall_55

    if-eq v3, v4, :cond_30

    monitor-exit v0

    return-void

    .line 109
    :cond_30
    :try_start_30
    invoke-static {}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->startUpdate()I

    move-result v4

    .line 110
    const-wide/32 v5, 0x927c0

    add-long/2addr v1, v5

    sput-wide v1, Lapp/morphe/extension/youtube/patches/components/HomeControl;->nextUpdate:J

    .line 111
    invoke-static {}, Lapp/morphe/extension/shared/Utils;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 112
    new-instance v2, Ljava/lang/Thread;

    new-instance v5, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;

    invoke-direct {v5, v3, v4, p0, v1}, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda15;-><init>(Ljava/lang/Object;IILandroid/content/SharedPreferences;)V

    .line 134
    const-string p0, "HomeFilter-Refresh"

    .line 112
    invoke-direct {v2, v5, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 134
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_51
    .catchall {:try_start_30 .. :try_end_51} :catchall_55

    .line 135
    monitor-exit v0

    return-void

    .line 105
    :cond_53
    :goto_53
    monitor-exit v0

    return-void

    .line 103
    :catchall_55
    move-exception p0

    :try_start_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_55

    throw p0
.end method



.method public static card(Ljava/lang/Object;Lapp/morphe/extension/shared/patches/components/ContextInterface;Ljava/lang/CharSequence;[B)Z
    .registers 14

    .line 152
    const-string v0, " \u2022 "

    const/4 v1, 0x0

    :try_start_3
    instance-of p0, p0, Lapp/morphe/extension/youtube/patches/components/KeywordContentFilter;

    if-eqz p0, :cond_18d

    if-eqz p2, :cond_18d

    if-nez p3, :cond_d

    goto/16 :goto_18d

    .line 153
    :cond_d
    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 154
    const-string p2, "home_video_with_context.e"

    invoke-virtual {p0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_32

    const-string p2, "video_with_context.e"

    invoke-virtual {p0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_32

    .line 155
    const-string p2, "video_lockup_with_attachment.e"

    invoke-virtual {p0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_32

    const-string p2, "lockup.e"

    invoke-virtual {p0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_32

    return v1

    .line 156
    :cond_32
    invoke-static {}, Lapp/morphe/extension/youtube/shared/NavigationBar;->isSearchBarActive()Z

    move-result p0

    if-eqz p0, :cond_39

    return v1

    .line 157
    :cond_39
    invoke-static {p1}, Lapp/morphe/extension/youtube/patches/components/WatchedVideoFilter;->getCurrentScreen(Lapp/morphe/extension/shared/patches/components/ContextInterface;)Lapp/morphe/extension/youtube/patches/components/WatchedVideoFilter$Screen;

    move-result-object p0

    .line 158
    sget-object p1, Lapp/morphe/extension/youtube/patches/components/WatchedVideoFilter$Screen;->SUBSCRIPTIONS:Lapp/morphe/extension/youtube/patches/components/WatchedVideoFilter$Screen;

    const/4 p2, 0x1

    if-ne p0, p1, :cond_44

    move p1, p2

    goto :goto_45

    :cond_44
    move p1, v1

    .line 159
    :goto_45
    if-nez p1, :cond_4c

    sget-object v2, Lapp/morphe/extension/youtube/patches/components/WatchedVideoFilter$Screen;->HOME:Lapp/morphe/extension/youtube/patches/components/WatchedVideoFilter$Screen;

    if-eq p0, v2, :cond_4c

    return v1

    .line 160
    :cond_4c
    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->isIncognito()Z

    move-result p0

    if-eqz p0, :cond_53

    return v1

    .line 161
    :cond_53
    sget p0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I

    if-ltz p0, :cond_5f

    sget-object p0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->owner:Ljava/lang/Object;

    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->getAccountEpoch()Ljava/lang/Object;

    move-result-object v2

    if-eq p0, v2, :cond_62

    :cond_5f
    invoke-static {}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->init()V

    .line 162
    :cond_62
    if-nez p1, :cond_69

    sget p0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I

    if-nez p0, :cond_69

    return v1

    .line 163
    :cond_69
    if-nez p1, :cond_78

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lapp/morphe/extension/youtube/patches/components/HomeControl;->nextUpdate:J

    cmp-long p0, v2, v4

    if-ltz p0, :cond_78

    invoke-static {v1}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->auto(I)V

    .line 164
    :cond_78
    invoke-static {p3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$Element;->parseFrom([B)Lapp/morphe/extension/youtube/innertube/ElementTexts$Element;

    move-result-object p0

    invoke-static {p0}, Lapp/morphe/extension/youtube/patches/components/KeywordContentFilter;->findModel(Lapp/morphe/extension/youtube/innertube/ElementTexts$Element;)Lapp/morphe/extension/youtube/innertube/ElementTexts$ElementModel;

    move-result-object p0

    .line 165
    if-nez p0, :cond_83

    return v1

    .line 166
    :cond_83
    const-string v2, ""

    .line 168
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$ElementModel;->hasVideoWithContextModel()Z

    move-result v3

    if-eqz v3, :cond_106

    .line 169
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$ElementModel;->getVideoWithContextModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoWithContextModel;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoWithContextModel;->getData()Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoWithContextData;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoWithContextData;->getVideoData()Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoData;

    move-result-object p0

    .line 170
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoData;->getThumbnail()Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoThumbnail;

    move-result-object v3

    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoThumbnail;->getIsPlaylist()Z

    move-result v3

    if-nez v3, :cond_105

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoData;->getThumbnail()Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoThumbnail;

    move-result-object v3

    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoThumbnail;->getIsMix()Z

    move-result v3

    if-eqz v3, :cond_ac

    goto :goto_105

    .line 171
    :cond_ac
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoData;->getAvatar()Lapp/morphe/extension/youtube/innertube/ElementTexts$ChannelAvatar;

    move-result-object v3

    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$ChannelAvatar;->getEndpoint()Lapp/morphe/extension/youtube/innertube/ElementTexts$InnertubeCommandHolder;

    move-result-object v3

    invoke-static {v3}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->endpoint(Lapp/morphe/extension/youtube/innertube/ElementTexts$InnertubeCommandHolder;)Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;

    move-result-object v3

    .line 172
    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;->getBrowseId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_d2

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoData;->getLockupMetadata()Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupMetadata;

    move-result-object v3

    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupMetadata;->getLockupMetadataViewModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupMetadataViewModel;

    move-result-object v3

    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupMetadataViewModel;->getImage()Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupImage;

    move-result-object v3

    invoke-static {v3}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->fromImage(Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupImage;)Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;

    move-result-object v3

    .line 173
    :cond_d2
    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;->getBrowseId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_e4

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoData;->getDecoratedAvatar()Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupImage;

    move-result-object v3

    invoke-static {v3}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->fromImage(Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupImage;)Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;

    move-result-object v3

    .line 174
    :cond_e4
    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;->getBrowseId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_f3

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoData;->getChannelId()Ljava/lang/String;

    move-result-object v4

    goto :goto_f7

    :cond_f3
    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;->getBrowseId()Ljava/lang/String;

    move-result-object v4

    .line 175
    :goto_f7
    if-eqz p1, :cond_103

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoData;->getMetadata()Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoMetadata;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$VideoMetadata;->getByline()Ljava/lang/String;

    move-result-object v2

    .line 176
    move-object v5, v4

    goto :goto_13c

    .line 175
    :cond_103
    move-object v5, v4

    goto :goto_13c

    .line 170
    :cond_105
    :goto_105
    return v1

    .line 176
    :cond_106
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$ElementModel;->getYoutubeModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$YoutubeModel;

    move-result-object v3

    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$YoutubeModel;->getViewModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$ViewModelHolder;

    move-result-object v3

    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$ViewModelHolder;->hasLockupViewModel()Z

    move-result v3

    if-eqz v3, :cond_18c

    .line 177
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$ElementModel;->getYoutubeModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$YoutubeModel;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$YoutubeModel;->getViewModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$ViewModelHolder;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$ViewModelHolder;->getLockupViewModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupViewModel;->getMetadata()Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupMetadata;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupMetadata;->getLockupMetadataViewModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupMetadataViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupMetadataViewModel;->getImage()Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupImage;

    move-result-object p0

    invoke-static {p0}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->fromImage(Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupImage;)Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;

    move-result-object v3

    .line 178
    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;->getBrowseId()Ljava/lang/String;

    move-result-object v4

    .line 179
    invoke-static {p3}, Lapp/morphe/extension/shared/patches/components/BufferPhraseFilter;->extractVideoIdFromBuffer([B)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_13b

    return v1

    :cond_13b
    move-object v5, v4

    .line 181
    :goto_13c
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_143

    return v1

    .line 182
    :cond_143
    if-eqz p1, :cond_16f

    .line 183
    invoke-virtual {v3}, Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;->getCanonicalBaseUrl()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 184
    const-string p1, "/@"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_159

    invoke-virtual {p0, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 185
    :cond_159
    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_167

    invoke-virtual {v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v2, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 186
    :cond_167
    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->getAccountEpoch()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v5, v2}, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->observe(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    return v1

    .line 189
    :cond_16f
    sget-object v4, Lapp/morphe/extension/youtube/patches/components/HomeControl;->sample:Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    invoke-static {p3}, Lapp/morphe/extension/shared/patches/components/BufferPhraseFilter;->extractVideoIdFromBuffer([B)Ljava/lang/String;

    move-result-object v6

    sget v7, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    const-wide/32 p2, 0x5265c00

    div-long v8, p0, p2

    invoke-virtual/range {v4 .. v9}, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->hide(Ljava/lang/String;Ljava/lang/String;IJ)Z

    move-result p0

    .line 190
    if-eqz p0, :cond_18b

    sget-object p1, Lapp/morphe/extension/youtube/patches/components/HomeControl;->hidden:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    :try_end_18b
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_18b} :catch_18e
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_18b} :catch_18e

    .line 191
    :cond_18b
    return p0

    .line 180
    :cond_18c
    return v1

    .line 152
    :cond_18d
    :goto_18d
    return v1

    .line 192
    :catch_18e
    move-exception p0

    return v1
.end method

.method private static endpoint(Lapp/morphe/extension/youtube/innertube/ElementTexts$InnertubeCommandHolder;)Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;
    .registers 1

    .line 137
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$InnertubeCommandHolder;->getInnertubeCommand()Lapp/morphe/extension/youtube/innertube/ElementTexts$InnertubeCommand;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$InnertubeCommand;->getBrowseEndpoint()Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;

    move-result-object p0

    return-object p0
.end method

.method private static fromImage(Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupImage;)Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;
    .registers 1

    .line 140
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$LockupImage;->getDecoratedAvatarViewModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$DecoratedAvatarViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$DecoratedAvatarViewModel;->getRendererContext()Lapp/morphe/extension/youtube/innertube/ElementTexts$RendererContext;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$RendererContext;->getCommandContext()Lapp/morphe/extension/youtube/innertube/ElementTexts$CommandContext;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$CommandContext;->getOnTap()Lapp/morphe/extension/youtube/innertube/ElementTexts$InnertubeCommandHolder;

    move-result-object p0

    invoke-static {p0}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->endpoint(Lapp/morphe/extension/youtube/innertube/ElementTexts$InnertubeCommandHolder;)Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized init()V
    .registers 6

    const-class v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;

    monitor-enter v0

    .line 86
    :try_start_3
    invoke-static {}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->scope()Ljava/lang/String;

    sget v1, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_3b

    if-ltz v1, :cond_c

    monitor-exit v0

    return-void

    .line 87
    :cond_c
    :try_start_c
    invoke-static {}, Lapp/morphe/extension/shared/Utils;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 88
    const-string v2, "selection"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->get(Ljava/lang/String;)Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    move-result-object v2

    sput-object v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->sample:Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    .line 89
    const-string v2, "lastSync"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    const-wide/32 v4, 0x1499700

    add-long/2addr v2, v4

    sput-wide v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->nextUpdate:J

    .line 90
    const-string v2, "rate"

    const/4 v3, 0x0

    invoke-static {v1}, Lapp/morphe/extension/youtube/patches/components/HomeDialog;->readRate(Landroid/content/SharedPreferences;)I

    move-result v1

    sput v1, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I
    :try_end_39
    .catchall {:try_start_c .. :try_end_39} :catchall_3b

    .line 91
    monitor-exit v0

    return-void

    .line 85
    :catchall_3b
    move-exception v1

    :try_start_3c
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3b

    throw v1
.end method

.method static synthetic lambda$0(Ljava/lang/Object;I)V
    .registers 3

    .line 49
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->refreshChange(Ljava/lang/Object;IZ)V

    return-void
.end method

.method static synthetic lambda$1(Ljava/lang/Object;I)V
    .registers 3

    .line 57
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->refreshChange(Ljava/lang/Object;IZ)V

    return-void
.end method





















.method static synthetic lambda$2(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 95
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    return-void
.end method





.method static synthetic lambda$3(Ljava/lang/Object;IILandroid/content/SharedPreferences;)V
    .registers 13

    .line 114
    :try_start_0
    new-instance v0, Lapp/morphe/extension/youtube/patches/components/HomeControl$1;

    invoke-direct {v0, p0, p1, p2}, Lapp/morphe/extension/youtube/patches/components/HomeControl$1;-><init>(Ljava/lang/Object;II)V

    .line 118
    invoke-static {p0, v0}, Lapp/morphe/extension/youtube/patches/components/HomeSync;->sync(Ljava/lang/Object;Lapp/morphe/extension/youtube/patches/components/HomeSync$State;)Ljava/util/Map;

    move-result-object v2

    .line 119
    const-class p0, Lapp/morphe/extension/youtube/patches/components/HomeControl;

    monitor-enter p0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_8b
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_c} :catch_8b

    .line 120
    :try_start_c
    invoke-interface {v0}, Lapp/morphe/extension/youtube/patches/components/HomeSync$State;->active()Z

    move-result p1

    if-eqz p1, :cond_86

    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->isIncognito()Z

    move-result p1

    if-nez p1, :cond_86

    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->isNotLoggedIn()Z

    move-result p1

    if-eqz p1, :cond_1f

    goto :goto_86

    .line 121
    :cond_1f
    const-string p1, "follow"

    const/4 v0, 0x0

    invoke-interface {p3, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 122
    if-eqz p2, :cond_63

    .line 123
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 124
    invoke-interface {p3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_39
    :goto_39
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_51

    .line 125
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_63

    sget-object p1, Lapp/morphe/extension/youtube/patches/components/HomeControl;->changes:Ljava/util/concurrent/atomic/AtomicInteger;

    add-int/lit8 v0, p2, 0x1

    invoke-virtual {p1, p2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    goto :goto_63

    .line 124
    :cond_51
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v3, "UC"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_39

    .line 127
    :cond_63
    :goto_63
    new-instance v3, Ljava/util/HashSet;

    const-string p1, "chosen"

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 128
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-static {v3, p1, v4}, Lapp/morphe/extension/youtube/patches/components/HomeSync;->reconcile(Ljava/util/Set;Ljava/util/Set;Z)V

    .line 129
    sget v5, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v6, 0x1

    move-object v1, p3

    invoke-static/range {v1 .. v8}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->save(Landroid/content/SharedPreferences;Ljava/util/Map;Ljava/util/Set;ZIZJ)V

    .line 119
    monitor-exit p0

    goto :goto_8c

    .line 120
    :cond_86
    :goto_86
    monitor-exit p0

    return-void

    .line 119
    :catchall_88
    move-exception p1

    monitor-exit p0
    :try_end_8a
    .catchall {:try_start_c .. :try_end_8a} :catchall_88

    :try_start_8a
    throw p1
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_8a .. :try_end_8b} :catch_8b
    .catch Ljava/lang/LinkageError; {:try_start_8a .. :try_end_8b} :catch_8b

    .line 131
    :catch_8b
    move-exception p0

    .line 134
    :goto_8c
    return-void
.end method

.method static synthetic lambda$4(Landroid/preference/Preference;)Z
    .registers 3

    .line 209
    invoke-virtual {p0}, Landroid/preference/Preference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/morphe/extension/shared/Utils;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 210
    if-eqz v0, :cond_15

    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->isIncognito()Z

    move-result v1

    if-nez v1, :cond_15

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->open(Landroid/app/Activity;Ljava/util/Map;Landroid/preference/Preference;)V

    goto :goto_21

    .line 211
    :cond_15
    if-eqz v0, :cond_21

    const-string p0, "\u8bf7\u5148\u9000\u51fa\u65e0\u75d5\u6a21\u5f0f"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 212
    :cond_21
    :goto_21
    const/4 p0, 0x1

    return p0
.end method







.method public static observeChannel([B)V
    .registers 4

    .line 144
    :try_start_0
    const-string v0, "FEchannels"

    sget-object v1, Lapp/morphe/extension/youtube/patches/components/LayoutComponentsFilter;->browseId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    invoke-static {}, Lapp/morphe/extension/youtube/shared/NavigationBar;->isSearchBarActive()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_56

    .line 145
    :cond_11
    invoke-static {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$Element;->parseFrom([B)Lapp/morphe/extension/youtube/innertube/ElementTexts$Element;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$Element;->getType()Lapp/morphe/extension/youtube/innertube/ElementTexts$ElementType;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$ElementType;->getComponentType()Lapp/morphe/extension/youtube/innertube/ElementTexts$ComponentType;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$ComponentType;->getModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$ElementModel;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$ElementModel;->getCompactChannelModel()Lapp/morphe/extension/youtube/innertube/ElementTexts$CompactChannelModel;

    move-result-object p0

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$CompactChannelModel;->getData()Lapp/morphe/extension/youtube/innertube/ElementTexts$CompactChannelData;

    move-result-object p0

    .line 146
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$CompactChannelData;->getEndpoint()Lapp/morphe/extension/youtube/innertube/ElementTexts$InnertubeCommandHolder;

    move-result-object v0

    invoke-static {v0}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->endpoint(Lapp/morphe/extension/youtube/innertube/ElementTexts$InnertubeCommandHolder;)Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;

    move-result-object v0

    invoke-virtual {v0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$BrowseEndpoint;->getBrowseId()Ljava/lang/String;

    move-result-object v0

    .line 147
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_59

    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->getAccountEpoch()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$CompactChannelData;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$CompactChannelData;->getHandle()Ljava/lang/String;

    move-result-object p0

    goto :goto_52

    :cond_4e
    invoke-virtual {p0}, Lapp/morphe/extension/youtube/innertube/ElementTexts$CompactChannelData;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_52
    invoke-static {v1, v0, p0}, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->observe(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_55} :catch_57
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_55} :catch_57

    goto :goto_58

    .line 144
    :cond_56
    :goto_56
    return-void

    .line 148
    :catch_57
    move-exception p0

    :goto_58
    nop

    .line 149
    :cond_59
    return-void
.end method

.method static open(Landroid/app/Activity;Ljava/util/Map;Landroid/preference/Preference;)V
    .registers 3
    invoke-static {p0, p1, p2}, Lapp/morphe/extension/youtube/patches/components/HomeDialog;->open(Landroid/app/Activity;Ljava/util/Map;Landroid/preference/Preference;)V
    return-void
.end method

.method private static refreshChange(Ljava/lang/Object;IZ)V
    .registers 7

    .line 54
    :try_start_0
    sget-object v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->changes:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ne v0, p1, :cond_59

    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->getAccountEpoch()Ljava/lang/Object;

    move-result-object v0

    if-ne p0, v0, :cond_59

    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->isIncognito()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_59

    .line 55
    :cond_15
    sget v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I

    if-ltz v0, :cond_1d

    sget-object v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->owner:Ljava/lang/Object;

    if-eq p0, v0, :cond_20

    :cond_1d
    invoke-static {}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->init()V

    .line 56
    :cond_20
    sget v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I

    if-gtz v0, :cond_25

    return-void

    .line 57
    :cond_25
    if-eqz p2, :cond_35

    sget-object p2, Lapp/morphe/extension/youtube/patches/components/HomeControl$Events;->worker:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v0, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p1}, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda16;-><init>(Ljava/lang/Object;I)V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x30d4

    invoke-virtual {p2, v0, v2, v3, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 58
    :cond_35
    const-class p2, Lapp/morphe/extension/youtube/patches/components/HomeControl;

    monitor-enter p2
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_38} :catch_5a
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_38} :catch_5a

    .line 59
    :try_start_38
    sget-object v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->changes:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ne v0, p1, :cond_54

    sget-object v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->owner:Ljava/lang/Object;

    if-ne p0, v0, :cond_54

    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->getAccountEpoch()Ljava/lang/Object;

    move-result-object v0

    if-eq p0, v0, :cond_4b

    goto :goto_54

    .line 60
    :cond_4b
    const-wide/16 v0, 0x0

    sput-wide v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->nextUpdate:J

    .line 61
    invoke-static {p1}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->auto(I)V

    .line 58
    monitor-exit p2

    goto :goto_5b

    .line 59
    :cond_54
    :goto_54
    monitor-exit p2

    return-void

    .line 58
    :catchall_56
    move-exception p0

    monitor-exit p2
    :try_end_58
    .catchall {:try_start_38 .. :try_end_58} :catchall_56

    :try_start_58
    throw p0
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_59} :catch_5a
    .catch Ljava/lang/LinkageError; {:try_start_58 .. :try_end_59} :catch_5a

    .line 54
    :cond_59
    :goto_59
    return-void

    .line 63
    :catch_5a
    move-exception p0

    .line 64
    :goto_5b
    return-void
.end method

.method static declared-synchronized save(Landroid/content/SharedPreferences;Ljava/util/Map;Ljava/util/Set;ZIZJ)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;ZIZJ)V"
        }
    .end annotation

    const-class v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;

    monitor-enter v0

    .line 94
    :try_start_3
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 95
    new-instance v1, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda21;-><init>(Landroid/content/SharedPreferences$Editor;)V

    invoke-interface {p1, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 96
    const-string p1, "\n"

    invoke-static {p1, p2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    .line 97
    const-string v1, "selection"

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "chosen"

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p2, "rate"

    invoke-interface {p0, p2, p4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 98
    const-string p2, "follow"

    invoke-interface {p0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p2, "synced"

    invoke-interface {p0, p2, p5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p2, "lastSync"

    invoke-interface {p0, p2, p6, p7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 99
    invoke-static {p1}, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->get(Ljava/lang/String;)Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    move-result-object p0

    sput-object p0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->sample:Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    .line 100
    const-wide/32 p0, 0x1499700

    add-long/2addr p6, p0

    sput-wide p6, Lapp/morphe/extension/youtube/patches/components/HomeControl;->nextUpdate:J

    .line 101
    sput p4, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I
    :try_end_53
    .catchall {:try_start_3 .. :try_end_53} :catchall_55

    .line 102
    monitor-exit v0

    return-void

    .line 93
    :catchall_55
    move-exception p0

    :try_start_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_55

    throw p0
.end method

.method static declared-synchronized scope()Ljava/lang/String;
    .registers 5

    const-class v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;

    monitor-enter v0

    .line 68
    :try_start_3
    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->getAccountEpoch()Ljava/lang/Object;

    move-result-object v1

    .line 69
    sget-object v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->owner:Ljava/lang/Object;

    if-ne v2, v1, :cond_f

    sget-object v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->prefsName:Ljava/lang/String;

    if-nez v2, :cond_67

    .line 70
    :cond_f
    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->getRequestHeader()Ljava/util/Map;

    move-result-object v2

    const-string v3, "X-Goog-PageId"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 71
    if-eqz v2, :cond_2f

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_24

    goto :goto_2f

    :cond_24
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-static {v2}, Ljava/util/UUID;->nameUUIDFromBytes([B)Ljava/util/UUID;

    move-result-object v2

    goto :goto_31

    :cond_2f
    :goto_2f
    const-string v2, "default"

    :goto_31
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "morphe_home_sync_v2_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->prefsName:Ljava/lang/String;

    .line 72
    sget v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->revision:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->revision:I

    .line 73
    const-wide/16 v2, 0x0

    sput-wide v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->nextUpdate:J

    .line 74
    const/4 v2, -0x1

    sput v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->rate:I

    .line 75
    const-string v2, ""

    invoke-static {v2}, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->get(Ljava/lang/String;)Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    move-result-object v2

    sput-object v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->sample:Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    .line 76
    sget-object v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->hidden:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 77
    sput-object v1, Lapp/morphe/extension/youtube/patches/components/HomeControl;->owner:Ljava/lang/Object;

    .line 79
    :cond_67
    sget-object v1, Lapp/morphe/extension/youtube/patches/components/HomeControl;->prefsName:Ljava/lang/String;
    :try_end_69
    .catchall {:try_start_3 .. :try_end_69} :catchall_6b

    monitor-exit v0

    return-object v1

    .line 67
    :catchall_6b
    move-exception v1

    :try_start_6c
    monitor-exit v0
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_6b

    throw v1
.end method

.method static declared-synchronized startUpdate()I
    .registers 2

    const-class v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;

    monitor-enter v0

    .line 27
    :try_start_3
    sget v1, Lapp/morphe/extension/youtube/patches/components/HomeControl;->revision:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lapp/morphe/extension/youtube/patches/components/HomeControl;->revision:I
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    monitor-exit v0

    return v1

    .line 27
    :catchall_b
    move-exception v1

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v1
.end method

.method static store(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 84
    invoke-static {}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->scope()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static subscriptionEvent(Ljava/lang/String;)V
    .registers 6

    .line 41
    if-eqz p0, :cond_4d

    const-string v0, "/subscription/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_4d

    .line 43
    :cond_b
    const/16 v0, 0x3f

    :try_start_d
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 44
    if-gez v0, :cond_14

    goto :goto_19

    :cond_14
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 45
    :goto_19
    const-string v0, "/subscription/subscribe"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, "/subscription/unsubscribe"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2a

    return-void

    .line 46
    :cond_2a
    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->isIncognito()Z

    move-result p0

    if-eqz p0, :cond_31

    return-void

    .line 47
    :cond_31
    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->getAccountEpoch()Ljava/lang/Object;

    move-result-object p0

    .line 48
    sget-object v0, Lapp/morphe/extension/youtube/patches/components/HomeControl;->changes:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 49
    sget-object v1, Lapp/morphe/extension/youtube/patches/components/HomeControl$Events;->worker:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v2, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, v0}, Lapp/morphe/extension/youtube/patches/components/HomeControl$$ExternalSyntheticLambda14;-><init>(Ljava/lang/Object;I)V

    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x8fc

    invoke-virtual {v1, v2, v3, v4, p0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_49} :catch_4a
    .catch Ljava/lang/LinkageError; {:try_start_d .. :try_end_49} :catch_4a

    goto :goto_4b

    .line 50
    :catch_4a
    move-exception p0

    :goto_4b
    nop

    .line 51
    return-void

    .line 41
    :cond_4d
    :goto_4d
    return-void
.end method

.method static summary(Landroid/preference/Preference;)V
    .registers 6

    .line 195
    invoke-virtual {p0}, Landroid/preference/Preference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 196
    const-string v1, "chosen"

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    .line 197
    const-string v2, "follow"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_22

    const-string v1, "\u8ddf\u968f\u5168\u90e8\u8ba2\u9605"

    goto :goto_3b

    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u9009 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\u9891\u9053"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3b
    const-string v2, "rate"

    invoke-static {v0}, Lapp/morphe/extension/youtube/patches/components/HomeDialog;->readRate(Landroid/content/SharedPreferences;)I

    move-result v0

    sget-object v2, Lapp/morphe/extension/youtube/patches/components/HomeControl;->hidden:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "  \u00b7  \u8fc7\u6ee4 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%  \u00b7  \u672c\u6b21\u62e6\u622a "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u6b21"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    .line 198
    return-void
.end method
