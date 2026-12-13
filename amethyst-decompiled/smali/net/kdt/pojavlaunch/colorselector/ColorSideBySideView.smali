.class public Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;
.super Landroid/view/View;
.source "ColorSideBySideView.java"


# instance fields
.field private mAlphaColor:I

.field private final mCheckerboardDrawable:Ltop/defaults/checkerboarddrawable/CheckerboardDrawable;

.field private mColor:I

.field private mHalfHeight:F

.field private mHeight:F

.field private final mPaint:Landroid/graphics/Paint;

.field private mWidth:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 15
    invoke-static {}, Ltop/defaults/checkerboarddrawable/CheckerboardDrawable;->create()Ltop/defaults/checkerboarddrawable/CheckerboardDrawable;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mCheckerboardDrawable:Ltop/defaults/checkerboarddrawable/CheckerboardDrawable;

    .line 23
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mPaint:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 34
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mCheckerboardDrawable:Ltop/defaults/checkerboarddrawable/CheckerboardDrawable;

    invoke-virtual {v0, p1}, Ltop/defaults/checkerboarddrawable/CheckerboardDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 35
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 36
    iget v5, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mWidth:F

    iget v6, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mHalfHeight:F

    iget-object v7, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 37
    iget-object v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mAlphaColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 38
    iget v4, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mHalfHeight:F

    iget v5, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mWidth:F

    iget v6, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mHeight:F

    iget-object v7, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    int-to-float p2, p2

    const/high16 p3, 0x40000000    # 2.0f

    div-float p3, p2, p3

    .line 43
    iput p3, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mHalfHeight:F

    int-to-float p1, p1

    .line 44
    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mWidth:F

    .line 45
    iput p2, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mHeight:F

    return-void
.end method

.method public setColor(I)V
    .locals 1

    const/16 v0, 0xff

    .line 27
    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/colorselector/ColorSelector;->setAlpha(II)I

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mColor:I

    .line 28
    iput p1, p0, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->mAlphaColor:I

    .line 29
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/colorselector/ColorSideBySideView;->invalidate()V

    return-void
.end method
