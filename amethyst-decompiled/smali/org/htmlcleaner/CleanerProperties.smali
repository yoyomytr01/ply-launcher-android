.class public Lorg/htmlcleaner/CleanerProperties;
.super Ljava/lang/Object;
.source "CleanerProperties.java"

# interfaces
.implements Lorg/htmlcleaner/audit/HtmlModificationListener;


# static fields
.field public static final BOOL_ATT_EMPTY:Ljava/lang/String; = "empty"

.field public static final BOOL_ATT_SELF:Ljava/lang/String; = "self"

.field public static final BOOL_ATT_TRUE:Ljava/lang/String; = "true"

.field public static final DEFAULT_CHARSET:Ljava/lang/String; = "UTF-8"


# instance fields
.field private addNewlineToHeadAndBody:Z

.field private advancedXmlEscape:Z

.field private allowHtmlInsideAttributes:Z

.field private allowMultiWordAttributes:Z

.field private allowTagSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/htmlcleaner/conditional/ITagNodeCondition;",
            ">;"
        }
    .end annotation
.end field

.field private allowTags:Ljava/lang/String;

.field private booleanAttributeValues:Ljava/lang/String;

.field private charset:Ljava/lang/String;

.field private cleanerTransformations:Lorg/htmlcleaner/CleanerTransformations;

.field private htmlModificationListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/htmlcleaner/audit/HtmlModificationListener;",
            ">;"
        }
    .end annotation
.end field

.field private hyphenReplacementInComment:Ljava/lang/String;

.field private ignoreQuestAndExclam:Z

.field private keepWhitespaceAndCommentsInHead:Z

.field private namespacesAware:Z

.field private omitComments:Z

.field private omitDeprecatedTags:Z

.field private omitDoctypeDeclaration:Lorg/htmlcleaner/OptionalOutput;

.field private omitHtmlEnvelope:Lorg/htmlcleaner/OptionalOutput;

.field private omitUnknownTags:Z

.field private omitXmlDeclaration:Lorg/htmlcleaner/OptionalOutput;

.field private pruneTagSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/htmlcleaner/conditional/ITagNodeCondition;",
            ">;"
        }
    .end annotation
.end field

.field private pruneTags:Ljava/lang/String;

.field private recognizeUnicodeChars:Z

.field private tagInfoProvider:Lorg/htmlcleaner/ITagInfoProvider;

.field private transResCharsToNCR:Z

.field private transSpecialEntitiesToNCR:Z

.field private translateSpecialEntities:Z

.field private treatDeprecatedTagsAsContent:Z

.field private treatUnknownTagsAsContent:Z

.field private useCdataForScriptAndStyle:Z

.field private useEmptyElementTags:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    new-instance v0, Lorg/htmlcleaner/CleanerTransformations;

    invoke-direct {v0}, Lorg/htmlcleaner/CleanerTransformations;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->cleanerTransformations:Lorg/htmlcleaner/CleanerTransformations;

    .line 111
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->pruneTagSet:Ljava/util/Set;

    .line 115
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->allowTagSet:Ljava/util/Set;

    .line 116
    const-string v0, "UTF-8"

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->charset:Ljava/lang/String;

    .line 120
    invoke-virtual {p0}, Lorg/htmlcleaner/CleanerProperties;->reset()V

    return-void
.end method

.method public constructor <init>(Lorg/htmlcleaner/ITagInfoProvider;)V
    .locals 1

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    new-instance v0, Lorg/htmlcleaner/CleanerTransformations;

    invoke-direct {v0}, Lorg/htmlcleaner/CleanerTransformations;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->cleanerTransformations:Lorg/htmlcleaner/CleanerTransformations;

    .line 111
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->pruneTagSet:Ljava/util/Set;

    .line 115
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->allowTagSet:Ljava/util/Set;

    .line 116
    const-string v0, "UTF-8"

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->charset:Ljava/lang/String;

    .line 127
    invoke-virtual {p0}, Lorg/htmlcleaner/CleanerProperties;->reset()V

    .line 128
    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->tagInfoProvider:Lorg/htmlcleaner/ITagInfoProvider;

    return-void
