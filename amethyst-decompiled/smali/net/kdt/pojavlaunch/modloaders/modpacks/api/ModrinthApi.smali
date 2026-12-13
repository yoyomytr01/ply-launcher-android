.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;
.super Ljava/lang/Object;
.source "ModrinthApi.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;
    }
.end annotation


# instance fields
.field private final mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;


# direct methods
.method public static synthetic $r8$lambda$oB6341vUP8-mjcHRv6mo-QpESwc(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;->installMrpack(Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    const-string v1, "https://api.modrinth.com/v2"

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    return-void
.end method

.method private static createInfo(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 169
    :cond_0
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex;->dependencies:Ljava/util/Map;

    .line 170
    const-string v1, "minecraft"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_1

    return-object v0

    .line 173
    :cond_1
    const-string v2, "forge"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 174
    new-instance p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    const/4 v0, 0x0

    invoke-direct {p0, v0, v2, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 176
    :cond_2
    const-string v2, "fabric-loader"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_3

    .line 177
    new-instance p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    const/4 v0, 0x1

    invoke-direct {p0, v0, v2, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 179
    :cond_3
    const-string v2, "quilt-loader"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_4

    .line 180
    new-instance p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    const/4 v0, 0x2

    invoke-direct {p0, v0, v2, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 182
    :cond_4
    const-string v2, "neoforge"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_5

    .line 183
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    const/4 v2, 0x3

    invoke-direct {v0, v2, p0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-object v0
.end method

.method private fillInMissingModItemData(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)V
    .locals 4

    .line 139
    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->title:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->description:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->imageUrl:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-void

    .line 140
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->id:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "project/%s"

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/google/gson/JsonObject;

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;->get(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/gson/JsonObject;

    if-nez v0, :cond_1

    return-void

    .line 142
    :cond_1
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->title:Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_3

    .line 143
    const-string/jumbo v1, "title"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 144
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_0
    iput-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->title:Ljava/lang/String;

    .line 146
    :cond_3
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->description:Ljava/lang/String;

    if-nez v1, :cond_5

    .line 147
    const-string v1, "description"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 148
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2

    :cond_4
    iput-object v2, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->description:Ljava/lang/String;

    .line 150
    :cond_5
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->imageUrl:Ljava/lang/String;

    if-nez v1, :cond_7

    .line 151
    const-string v1, "icon_url"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 152
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_6
    const/4 v0, 0x0

    :goto_1
    iput-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->imageUrl:Ljava/lang/String;

    :cond_7
    return-void
.end method

.method private installMrpack(Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    const-string v0, "install_modpack"

    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 190
    :try_start_0
    sget-object p1, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const-string v2, "modrinth.index.json"

    .line 191
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/utils/ZipUtils;->getEntryStream(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    const-class v3, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex;

    .line 190
    invoke-virtual {p1, v2, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex;

    .line 194
    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-direct {v2, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;-><init>(Ljava/io/File;)V

    .line 195
    iget-object v3, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex;->files:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile;

    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_0

    aget-object v7, v3, v6

    .line 196
    iget v8, v7, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile;->fileSize:I

    iget-object v9, v7, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile;->path:Ljava/lang/String;

    iget-object v10, v7, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile;->hashes:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile$ModrinthIndexFileHashes;

    iget-object v10, v10, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile$ModrinthIndexFileHashes;->sha1:Ljava/lang/String;

    iget-object v7, v7, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex$ModrinthIndexFile;->downloads:[Ljava/lang/String;

    invoke-virtual {v2, v8, v9, v10, v7}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->submitDownload(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 198
    :cond_0
    new-instance v3, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;

    const v4, 0x7f10014e

    invoke-direct {v3, v4, v0}, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;-><init>(ILjava/lang/String;)V

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->awaitFinish(Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V

    const/4 v2, 0x1

    .line 199
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v3, v7, v5

    aput-object v6, v7, v2

    const v3, 0x7f10014c

    invoke-static {v0, v5, v3, v7}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 200
    const-string v6, "overrides/"

    invoke-static {v1, v6, p2}, Lnet/kdt/pojavlaunch/utils/ZipUtils;->zipExtract(Ljava/util/zip/ZipFile;Ljava/lang/String;Ljava/io/File;)V

    .line 201
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v6, v4, v5

    aput-object v7, v4, v2

    const/16 v2, 0x32

    invoke-static {v0, v2, v3, v4}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 202
    const-string v0, "client-overrides/"

    invoke-static {v1, v0, p2}, Lnet/kdt/pojavlaunch/utils/ZipUtils;->zipExtract(Ljava/util/zip/ZipFile;Ljava/lang/String;Ljava/io/File;)V

    .line 203
    invoke-static {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;->createInfo(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModrinthIndex;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 204
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    .line 189
    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
.end method


# virtual methods
.method public getModDetails(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;
    .locals 18

    .line 93
    invoke-direct/range {p0 .. p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;->fillInMissingModItemData(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)V

    move-object/from16 v0, p0

    .line 94
    iget-object v1, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    move-object/from16 v3, p1

    iget-object v2, v3, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->id:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "project/%s/version"

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-class v4, Lcom/google/gson/JsonArray;

    invoke-virtual {v1, v2, v4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;->get(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/gson/JsonArray;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 96
    :cond_0
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v4, v1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 97
    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    .line 98
    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->size()I

    move-result v6

    new-array v6, v6, [Ljava/lang/String;

    .line 99
    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->size()I

    move-result v7

    new-array v7, v7, [Ljava/lang/String;

    .line 100
    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->size()I

    move-result v8

    new-array v8, v8, [Ljava/lang/String;

    .line 101
    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->size()I

    move-result v9

    new-array v9, v9, [Ljava/lang/String;

    .line 102
    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->size()I

    move-result v10

    new-array v10, v10, [[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    const/4 v11, 0x0

    .line 104
    :goto_0
    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->size()I

    move-result v12

    if-ge v11, v12, :cond_4

    .line 105
    invoke-virtual {v1, v11}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v12

    invoke-virtual {v12}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v12

    .line 106
    const-string v13, "name"

    invoke-virtual {v12, v13}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v13

    invoke-virtual {v13}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v4, v11

    .line 107
    const-string v13, "id"

    invoke-virtual {v12, v13}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v13

    invoke-virtual {v13}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v6, v11

    .line 109
    :try_start_0
    const-string v13, "dependencies"

    invoke-virtual {v12, v13}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v13

    .line 110
    invoke-virtual {v13}, Lcom/google/gson/JsonArray;->size()I

    move-result v14

    new-array v14, v14, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    aput-object v14, v10, v11

    const/4 v14, 0x0

    .line 111
    :goto_1
    invoke-virtual {v13}, Lcom/google/gson/JsonArray;->size()I

    move-result v15

    if-ge v14, v15, :cond_1

    .line 112
    invoke-virtual {v13, v14}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v15

    invoke-virtual {v15}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v15

    .line 113
    aget-object v16, v10, v11

    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    const-string v5, "project_id"

    .line 114
    invoke-static {v15, v5}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getStringSafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v0, "version_id"

    .line 115
    invoke-static {v15, v0}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getStringSafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v17, v1

    :try_start_1
    const-string v1, "file_name"

    .line 116
    invoke-static {v15, v1}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getStringSafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "dependency_type"

    .line 117
    invoke-static {v15, v3}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getStringSafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v5, v0, v1, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v16, v14
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move-object/from16 v1, v17

    const/4 v2, 0x0

    const/4 v5, 0x0

    goto :goto_1

    :cond_1
    move-object/from16 v17, v1

    goto :goto_2

    :catch_0
    move-object/from16 v17, v1

    :catch_1
    nop

    .line 122
    :goto_2
    const-string v0, "game_versions"

    invoke-virtual {v12, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v7, v11

    .line 123
    const-string v0, "files"

    invoke-virtual {v12, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    const-string/jumbo v3, "url"

    invoke-virtual {v2, v3}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v8, v11

    .line 125
    invoke-virtual {v12, v0}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    const-string v2, "hashes"

    .line 126
    invoke-virtual {v0, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 127
    const-string v2, "sha1"

    invoke-virtual {v0, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_3

    .line 132
    :cond_2
    invoke-virtual {v0, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v9, v11

    const/4 v0, 0x0

    goto :goto_4

    :cond_3
    :goto_3
    const/4 v0, 0x0

    .line 128
    aput-object v0, v9, v11

    :goto_4
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v3, p1

    move-object v2, v0

    move-object/from16 v1, v17

    const/4 v5, 0x0

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 135
    :cond_4
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-object v2, v0

    move-object/from16 v3, p1

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    invoke-direct/range {v2 .. v9}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;)V

    return-object v0
.end method

.method public synthetic handleInstallation(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$-CC;->$default$handleInstallation(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)V

    return-void
.end method

.method public importModpack(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 164
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;)V

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller;->importModpack(Ljava/io/File;ILnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p1

    return-object p1
.end method

.method public installMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;)V

    invoke-static {p1, p2, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller;->installModpack(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;ILnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p1

    return-object p1
.end method

.method public synthetic searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$-CC;->$default$searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    move-result-object p1

    return-object p1
.end method

.method public searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
    .locals 13

    .line 40
    check-cast p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 43
    iget v1, p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->previousOffset:I

    iget v2, p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->totalResultCount:I

    if-lt v1, v2, :cond_0

    .line 44
    new-instance p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;)V

    .line 45
    new-array v0, v0, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    iput-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->results:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 46
    iget v0, p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->totalResultCount:I

    iput v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->totalResultCount:I

    .line 47
    iget p2, p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->previousOffset:I

    iput p2, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->previousOffset:I

    return-object p1

    .line 53
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 54
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    iget-boolean v3, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->isModpack:Z

    const-string v4, "modpack"

    if-eqz v3, :cond_1

    move-object v3, v4

    goto :goto_0

    :cond_1
    const-string v3, "mod"

    :goto_0
    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v3, v6, v0

    const-string v3, "[\"project_type:%s\"]"

    invoke-static {v3, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    iget-object v3, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->mcVersion:Ljava/lang/String;

    if-eqz v3, :cond_2

    iget-object v3, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->mcVersion:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 58
    iget-object v3, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->mcVersion:Ljava/lang/String;

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v0

    const-string v3, ",[\"versions:%s\"]"

    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    :cond_2
    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    const-string v3, "facets"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    const-string v2, "query"

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->name:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0x32

    .line 62
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v2, "limit"

    invoke-virtual {v1, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    const-string p1, "index"

    const-string v2, "relevance"

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_3

    .line 65
    iget p1, p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->previousOffset:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v2, "offset"

    invoke-virtual {v1, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    :cond_3
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    const-string v2, "search"

    const-class v3, Lcom/google/gson/JsonObject;

    invoke-virtual {p1, v2, v1, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;->get(Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/JsonObject;

    const/4 v1, 0x0

    if-nez p1, :cond_4

    return-object v1

    .line 69
    :cond_4
    const-string v2, "hits"

    invoke-virtual {p1, v2}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v2

    if-nez v2, :cond_5

    return-object v1

    .line 72
    :cond_5
    invoke-virtual {v2}, Lcom/google/gson/JsonArray;->size()I

    move-result v1

    new-array v1, v1, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 73
    :goto_1
    invoke-virtual {v2}, Lcom/google/gson/JsonArray;->size()I

    move-result v3

    if-ge v0, v3, :cond_6

    .line 74
    invoke-virtual {v2, v0}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v3

    .line 75
    new-instance v12, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    const-string v5, "project_type"

    .line 77
    invoke-virtual {v3, v5}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v5, "project_id"

    .line 78
    invoke-virtual {v3, v5}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v5, "title"

    .line 79
    invoke-virtual {v3, v5}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v9

    const-string v5, "description"

    .line 80
    invoke-virtual {v3, v5}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v5

    invoke-virtual {v5}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v10

    const-string v5, "icon_url"

    .line 81
    invoke-virtual {v3, v5}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v11

    const/4 v6, 0x0

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v12, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_6
    if-nez p2, :cond_7

    .line 84
    new-instance p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;)V

    .line 85
    :cond_7
    iget v0, p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->previousOffset:I

    invoke-virtual {v2}, Lcom/google/gson/JsonArray;->size()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->previousOffset:I

    .line 86
    iput-object v1, p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->results:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 87
    const-string/jumbo v0, "total_hits"

    invoke-virtual {p1, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result p1

    iput p1, p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$ModrinthSearchResult;->totalResultCount:I

    return-object p2
.end method
