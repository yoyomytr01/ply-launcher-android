.class public abstract Lcom/kdt/SideDialogView;
.super Ljava/lang/Object;
.source "SideDialogView.java"


# instance fields
.field protected mDialogContent:Landroid/view/View;

.field private mDialogLayout:Landroid/view/ViewGroup;

.field protected mDisplaying:Z

.field private mEndButton:Landroid/widget/Button;

.field private mEndButtonListener:Landroid/view/View$OnClickListener;

.field private mEndButtonStringId:I

.field private mIsInstantiated:Z

.field private final mLayoutId:I

.field protected final mMargin:I

.field private final mParent:Landroid/view/ViewGroup;

.field private mScrollView:Lcom/kdt/DefocusableScrollView;

.field private mSideDialogAnimator:Landroid/animation/ObjectAnimator;

.field private mStartButton:Landroid/widget/Button;

.field private mStartButtonListener:Landroid/view/View$OnClickListener;

.field private mStartButtonStringId:I

.field private mTitleDivider:Landroid/view/View;

.field private mTitleStringId:I

.field private mTitleTextview:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;I)V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p0, Lcom/kdt/SideDialogView;->mDisplaying:Z

    .line 43
    iput-boolean v0, p0, Lcom/kdt/SideDialogView;->mIsInstantiated:Z

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070085

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, p0, Lcom/kdt/SideDialogView;->mMargin:I

    .line 57
    iput-object p2, p0, Lcom/kdt/SideDialogView;->mParent:Landroid/view/ViewGroup;

    .line 58
    iput p3, p0, Lcom/kdt/SideDialogView;->mLayoutId:I

    return-void
.end method

