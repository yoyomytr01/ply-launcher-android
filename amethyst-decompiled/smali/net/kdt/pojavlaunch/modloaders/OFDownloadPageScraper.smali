.class public Lnet/kdt/pojavlaunch/modloaders/OFDownloadPageScraper;
.super Ljava/lang/Object;
.source "OFDownloadPageScraper.java"

# interfaces
.implements Lorg/htmlcleaner/TagNodeVisitor;


# instance fields
.field private mDownloadFullUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static run(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/OFDownloadPageScraper;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/modloaders/OFDownloadPageScraper;-><init>()V

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/modloaders/OFDownloadPageScraper;->runInner(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private runInner(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    new-instance v0, Lorg/htmlcleaner/HtmlCleaner;

    invoke-direct {v0}, Lorg/htmlcleaner/HtmlCleaner;-><init>()V

    .line 20
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/net/URL;)Lorg/htmlcleaner/TagNode;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/htmlcleaner/TagNode;->traverse(Lorg/htmlcleaner/TagNodeVisitor;)V

    .line 21
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OFDownloadPageScraper;->mDownloadFullUrl:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public isDownloadUrl(Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/HtmlNode;)Z
    .locals 3

    .line 37
    instance-of v0, p2, Lorg/htmlcleaner/TagNode;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-nez p1, :cond_1

    return v1

    .line 39
    :cond_1
    check-cast p2, Lorg/htmlcleaner/TagNode;

    .line 40
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "span"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "id"

    .line 41
    invoke-virtual {p1, v0}, Lorg/htmlcleaner/TagNode;->getAttributeByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Download"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 42
    :cond_2
    invoke-virtual {p2}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "a"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "onclick"

    .line 43
    invoke-virtual {p2, p1}, Lorg/htmlcleaner/TagNode;->getAttributeByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "onDownload()"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    :goto_0
    return v1
.end method

.method public visit(Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/HtmlNode;)Z
    .locals 1

    .line 26
    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/OFDownloadPageScraper;->isDownloadUrl(Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/HtmlNode;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 27
    check-cast p2, Lorg/htmlcleaner/TagNode;

    .line 28
    const-string p1, "href"

    invoke-virtual {p2, p1}, Lorg/htmlcleaner/TagNode;->getAttributeByName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 29
    const-string p2, "https://"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "https://optifine.net/"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 30
    :cond_0
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OFDownloadPageScraper;->mDownloadFullUrl:Ljava/lang/String;

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method
