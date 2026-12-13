.class public Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;
.super Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;
.source "RegionDecoderCropBehaviour.java"


# instance fields
.field private mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

.field private mDecodeFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private final mDecoderPrescaleMatrix:Landroid/graphics/Matrix;

.field private final mHiresLoadHandler:Landroid/os/Handler;

.field private final mHiresLoadRunnable:Ljava/lang/Runnable;

.field private mOverlayBitmap:Landroid/graphics/Bitmap;

.field private final mOverlayDst:Landroid/graphics/RectF;

.field private mRequiresOverlayBitmap:Z


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V
    .locals 1

    .line 91
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;-><init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V

    .line 22
    new-instance p1, Landroid/graphics/RectF;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, v0, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mOverlayDst:Landroid/graphics/RectF;

    .line 24
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mDecoderPrescaleMatrix:Landroid/graphics/Matrix;

    .line 25
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHiresLoadHandler:Landroid/os/Handler;

    .line 27
    new-instance p1, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHiresLoadRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private computeDecoderPrescaleMatrix()V
    .locals 3

    .line 173
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mDecoderPrescaleMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    .line 175
    invoke-virtual {v1}, Landroid/graphics/BitmapRegionDecoder;->getWidth()I

    move-result v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    .line 176
    invoke-virtual {v2}, Landroid/graphics/BitmapRegionDecoder;->getHeight()I

    move-result v2

    .line 173
    invoke-virtual {p0, v0, v1, v2}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->computePrescaleMatrix(Landroid/graphics/Matrix;II)V

    return-void
.end method

.method private createDecoderImageMatrix()Landroid/graphics/Matrix;
    .locals 2

    .line 185
    new-instance v0, Landroid/graphics/Matrix;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mDecoderPrescaleMatrix:Landroid/graphics/Matrix;

    invoke-direct {v0, v1}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    .line 186
    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mZoomMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 187
    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mTranslateMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    return-object v0
.end method

