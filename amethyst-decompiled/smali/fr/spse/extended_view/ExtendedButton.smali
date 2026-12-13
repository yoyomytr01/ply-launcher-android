.class public Lfr/spse/extended_view/ExtendedButton;
.super Landroid/widget/Button;
.source "ExtendedButton.java"

# interfaces
.implements Lfr/spse/extended_view/ExtendedView;


# instance fields
.field private mExtendedViewData:Lfr/spse/extended_view/ExtendedViewData;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 18
    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance v0, Lfr/spse/extended_view/ExtendedViewData;

    invoke-direct {v0, p0}, Lfr/spse/extended_view/ExtendedViewData;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lfr/spse/extended_view/ExtendedButton;->mExtendedViewData:Lfr/spse/extended_view/ExtendedViewData;

    const/4 v0, 0x0

    .line 19
    invoke-virtual {p0, p1, v0}, Lfr/spse/extended_view/ExtendedButton;->initExtendedView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 23
    invoke-direct {p0, p1, p2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 14
    new-instance v0, Lfr/spse/extended_view/ExtendedViewData;

    invoke-direct {v0, p0}, Lfr/spse/extended_view/ExtendedViewData;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lfr/spse/extended_view/ExtendedButton;->mExtendedViewData:Lfr/spse/extended_view/ExtendedViewData;

    .line 24
    invoke-virtual {p0, p1, p2}, Lfr/spse/extended_view/ExtendedButton;->initExtendedView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 14
    new-instance p3, Lfr/spse/extended_view/ExtendedViewData;

    invoke-direct {p3, p0}, Lfr/spse/extended_view/ExtendedViewData;-><init>(Landroid/view/View;)V

    iput-object p3, p0, Lfr/spse/extended_view/ExtendedButton;->mExtendedViewData:Lfr/spse/extended_view/ExtendedViewData;

    .line 29
    invoke-virtual {p0, p1, p2}, Lfr/spse/extended_view/ExtendedButton;->initExtendedView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public synthetic getAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lfr/spse/extended_view/ExtendedView$-CC;->$default$getAttributes(Lfr/spse/extended_view/ExtendedView;Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public getCompoundsDrawables()[Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 76
    invoke-virtual {p0}, Lfr/spse/extended_view/ExtendedButton;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getExtendedViewData()Lfr/spse/extended_view/ExtendedViewData;
    .locals 1

    .line 71
    iget-object v0, p0, Lfr/spse/extended_view/ExtendedButton;->mExtendedViewData:Lfr/spse/extended_view/ExtendedViewData;

    return-object v0
.end method

.method public synthetic initExtendedView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lfr/spse/extended_view/ExtendedView$-CC;->$default$initExtendedView(Lfr/spse/extended_view/ExtendedView;Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public synthetic makeDrawableIntegerScaled(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    invoke-static {p0, p1}, Lfr/spse/extended_view/ExtendedView$-CC;->$default$makeDrawableIntegerScaled(Lfr/spse/extended_view/ExtendedView;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public synthetic makeDrawablesIntegerScaled()V
    .locals 0

    invoke-static {p0}, Lfr/spse/extended_view/ExtendedView$-CC;->$default$makeDrawablesIntegerScaled(Lfr/spse/extended_view/ExtendedView;)V

    return-void
.end method

.method public synthetic postProcessDrawables()V
    .locals 0

    invoke-static {p0}, Lfr/spse/extended_view/ExtendedView$-CC;->$default$postProcessDrawables(Lfr/spse/extended_view/ExtendedView;)V

    return-void
.end method

.method public synthetic scaleDrawablesToDesiredSize()V
    .locals 0

    invoke-static {p0}, Lfr/spse/extended_view/ExtendedView$-CC;->$default$scaleDrawablesToDesiredSize(Lfr/spse/extended_view/ExtendedView;)V

    return-void
.end method

.method public setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 34
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Button;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 35
    invoke-virtual {p0}, Lfr/spse/extended_view/ExtendedButton;->postProcessDrawables()V

    return-void
.end method

.method public setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 52
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Button;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 53
    invoke-virtual {p0}, Lfr/spse/extended_view/ExtendedButton;->postProcessDrawables()V

    return-void
.end method

.method public setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
    .locals 0

    .line 58
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Button;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 59
    invoke-virtual {p0}, Lfr/spse/extended_view/ExtendedButton;->postProcessDrawables()V

    return-void
.end method

.method public setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 64
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Button;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 65
    invoke-virtual {p0}, Lfr/spse/extended_view/ExtendedButton;->postProcessDrawables()V

    return-void
.end method

.method public setCompoundDrawablesWithIntrinsicBounds(IIII)V
    .locals 0

    .line 40
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Button;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V

    .line 41
    invoke-virtual {p0}, Lfr/spse/extended_view/ExtendedButton;->postProcessDrawables()V

    return-void
.end method

.method public setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 46
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/Button;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 47
    invoke-virtual {p0}, Lfr/spse/extended_view/ExtendedButton;->postProcessDrawables()V

    return-void
.end method

.method public setCompoundsDrawables([Landroid/graphics/drawable/Drawable;)V
    .locals 4

    const/4 v0, 0x0

    .line 81
    aget-object v0, p1, v0

    const/4 v1, 0x1

    aget-object v1, p1, v1

    const/4 v2, 0x2

    aget-object v2, p1, v2

    const/4 v3, 0x3

    aget-object p1, p1, v3

    invoke-virtual {p0, v0, v1, v2, p1}, Lfr/spse/extended_view/ExtendedButton;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
