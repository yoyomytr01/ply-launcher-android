.class public Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;
.super Ljava/lang/Object;
.source "BitmapCropBehaviour.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;


# instance fields
.field protected mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

.field private final mImageMatrix:Landroid/graphics/Matrix;

.field protected mOriginalBitmap:Landroid/graphics/Bitmap;

.field private final mPrescaleMatrix:Landroid/graphics/Matrix;

.field private final mTranslateInverse:Landroid/graphics/Matrix;

.field private mTranslateInverseOutdated:Z

.field protected final mTranslateMatrix:Landroid/graphics/Matrix;

.field protected final mZoomMatrix:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateInverse:Landroid/graphics/Matrix;

    .line 12
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateMatrix:Landroid/graphics/Matrix;

    .line 13
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mPrescaleMatrix:Landroid/graphics/Matrix;

    .line 14
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mImageMatrix:Landroid/graphics/Matrix;

    .line 15
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mZoomMatrix:Landroid/graphics/Matrix;

    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateInverseOutdated:Z

    .line 20
    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    return-void
.end method

.method private computeLocalPrescaleMatrix()V
    .locals 3

    .line 144
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mPrescaleMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mOriginalBitmap:Landroid/graphics/Bitmap;

    .line 146
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mOriginalBitmap:Landroid/graphics/Bitmap;

    .line 147
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 144
    invoke-virtual {p0, v0, v1, v2}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->computePrescaleMatrix(Landroid/graphics/Matrix;II)V

    return-void
.end method


# virtual methods
.method public applyImage()V
    .locals 1

    .line 66
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->reset()V

    .line 67
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->computeLocalPrescaleMatrix()V

    .line 68
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->resetTransforms()V

    .line 69
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->refresh()V

    return-void
.end method

.method protected computePrescaleMatrix(Landroid/graphics/Matrix;II)V
    .locals 3

    .line 124
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mOriginalBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 125
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 126
    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v0, v0

    int-to-float p2, p2

    div-float v2, v0, p2

    int-to-float v1, v1

    int-to-float p3, p3

    div-float/2addr v1, p3

    .line 131
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float p2, p2, v1

    sub-float p2, v0, p2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p2, v2

    mul-float p3, p3, v1

    sub-float/2addr v0, p3

    div-float/2addr v0, v2

    .line 134
    iget-object p3, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-object p3, p3, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->left:I

    int-to-float p3, p3

    add-float/2addr p2, p3

    .line 135
    iget-object p3, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-object p3, p3, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->top:I

    int-to-float p3, p3

    add-float/2addr v0, p3

    .line 138
    invoke-virtual {p1, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 139
    invoke-virtual {p1, p2, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 140
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->refresh()V

    return-void
.end method

.method public crop(I)Landroid/graphics/Bitmap;
    .locals 7

    .line 84
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 85
    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->inverse(Landroid/graphics/Matrix;Landroid/graphics/Matrix;)V

    .line 88
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 89
    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    invoke-static {v2, v1, v0}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->transformRect(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Matrix;)V

    .line 92
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge p1, v0, :cond_0

    int-to-float p1, p1

    int-to-float v0, v0

    div-float/2addr p1, v0

    .line 95
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    float-to-int v0, v0

    .line 96
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p1

    float-to-int p1, v2

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 99
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result p1

    .line 101
    :goto_0
    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mOriginalBitmap:Landroid/graphics/Bitmap;

    .line 103
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    .line 101
    invoke-static {v0, p1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 107
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 108
    iget-object v4, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mOriginalBitmap:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/Rect;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v6, v0, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 p1, 0x0

    invoke-virtual {v3, v4, v1, v5, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-object v2
.end method

.method public drawPreHighlight(Landroid/graphics/Canvas;)V
    .locals 3

    .line 57
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mOriginalBitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mImageMatrix:Landroid/graphics/Matrix;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getLargestImageSide()I
    .locals 2

    .line 51
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mOriginalBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 52
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mOriginalBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public onSelectionRectUpdated()V
    .locals 0

    .line 62
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->computeLocalPrescaleMatrix()V

    return-void
.end method

.method public pan(FF)V
    .locals 2

    .line 24
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->horizontalLock:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 25
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->verticalLock:Z

    if-eqz v0, :cond_1

    const/4 p2, 0x0

    :cond_1
    cmpl-float v0, p1, v1

    if-nez v0, :cond_2

    cmpl-float v0, p2, v1

    if-eqz v0, :cond_3

    .line 28
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    const/4 p1, 0x1

    .line 29
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateInverseOutdated:Z

    .line 30
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->refresh()V

    :cond_3
    return-void
.end method

.method protected refresh()V
    .locals 2

    .line 77
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mImageMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mPrescaleMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 78
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mImageMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mZoomMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 79
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mImageMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 80
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mHostView:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->invalidate()V

    return-void
.end method

.method public resetTransforms()V
    .locals 1

    .line 155
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 156
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateInverse:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 157
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mZoomMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 158
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->refresh()V

    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mOriginalBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public zoom(FFF)V
    .locals 8

    .line 36
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateInverseOutdated:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 37
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateInverse:Landroid/graphics/Matrix;

    invoke-static {v0, v2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->inverse(Landroid/graphics/Matrix;Landroid/graphics/Matrix;)V

    .line 38
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateInverseOutdated:Z

    :cond_0
    const/4 v0, 0x2

    .line 40
    new-array v5, v0, [F

    aput p2, v5, v1

    const/4 p2, 0x1

    aput p3, v5, p2

    .line 44
    new-array p3, v0, [F

    .line 45
    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mTranslateInverse:Landroid/graphics/Matrix;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v4, 0x0

    move-object v3, p3

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Matrix;->mapPoints([FI[FII)V

    .line 46
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->mZoomMatrix:Landroid/graphics/Matrix;

    aget v1, p3, v1

    aget p2, p3, p2

    invoke-virtual {v0, p1, p1, v1, p2}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 47
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->refresh()V

    return-void
.end method
