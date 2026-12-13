.class public Lfr/spse/extended_view/ExtendedViewData;
.super Ljava/lang/Object;
.source "ExtendedViewData.java"


# instance fields
.field private mIntegerCompounds:[Z

.field private mPaddingCompounds:[I

.field private mSizeCompounds:[I

.field private final mView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 11
    new-array v0, v0, [Z

    fill-array-data v0, :array_0

    iput-object v0, p0, Lfr/spse/extended_view/ExtendedViewData;->mIntegerCompounds:[Z

    const/4 v0, -0x1

    .line 13
    filled-new-array {v0, v0, v0, v0}, [I

    move-result-object v0

    iput-object v0, p0, Lfr/spse/extended_view/ExtendedViewData;->mSizeCompounds:[I

    const/4 v0, 0x0

    .line 15
    filled-new-array {v0, v0, v0, v0}, [I

    move-result-object v0

    iput-object v0, p0, Lfr/spse/extended_view/ExtendedViewData;->mPaddingCompounds:[I

    .line 20
    iput-object p1, p0, Lfr/spse/extended_view/ExtendedViewData;->mView:Landroid/view/View;

    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method


# virtual methods
.method public getIntegerCompounds()[Z
    .locals 1

    .line 25
    iget-object v0, p0, Lfr/spse/extended_view/ExtendedViewData;->mIntegerCompounds:[Z

    return-object v0
.end method

.method public getPaddingCompounds()[I
    .locals 1

    .line 55
    iget-object v0, p0, Lfr/spse/extended_view/ExtendedViewData;->mPaddingCompounds:[I

    return-object v0
.end method

.method public getSizeCompounds()[I
    .locals 1

    .line 40
    iget-object v0, p0, Lfr/spse/extended_view/ExtendedViewData;->mSizeCompounds:[I

    return-object v0
.end method

.method public setIntegerCompound(IZ)V
    .locals 1

    .line 34
    iget-object v0, p0, Lfr/spse/extended_view/ExtendedViewData;->mIntegerCompounds:[Z

    aput-boolean p2, v0, p1

    .line 35
    iget-object p1, p0, Lfr/spse/extended_view/ExtendedViewData;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setIntegerCompounds([Z)V
    .locals 0

    .line 29
    iput-object p1, p0, Lfr/spse/extended_view/ExtendedViewData;->mIntegerCompounds:[Z

    .line 30
    iget-object p1, p0, Lfr/spse/extended_view/ExtendedViewData;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setPaddingCompound(II)V
    .locals 1

    .line 64
    iget-object v0, p0, Lfr/spse/extended_view/ExtendedViewData;->mPaddingCompounds:[I

    aput p2, v0, p1

    .line 65
    iget-object p1, p0, Lfr/spse/extended_view/ExtendedViewData;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setPaddingCompounds([I)V
    .locals 0

    .line 59
    iput-object p1, p0, Lfr/spse/extended_view/ExtendedViewData;->mPaddingCompounds:[I

    .line 60
    iget-object p1, p0, Lfr/spse/extended_view/ExtendedViewData;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setSizeCompound(II)V
    .locals 1

    .line 49
    iget-object v0, p0, Lfr/spse/extended_view/ExtendedViewData;->mSizeCompounds:[I

    aput p2, v0, p1

    .line 50
    iget-object p1, p0, Lfr/spse/extended_view/ExtendedViewData;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setSizeCompounds([I)V
    .locals 0

    .line 44
    iput-object p1, p0, Lfr/spse/extended_view/ExtendedViewData;->mSizeCompounds:[I

    .line 45
    iget-object p1, p0, Lfr/spse/extended_view/ExtendedViewData;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method
