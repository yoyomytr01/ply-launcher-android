.class public Lorg/htmlcleaner/DomSerializer;
.super Ljava/lang/Object;
.source "DomSerializer.java"


# instance fields
.field protected escapeXml:Z

.field protected props:Lorg/htmlcleaner/CleanerProperties;


# direct methods
.method public constructor <init>(Lorg/htmlcleaner/CleanerProperties;)V
    .locals 1

    const/4 v0, 0x1

    .line 30
    invoke-direct {p0, p1, v0}, Lorg/htmlcleaner/DomSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;Z)V

    return-void
.end method

.method public constructor <init>(Lorg/htmlcleaner/CleanerProperties;Z)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lorg/htmlcleaner/DomSerializer;->props:Lorg/htmlcleaner/CleanerProperties;

    .line 26
    iput-boolean p2, p0, Lorg/htmlcleaner/DomSerializer;->escapeXml:Z

    return-void
.end method

.method private createSubnodes(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/util/List;)V
    .locals 7

    if-eqz p3, :cond_8

    .line 77
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_0
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 78
    instance-of v1, v0, Lorg/htmlcleaner/CommentNode;

    if-eqz v1, :cond_1

    .line 79
    check-cast v0, Lorg/htmlcleaner/CommentNode;

    .line 80
    invoke-virtual {v0}, Lorg/htmlcleaner/CommentNode;->getContent()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/w3c/dom/Document;->createComment(Ljava/lang/String;)Lorg/w3c/dom/Comment;

    move-result-object v0

    .line 81
    invoke-interface {p2, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_0

    .line 82
    :cond_1
    instance-of v1, v0, Lorg/htmlcleaner/ContentNode;

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    .line 83
    check-cast v0, Lorg/htmlcleaner/ContentNode;

    .line 84
    invoke-virtual {v0}, Lorg/htmlcleaner/ContentNode;->getContent()Ljava/lang/String;

    move-result-object v0

    .line 85
    invoke-virtual {p0, p2}, Lorg/htmlcleaner/DomSerializer;->dontEscape(Lorg/w3c/dom/Element;)Z

    move-result v1

    .line 86
    iget-boolean v3, p0, Lorg/htmlcleaner/DomSerializer;->escapeXml:Z

    if-eqz v3, :cond_2

    if-nez v1, :cond_2

    .line 87
    iget-object v3, p0, Lorg/htmlcleaner/DomSerializer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-static {v0, v3, v2}, Lorg/htmlcleaner/Utils;->escapeXml(Ljava/lang/String;Lorg/htmlcleaner/CleanerProperties;Z)Ljava/lang/String;

    move-result-object v0

    :cond_2
    if-eqz v1, :cond_3

    .line 89
    invoke-interface {p1, v0}, Lorg/w3c/dom/Document;->createCDATASection(Ljava/lang/String;)Lorg/w3c/dom/CDATASection;

    move-result-object v0

    goto :goto_1

    :cond_3
    invoke-interface {p1, v0}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object v0

    :goto_1
    invoke-interface {p2, v0}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_0

    .line 90
    :cond_4
    instance-of v1, v0, Lorg/htmlcleaner/TagNode;

    if-eqz v1, :cond_7

    .line 91
    check-cast v0, Lorg/htmlcleaner/TagNode;

    .line 92
    invoke-virtual {v0}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    .line 93
    invoke-virtual {v0}, Lorg/htmlcleaner/TagNode;->getAttributes()Ljava/util/Map;

    move-result-object v3

    .line 94
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 95
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 96
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 97
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 98
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 99
    iget-boolean v6, p0, Lorg/htmlcleaner/DomSerializer;->escapeXml:Z

    if-eqz v6, :cond_5

    .line 100
    iget-object v6, p0, Lorg/htmlcleaner/DomSerializer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-static {v4, v6, v2}, Lorg/htmlcleaner/Utils;->escapeXml(Ljava/lang/String;Lorg/htmlcleaner/CleanerProperties;Z)Ljava/lang/String;

    move-result-object v4

    .line 102
    :cond_5
    invoke-interface {v1, v5, v4}, Lorg/w3c/dom/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 106
    :cond_6
    invoke-virtual {v0}, Lorg/htmlcleaner/TagNode;->getAllChildren()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, p1, v1, v0}, Lorg/htmlcleaner/DomSerializer;->createSubnodes(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/util/List;)V

    .line 108
    invoke-interface {p2, v1}, Lorg/w3c/dom/Element;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto/16 :goto_0

    .line 109
    :cond_7
    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_0

    .line 110
    check-cast v0, Ljava/util/List;

    .line 111
    invoke-direct {p0, p1, p2, v0}, Lorg/htmlcleaner/DomSerializer;->createSubnodes(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/util/List;)V

    goto/16 :goto_0

    :cond_8
    return-void
