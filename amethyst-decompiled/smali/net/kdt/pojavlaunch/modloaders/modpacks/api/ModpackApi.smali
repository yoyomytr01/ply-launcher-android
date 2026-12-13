.class public interface abstract Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;
.super Ljava/lang/Object;
.source "ModpackApi.java"


# virtual methods
.method public abstract getModDetails(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;
.end method

.method public abstract handleInstallation(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)V
.end method

.method public abstract importModpack(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation
.end method

.method public abstract installMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
.end method

.method public abstract searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
.end method
