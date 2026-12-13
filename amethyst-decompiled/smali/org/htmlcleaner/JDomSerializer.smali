.class public Lorg/htmlcleaner/JDomSerializer;
.super Ljava/lang/Object;
.source "JDomSerializer.java"


# instance fields
.field protected escapeXml:Z

.field private factory:Lorg/jdom2/DefaultJDOMFactory;

.field protected props:Lorg/htmlcleaner/CleanerProperties;


# direct methods
.method public constructor <init>(Lorg/htmlcleaner/CleanerProperties;)V
    .locals 1

    const/4 v0, 0x1

    .line 32
    invoke-direct {p0, p1, v0}, Lorg/htmlcleaner/JDomSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;Z)V

    return-void
.end method

.method public constructor <init>(Lorg/htmlcleaner/CleanerProperties;Z)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lorg/htmlcleaner/JDomSerializer;->props:Lorg/htmlcleaner/CleanerProperties;

    .line 28
    iput-boolean p2, p0, Lorg/htmlcleaner/JDomSerializer;->escapeXml:Z

    return-void
.end method

.method private createElement(Lorg/htmlcleaner/TagNode;)Lorg/jdom2/Element;
    .locals 5

    .line 48
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v0

    .line 49
    iget-object v1, p0, Lorg/htmlcleaner/JDomSerializer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v1}, Lorg/htmlcleaner/CleanerProperties;->isNamespacesAware()Z

    move-result v1

    .line 50
    invoke-static {v0}, Lorg/htmlcleaner/Utils;->getXmlNSPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 51
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getNamespaceDeclarations()Ljava/util/Map;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    .line 54
    invoke-static {v0}, Lorg/htmlcleaner/Utils;->getXmlName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_4

    if-eqz v3, :cond_0

    .line 57
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    :cond_0
    if-nez v4, :cond_1

    .line 60
    invoke-virtual {p1, v2}, Lorg/htmlcleaner/TagNode;->getNamespaceURIOnPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    :cond_1
    if-nez v4, :cond_4

    move-object v4, v2

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_4

    if-eqz v3, :cond_3

    .line 69
    const-string v4, ""

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    :cond_3
    if-nez v4, :cond_4

    .line 72
    invoke-virtual {p1, v2}, Lorg/htmlcleaner/TagNode;->getNamespaceURIOnPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_4
    :goto_0
    if-eqz v1, :cond_6

    if-eqz v4, :cond_6

    if-nez v2, :cond_5

    .line 79
    invoke-static {v4}, Lorg/jdom2/Namespace;->getNamespace(Ljava/lang/String;)Lorg/jdom2/Namespace;

    move-result-object v2

    goto :goto_1

    :cond_5
    invoke-static {v2, v4}, Lorg/jdom2/Namespace;->getNamespace(Ljava/lang/String;Ljava/lang/String;)Lorg/jdom2/Namespace;

    move-result-object v2

    .line 80
    :goto_1
    iget-object v3, p0, Lorg/htmlcleaner/JDomSerializer;->factory:Lorg/jdom2/DefaultJDOMFactory;

    invoke-virtual {v3, v0, v2}, Lorg/jdom2/DefaultJDOMFactory;->element(Ljava/lang/String;Lorg/jdom2/Namespace;)Lorg/jdom2/Element;

    move-result-object v0

    goto :goto_2

    .line 82
    :cond_6
    iget-object v2, p0, Lorg/htmlcleaner/JDomSerializer;->factory:Lorg/jdom2/DefaultJDOMFactory;

    invoke-virtual {v2, v0}, Lorg/jdom2/DefaultJDOMFactory;->element(Ljava/lang/String;)Lorg/jdom2/Element;

    move-result-object v0

    :goto_2
    if-eqz v1, :cond_7

    .line 86
    invoke-direct {p0, p1, v0}, Lorg/htmlcleaner/JDomSerializer;->defineNamespaceDeclarations(Lorg/htmlcleaner/TagNode;Lorg/jdom2/Element;)V

    :cond_7
    return-object v0
.end method