.end method


# virtual methods
.method public createDOM(Lorg/htmlcleaner/TagNode;)Lorg/w3c/dom/Document;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/parsers/ParserConfigurationException;
        }
    .end annotation

    .line 34
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v0

    .line 35
    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0

    .line 36
    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilder;->getDOMImplementation()Lorg/w3c/dom/DOMImplementation;

    move-result-object v1

    .line 44
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getDocType()Lorg/htmlcleaner/DoctypeToken;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 45
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getDocType()Lorg/htmlcleaner/DoctypeToken;

    move-result-object v0

    invoke-virtual {v0}, Lorg/htmlcleaner/DoctypeToken;->getPart1()Ljava/lang/String;

    move-result-object v0

    .line 46
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getDocType()Lorg/htmlcleaner/DoctypeToken;

    move-result-object v2

    invoke-virtual {v2}, Lorg/htmlcleaner/DoctypeToken;->getPublicId()Ljava/lang/String;

    move-result-object v2

    .line 47
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getDocType()Lorg/htmlcleaner/DoctypeToken;

    move-result-object v3

    invoke-virtual {v3}, Lorg/htmlcleaner/DoctypeToken;->getSystemId()Ljava/lang/String;

    move-result-object v3

    .line 48
    invoke-interface {v1, v0, v2, v3}, Lorg/w3c/dom/DOMImplementation;->createDocumentType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/DocumentType;

    move-result-object v2

    .line 49
    const-string v3, ""

    invoke-virtual {p1, v3}, Lorg/htmlcleaner/TagNode;->getNamespaceURIOnPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v0, v2}, Lorg/w3c/dom/DOMImplementation;->createDocument(Ljava/lang/String;Ljava/lang/String;Lorg/w3c/dom/DocumentType;)Lorg/w3c/dom/Document;

    move-result-object v0

    goto :goto_0

    .line 51
    :cond_0
    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilder;->newDocument()Lorg/w3c/dom/Document;

    move-result-object v0

    .line 52
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->createElement(Ljava/lang/String;)Lorg/w3c/dom/Element;

    move-result-object v1

    .line 53
    invoke-interface {v0, v1}, Lorg/w3c/dom/Document;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    .line 56
    :goto_0
    invoke-interface {v0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v1

    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getAllChildren()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, Lorg/htmlcleaner/DomSerializer;->createSubnodes(Lorg/w3c/dom/Document;Lorg/w3c/dom/Element;Ljava/util/List;)V

    return-object v0
.end method

.method protected dontEscape(Lorg/w3c/dom/Element;)Z
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/htmlcleaner/DomSerializer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->isUseCdataForScriptAndStyle()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lorg/htmlcleaner/DomSerializer;->isScriptOrStyle(Lorg/w3c/dom/Element;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lorg/w3c/dom/Element;->hasChildNodes()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method protected isScriptOrStyle(Lorg/w3c/dom/Element;)Z
    .locals 1

    .line 62
    invoke-interface {p1}, Lorg/w3c/dom/Element;->getNodeName()Ljava/lang/String;

    move-result-object p1

    .line 63
    const-string v0, "script"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "style"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
