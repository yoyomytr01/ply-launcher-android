.class public Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;
.super Ljava/lang/Object;
.source "BTADownloadTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final BASE_JSON:Ljava/lang/String; = "{\"inheritsFrom\":\"b1.7.3\",\"mainClass\":\"net.minecraft.client.Minecraft\",\"libraries\":[{\"name\":\"bta-client:bta-client:%1$s\",\"downloads\":{\"artifact\":{\"path\":\"bta-client/bta-client-%1$s.jar\",\"url\":\"%2$s\"}}}],\"id\":\"%3$s\"}"


# instance fields
.field private final mBtaVersion:Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

.field private final mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    .line 29
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->mBtaVersion:Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    return-void
.end method

.method private createJson(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->mBtaVersion:Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;->versionName:Ljava/lang/String;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->mBtaVersion:Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;->downloadUrl:Ljava/lang/String;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object p1, v2, v0

    const-string/jumbo v0, "{\"inheritsFrom\":\"b1.7.3\",\"mainClass\":\"net.minecraft.client.Minecraft\",\"libraries\":[{\"name\":\"bta-client:bta-client:%1$s\",\"downloads\":{\"artifact\":{\"path\":\"bta-client/bta-client-%1$s.jar\",\"url\":\"%2$s\"}}}],\"id\":\"%3$s\"}"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 66
    new-instance v1, Ljava/io/File;

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    invoke-static {v1}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureDirectory(Ljava/io/File;)V

    .line 69
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools;->write(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private createProfile(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    .line 83
    new-instance v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;-><init>()V

    .line 84
    iput-object p1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 85
    const-string p1, "Better than Adventure!"

    iput-object p1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    .line 87
    const-string p1, "./custom_instances/better_than_adventure"

    iput-object p1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    .line 88
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->tryDownloadIcon()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->icon:Ljava/lang/String;

    .line 89
    invoke-static {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->insertMinecraftProfile(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)V

    .line 90
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->write()V

    return-void
.end method

.method private removeOldClient()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_LIBRARY:Ljava/lang/String;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->mBtaVersion:Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;->versionName:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "bta-client/bta-client-%1$s.jar"

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 78
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to delete old client jar"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method private tryDownloadIcon()Ljava/lang/String;
    .locals 7

    .line 45
    const-string v0, "Failed to close a byte array stream??"

    const-string v1, "BTADownloadTask"

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 46
    :try_start_0
    new-instance v3, Landroid/util/Base64OutputStream;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v4}, Landroid/util/Base64OutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 49
    :try_start_1
    const-string v4, "data:image/png;base64,"

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 50
    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->mBtaVersion:Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    iget-object v4, v4, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;->iconUrl:Ljava/lang/String;

    invoke-static {v4, v3}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->download(Ljava/lang/String;Ljava/io/OutputStream;)V

    .line 51
    new-instance v4, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    :try_start_2
    invoke-virtual {v3}, Landroid/util/Base64OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 56
    :try_start_3
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 58
    invoke-static {v1, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-object v4

    :catchall_0
    move-exception v4

    .line 46
    :try_start_4
    invoke-virtual {v3}, Landroid/util/Base64OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_5
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v4
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v3

    goto :goto_3

    :catch_1
    move-exception v3

    .line 53
    :try_start_6
    const-string v4, "Failed to download base64 icon"

    invoke-static {v1, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 56
    :try_start_7
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_2

    :catch_2
    move-exception v2

    .line 58
    invoke-static {v1, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    const/4 v0, 0x0

    return-object v0

    .line 56
    :goto_3
    :try_start_8
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3

    goto :goto_4

    :catch_3
    move-exception v2

    .line 58
    invoke-static {v1, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 60
    :goto_4
    throw v3
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x1

    .line 34
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "BTA"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "install_modpack"

    const v3, 0x7f1000ac

    invoke-static {v1, v2, v3, v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 36
    :try_start_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->runCatching()V

    .line 37
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadFinished(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 39
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v2, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    .line 41
    :goto_0
    invoke-static {v1}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    return-void
.end method

.method public runCatching()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->removeOldClient()V

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bta-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->mBtaVersion:Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 96
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->createJson(Ljava/lang/String;)V

    .line 97
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;->createProfile(Ljava/lang/String;)V

    return-void
.end method