.method private createSubnodes(Lorg/jdom2/Element;Ljava/util/List;)V
    .locals 4

    if-eqz p2, :cond_8

    .line 135
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 136
    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 137
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 138
    instance-of v1, v0, Lorg/htmlcleaner/CommentNode;

    if-eqz v1, :cond_1

    .line 139
    check-cast v0, Lorg/htmlcleaner/CommentNode;

    .line 140
    iget-object v1, p0, Lorg/htmlcleaner/JDomSerializer;->factory:Lorg/jdom2/DefaultJDOMFactory;

    invoke-virtual {v0}, Lorg/htmlcleaner/CommentNode;->getContent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/jdom2/DefaultJDOMFactory;->comment(Ljava/lang/String;)Lorg/jdom2/Comment;

    move-result-object v0

    .line 141
    invoke-virtual {p1, v0}, Lorg/jdom2/Element;->addContent(Lorg/jdom2/Content;)Lorg/jdom2/Element;

    goto :goto_0

    .line 142
    :cond_1
    instance-of v1, v0, Lorg/htmlcleaner/ContentNode;

    if-eqz v1, :cond_6

    .line 143
    invoke-virtual {p1}, Lorg/jdom2/Element;->getName()Ljava/lang/String;

    move-result-object v1

    .line 144
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 145
    iget-object v2, p0, Lorg/htmlcleaner/JDomSerializer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v2}, Lorg/htmlcleaner/CleanerProperties;->isUseCdataForScriptAndStyle()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    const-string v2, "script"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "style"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    .line 147
    :goto_1
    iget-boolean v2, p0, Lorg/htmlcleaner/JDomSerializer;->escapeXml:Z

    if-eqz v2, :cond_4

    if-nez v1, :cond_4

    .line 148
    iget-object v2, p0, Lorg/htmlcleaner/JDomSerializer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-static {v0, v2, v3}, Lorg/htmlcleaner/Utils;->escapeXml(Ljava/lang/String;Lorg/htmlcleaner/CleanerProperties;Z)Ljava/lang/String;

    move-result-object v0

    :cond_4
    if-eqz v1, :cond_5

    .line 150
    iget-object v1, p0, Lorg/htmlcleaner/JDomSerializer;->factory:Lorg/jdom2/DefaultJDOMFactory;

    invoke-virtual {v1, v0}, Lorg/jdom2/DefaultJDOMFactory;->cdata(Ljava/lang/String;)Lorg/jdom2/CDATA;

    move-result-object v0

    goto :goto_2

    :cond_5
    iget-object v1, p0, Lorg/htmlcleaner/JDomSerializer;->factory:Lorg/jdom2/DefaultJDOMFactory;

    invoke-virtual {v1, v0}, Lorg/jdom2/DefaultJDOMFactory;->text(Ljava/lang/String;)Lorg/jdom2/Text;

    move-result-object v0

    .line 151
    :goto_2
    invoke-virtual {p1, v0}, Lorg/jdom2/Element;->addContent(Lorg/jdom2/Content;)Lorg/jdom2/Element;

    goto :goto_0

    .line 152
    :cond_6
    instance-of v1, v0, Lorg/htmlcleaner/TagNode;

    if-eqz v1, :cond_7

    .line 153
    check-cast v0, Lorg/htmlcleaner/TagNode;

    .line 154
    invoke-direct {p0, v0}, Lorg/htmlcleaner/JDomSerializer;->createElement(Lorg/htmlcleaner/TagNode;)Lorg/jdom2/Element;

    move-result-object v1

    .line 156
    invoke-direct {p0, v0, v1}, Lorg/htmlcleaner/JDomSerializer;->setAttributes(Lorg/htmlcleaner/TagNode;Lorg/jdom2/Element;)V

    .line 159
    invoke-virtual {v0}, Lorg/htmlcleaner/TagNode;->getAllChildren()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lorg/htmlcleaner/JDomSerializer;->createSubnodes(Lorg/jdom2/Element;Ljava/util/List;)V

    .line 161
    invoke-virtual {p1, v1}, Lorg/jdom2/Element;->addContent(Lorg/jdom2/Content;)Lorg/jdom2/Element;

    goto/16 :goto_0

    .line 162
    :cond_7
    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_0

    .line 163
    check-cast v0, Ljava/util/List;

    .line 164
    invoke-direct {p0, p1, v0}, Lorg/htmlcleaner/JDomSerializer;->createSubnodes(Lorg/jdom2/Element;Ljava/util/List;)V

    goto/16 :goto_0

    :cond_8
    return-void
.end method

