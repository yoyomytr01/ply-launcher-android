.class Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoQueryTask;
.super Ljava/lang/Object;
.source "ModDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "FileInfoQueryTask"
.end annotation


# instance fields
.field private final mFileInfoProvider:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;

.field final synthetic this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoQueryTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoQueryTask;->mFileInfoProvider:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 96
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoQueryTask;->mFileInfoProvider:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;->getFileInfo()Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 98
    :cond_0
    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoQueryTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    iget-object v3, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;->url:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoQueryTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    .line 99
    invoke-static {v5}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->access$000(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;)Ljava/io/File;

    move-result-object v5

    iget-object v6, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;->relativePath:Ljava/lang/String;

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;->sha1:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v4, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;[Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->run()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 101
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoQueryTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->access$100(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;Ljava/io/IOException;)V

    :goto_0
    return-void
.end method
