.class public Lorg/htmlcleaner/HtmlCleanerForAnt;
.super Lorg/apache/tools/ant/Task;
.source "HtmlCleanerForAnt.java"


# instance fields
.field private advancedxmlescape:Z

.field private allowhtmlinsideattributes:Z

.field private allowmultiwordattributes:Z

.field private booleanatts:Ljava/lang/String;

.field private dest:Ljava/lang/String;

.field private hyphenreplacement:Ljava/lang/String;

.field private ignoreqe:Z

.field private incharset:Ljava/lang/String;

.field private namespacesaware:Z

.field private nodebyxpath:Ljava/lang/String;

.field private omitcomments:Z

.field private omitdeprtags:Z

.field private omitdoctypedecl:Z

.field private omithtmlenvelope:Z

.field private omitunknowntags:Z

.field private omitxmldecl:Z

.field private outcharset:Ljava/lang/String;

.field private outputtype:Ljava/lang/String;

.field private prunetags:Ljava/lang/String;

.field private specialentities:Z

.field private src:Ljava/lang/String;

.field private taginfofile:Ljava/lang/String;

.field private text:Ljava/lang/String;

.field private transform:Ljava/lang/String;

.field private treatdeprtagsascontent:Z

.field private treatunknowntagsascontent:Z

.field private unicodechars:Z

.field private usecdata:Z

.field private useemptyelementtags:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 52
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 57
    const-string v0, "UTF-8"

    iput-object v0, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->incharset:Ljava/lang/String;

    .line 58
    iput-object v0, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outcharset:Ljava/lang/String;

    const/4 v0, 0x0

    .line 59
    iput-object v0, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->taginfofile:Ljava/lang/String;

    .line 60
    const-string v1, "simple"

    iput-object v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outputtype:Ljava/lang/String;

    const/4 v1, 0x1

    .line 61
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->advancedxmlescape:Z

    .line 62
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->usecdata:Z

    .line 63
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->specialentities:Z

    .line 64
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->unicodechars:Z

    const/4 v2, 0x0

    .line 65
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitunknowntags:Z

    .line 66
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->treatunknowntagsascontent:Z

    .line 67
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitdeprtags:Z

    .line 68
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->treatdeprtagsascontent:Z

    .line 69
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitcomments:Z

    .line 70
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitxmldecl:Z

    .line 71
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitdoctypedecl:Z

    .line 72
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omithtmlenvelope:Z

    .line 73
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->useemptyelementtags:Z

    .line 74
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->allowmultiwordattributes:Z

    .line 75
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->allowhtmlinsideattributes:Z

    .line 76
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->ignoreqe:Z

    .line 77
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->namespacesaware:Z

    .line 78
    const-string v1, "="

    iput-object v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->hyphenreplacement:Ljava/lang/String;

    .line 79
    const-string v1, ""

    iput-object v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->prunetags:Ljava/lang/String;

    .line 80
    const-string v1, "self"

    iput-object v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->booleanatts:Ljava/lang/String;

    .line 81
    iput-object v0, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->nodebyxpath:Ljava/lang/String;

    .line 83
    iput-object v0, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->transform:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->text:Ljava/lang/String;

    return-void
.end method

