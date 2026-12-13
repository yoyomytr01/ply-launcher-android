.class public Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;
.super Ljava/lang/Object;
.source "DownloaderProgressWrapper.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;


# instance fields
.field public extraString:Ljava/lang/String;

.field private final mProgressRecord:Ljava/lang/String;

.field private final mProgressString:I


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;->extraString:Ljava/lang/String;

    .line 19
    iput p1, p0, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;->mProgressString:I

    .line 20
    iput-object p2, p0, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;->mProgressRecord:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public updateProgress(II)V
    .locals 6

    .line 26
    iget-object v0, p0, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;->extraString:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/high16 v4, 0x49800000    # 1048576.0f

    if-eqz v0, :cond_0

    const/4 v5, 0x3

    .line 27
    new-array v5, v5, [Ljava/lang/Object;

    .line 28
    aput-object v0, v5, v2

    int-to-float v0, p1

    div-float/2addr v0, v4

    .line 29
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v5, v1

    int-to-float v0, p2

    div-float/2addr v0, v4

    .line 30
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v5, v3

    goto :goto_0

    .line 33
    :cond_0
    new-array v5, v3, [Ljava/lang/Object;

    int-to-float v0, p1

    div-float/2addr v0, v4

    .line 34
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v5, v2

    int-to-float v0, p2

    div-float/2addr v0, v4

    .line 35
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v5, v1

    .line 38
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;->mProgressRecord:Ljava/lang/String;

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p1, p1, p2

    const/4 p2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    float-to-int p1, p1

    iget p2, p0, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;->mProgressString:I

    invoke-static {v0, p1, p2, v5}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method
