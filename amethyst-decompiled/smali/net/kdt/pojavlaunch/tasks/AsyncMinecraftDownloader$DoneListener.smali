.class public interface abstract Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;
.super Ljava/lang/Object;
.source "AsyncMinecraftDownloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DoneListener"
.end annotation


# virtual methods
.method public abstract onDownloadDone()V
.end method

.method public abstract onDownloadFailed(Ljava/lang/Throwable;)V
.end method
