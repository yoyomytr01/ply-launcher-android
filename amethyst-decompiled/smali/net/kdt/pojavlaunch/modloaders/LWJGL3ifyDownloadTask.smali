.class public Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;
.super Ljava/lang/Object;
.source "LWJGL3ifyDownloadTask.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;
.implements Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;


# static fields
.field protected static final TAG:Ljava/lang/String; = "LWJGL3ifyDownloadTask"


# instance fields
.field private final mActivity:Landroid/app/Activity;

.field private final mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

.field private final mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;Landroid/app/Activity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    .line 36
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    .line 37
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mActivity:Landroid/app/Activity;

    return-void
.end method

.method private tryDownloadDeps(Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mActivity:Landroid/app/Activity;

    const v3, 0x7f100075

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->collectDependencies(Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 72
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 75
    :try_start_0
    new-instance v2, Ljava/net/URI;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->downloadUrl:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_1

    .line 79
    invoke-virtual {v2}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 80
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 83
    :try_start_1
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->downloadUrl:Ljava/lang/String;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 82
    invoke-static {v3, v4, v2, p0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFileMonitored(Ljava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 89
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unable to download"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v4, v4, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->versionName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->downloadUrl:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_1
    move-exception p1

    .line 77
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    return-void
.end method

.method private tryDownloadModJar()Ljava/io/File;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "lwjgl3ify-jars/lwjgl3ify-"

    .line 56
    :try_start_0
    new-instance v1, Ljava/io/File;

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->versionName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".jar"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 57
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->getSha1(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->hash:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 58
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->downloadUrl:Ljava/lang/String;

    const/16 v2, 0x2000

    new-array v2, v2, [B

    invoke-static {v0, v1, v2, p0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFileMonitored(Ljava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object v1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 66
    :goto_0
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unable to download LWJGL3ify from "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->downloadUrl:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public getSha1(Ljava/io/File;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 95
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 97
    new-instance v1, Ljava/security/DigestInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2, v0}, Ljava/security/DigestInputStream;-><init>(Ljava/io/InputStream;Ljava/security/MessageDigest;)V

    const/16 p1, 0x2000

    .line 98
    new-array p1, p1, [B

    .line 99
    :goto_0
    invoke-virtual {v1, p1}, Ljava/security/DigestInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {v1}, Ljava/security/DigestInputStream;->close()V

    .line 101
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p1

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 103
    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v1, :cond_1

    aget-byte v4, p1, v3

    .line 104
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v2

    const-string v4, "%02x"

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 106
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onDownloadDone()V
    .locals 0

    return-void
.end method

.method public onDownloadFailed(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public run()V
    .locals 4

    const/4 v0, 0x1

    .line 42
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "BTA"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "install_modpack"

    const v3, 0x7f1000ac

    invoke-static {v1, v2, v3, v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 44
    :try_start_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->runCatching()V

    .line 45
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadFinished(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    :goto_0
    invoke-static {v1}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 47
    :try_start_1
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v2, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :goto_1
    return-void

    .line 49
    :goto_2
    invoke-static {v1}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    .line 50
    throw v0
.end method

.method public runCatching()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->tryDownloadModJar()Ljava/io/File;

    move-result-object v0

    .line 112
    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getProfileID(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 113
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 114
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->versionName:Ljava/lang/String;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->iconUrl:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->createProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    move-result-object v2

    .line 115
    new-instance v3, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-direct {v3}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;-><init>()V

    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->installJson(Ljava/io/File;)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v1, p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->start(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;)V

    .line 116
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->versionName:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->createInstance(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;Ljava/io/File;Ljava/lang/String;)V

    .line 117
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/mods"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->tryDownloadDeps(Ljava/io/File;)V

    .line 119
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    .line 120
    invoke-static {v2}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->insertMinecraftProfile(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)V

    .line 121
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->write()V

    return-void

    .line 113
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to download LWJGL3ify "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->versionName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public updateProgress(II)V
    .locals 2

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 127
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;->mLWJGL3ifyMod:Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->versionName:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "install_modpack"

    const v1, 0x7f10017e

    invoke-static {p2, p1, v1, v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method
