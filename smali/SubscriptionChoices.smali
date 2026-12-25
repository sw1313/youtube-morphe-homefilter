.class public final Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;
.super Ljava/lang/Object;
.source "SubscriptionChoices.java"


# static fields
.field private static final ID:Ljava/util/regex/Pattern;

.field private static account:Ljava/lang/Object;

.field private static final seen:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 8
    const-string v0, "UC[A-Za-z0-9_-]{22}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->ID:Ljava/util/regex/Pattern;

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->seen:Ljava/util/Map;

    .line 10
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized observe(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-class v0, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;

    monitor-enter v0

    .line 16
    :try_start_3
    invoke-static {p0}, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->resetIfChanged(Ljava/lang/Object;)V

    .line 17
    sget-object p0, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->seen:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    const/16 v1, 0x2710

    if-ge p0, v1, :cond_28

    sget-object p0, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_28

    .line 18
    sget-object p0, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->seen:Ljava/util/Map;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_25

    move-object p2, p1

    :cond_25
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_2a

    .line 19
    :cond_28
    monitor-exit v0

    return-void

    .line 15
    :catchall_2a
    move-exception p0

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p0
.end method

.method public static read(Ljava/io/BufferedReader;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 25
    nop

    .line 26
    const/4 v1, 0x0

    move v2, v1

    :goto_8
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1b

    .line 35
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_15

    .line 36
    return-object v0

    .line 35
    :cond_15
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0

    .line 27
    :cond_1b
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    add-int/2addr v2, v4

    const v4, 0x3d0900

    if-gt v2, v4, :cond_67

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v4

    const/16 v5, 0x2710

    if-ge v4, v5, :cond_67

    .line 28
    const-string v4, "\ufeff"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ","

    const/4 v5, 0x3

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 29
    array-length v4, v3

    if-eq v4, v5, :cond_42

    goto :goto_8

    .line 30
    :cond_42
    aget-object v4, v3, v1

    invoke-static {v4}, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 31
    sget-object v5, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_55

    goto :goto_8

    .line 32
    :cond_55
    const/4 v5, 0x2

    aget-object v3, v3, v5

    invoke-static {v3}, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 33
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_63

    move-object v3, v4

    :cond_63
    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 27
    :cond_67
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0
.end method

.method private static resetIfChanged(Ljava/lang/Object;)V
    .registers 2

    .line 21
    sget-object v0, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->account:Ljava/lang/Object;

    if-eq p0, v0, :cond_b

    sget-object v0, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->seen:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sput-object p0, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->account:Ljava/lang/Object;

    .line 22
    :cond_b
    return-void
.end method

.method public static declared-synchronized snapshot(Ljava/lang/Object;)Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;

    monitor-enter v0

    .line 12
    :try_start_3
    invoke-static {p0}, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->resetIfChanged(Ljava/lang/Object;)V

    .line 13
    new-instance p0, Ljava/util/HashMap;

    sget-object v1, Lapp/morphe/extension/youtube/patches/components/SubscriptionChoices;->seen:Ljava/util/Map;

    invoke-direct {p0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_f

    monitor-exit v0

    return-object p0

    .line 11
    :catchall_f
    move-exception p0

    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p0
.end method

.method private static unquote(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 39
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 40
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_2a

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 41
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\"\""

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2b

    :cond_2a
    nop

    .line 40
    :goto_2b
    return-object p0
.end method
