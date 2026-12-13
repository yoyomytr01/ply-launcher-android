.class public Lnet/kdt/pojavlaunch/imgcropper/CropperView;
.super Landroid/view/View;
.source "CropperView.java"


# instance fields
.field public horizontalLock:Z

.field private mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

.field private mHighlightThickness:F

.field private mLastDistance:F

.field private mLastTouchX:F

.field private mLastTouchY:F

.field private mLastTrackedPointer:I

.field private final mSelectionHighlight:Landroid/graphics/RectF;

.field private mSelectionPadding:F

.field private mSelectionPaint:Landroid/graphics/Paint;

.field protected final mSelectionRect:Landroid/graphics/Rect;

.field public verticalLock:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 22
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionHighlight:Landroid/graphics/RectF;

    .line 23
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    const/high16 p1, -0x40800000    # -1.0f

    .line 27
    iput p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastDistance:F

    .line 31
    sget-object p1, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->DUMMY:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    .line 35
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 22
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionHighlight:Landroid/graphics/RectF;

    .line 23
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    const/high16 p1, -0x40800000    # -1.0f

    .line 27
    iput p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastDistance:F

    .line 31
    sget-object p1, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->DUMMY:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    .line 40
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 22
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionHighlight:Landroid/graphics/RectF;

    .line 23
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    const/high16 p1, -0x40800000    # -1.0f

    .line 27
    iput p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastDistance:F

    .line 31
    sget-object p1, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->DUMMY:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    .line 45
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->init()V

    return-void
.end method

.method private findPointerIndex(Landroid/view/MotionEvent;I)I
    .locals 2

    const/4 v0, 0x0

    .line 136
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 137
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    if-ne v1, p2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private pickDesiredDimension(III)I
    .locals 1

    const/high16 v0, -0x80000000

    if-eq p1, v0, :cond_1

    const/high16 v0, 0x40000000    # 2.0f

    if-eq p1, v0, :cond_0

    return p3

    :cond_0
    return p2

    .line 187
    :cond_1
    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method


