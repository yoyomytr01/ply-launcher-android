.class public Lorg/htmlcleaner/TagInfo;
.super Ljava/lang/Object;
.source "TagInfo.java"


# instance fields
.field private belongsTo:Lorg/htmlcleaner/BelongsTo;

.field private childTags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private closeTag:Lorg/htmlcleaner/CloseTag;

.field private contentType:Lorg/htmlcleaner/ContentType;

.field private continueAfterTags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private copyTags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private deprecated:Z

.field private display:Lorg/htmlcleaner/Display;

.field private fatalTag:Ljava/lang/String;

.field private higherTags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ignorePermitted:Z

.field private mustCloseTags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private name:Ljava/lang/String;

.field private permittedTags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private requiredParent:Ljava/lang/String;

.field private unique:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lorg/htmlcleaner/ContentType;Lorg/htmlcleaner/BelongsTo;ZZZLorg/htmlcleaner/CloseTag;Lorg/htmlcleaner/Display;)V
    .locals 1

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/TagInfo;->mustCloseTags:Ljava/util/Set;

    .line 109
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/TagInfo;->higherTags:Ljava/util/Set;

    .line 110
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/TagInfo;->childTags:Ljava/util/Set;

    .line 111
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/TagInfo;->permittedTags:Ljava/util/Set;

    .line 112
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/TagInfo;->copyTags:Ljava/util/Set;

    .line 113
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/htmlcleaner/TagInfo;->continueAfterTags:Ljava/util/Set;

    .line 114
    sget-object v0, Lorg/htmlcleaner/BelongsTo;->BODY:Lorg/htmlcleaner/BelongsTo;

    .line 124
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->name:Ljava/lang/String;

    .line 125
    iput-object p2, p0, Lorg/htmlcleaner/TagInfo;->contentType:Lorg/htmlcleaner/ContentType;

    .line 126
    iput-object p3, p0, Lorg/htmlcleaner/TagInfo;->belongsTo:Lorg/htmlcleaner/BelongsTo;

    .line 127
    iput-boolean p4, p0, Lorg/htmlcleaner/TagInfo;->deprecated:Z

    .line 128
    iput-boolean p5, p0, Lorg/htmlcleaner/TagInfo;->unique:Z

    .line 129
    iput-boolean p6, p0, Lorg/htmlcleaner/TagInfo;->ignorePermitted:Z

    .line 130
    iput-object p7, p0, Lorg/htmlcleaner/TagInfo;->closeTag:Lorg/htmlcleaner/CloseTag;

    .line 131
    iput-object p8, p0, Lorg/htmlcleaner/TagInfo;->display:Lorg/htmlcleaner/Display;

    return-void
.end method


