.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;
.super Ljava/lang/Object;
.source "ModloaderInstallTracker.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field private final mActivity:Landroid/app/Activity;

.field private final mSharedPreferences:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->mActivity:Landroid/app/Activity;

    .line 28
    invoke-static {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->getPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->mSharedPreferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method private static deserializeInstallFile(Landroid/content/SharedPreferences;)Ljava/io/File;
    .locals 3

    .line 103
    const-string v0, "modInstallerJar"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 104
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, ""

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method private static deserializeModLoader(Landroid/content/SharedPreferences;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 5

    .line 94
    const-string v0, "modLoaderType"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 95
    const-string v1, "modLoaderVersion"

    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 96
    const-string v2, "minecraftVersion"

    invoke-interface {p0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    new-instance v3, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    const/4 v4, -0x1

    invoke-interface {p0, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 98
    const-string v4, ""

    invoke-interface {p0, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 99
    invoke-interface {p0, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, v0, v1, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v3

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 72
    const-string v0, "modloader_info"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private runCheck()V
    .locals 3

    .line 57
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->mSharedPreferences:Landroid/content/SharedPreferences;

    const-string v1, "modLoaderAvailable"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 58
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 59
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 60
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->deserializeModLoader(Landroid/content/SharedPreferences;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object v0

    .line 61
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->deserializeInstallFile(Landroid/content/SharedPreferences;)Ljava/io/File;

    move-result-object v1

    if-eqz v0, :cond_3

    if-nez v1, :cond_2

    goto :goto_0

    .line 63
    :cond_2
    invoke-direct {p0, v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->startModInstallation(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;Ljava/io/File;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static saveModLoader(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;Ljava/io/File;)V
    .locals 2

    .line 84
    invoke-static {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->getPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 85
    const-string v0, "modLoaderType"

    iget v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderType:I

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 86
    const-string v0, "modLoaderVersion"

    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderVersion:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 87
    const-string v0, "minecraftVersion"

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->minecraftVersion:Ljava/lang/String;

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 88
    const-string p1, "modInstallerJar"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 89
    const-string p1, "modLoaderAvailable"

    const/4 p2, 0x1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 90
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private startModInstallation(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;Ljava/io/File;)V
    .locals 1

    .line 67
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1, v0, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->getInstallationIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    .line 68
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->mActivity:Landroid/app/Activity;

    invoke-virtual {p2, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public attach()V
    .locals 1

    .line 37
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 38
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->runCheck()V

    return-void
.end method

.method public detach()V
    .locals 1

    .line 46
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->mSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 51
    const-string p1, "modLoaderAvailable"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 52
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->runCheck()V

    return-void
.end method
