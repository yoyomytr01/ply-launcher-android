.class public Lorg/htmlcleaner/HtmlCleaner;
.super Ljava/lang/Object;
.source "HtmlCleaner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/htmlcleaner/HtmlCleaner$OpenTags;,
        Lorg/htmlcleaner/HtmlCleaner$NestingState;,
        Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;,
        Lorg/htmlcleaner/HtmlCleaner$TagPos;
    }
.end annotation


# static fields
.field private static final MARKER_ATTRIBUTE:Ljava/lang/String; = "htmlcleaner_marker"


# instance fields
.field private properties:Lorg/htmlcleaner/CleanerProperties;

.field private transformations:Lorg/htmlcleaner/CleanerTransformations;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 307
    invoke-direct {p0, v0, v0}, Lorg/htmlcleaner/HtmlCleaner;-><init>(Lorg/htmlcleaner/ITagInfoProvider;Lorg/htmlcleaner/CleanerProperties;)V

    return-void
.end method

.method public constructor <init>(Lorg/htmlcleaner/CleanerProperties;)V
    .locals 1

    const/4 v0, 0x0

    .line 323
    invoke-direct {p0, v0, p1}, Lorg/htmlcleaner/HtmlCleaner;-><init>(Lorg/htmlcleaner/ITagInfoProvider;Lorg/htmlcleaner/CleanerProperties;)V

    return-void
.end method

.method public constructor <init>(Lorg/htmlcleaner/ITagInfoProvider;)V
    .locals 1

    const/4 v0, 0x0

    .line 315
    invoke-direct {p0, p1, v0}, Lorg/htmlcleaner/HtmlCleaner;-><init>(Lorg/htmlcleaner/ITagInfoProvider;Lorg/htmlcleaner/CleanerProperties;)V

    return-void
.end method

.method public constructor <init>(Lorg/htmlcleaner/ITagInfoProvider;Lorg/htmlcleaner/CleanerProperties;)V
    .locals 0

    .line 331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p2, :cond_0

    .line 332
    new-instance p2, Lorg/htmlcleaner/CleanerProperties;

    invoke-direct {p2}, Lorg/htmlcleaner/CleanerProperties;-><init>()V

    :cond_0
    iput-object p2, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    if-nez p1, :cond_1

    .line 333
    sget-object p1, Lorg/htmlcleaner/DefaultTagProvider;->INSTANCE:Lorg/htmlcleaner/DefaultTagProvider;

    :cond_1
    invoke-virtual {p2, p1}, Lorg/htmlcleaner/CleanerProperties;->setTagInfoProvider(Lorg/htmlcleaner/ITagInfoProvider;)V

    return-void
.end method

