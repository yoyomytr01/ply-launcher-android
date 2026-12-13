.class public final synthetic Lfr/spse/extended_view/ExtendedView$-CC;
.super Ljava/lang/Object;
.source "ExtendedView.java"


# direct methods
.method public static $default$getAttributes(Lfr/spse/extended_view/ExtendedView;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5
    .param p0, "_this"    # Lfr/spse/extended_view/ExtendedView;

    .line 0
    if-nez p2, :cond_0

    return-void

    .line 26
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object v0, Lfr/spse/extended_view/R$styleable;->ExtendedView:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 28
    :try_start_0
    sget p2, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableStartIntegerScaling:I

    .line 29
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    sget v0, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableTopIntegerScaling:I

    .line 30
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    sget v2, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableEndIntegerScaling:I

    .line 31
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    sget v3, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableBottomIntegerScaling:I

    .line 32
    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    const/4 v4, 0x4

    new-array v4, v4, [Z

    aput-boolean p2, v4, v1

    const/4 p2, 0x1

    aput-boolean v0, v4, p2

    const/4 p2, 0x2

    aput-boolean v2, v4, p2

    const/4 p2, 0x3

    aput-boolean v3, v4, p2

    .line 34
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->getExtendedViewData()Lfr/spse/extended_view/ExtendedViewData;

    move-result-object p2

    invoke-virtual {p2, v4}, Lfr/spse/extended_view/ExtendedViewData;->setIntegerCompounds([Z)V

    .line 36
    sget p2, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableStartSize:I

    const/4 v0, -0x1

    .line 37
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    sget v1, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableTopSize:I

    .line 38
    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    sget v2, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableEndSize:I

    .line 39
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    sget v3, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableBottomSize:I

    .line 40
    invoke-virtual {p1, v3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    filled-new-array {p2, v1, v2, v3}, [I

    move-result-object p2

    .line 42
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->getExtendedViewData()Lfr/spse/extended_view/ExtendedViewData;

    move-result-object v1

    invoke-virtual {v1, p2}, Lfr/spse/extended_view/ExtendedViewData;->setSizeCompounds([I)V

    .line 44
    sget p2, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableStartPadding:I

    .line 45
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    sget v1, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableTopPadding:I

    .line 46
    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    sget v2, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableEndPadding:I

    .line 47
    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    sget v3, Lfr/spse/extended_view/R$styleable;->ExtendedView_drawableBottomPadding:I

    .line 48
    invoke-virtual {p1, v3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    filled-new-array {p2, v1, v2, v0}, [I

    move-result-object p2

    .line 50
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->getExtendedViewData()Lfr/spse/extended_view/ExtendedViewData;

    move-result-object v0

    invoke-virtual {v0, p2}, Lfr/spse/extended_view/ExtendedViewData;->setPaddingCompounds([I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 53
    throw p2
.end method

.method public static $default$initExtendedView(Lfr/spse/extended_view/ExtendedView;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p0, "_this"    # Lfr/spse/extended_view/ExtendedView;

    .line 19
    invoke-interface {p0, p1, p2}, Lfr/spse/extended_view/ExtendedView;->getAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 20
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->postProcessDrawables()V

    return-void
.end method

.method public static $default$makeDrawableIntegerScaled(Lfr/spse/extended_view/ExtendedView;Landroid/graphics/drawable/Drawable;)V
    .locals 1
    .param p0, "_this"    # Lfr/spse/extended_view/ExtendedView;

    .line 0
    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 114
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setDither(Z)V

    .line 115
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setFilterBitmap(Z)V

    return-void
.end method

.method public static $default$makeDrawablesIntegerScaled(Lfr/spse/extended_view/ExtendedView;)V
    .locals 7
    .param p0, "_this"    # Lfr/spse/extended_view/ExtendedView;

    .line 104
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->getExtendedViewData()Lfr/spse/extended_view/ExtendedViewData;

    move-result-object v0

    invoke-virtual {v0}, Lfr/spse/extended_view/ExtendedViewData;->getIntegerCompounds()[Z

    move-result-object v0

    .line 105
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->getCompoundsDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v5, v1, v3

    .line 106
    aget-boolean v6, v0, v4

    if-eqz v6, :cond_0

    invoke-interface {p0, v5}, Lfr/spse/extended_view/ExtendedView;->makeDrawableIntegerScaled(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static $default$postProcessDrawables(Lfr/spse/extended_view/ExtendedView;)V
    .locals 1
    .param p0, "_this"    # Lfr/spse/extended_view/ExtendedView;

    .line 57
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->getExtendedViewData()Lfr/spse/extended_view/ExtendedViewData;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 58
    :cond_0
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->makeDrawablesIntegerScaled()V

    .line 59
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->scaleDrawablesToDesiredSize()V

    return-void
.end method

.method public static $default$scaleDrawablesToDesiredSize(Lfr/spse/extended_view/ExtendedView;)V
    .locals 13
    .param p0, "_this"    # Lfr/spse/extended_view/ExtendedView;

    .line 63
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->getCompoundsDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 64
    invoke-interface {p0}, Lfr/spse/extended_view/ExtendedView;->getExtendedViewData()Lfr/spse/extended_view/ExtendedViewData;

    move-result-object v1

    invoke-virtual {v1}, Lfr/spse/extended_view/ExtendedViewData;->getSizeCompounds()[I

    move-result-object v1

    .line 67
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 69
    array-length v3, v0

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, -0x1

    :goto_0
    if-ge v6, v3, :cond_4

    aget-object v9, v0, v6

    const/4 v10, 0x1

    add-int/2addr v8, v10

    .line 71
    aget v11, v1, v8

    if-eq v11, v4, :cond_3

    if-nez v9, :cond_0

    goto :goto_2

    .line 72
    :cond_0
    invoke-virtual {v9, v2}, Landroid/graphics/drawable/Drawable;->copyBounds(Landroid/graphics/Rect;)V

    .line 74
    iget v11, v2, Landroid/graphics/Rect;->right:I

    aget v12, v1, v8

    if-eq v11, v12, :cond_3

    iget v11, v2, Landroid/graphics/Rect;->bottom:I

    aget v12, v1, v8

    if-eq v11, v12, :cond_3

    .line 76
    iget v7, v2, Landroid/graphics/Rect;->right:I

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v2, Landroid/graphics/Rect;->right:I

    .line 77
    iget v7, v2, Landroid/graphics/Rect;->bottom:I

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v2, Landroid/graphics/Rect;->bottom:I

    .line 79
    iget v7, v2, Landroid/graphics/Rect;->right:I

    iget v11, v2, Landroid/graphics/Rect;->bottom:I

    if-ne v7, v11, :cond_1

    .line 80
    aget v7, v1, v8

    iput v7, v2, Landroid/graphics/Rect;->bottom:I

    .line 81
    aget v7, v1, v8

    iput v7, v2, Landroid/graphics/Rect;->right:I

    goto :goto_1

    .line 84
    :cond_1
    iget v7, v2, Landroid/graphics/Rect;->right:I

    iget v11, v2, Landroid/graphics/Rect;->bottom:I

    if-le v7, v11, :cond_2

    .line 85
    iget v7, v2, Landroid/graphics/Rect;->bottom:I

    aget v11, v1, v8

    mul-int v7, v7, v11

    iget v11, v2, Landroid/graphics/Rect;->right:I

    div-int/2addr v7, v11

    iput v7, v2, Landroid/graphics/Rect;->bottom:I

    .line 86
    aget v7, v1, v8

    iput v7, v2, Landroid/graphics/Rect;->right:I

    goto :goto_1

    .line 88
    :cond_2
    iget v7, v2, Landroid/graphics/Rect;->right:I

    aget v11, v1, v8

    mul-int v7, v7, v11

    iget v11, v2, Landroid/graphics/Rect;->bottom:I

    div-int/2addr v7, v11

    iput v7, v2, Landroid/graphics/Rect;->right:I

    .line 89
    aget v7, v1, v8

    iput v7, v2, Landroid/graphics/Rect;->bottom:I

    .line 93
    :goto_1
    iget v7, v2, Landroid/graphics/Rect;->right:I

    iget v11, v2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v9, v5, v5, v7, v11}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v7, 0x1

    :cond_3
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_4
    if-eqz v7, :cond_5

    .line 98
    invoke-interface {p0, v0}, Lfr/spse/extended_view/ExtendedView;->setCompoundsDrawables([Landroid/graphics/drawable/Drawable;)V

    :cond_5
    return-void
.end method
