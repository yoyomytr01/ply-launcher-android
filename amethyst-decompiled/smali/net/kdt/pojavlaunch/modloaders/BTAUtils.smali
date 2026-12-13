.class public Lnet/kdt/pojavlaunch/modloaders/BTAUtils;
.super Ljava/lang/Object;
.source "BTAUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;,
        Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionsManifest;,
        Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;
    }
.end annotation


# static fields
.field private static final BASE_DOWNLOADS_URL:Ljava/lang/String; = "https://downloads.betterthanadventure.net/bta-client/"

.field private static final BTA_TESTED_VERSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final BUILD_TYPE_NIGHTLY:Ljava/lang/String; = "nightly"

.field private static final BUILD_TYPE_RELEASE:Ljava/lang/String; = "release"

.field private static final CLIENT_JAR_URL:Ljava/lang/String; = "https://downloads.betterthanadventure.net/bta-client/%s/%s/client.jar"

.field private static final ICON_URL:Ljava/lang/String; = "https://downloads.betterthanadventure.net/bta-client/%s/%s/auto/%s.png"

.field private static final MANIFEST_URL:Ljava/lang/String; = "https://downloads.betterthanadventure.net/bta-client/%s/versions.json"


# direct methods
.method public static synthetic $r8$lambda$0e7QTQLr-DYjd3LMPiQwD2OK0MY(Ljava/lang/String;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->processNightliesJson(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$1Jqzhu2JtkjQuNSodsVObMMs_Wc(Ljava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->processReleasesJson(Ljava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->BTA_TESTED_VERSIONS:Ljava/util/List;

    .line 27
    const-string/jumbo v1, "v7.3"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 28
    const-string/jumbo v1, "v7.2_01"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 29
    const-string/jumbo v1, "v7.2"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 30
    const-string/jumbo v1, "v7.1_01"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 31
    const-string/jumbo v1, "v7.1"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createVersionList(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;",
            ">;"
        }
    .end annotation

    .line 55
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p0, v0}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 56
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(I)V

    .line 60
    :goto_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 61
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_0

    goto :goto_0

    .line 63
    :cond_0
    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    .line 65
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->getClientJarUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 66
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->getIconUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, p0, v3, v4}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 69
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->trimToSize()V

    return-object v1
.end method

.method public static downloadVersionList()Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    :try_start_0
    const-string v0, "release"

    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->getManifest(Ljava/lang/String;Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;

    .line 104
    const-string v1, "nightly"

    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->getManifest(Ljava/lang/String;Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 105
    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;

    iget-object v3, v0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->testedVersions:Ljava/util/List;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->untestedVersions:Ljava/util/List;

    invoke-direct {v2, v3, v0, v1}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    :try_end_0
    .catch Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception v0

    .line 107
    const-string v1, "BTAUtils"

    const-string v2, "Failed to process json"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getClientJarUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x2

    .line 41
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p0, v0, p1

    const-string p0, "https://downloads.betterthanadventure.net/bta-client/%s/%s/client.jar"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getIconUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/16 v0, 0x2e

    const/16 v1, 0x5f

    .line 35
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 36
    const-string v1, "nightly"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "v"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    const/4 v1, 0x3

    .line 37
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p0, v1, p1

    const/4 p0, 0x2

    aput-object v0, v1, p0

    const-string p0, "https://downloads.betterthanadventure.net/bta-client/%s/%s/auto/%s.png"

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getManifest(Ljava/lang/String;Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-static {p0}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->getManifestUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bta_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadStringCached(Ljava/lang/String;Ljava/lang/String;Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static getManifestUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    .line 45
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "https://downloads.betterthanadventure.net/bta-client/%s/versions.json"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static processNightliesJson(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/gson/JsonParseException;
        }
    .end annotation

    .line 74
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const-class v1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionsManifest;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionsManifest;

    .line 75
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionsManifest;->versions:Ljava/util/List;

    const-string v0, "nightly"

    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->createVersionList(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static processReleasesJson(Ljava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/gson/JsonParseException;
        }
    .end annotation

    .line 79
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const-class v1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionsManifest;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionsManifest;

    .line 80
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionsManifest;->versions:Ljava/util/List;

    .line 81
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 82
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 83
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_0

    goto :goto_1

    .line 87
    :cond_0
    sget-object v3, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->BTA_TESTED_VERSIONS:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 88
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 90
    :cond_1
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 94
    :cond_2
    :goto_1
    new-instance p0, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;

    .line 95
    const-string v2, "release"

    invoke-static {v0, v2}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->createVersionList(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 96
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->createVersionList(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method
