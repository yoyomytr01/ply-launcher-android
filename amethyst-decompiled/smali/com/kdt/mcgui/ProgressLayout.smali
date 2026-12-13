.class public Lcom/kdt/mcgui/ProgressLayout;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "ProgressLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;
    }
.end annotation


# static fields
.field public static final AUTHENTICATE_MICROSOFT:Ljava/lang/String; = "authenticate_microsoft"

.field public static final DOWNLOAD_MINECRAFT:Ljava/lang/String; = "download_minecraft"

.field public static final DOWNLOAD_VERSION_LIST:Ljava/lang/String; = "download_verlist"

.field public static final EXTRACT_COMPONENTS:Ljava/lang/String; = "extract_components"

.field public static final EXTRACT_SINGLE_FILES:Ljava/lang/String; = "extract_single_files"

.field public static final INSTALL_MODPACK:Ljava/lang/String; = "install_modpack"

.field public static final UNPACK_RUNTIME:Ljava/lang/String; = "unpack_runtime"


# instance fields
.field private mFlipArrow:Landroid/widget/ImageView;

.field private mLinearLayout:Landroid/widget/LinearLayout;

.field private final mMap:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;",
            ">;"
        }
    .end annotation
.end field

.field private mTaskNumberDisplayer:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;)V

    .line 59
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/kdt/mcgui/ProgressLayout;->mMap:Ljava/util/ArrayList;

    .line 44
    invoke-direct {p0}, Lcom/kdt/mcgui/ProgressLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 59
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/kdt/mcgui/ProgressLayout;->mMap:Ljava/util/ArrayList;

    .line 48
    invoke-direct {p0}, Lcom/kdt/mcgui/ProgressLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 59
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/kdt/mcgui/ProgressLayout;->mMap:Ljava/util/ArrayList;

    .line 52
    invoke-direct {p0}, Lcom/kdt/mcgui/ProgressLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 59
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/kdt/mcgui/ProgressLayout;->mMap:Ljava/util/ArrayList;

    .line 56
    invoke-direct {p0}, Lcom/kdt/mcgui/ProgressLayout;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/kdt/mcgui/ProgressLayout;)Landroid/widget/LinearLayout;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/kdt/mcgui/ProgressLayout;->mLinearLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static clearProgress(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 108
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, -0x1

    invoke-static {p0, v1, v1, v0}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method

.method public static hasProcesses()Z
    .locals 1

    .line 77
    invoke-static {}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->getTaskCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private init()V
    .locals 2

    .line 82
    invoke-virtual {p0}, Lcom/kdt/mcgui/ProgressLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0d0065

    invoke-static {v0, v1, p0}, Lcom/kdt/mcgui/ProgressLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0a01a9

    .line 83
    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/ProgressLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/kdt/mcgui/ProgressLayout;->mLinearLayout:Landroid/widget/LinearLayout;

    const v0, 0x7f0a01aa

    .line 84
    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/ProgressLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/kdt/mcgui/ProgressLayout;->mTaskNumberDisplayer:Landroid/widget/TextView;

    const v0, 0x7f0a01a5

    .line 85
    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/ProgressLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/kdt/mcgui/ProgressLayout;->mFlipArrow:Landroid/widget/ImageView;

    .line 86
    invoke-virtual {p0}, Lcom/kdt/mcgui/ProgressLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06001e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/ProgressLayout;->setBackgroundColor(I)V

    .line 87
    invoke-virtual {p0, p0}, Lcom/kdt/mcgui/ProgressLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static setProgress(Ljava/lang/String;I)V
    .locals 3

    const/4 v0, 0x1

    .line 93
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, -0x1

    invoke-static {p0, p1, v1, v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method

.method public static varargs setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V
    .locals 0

    .line 98
    invoke-static {p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method

.method public static setProgress(Ljava/lang/String;ILjava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    .line 103
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, -0x1

    invoke-static {p0, p1, p2, v0}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public cleanUpObservers()V
    .locals 3

    .line 71
    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout;->mMap:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;

    .line 72
    iget-object v2, v1, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->progressKey:Ljava/lang/String;

    invoke-static {v2, v1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->removeListener(Ljava/lang/String;Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method synthetic lambda$onUpdateTaskCount$0$com-kdt-mcgui-ProgressLayout(I)V
    .locals 4

    .line 0
    if-lez p1, :cond_0

    .line 121
    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout;->mTaskNumberDisplayer:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/kdt/mcgui/ProgressLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const p1, 0x7f1001d3

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    invoke-virtual {p0, v3}, Lcom/kdt/mcgui/ProgressLayout;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 124
    invoke-virtual {p0, p1}, Lcom/kdt/mcgui/ProgressLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public observe(Ljava/lang/String;)V
    .locals 2

    .line 67
    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout;->mMap:Ljava/util/ArrayList;

    new-instance v1, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;

    invoke-direct {v1, p0, p1}, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;-><init>(Lcom/kdt/mcgui/ProgressLayout;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 113
    iget-object p1, p0, Lcom/kdt/mcgui/ProgressLayout;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 114
    iget-object p1, p0, Lcom/kdt/mcgui/ProgressLayout;->mFlipArrow:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout;->mLinearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const/high16 v0, 0x43340000    # 180.0f

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setRotation(F)V

    return-void
.end method

.method public onUpdateTaskCount(I)V
    .locals 1

    .line 119
    new-instance v0, Lcom/kdt/mcgui/ProgressLayout$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/kdt/mcgui/ProgressLayout$$ExternalSyntheticLambda0;-><init>(Lcom/kdt/mcgui/ProgressLayout;I)V

    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/ProgressLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
