.class public Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;
.super Landroid/widget/LinearLayout;
.source "ActionRow.java"


# static fields
.field public static final SIDE_AUTO:I = 0x4

.field public static final SIDE_BOTTOM:I = 0x3

.field public static final SIDE_LEFT:I = 0x0

.field public static final SIDE_RIGHT:I = 0x2

.field public static final SIDE_TOP:I = 0x1


# instance fields
.field private final actionButtons:[Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;

.field private mFollowedView:Landroid/view/View;

.field public final mFollowedViewListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private final mSide:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 36
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow$1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedViewListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    const/4 p1, 0x3

    .line 48
    new-array p1, p1, [Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->actionButtons:[Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;

    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    const/4 p1, 0x4

    .line 50
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mSide:I

    .line 30
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 36
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow$1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedViewListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    const/4 p1, 0x3

    .line 48
    new-array p1, p1, [Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->actionButtons:[Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;

    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    const/4 p1, 0x4

    .line 50
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mSide:I

    .line 33
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->init()V

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;)Landroid/view/View;
    .locals 0

    .line 21
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setNewPosition()V

    return-void
.end method

.method private getXPosition(I)F
    .locals 2

    if-nez p1, :cond_0

    .line 92
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result p1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p1, v0

    return p1

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 94
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p1, v0

    return p1

    .line 96
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr p1, v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    sub-float/2addr p1, v0

    return p1
.end method

.method private getYPosition(I)F
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 102
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p1, v0

    return p1

    :cond_0
    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 104
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr p1, v0

    return p1

    .line 106
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr p1, v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    sub-float/2addr p1, v0

    return p1
.end method

.method private init()V
    .locals 8

    const/high16 v0, 0x41300000    # 11.0f

    .line 54
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setTranslationZ(F)V

    const/16 v0, 0x8

    .line 55
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setVisibility(I)V

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setOrientation(I)V

    .line 57
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 59
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070179

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    const/4 v3, -0x2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 57
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->actionButtons:[Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/handleview/DeleteButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/handleview/DeleteButton;-><init>(Landroid/content/Context;)V

    aput-object v2, v1, v0

    .line 63
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->actionButtons:[Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 64
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->actionButtons:[Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 67
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->actionButtons:[Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 68
    check-cast v4, Landroid/view/View;

    .line 69
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v0, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v4, v5}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/high16 v0, 0x40a00000    # 5.0f

    .line 72
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setElevation(F)V

    return-void
.end method

.method private pickSide()I
    .locals 6

    .line 119
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    const/4 v1, 0x4

    if-nez v0, :cond_0

    return v1

    .line 123
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/4 v1, 0x1

    .line 127
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getYPosition(I)F

    move-result v2

    .line 128
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getHeight()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v0, v4

    cmpl-float v0, v3, v0

    if-lez v0, :cond_2

    goto :goto_0

    .line 130
    :cond_2
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    div-float/2addr v0, v5

    cmpg-float v0, v2, v0

    if-gez v0, :cond_3

    const/4 v1, 0x3

    :cond_3
    :goto_0
    return v1
.end method

.method private setNewPosition()V
    .locals 4

    .line 111
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 112
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->pickSide()I

    move-result v0

    .line 114
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getXPosition(I)F

    move-result v1

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Landroidx/core/math/MathUtils;->clamp(FFF)F

    move-result v1

    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setX(F)V

    .line 115
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->getYPosition(I)F

    move-result v0

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setY(F)V

    return-void
.end method


# virtual methods
.method public hide()V
    .locals 2

    .line 138
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 139
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedViewListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :cond_0
    const/16 v0, 0x8

    .line 140
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setVisibility(I)V

    return-void
.end method

.method public setFollowedButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 6

    .line 76
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 77
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedViewListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 79
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->actionButtons:[Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 80
    invoke-interface {v4, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;->setFollowedView(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    .line 81
    move-object v5, v4

    check-cast v5, Landroid/view/View;

    invoke-interface {v4}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;->shouldBeVisible()Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    const/16 v4, 0x8

    :goto_1
    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 84
    :cond_2
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setVisibility(I)V

    .line 85
    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedView:Landroid/view/View;

    if-eqz p1, :cond_3

    .line 87
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->mFollowedViewListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :cond_3
    return-void
.end method