.method private addAttributesToTag(Lorg/htmlcleaner/TagNode;Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/htmlcleaner/TagNode;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_1

    .line 535
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getAttributes()Ljava/util/Map;

    move-result-object v0

    .line 536
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 537
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 538
    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 539
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 540
    invoke-virtual {p1, v2, v1}, Lorg/htmlcleaner/TagNode;->addAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private addIfNeededToPruneSet(Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)Z
    .locals 4

    .line 1037
    iget-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->pruneTagSet:Ljava/util/Set;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 1038
    iget-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->pruneTagSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/htmlcleaner/conditional/ITagNodeCondition;

    .line 1039
    invoke-interface {v2, p1}, Lorg/htmlcleaner/conditional/ITagNodeCondition;->satisfy(Lorg/htmlcleaner/TagNode;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1040
    invoke-virtual {p0, p1, p2}, Lorg/htmlcleaner/HtmlCleaner;->addPruneNode(Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)V

    .line 1041
    iget-object p2, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {p2, v2, p1}, Lorg/htmlcleaner/CleanerProperties;->fireConditionModification(Lorg/htmlcleaner/conditional/ITagNodeCondition;Lorg/htmlcleaner/TagNode;)V

    return v1

    .line 1047
    :cond_1
    iget-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->allowTagSet:Ljava/util/Set;

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    iget-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->allowTagSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 1048
    iget-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->allowTagSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/htmlcleaner/conditional/ITagNodeCondition;

    .line 1049
    invoke-interface {v3, p1}, Lorg/htmlcleaner/conditional/ITagNodeCondition;->satisfy(Lorg/htmlcleaner/TagNode;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v2

    .line 1053
    :cond_3
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->isAutoGenerated()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1054
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    sget-object v2, Lorg/htmlcleaner/audit/ErrorType;->NotAllowedTag:Lorg/htmlcleaner/audit/ErrorType;

    invoke-virtual {v0, v1, p1, v2}, Lorg/htmlcleaner/CleanerProperties;->fireUserDefinedModification(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    .line 1056
    :cond_4
    invoke-virtual {p0, p1, p2}, Lorg/htmlcleaner/HtmlCleaner;->addPruneNode(Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)V

    return v1

    :cond_5
    return v2
.end method

.method private addPossibleHeadCandidate(Lorg/htmlcleaner/TagInfo;Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)V
    .locals 1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 1013
    invoke-virtual {p1}, Lorg/htmlcleaner/TagInfo;->isHeadTag()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lorg/htmlcleaner/TagInfo;->isHeadAndBodyTag()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p3, Lorg/htmlcleaner/CleanTimeValues;->_headOpened:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p3, Lorg/htmlcleaner/CleanTimeValues;->_bodyOpened:Z

    if-nez p1, :cond_1

    .line 1014
    :cond_0
    iget-object p1, p3, Lorg/htmlcleaner/CleanTimeValues;->_headTags:Ljava/util/Set;

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method private calculateRootNode(Lorg/htmlcleaner/CleanTimeValues;Ljava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/htmlcleaner/CleanTimeValues;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 484
    iget-object v0, p1, Lorg/htmlcleaner/CleanTimeValues;->htmlNode:Lorg/htmlcleaner/TagNode;

    iput-object v0, p1, Lorg/htmlcleaner/CleanTimeValues;->rootNode:Lorg/htmlcleaner/TagNode;

    .line 500
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->isOmitHtmlEnvelope()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 501
    iget-object v0, p1, Lorg/htmlcleaner/CleanTimeValues;->bodyNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v0}, Lorg/htmlcleaner/TagNode;->getAllChildren()Ljava/util/List;

    move-result-object v0

    .line 502
    new-instance v1, Lorg/htmlcleaner/TagNode;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lorg/htmlcleaner/TagNode;-><init>(Ljava/lang/String;)V

    iput-object v1, p1, Lorg/htmlcleaner/CleanTimeValues;->rootNode:Lorg/htmlcleaner/TagNode;

    if-eqz v0, :cond_0

    .line 504
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 505
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 506
    iget-object v2, p1, Lorg/htmlcleaner/CleanTimeValues;->rootNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v2, v1}, Lorg/htmlcleaner/TagNode;->addChild(Ljava/lang/Object;)V

    goto :goto_0

    .line 510
    :cond_0
    iget-object v0, p1, Lorg/htmlcleaner/CleanTimeValues;->rootNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v0}, Lorg/htmlcleaner/TagNode;->getAttributes()Ljava/util/Map;

    move-result-object v0

    .line 512
    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v1}, Lorg/htmlcleaner/CleanerProperties;->isNamespacesAware()Z

    move-result v1

    if-eqz v1, :cond_2

    if-eqz p2, :cond_2

    .line 513
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 514
    :cond_1
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 515
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 516
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "xmlns:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 520
    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string/jumbo v3, "xml"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 521
    iget-object v3, p1, Lorg/htmlcleaner/CleanTimeValues;->rootNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v3, v2, v1}, Lorg/htmlcleaner/TagNode;->addAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method private closeAll(Ljava/util/List;Lorg/htmlcleaner/CleanTimeValues;)V
    .locals 6

    .line 997
    invoke-direct {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v0

    invoke-static {v0}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$1500(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object v0

    .line 998
    invoke-direct {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v1

    invoke-static {v1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$600(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    .line 999
    iget-object v3, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-static {v2}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result v2

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/htmlcleaner/TagNode;

    sget-object v4, Lorg/htmlcleaner/audit/ErrorType;->UnclosedTag:Lorg/htmlcleaner/audit/ErrorType;

    const/4 v5, 0x1

    invoke-virtual {v3, v5, v2, v4}, Lorg/htmlcleaner/CleanerProperties;->fireHtmlError(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1002
    invoke-direct {p0, p1, v0, v1, p2}, Lorg/htmlcleaner/HtmlCleaner;->closeSnippet(Ljava/util/List;Lorg/htmlcleaner/HtmlCleaner$TagPos;Ljava/lang/Object;Lorg/htmlcleaner/CleanTimeValues;)Ljava/util/List;

    :cond_1
    return-void
.end method

.method private closeSnippet(Ljava/util/List;Lorg/htmlcleaner/HtmlCleaner$TagPos;Ljava/lang/Object;Lorg/htmlcleaner/CleanTimeValues;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List;",
            "Lorg/htmlcleaner/HtmlCleaner$TagPos;",
            "Ljava/lang/Object;",
            "Lorg/htmlcleaner/CleanTimeValues;",
            ")",
            "Ljava/util/List<",
            "Lorg/htmlcleaner/TagNode;",
            ">;"
        }
    .end annotation

    .line 937
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 938
    invoke-static {p2}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result p2

    invoke-interface {p1, p2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p1

    .line 941
    invoke-interface {p1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    const/4 v3, 0x0

    :goto_0
    if-nez p3, :cond_0

    if-eqz v3, :cond_1

    :cond_0
    if-eqz p3, :cond_8

    if-eq p2, p3, :cond_8

    .line 945
    :cond_1
    invoke-direct {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->isStartToken(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 946
    move-object v5, p2

    check-cast v5, Lorg/htmlcleaner/TagNode;

    .line 947
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 948
    invoke-virtual {v5}, Lorg/htmlcleaner/TagNode;->getItemsToMove()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 950
    invoke-direct {p0, p4}, Lorg/htmlcleaner/HtmlCleaner;->pushNesting(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$NestingState;

    .line 951
    invoke-interface {v6, v2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v7

    invoke-virtual {p0, v6, v7, p4}, Lorg/htmlcleaner/HtmlCleaner;->makeTree(Ljava/util/List;Ljava/util/ListIterator;Lorg/htmlcleaner/CleanTimeValues;)V

    .line 952
    invoke-direct {p0, v6, p4}, Lorg/htmlcleaner/HtmlCleaner;->closeAll(Ljava/util/List;Lorg/htmlcleaner/CleanTimeValues;)V

    .line 953
    invoke-virtual {v5, v1}, Lorg/htmlcleaner/TagNode;->setItemsToMove(Ljava/util/List;)V

    .line 954
    invoke-direct {p0, p4}, Lorg/htmlcleaner/HtmlCleaner;->popNesting(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$NestingState;

    .line 957
    :cond_2
    invoke-direct {p0, v5}, Lorg/htmlcleaner/HtmlCleaner;->createTagNode(Lorg/htmlcleaner/TagNode;)Lorg/htmlcleaner/TagNode;

    move-result-object v5

    .line 958
    invoke-virtual {p0}, Lorg/htmlcleaner/HtmlCleaner;->getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;

    move-result-object v7

    invoke-virtual {v5}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Lorg/htmlcleaner/ITagInfoProvider;->getTagInfo(Ljava/lang/String;)Lorg/htmlcleaner/TagInfo;

    move-result-object v7

    .line 959
    invoke-direct {p0, v7, v5, p4}, Lorg/htmlcleaner/HtmlCleaner;->addPossibleHeadCandidate(Lorg/htmlcleaner/TagInfo;Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)V

    if-eqz v4, :cond_3

    .line 961
    invoke-virtual {v4, v6}, Lorg/htmlcleaner/TagNode;->addChildren(Ljava/util/List;)V

    .line 962
    invoke-virtual {v4, v5}, Lorg/htmlcleaner/TagNode;->addChild(Ljava/lang/Object;)V

    .line 963
    invoke-interface {p1, v1}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    if-eqz v6, :cond_4

    .line 966
    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 967
    invoke-interface {p1, v6}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto :goto_1

    .line 969
    :cond_4
    invoke-interface {p1, v5}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    .line 973
    :goto_1
    invoke-direct {p0, p4}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v4

    invoke-virtual {v5}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$1400(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;)V

    move-object v4, v5

    goto :goto_2

    :cond_5
    if-eqz v4, :cond_6

    .line 977
    invoke-interface {p1, v1}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    if-eqz p2, :cond_6

    .line 979
    invoke-virtual {v4, p2}, Lorg/htmlcleaner/TagNode;->addChild(Ljava/lang/Object;)V

    .line 984
    :cond_6
    :goto_2
    invoke-interface {p1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 985
    invoke-interface {p1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object p2

    goto :goto_0

    :cond_7
    const/4 v3, 0x1

    goto :goto_0

    :cond_8
    return-object v0
.end method

.method private createDocumentNodes(Ljava/util/List;Lorg/htmlcleaner/CleanTimeValues;)V
    .locals 5

    .line 881
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 882
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 883
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 891
    :cond_1
    instance-of v2, v0, Lorg/htmlcleaner/TagNode;

    if-eqz v2, :cond_2

    .line 892
    move-object v2, v0

    check-cast v2, Lorg/htmlcleaner/TagNode;

    .line 893
    invoke-virtual {p0}, Lorg/htmlcleaner/HtmlCleaner;->getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;

    move-result-object v3

    invoke-virtual {v2}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Lorg/htmlcleaner/ITagInfoProvider;->getTagInfo(Ljava/lang/String;)Lorg/htmlcleaner/TagInfo;

    move-result-object v3

    .line 894
    invoke-direct {p0, v3, v2, p2}, Lorg/htmlcleaner/HtmlCleaner;->addPossibleHeadCandidate(Lorg/htmlcleaner/TagInfo;Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)V

    goto :goto_1

    .line 896
    :cond_2
    instance-of v2, v0, Lorg/htmlcleaner/ContentNode;

    if-eqz v2, :cond_3

    .line 897
    const-string v2, ""

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v1, v2

    :cond_3
    :goto_1
    if-eqz v1, :cond_0

    .line 902
    iget-object v1, p2, Lorg/htmlcleaner/CleanTimeValues;->bodyNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v1, v0}, Lorg/htmlcleaner/TagNode;->addChild(Ljava/lang/Object;)V

    goto :goto_0

    .line 907
    :cond_4
    iget-object p1, p2, Lorg/htmlcleaner/CleanTimeValues;->_headTags:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 908
    :cond_5
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 909
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/htmlcleaner/TagNode;

    .line 912
    invoke-virtual {v0}, Lorg/htmlcleaner/TagNode;->getParent()Lorg/htmlcleaner/TagNode;

    move-result-object v2

    :goto_3
    if-eqz v2, :cond_7

    .line 915
    iget-object v3, p2, Lorg/htmlcleaner/CleanTimeValues;->_headTags:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/4 v2, 0x0

    goto :goto_4

    .line 919
    :cond_6
    invoke-virtual {v2}, Lorg/htmlcleaner/TagNode;->getParent()Lorg/htmlcleaner/TagNode;

    move-result-object v2

    goto :goto_3

    :cond_7
    const/4 v2, 0x1

    :goto_4
    if-eqz v2, :cond_5

    .line 923
    invoke-virtual {v0}, Lorg/htmlcleaner/TagNode;->removeFromTree()Z

    .line 924
    iget-object v2, p2, Lorg/htmlcleaner/CleanTimeValues;->headNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v2, v0}, Lorg/htmlcleaner/TagNode;->addChild(Ljava/lang/Object;)V

    goto :goto_2

    :cond_8
    return-void
.end method

.method private createTagNode(Lorg/htmlcleaner/TagNode;)Lorg/htmlcleaner/TagNode;
    .locals 0

    .line 600
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->setFormed()V

    return-object p1
.end method

.method private getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;
    .locals 0

    .line 1135
    iget-object p1, p1, Lorg/htmlcleaner/CleanTimeValues;->nestingStates:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/htmlcleaner/HtmlCleaner$NestingState;

    invoke-virtual {p1}, Lorg/htmlcleaner/HtmlCleaner$NestingState;->getChildBreaks()Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object p1

    return-object p1
.end method

.method private getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;
    .locals 0

    .line 1131
    iget-object p1, p1, Lorg/htmlcleaner/CleanTimeValues;->nestingStates:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/htmlcleaner/HtmlCleaner$NestingState;

    invoke-virtual {p1}, Lorg/htmlcleaner/HtmlCleaner$NestingState;->getOpenTags()Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object p1

    return-object p1
.end method

.method private isAllowedInLastOpenTag(Lorg/htmlcleaner/BaseToken;Lorg/htmlcleaner/CleanTimeValues;)Z
    .locals 1

    .line 605
    invoke-direct {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object p2

    invoke-static {p2}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$700(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 607
    invoke-static {p2}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$300(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Lorg/htmlcleaner/TagInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 608
    invoke-static {p2}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$300(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Lorg/htmlcleaner/TagInfo;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/htmlcleaner/TagInfo;->allowsItem(Lorg/htmlcleaner/BaseToken;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private isFatalTagSatisfied(Lorg/htmlcleaner/TagInfo;Lorg/htmlcleaner/CleanTimeValues;)Z
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 553
    invoke-virtual {p1}, Lorg/htmlcleaner/TagInfo;->getFatalTag()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 554
    :cond_0
    invoke-direct {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object p2

    invoke-static {p2, p1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$400(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;)Z

    move-result v0

    :cond_1
    :goto_0
    return v0
.end method

.method private isStartToken(Ljava/lang/Object;)Z
    .locals 1

    .line 629
    instance-of v0, p1, Lorg/htmlcleaner/TagNode;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/htmlcleaner/TagNode;

    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->isFormed()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private markNodesToPrune(Ljava/util/List;Lorg/htmlcleaner/CleanTimeValues;)Z
    .locals 3

    .line 462
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 463
    instance-of v2, v1, Lorg/htmlcleaner/TagNode;

    if-eqz v2, :cond_0

    iget-object v2, p2, Lorg/htmlcleaner/CleanTimeValues;->pruneNodeSet:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 464
    check-cast v1, Lorg/htmlcleaner/TagNode;

    .line 465
    invoke-direct {p0, v1, p2}, Lorg/htmlcleaner/HtmlCleaner;->addIfNeededToPruneSet(Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    .line 467
    :cond_1
    invoke-virtual {v1}, Lorg/htmlcleaner/TagNode;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 468
    invoke-virtual {v1}, Lorg/htmlcleaner/TagNode;->getAllChildren()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lorg/htmlcleaner/HtmlCleaner;->markNodesToPrune(Ljava/util/List;Lorg/htmlcleaner/CleanTimeValues;)Z

    move-result v1

    or-int/2addr v0, v1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private mustAddRequiredParent(Lorg/htmlcleaner/TagInfo;Lorg/htmlcleaner/CleanTimeValues;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 567
    invoke-virtual {p1}, Lorg/htmlcleaner/TagInfo;->getRequiredParent()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 569
    invoke-virtual {p1}, Lorg/htmlcleaner/TagInfo;->getFatalTag()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 572
    invoke-direct {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v2

    invoke-static {v2, v1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$500(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;)Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 574
    invoke-static {v1}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    .line 579
    :goto_0
    invoke-direct {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v2

    invoke-static {v2}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$600(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Ljava/util/List;

    move-result-object v2

    invoke-direct {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object p2

    invoke-static {p2}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$600(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-interface {v2, p2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p2

    .line 580
    :cond_1
    invoke-interface {p2}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    .line 581
    invoke-interface {p2}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    .line 582
    invoke-static {v2}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$000(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lorg/htmlcleaner/TagInfo;->isHigher(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 583
    invoke-static {v2}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result p1

    if-gt p1, v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    return v3

    :cond_4
    return v0
.end method

.method private newTagNode(Ljava/lang/String;)Lorg/htmlcleaner/TagNode;
    .locals 1

    .line 595
    new-instance v0, Lorg/htmlcleaner/TagNode;

    invoke-direct {v0, p1}, Lorg/htmlcleaner/TagNode;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private popNesting(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$NestingState;
    .locals 0

    .line 1143
    iget-object p1, p1, Lorg/htmlcleaner/CleanTimeValues;->nestingStates:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/htmlcleaner/HtmlCleaner$NestingState;

    return-object p1
.end method

.method private pushNesting(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$NestingState;
    .locals 1

    .line 1140
    iget-object p1, p1, Lorg/htmlcleaner/CleanTimeValues;->nestingStates:Ljava/util/Stack;

    new-instance v0, Lorg/htmlcleaner/HtmlCleaner$NestingState;

    invoke-direct {v0, p0}, Lorg/htmlcleaner/HtmlCleaner$NestingState;-><init>(Lorg/htmlcleaner/HtmlCleaner;)V

    invoke-virtual {p1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/htmlcleaner/HtmlCleaner$NestingState;

    return-object p1
.end method

.method private reopenBrokenNode(Ljava/util/ListIterator;Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ListIterator<",
            "Lorg/htmlcleaner/BaseToken;",
            ">;",
            "Lorg/htmlcleaner/TagNode;",
            "Lorg/htmlcleaner/CleanTimeValues;",
            ")V"
        }
    .end annotation

    .line 863
    invoke-virtual {p2}, Lorg/htmlcleaner/TagNode;->makeCopy()Lorg/htmlcleaner/TagNode;

    move-result-object v0

    const/4 v1, 0x1

    .line 864
    invoke-virtual {v0, v1}, Lorg/htmlcleaner/TagNode;->setAutoGenerated(Z)V

    .line 865
    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/htmlcleaner/TagNode;->removeAttribute(Ljava/lang/String;)V

    .line 866
    invoke-interface {p1, v0}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 867
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object p3

    invoke-virtual {p2}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1}, Ljava/util/ListIterator;->previousIndex()I

    move-result p1

    invoke-static {p3, p2, p1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$1300(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;I)V

    return-void
.end method

.method private saveToLastOpenTag(Ljava/util/List;Ljava/lang/Object;Lorg/htmlcleaner/CleanTimeValues;)V
    .locals 2

    .line 616
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v0

    invoke-static {v0}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$700(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 617
    invoke-static {v0}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$300(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Lorg/htmlcleaner/TagInfo;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$300(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Lorg/htmlcleaner/TagInfo;

    move-result-object v0

    invoke-virtual {v0}, Lorg/htmlcleaner/TagInfo;->isIgnorePermitted()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 621
    :cond_0
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object p3

    invoke-static {p3}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$800(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 623
    invoke-static {p3}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result p3

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/htmlcleaner/TagNode;

    .line 624
    invoke-virtual {p1, p2}, Lorg/htmlcleaner/TagNode;->addItemForMoving(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method


# virtual methods
.method protected addPruneNode(Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)V
    .locals 1

    const/4 v0, 0x1

    .line 1032
    invoke-virtual {p1, v0}, Lorg/htmlcleaner/TagNode;->setPruned(Z)V

    .line 1033
    iget-object p2, p2, Lorg/htmlcleaner/CleanTimeValues;->pruneNodeSet:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clean(Ljava/io/File;)Lorg/htmlcleaner/TagNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 360
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->getCharset()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/io/File;Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object p1

    return-object p1
.end method

.method public clean(Ljava/io/File;Ljava/lang/String;)Lorg/htmlcleaner/TagNode;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 346
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 p1, 0x0

    .line 349
    :try_start_0
    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, v0, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 350
    :try_start_1
    new-instance p1, Lorg/htmlcleaner/CleanTimeValues;

    invoke-direct {p1}, Lorg/htmlcleaner/CleanTimeValues;-><init>()V

    invoke-virtual {p0, v1, p1}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/io/Reader;Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/TagNode;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 353
    :try_start_2
    invoke-virtual {v1}, Ljava/io/Reader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 355
    :catch_0
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p2

    move-object v1, p1

    move-object p1, p2

    :goto_0
    if-eqz v1, :cond_0

    .line 353
    :try_start_4
    invoke-virtual {v1}, Ljava/io/Reader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 355
    :catch_2
    :cond_0
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    :catch_3
    throw p1
.end method

.method public clean(Ljava/io/InputStream;)Lorg/htmlcleaner/TagNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 395
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->getCharset()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/io/InputStream;Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object p1

    return-object p1
.end method

.method public clean(Ljava/io/InputStream;Ljava/lang/String;)Lorg/htmlcleaner/TagNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 391
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p1, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    new-instance p1, Lorg/htmlcleaner/CleanTimeValues;

    invoke-direct {p1}, Lorg/htmlcleaner/CleanTimeValues;-><init>()V

    invoke-virtual {p0, v0, p1}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/io/Reader;Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/TagNode;

    move-result-object p1

    return-object p1
.end method

.method public clean(Ljava/io/Reader;)Lorg/htmlcleaner/TagNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 399
    new-instance v0, Lorg/htmlcleaner/CleanTimeValues;

    invoke-direct {v0}, Lorg/htmlcleaner/CleanTimeValues;-><init>()V

    invoke-virtual {p0, p1, v0}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/io/Reader;Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/TagNode;

    move-result-object p1

    return-object p1
.end method

.method protected clean(Ljava/io/Reader;Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/TagNode;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 409
    invoke-direct {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->pushNesting(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$NestingState;

    const/4 v0, 0x0

    .line 410
    iput-boolean v0, p2, Lorg/htmlcleaner/CleanTimeValues;->_headOpened:Z

    .line 411
    iput-boolean v0, p2, Lorg/htmlcleaner/CleanTimeValues;->_bodyOpened:Z

    .line 412
    iget-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->_headTags:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 413
    iget-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->allTags:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 414
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v1}, Lorg/htmlcleaner/CleanerProperties;->getPruneTagSet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->pruneTagSet:Ljava/util/Set;

    .line 415
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v1}, Lorg/htmlcleaner/CleanerProperties;->getAllowTagSet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->allowTagSet:Ljava/util/Set;

    .line 416
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->getCleanerTransformations()Lorg/htmlcleaner/CleanerTransformations;

    move-result-object v0

    iput-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->transformations:Lorg/htmlcleaner/CleanerTransformations;

    .line 417
    iget-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->pruneNodeSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 419
    const-string v0, "html"

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlCleaner;->newTagNode(Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object v0

    iput-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->htmlNode:Lorg/htmlcleaner/TagNode;

    .line 420
    const-string v0, "body"

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlCleaner;->newTagNode(Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object v0

    iput-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->bodyNode:Lorg/htmlcleaner/TagNode;

    .line 421
    const-string v0, "head"

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlCleaner;->newTagNode(Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object v0

    iput-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->headNode:Lorg/htmlcleaner/TagNode;

    const/4 v0, 0x0

    .line 422
    iput-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->rootNode:Lorg/htmlcleaner/TagNode;

    .line 423
    iget-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->htmlNode:Lorg/htmlcleaner/TagNode;

    iget-object v1, p2, Lorg/htmlcleaner/CleanTimeValues;->headNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v0, v1}, Lorg/htmlcleaner/TagNode;->addChild(Ljava/lang/Object;)V

    .line 424
    iget-object v0, p2, Lorg/htmlcleaner/CleanTimeValues;->htmlNode:Lorg/htmlcleaner/TagNode;

    iget-object v1, p2, Lorg/htmlcleaner/CleanTimeValues;->bodyNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v0, v1}, Lorg/htmlcleaner/TagNode;->addChild(Ljava/lang/Object;)V

    .line 426
    new-instance v0, Lorg/htmlcleaner/HtmlTokenizer;

    invoke-direct {v0, p0, p1, p2}, Lorg/htmlcleaner/HtmlTokenizer;-><init>(Lorg/htmlcleaner/HtmlCleaner;Ljava/io/Reader;Lorg/htmlcleaner/CleanTimeValues;)V

    .line 428
    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlTokenizer;->start()V

    .line 430
    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlTokenizer;->getTokenList()Ljava/util/List;

    move-result-object p1

    .line 431
    invoke-direct {p0, p1, p2}, Lorg/htmlcleaner/HtmlCleaner;->closeAll(Ljava/util/List;Lorg/htmlcleaner/CleanTimeValues;)V

    .line 433
    invoke-direct {p0, p1, p2}, Lorg/htmlcleaner/HtmlCleaner;->createDocumentNodes(Ljava/util/List;Lorg/htmlcleaner/CleanTimeValues;)V

    .line 434
    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlTokenizer;->getNamespacePrefixes()Ljava/util/Set;

    move-result-object v1

    invoke-direct {p0, p2, v1}, Lorg/htmlcleaner/HtmlCleaner;->calculateRootNode(Lorg/htmlcleaner/CleanTimeValues;Ljava/util/Set;)V

    .line 439
    :goto_0
    invoke-direct {p0, p1, p2}, Lorg/htmlcleaner/HtmlCleaner;->markNodesToPrune(Ljava/util/List;Lorg/htmlcleaner/CleanTimeValues;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 444
    :cond_0
    iget-object p1, p2, Lorg/htmlcleaner/CleanTimeValues;->pruneNodeSet:Ljava/util/Set;

    if-eqz p1, :cond_2

    iget-object p1, p2, Lorg/htmlcleaner/CleanTimeValues;->pruneNodeSet:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 445
    iget-object p1, p2, Lorg/htmlcleaner/CleanTimeValues;->pruneNodeSet:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 446
    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 447
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/htmlcleaner/TagNode;

    .line 448
    invoke-virtual {v1}, Lorg/htmlcleaner/TagNode;->getParent()Lorg/htmlcleaner/TagNode;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 450
    invoke-virtual {v2, v1}, Lorg/htmlcleaner/TagNode;->removeChild(Ljava/lang/Object;)Z

    goto :goto_1

    .line 455
    :cond_2
    iget-object p1, p2, Lorg/htmlcleaner/CleanTimeValues;->rootNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlTokenizer;->getDocType()Lorg/htmlcleaner/DoctypeToken;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/htmlcleaner/TagNode;->setDocType(Lorg/htmlcleaner/DoctypeToken;)V

    .line 456
    invoke-direct {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->popNesting(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$NestingState;

    .line 457
    iget-object p1, p2, Lorg/htmlcleaner/CleanTimeValues;->rootNode:Lorg/htmlcleaner/TagNode;

    return-object p1
.end method

.method public clean(Ljava/lang/String;)Lorg/htmlcleaner/TagNode;
    .locals 1

    .line 338
    :try_start_0
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    new-instance p1, Lorg/htmlcleaner/CleanTimeValues;

    invoke-direct {p1}, Lorg/htmlcleaner/CleanTimeValues;-><init>()V

    invoke-virtual {p0, v0, p1}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/io/Reader;Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/TagNode;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 341
    new-instance v0, Lorg/htmlcleaner/HtmlCleanerException;

    invoke-direct {v0, p1}, Lorg/htmlcleaner/HtmlCleanerException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public clean(Ljava/net/URL;)Lorg/htmlcleaner/TagNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 387
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->getCharset()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/net/URL;Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object p1

    return-object p1
.end method

.method public clean(Ljava/net/URL;Ljava/lang/String;)Lorg/htmlcleaner/TagNode;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 373
    invoke-static {p1, p2}, Lorg/htmlcleaner/Utils;->readUrl(Ljava/net/URL;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 374
    new-instance p2, Ljava/io/StringReader;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 375
    new-instance p1, Lorg/htmlcleaner/CleanTimeValues;

    invoke-direct {p1}, Lorg/htmlcleaner/CleanTimeValues;-><init>()V

    invoke-virtual {p0, p2, p1}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/io/Reader;Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/TagNode;

    move-result-object p1

    return-object p1
.end method

.method protected getAllTags(Lorg/htmlcleaner/CleanTimeValues;)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/htmlcleaner/CleanTimeValues;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1063
    iget-object p1, p1, Lorg/htmlcleaner/CleanTimeValues;->allTags:Ljava/util/Set;

    return-object p1
.end method

.method protected getAllowTagSet(Lorg/htmlcleaner/CleanTimeValues;)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/htmlcleaner/CleanTimeValues;",
            ")",
            "Ljava/util/Set<",
            "Lorg/htmlcleaner/conditional/ITagNodeCondition;",
            ">;"
        }
    .end annotation

    .line 1028
    iget-object p1, p1, Lorg/htmlcleaner/CleanTimeValues;->allowTagSet:Ljava/util/Set;

    return-object p1
.end method

.method public getInnerHtml(Lorg/htmlcleaner/TagNode;)Ljava/lang/String;
    .locals 3

    if-eqz p1, :cond_1

    .line 1087
    new-instance v0, Lorg/htmlcleaner/SimpleXmlSerializer;

    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-direct {v0, v1}, Lorg/htmlcleaner/SimpleXmlSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;)V

    invoke-virtual {v0, p1}, Lorg/htmlcleaner/SimpleXmlSerializer;->getAsString(Lorg/htmlcleaner/TagNode;)Ljava/lang/String;

    move-result-object v0

    .line 1088
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "<"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    const/16 v1, 0x3e

    add-int/lit8 p1, p1, 0x1

    .line 1089
    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    const/16 v1, 0x3c

    .line 1090
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz p1, :cond_0

    if-gt p1, v1, :cond_0

    add-int/lit8 p1, p1, 0x1

    .line 1091
    invoke-virtual {v0, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1

    .line 1093
    :cond_1
    new-instance p1, Lorg/htmlcleaner/HtmlCleanerException;

    const-string v0, "Cannot return inner html of the null node!"

    invoke-direct {p1, v0}, Lorg/htmlcleaner/HtmlCleanerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getProperties()Lorg/htmlcleaner/CleanerProperties;
    .locals 1

    .line 1020
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    return-object v0
.end method

.method protected getPruneTagSet(Lorg/htmlcleaner/CleanTimeValues;)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/htmlcleaner/CleanTimeValues;",
            ")",
            "Ljava/util/Set<",
            "Lorg/htmlcleaner/conditional/ITagNodeCondition;",
            ">;"
        }
    .end annotation

    .line 1024
    iget-object p1, p1, Lorg/htmlcleaner/CleanTimeValues;->pruneTagSet:Ljava/util/Set;

    return-object p1
.end method

.method public getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;
    .locals 1

    .line 1070
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;

    move-result-object v0

    return-object v0
.end method

.method public getTransformations()Lorg/htmlcleaner/CleanerTransformations;
    .locals 1

    .line 1077
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->transformations:Lorg/htmlcleaner/CleanerTransformations;

    return-object v0
.end method

.method public initCleanerTransformations(Ljava/util/Map;)V
    .locals 1

    .line 1127
    new-instance v0, Lorg/htmlcleaner/CleanerTransformations;

    invoke-direct {v0, p1}, Lorg/htmlcleaner/CleanerTransformations;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->transformations:Lorg/htmlcleaner/CleanerTransformations;

    return-void
.end method

.method protected isRemovingNodeReasonablySafe(Lorg/htmlcleaner/TagNode;)Z
    .locals 1

    .line 876
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/htmlcleaner/TagNode;->hasAttribute(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/htmlcleaner/TagNode;->hasAttribute(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "class"

    invoke-virtual {p1, v0}, Lorg/htmlcleaner/TagNode;->hasAttribute(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method makeTree(Ljava/util/List;Ljava/util/ListIterator;Lorg/htmlcleaner/CleanTimeValues;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List;",
            "Ljava/util/ListIterator<",
            "Lorg/htmlcleaner/BaseToken;",
            ">;",
            "Lorg/htmlcleaner/CleanTimeValues;",
            ")V"
        }
    .end annotation

    .line 641
    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/ListIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 642
    invoke-interface {p2}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/htmlcleaner/BaseToken;

    .line 644
    instance-of v1, v0, Lorg/htmlcleaner/EndTagToken;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_b

    .line 645
    check-cast v0, Lorg/htmlcleaner/EndTagToken;

    .line 646
    invoke-virtual {v0}, Lorg/htmlcleaner/EndTagToken;->getName()Ljava/lang/String;

    move-result-object v1

    .line 647
    invoke-virtual {p0}, Lorg/htmlcleaner/HtmlCleaner;->getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;

    move-result-object v4

    invoke-interface {v4, v1}, Lorg/htmlcleaner/ITagInfoProvider;->getTagInfo(Ljava/lang/String;)Lorg/htmlcleaner/TagInfo;

    move-result-object v4

    if-nez v4, :cond_1

    .line 649
    iget-object v5, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v5}, Lorg/htmlcleaner/CleanerProperties;->isOmitUnknownTags()Z

    move-result v5

    if-nez v5, :cond_2

    :cond_1
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Lorg/htmlcleaner/TagInfo;->isDeprecated()Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v5, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v5}, Lorg/htmlcleaner/CleanerProperties;->isOmitDeprecatedTags()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 651
    :cond_2
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    if-eqz v4, :cond_4

    .line 652
    invoke-virtual {v4}, Lorg/htmlcleaner/TagInfo;->allowsBody()Z

    move-result v5

    if-nez v5, :cond_4

    .line 654
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto :goto_0

    .line 657
    :cond_4
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v5

    invoke-static {v5, v1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$500(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;)Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 662
    invoke-direct {p0, p1, v5, v0, p3}, Lorg/htmlcleaner/HtmlCleaner;->closeSnippet(Ljava/util/List;Lorg/htmlcleaner/HtmlCleaner$TagPos;Ljava/lang/Object;Lorg/htmlcleaner/CleanTimeValues;)Ljava/util/List;

    move-result-object v0

    .line 663
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    .line 664
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v2

    :goto_1
    if-ltz v6, :cond_6

    .line 665
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/htmlcleaner/TagNode;

    if-lez v6, :cond_5

    if-eqz v4, :cond_5

    .line 667
    invoke-virtual {v7}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Lorg/htmlcleaner/TagInfo;->isContinueAfter(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 671
    invoke-virtual {v7}, Lorg/htmlcleaner/TagNode;->makeCopy()Lorg/htmlcleaner/TagNode;

    move-result-object v7

    .line 672
    invoke-virtual {v7, v2}, Lorg/htmlcleaner/TagNode;->setAutoGenerated(Z)V

    .line 673
    invoke-interface {p2, v7}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 674
    invoke-interface {p2}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    :cond_5
    add-int/lit8 v6, v6, -0x1

    goto :goto_1

    .line 677
    :cond_6
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object v0

    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    .line 678
    :goto_2
    invoke-static {v5}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result v0

    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object v4

    invoke-virtual {v4}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->getLastBreakingTagPosition()I

    move-result v4

    if-ge v0, v4, :cond_7

    .line 681
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object v0

    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->pop()Lorg/htmlcleaner/HtmlCleaner$TagPos;

    goto :goto_2

    .line 684
    :cond_7
    :goto_3
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object v0

    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object v0

    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->getLastBreakingTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v5}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result v0

    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object v4

    invoke-virtual {v4}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->getLastBreakingTagPosition()I

    move-result v4

    if-ne v0, v4, :cond_0

    .line 687
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object v0

    invoke-static {v0}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->access$900(Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    invoke-static {v0}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 689
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object v0

    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->pop()Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object v0

    invoke-static {v0}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result v0

    .line 690
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 692
    instance-of v6, v4, Lorg/htmlcleaner/TagNode;

    if-eqz v6, :cond_8

    .line 694
    check-cast v4, Lorg/htmlcleaner/TagNode;

    invoke-direct {p0, p2, v4, p3}, Lorg/htmlcleaner/HtmlCleaner;->reopenBrokenNode(Ljava/util/ListIterator;Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)V

    goto :goto_3

    .line 695
    :cond_8
    instance-of v6, v4, Ljava/util/List;

    if-eqz v6, :cond_7

    .line 702
    check-cast v4, Ljava/util/List;

    .line 704
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/htmlcleaner/TagNode;

    .line 705
    invoke-interface {p2, v6}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 706
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v2

    invoke-interface {p1, v6}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v6

    invoke-virtual {p0, p1, v6, p3}, Lorg/htmlcleaner/HtmlCleaner;->makeTree(Ljava/util/List;Ljava/util/ListIterator;Lorg/htmlcleaner/CleanTimeValues;)V

    goto :goto_4

    .line 709
    :cond_9
    invoke-interface {p1, v0, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_3

    .line 721
    :cond_a
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object v0

    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->pop()Lorg/htmlcleaner/HtmlCleaner$TagPos;

    goto/16 :goto_3

    .line 727
    :cond_b
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlCleaner;->isStartToken(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 728
    move-object v1, v0

    check-cast v1, Lorg/htmlcleaner/TagNode;

    .line 729
    invoke-virtual {v1}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v4

    .line 730
    invoke-virtual {p0}, Lorg/htmlcleaner/HtmlCleaner;->getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;

    move-result-object v5

    invoke-interface {v5, v4}, Lorg/htmlcleaner/ITagInfoProvider;->getTagInfo(Ljava/lang/String;)Lorg/htmlcleaner/TagInfo;

    move-result-object v5

    .line 732
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v6

    invoke-static {v6}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$1000(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Z

    move-result v6

    if-eqz v6, :cond_c

    move-object v6, v3

    goto :goto_5

    :cond_c
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v6

    invoke-static {v6}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$700(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object v6

    :goto_5
    if-nez v6, :cond_d

    move-object v7, v3

    goto :goto_6

    .line 733
    :cond_d
    invoke-virtual {p0}, Lorg/htmlcleaner/HtmlCleaner;->getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;

    move-result-object v7

    invoke-static {v6}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$000(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Lorg/htmlcleaner/ITagInfoProvider;->getTagInfo(Ljava/lang/String;)Lorg/htmlcleaner/TagInfo;

    move-result-object v7

    .line 737
    :goto_6
    iget-object v8, p3, Lorg/htmlcleaner/CleanTimeValues;->allTags:Ljava/util/Set;

    invoke-interface {v8, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 740
    const-string v8, "html"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    .line 741
    iget-object v0, p3, Lorg/htmlcleaner/CleanTimeValues;->htmlNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v1}, Lorg/htmlcleaner/TagNode;->getAttributes()Ljava/util/Map;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lorg/htmlcleaner/HtmlCleaner;->addAttributesToTag(Lorg/htmlcleaner/TagNode;Ljava/util/Map;)V

    .line 742
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 744
    :cond_e
    const-string v8, "body"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 745
    iput-boolean v2, p3, Lorg/htmlcleaner/CleanTimeValues;->_bodyOpened:Z

    .line 746
    iget-object v0, p3, Lorg/htmlcleaner/CleanTimeValues;->bodyNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v1}, Lorg/htmlcleaner/TagNode;->getAttributes()Ljava/util/Map;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lorg/htmlcleaner/HtmlCleaner;->addAttributesToTag(Lorg/htmlcleaner/TagNode;Ljava/util/Map;)V

    .line 747
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 749
    :cond_f
    const-string v8, "head"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_10

    .line 750
    iput-boolean v2, p3, Lorg/htmlcleaner/CleanTimeValues;->_headOpened:Z

    .line 751
    iget-object v0, p3, Lorg/htmlcleaner/CleanTimeValues;->headNode:Lorg/htmlcleaner/TagNode;

    invoke-virtual {v1}, Lorg/htmlcleaner/TagNode;->getAttributes()Ljava/util/Map;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lorg/htmlcleaner/HtmlCleaner;->addAttributesToTag(Lorg/htmlcleaner/TagNode;Ljava/util/Map;)V

    .line 752
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_10
    if-nez v5, :cond_11

    .line 754
    iget-object v8, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v8}, Lorg/htmlcleaner/CleanerProperties;->isOmitUnknownTags()Z

    move-result v8

    if-eqz v8, :cond_11

    .line 755
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    .line 756
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    sget-object v3, Lorg/htmlcleaner/audit/ErrorType;->Unknown:Lorg/htmlcleaner/audit/ErrorType;

    invoke-virtual {v0, v2, v1, v3}, Lorg/htmlcleaner/CleanerProperties;->fireUglyHtml(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    goto/16 :goto_0

    :cond_11
    if-eqz v5, :cond_12

    .line 757
    invoke-virtual {v5}, Lorg/htmlcleaner/TagInfo;->isDeprecated()Z

    move-result v8

    if-eqz v8, :cond_12

    iget-object v8, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v8}, Lorg/htmlcleaner/CleanerProperties;->isOmitDeprecatedTags()Z

    move-result v8

    if-eqz v8, :cond_12

    .line 758
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    .line 759
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    sget-object v3, Lorg/htmlcleaner/audit/ErrorType;->Deprecated:Lorg/htmlcleaner/audit/ErrorType;

    invoke-virtual {v0, v2, v1, v3}, Lorg/htmlcleaner/CleanerProperties;->fireUglyHtml(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    goto/16 :goto_0

    :cond_12
    if-nez v5, :cond_13

    if-eqz v7, :cond_13

    .line 761
    invoke-virtual {v7}, Lorg/htmlcleaner/TagInfo;->allowsAnything()Z

    move-result v8

    if-nez v8, :cond_13

    .line 762
    invoke-direct {p0, p1, v6, v1, p3}, Lorg/htmlcleaner/HtmlCleaner;->closeSnippet(Ljava/util/List;Lorg/htmlcleaner/HtmlCleaner$TagPos;Ljava/lang/Object;Lorg/htmlcleaner/CleanTimeValues;)Ljava/util/List;

    .line 763
    invoke-interface {p2}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    goto/16 :goto_0

    :cond_13
    if-eqz v5, :cond_14

    .line 764
    invoke-virtual {v5}, Lorg/htmlcleaner/TagInfo;->hasPermittedTags()Z

    move-result v8

    if-eqz v8, :cond_14

    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v8

    invoke-virtual {v5}, Lorg/htmlcleaner/TagInfo;->getPermittedTags()Ljava/util/Set;

    move-result-object v9

    invoke-static {v8, v9}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$1100(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/util/Set;)Z

    move-result v8

    if-eqz v8, :cond_14

    .line 765
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_14
    if-eqz v5, :cond_15

    .line 767
    invoke-virtual {v5}, Lorg/htmlcleaner/TagInfo;->isUnique()Z

    move-result v8

    if-eqz v8, :cond_15

    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v8

    invoke-static {v8, v4}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$1200(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_15

    .line 768
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    .line 769
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    sget-object v3, Lorg/htmlcleaner/audit/ErrorType;->UniqueTagDuplicated:Lorg/htmlcleaner/audit/ErrorType;

    invoke-virtual {v0, v2, v1, v3}, Lorg/htmlcleaner/CleanerProperties;->fireHtmlError(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    goto/16 :goto_0

    .line 771
    :cond_15
    invoke-direct {p0, v5, p3}, Lorg/htmlcleaner/HtmlCleaner;->isFatalTagSatisfied(Lorg/htmlcleaner/TagInfo;Lorg/htmlcleaner/CleanTimeValues;)Z

    move-result v8

    if-nez v8, :cond_16

    .line 772
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    .line 773
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    sget-object v3, Lorg/htmlcleaner/audit/ErrorType;->FatalTagMissing:Lorg/htmlcleaner/audit/ErrorType;

    invoke-virtual {v0, v2, v1, v3}, Lorg/htmlcleaner/CleanerProperties;->fireHtmlError(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    goto/16 :goto_0

    .line 775
    :cond_16
    invoke-direct {p0, v5, p3}, Lorg/htmlcleaner/HtmlCleaner;->mustAddRequiredParent(Lorg/htmlcleaner/TagInfo;Lorg/htmlcleaner/CleanTimeValues;)Z

    move-result v8

    if-eqz v8, :cond_17

    .line 776
    invoke-virtual {v5}, Lorg/htmlcleaner/TagInfo;->getRequiredParent()Ljava/lang/String;

    move-result-object v0

    .line 777
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlCleaner;->newTagNode(Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object v0

    .line 778
    invoke-virtual {v0, v2}, Lorg/htmlcleaner/TagNode;->setAutoGenerated(Z)V

    .line 779
    invoke-interface {p2}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 780
    invoke-interface {p2, v0}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    .line 781
    invoke-interface {p2}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 782
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    sget-object v3, Lorg/htmlcleaner/audit/ErrorType;->RequiredParentMissing:Lorg/htmlcleaner/audit/ErrorType;

    invoke-virtual {v0, v2, v1, v3}, Lorg/htmlcleaner/CleanerProperties;->fireHtmlError(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    goto/16 :goto_0

    :cond_17
    if-eqz v5, :cond_1b

    if-eqz v6, :cond_1b

    .line 784
    invoke-virtual {v5, v7}, Lorg/htmlcleaner/TagInfo;->isMustCloseTag(Lorg/htmlcleaner/TagInfo;)Z

    move-result v7

    if-eqz v7, :cond_1b

    .line 787
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getChildBreaks(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    move-result-object v0

    new-instance v3, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    invoke-interface {p2}, Ljava/util/ListIterator;->previousIndex()I

    move-result v4

    invoke-virtual {v5}, Lorg/htmlcleaner/TagInfo;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, p0, v4, v7}, Lorg/htmlcleaner/HtmlCleaner$TagPos;-><init>(Lorg/htmlcleaner/HtmlCleaner;ILjava/lang/String;)V

    invoke-virtual {v0, v6, v3}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->addBreak(Lorg/htmlcleaner/HtmlCleaner$TagPos;Lorg/htmlcleaner/HtmlCleaner$TagPos;)V

    .line 788
    const-string v0, "id"

    invoke-virtual {v1, v0}, Lorg/htmlcleaner/TagNode;->hasAttribute(Ljava/lang/String;)Z

    move-result v0

    xor-int/2addr v0, v2

    .line 789
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-static {v6}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result v3

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/htmlcleaner/TagNode;

    sget-object v4, Lorg/htmlcleaner/audit/ErrorType;->UnpermittedChild:Lorg/htmlcleaner/audit/ErrorType;

    invoke-virtual {v2, v0, v3, v4}, Lorg/htmlcleaner/CleanerProperties;->fireHtmlError(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    .line 790
    invoke-direct {p0, p1, v6, v1, p3}, Lorg/htmlcleaner/HtmlCleaner;->closeSnippet(Ljava/util/List;Lorg/htmlcleaner/HtmlCleaner$TagPos;Ljava/lang/Object;Lorg/htmlcleaner/CleanTimeValues;)Ljava/util/List;

    move-result-object v0

    .line 791
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 794
    invoke-virtual {v5}, Lorg/htmlcleaner/TagInfo;->hasCopyTags()Z

    move-result v2

    if-eqz v2, :cond_1a

    if-lez v1, :cond_1a

    .line 797
    invoke-interface {v0, v1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 798
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 799
    :goto_7
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_18

    .line 800
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/htmlcleaner/TagNode;

    .line 801
    invoke-virtual {v2}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lorg/htmlcleaner/TagInfo;->isCopy(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 802
    invoke-interface {v1, v3, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_7

    .line 808
    :cond_18
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1a

    .line 809
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 810
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 811
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/htmlcleaner/TagNode;

    .line 812
    invoke-virtual {v2}, Lorg/htmlcleaner/TagNode;->makeCopy()Lorg/htmlcleaner/TagNode;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/ListIterator;->add(Ljava/lang/Object;)V

    goto :goto_8

    .line 816
    :cond_19
    :goto_9
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_1a

    .line 817
    invoke-interface {p2}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 822
    :cond_1a
    invoke-interface {p2}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    goto/16 :goto_0

    .line 823
    :cond_1b
    invoke-direct {p0, v0, p3}, Lorg/htmlcleaner/HtmlCleaner;->isAllowedInLastOpenTag(Lorg/htmlcleaner/BaseToken;Lorg/htmlcleaner/CleanTimeValues;)Z

    move-result v2

    if-nez v2, :cond_1c

    .line 825
    invoke-direct {p0, p1, v0, p3}, Lorg/htmlcleaner/HtmlCleaner;->saveToLastOpenTag(Ljava/util/List;Ljava/lang/Object;Lorg/htmlcleaner/CleanTimeValues;)V

    .line 826
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_1c
    if-eqz v5, :cond_1d

    .line 827
    invoke-virtual {v5}, Lorg/htmlcleaner/TagInfo;->allowsBody()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 829
    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlCleaner;->createTagNode(Lorg/htmlcleaner/TagNode;)Lorg/htmlcleaner/TagNode;

    move-result-object v0

    .line 830
    invoke-direct {p0, v5, v0, p3}, Lorg/htmlcleaner/HtmlCleaner;->addPossibleHeadCandidate(Lorg/htmlcleaner/TagInfo;Lorg/htmlcleaner/TagNode;Lorg/htmlcleaner/CleanTimeValues;)V

    .line 831
    invoke-interface {p2, v0}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 834
    :cond_1d
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v0

    invoke-interface {p2}, Ljava/util/ListIterator;->previousIndex()I

    move-result v1

    invoke-static {v0, v4, v1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$1300(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;I)V

    goto/16 :goto_0

    .line 837
    :cond_1e
    iget-boolean v1, p3, Lorg/htmlcleaner/CleanTimeValues;->_headOpened:Z

    if-eqz v1, :cond_20

    iget-boolean v1, p3, Lorg/htmlcleaner/CleanTimeValues;->_bodyOpened:Z

    if-nez v1, :cond_20

    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleaner;->properties:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v1}, Lorg/htmlcleaner/CleanerProperties;->isKeepWhitespaceAndCommentsInHead()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 838
    instance-of v1, v0, Lorg/htmlcleaner/CommentNode;

    if-eqz v1, :cond_1f

    .line 839
    invoke-direct {p0, p3}, Lorg/htmlcleaner/HtmlCleaner;->getOpenTags(Lorg/htmlcleaner/CleanTimeValues;)Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    move-result-object v1

    invoke-static {v1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->access$700(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object v1

    if-nez v1, :cond_20

    .line 840
    iget-object v1, p3, Lorg/htmlcleaner/CleanTimeValues;->_headTags:Ljava/util/Set;

    new-instance v2, Lorg/htmlcleaner/ProxyTagNode;

    move-object v4, v0

    check-cast v4, Lorg/htmlcleaner/CommentNode;

    iget-object v5, p3, Lorg/htmlcleaner/CleanTimeValues;->bodyNode:Lorg/htmlcleaner/TagNode;

    invoke-direct {v2, v4, v5}, Lorg/htmlcleaner/ProxyTagNode;-><init>(Lorg/htmlcleaner/CommentNode;Lorg/htmlcleaner/TagNode;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 842
    :cond_1f
    instance-of v1, v0, Lorg/htmlcleaner/ContentNode;

    if-eqz v1, :cond_20

    .line 843
    move-object v1, v0

    check-cast v1, Lorg/htmlcleaner/ContentNode;

    .line 844
    invoke-virtual {v1}, Lorg/htmlcleaner/ContentNode;->isBlank()Z

    move-result v4

    if-eqz v4, :cond_20

    .line 845
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/htmlcleaner/BaseToken;

    if-ne v2, v0, :cond_20

    .line 847
    iget-object v2, p3, Lorg/htmlcleaner/CleanTimeValues;->_headTags:Ljava/util/Set;

    new-instance v4, Lorg/htmlcleaner/ProxyTagNode;

    iget-object v5, p3, Lorg/htmlcleaner/CleanTimeValues;->bodyNode:Lorg/htmlcleaner/TagNode;

    invoke-direct {v4, v1, v5}, Lorg/htmlcleaner/ProxyTagNode;-><init>(Lorg/htmlcleaner/ContentNode;Lorg/htmlcleaner/TagNode;)V

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 853
    :cond_20
    :goto_a
    invoke-direct {p0, v0, p3}, Lorg/htmlcleaner/HtmlCleaner;->isAllowedInLastOpenTag(Lorg/htmlcleaner/BaseToken;Lorg/htmlcleaner/CleanTimeValues;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 854
    invoke-direct {p0, p1, v0, p3}, Lorg/htmlcleaner/HtmlCleaner;->saveToLastOpenTag(Ljava/util/List;Ljava/lang/Object;Lorg/htmlcleaner/CleanTimeValues;)V

    .line 855
    invoke-interface {p2, v3}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_21
    return-void
.end method

.method public setInnerHtml(Lorg/htmlcleaner/TagNode;Ljava/lang/String;)V
    .locals 7

    if-eqz p1, :cond_1

    .line 1105
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1106
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1107
    const-string v2, "<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " htmlcleaner_marker=\'\'>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "</"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ">"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1108
    invoke-virtual {p1}, Lorg/htmlcleaner/TagNode;->getParent()Lorg/htmlcleaner/TagNode;

    move-result-object v3

    :goto_0
    if-eqz v3, :cond_0

    .line 1110
    invoke-virtual {v3}, Lorg/htmlcleaner/TagNode;->getName()Ljava/lang/String;

    move-result-object v4

    .line 1111
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v5}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 1112
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1113
    invoke-virtual {v3}, Lorg/htmlcleaner/TagNode;->getParent()Lorg/htmlcleaner/TagNode;

    move-result-object v3

    goto :goto_0

    .line 1116
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object p2

    .line 1117
    const-string v0, "htmlcleaner_marker"

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Lorg/htmlcleaner/TagNode;->findElementHavingAttribute(Ljava/lang/String;Z)Lorg/htmlcleaner/TagNode;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 1119
    invoke-virtual {p2}, Lorg/htmlcleaner/TagNode;->getAllChildren()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/htmlcleaner/TagNode;->setChildren(Ljava/util/List;)V

    :cond_1
    return-void
.end method
