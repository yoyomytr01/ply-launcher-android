.class public Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;
.super Ljava/lang/Object;
.source "FabriclikeDownloadTask.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;


# instance fields
.field private final mCreateProfile:Z

.field private final mGameVersion:Ljava/lang/String;

.field private final mLoaderVersion:Ljava/lang/String;

.field private final mModloaderDownloadListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

.field private final mUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mModloaderDownloadListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    .line 27
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    .line 28
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mGameVersion:Ljava/lang/String;

    .line 29
    iput-object p4, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mLoaderVersion:Ljava/lang/String;

    .line 30
    iput-boolean p5, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mCreateProfile:Z

    return-void
.end method

.method private runCatching()Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mGameVersion:Ljava/lang/String;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mLoaderVersion:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->createJsonDownloadUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 49
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 50
    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    new-instance v2, Ljava/io/File;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".json"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 57
    invoke-static {v2}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureDirectory(Ljava/io/File;)V

    .line 58
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lnet/kdt/pojavlaunch/Tools;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mCreateProfile:Z

    if-eqz v0, :cond_0

    .line 60
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    .line 61
    new-instance v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;-><init>()V

    .line 62
    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 63
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    .line 64
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->getIconName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->icon:Ljava/lang/String;

    .line 65
    invoke-static {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->insertMinecraftProfile(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)V

    .line 66
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->write()V

    :cond_0
    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 52
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public run()V
    .locals 4

    const v0, 0x7f1000ac

    const/4 v1, 0x0

    .line 35
    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "install_modpack"

    invoke-static {v3, v1, v0, v2}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 37
    :try_start_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->runCatching()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mModloaderDownloadListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadFinished(Ljava/io/File;)V

    goto :goto_0

    .line 38
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mModloaderDownloadListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDataNotAvailable()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 40
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mModloaderDownloadListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v1, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    .line 42
    :goto_0
    invoke-static {v3}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    return-void
.end method

.method public updateProgress(II)V
    .locals 2

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 74
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;->mUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->getName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "install_modpack"

    const v1, 0x7f1000ac

    invoke-static {p2, p1, v1, v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method
