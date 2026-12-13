.class public Lcom/kdt/DefocusableScrollView;
.super Landroid/widget/ScrollView;
.source "DefocusableScrollView.java"


# instance fields
.field private mKeepFocusing:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 16
    iput-boolean p1, p0, Lcom/kdt/DefocusableScrollView;->mKeepFocusing:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 16
    iput-boolean p1, p0, Lcom/kdt/DefocusableScrollView;->mKeepFocusing:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 16
    iput-boolean p1, p0, Lcom/kdt/DefocusableScrollView;->mKeepFocusing:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x0

    .line 16
    iput-boolean p1, p0, Lcom/kdt/DefocusableScrollView;->mKeepFocusing:Z

    return-void
.end method


# virtual methods
.method protected computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/kdt/DefocusableScrollView;->mKeepFocusing:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 46
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->computeScrollDeltaToGetChildRectOnScreen(Landroid/graphics/Rect;)I

    move-result p1

    return p1
.end method

.method public isKeepFocusing()Z
    .locals 1

    .line 40
    iget-boolean v0, p0, Lcom/kdt/DefocusableScrollView;->mKeepFocusing:Z

    return v0
.end method

.method public setKeepFocusing(Z)V
    .locals 0

    .line 36
    iput-boolean p1, p0, Lcom/kdt/DefocusableScrollView;->mKeepFocusing:Z

    return-void
.end method
