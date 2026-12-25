.class final Lapp/morphe/extension/youtube/patches/components/HomeSampler;
.super Ljava/lang/Object;
.source "HomeSampler.java"


# static fields
.field private static final ID:Ljava/util/regex/Pattern;

.field private static volatile cached:Lapp/morphe/extension/youtube/patches/components/HomeSampler;


# instance fields
.field private final ids:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final raw:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 9
    const-string v0, "(?<![A-Za-z0-9_-])UC[A-Za-z0-9_-]{22}(?![A-Za-z0-9_-])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->ID:Ljava/util/regex/Pattern;

    .line 12
    new-instance v0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    const-string v1, ""

    invoke-direct {v0, v1}, Lapp/morphe/extension/youtube/patches/components/HomeSampler;-><init>(Ljava/lang/String;)V

    sput-object v0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->cached:Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->ids:Ljava/util/Set;

    .line 15
    iput-object p1, p0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->raw:Ljava/lang/String;

    .line 16
    sget-object v0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 17
    nop

    :goto_13
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 18
    return-void

    .line 17
    :cond_1a
    iget-object v0, p0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->ids:Ljava/util/Set;

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_13
.end method

.method static get(Ljava/lang/String;)Lapp/morphe/extension/youtube/patches/components/HomeSampler;
    .registers 3

    .line 21
    sget-object v0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->cached:Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    .line 22
    iget-object v1, v0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->raw:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    new-instance v0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    invoke-direct {v0, p0}, Lapp/morphe/extension/youtube/patches/components/HomeSampler;-><init>(Ljava/lang/String;)V

    sput-object v0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->cached:Lapp/morphe/extension/youtube/patches/components/HomeSampler;

    .line 23
    :cond_11
    return-object v0
.end method

.method static rate(Ljava/lang/String;)I
    .registers 3

    .line 28
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_9
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_9} :catch_11

    .line 29
    if-ltz p0, :cond_10

    const/16 v1, 0x64

    if-gt p0, v1, :cond_10

    move v0, p0

    :cond_10
    return v0

    .line 30
    :catch_11
    move-exception p0

    return v0
.end method


# virtual methods
.method hide(Ljava/lang/String;Ljava/lang/String;IJ)Z
    .registers 10

    .line 34
    const/4 v0, 0x0

    if-lez p3, :cond_5f

    iget-object v1, p0, Lapp/morphe/extension/youtube/patches/components/HomeSampler;->ids:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_5f

    .line 35
    :cond_c
    const/16 p1, 0x64

    const/4 v1, 0x1

    if-ne p3, p1, :cond_12

    return v1

    .line 36
    :cond_12
    if-eqz p2, :cond_5e

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1b

    goto :goto_5e

    .line 38
    :cond_1b
    const-wide v2, -0x340d631b7bdddcdbL    # -7.302176725335867E57

    xor-long/2addr p4, v2

    .line 39
    move p1, v0

    :goto_22
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-lt p1, v2, :cond_4f

    .line 40
    const/16 p1, 0x21

    ushr-long v2, p4, p1

    xor-long/2addr p4, v2

    const-wide v2, -0xae502812aa7333L

    mul-long/2addr p4, v2

    .line 41
    ushr-long v2, p4, p1

    xor-long/2addr p4, v2

    const-wide v2, -0x3b314601e57a13adL    # -2.902039044684214E23

    mul-long/2addr p4, v2

    .line 42
    ushr-long p1, p4, p1

    xor-long/2addr p1, p4

    const-wide p4, 0x7fffffffffffffffL

    and-long/2addr p1, p4

    const-wide/16 p4, 0x64

    rem-long/2addr p1, p4

    int-to-long p3, p3

    cmp-long p1, p1, p3

    if-gez p1, :cond_4e

    return v1

    :cond_4e
    return v0

    .line 39
    :cond_4f
    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-long v2, v2

    xor-long/2addr p4, v2

    const-wide v2, 0x100000001b3L

    mul-long/2addr p4, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_22

    .line 36
    :cond_5e
    :goto_5e
    return v0

    .line 34
    :cond_5f
    :goto_5f
    return v0
.end method