.method private defineNamespaceDeclarations(Lorg/htmlcleaner/TagNode;Lorg/jdom2/Element;)V
    .locals 3

    .line 92
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getNamespaceDeclarations()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 94
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 95
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 96
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 97
    const-string v2, ""

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v1, v0}, Lorg/jdom2/Namespace;->getNamespace(Ljava/lang/String;Ljava/lang/String;)Lorg/jdom2/Namespace;

    move-result-object v0

    goto :goto_2

    :cond_1
    :goto_1
    invoke-static {v0}, Lorg/jdom2/Namespace;->getNamespace(Ljava/lang/String;)Lorg/jdom2/Namespace;

    move-result-object v0

    .line 99
    :goto_2
    invoke-virtual {p2, v0}, Lorg/jdom2/Element;->addNamespaceDeclaration(Lorg/jdom2/Namespace;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method private setAttributes(Lorg/htmlcleaner/TagNode;Lorg/jdom2/Element;)V
    .locals 7

    .line 105
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getAttributes()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 106
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 107
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 108
    iget-boolean v3, p0, Lorg/htmlcleaner/JDomSerializer;->escapeXml:Z

    if-eqz v3, :cond_0

    .line 109
    iget-object v3, p0, Lorg/htmlcleaner/JDomSerializer;->props:Lorg/htmlcleaner/CleanerProperties;

    const/4 v4, 0x1

    invoke-static {v1, v3, v4}, Lorg/htmlcleaner/Utils;->escapeXml(Ljava/lang/String;Lorg/htmlcleaner/CleanerProperties;Z)Ljava/lang/String;

    move-result-object v1

    .line 111
    :cond_0
    invoke-static {v2}, Lorg/htmlcleaner/Utils;->getXmlNSPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    .line 114
    invoke-static {v2}, Lorg/htmlcleaner/Utils;->getXmlName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 115
    iget-object v5, p0, Lorg/htmlcleaner/JDomSerializer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v5}, Lorg/htmlcleaner/CleanerProperties;->isNamespacesAware()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 116
    invoke-virtual {p1, v3}, Lorg/htmlcleaner/TagNode;->getNamespaceURIOnPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1

    move-object v5, v3

    .line 120
    :cond_1
    const-string/jumbo v6, "xml"

    invoke-virtual {v3, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 121
    invoke-static {v3, v5}, Lorg/jdom2/Namespace;->getNamespace(Ljava/lang/String;Ljava/lang/String;)Lorg/jdom2/Namespace;

    move-result-object v4

    :cond_2
    if-nez v4, :cond_3

    .line 126
    invoke-virtual {p2, v2, v1}, Lorg/jdom2/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;)Lorg/jdom2/Element;

    goto :goto_0

    .line 128
    :cond_3
    invoke-virtual {p2, v2, v1, v4}, Lorg/jdom2/Element;->setAttribute(Ljava/lang/String;Ljava/lang/String;Lorg/jdom2/Namespace;)Lorg/jdom2/Element;

    goto :goto_0

    :cond_4
    return-void
.end method


# virtual methods
.method public createJDom(Lorg/htmlcleaner/TagNode;)Lorg/jdom2/Document;
    .locals 2

    .line 36
    new-instance v0, Lorg/jdom2/DefaultJDOMFactory;

    invoke-direct {v0}, Lorg/jdom2/DefaultJDOMFactory;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/JDomSerializer;->factory:Lorg/jdom2/DefaultJDOMFactory;

    .line 37
    invoke-direct {p0, p1}, Lorg/htmlcleaner/JDomSerializer;->createElement(Lorg/htmlcleaner/TagNode;)Lorg/jdom2/Element;

    move-result-object v0

    .line 38
    iget-object v1, p0, Lorg/htmlcleaner/JDomSerializer;->factory:Lorg/jdom2/DefaultJDOMFactory;

    invoke-virtual {v1, v0}, Lorg/jdom2/DefaultJDOMFactory;->document(Lorg/jdom2/Element;)Lorg/jdom2/Document;

    move-result-object v1

    .line 40
    invoke-direct {p0, p1, v0}, Lorg/htmlcleaner/JDomSerializer;->setAttributes(Lorg/htmlcleaner/TagNode;Lorg/jdom2/Element;)V

    .line 42
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getAllChildren()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lorg/htmlcleaner/JDomSerializer;->createSubnodes(Lorg/jdom2/Element;Ljava/util/List;)V

    return-object v1
.end method
