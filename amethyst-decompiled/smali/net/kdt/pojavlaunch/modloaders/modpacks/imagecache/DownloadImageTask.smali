.class Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;
.super Ljava/lang/Object;
.source "DownloadImageTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final BITMAP_FINAL_DIMENSION:F = 256.0f


# instance fields
.field private final mParentTask:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

.field private mRetryCount:I


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mParentTask:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

    const/4 p1, 0x0

    .line 17
    iput p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mRetryCount:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x0

    .line 23
    :goto_0
    iget v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mRetryCount:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->runCatching()Z

    move-result v0

    if-nez v0, :cond_0

    .line 24
    iget v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mRetryCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mRetryCount:I

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 28
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mParentTask:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->taskCancelled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 29
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mParentTask:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->iconCache:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;->cacheLoaderPool:Ljava/util/concurrent/ThreadPoolExecutor;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mParentTask:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public runCatching()Z
    .locals 7

    const/4 v0, 0x0

    .line 34
    :try_start_0
    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;->waitForJanitorToFinish()V

    .line 35
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mParentTask:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->imageUrl:Ljava/lang/String;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mParentTask:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->cacheFile:Ljava/io/File;

    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFile(Ljava/lang/String;Ljava/io/File;)V

    .line 36
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mParentTask:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->cacheFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    .line 38
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v2, v2

    const/4 v4, 0x1

    const/high16 v5, 0x43800000    # 256.0f

    cmpg-float v6, v2, v5

    if-gtz v6, :cond_1

    int-to-float v6, v3

    cmpg-float v6, v6, v5

    if-gtz v6, :cond_1

    .line 40
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    return v4

    :cond_1
    div-float v6, v5, v2

    int-to-float v3, v3

    div-float/2addr v5, v3

    .line 43
    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    mul-float v2, v2, v5

    float-to-int v2, v2

    mul-float v3, v3, v5

    float-to-int v3, v3

    .line 44
    invoke-static {v1, v2, v3, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 48
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v2, v1, :cond_2

    return v4

    .line 50
    :cond_2
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/DownloadImageTask;->mParentTask:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->cacheFile:Ljava/io/File;

    invoke-direct {v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 51
    :try_start_2
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x50

    invoke-virtual {v2, v3, v5, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 52
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 53
    :try_start_4
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    return v4

    :catchall_0
    move-exception v3

    .line 50
    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v3, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v1

    .line 53
    :try_start_7
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 54
    throw v1
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0

    :catch_0
    move-exception v1

    .line 57
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    return v0
.end method
