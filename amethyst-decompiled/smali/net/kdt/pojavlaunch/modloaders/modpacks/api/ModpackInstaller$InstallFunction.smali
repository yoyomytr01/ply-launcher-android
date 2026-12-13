.class interface abstract Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;
.super Ljava/lang/Object;
.source "ModpackInstaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "InstallFunction"
.end annotation


# virtual methods
.method public abstract installModpack(Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