.method static synthetic access$000(Lcom/kdt/SideDialogView;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/kdt/SideDialogView;->deflateLayout()V

    return-void
.end method

.method private deflateLayout()V
    .locals 2

    .line 130
    iget-boolean v0, p0, Lcom/kdt/SideDialogView;->mIsInstantiated:Z

    if-nez v0, :cond_0

    .line 131
    const-string v0, "SideDialogView"

    const-string v1, "Layout not inflated"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->removeAllUpdateListeners()V

    .line 136
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->removeAllListeners()V

    .line 138
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mParent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 139
    iput-boolean v0, p0, Lcom/kdt/SideDialogView;->mIsInstantiated:Z

    const/4 v0, 0x0

    .line 141
    iput-object v0, p0, Lcom/kdt/SideDialogView;->mScrollView:Lcom/kdt/DefocusableScrollView;

    .line 142
    iput-object v0, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    .line 143
    iput-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    .line 144
    iput-object v0, p0, Lcom/kdt/SideDialogView;->mDialogContent:Landroid/view/View;

    .line 145
    iput-object v0, p0, Lcom/kdt/SideDialogView;->mTitleTextview:Landroid/widget/TextView;

    .line 146
    iput-object v0, p0, Lcom/kdt/SideDialogView;->mTitleDivider:Landroid/view/View;

    .line 147
    iput-object v0, p0, Lcom/kdt/SideDialogView;->mStartButton:Landroid/widget/Button;

    .line 148
    iput-object v0, p0, Lcom/kdt/SideDialogView;->mEndButton:Landroid/widget/Button;

    return-void
.end method

.method private inflateLayout()V
    .locals 5

    .line 90
    iget-boolean v0, p0, Lcom/kdt/SideDialogView;->mIsInstantiated:Z

    if-eqz v0, :cond_0

    .line 91
    const-string v0, "SideDialogView"

    const-string v1, "Layout already inflated"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d002a

    iget-object v2, p0, Lcom/kdt/SideDialogView;->mParent:Landroid/view/ViewGroup;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    const v1, 0x7f0a01e0

    .line 97
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/DefocusableScrollView;

    iput-object v0, p0, Lcom/kdt/SideDialogView;->mScrollView:Lcom/kdt/DefocusableScrollView;

    .line 98
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    const v1, 0x7f0a01e1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/kdt/SideDialogView;->mStartButton:Landroid/widget/Button;

    .line 99
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    const v1, 0x7f0a01df

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/kdt/SideDialogView;->mEndButton:Landroid/widget/Button;

    .line 100
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    const v1, 0x7f0a01e3

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/kdt/SideDialogView;->mTitleTextview:Landroid/widget/TextView;

    .line 101
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    const v1, 0x7f0a01e2

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/kdt/SideDialogView;->mTitleDivider:Landroid/view/View;

    .line 103
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mParent:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget v1, p0, Lcom/kdt/SideDialogView;->mLayoutId:I

    iget-object v2, p0, Lcom/kdt/SideDialogView;->mScrollView:Lcom/kdt/DefocusableScrollView;

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 104
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mScrollView:Lcom/kdt/DefocusableScrollView;

    invoke-virtual {v0, v3}, Lcom/kdt/DefocusableScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/kdt/SideDialogView;->mDialogContent:Landroid/view/View;

    .line 107
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mParent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 109
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    new-array v1, v4, [F

    const/4 v2, 0x0

    aput v2, v1, v3

    const-string/jumbo v2, "x"

    invoke-static {v0, v2, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0x258

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    .line 110
    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 112
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setElevation(F)V

    .line 113
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setTranslationZ(F)V

    .line 115
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 116
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080058

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 119
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700db

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setX(F)V

    .line 120
    iput-boolean v4, p0, Lcom/kdt/SideDialogView;->mIsInstantiated:Z

    .line 123
    iget v0, p0, Lcom/kdt/SideDialogView;->mTitleStringId:I

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lcom/kdt/SideDialogView;->setTitle(I)V

    .line 124
    :cond_1
    iget v0, p0, Lcom/kdt/SideDialogView;->mStartButtonStringId:I

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/kdt/SideDialogView;->mStartButtonListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v0, v1}, Lcom/kdt/SideDialogView;->setStartButtonListener(ILandroid/view/View$OnClickListener;)V

    .line 125
    :cond_2
    iget v0, p0, Lcom/kdt/SideDialogView;->mEndButtonStringId:I

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/kdt/SideDialogView;->mEndButtonListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v0, v1}, Lcom/kdt/SideDialogView;->setEndButtonListener(ILandroid/view/View$OnClickListener;)V

    :cond_3
    return-void
.end method

.method private setButton(Landroid/widget/Button;ILandroid/view/View$OnClickListener;)V
    .locals 0

    .line 83
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(I)V

    .line 84
    invoke-virtual {p1, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p2, 0x0

    .line 85
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public final appear(Z)V
    .locals 1

    .line 157
    iget-boolean v0, p0, Lcom/kdt/SideDialogView;->mIsInstantiated:Z

    if-nez v0, :cond_0

    .line 158
    invoke-direct {p0}, Lcom/kdt/SideDialogView;->inflateLayout()V

    .line 159
    invoke-virtual {p0}, Lcom/kdt/SideDialogView;->onInflate()V

    .line 163
    :cond_0
    invoke-virtual {p0}, Lcom/kdt/SideDialogView;->onAppear()V

    .line 164
    new-instance v0, Lcom/kdt/SideDialogView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/kdt/SideDialogView$$ExternalSyntheticLambda0;-><init>(Lcom/kdt/SideDialogView;Z)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final disappear(Z)V
    .locals 6

    .line 192
    iget-boolean v0, p0, Lcom/kdt/SideDialogView;->mIsInstantiated:Z

    if-nez v0, :cond_0

    .line 193
    const-string p1, "SideDialogView"

    const-string v0, "Layout not inflated"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 197
    :cond_0
    iget-boolean v0, p0, Lcom/kdt/SideDialogView;->mDisplaying:Z

    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    .line 199
    invoke-virtual {p0}, Lcom/kdt/SideDialogView;->onDisappear()V

    .line 200
    invoke-virtual {p0}, Lcom/kdt/SideDialogView;->onDestroy()V

    .line 201
    invoke-direct {p0}, Lcom/kdt/SideDialogView;->deflateLayout()V

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x0

    .line 206
    iput-boolean v0, p0, Lcom/kdt/SideDialogView;->mDisplaying:Z

    .line 207
    invoke-virtual {p0}, Lcom/kdt/SideDialogView;->isAtRight()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eqz v1, :cond_3

    .line 208
    iget-object v1, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v5, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getWidth()I

    move-result v5

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/kdt/SideDialogView;->mMargin:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v5, v5

    new-array v3, v3, [F

    aput v4, v3, v0

    aput v5, v3, v2

    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    goto :goto_0

    .line 210
    :cond_3
    iget-object v1, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    iget v4, p0, Lcom/kdt/SideDialogView;->mMargin:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getWidth()I

    move-result v5

    neg-int v5, v5

    int-to-float v5, v5

    new-array v3, v3, [F

    aput v4, v3, v0

    aput v5, v3, v2

    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    :goto_0
    if-eqz p1, :cond_4

    .line 213
    invoke-virtual {p0}, Lcom/kdt/SideDialogView;->onDisappear()V

    .line 214
    invoke-virtual {p0}, Lcom/kdt/SideDialogView;->onDestroy()V

    .line 215
    iget-object p1, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    new-instance v0, Lcom/kdt/SideDialogView$1;

    invoke-direct {v0, p0}, Lcom/kdt/SideDialogView$1;-><init>(Lcom/kdt/SideDialogView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 223
    :cond_4
    iget-object p1, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method protected final isAtRight()Z
    .locals 3

    .line 182
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getX()F

    move-result v0

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final isDisplaying()Z
    .locals 1

    .line 228
    iget-boolean v0, p0, Lcom/kdt/SideDialogView;->mDisplaying:Z

    return v0
.end method

.method synthetic lambda$appear$0$com-kdt-SideDialogView(Z)V
    .locals 6

    .line 0
    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz p1, :cond_1

    .line 166
    iget-boolean p1, p0, Lcom/kdt/SideDialogView;->mDisplaying:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/kdt/SideDialogView;->isAtRight()Z

    move-result p1

    if-nez p1, :cond_3

    .line 167
    :cond_0
    iget-object p1, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v5, p0, Lcom/kdt/SideDialogView;->mScrollView:Lcom/kdt/DefocusableScrollView;

    invoke-virtual {v5}, Lcom/kdt/DefocusableScrollView;->getWidth()I

    move-result v5

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/kdt/SideDialogView;->mMargin:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    new-array v1, v1, [F

    aput v3, v1, v0

    aput v4, v1, v2

    invoke-virtual {p1, v1}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    .line 168
    iget-object p1, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    .line 169
    iput-boolean v2, p0, Lcom/kdt/SideDialogView;->mDisplaying:Z

    goto :goto_0

    .line 172
    :cond_1
    iget-boolean p1, p0, Lcom/kdt/SideDialogView;->mDisplaying:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/kdt/SideDialogView;->isAtRight()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 173
    :cond_2
    iget-object p1, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    iget-object v3, p0, Lcom/kdt/SideDialogView;->mDialogLayout:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    iget v4, p0, Lcom/kdt/SideDialogView;->mMargin:I

    int-to-float v4, v4

    new-array v1, v1, [F

    aput v3, v1, v0

    aput v4, v1, v2

    invoke-virtual {p1, v1}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    .line 174
    iget-object p1, p0, Lcom/kdt/SideDialogView;->mSideDialogAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    .line 175
    iput-boolean v2, p0, Lcom/kdt/SideDialogView;->mDisplaying:Z

    :cond_3
    :goto_0
    return-void
.end method

.method protected onAppear()V
    .locals 0

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    return-void
.end method

.method protected onDisappear()V
    .locals 0

    return-void
.end method

.method protected onInflate()V
    .locals 0

    return-void
.end method

.method public final setEndButtonListener(ILandroid/view/View$OnClickListener;)V
    .locals 1

    .line 77
    iput p1, p0, Lcom/kdt/SideDialogView;->mEndButtonStringId:I

    .line 78
    iput-object p2, p0, Lcom/kdt/SideDialogView;->mEndButtonListener:Landroid/view/View$OnClickListener;

    .line 79
    iget-boolean v0, p0, Lcom/kdt/SideDialogView;->mIsInstantiated:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/kdt/SideDialogView;->mEndButton:Landroid/widget/Button;

    invoke-direct {p0, v0, p1, p2}, Lcom/kdt/SideDialogView;->setButton(Landroid/widget/Button;ILandroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public final setStartButtonListener(ILandroid/view/View$OnClickListener;)V
    .locals 1

    .line 71
    iput p1, p0, Lcom/kdt/SideDialogView;->mStartButtonStringId:I

    .line 72
    iput-object p2, p0, Lcom/kdt/SideDialogView;->mStartButtonListener:Landroid/view/View$OnClickListener;

    .line 73
    iget-boolean v0, p0, Lcom/kdt/SideDialogView;->mIsInstantiated:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/kdt/SideDialogView;->mStartButton:Landroid/widget/Button;

    invoke-direct {p0, v0, p1, p2}, Lcom/kdt/SideDialogView;->setButton(Landroid/widget/Button;ILandroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setTitle(I)V
    .locals 1

    .line 62
    iput p1, p0, Lcom/kdt/SideDialogView;->mTitleStringId:I

    .line 63
    iget-boolean v0, p0, Lcom/kdt/SideDialogView;->mIsInstantiated:Z

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lcom/kdt/SideDialogView;->mTitleTextview:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 65
    iget-object p1, p0, Lcom/kdt/SideDialogView;->mTitleTextview:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 66
    iget-object p1, p0, Lcom/kdt/SideDialogView;->mTitleDivider:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method
