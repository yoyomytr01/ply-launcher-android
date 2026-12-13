.class public Lcom/kdt/LoggerView;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "LoggerView.java"


# instance fields
.field private mLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

.field private mLogTextView:Landroid/widget/TextView;

.field private mLogToggle:Landroid/widget/ToggleButton;

.field private mScrollView:Lcom/kdt/DefocusableScrollView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 30
    invoke-direct {p0, p1, v0}, Lcom/kdt/LoggerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 35
    invoke-direct {p0}, Lcom/kdt/LoggerView;->init()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 49
    invoke-virtual {p0}, Lcom/kdt/LoggerView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0d0062

    invoke-static {v0, v1, p0}, Lcom/kdt/LoggerView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0a0093

    .line 50
    invoke-virtual {p0, v0}, Lcom/kdt/LoggerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/kdt/LoggerView;->mLogTextView:Landroid/widget/TextView;

    .line 51
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 53
    iget-object v0, p0, Lcom/kdt/LoggerView;->mLogTextView:Landroid/widget/TextView;

    const v1, 0x7fffffff

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 54
    iget-object v0, p0, Lcom/kdt/LoggerView;->mLogTextView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 55
    iget-object v0, p0, Lcom/kdt/LoggerView;->mLogTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const v0, 0x7f0a0092

    .line 58
    invoke-virtual {p0, v0}, Lcom/kdt/LoggerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/kdt/LoggerView;->mLogToggle:Landroid/widget/ToggleButton;

    .line 59
    new-instance v1, Lcom/kdt/LoggerView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kdt/LoggerView$$ExternalSyntheticLambda0;-><init>(Lcom/kdt/LoggerView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 69
    iget-object v0, p0, Lcom/kdt/LoggerView;->mLogToggle:Landroid/widget/ToggleButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    const v0, 0x7f0a014f

    .line 72
    invoke-virtual {p0, v0}, Lcom/kdt/LoggerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    .line 73
    new-instance v1, Lcom/kdt/LoggerView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/kdt/LoggerView$$ExternalSyntheticLambda1;-><init>(Lcom/kdt/LoggerView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0a0090

    .line 76
    invoke-virtual {p0, v0}, Lcom/kdt/LoggerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/DefocusableScrollView;

    iput-object v0, p0, Lcom/kdt/LoggerView;->mScrollView:Lcom/kdt/DefocusableScrollView;

    const/4 v1, 0x1

    .line 77
    invoke-virtual {v0, v1}, Lcom/kdt/DefocusableScrollView;->setKeepFocusing(Z)V

    const v0, 0x7f0a0091

    .line 80
    invoke-virtual {p0, v0}, Lcom/kdt/LoggerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    .line 81
    new-instance v2, Lcom/kdt/LoggerView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/kdt/LoggerView$$ExternalSyntheticLambda2;-><init>(Lcom/kdt/LoggerView;)V

    invoke-virtual {v0, v2}, Landroid/widget/ToggleButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 87
    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 90
    new-instance v0, Lcom/kdt/LoggerView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/kdt/LoggerView$$ExternalSyntheticLambda3;-><init>(Lcom/kdt/LoggerView;)V

    iput-object v0, p0, Lcom/kdt/LoggerView;->mLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

    return-void
.end method


# virtual methods
.method synthetic lambda$init$0$com-kdt-LoggerView(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 61
    iget-object p1, p0, Lcom/kdt/LoggerView;->mLogTextView:Landroid/widget/TextView;

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p2, :cond_1

    .line 63
    iget-object p1, p0, Lcom/kdt/LoggerView;->mLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Logger;->addLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V

    goto :goto_1

    .line 65
    :cond_1
    iget-object p1, p0, Lcom/kdt/LoggerView;->mLogTextView:Landroid/widget/TextView;

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    iget-object p1, p0, Lcom/kdt/LoggerView;->mLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Logger;->removeLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V

    :goto_1
    return-void
.end method

.method synthetic lambda$init$1$com-kdt-LoggerView(Landroid/view/View;)V
    .locals 0

    .line 0
    const/16 p1, 0x8

    .line 73
    invoke-virtual {p0, p1}, Lcom/kdt/LoggerView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$init$2$com-kdt-LoggerView(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 0
    if-eqz p2, :cond_0

    .line 83
    iget-object p1, p0, Lcom/kdt/LoggerView;->mScrollView:Lcom/kdt/DefocusableScrollView;

    const/16 v0, 0x82

    invoke-virtual {p1, v0}, Lcom/kdt/DefocusableScrollView;->fullScroll(I)Z

    .line 84
    :cond_0
    iget-object p1, p0, Lcom/kdt/LoggerView;->mScrollView:Lcom/kdt/DefocusableScrollView;

    invoke-virtual {p1, p2}, Lcom/kdt/DefocusableScrollView;->setKeepFocusing(Z)V

    return-void
.end method

.method synthetic lambda$init$3$com-kdt-LoggerView(Ljava/lang/String;)V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/kdt/LoggerView;->mLogTextView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 94
    iget-object p1, p0, Lcom/kdt/LoggerView;->mScrollView:Lcom/kdt/DefocusableScrollView;

    invoke-virtual {p1}, Lcom/kdt/DefocusableScrollView;->isKeepFocusing()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/kdt/LoggerView;->mScrollView:Lcom/kdt/DefocusableScrollView;

    const/16 v0, 0x82

    invoke-virtual {p1, v0}, Lcom/kdt/DefocusableScrollView;->fullScroll(I)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$init$4$com-kdt-LoggerView(Ljava/lang/String;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/kdt/LoggerView;->mLogTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 92
    :cond_0
    new-instance v0, Lcom/kdt/LoggerView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/kdt/LoggerView$$ExternalSyntheticLambda4;-><init>(Lcom/kdt/LoggerView;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/kdt/LoggerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 40
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V

    .line 42
    iget-object v0, p0, Lcom/kdt/LoggerView;->mLogToggle:Landroid/widget/ToggleButton;

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    return-void
.end method
