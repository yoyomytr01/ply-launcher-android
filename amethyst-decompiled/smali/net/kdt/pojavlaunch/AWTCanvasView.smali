.class public Lnet/kdt/pojavlaunch/AWTCanvasView;
.super Landroid/view/TextureView;
.source "AWTCanvasView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Ljava/lang/Runnable;


# static fields
.field public static final AWT_CANVAS_HEIGHT:I = 0x258

.field public static final AWT_CANVAS_WIDTH:I = 0x2d0

.field private static final MAX_SIZE:I = 0x64

.field private static final NANOS:D = 1.0E9


# instance fields
.field private final mFpsPaint:Landroid/text/TextPaint;

.field private mIsDestroyed:Z

.field private final mTimes:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$1HOHwnUAl-CzOZG8gNgcxfCg_JU(Lnet/kdt/pojavlaunch/AWTCanvasView;)V
    .locals 0

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->refreshSize()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/AWTCanvasView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 17
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mIsDestroyed:Z

    .line 21
    new-instance p1, Lnet/kdt/pojavlaunch/AWTCanvasView$1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/AWTCanvasView$1;-><init>(Lnet/kdt/pojavlaunch/AWTCanvasView;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mTimes:Ljava/util/LinkedList;

    .line 30
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1}, Landroid/text/TextPaint;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mFpsPaint:Landroid/text/TextPaint;

    const/4 p2, -0x1

    .line 31
    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 p2, 0x41a00000    # 20.0f

    .line 32
    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 35
    invoke-virtual {p0, p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 37
    new-instance p1, Lnet/kdt/pojavlaunch/AWTCanvasView$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/AWTCanvasView$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/AWTCanvasView;)V

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/AWTCanvasView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private fps()D
    .locals 6

    .line 93
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 94
    iget-object v2, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mTimes:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, v0, v2

    long-to-double v2, v2

    const-wide v4, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v2, v4

    .line 95
    iget-object v4, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mTimes:Ljava/util/LinkedList;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 96
    iget-object v0, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mTimes:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/16 v1, 0x64

    if-le v0, v1, :cond_0

    .line 98
    iget-object v0, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mTimes:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    :cond_0
    const-wide/16 v0, 0x0

    cmpl-double v4, v2, v0

    if-lez v4, :cond_1

    .line 100
    iget-object v0, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mTimes:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    int-to-double v0, v0

    div-double/2addr v0, v2

    :cond_1
    return-wide v0
.end method

.method private refreshSize()V
    .locals 3

    .line 105
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 107
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getWidth()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 108
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getHeight()I

    move-result v1

    mul-int/lit16 v1, v1, 0x2d0

    div-int/lit16 v1, v1, 0x258

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_0

    .line 110
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getWidth()I

    move-result v1

    mul-int/lit16 v1, v1, 0x258

    div-int/lit16 v1, v1, 0x2d0

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 113
    :goto_0
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 42
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object p1

    const/16 p2, 0x2d0

    const/16 p3, 0x258

    invoke-virtual {p1, p2, p3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    const/4 p1, 0x0

    .line 43
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mIsDestroyed:Z

    .line 44
    new-instance p1, Ljava/lang/Thread;

    const-string p2, "AndroidAWTRenderer"

    invoke-direct {p1, p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    const/4 p1, 0x1

    .line 49
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mIsDestroyed:Z

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 55
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object p1

    const/16 p2, 0x2d0

    const/16 p3, 0x258

    invoke-virtual {p1, p2, p3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 2

    .line 60
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object p1

    const/16 v0, 0x2d0

    const/16 v1, 0x258

    invoke-virtual {p1, v0, v1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    return-void
.end method

.method public run()V
    .locals 14

    .line 66
    new-instance v0, Landroid/view/Surface;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    const/16 v1, 0x258

    .line 67
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v3, 0x2d0

    invoke-static {v3, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 68
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 70
    :goto_0
    :try_start_0
    iget-boolean v3, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mIsDestroyed:Z

    if-nez v3, :cond_2

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    .line 71
    invoke-virtual {v0, v3}, Landroid/view/Surface;->lockCanvas(Landroid/graphics/Rect;)Landroid/graphics/Canvas;

    move-result-object v3

    const/4 v4, 0x0

    .line 72
    invoke-virtual {v3, v4, v4, v4}, Landroid/graphics/Canvas;->drawRGB(III)V

    .line 73
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/JREUtils;->renderAWTScreenFrame()[I

    move-result-object v5

    if-eqz v5, :cond_0

    const/4 v4, 0x1

    const/4 v12, 0x1

    goto :goto_1

    :cond_0
    const/4 v12, 0x0

    :goto_1
    const/4 v13, 0x0

    if-eqz v5, :cond_1

    .line 76
    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    const/16 v10, 0x2d0

    const/16 v11, 0x258

    const/4 v6, 0x0

    const/16 v7, 0x2d0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, v1

    .line 77
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 78
    invoke-virtual {v3, v1, v13, v13, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 79
    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    .line 81
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FPS: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->fps()D

    move-result-wide v5

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    mul-double v5, v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    const-wide/16 v7, 0xa

    div-long/2addr v5, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ", drawing="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lnet/kdt/pojavlaunch/AWTCanvasView;->mFpsPaint:Landroid/text/TextPaint;

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-virtual {v3, v4, v13, v6, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 82
    invoke-virtual {v0, v3}, Landroid/view/Surface;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 85
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 87
    :cond_2
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 88
    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    return-void
.end method
