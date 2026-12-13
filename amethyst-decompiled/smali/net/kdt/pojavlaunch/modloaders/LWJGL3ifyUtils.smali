.class public Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;
.super Ljava/lang/Object;
.source "LWJGL3ifyUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;,
        Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static collectDependencies(Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;",
            "Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;",
            ")",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;",
            ">;"
        }
    .end annotation

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 90
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->dependencies:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    .line 91
    iget-object v4, v4, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;->project_id:Ljava/lang/String;

    invoke-static {p1, v4}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getModDetail(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Ljava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 93
    new-instance v12, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v5, v4, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionNames:[Ljava/lang/String;

    aget-object v6, v5, v2

    iget-object v5, v4, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionUrls:[Ljava/lang/String;

    aget-object v7, v5, v2

    iget-object v8, v4, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->imageUrl:Ljava/lang/String;

    iget-object v9, v4, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->id:Ljava/lang/String;

    iget-object v5, v4, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionHashes:[Ljava/lang/String;

    aget-object v10, v5, v2

    iget-object v4, v4, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->dependencies:[[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    aget-object v11, v4, v2

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;)V

    .line 102
    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    invoke-static {v12, p1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->collectDependencies(Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static createInstance(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;Ljava/io/File;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "lwjgl3ify-"

    .line 194
    new-instance v1, Ljava/io/File;

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/mods"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 196
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 197
    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to delete file where directory should be: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 201
    :cond_1
    :goto_0
    :try_start_0
    invoke-static {v1}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureDirectory(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 206
    :try_start_1
    new-instance p0, Ljava/io/FileInputStream;

    invoke-direct {p0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 207
    :try_start_2
    new-instance p1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".jar"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/16 p2, 0x2000

    .line 208
    :try_start_3
    new-array p2, p2, [B

    .line 210
    :goto_1
    invoke-virtual {p0, p2}, Ljava/io/FileInputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_2

    const/4 v1, 0x0

    .line 211
    invoke-virtual {p1, p2, v1, v0}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 213
    :cond_2
    :try_start_4
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_4

    :catchall_0
    move-exception p2

    .line 206
    :try_start_6
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_7
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_8
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    :try_start_9
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0

    :catch_0
    move-exception p0

    .line 214
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_4
    return-void

    .line 203
    :catch_1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to create folder "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static createProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;
    .locals 2

    .line 219
    new-instance v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;-><init>()V

    .line 220
    iput-object p0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 221
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "LWJGL3ify - "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    const/4 p0, 0x1

    .line 222
    new-array p0, p0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p0, v1

    const-string p1, "./custom_instances/LWJGL3ify_%s"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    .line 223
    invoke-static {p2}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->tryDownloadIcon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->icon:Ljava/lang/String;

    return-object v0
.end method

.method private static fetch(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;ILjava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;
    .locals 8

    .line 137
    new-instance v7, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v0, v7

    move v1, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v6}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    invoke-interface {p0, v7}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;->getModDetails(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-result-object p0

    return-object p0
.end method

.method public static getJsonPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".json"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getLWJGL3ifyModDetail(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    const-string v0, "lwjgl3ify"

    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getModDetail(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Ljava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-result-object v0

    if-nez v0, :cond_0

    .line 145
    const-string v0, "998880"

    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getModDetail(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Ljava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-result-object v0

    :cond_0
    if-eqz v0, :cond_1

    return-object v0

    .line 146
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Unable to fetch LWJGL3ify version list from Curseforge and Modrinth. Please check your internet connection and whether Modrinth and Curseforge are accessible."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getLWJGL3ifyVersion(Ljava/lang/String;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;)Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 67
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->normalizeVersionName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 68
    invoke-static {p1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getLWJGL3ifyModDetail(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-result-object p0

    const/4 p1, 0x0

    .line 69
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionNames:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_1

    .line 70
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionNames:[Ljava/lang/String;

    aget-object v0, v0, p1

    iget v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->apiSource:I

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->normalizeVersionName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 71
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionUrls:[Ljava/lang/String;

    aget-object v3, v1, p1

    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->imageUrl:Ljava/lang/String;

    iget-object v5, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->id:Ljava/lang/String;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionHashes:[Ljava/lang/String;

    aget-object v6, v1, p1

    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->dependencies:[[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    aget-object v7, p0, p1

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;)V

    return-object v0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 81
    :cond_1
    iget p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->apiSource:I

    if-nez p0, :cond_2

    const-string p0, "Modrinth"

    goto :goto_1

    :cond_2
    const-string p0, "Curseforge"

    .line 82
    :goto_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot find LWJGL3ify version "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static getLWJGL3ifyVersionList(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;)Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    invoke-static {p0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getLWJGL3ifyModDetail(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-result-object p0

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 37
    :goto_0
    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionNames:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_0

    .line 38
    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionNames:[Ljava/lang/String;

    aget-object v3, v3, v2

    iget v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->apiSource:I

    invoke-static {v3, v4}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->normalizeVersionName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 41
    new-instance v3, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionUrls:[Ljava/lang/String;

    aget-object v7, v4, v2

    iget-object v8, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->imageUrl:Ljava/lang/String;

    iget-object v9, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->id:Ljava/lang/String;

    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionHashes:[Ljava/lang/String;

    aget-object v10, v4, v2

    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->dependencies:[[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    aget-object v11, v4, v2

    move-object v5, v3

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;)V

    .line 52
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 55
    :cond_0
    new-instance p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;

    invoke-direct {p0, v0, v1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method

.method private static getModDetail(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Ljava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 125
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 126
    invoke-static {p0, v1, p1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->fetch(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;ILjava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    .line 128
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 129
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    const/4 v1, 0x1

    .line 130
    invoke-static {p0, v1, p1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->fetch(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;ILjava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-object v0
.end method

.method public static getProfileID(Ljava/io/File;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "1.7.10-LWJGL3ify-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getVersionFromJar(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getVersionFromJar(Ljava/io/File;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 184
    :try_start_0
    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const-string v1, "mcmod.info"

    .line 185
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/utils/ZipUtils;->getEntryStream(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/google/gson/JsonObject;

    .line 184
    invoke-virtual {p0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/gson/JsonObject;

    .line 187
    const-string v1, "modList"

    invoke-virtual {p0, v1}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object p0

    const/4 v1, 0x0

    .line 188
    invoke-virtual {p0, v1}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object p0

    const-string/jumbo v1, "version"

    .line 189
    invoke-virtual {p0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 183
    :try_start_1
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method public static installJson(Ljava/io/File;)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    invoke-static {p0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getProfileID(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 153
    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getJsonPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 155
    :try_start_0
    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    const-string p0, "me/eigenraven/lwjgl3ify/relauncher/version.json"

    .line 157
    invoke-static {v3, p0}, Lnet/kdt/pojavlaunch/utils/ZipUtils;->getEntryStream(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 156
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    const-class v3, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    .line 155
    invoke-virtual {v2, p0, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    .line 163
    iput-object v0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->id:Ljava/lang/String;

    .line 164
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/apache/commons/io/FileUtils;->getFile([Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 165
    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v2, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/Tools;->write(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object p0

    .line 168
    :catch_0
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to install "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " json file."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static normalizeVersionName(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 112
    const-string v0, ""

    if-nez p1, :cond_0

    .line 113
    const-string p1, " - .*"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 115
    const-string p1, "-"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, v1

    const-string p1, ".jar"

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0

    .line 116
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "LWJGL3ify is only available on Modrinth or Curseforge!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static tryDownloadIcon(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 228
    const-string v0, "Failed to close a byte array stream??"

    const-string v1, "LWJGL3ifyDownloadTask"

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 229
    :try_start_0
    new-instance v3, Landroid/util/Base64OutputStream;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v4}, Landroid/util/Base64OutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 232
    :try_start_1
    const-string v4, "data:image/png;base64,"

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 233
    invoke-static {p0, v3}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->download(Ljava/lang/String;Ljava/io/OutputStream;)V

    .line 234
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p0, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 235
    :try_start_2
    invoke-virtual {v3}, Landroid/util/Base64OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 239
    :try_start_3
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 241
    invoke-static {v1, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-object p0

    :catchall_0
    move-exception p0

    .line 229
    :try_start_4
    invoke-virtual {v3}, Landroid/util/Base64OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_5
    invoke-virtual {p0, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p0

    goto :goto_3

    :catch_1
    move-exception p0

    .line 236
    :try_start_6
    const-string v3, "Failed to download base64 icon"

    invoke-static {v1, v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 239
    :try_start_7
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_2

    :catch_2
    move-exception p0

    .line 241
    invoke-static {v1, v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    const/4 p0, 0x0

    return-object p0

    .line 239
    :goto_3
    :try_start_8
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3

    goto :goto_4

    :catch_3
    move-exception v2

    .line 241
    invoke-static {v1, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 243
    :goto_4
    throw p0
.end method
