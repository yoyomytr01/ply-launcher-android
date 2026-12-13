.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;
.super Ljava/lang/Object;
.source "ReadFromDiskTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final cacheFile:Ljava/io/File;

.field final iconCache:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

.field final imageReceiver:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;

.field final imageUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->iconCache:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

    .line 18
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->imageReceiver:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;

    .line 19
    new-instance p2, Ljava/io/File;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;->cachePath:Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ".ca"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->cacheFile:Ljava/io/File;

    .line 20
    iput-object p4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->imageUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$net-kdt-pojavlaunch-modloaders-modpacks-imagecache-ReadFromDiskTask(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 37
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->taskCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 38
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    return-void

    .line 41
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->imageReceiver:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;->onImageAvailable(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public run()V
    .locals 2

    .line 29
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 32
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 33
    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;->waitForJanitorToFinish()V

    .line 34
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 36
    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;Landroid/graphics/Bitmap;)V

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 46
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->iconCache:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;->cachePath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 47
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->taskCancelled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 48
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->runDownloadTask()V

    :cond_2
    return-void
.end method

.method public runDownloadTask()V
    .locals 2

    .line 24
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->iconCache:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;->cacheLoaderPool:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public taskCancelled()Z
    .locals 2

    .line 53
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->iconCache:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->imageReceiver:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;->checkCancelled(Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;)Z

    move-result v0

    return v0
.end method
