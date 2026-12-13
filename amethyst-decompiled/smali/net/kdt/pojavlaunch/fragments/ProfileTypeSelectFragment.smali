.class public Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;
.super Landroidx/fragment/app/Fragment;
.source "ProfileTypeSelectFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "ProfileTypeSelectFragment"


# direct methods
.method public constructor <init>()V
    .locals 1

    const v0, 0x7f0d0037

    .line 21
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Landroidx/fragment/app/Fragment;-><init>(I)V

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

    .line 55
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->hasOnlineProfile()Z

    move-result v0

    if-nez v0, :cond_0

    .line 56
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->hasNoOnlineProfileDialog(Landroid/app/Activity;)V

    goto :goto_0

    .line 58
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onViewCreated$0$net-kdt-pojavlaunch-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 3

    .line 30
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;

    new-instance v1, Landroid/os/Bundle;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/os/Bundle;-><init>(I)V

    const-string v2, "ProfileEditorFragment"

    invoke-static {p1, v0, v2, v1}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$1$net-kdt-pojavlaunch-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 1

    .line 37
    const-class p1, Lnet/kdt/pojavlaunch/fragments/OptiFineInstallFragment;

    const-string v0, "OptiFineInstallFragment"

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->tryInstall(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$2$net-kdt-pojavlaunch-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 1

    .line 39
    const-class p1, Lnet/kdt/pojavlaunch/fragments/FabricInstallFragment;

    const-string v0, "FabricInstallFragment"

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->tryInstall(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$3$net-kdt-pojavlaunch-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 1

    .line 41
    const-class p1, Lnet/kdt/pojavlaunch/fragments/ForgeInstallFragment;

    const-string v0, "ForgeInstallFragment"

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->tryInstall(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$4$net-kdt-pojavlaunch-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 1

    .line 43
    const-class p1, Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment;

    const-string v0, "NeoForgeInstallFragment"

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->tryInstall(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$5$net-kdt-pojavlaunch-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 1

    .line 45
    const-class p1, Lnet/kdt/pojavlaunch/fragments/ModpackCreateFragment;

    const-string v0, "ModpackCreateFragment"

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->tryInstall(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$6$net-kdt-pojavlaunch-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 1

    .line 47
    const-class p1, Lnet/kdt/pojavlaunch/fragments/LWJGL3ifyInstallFragment;

    const-string v0, "LWJGL3ifyInstallFragment"

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->tryInstall(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$7$net-kdt-pojavlaunch-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 1

    .line 49
    const-class p1, Lnet/kdt/pojavlaunch/fragments/QuiltInstallFragment;

    const-string v0, "QuiltInstallFragment"

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->tryInstall(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$8$net-kdt-pojavlaunch-fragments-ProfileTypeSelectFragment(Landroid/view/View;)V
    .locals 1

    .line 51
    const-class p1, Lnet/kdt/pojavlaunch/fragments/BTAInstallFragment;

    const-string v0, "BTAInstallFragment"

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;->tryInstall(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 29
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f0a022f

    .line 30
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0194

    .line 36
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0177

    .line 38
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0178

    .line 40
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a017b

    .line 42
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a017a

    .line 44
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0179

    .line 46
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a017c

    .line 48
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0176

    .line 50
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment$$ExternalSyntheticLambda8;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
