.class public Lnet/kdt/pojavlaunch/colorselector/HueView;
.super Landroid/view/View;
.source "HueView.java"


# instance fields
.field private final blackPaint:Landroid/graphics/Paint;

.field private mGamma:Landroid/graphics/Bitmap;

.field private mHeight:F

.field private mHeightHueRatio:F

.field private mHueHeightRatio:F

.field private mHueSelectionListener:Lnet/kdt/pojavlaunch/colorselector/HueSelectionListener;

.field private mSelectionHue:F

.field private mWidth:F

.field private mWidthThird:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 20
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->blackPaint:Landroid/graphics/Paint;

    const/high16 p2, -0x1000000

    .line 31
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 32
    invoke-static {p2}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 54
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mGamma:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 55
    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mSelectionHue:F

    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mHueHeightRatio:F

    mul-float v0, v0, v1

    .line 56
    iget v5, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mWidthThird:F

    iget-object v7, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->blackPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object v2, p1

    move v4, v0

    move v6, v0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 57
    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mWidthThird:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v3, v1, v2

    iget v5, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mWidth:F

    iget-object v7, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->blackPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    int-to-float p1, p1

    .line 62
    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mWidth:F

    int-to-float p2, p2

    .line 63
    iput p2, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mHeight:F

    const/high16 p2, 0x40400000    # 3.0f

    div-float/2addr p1, p2

    .line 64
    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mWidthThird:F

    .line 65
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/HueView;->regenerateGammaBitmap()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 46
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mHeightHueRatio:F

    mul-float p1, p1, v0

    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mSelectionHue:F

    .line 47
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/HueView;->invalidate()V

    .line 48
    iget-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mHueSelectionListener:Lnet/kdt/pojavlaunch/colorselector/HueSelectionListener;

    if-eqz p1, :cond_0

    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mSelectionHue:F

    invoke-interface {p1, v0}, Lnet/kdt/pojavlaunch/colorselector/HueSelectionListener;->onHueSelected(F)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method protected regenerateGammaBitmap()V
    .locals 12

    .line 69
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mGamma:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 70
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 71
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/HueView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/HueView;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mGamma:Landroid/graphics/Bitmap;

    .line 72
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 73
    new-instance v7, Landroid/graphics/Canvas;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mGamma:Landroid/graphics/Bitmap;

    invoke-direct {v7, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 74
    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mHeight:F

    const/high16 v2, 0x43b40000    # 360.0f

    div-float v3, v2, v1

    iput v3, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mHeightHueRatio:F

    div-float/2addr v1, v2

    .line 75
    iput v1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mHueHeightRatio:F

    const/4 v1, 0x3

    .line 76
    new-array v8, v1, [F

    const/4 v9, 0x0

    const/4 v1, 0x0

    aput v1, v8, v9

    const/4 v2, 0x1

    const/high16 v10, 0x3f800000    # 1.0f

    aput v10, v8, v2

    const/4 v2, 0x2

    aput v10, v8, v2

    const/4 v11, 0x0

    .line 77
    :goto_0
    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mHeight:F

    cmpg-float v1, v11, v1

    if-gez v1, :cond_1

    .line 78
    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mHeightHueRatio:F

    mul-float v1, v1, v11

    aput v1, v8, v9

    .line 79
    invoke-static {v8}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v2, 0x0

    .line 80
    iget v4, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mWidth:F

    move-object v1, v7

    move v3, v11

    move v5, v11

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v11, v10

    goto :goto_0

    :cond_1
    return-void
.end method

.method public setHue(F)V
    .locals 0

    .line 39
    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mSelectionHue:F

    .line 40
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/HueView;->invalidate()V

    return-void
.end method

.method public setHueSelectionListener(Lnet/kdt/pojavlaunch/colorselector/HueSelectionListener;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/HueView;->mHueSelectionListener:Lnet/kdt/pojavlaunch/colorselector/HueSelectionListener;

    return-void
.end method
