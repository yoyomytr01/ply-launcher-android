.class public Lnet/kdt/pojavlaunch/fragments/SearchModFragment;
.super Landroidx/fragment/app/Fragment;
.source "SearchModFragment.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final TAG:Ljava/lang/String; = "SearchModFragment"


# instance fields
.field private mDefaultTextColor:Landroid/content/res/ColorStateList;

.field private mFilterButton:Landroid/widget/ImageButton;

.field private mModItemAdapter:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

.field private mOverlay:Landroid/view/View;

.field private final mOverlayPositionListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

.field private mOverlayTopCache:F

.field private mRecyclerview:Landroidx/recyclerview/widget/RecyclerView;

.field private mSearchEditText:Landroid/widget/EditText;

.field private final mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

.field private mSearchProgressBar:Landroid/widget/ProgressBar;

.field private mStatusTextView:Landroid/widget/TextView;

.field private modpackApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const v0, 0x7f0d0034

    .line 56
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    .line 36
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$1;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$1;-><init>(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mOverlayPositionListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    .line 57
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    const/4 v1, 0x1

    .line 58
    iput-boolean v1, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->isModpack:Z

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)Landroid/view/View;
    .locals 0

    .line 30
    iget-object p0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mOverlay:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)F
    .locals 0

    .line 30
    iget p0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mOverlayTopCache:F

    return p0
.end method

.method private displayFilterDialog()V
    .locals 2

    .line 142
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0d0027

    .line 143
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 144
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    .line 147
    new-instance v1, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 171
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method static synthetic lambda$displayFilterDialog$3(Landroid/widget/TextView;Ljava/lang/String;Z)V
    .locals 0

    .line 157
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$displayFilterDialog$4(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 157
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda6;-><init>(Landroid/widget/TextView;)V

    const/4 p0, 0x1

    invoke-static {p1, p0, v0}, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog;->open(Landroid/content/Context;ZLnet/kdt/pojavlaunch/profiles/VersionSelectorListener;)V

    return-void
.end method

.method private searchMods(Ljava/lang/String;)V
    .locals 2

    .line 136
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchProgressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 137
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    iput-object p1, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->name:Ljava/lang/String;

    .line 138
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mModItemAdapter:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->performSearchQuery(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$displayFilterDialog$5$net-kdt-pojavlaunch-fragments-SearchModFragment(Landroid/widget/TextView;Landroid/content/DialogInterface;Landroid/view/View;)V
    .locals 0

    .line 164
    iget-object p3, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p3, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->mcVersion:Ljava/lang/String;

    .line 165
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->searchMods(Ljava/lang/String;)V

    .line 166
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method synthetic lambda$displayFilterDialog$6$net-kdt-pojavlaunch-fragments-SearchModFragment(Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;)V
    .locals 3

    .line 0
    const v0, 0x7f0a01cf

    .line 148
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0a01cb

    .line 149
    invoke-virtual {p1, v1}, Landroidx/appcompat/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const v2, 0x7f0a01c7

    .line 150
    invoke-virtual {p1, v2}, Landroidx/appcompat/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 157
    new-instance v2, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->mcVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    new-instance v1, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0, p2}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;Landroid/widget/TextView;Landroid/content/DialogInterface;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$0$net-kdt-pojavlaunch-fragments-SearchModFragment(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 89
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->searchMods(Ljava/lang/String;)V

    .line 90
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$onViewCreated$1$net-kdt-pojavlaunch-fragments-SearchModFragment()V
    .locals 5

    .line 95
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mOverlay:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 96
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mRecyclerview:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getPaddingLeft()I

    move-result v2

    iget-object v3, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mRecyclerview:Landroidx/recyclerview/widget/RecyclerView;

    .line 97
    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I

    move-result v3

    add-int/2addr v3, v0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mRecyclerview:Landroidx/recyclerview/widget/RecyclerView;

    .line 98
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getPaddingRight()I

    move-result v0

    iget-object v4, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mRecyclerview:Landroidx/recyclerview/widget/RecyclerView;

    .line 99
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I

    move-result v4

    .line 96
    invoke-virtual {v1, v2, v3, v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setPadding(IIII)V

    return-void
.end method

.method synthetic lambda$onViewCreated$2$net-kdt-pojavlaunch-fragments-SearchModFragment(Landroid/view/View;)V
    .locals 0

    .line 101
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->displayFilterDialog()V

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 2

    .line 63
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    .line 64
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;

    const v1, 0x7f100075

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->modpackApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    return-void
.end method

.method public onDestroyView()V
    .locals 2

    .line 108
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 109
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mModItemAdapter:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->removeTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V

    .line 110
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mRecyclerview:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mOverlayPositionListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method public onSearchError(I)V
    .locals 2

    .line 121
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchProgressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 122
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mStatusTextView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 129
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mStatusTextView:Landroid/widget/TextView;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mDefaultTextColor:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 130
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mStatusTextView:Landroid/widget/TextView;

    const v0, 0x7f1001da

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 125
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mStatusTextView:Landroid/widget/TextView;

    const/high16 v0, -0x10000

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mStatusTextView:Landroid/widget/TextView;

    const v0, 0x7f1001d9

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    :goto_0
    return-void
.end method

.method public onSearchFinished()V
    .locals 2

    .line 115
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchProgressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 116
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mStatusTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    .line 70
    new-instance p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->modpackApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    invoke-direct {p2, v0, v1, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;-><init>(Landroid/content/res/Resources;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;)V

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mModItemAdapter:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    .line 71
    invoke-static {p2}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->addTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V

    .line 72
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f070357

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    iput p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mOverlayTopCache:F

    const p2, 0x7f0a01cd

    .line 74
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mOverlay:Landroid/view/View;

    const p2, 0x7f0a01c8

    .line 75
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchEditText:Landroid/widget/EditText;

    const p2, 0x7f0a01ce

    .line 76
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchProgressBar:Landroid/widget/ProgressBar;

    const p2, 0x7f0a01ca

    .line 77
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mRecyclerview:Landroidx/recyclerview/widget/RecyclerView;

    const p2, 0x7f0a01d0

    .line 78
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mStatusTextView:Landroid/widget/TextView;

    const p2, 0x7f0a01c9

    .line 79
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mFilterButton:Landroid/widget/ImageButton;

    .line 81
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mStatusTextView:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mDefaultTextColor:Landroid/content/res/ColorStateList;

    .line 83
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mRecyclerview:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 84
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mRecyclerview:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mModItemAdapter:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 86
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mRecyclerview:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mOverlayPositionListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 88
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mSearchEditText:Landroid/widget/EditText;

    new-instance p2, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 94
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mOverlay:Landroid/view/View;

    new-instance p2, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 101
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->mFilterButton:Landroid/widget/ImageButton;

    new-instance p2, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 103
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->searchMods(Ljava/lang/String;)V

    return-void
.end method
