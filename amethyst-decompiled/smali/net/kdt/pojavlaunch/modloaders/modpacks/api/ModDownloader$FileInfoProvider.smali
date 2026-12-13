.class public interface abstract Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;
.super Ljava/lang/Object;
.source "ModDownloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "FileInfoProvider"
.end annotation


# virtual methods
.method public abstract getFileInfo()Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
