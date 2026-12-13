.class public Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;
.super Lorg/xml/sax/helpers/DefaultHandler;
.source "ForgeVersionListHandler.java"


# instance fields
.field private mCurrentVersion:Ljava/lang/StringBuilder;

.field private mForgeVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;->mCurrentVersion:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;->mCurrentVersion:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    :cond_0
    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 30
    const-string/jumbo p1, "version"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 31
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;->mCurrentVersion:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 32
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;->mForgeVersions:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 33
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;->mCurrentVersion:Ljava/lang/StringBuilder;

    :cond_0
    return-void
.end method

.method public getVersions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;->mForgeVersions:Ljava/util/List;

    return-object v0
.end method

.method public startDocument()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;->mForgeVersions:Ljava/util/List;

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 25
    const-string/jumbo p1, "version"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListHandler;->mCurrentVersion:Ljava/lang/StringBuilder;

    :cond_0
    return-void
.end method
