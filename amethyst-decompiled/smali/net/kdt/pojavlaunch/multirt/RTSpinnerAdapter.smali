.class public Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;
.super Ljava/lang/Object;
.source "RTSpinnerAdapter.java"

# interfaces
.implements Landroid/widget/SpinnerAdapter;


# instance fields
.field final mContext:Landroid/content/Context;

.field final mRuntimes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/multirt/Runtime;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/multirt/Runtime;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;->mRuntimes:Ljava/util/List;

    .line 23
    new-instance v0, Lnet/kdt/pojavlaunch/multirt/Runtime;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "<Default>"

    const-string v4, ""

    invoke-direct {v0, v3, v4, v1, v2}, Lnet/kdt/pojavlaunch/multirt/Runtime;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 24
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 25
    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 36
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;->mRuntimes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 90
    invoke-virtual {p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 41
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;->mRuntimes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 46
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;->mRuntimes:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/multirt/Runtime;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public getItemViewType(I)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    goto :goto_0

    .line 59
    :cond_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0d003f

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 61
    :goto_0
    iget-object p3, p0, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;->mRuntimes:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lnet/kdt/pojavlaunch/multirt/Runtime;

    .line 62
    iget-object v1, p0, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;->mRuntimes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne p1, v1, :cond_1

    .line 63
    move-object p1, p2

    check-cast p1, Landroid/widget/TextView;

    iget-object p3, p3, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 65
    :cond_1
    move-object p1, p2

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p3, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    const-string v3, ".tar.xz"

    const-string v4, ""

    .line 66
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 67
    iget-object v3, p3, Lnet/kdt/pojavlaunch/multirt/Runtime;->versionString:Ljava/lang/String;

    if-nez v3, :cond_2

    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v3, 0x7f100160

    invoke-virtual {p3, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    :cond_2
    iget-object p3, p3, Lnet/kdt/pojavlaunch/multirt/Runtime;->versionString:Ljava/lang/String;

    :goto_1
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v0

    aput-object p3, v3, v2

    .line 65
    const-string p3, "%s - %s"

    invoke-static {p3, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-object p2
.end method

.method public getViewTypeCount()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public hasStableIds()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 85
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;->mRuntimes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public registerDataSetObserver(Landroid/database/DataSetObserver;)V
    .locals 0

    return-void
.end method

.method public unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
    .locals 0

    return-void
.end method