# virtual methods
.method public crop(I)Landroid/graphics/Bitmap;
    .locals 1

    .line 209
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->crop(I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    const/4 v0, 0x0

    .line 62
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    .line 63
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    .line 64
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    const/high16 v4, -0x40800000    # -1.0f

    const/4 v5, 0x1

    if-le v3, v5, :cond_1

    .line 67
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    .line 68
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float v3, v0, v1

    mul-float v3, v3, v3

    sub-float v6, p1, v2

    mul-float v6, v6, v6

    add-float/2addr v3, v6

    float-to-double v6, v3

    .line 71
    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-float v3, v6

    .line 72
    iget v6, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastDistance:F

    cmpl-float v4, v6, v4

    if-eqz v4, :cond_0

    sub-float v4, v3, v6

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    add-float/2addr v2, p1

    div-float/2addr v2, v0

    .line 77
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    const/high16 v0, 0x3f800000    # 1.0f

    const v6, 0x3ba3d70a    # 0.005f

    mul-float v4, v4, v6

    add-float/2addr v4, v0

    invoke-interface {p1, v4, v1, v2}, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->zoom(FFF)V

    .line 79
    :cond_0
    iput v3, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastDistance:F

    return v5

    .line 84
    :cond_1
    iput v4, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastDistance:F

    .line 89
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    if-eqz v3, :cond_5

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2

    goto :goto_1

    .line 99
    :cond_2
    iget v3, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastTrackedPointer:I

    invoke-direct {p0, p1, v3}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->findPointerIndex(Landroid/view/MotionEvent;I)I

    move-result v3

    if-lez v3, :cond_3

    .line 104
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    .line 105
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    :cond_3
    const/4 v4, -0x1

    if-eq v3, v4, :cond_4

    .line 109
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    iget v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastTouchX:F

    sub-float v0, v1, v0

    iget v3, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastTouchY:F

    sub-float v3, v2, v3

    invoke-interface {p1, v0, v3}, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->pan(FF)V

    goto :goto_0

    .line 112
    :cond_4
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastTrackedPointer:I

    .line 114
    :goto_0
    iput v1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastTouchX:F

    .line 115
    iput v2, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastTouchY:F

    goto :goto_1

    .line 91
    :cond_5
    iput v1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastTouchX:F

    .line 92
    iput v2, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastTouchY:F

    .line 95
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastTrackedPointer:I

    :goto_1
    return v5
.end method

.method protected init()V
    .locals 2

    .line 48
    new-instance v0, Ltop/defaults/checkerboarddrawable/CheckerboardDrawable$Builder;

    invoke-direct {v0}, Ltop/defaults/checkerboarddrawable/CheckerboardDrawable$Builder;-><init>()V

    invoke-virtual {v0}, Ltop/defaults/checkerboarddrawable/CheckerboardDrawable$Builder;->build()Ltop/defaults/checkerboarddrawable/CheckerboardDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x41c00000    # 24.0f

    .line 49
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionPadding:F

    const/high16 v0, 0x40400000    # 3.0f

    .line 50
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mHighlightThickness:F

    .line 51
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionPaint:Landroid/graphics/Paint;

    const v1, -0xbbbbbc

    .line 52
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 53
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionPaint:Landroid/graphics/Paint;

    iget v1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mHighlightThickness:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 56
    iget v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mHighlightThickness:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iput v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mHighlightThickness:F

    .line 57
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 122
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 123
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 124
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->drawPreHighlight(Landroid/graphics/Canvas;)V

    .line 125
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 126
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionHighlight:Landroid/graphics/RectF;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 165
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 166
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v2, 0x40000000    # 2.0f

    if-ne v0, v2, :cond_0

    if-ne v1, v2, :cond_0

    .line 169
    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->setMeasuredDimension(II)V

    return-void

    .line 172
    :cond_0
    iget-object v3, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    invoke-interface {v3}, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->getLargestImageSide()I

    move-result v3

    if-ne v0, v2, :cond_1

    move v3, p1

    :cond_1
    if-ne v1, v2, :cond_2

    move v3, p2

    .line 176
    :cond_2
    invoke-direct {p0, v0, p1, v3}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->pickDesiredDimension(III)I

    move-result p1

    .line 177
    invoke-direct {p0, v1, p2, v3}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->pickDesiredDimension(III)I

    move-result p2

    .line 175
    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 144
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 145
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p3

    int-to-float p3, p3

    iget p4, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionPadding:F

    sub-float/2addr p3, p4

    float-to-int p3, p3

    sub-int/2addr p1, p3

    .line 147
    div-int/lit8 p1, p1, 0x2

    sub-int/2addr p2, p3

    .line 148
    div-int/lit8 p2, p2, 0x2

    .line 149
    iget-object p4, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    iput p1, p4, Landroid/graphics/Rect;->left:I

    .line 150
    iget-object p4, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    iput p2, p4, Landroid/graphics/Rect;->top:I

    .line 151
    iget-object p4, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    add-int/2addr p1, p3

    iput p1, p4, Landroid/graphics/Rect;->right:I

    .line 152
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    add-int/2addr p2, p3

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    .line 153
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->onSelectionRectUpdated()V

    .line 157
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionHighlight:Landroid/graphics/RectF;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    int-to-float p2, p2

    iget p3, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mHighlightThickness:F

    sub-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->left:F

    .line 158
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionHighlight:Landroid/graphics/RectF;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->top:I

    int-to-float p2, p2

    iget p3, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mHighlightThickness:F

    add-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->top:F

    .line 159
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionHighlight:Landroid/graphics/RectF;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->right:I

    int-to-float p2, p2

    iget p3, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mHighlightThickness:F

    add-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->right:F

    .line 160
    iget-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionHighlight:Landroid/graphics/RectF;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mSelectionRect:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    int-to-float p2, p2

    iget p3, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mHighlightThickness:F

    sub-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 132
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected reset()V
    .locals 1

    const/high16 v0, -0x40800000    # -1.0f

    .line 206
    iput v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mLastDistance:F

    return-void
.end method

.method public resetTransforms()V
    .locals 1

    .line 200
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->resetTransforms()V

    return-void
.end method

.method public setCropperBehaviour(Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->mCropperBehaviour:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    .line 196
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->onSelectionRectUpdated()V

    return-void
.end method