.method public execute()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 214
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->taginfofile:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 215
    new-instance v0, Lorg/htmlcleaner/HtmlCleaner;

    new-instance v1, Lorg/htmlcleaner/ConfigFileTagProvider;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->taginfofile:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lorg/htmlcleaner/ConfigFileTagProvider;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Lorg/htmlcleaner/HtmlCleaner;-><init>(Lorg/htmlcleaner/ITagInfoProvider;)V

    goto :goto_0

    .line 217
    :cond_0
    new-instance v0, Lorg/htmlcleaner/HtmlCleaner;

    invoke-direct {v0}, Lorg/htmlcleaner/HtmlCleaner;-><init>()V

    .line 220
    :goto_0
    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->text:Ljava/lang/String;

    if-nez v1, :cond_2

    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->src:Ljava/lang/String;

    if-eqz v1, :cond_1

    goto :goto_1

    .line 221
    :cond_1
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Eather attribute \'src\' or text body containing HTML must be specified!"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 224
    :cond_2
    :goto_1
    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlCleaner;->getProperties()Lorg/htmlcleaner/CleanerProperties;

    move-result-object v1

    .line 226
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->advancedxmlescape:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setAdvancedXmlEscape(Z)V

    .line 227
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->usecdata:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setUseCdataForScriptAndStyle(Z)V

    .line 228
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->specialentities:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setTranslateSpecialEntities(Z)V

    .line 229
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->unicodechars:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setRecognizeUnicodeChars(Z)V

    .line 230
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitunknowntags:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setOmitUnknownTags(Z)V

    .line 231
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->treatunknowntagsascontent:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setTreatUnknownTagsAsContent(Z)V

    .line 232
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitdeprtags:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setOmitDeprecatedTags(Z)V

    .line 233
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->treatdeprtagsascontent:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setTreatDeprecatedTagsAsContent(Z)V

    .line 234
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitcomments:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setOmitComments(Z)V

    .line 235
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitxmldecl:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setOmitXmlDeclaration(Z)V

    .line 236
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitdoctypedecl:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setOmitDoctypeDeclaration(Z)V

    .line 237
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omithtmlenvelope:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setOmitHtmlEnvelope(Z)V

    .line 238
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->useemptyelementtags:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setUseEmptyElementTags(Z)V

    .line 239
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->allowmultiwordattributes:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setAllowMultiWordAttributes(Z)V

    .line 240
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->allowhtmlinsideattributes:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setAllowHtmlInsideAttributes(Z)V

    .line 241
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->ignoreqe:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setIgnoreQuestAndExclam(Z)V

    .line 242
    iget-boolean v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->namespacesaware:Z

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setNamespacesAware(Z)V

    .line 243
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->hyphenreplacement:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setHyphenReplacementInComment(Ljava/lang/String;)V

    .line 244
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->prunetags:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setPruneTags(Ljava/lang/String;)V

    .line 245
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->booleanatts:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/htmlcleaner/CleanerProperties;->setBooleanAttributeValues(Ljava/lang/String;)V

    .line 250
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->transform:Ljava/lang/String;

    invoke-static {v2}, Lorg/htmlcleaner/Utils;->isEmptyString(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_6

    .line 251
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->transform:Ljava/lang/String;

    const-string/jumbo v4, "|"

    invoke-static {v2, v4}, Lorg/htmlcleaner/Utils;->tokenize(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 252
    new-instance v4, Ljava/util/TreeMap;

    invoke-direct {v4}, Ljava/util/TreeMap;-><init>()V

    .line 253
    array-length v5, v2

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_5

    aget-object v7, v2, v6

    const/16 v8, 0x3d

    .line 254
    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-gtz v8, :cond_3

    move-object v9, v7

    goto :goto_3

    .line 255
    :cond_3
    invoke-virtual {v7, v3, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    :goto_3
    if-gtz v8, :cond_4

    const/4 v7, 0x0

    goto :goto_4

    :cond_4
    add-int/lit8 v8, v8, 0x1

    .line 256
    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 257
    :goto_4
    invoke-interface {v4, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 260
    :cond_5
    invoke-virtual {v0, v4}, Lorg/htmlcleaner/HtmlCleaner;->initCleanerTransformations(Ljava/util/Map;)V

    .line 266
    :cond_6
    :try_start_0
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->src:Ljava/lang/String;

    if-eqz v2, :cond_8

    const-string v4, "http://"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->src:Ljava/lang/String;

    const-string v4, "https://"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 267
    :cond_7
    new-instance v2, Ljava/net/URL;

    iget-object v4, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->src:Ljava/lang/String;

    invoke-direct {v2, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->incharset:Ljava/lang/String;

    invoke-virtual {v0, v2, v4}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/net/URL;Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object v0

    goto :goto_5

    .line 268
    :cond_8
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->src:Ljava/lang/String;

    if-eqz v2, :cond_9

    .line 269
    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->src:Ljava/lang/String;

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->incharset:Ljava/lang/String;

    invoke-virtual {v0, v2, v4}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/io/File;Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object v0

    goto :goto_5

    .line 271
    :cond_9
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->text:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/htmlcleaner/XPatherException; {:try_start_0 .. :try_end_0} :catch_0

    .line 279
    :goto_5
    :try_start_1
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->nodebyxpath:Ljava/lang/String;

    if-eqz v2, :cond_b

    .line 280
    invoke-virtual {v0, v2}, Lorg/htmlcleaner/TagNode;->evaluateXPath(Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v2

    .line 281
    array-length v4, v2

    :goto_6
    if-ge v3, v4, :cond_b

    aget-object v5, v2, v3

    .line 282
    instance-of v6, v5, Lorg/htmlcleaner/TagNode;

    if-eqz v6, :cond_a

    .line 283
    move-object v0, v5

    check-cast v0, Lorg/htmlcleaner/TagNode;

    goto :goto_7

    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 290
    :cond_b
    :goto_7
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->dest:Ljava/lang/String;

    if-eqz v2, :cond_d

    const-string v3, ""

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_8

    .line 293
    :cond_c
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->dest:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    goto :goto_9

    .line 291
    :cond_d
    :goto_8
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 296
    :goto_9
    const-string v3, "compact"

    iget-object v4, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outputtype:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 297
    new-instance v3, Lorg/htmlcleaner/CompactXmlSerializer;

    invoke-direct {v3, v1}, Lorg/htmlcleaner/CompactXmlSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;)V

    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outcharset:Ljava/lang/String;

    invoke-virtual {v3, v0, v2, v1}, Lorg/htmlcleaner/CompactXmlSerializer;->writeXmlToStream(Lorg/htmlcleaner/TagNode;Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_a

    .line 298
    :cond_e
    const-string v3, "browser-compact"

    iget-object v4, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outputtype:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 299
    new-instance v3, Lorg/htmlcleaner/BrowserCompactXmlSerializer;

    invoke-direct {v3, v1}, Lorg/htmlcleaner/BrowserCompactXmlSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;)V

    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outcharset:Ljava/lang/String;

    invoke-virtual {v3, v0, v2, v1}, Lorg/htmlcleaner/BrowserCompactXmlSerializer;->writeXmlToStream(Lorg/htmlcleaner/TagNode;Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_a

    .line 300
    :cond_f
    const-string v3, "pretty"

    iget-object v4, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outputtype:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 301
    new-instance v3, Lorg/htmlcleaner/PrettyXmlSerializer;

    invoke-direct {v3, v1}, Lorg/htmlcleaner/PrettyXmlSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;)V

    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outcharset:Ljava/lang/String;

    invoke-virtual {v3, v0, v2, v1}, Lorg/htmlcleaner/PrettyXmlSerializer;->writeXmlToStream(Lorg/htmlcleaner/TagNode;Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_a

    .line 303
    :cond_10
    new-instance v3, Lorg/htmlcleaner/SimpleXmlSerializer;

    invoke-direct {v3, v1}, Lorg/htmlcleaner/SimpleXmlSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;)V

    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outcharset:Ljava/lang/String;

    invoke-virtual {v3, v0, v2, v1}, Lorg/htmlcleaner/SimpleXmlSerializer;->writeXmlToStream(Lorg/htmlcleaner/TagNode;Ljava/io/OutputStream;Ljava/lang/String;)V

    :goto_a
    return-void

    :catch_0
    move-exception v0

    goto :goto_b

    :catch_1
    move-exception v0

    .line 274
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/htmlcleaner/XPatherException; {:try_start_1 .. :try_end_1} :catch_0

    .line 308
    :goto_b
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_2
    move-exception v0

    .line 306
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public setAdvancedxmlescape(Z)V
    .locals 0

    .line 114
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->advancedxmlescape:Z

    return-void
.end method

.method public setAllowhtmlinsideattributes(Z)V
    .locals 0

    .line 171
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->allowhtmlinsideattributes:Z

    return-void
.end method

.method public setAllowmultiwordattributes(Z)V
    .locals 0

    .line 167
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->allowmultiwordattributes:Z

    return-void
.end method

.method public setBooleanatts(Ljava/lang/String;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->booleanatts:Ljava/lang/String;

    return-void
.end method

.method public setDest(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->dest:Ljava/lang/String;

    return-void
.end method

.method public setHyphenreplacement(Ljava/lang/String;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->hyphenreplacement:Ljava/lang/String;

    return-void
.end method

.method public setIgnoreqe(Z)V
    .locals 0

    .line 175
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->ignoreqe:Z

    return-void
.end method

.method public setIncharset(Ljava/lang/String;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->incharset:Ljava/lang/String;

    return-void
.end method

.method public setNamespacesaware(Z)V
    .locals 0

    .line 179
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->namespacesaware:Z

    return-void
.end method

.method public setNodebyxpath(Ljava/lang/String;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->nodebyxpath:Ljava/lang/String;

    return-void
.end method

.method public setOmitcomments(Z)V
    .locals 0

    .line 147
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitcomments:Z

    return-void
.end method

.method public setOmitdeprtags(Z)V
    .locals 0

    .line 138
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitdeprtags:Z

    return-void
.end method

.method public setOmitdoctypedecl(Z)V
    .locals 0

    .line 155
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitdoctypedecl:Z

    return-void
.end method

.method public setOmithtmlenvelope(Z)V
    .locals 0

    .line 159
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omithtmlenvelope:Z

    return-void
.end method

.method public setOmitunknowntags(Z)V
    .locals 0

    .line 130
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitunknowntags:Z

    return-void
.end method

.method public setOmitxmldecl(Z)V
    .locals 0

    .line 151
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->omitxmldecl:Z

    return-void
.end method

.method public setOutcharset(Ljava/lang/String;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outcharset:Ljava/lang/String;

    return-void
.end method

.method public setOutputtype(Ljava/lang/String;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->outputtype:Ljava/lang/String;

    return-void
.end method

.method public setPrunetags(Ljava/lang/String;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->prunetags:Ljava/lang/String;

    return-void
.end method

.method public setSpecialentities(Z)V
    .locals 0

    .line 122
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->specialentities:Z

    return-void
.end method

.method public setSrc(Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->src:Ljava/lang/String;

    return-void
.end method

.method public setTaginfofile(Ljava/lang/String;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->taginfofile:Ljava/lang/String;

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->text:Ljava/lang/String;

    return-void
.end method

.method public setTransform(Ljava/lang/String;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->transform:Ljava/lang/String;

    return-void
.end method

.method public setTreatdeprtagsascontent(Z)V
    .locals 0

    .line 143
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->treatdeprtagsascontent:Z

    return-void
.end method

.method public setTreatunknowntagsascontent(Z)V
    .locals 0

    .line 134
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->treatunknowntagsascontent:Z

    return-void
.end method

.method public setUnicodechars(Z)V
    .locals 0

    .line 126
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->unicodechars:Z

    return-void
.end method

.method public setUsecdata(Z)V
    .locals 0

    .line 118
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->usecdata:Z

    return-void
.end method

.method public setUseemptyelementtags(Z)V
    .locals 0

    .line 163
    iput-boolean p1, p0, Lorg/htmlcleaner/HtmlCleanerForAnt;->useemptyelementtags:Z

    return-void
.end method
