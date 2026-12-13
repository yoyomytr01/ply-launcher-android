.class public Lnet/kdt/pojavlaunch/colorselector/AlphaView;
.super Landroid/view/View;
.source "AlphaView.java"


# instance fields
.field private mAlphaDiv:F

.field private mAlphaSelectionListener:Lnet/kdt/pojavlaunch/colorselector/AlphaSelectionListener;

.field private final mBlackPaint:Landroid/graphics/Paint;

.field private final mCheckerboardDrawable:Landroid/graphics/drawable/Drawable;

.field private mScreenDiv:F

.field private mSelectedAlpha:I

.field private final mShaderPaint:Landroid/graphics/Paint;

.field private final mViewSize:Landroid/graphics/RectF;

.field private mWidthThird:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    invoke-static {}, Ltop/defaults/checkerboarddrawable/CheckerboardDrawable;->create()Ltop/defaults/checkerboarddrawable/CheckerboardDrawable;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mCheckerboardDrawable:Landroid/graphics/drawable/Drawable;

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mShaderPaint:Landroid/graphics/Paint;

    .line 26
    new-instance p1, Landroid/graphics/RectF;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, p2, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mViewSize:Landroid/graphics/RectF;

    .line 34
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mBlackPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x40400000    # 3.0f

    .line 35
    invoke-static {p2}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 p2, -0x1000000

    .line 36
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 69
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mCheckerboardDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 70
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mViewSize:Landroid/graphics/RectF;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mShaderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 71
    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mSelectedAlpha:I

    int-to-float v0, v0

    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mScreenDiv:F

    mul-float v0, v0, v1

    .line 72
    iget v5, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mWidthThird:F

    iget-object v7, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mBlackPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object v2, p1

    move v4, v0

    move v6, v0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 73
    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mWidthThird:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v3, v1, v2

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->getRight()I

    move-result v1

    int-to-float v5, v1

    iget-object v7, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mBlackPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 8

    .line 59
    iget-object p3, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mViewSize:Landroid/graphics/RectF;

    int-to-float p1, p1

    iput p1, p3, Landroid/graphics/RectF;->right:F

    .line 60
    iget-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mViewSize:Landroid/graphics/RectF;

    int-to-float v4, p2

    iput v4, p1, Landroid/graphics/RectF;->bottom:F

    .line 61
    iget-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mShaderPaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/LinearGradient;

    const/4 v6, -0x1

    sget-object v7, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 62
    iget-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mViewSize:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    const/high16 p2, 0x437f0000    # 255.0f

    div-float p1, p2, p1

    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mAlphaDiv:F

    .line 63
    iget-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mViewSize:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    div-float/2addr p1, p2

    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mScreenDiv:F

    .line 64
    iget-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mViewSize:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    const/high16 p2, 0x40400000    # 3.0f

    div-float/2addr p1, p2

    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mWidthThird:F

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 51
    iget v0, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mAlphaDiv:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    mul-float v0, v0, p1

    const/4 p1, 0x0

    const/high16 v1, 0x437f0000    # 255.0f

    invoke-static {v0, p1, v1}, Landroidx/core/math/MathUtils;->clamp(FFF)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mSelectedAlpha:I

    .line 52
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mAlphaSelectionListener:Lnet/kdt/pojavlaunch/colorselector/AlphaSelectionListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/colorselector/AlphaSelectionListener;->onAlphaSelected(I)V

    .line 53
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method public setAlpha(I)V
    .locals 0

    .line 44
    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mSelectedAlpha:I

    .line 45
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->invalidate()V

    return-void
.end method

.method public setAlphaSelectionListener(Lnet/kdt/pojavlaunch/colorselector/AlphaSelectionListener;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/AlphaView;->mAlphaSelectionListener:Lnet/kdt/pojavlaunch/colorselector/AlphaSelectionListener;

    return-void
.end method
