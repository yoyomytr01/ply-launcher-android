.class public Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;
.super Ljava/lang/Object;
.source "OptiFineScraper.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback<",
        "Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;",
        ">;"
    }
.end annotation


# instance fields
.field private mListInProgress:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;",
            ">;"
        }
    .end annotation
.end field

.field private mMinecraftVersion:Ljava/lang/String;

.field private final mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    .line 18
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;->minecraftVersions:Ljava/util/List;

    .line 19
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;->optifineVersions:Ljava/util/List;

    return-void
.end method

.method private getLinkHref(Lorg/htmlcleaner/TagNode;)Ljava/lang/String;
    .locals 5

    .line 72
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getChildTags()[Lorg/htmlcleaner/TagNode;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 73
    invoke-virtual {v2}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "a"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "href"

    invoke-virtual {v2, v3}, Lorg/htmlcleaner/TagNode;->hasAttribute(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 74
    invoke-virtual {v2, v3}, Lorg/htmlcleaner/TagNode;->getAttributeByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "http://"

    const-string v1, "https://"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private insertVersionContent(Lorg/htmlcleaner/TagNode;)V
    .locals 2

    .line 81
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mListInProgress:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mMinecraftVersion:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 82
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;->minecraftVersions:Ljava/util/List;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mMinecraftVersion:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;->optifineVersions:Ljava/util/List;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mListInProgress:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    if-eqz p1, :cond_1

    .line 86
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mMinecraftVersion:Ljava/lang/String;

    .line 87
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mListInProgress:Ljava/util/List;

    :cond_1
    return-void
.end method

.method private isDownloadLine(Lorg/htmlcleaner/TagNode;)Z
    .locals 2

    .line 46
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "tr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    const-string v0, "class"

    invoke-virtual {p1, v0}, Lorg/htmlcleaner/TagNode;->hasAttribute(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 48
    invoke-virtual {p1, v0}, Lorg/htmlcleaner/TagNode;->getAttributeByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "downloadLine"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isMinecraftVersionTag(Lorg/htmlcleaner/TagNode;)Z
    .locals 2

    .line 52
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "h2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Minecraft "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private traverseDownloadLine(Lorg/htmlcleaner/TagNode;)V
    .locals 6

    .line 57
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;-><init>()V

    .line 58
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mMinecraftVersion:Ljava/lang/String;

    iput-object v1, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;->minecraftVersion:Ljava/lang/String;

    .line 59
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getChildTags()[Lorg/htmlcleaner/TagNode;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 60
    invoke-virtual {v3}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "td"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    .line 61
    :cond_0
    const-string v4, "class"

    invoke-virtual {v3, v4}, Lorg/htmlcleaner/TagNode;->getAttributeByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    const-string v5, "colFile"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "colMirror"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 66
    :cond_1
    invoke-direct {p0, v3}, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->getLinkHref(Lorg/htmlcleaner/TagNode;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;->downloadUrl:Ljava/lang/String;

    goto :goto_1

    .line 63
    :cond_2
    invoke-virtual {v3}, Lorg/htmlcleaner/TagNode;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;->versionName:Ljava/lang/String;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 69
    :cond_3
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mListInProgress:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public bridge synthetic process(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;
        }
    .end annotation

    .line 11
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->process(Ljava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    move-result-object p1

    return-object p1
.end method

.method public process(Ljava/lang/String;)Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;
        }
    .end annotation

    .line 24
    new-instance v0, Lorg/htmlcleaner/HtmlCleaner;

    invoke-direct {v0}, Lorg/htmlcleaner/HtmlCleaner;-><init>()V

    .line 25
    invoke-virtual {v0, p1}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object p1

    .line 26
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->traverseTagNode(Lorg/htmlcleaner/TagNode;)V

    const/4 p1, 0x0

    .line 27
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->insertVersionContent(Lorg/htmlcleaner/TagNode;)V

    .line 28
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;->optifineVersions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;->minecraftVersions:Ljava/util/List;

    .line 29
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt v0, v1, :cond_0

    .line 30
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    return-object p1

    .line 29
    :cond_0
    new-instance v0, Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;

    invoke-direct {v0, p1}, Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public traverseTagNode(Lorg/htmlcleaner/TagNode;)V
    .locals 3

    .line 34
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->isDownloadLine(Lorg/htmlcleaner/TagNode;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->mMinecraftVersion:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 35
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->traverseDownloadLine(Lorg/htmlcleaner/TagNode;)V

    goto :goto_1

    .line 36
    :cond_0
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->isMinecraftVersionTag(Lorg/htmlcleaner/TagNode;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 37
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->insertVersionContent(Lorg/htmlcleaner/TagNode;)V

    goto :goto_1

    .line 39
    :cond_1
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getChildTags()[Lorg/htmlcleaner/TagNode;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    .line 40
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;->traverseTagNode(Lorg/htmlcleaner/TagNode;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method
