.class public Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;
.super Landroidx/fragment/app/Fragment;
.source "MainMenuFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "MainMenuFragment"


# instance fields
.field private mVersionSpinner:Lcom/kdt/mcgui/mcVersionSpinner;


# direct methods
.method public constructor <init>()V
    .locals 1

    const v0, 0x7f0d0031

    .line 46
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    return-void
.end method

.method private getCurrentProfileDirectory()Ljava/io/File;
    .locals 3

    .line 107
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "currentProfile"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 108
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 109
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    .line 110
    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    if-nez v0, :cond_1

    .line 111
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 112
    :cond_1
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->getGameDirPath(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$onViewCreated$7(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 80
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->deleteSodiumMods()V

    const/4 p0, 0x1

    .line 81
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const-string p1, "launch_game"

    invoke-static {p1, p0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private runInstallerWithConfirmation(Z)V
    .locals 2

    .line 122
    invoke-static {}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->getTaskCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 123
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/Tools;->installMod(Landroid/app/Activity;Z)V

    goto :goto_0

    .line 125
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1001e9

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onViewCreated$0$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)V
    .locals 1

    .line 62
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string v0, "https://wiki.angelauramc.dev"

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools;->openURL(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$1$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)V
    .locals 1

    .line 63
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f100094

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools;->openURL(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$10$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)V
    .locals 2

    .line 91
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->isDemoProfile(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f100092

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f100039

    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lnet/kdt/pojavlaunch/Tools;->hasNoOnlineProfileDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 93
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->hasOnlineProfile()Z

    move-result v0

    if-nez v0, :cond_1

    .line 94
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->hasNoOnlineProfileDialog(Landroid/app/Activity;)V

    goto :goto_0

    .line 95
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->getCurrentProfileDirectory()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lnet/kdt/pojavlaunch/Tools;->openPath(Landroid/content/Context;Ljava/io/File;Z)V

    :goto_0
    return-void
.end method

.method synthetic lambda$onViewCreated$11$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)Z
    .locals 3

    .line 101
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;

    const-string v1, "GamepadMapperFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$onViewCreated$2$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)V
    .locals 2

    .line 64
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lnet/kdt/pojavlaunch/CustomControlsActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$3$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 66
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->runInstallerWithConfirmation(Z)V

    return-void
.end method

.method synthetic lambda$onViewCreated$4$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)Z
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 68
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->runInstallerWithConfirmation(Z)V

    return p1
.end method

.method synthetic lambda$onViewCreated$5$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)V
    .locals 0

    .line 71
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->hasNoOnlineProfileDialog(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$6$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)V
    .locals 1

    .line 72
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->mVersionSpinner:Lcom/kdt/mcgui/mcVersionSpinner;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/mcVersionSpinner;->openProfileEditor(Landroidx/fragment/app/FragmentActivity;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$8$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)V
    .locals 2

    .line 75
    const-string p1, "sodium"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->hasMods([Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "sodium_override"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    .line 76
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f1001e4

    .line 77
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f1001e3

    .line 78
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda2;-><init>()V

    const v1, 0x7f100091

    .line 79
    invoke-virtual {p1, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 83
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 84
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 85
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "launch_game"

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$onViewCreated$9$net-kdt-pojavlaunch-fragments-MainMenuFragment(Landroid/view/View;)V
    .locals 0

    .line 88
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->shareLog(Landroid/content/Context;)V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 117
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 118
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->mVersionSpinner:Lcom/kdt/mcgui/mcVersionSpinner;

    invoke-virtual {v0}, Lcom/kdt/mcgui/mcVersionSpinner;->reloadProfiles()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 8

    const p2, 0x7f0a0188

    .line 51
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    const v0, 0x7f0a00be

    .line 52
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const v1, 0x7f0a00ab

    .line 53
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const v2, 0x7f0a0134

    .line 54
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    const v3, 0x7f0a01d8

    .line 55
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    const v4, 0x7f0a0193

    .line 56
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    const v5, 0x7f0a00f4

    .line 58
    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageButton;

    const v6, 0x7f0a019e

    .line 59
    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    const v7, 0x7f0a0162

    .line 60
    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/kdt/mcgui/mcVersionSpinner;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;->mVersionSpinner:Lcom/kdt/mcgui/mcVersionSpinner;

    .line 62
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->hasOnlineProfile()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 66
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_0

    .line 71
    :cond_0
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda8;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {v2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    :goto_0
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda9;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda9;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {v5, p1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda10;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda10;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {v6, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda11;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda11;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {v3, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {v4, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;)V

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method