.end method

.method private addTagNameConditions(Ljava/util/Set;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lorg/htmlcleaner/conditional/ITagNodeCondition;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 376
    new-instance v0, Ljava/util/StringTokenizer;

    const-string v1, ","

    invoke-direct {v0, p2, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 378
    new-instance p2, Lorg/htmlcleaner/conditional/TagNodeNameCondition;

    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v1}, Lorg/htmlcleaner/conditional/TagNodeNameCondition;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private resetPruneTagSet()V
    .locals 2

    .line 474
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->pruneTagSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 475
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->pruneTagSet:Ljava/util/Set;

    sget-object v1, Lorg/htmlcleaner/conditional/TagNodeAutoGeneratedCondition;->INSTANCE:Lorg/htmlcleaner/conditional/TagNodeAutoGeneratedCondition;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private setAllowTagSet(Ljava/lang/String;)V
    .locals 1

    .line 357
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->allowTagSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 358
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->allowTagSet:Ljava/util/Set;

    invoke-direct {p0, v0, p1}, Lorg/htmlcleaner/CleanerProperties;->addTagNameConditions(Ljava/util/Set;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addHtmlModificationListener(Lorg/htmlcleaner/audit/HtmlModificationListener;)V
    .locals 1

    .line 500
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->htmlModificationListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addPruneTagNodeCondition(Lorg/htmlcleaner/conditional/ITagNodeCondition;)V
    .locals 1

    .line 340
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->pruneTagSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public fireConditionModification(Lorg/htmlcleaner/conditional/ITagNodeCondition;Lorg/htmlcleaner/TagNode;)V
    .locals 2

    .line 504
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->htmlModificationListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/htmlcleaner/audit/HtmlModificationListener;

    .line 505
    invoke-interface {v1, p1, p2}, Lorg/htmlcleaner/audit/HtmlModificationListener;->fireConditionModification(Lorg/htmlcleaner/conditional/ITagNodeCondition;Lorg/htmlcleaner/TagNode;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public fireHtmlError(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V
    .locals 2

    .line 510
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->htmlModificationListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/htmlcleaner/audit/HtmlModificationListener;

    .line 511
    invoke-interface {v1, p1, p2, p3}, Lorg/htmlcleaner/audit/HtmlModificationListener;->fireHtmlError(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public fireUglyHtml(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V
    .locals 2

    .line 517
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->htmlModificationListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/htmlcleaner/audit/HtmlModificationListener;

    .line 518
    invoke-interface {v1, p1, p2, p3}, Lorg/htmlcleaner/audit/HtmlModificationListener;->fireUglyHtml(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public fireUserDefinedModification(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V
    .locals 2

    .line 523
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->htmlModificationListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/htmlcleaner/audit/HtmlModificationListener;

    .line 524
    invoke-interface {v1, p1, p2, p3}, Lorg/htmlcleaner/audit/HtmlModificationListener;->fireUserDefinedModification(ZLorg/htmlcleaner/TagNode;Lorg/htmlcleaner/audit/ErrorType;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getAllowTagSet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/htmlcleaner/conditional/ITagNodeCondition;",
            ">;"
        }
    .end annotation

    .line 384
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->allowTagSet:Ljava/util/Set;

    return-object v0
.end method

.method public getAllowTags()Ljava/lang/String;
    .locals 1

    .line 348
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->allowTags:Ljava/lang/String;

    return-object v0
.end method

.method public getBooleanAttributeValues()Ljava/lang/String;
    .locals 1

    .line 402
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->booleanAttributeValues:Ljava/lang/String;

    return-object v0
.end method

.method public getCharset()Ljava/lang/String;
    .locals 1

    .line 398
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->charset:Ljava/lang/String;

    return-object v0
.end method

.method public getCleanerTransformations()Lorg/htmlcleaner/CleanerTransformations;
    .locals 1

    .line 482
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->cleanerTransformations:Lorg/htmlcleaner/CleanerTransformations;

    return-object v0
.end method

.method public getHyphenReplacementInComment()Ljava/lang/String;
    .locals 1

    .line 311
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->hyphenReplacementInComment:Ljava/lang/String;

    return-object v0
.end method

.method public getPruneTagSet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/htmlcleaner/conditional/ITagNodeCondition;",
            ">;"
        }
    .end annotation

    .line 344
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->pruneTagSet:Ljava/util/Set;

    return-object v0
.end method

.method public getPruneTags()Ljava/lang/String;
    .locals 1

    .line 319
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->pruneTags:Ljava/lang/String;

    return-object v0
.end method

.method public getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;
    .locals 1

    .line 139
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->tagInfoProvider:Lorg/htmlcleaner/ITagInfoProvider;

    return-object v0
.end method

.method public isAddNewlineToHeadAndBody()Z
    .locals 1

    .line 295
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->addNewlineToHeadAndBody:Z

    return v0
.end method

.method public isAdvancedXmlEscape()Z
    .locals 1

    .line 143
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->advancedXmlEscape:Z

    return v0
.end method

.method public isAllowHtmlInsideAttributes()Z
    .locals 1

    .line 271
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->allowHtmlInsideAttributes:Z

    return v0
.end method

.method public isAllowMultiWordAttributes()Z
    .locals 1

    .line 263
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->allowMultiWordAttributes:Z

    return v0
.end method

.method public isIgnoreQuestAndExclam()Z
    .locals 1

    .line 279
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->ignoreQuestAndExclam:Z

    return v0
.end method

.method public isKeepWhitespaceAndCommentsInHead()Z
    .locals 1

    .line 303
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->keepWhitespaceAndCommentsInHead:Z

    return v0
.end method

.method public isNamespacesAware()Z
    .locals 1

    .line 287
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->namespacesAware:Z

    return v0
.end method

.method public isOmitComments()Z
    .locals 1

    .line 219
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->omitComments:Z

    return v0
.end method

.method public isOmitDeprecatedTags()Z
    .locals 1

    .line 203
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->omitDeprecatedTags:Z

    return v0
.end method

.method public isOmitDoctypeDeclaration()Z
    .locals 2

    .line 239
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->omitDoctypeDeclaration:Lorg/htmlcleaner/OptionalOutput;

    sget-object v1, Lorg/htmlcleaner/OptionalOutput;->omit:Lorg/htmlcleaner/OptionalOutput;

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lorg/htmlcleaner/CleanerProperties;->isOmitHtmlEnvelope()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public isOmitHtmlEnvelope()Z
    .locals 2

    .line 247
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->omitHtmlEnvelope:Lorg/htmlcleaner/OptionalOutput;

    sget-object v1, Lorg/htmlcleaner/OptionalOutput;->omit:Lorg/htmlcleaner/OptionalOutput;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isOmitUnknownTags()Z
    .locals 1

    .line 187
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->omitUnknownTags:Z

    return v0
.end method

.method public isOmitXmlDeclaration()Z
    .locals 2

    .line 227
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->omitXmlDeclaration:Lorg/htmlcleaner/OptionalOutput;

    sget-object v1, Lorg/htmlcleaner/OptionalOutput;->omit:Lorg/htmlcleaner/OptionalOutput;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRecognizeUnicodeChars()Z
    .locals 1

    .line 179
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->recognizeUnicodeChars:Z

    return v0
.end method

.method public isTransResCharsToNCR()Z
    .locals 1

    .line 151
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->transResCharsToNCR:Z

    return v0
.end method

.method public isTransSpecialEntitiesToNCR()Z
    .locals 1

    .line 363
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->transSpecialEntitiesToNCR:Z

    return v0
.end method

.method public isTranslateSpecialEntities()Z
    .locals 1

    .line 167
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->translateSpecialEntities:Z

    return v0
.end method

.method public isTreatDeprecatedTagsAsContent()Z
    .locals 1

    .line 211
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->treatDeprecatedTagsAsContent:Z

    return v0
.end method

.method public isTreatUnknownTagsAsContent()Z
    .locals 1

    .line 195
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->treatUnknownTagsAsContent:Z

    return v0
.end method

.method public isUseCdataForScriptAndStyle()Z
    .locals 1

    .line 159
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->useCdataForScriptAndStyle:Z

    return v0
.end method

.method public isUseEmptyElementTags()Z
    .locals 1

    .line 255
    iget-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->useEmptyElementTags:Z

    return v0
.end method

.method public reset()V
    .locals 3

    const/4 v0, 0x1

    .line 443
    iput-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->advancedXmlEscape:Z

    .line 444
    iput-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->useCdataForScriptAndStyle:Z

    .line 445
    iput-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->translateSpecialEntities:Z

    .line 446
    iput-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->recognizeUnicodeChars:Z

    const/4 v1, 0x0

    .line 447
    iput-boolean v1, p0, Lorg/htmlcleaner/CleanerProperties;->omitUnknownTags:Z

    .line 448
    iput-boolean v1, p0, Lorg/htmlcleaner/CleanerProperties;->treatUnknownTagsAsContent:Z

    .line 449
    iput-boolean v1, p0, Lorg/htmlcleaner/CleanerProperties;->omitDeprecatedTags:Z

    .line 450
    iput-boolean v1, p0, Lorg/htmlcleaner/CleanerProperties;->treatDeprecatedTagsAsContent:Z

    .line 451
    iput-boolean v1, p0, Lorg/htmlcleaner/CleanerProperties;->omitComments:Z

    .line 452
    sget-object v2, Lorg/htmlcleaner/OptionalOutput;->alwaysOutput:Lorg/htmlcleaner/OptionalOutput;

    iput-object v2, p0, Lorg/htmlcleaner/CleanerProperties;->omitXmlDeclaration:Lorg/htmlcleaner/OptionalOutput;

    .line 453
    sget-object v2, Lorg/htmlcleaner/OptionalOutput;->alwaysOutput:Lorg/htmlcleaner/OptionalOutput;

    iput-object v2, p0, Lorg/htmlcleaner/CleanerProperties;->omitDoctypeDeclaration:Lorg/htmlcleaner/OptionalOutput;

    .line 454
    sget-object v2, Lorg/htmlcleaner/OptionalOutput;->alwaysOutput:Lorg/htmlcleaner/OptionalOutput;

    iput-object v2, p0, Lorg/htmlcleaner/CleanerProperties;->omitHtmlEnvelope:Lorg/htmlcleaner/OptionalOutput;

    .line 455
    iput-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->useEmptyElementTags:Z

    .line 456
    iput-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->allowMultiWordAttributes:Z

    .line 457
    iput-boolean v1, p0, Lorg/htmlcleaner/CleanerProperties;->allowHtmlInsideAttributes:Z

    .line 458
    iput-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->ignoreQuestAndExclam:Z

    .line 459
    iput-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->namespacesAware:Z

    .line 460
    iput-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->addNewlineToHeadAndBody:Z

    .line 461
    iput-boolean v0, p0, Lorg/htmlcleaner/CleanerProperties;->keepWhitespaceAndCommentsInHead:Z

    .line 462
    const-string v0, "="

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->hyphenReplacementInComment:Ljava/lang/String;

    const/4 v0, 0x0

    .line 463
    invoke-virtual {p0, v0}, Lorg/htmlcleaner/CleanerProperties;->setPruneTags(Ljava/lang/String;)V

    .line 464
    invoke-virtual {p0, v0}, Lorg/htmlcleaner/CleanerProperties;->setAllowTags(Ljava/lang/String;)V

    .line 465
    const-string v0, "self"

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->booleanAttributeValues:Ljava/lang/String;

    .line 466
    const-string v0, "UTF-8"

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->charset:Ljava/lang/String;

    .line 467
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->cleanerTransformations:Lorg/htmlcleaner/CleanerTransformations;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerTransformations;->clear()V

    .line 468
    invoke-direct {p0}, Lorg/htmlcleaner/CleanerProperties;->resetPruneTagSet()V

    .line 469
    sget-object v0, Lorg/htmlcleaner/DefaultTagProvider;->INSTANCE:Lorg/htmlcleaner/DefaultTagProvider;

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->tagInfoProvider:Lorg/htmlcleaner/ITagInfoProvider;

    .line 470
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->htmlModificationListeners:Ljava/util/List;

    return-void
.end method

.method public setAddNewlineToHeadAndBody(Z)V
    .locals 0

    .line 299
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->addNewlineToHeadAndBody:Z

    return-void
.end method

.method public setAdvancedXmlEscape(Z)V
    .locals 0

    .line 147
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->advancedXmlEscape:Z

    return-void
.end method

.method public setAllowHtmlInsideAttributes(Z)V
    .locals 0

    .line 275
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->allowHtmlInsideAttributes:Z

    return-void
.end method

.method public setAllowMultiWordAttributes(Z)V
    .locals 0

    .line 267
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->allowMultiWordAttributes:Z

    return-void
.end method

.method public setAllowTags(Ljava/lang/String;)V
    .locals 0

    .line 352
    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->allowTags:Ljava/lang/String;

    .line 353
    invoke-direct {p0, p1}, Lorg/htmlcleaner/CleanerProperties;->setAllowTagSet(Ljava/lang/String;)V

    return-void
.end method

.method public setBooleanAttributeValues(Ljava/lang/String;)V
    .locals 2

    .line 406
    const-string v0, "self"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "empty"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string/jumbo v1, "true"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 411
    :cond_0
    iput-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->booleanAttributeValues:Ljava/lang/String;

    goto :goto_1

    .line 409
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->booleanAttributeValues:Ljava/lang/String;

    :goto_1
    return-void
.end method

.method public setCharset(Ljava/lang/String;)V
    .locals 0

    .line 391
    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->charset:Ljava/lang/String;

    return-void
.end method

.method public setCleanerTransformations(Lorg/htmlcleaner/CleanerTransformations;)V
    .locals 0

    if-nez p1, :cond_0

    .line 487
    iget-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->cleanerTransformations:Lorg/htmlcleaner/CleanerTransformations;

    invoke-virtual {p1}, Lorg/htmlcleaner/CleanerTransformations;->clear()V

    goto :goto_0

    .line 489
    :cond_0
    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->cleanerTransformations:Lorg/htmlcleaner/CleanerTransformations;

    :goto_0
    return-void
.end method

.method public setHyphenReplacementInComment(Ljava/lang/String;)V
    .locals 0

    .line 315
    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->hyphenReplacementInComment:Ljava/lang/String;

    return-void
.end method

.method public setIgnoreQuestAndExclam(Z)V
    .locals 0

    .line 283
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->ignoreQuestAndExclam:Z

    return-void
.end method

.method public setKeepWhitespaceAndCommentsInHead(Z)V
    .locals 0

    .line 307
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->keepWhitespaceAndCommentsInHead:Z

    return-void
.end method

.method public setNamespacesAware(Z)V
    .locals 0

    .line 291
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->namespacesAware:Z

    return-void
.end method

.method public setOmitComments(Z)V
    .locals 0

    .line 223
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->omitComments:Z

    return-void
.end method

.method public setOmitDeprecatedTags(Z)V
    .locals 0

    .line 207
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->omitDeprecatedTags:Z

    return-void
.end method

.method public setOmitDoctypeDeclaration(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 243
    sget-object p1, Lorg/htmlcleaner/OptionalOutput;->omit:Lorg/htmlcleaner/OptionalOutput;

    goto :goto_0

    :cond_0
    sget-object p1, Lorg/htmlcleaner/OptionalOutput;->alwaysOutput:Lorg/htmlcleaner/OptionalOutput;

    :goto_0
    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->omitDoctypeDeclaration:Lorg/htmlcleaner/OptionalOutput;

    return-void
.end method

.method public setOmitHtmlEnvelope(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 251
    sget-object p1, Lorg/htmlcleaner/OptionalOutput;->omit:Lorg/htmlcleaner/OptionalOutput;

    goto :goto_0

    :cond_0
    sget-object p1, Lorg/htmlcleaner/OptionalOutput;->alwaysOutput:Lorg/htmlcleaner/OptionalOutput;

    :goto_0
    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->omitHtmlEnvelope:Lorg/htmlcleaner/OptionalOutput;

    return-void
.end method

.method public setOmitUnknownTags(Z)V
    .locals 0

    .line 191
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->omitUnknownTags:Z

    return-void
.end method

.method public setOmitXmlDeclaration(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 231
    sget-object p1, Lorg/htmlcleaner/OptionalOutput;->omit:Lorg/htmlcleaner/OptionalOutput;

    goto :goto_0

    :cond_0
    sget-object p1, Lorg/htmlcleaner/OptionalOutput;->alwaysOutput:Lorg/htmlcleaner/OptionalOutput;

    :goto_0
    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->omitXmlDeclaration:Lorg/htmlcleaner/OptionalOutput;

    return-void
.end method

.method public setPruneTags(Ljava/lang/String;)V
    .locals 1

    .line 329
    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->pruneTags:Ljava/lang/String;

    .line 330
    invoke-direct {p0}, Lorg/htmlcleaner/CleanerProperties;->resetPruneTagSet()V

    .line 331
    iget-object v0, p0, Lorg/htmlcleaner/CleanerProperties;->pruneTagSet:Ljava/util/Set;

    invoke-direct {p0, v0, p1}, Lorg/htmlcleaner/CleanerProperties;->addTagNameConditions(Ljava/util/Set;Ljava/lang/String;)V

    return-void
.end method

.method public setRecognizeUnicodeChars(Z)V
    .locals 0

    .line 183
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->recognizeUnicodeChars:Z

    return-void
.end method

.method setTagInfoProvider(Lorg/htmlcleaner/ITagInfoProvider;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lorg/htmlcleaner/CleanerProperties;->tagInfoProvider:Lorg/htmlcleaner/ITagInfoProvider;

    return-void
.end method

.method public setTransResCharsToNCR(Z)V
    .locals 0

    .line 155
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->transResCharsToNCR:Z

    return-void
.end method

.method public setTransSpecialEntitiesToNCR(Z)V
    .locals 0

    .line 367
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->transSpecialEntitiesToNCR:Z

    return-void
.end method

.method public setTranslateSpecialEntities(Z)V
    .locals 0

    .line 175
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->translateSpecialEntities:Z

    return-void
.end method

.method public setTreatDeprecatedTagsAsContent(Z)V
    .locals 0

    .line 215
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->treatDeprecatedTagsAsContent:Z

    return-void
.end method

.method public setTreatUnknownTagsAsContent(Z)V
    .locals 0

    .line 199
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->treatUnknownTagsAsContent:Z

    return-void
.end method

.method public setUseCdataForScriptAndStyle(Z)V
    .locals 0

    .line 163
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->useCdataForScriptAndStyle:Z

    return-void
.end method

.method public setUseEmptyElementTags(Z)V
    .locals 0

    .line 259
    iput-boolean p1, p0, Lorg/htmlcleaner/CleanerProperties;->useEmptyElementTags:Z

    return-void
.end method
