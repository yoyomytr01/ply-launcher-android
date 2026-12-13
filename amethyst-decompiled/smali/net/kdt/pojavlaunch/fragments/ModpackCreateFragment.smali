.class public Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment;
.super Landroidx/fragment/app/Fragment;
.source "ModpackCreateFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "ModpackCreateFragment"


# direct methods
.method public constructor <init>()V
    .locals 1

    const v0, 0x7f0d002e

    .line 29
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    return-void
.end method

.method private tryInstall(Ljava/lang/Class;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroidx/fragment/app/Fragment;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 50
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->hasOnlineProfile()Z

    move-result v0

    if-nez v0, :cond_0

    .line 51
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->hasNoOnlineProfileDialog(Landroid/app/Activity;)V

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onViewCreated$0$net-kdt-pojavlaunch-fragments-ModpackCreateFragment(Landroid/view/View;)V
    .locals 1

    .line 35
    const-class p1, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;

    const-string v0, "SearchModFragment"

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment;->tryInstall(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$1$net-kdt-pojavlaunch-fragments-ModpackCreateFragment(Landroid/view/View;)V
    .locals 2

    .line 38
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    .line 39
    instance-of v0, p1, Lnet/kdt/pojavlaunch/LauncherActivity;

    if-eqz v0, :cond_1

    .line 41
    invoke-static {}, Lcom/kdt/mcgui/ProgressLayout;->hasProcesses()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f1001e9

    const/4 v1, 0x1

    .line 42
    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 45
    :cond_0
    check-cast p1, Lnet/kdt/pojavlaunch/LauncherActivity;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/LauncherActivity;->modpackImportLauncher:Landroidx/activity/result/ActivityResultLauncher;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void

    .line 40
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot import modpack without LauncherActivity"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const p2, 0x7f0a0068

    .line 34
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0069

    .line 37
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
