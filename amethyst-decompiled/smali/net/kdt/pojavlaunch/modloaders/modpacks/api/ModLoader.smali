.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
.super Ljava/lang/Object;
.source "ModLoader.java"


# static fields
.field public static final MOD_LOADER_FABRIC:I = 0x1

.field public static final MOD_LOADER_FORGE:I = 0x0

.field public static final MOD_LOADER_NEOFORGE:I = 0x3

.field public static final MOD_LOADER_QUILT:I = 0x2


# instance fields
.field public final minecraftVersion:Ljava/lang/String;

.field public final modLoaderType:I

.field public final modLoaderVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderType:I

    .line 27
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderVersion:Ljava/lang/String;

    .line 28
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->minecraftVersion:Ljava/lang/String;

    return-void
.end method

.method private createFabriclikeTask(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;)Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;
    .locals 7

    .line 115
    new-instance v6, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->minecraftVersion:Ljava/lang/String;

    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderVersion:Ljava/lang/String;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v6
.end method


# virtual methods
.method public getDownloadTask(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;)Ljava/lang/Runnable;
    .locals 3

    .line 57
    iget v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderType:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 65
    :cond_0
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderVersion:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Ljava/lang/String;)V

    return-object v0

    .line 63
    :cond_1
    sget-object v0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->QUILT_UTILS:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->createFabriclikeTask(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;)Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;

    move-result-object p1

    return-object p1

    .line 61
    :cond_2
    sget-object v0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->FABRIC_UTILS:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->createFabriclikeTask(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;)Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;

    move-result-object p1

    return-object p1

    .line 59
    :cond_3
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->minecraftVersion:Ljava/lang/String;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderVersion:Ljava/lang/String;

    invoke-direct {v0, p1, v1, v2}, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public getInstallationIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;
    .locals 2

    .line 81
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 82
    iget p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderType:I

    if-eqz p1, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 87
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "-jar "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 88
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " --install-client"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "javaArgs"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "openLogOutput"

    const/4 v0, 0x1

    .line 89
    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    return-object p1

    .line 84
    :cond_1
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->getVersionId()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p2, p1}, Lnet/kdt/pojavlaunch/modloaders/ForgeUtils;->addAutoInstallArgs(Landroid/content/Intent;Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public getVersionId()Ljava/lang/String;
    .locals 3

    .line 36
    iget v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderType:I

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    const-string v2, "-"

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 44
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "neoforge-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 42
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "quilt-loader-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->minecraftVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 40
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fabric-loader-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->minecraftVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 38
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->minecraftVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-forge-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public requiresGuiInstallation()Z
    .locals 2

    .line 103
    iget v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->modLoaderType:I

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method
