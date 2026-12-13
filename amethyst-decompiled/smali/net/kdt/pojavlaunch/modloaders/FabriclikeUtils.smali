.class public Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;
.super Ljava/lang/Object;
.source "FabriclikeUtils.java"


# static fields
.field public static final FABRIC_UTILS:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

.field private static final GAME_METADATA_URL:Ljava/lang/String; = "%s/versions/game"

.field private static final JSON_DOWNLOAD_URL:Ljava/lang/String; = "%s/versions/loader/%s/%s/profile/json"

.field private static final LOADER_METADATA_URL:Ljava/lang/String; = "%s/versions/loader/%s"

.field public static final QUILT_UTILS:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;


# instance fields
.field private final mApiUrl:Ljava/lang/String;

.field private final mCachePrefix:Ljava/lang/String;

.field private final mIconName:Ljava/lang/String;

.field private final mName:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$nTbel_IpBpQDYPNVZdR2ODDPyIQ(Ljava/lang/String;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->deserializeRawVersions(Ljava/lang/String;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 18
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    const-string v1, "fabric"

    const-string v2, "Fabric"

    const-string v3, "https://meta.fabricmc.net/v2"

    invoke-direct {v0, v3, v1, v2, v1}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->FABRIC_UTILS:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    .line 19
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    const-string v1, "quilt"

    const-string v2, "Quilt"

    const-string v3, "https://meta.quiltmc.org/v3"

    invoke-direct {v0, v3, v1, v2, v1}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->QUILT_UTILS:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mApiUrl:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mCachePrefix:Ljava/lang/String;

    .line 34
    iput-object p4, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mIconName:Ljava/lang/String;

    .line 35
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mName:Ljava/lang/String;

    return-void
.end method

.method private static deserializeLoaderVersions(Ljava/lang/String;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 82
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 83
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p0

    new-array p0, p0, [Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    const/4 v1, 0x0

    .line 84
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 85
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "loader"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 86
    new-instance v3, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    invoke-direct {v3}, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;-><init>()V

    .line 87
    const-string/jumbo v4, "version"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;->version:Ljava/lang/String;

    .line 89
    const-string v4, "stable"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 90
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, v3, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;->stable:Z

    goto :goto_1

    .line 92
    :cond_0
    iget-object v2, v3, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;->version:Ljava/lang/String;

    const-string v4, "beta"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    iput-boolean v2, v3, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;->stable:Z

    .line 94
    :goto_1
    aput-object v3, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private static deserializeRawVersions(Ljava/lang/String;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;
        }
    .end annotation

    .line 101
    :try_start_0
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const-class v1, [Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 103
    invoke-virtual {p0}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    .line 104
    new-instance p0, Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;-><init>(Ljava/lang/Exception;)V

    throw p0
.end method

.method static synthetic lambda$downloadLoaderVersions$0(Ljava/lang/String;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;
        }
    .end annotation

    .line 53
    :try_start_0
    invoke-static {p0}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->deserializeLoaderVersions(Ljava/lang/String;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 55
    new-instance v0, Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method


# virtual methods
.method public createJsonDownloadUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 66
    const-string v0, "UTF-8"

    :try_start_0
    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 67
    invoke-static {p2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mApiUrl:Ljava/lang/String;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p1, v1, v0

    const/4 p1, 0x2

    aput-object p2, v1, p1

    const-string p1, "%s/versions/loader/%s/%s/profile/json"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p1

    .line 69
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public downloadGameVersions()[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    :try_start_0
    const-string v0, "%s/versions/game"

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mApiUrl:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mCachePrefix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_game_versions"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadStringCached(Ljava/lang/String;Ljava/lang/String;Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    :try_end_0
    .catch Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public downloadLoaderVersions(Ljava/lang/String;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 50
    const-string v0, "%s/versions/loader/%s"

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mApiUrl:Ljava/lang/String;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object p1, v2, v1

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mCachePrefix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_loader_versions."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0, p1, v1}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadStringCached(Ljava/lang/String;Ljava/lang/String;Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    :try_end_0
    .catch Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 59
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getIconName()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mIconName:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->mName:Ljava/lang/String;

    return-object v0
.end method