# virtual methods
.method allowsAnything()Z
    .locals 2

    .line 408
    sget-object v0, Lorg/htmlcleaner/ContentType;->all:Lorg/htmlcleaner/ContentType;

    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->contentType:Lorg/htmlcleaner/ContentType;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->childTags:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method allowsBody()Z
    .locals 2

    .line 327
    sget-object v0, Lorg/htmlcleaner/ContentType;->none:Lorg/htmlcleaner/ContentType;

    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->contentType:Lorg/htmlcleaner/ContentType;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method allowsItem(Lorg/htmlcleaner/BaseToken;)Z
    .locals 3

    .line 372
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->contentType:Lorg/htmlcleaner/ContentType;

    sget-object v1, Lorg/htmlcleaner/ContentType;->none:Lorg/htmlcleaner/ContentType;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    instance-of v0, p1, Lorg/htmlcleaner/TagToken;

    if-eqz v0, :cond_0

    .line 373
    move-object v0, p1

    check-cast v0, Lorg/htmlcleaner/TagToken;

    .line 374
    invoke-virtual {v0}, Lorg/htmlcleaner/TagToken;->getName()Ljava/lang/String;

    move-result-object v0

    .line 375
    const-string v1, "script"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 380
    :cond_0
    sget-object v0, Lorg/htmlcleaner/TagInfo$1;->$SwitchMap$org$htmlcleaner$ContentType:[I

    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->contentType:Lorg/htmlcleaner/ContentType;

    invoke-virtual {v1}, Lorg/htmlcleaner/ContentType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    if-eq v0, v2, :cond_5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 395
    :cond_1
    instance-of v0, p1, Lorg/htmlcleaner/ContentNode;

    if-eqz v0, :cond_2

    .line 397
    check-cast p1, Lorg/htmlcleaner/ContentNode;

    invoke-virtual {p1}, Lorg/htmlcleaner/ContentNode;->isBlank()Z

    move-result p1

    return p1

    .line 398
    :cond_2
    instance-of p1, p1, Lorg/htmlcleaner/TagToken;

    if-nez p1, :cond_3

    return v2

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1

    .line 393
    :cond_4
    instance-of p1, p1, Lorg/htmlcleaner/TagToken;

    xor-int/2addr p1, v2

    return p1

    .line 382
    :cond_5
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->childTags:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 383
    instance-of v0, p1, Lorg/htmlcleaner/TagToken;

    if-eqz v0, :cond_7

    .line 384
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->childTags:Ljava/util/Set;

    check-cast p1, Lorg/htmlcleaner/TagToken;

    invoke-virtual {p1}, Lorg/htmlcleaner/TagToken;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 386
    :cond_6
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->permittedTags:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    .line 387
    instance-of v0, p1, Lorg/htmlcleaner/TagToken;

    if-eqz v0, :cond_7

    .line 388
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->permittedTags:Ljava/util/Set;

    check-cast p1, Lorg/htmlcleaner/TagToken;

    invoke-virtual {p1}, Lorg/htmlcleaner/TagToken;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v2

    return p1

    :cond_7
    return v2
.end method

.method public defineAllowedChildrenTags(Ljava/lang/String;)V
    .locals 2

    .line 161
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, ","

    invoke-direct {v0, p1, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 163
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 164
    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->childTags:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public defineCloseBeforeCopyInsideTags(Ljava/lang/String;)V
    .locals 2

    .line 177
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, ","

    invoke-direct {v0, p1, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 179
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 180
    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->copyTags:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 181
    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->mustCloseTags:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public defineCloseBeforeTags(Ljava/lang/String;)V
    .locals 2

    .line 194
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, ","

    invoke-direct {v0, p1, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 196
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 197
    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->mustCloseTags:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public defineCloseInsideCopyAfterTags(Ljava/lang/String;)V
    .locals 2

    .line 186
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, ","

    invoke-direct {v0, p1, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 188
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 189
    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->continueAfterTags:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public defineFatalTags(Ljava/lang/String;)V
    .locals 2

    .line 135
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, ","

    invoke-direct {v0, p1, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 137
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 138
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->fatalTag:Ljava/lang/String;

    .line 139
    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->higherTags:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public defineForbiddenTags(Ljava/lang/String;)V
    .locals 2

    .line 153
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, ","

    invoke-direct {v0, p1, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 155
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 156
    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->permittedTags:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public defineHigherLevelTags(Ljava/lang/String;)V
    .locals 2

    .line 169
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, ","

    invoke-direct {v0, p1, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 171
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 172
    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->higherTags:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public defineRequiredEnclosingTags(Ljava/lang/String;)V
    .locals 2

    .line 144
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, ","

    invoke-direct {v0, p1, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 146
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p1

    .line 147
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->requiredParent:Ljava/lang/String;

    .line 148
    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->higherTags:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getBelongsTo()Lorg/htmlcleaner/BelongsTo;
    .locals 1

    .line 281
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->belongsTo:Lorg/htmlcleaner/BelongsTo;

    return-object v0
.end method

.method public getChildTags()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 241
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->childTags:Ljava/util/Set;

    return-object v0
.end method

.method public getContentType()Lorg/htmlcleaner/ContentType;
    .locals 1

    .line 221
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->contentType:Lorg/htmlcleaner/ContentType;

    return-object v0
.end method

.method public getContinueAfterTags()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 265
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->continueAfterTags:Ljava/util/Set;

    return-object v0
.end method

.method public getCopyTags()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 257
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->copyTags:Ljava/util/Set;

    return-object v0
.end method

.method public getDisplay()Lorg/htmlcleaner/Display;
    .locals 1

    .line 204
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->display:Lorg/htmlcleaner/Display;

    return-object v0
.end method

.method public getFatalTag()Ljava/lang/String;
    .locals 1

    .line 289
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->fatalTag:Ljava/lang/String;

    return-object v0
.end method

.method public getHigherTags()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 233
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->higherTags:Ljava/util/Set;

    return-object v0
.end method

.method public getMustCloseTags()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 225
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->mustCloseTags:Ljava/util/Set;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 212
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPermittedTags()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 249
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->permittedTags:Ljava/util/Set;

    return-object v0
.end method

.method public getRequiredParent()Ljava/lang/String;
    .locals 1

    .line 273
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->requiredParent:Ljava/lang/String;

    return-object v0
.end method

.method hasCopyTags()Z
    .locals 1

    .line 339
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->copyTags:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method hasPermittedTags()Z
    .locals 1

    .line 347
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->permittedTags:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method isContinueAfter(Ljava/lang/String;)Z
    .locals 1

    .line 343
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->continueAfterTags:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method isCopy(Ljava/lang/String;)Z
    .locals 1

    .line 335
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->copyTags:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isDeprecated()Z
    .locals 1

    .line 297
    iget-boolean v0, p0, Lorg/htmlcleaner/TagInfo;->deprecated:Z

    return v0
.end method

.method public isEmptyTag()Z
    .locals 2

    .line 317
    sget-object v0, Lorg/htmlcleaner/ContentType;->none:Lorg/htmlcleaner/ContentType;

    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->contentType:Lorg/htmlcleaner/ContentType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method isHeadAndBodyTag()Z
    .locals 2

    .line 355
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->belongsTo:Lorg/htmlcleaner/BelongsTo;

    sget-object v1, Lorg/htmlcleaner/BelongsTo;->HEAD:Lorg/htmlcleaner/BelongsTo;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->belongsTo:Lorg/htmlcleaner/BelongsTo;

    sget-object v1, Lorg/htmlcleaner/BelongsTo;->HEAD_AND_BODY:Lorg/htmlcleaner/BelongsTo;

    if-ne v0, v1, :cond_0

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

.method isHeadTag()Z
    .locals 2

    .line 351
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->belongsTo:Lorg/htmlcleaner/BelongsTo;

    sget-object v1, Lorg/htmlcleaner/BelongsTo;->HEAD:Lorg/htmlcleaner/BelongsTo;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method isHigher(Ljava/lang/String;)Z
    .locals 1

    .line 331
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->higherTags:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isIgnorePermitted()Z
    .locals 1

    .line 313
    iget-boolean v0, p0, Lorg/htmlcleaner/TagInfo;->ignorePermitted:Z

    return v0
.end method

.method public isMinimizedTagPermitted()Z
    .locals 1

    .line 415
    iget-object v0, p0, Lorg/htmlcleaner/TagInfo;->closeTag:Lorg/htmlcleaner/CloseTag;

    invoke-virtual {v0}, Lorg/htmlcleaner/CloseTag;->isMinimizedTagPermitted()Z

    move-result v0

    return v0
.end method

.method isMustCloseTag(Lorg/htmlcleaner/TagInfo;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 360
    iget-object v1, p0, Lorg/htmlcleaner/TagInfo;->mustCloseTags:Ljava/util/Set;

    invoke-virtual {p1}, Lorg/htmlcleaner/TagInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object p1, p1, Lorg/htmlcleaner/TagInfo;->contentType:Lorg/htmlcleaner/ContentType;

    sget-object v1, Lorg/htmlcleaner/ContentType;->text:Lorg/htmlcleaner/ContentType;

    if-ne p1, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public isUnique()Z
    .locals 1

    .line 305
    iget-boolean v0, p0, Lorg/htmlcleaner/TagInfo;->unique:Z

    return v0
.end method

.method public setBelongsTo(Lorg/htmlcleaner/BelongsTo;)V
    .locals 0

    .line 285
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->belongsTo:Lorg/htmlcleaner/BelongsTo;

    return-void
.end method

.method public setChildTags(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 245
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->childTags:Ljava/util/Set;

    return-void
.end method

.method public setContinueAfterTags(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->continueAfterTags:Ljava/util/Set;

    return-void
.end method

.method public setCopyTags(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 261
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->copyTags:Ljava/util/Set;

    return-void
.end method

.method public setDeprecated(Z)V
    .locals 0

    .line 301
    iput-boolean p1, p0, Lorg/htmlcleaner/TagInfo;->deprecated:Z

    return-void
.end method

.method public setDisplay(Lorg/htmlcleaner/Display;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->display:Lorg/htmlcleaner/Display;

    return-void
.end method

.method public setFatalTag(Ljava/lang/String;)V
    .locals 0

    .line 293
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->fatalTag:Ljava/lang/String;

    return-void
.end method

.method public setHigherTags(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 237
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->higherTags:Ljava/util/Set;

    return-void
.end method

.method public setIgnorePermitted(Z)V
    .locals 0

    .line 321
    iput-boolean p1, p0, Lorg/htmlcleaner/TagInfo;->ignorePermitted:Z

    return-void
.end method

.method public setMustCloseTags(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 229
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->mustCloseTags:Ljava/util/Set;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public setPermittedTags(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 253
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->permittedTags:Ljava/util/Set;

    return-void
.end method

.method public setRequiredParent(Ljava/lang/String;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lorg/htmlcleaner/TagInfo;->requiredParent:Ljava/lang/String;

    return-void
.end method

.method public setUnique(Z)V
    .locals 0

    .line 309
    iput-boolean p1, p0, Lorg/htmlcleaner/TagInfo;->unique:Z

    return-void
.end method
