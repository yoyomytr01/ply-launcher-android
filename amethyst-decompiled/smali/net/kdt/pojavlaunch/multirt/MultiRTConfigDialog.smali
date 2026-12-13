.class public Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;
.super Ljava/lang/Object;
.source "MultiRTConfigDialog.java"


# instance fields
.field private mDialog:Landroid/app/AlertDialog;

.field private mDialogView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$prepare$0(Landroidx/activity/result/ActivityResultLauncher;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p1, 0x0

    .line 45
    invoke-virtual {p0, p1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$prepare$1(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;Landroid/widget/Button;Landroid/view/View;)V
    .locals 1

    .line 53
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->getIsEditing()Z

    move-result p2

    xor-int/lit8 v0, p2, 0x1

    .line 54
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->setIsEditing(Z)V

    if-nez p2, :cond_0

    const p0, 0x7f100158

    goto :goto_0

    :cond_0
    const p0, 0x7f10015b

    .line 55
    :goto_0
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setText(I)V

    return-void
.end method

.method static synthetic lambda$prepare$2(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;Landroid/content/DialogInterface;)V
    .locals 1

    .line 51
    check-cast p1, Landroid/app/AlertDialog;

    const/4 v0, -0x3

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    .line 52
    new-instance v0, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;Landroid/widget/Button;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public get()Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;
    .locals 0

    return-object p0
.end method

.method public prepare(Landroid/content/Context;Landroidx/activity/result/ActivityResultLauncher;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 36
    new-instance v0, Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->mDialogView:Landroidx/recyclerview/widget/RecyclerView;

    .line 37
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 38
    new-instance v0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;-><init>()V

    .line 39
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->get()Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->setDialog(Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;)V

    .line 40
    iget-object v1, p0, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->mDialogView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 42
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p1, 0x7f10015a

    .line 43
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v1, p0, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->mDialogView:Landroidx/recyclerview/widget/RecyclerView;

    .line 44
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2}, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog$$ExternalSyntheticLambda1;-><init>(Landroidx/activity/result/ActivityResultLauncher;)V

    const p2, 0x7f100156

    .line 45
    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const p2, 0x7f10015b

    const/4 v1, 0x0

    .line 46
    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 47
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->mDialog:Landroid/app/AlertDialog;

    .line 50
    new-instance p2, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog$$ExternalSyntheticLambda2;

    invoke-direct {p2, v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;)V

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-void
.end method

.method public refresh()V
    .locals 1

    .line 26
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->mDialogView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 27
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public show()V
    .locals 1

    .line 20
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->refresh()V

    .line 21
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
