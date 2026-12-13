.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;
.super Ljava/lang/Object;
.source "CommonApi.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;,
        Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;
    }
.end annotation


# instance fields
.field private final mCurseforgeApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

.field private final mModpackApis:[Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

.field private final mModrinthApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;

    invoke-direct {v0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mCurseforgeApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    .line 44
    new-instance p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mModrinthApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    const/4 v1, 0x2

    .line 45
    new-array v1, v1, [Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object v0, v1, p1

    iput-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mModpackApis:[Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    return-void
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;
    .locals 0

    .line 36
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mModpackApis:[Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    return-object p0
.end method

.method private buildFusedResponse(Ljava/util/List;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;",
            ">;)[",
            "Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;"
        }
    .end annotation

    .line 182
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 183
    array-length v3, v3

    add-int/2addr v2, v3

    goto :goto_0

    .line 186
    :cond_0
    new-array v0, v2, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 192
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 193
    array-length v5, v4

    if-le v5, v3, :cond_1

    .line 194
    array-length v3, v4

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_2
    if-ge v1, v3, :cond_5

    .line 200
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 201
    array-length v6, v5

    if-ge v1, v6, :cond_3

    .line 202
    aget-object v5, v5, v1

    aput-object v5, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_5
    return-object v0
.end method

.method private cancelAllFutures([Ljava/util/concurrent/Future;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/util/concurrent/Future<",
            "*>;)V"
        }
    .end annotation

    .line 212
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x1

    .line 214
    invoke-interface {v2, v3}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getModpackApi(I)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;
    .locals 3

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 138
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mCurseforgeApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    return-object p1

    .line 140
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown API source: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 136
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mModrinthApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    return-object p1
.end method

.method private getModpackApi(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 150
    :try_start_0
    const-string v3, "modrinth.index.json"

    invoke-static {v0, v3}, Lnet/kdt/pojavlaunch/utils/ZipUtils;->getEntryStream(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_0
    const/4 v3, 0x0

    .line 157
    :goto_0
    :try_start_1
    const-string v4, "manifest.json"

    invoke-static {v0, v4}, Lnet/kdt/pojavlaunch/utils/ZipUtils;->getEntryStream(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x1

    goto :goto_1

    :catch_1
    nop

    :goto_1
    if-eqz v3, :cond_2

    if-eqz v1, :cond_2

    .line 164
    :try_start_2
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x2e

    .line 165
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_0

    .line 166
    const-string p1, ""

    goto :goto_2

    :cond_0
    add-int/2addr v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 167
    :goto_2
    const-string v1, "mrpack"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mModrinthApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 174
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return-object p1

    .line 168
    :cond_1
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Ambiguous file contains both modrinth.index.json and manifest.json. Cannot determine modpack format."

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    if-eqz v3, :cond_3

    .line 170
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mModrinthApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 174
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return-object p1

    :cond_3
    if-eqz v1, :cond_4

    .line 171
    :try_start_4
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mCurseforgeApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 174
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return-object p1

    .line 173
    :cond_4
    :try_start_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v1, "Zip provided does not contain a manifest file."

    invoke-direct {p1, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 145
    :goto_3
    :try_start_6
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p1
.end method


# virtual methods
.method public getModDetails(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;
    .locals 2

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invoking getModDetails on item.apiSource="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->apiSource:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " item.title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CommonApi"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->apiSource:I

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->getModpackApi(I)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    move-result-object v0

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;->getModDetails(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-result-object p1

    return-object p1
.end method

.method public synthetic handleInstallation(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$-CC;->$default$handleInstallation(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)V

    return-void
.end method

.method public importModpack(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 130
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->getModpackApi(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    move-result-object v0

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;->importModpack(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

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

    .line 125
    iget v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->apiSource:I

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->getModpackApi(I)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;->installMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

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

    .line 50
    move-object v0, p2

    check-cast v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;

    if-nez v0, :cond_0

    .line 53
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mModpackApis:[Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    array-length v1, v1

    new-array v1, v1, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;->searchResults:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    .line 57
    :goto_0
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mModpackApis:[Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    array-length v2, v2

    new-array v2, v2, [Ljava/util/concurrent/Future;

    const/4 v3, 0x0

    const/4 v10, 0x0

    .line 58
    :goto_1
    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mModpackApis:[Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    array-length v4, v4

    if-ge v10, v4, :cond_3

    .line 61
    aget-object v4, v1, v10

    if-eqz v4, :cond_1

    iget-object v4, v4, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;->results:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    array-length v4, v4

    if-nez v4, :cond_1

    goto :goto_2

    :cond_1
    if-eqz p2, :cond_2

    .line 65
    aget-object v4, v1, v10

    if-nez v4, :cond_2

    goto :goto_2

    .line 66
    :cond_2
    sget-object v11, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v12, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;

    aget-object v8, v1, v10

    const/4 v9, 0x0

    move-object v4, v12

    move-object v5, p0

    move v6, v10

    move-object v7, p1

    invoke-direct/range {v4 .. v9}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$ApiDownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;ILnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$1;)V

    invoke-interface {v11, v12}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v4

    aput-object v4, v2, v10

    :goto_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 70
    :cond_3
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_4

    .line 71
    invoke-direct {p0, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->cancelAllFutures([Ljava/util/concurrent/Future;)V

    return-object p2

    :cond_4
    const/4 p1, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 76
    :goto_3
    iget-object v6, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->mModpackApis:[Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    array-length v6, v6

    if-ge p1, v6, :cond_7

    .line 77
    aget-object v6, v2, p1

    if-nez v6, :cond_5

    goto :goto_4

    .line 80
    :cond_5
    :try_start_0
    invoke-interface {v6}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    aput-object v6, v1, p1

    if-eqz v6, :cond_6

    .line 83
    iget v4, v6, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;->totalResultCount:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/2addr v5, v4

    const/4 v4, 0x1

    :cond_6
    :goto_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :catch_0
    move-exception p1

    .line 85
    invoke-direct {p0, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->cancelAllFutures([Ljava/util/concurrent/Future;)V

    .line 86
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object p2

    :cond_7
    if-nez v4, :cond_8

    return-object p2

    .line 94
    :cond_8
    new-instance p1, Ljava/util/ArrayList;

    array-length v2, v1

    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 97
    array-length v2, v1

    :goto_5
    if-ge v3, v2, :cond_b

    aget-object v4, v1, v3

    if-nez v4, :cond_9

    goto :goto_6

    .line 99
    :cond_9
    iget-object v4, v4, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;->results:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 101
    array-length v6, v4

    if-nez v6, :cond_a

    goto :goto_6

    .line 102
    :cond_a
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 104
    :cond_b
    invoke-virtual {p1}, Ljava/util/ArrayList;->trimToSize()V

    .line 105
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v2

    if-eqz v2, :cond_c

    return-object p2

    .line 107
    :cond_c
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->buildFusedResponse(Ljava/util/List;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    move-result-object p1

    .line 108
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v2

    if-eqz v2, :cond_d

    return-object p2

    :cond_d
    if-nez v0, :cond_e

    .line 110
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;)V

    .line 111
    :cond_e
    iput-object v1, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;->searchResults:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    .line 112
    iput v5, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;->totalResultCount:I

    .line 113
    iput-object p1, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi$CommonApiSearchResult;->results:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    return-object v0
.end method
