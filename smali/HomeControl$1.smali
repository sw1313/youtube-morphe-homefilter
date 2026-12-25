.class Lapp/morphe/extension/youtube/patches/components/HomeControl$1;
.super Ljava/lang/Object;
.source "HomeControl.java"

# interfaces
.implements Lapp/morphe/extension/youtube/patches/components/HomeSync$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/morphe/extension/youtube/patches/components/HomeControl;->auto(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$epoch:Ljava/lang/Object;

.field private final synthetic val$event:I

.field private final synthetic val$ver:I


# direct methods
.method constructor <init>(Ljava/lang/Object;II)V
    .registers 4

    .line 114
    iput-object p1, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$1;->val$epoch:Ljava/lang/Object;

    iput p2, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$1;->val$ver:I

    iput p3, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$1;->val$event:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public active()Z
    .registers 3

    .line 115
    iget-object v0, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$1;->val$epoch:Ljava/lang/Object;

    invoke-static {}, Lapp/morphe/extension/shared/innertube/utils/AuthUtils;->getAccountEpoch()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_22

    iget v0, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$1;->val$ver:I

    invoke-static {}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->-$$Nest$sfgetrevision()I

    move-result v1

    if-ne v0, v1, :cond_22

    iget v0, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$1;->val$event:I

    if-eqz v0, :cond_20

    invoke-static {}, Lapp/morphe/extension/youtube/patches/components/HomeControl;->-$$Nest$sfgetchanges()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget v1, p0, Lapp/morphe/extension/youtube/patches/components/HomeControl$1;->val$event:I

    if-ne v0, v1, :cond_22

    :cond_20
    const/4 v0, 0x1

    return v0

    :cond_22
    const/4 v0, 0x0

    return v0
.end method

.method public status(II)V
    .registers 3

    .line 116
    return-void
.end method