.method private createScaledSourceBitmap()V
    .locals 8

    .line 146
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    if-nez v0, :cond_0

    return-void

    .line 147
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->getWidth()I

    move-result v0

    .line 148
    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->getHeight()I

    move-result v1

    .line 149
    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    invoke-virtual {v2}, Landroid/graphics/BitmapRegionDecoder;->getWidth()I

    move-result v2

    .line 150
    iget-object v3, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    invoke-virtual {v3}, Landroid/graphics/BitmapRegionDecoder;->getHeight()I

    move-result v3

    int-to-float v0, v0

    int-to-float v4, v2

    div-float/2addr v0, v4

    int-to-float v1, v1

    int-to-float v4, v3

    div-float/2addr v1, v4

    .line 153
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 154
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    cmpg-float v6, v0, v4

    if-gez v6, :cond_1

    const/4 v6, 0x0

    cmpl-float v6, v0, v6

    if-eqz v6, :cond_1

    div-float/2addr v4, v0

    float-to-double v6, v4

    .line 157
    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v0, v6

    iput v0, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v0, 0x1

    .line 158
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mRequiresOverlayBitmap:Z

    goto :goto_0

    .line 160
    :cond_1
    iput-boolean v5, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mRequiresOverlayBitmap:Z

    .line 162
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4, v5, v5, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, v4, v1}, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mOriginalBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method private decodeRegionBitmap(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/Bitmap;
    .locals 7

    .line 55
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    invoke-virtual {v1}, Landroid/graphics/BitmapRegionDecoder;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    invoke-virtual {v2}, Landroid/graphics/BitmapRegionDecoder;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 56
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->createDecoderImageMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    .line 57
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 58
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->inverse(Landroid/graphics/Matrix;Landroid/graphics/Matrix;)V

    .line 59
    invoke-static {p2, v2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->transformRect(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    .line 62
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v4, 0x0

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_3

    .line 63
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    goto :goto_0

    .line 66
    :cond_0
    invoke-virtual {p2, v0, p2}, Landroid/graphics/RectF;->setIntersect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v4

    .line 69
    :cond_1
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v2, 0x41800000    # 16.0f

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_3

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_2

    goto :goto_0

    .line 72
    :cond_2
    new-instance v0, Landroid/graphics/Rect;

    iget v2, p2, Landroid/graphics/RectF;->left:F

    float-to-int v2, v2

    iget v3, p2, Landroid/graphics/RectF;->top:F

    float-to-int v3, v3

    iget v5, p2, Landroid/graphics/RectF;->right:F

    float-to-int v5, v5

    iget v6, p2, Landroid/graphics/RectF;->bottom:F

    float-to-int v6, v6

    invoke-direct {v0, v2, v3, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 78
    invoke-static {p2, v1}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->transformRect(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    .line 79
    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 80
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    invoke-virtual {p1, v0, v4}, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_3
    :goto_0
    return-object v4
.end method

.method private discardDecodeFuture()V
    .locals 2

    .line 84
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mDecodeFuture:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 86
    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public applyImage()V
    .locals 0

    .line 129
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->createScaledSourceBitmap()V

    .line 130
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->computeDecoderPrescaleMatrix()V

    .line 131
    invoke-super {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->applyImage()V

    return-void
.end method

.method public crop(I)Landroid/graphics/Bitmap;
    .locals 4

    .line 193
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 194
    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    invoke-direct {v1, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-direct {p0, v0, v1}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->decodeRegionBitmap(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    .line 198
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->crop(I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 204
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ge v2, p1, :cond_1

    move p1, v2

    :cond_1
    int-to-float v2, p1

    .line 209
    iget-object v3, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 210
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 211
    invoke-virtual {v3, v2, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 212
    invoke-static {v0, v3}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->transformRect(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    .line 214
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    invoke-static {p1, p1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 215
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, 0x0

    .line 216
    invoke-virtual {v2, v1, v3, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-object p1
.end method

.method public drawPreHighlight(Landroid/graphics/Canvas;)V
    .locals 3

    .line 106
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mOverlayBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 107
    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mOverlayDst:Landroid/graphics/RectF;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 109
    :cond_0
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->drawPreHighlight(Landroid/graphics/Canvas;)V

    :goto_0
    return-void
.end method

.method public getLargestImageSide()I
    .locals 2

    .line 100
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 101
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/BitmapRegionDecoder;->getWidth()I

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    invoke-virtual {v1}, Landroid/graphics/BitmapRegionDecoder;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method synthetic lambda$new$0$net-kdt-pojavlaunch-imgcropper-RegionDecoderCropBehaviour(Ljava/util/concurrent/Future;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 0

    .line 34
    invoke-interface {p1}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 35
    :cond_0
    iput-object p2, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mOverlayBitmap:Landroid/graphics/Bitmap;

    .line 36
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mOverlayDst:Landroid/graphics/RectF;

    invoke-virtual {p1, p3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 37
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->invalidate()V

    return-void
.end method

.method synthetic lambda$new$1$net-kdt-pojavlaunch-imgcropper-RegionDecoderCropBehaviour(Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/util/concurrent/Future;)V
    .locals 2

    .line 32
    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->decodeRegionBitmap(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 33
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHiresLoadHandler:Landroid/os/Handler;

    new-instance v1, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p3, p2, p1}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;Ljava/util/concurrent/Future;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$new$2$net-kdt-pojavlaunch-imgcropper-RegionDecoderCropBehaviour()V
    .locals 4

    .line 28
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 29
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 30
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->discardDecodeFuture()V

    .line 31
    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;

    new-instance v3, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v1, v0}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    invoke-direct {v2, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;)V

    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 39
    invoke-virtual {v2, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->startOnExecutor(Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mDecodeFuture:Ljava/util/concurrent/Future;

    return-void
.end method

.method public onSelectionRectUpdated()V
    .locals 0

    .line 136
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->createScaledSourceBitmap()V

    .line 137
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->computeDecoderPrescaleMatrix()V

    .line 138
    invoke-super {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->onSelectionRectUpdated()V

    return-void
.end method

.method protected refresh()V
    .locals 4

    .line 115
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mOverlayBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 116
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mOverlayBitmap:Landroid/graphics/Bitmap;

    .line 119
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHiresLoadHandler:Landroid/os/Handler;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHiresLoadRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 120
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->discardDecodeFuture()V

    .line 121
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mRequiresOverlayBitmap:Z

    if-eqz v0, :cond_1

    .line 122
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHiresLoadHandler:Landroid/os/Handler;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mHiresLoadRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 124
    :cond_1
    invoke-super {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->refresh()V

    return-void
.end method

.method public setRegionDecoder(Landroid/graphics/BitmapRegionDecoder;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->mBitmapDecoder:Landroid/graphics/BitmapRegionDecoder;

    return-void
.end method
