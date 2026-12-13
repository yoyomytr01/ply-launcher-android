.class public Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;
.super Landroid/view/View;
.source "SVRectangleView.java"


# instance fields
.field private final mColorPaint:Landroid/graphics/Paint;

.field private mFingerPosX:F

.field private mFingerPosY:F

.field private mHeightInverted:F

.field private final mPointerPaint:Landroid/graphics/Paint;

.field private final mPointerSize:F

.field mRectSelectionListener:Lnet/kdt/pojavlaunch/colorselector/RectangleSelectionListener;

.field private mSvRectangle:Landroid/graphics/Bitmap;

.field private mViewSize:Landroid/graphics/RectF;

.field private mWidthInverted:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 32
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 21
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mColorPaint:Landroid/graphics/Paint;

    .line 22
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mPointerPaint:Landroid/graphics/Paint;

    const/high16 v0, -0x1000000

    .line 33
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 34
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p1, 0x40c00000    # 6.0f

    .line 35
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result p1

    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mPointerSize:F

    .line 36
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p1, 0x40400000    # 3.0f

    .line 37
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method


# virtual methods
.method protected drawPointer(Landroid/graphics/Canvas;FF)V
    .locals 9

    .line 74
    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mPointerSize:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v2, v0, v1

    add-float v4, v2, p2

    add-float v6, v0, p2

    iget-object v8, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mPointerPaint:Landroid/graphics/Paint;

    move-object v3, p1

    move v5, p3

    move v7, p3

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 75
    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mPointerSize:F

    mul-float v2, v0, v1

    sub-float v4, p2, v2

    sub-float v6, p2, v0

    iget-object v8, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mPointerPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 76
    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mPointerSize:F

    mul-float v2, v0, v1

    add-float v5, v2, p3

    add-float v7, v0, p3

    iget-object v8, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mPointerPaint:Landroid/graphics/Paint;

    move v4, p2

    move v6, p2

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 77
    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mPointerSize:F

    mul-float v1, v1, v0

    sub-float v4, p3, v1

    sub-float v6, p3, v0

    iget-object v7, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mPointerPaint:Landroid/graphics/Paint;

    move-object v2, p1

    move v3, p2

    move v5, p2

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 82
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 83
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mViewSize:Landroid/graphics/RectF;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mColorPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 84
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mSvRectangle:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 85
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mViewSize:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosX:F

    mul-float v0, v0, v1

    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mViewSize:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosY:F

    mul-float v1, v1, v2

    invoke-virtual {p0, p1, v0, v1}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->drawPointer(Landroid/graphics/Canvas;FF)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2

    .line 90
    new-instance p3, Landroid/graphics/RectF;

    int-to-float p4, p1

    int-to-float v0, p2

    const/4 v1, 0x0

    invoke-direct {p3, v1, v1, p4, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p3, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mViewSize:Landroid/graphics/RectF;

    .line 91
    iget p3, p3, Landroid/graphics/RectF;->right:F

    const/high16 p4, 0x3f800000    # 1.0f

    div-float p3, p4, p3

    iput p3, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mWidthInverted:F

    .line 92
    iget-object p3, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mViewSize:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->bottom:F

    div-float/2addr p4, p3

    iput p4, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mHeightInverted:F

    if-lez p1, :cond_0

    if-lez p2, :cond_0

    .line 94
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->regenerateRectangle()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 43
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 44
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 45
    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mWidthInverted:F

    mul-float v0, v0, v1

    iput v0, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosX:F

    .line 46
    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mHeightInverted:F

    mul-float p1, p1, v1

    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosY:F

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-gez v3, :cond_0

    .line 48
    iput v2, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosX:F

    goto :goto_0

    :cond_0
    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 49
    iput v1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosX:F

    :cond_1
    :goto_0
    cmpg-float v0, p1, v2

    if-gez v0, :cond_2

    .line 51
    iput v2, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosY:F

    goto :goto_1

    :cond_2
    cmpl-float p1, p1, v1

    if-lez p1, :cond_3

    .line 52
    iput v1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosY:F

    .line 54
    :cond_3
    :goto_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mRectSelectionListener:Lnet/kdt/pojavlaunch/colorselector/RectangleSelectionListener;

    if-eqz p1, :cond_4

    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosY:F

    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosX:F

    invoke-interface {p1, v0, v1}, Lnet/kdt/pojavlaunch/colorselector/RectangleSelectionListener;->onLuminosityIntensityChanged(FF)V

    .line 55
    :cond_4
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method protected regenerateRectangle()V
    .locals 19

    move-object/from16 v0, p0

    .line 98
    invoke-virtual/range {p0 .. p0}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->getWidth()I

    move-result v1

    .line 99
    invoke-virtual/range {p0 .. p0}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->getHeight()I

    move-result v2

    .line 100
    iget-object v3, v0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mSvRectangle:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    .line 101
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 102
    :cond_0
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mSvRectangle:Landroid/graphics/Bitmap;

    .line 103
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 104
    new-instance v4, Landroid/graphics/Canvas;

    iget-object v5, v0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mSvRectangle:Landroid/graphics/Bitmap;

    invoke-direct {v4, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float v10, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float v15, v10, v2

    int-to-float v14, v1

    div-float v9, v14, v2

    .line 107
    new-instance v1, Landroid/graphics/LinearGradient;

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v12, 0x0

    const/16 v16, -0x1

    move-object v11, v1

    move v13, v15

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 108
    iget-object v1, v0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mViewSize:Landroid/graphics/RectF;

    invoke-virtual {v4, v1, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 109
    new-instance v1, Landroid/graphics/LinearGradient;

    const/4 v12, 0x0

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v8, 0x0

    const/high16 v11, -0x1000000

    move-object v6, v1

    move v7, v9

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 110
    iget-object v1, v0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mViewSize:Landroid/graphics/RectF;

    invoke-virtual {v4, v1, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public setColor(IZ)V
    .locals 1

    .line 66
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mColorPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz p2, :cond_0

    .line 67
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setLuminosityIntensity(FF)V
    .locals 0

    .line 60
    iput p2, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosX:F

    .line 61
    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mFingerPosY:F

    .line 62
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->invalidate()V

    return-void
.end method

.method public setRectSelectionListener(Lnet/kdt/pojavlaunch/colorselector/RectangleSelectionListener;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/SVRectangleView;->mRectSelectionListener:Lnet/kdt/pojavlaunch/colorselector/RectangleSelectionListener;

    return-void
.end method
