.class Lorg/htmlcleaner/HtmlCleaner$OpenTags;
.super Ljava/lang/Object;
.source "HtmlCleaner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/htmlcleaner/HtmlCleaner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "OpenTags"
.end annotation


# instance fields
.field private last:Lorg/htmlcleaner/HtmlCleaner$TagPos;

.field private list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/htmlcleaner/HtmlCleaner$TagPos;",
            ">;"
        }
    .end annotation
.end field

.field private set:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/htmlcleaner/HtmlCleaner;


# direct methods
.method constructor <init>(Lorg/htmlcleaner/HtmlCleaner;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->this$0:Lorg/htmlcleaner/HtmlCleaner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 199
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    .line 201
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->set:Ljava/util/Set;

    return-void
.end method

.method static synthetic access$1000(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Z
    .locals 0

    .line 198
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->isEmpty()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1100(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/util/Set;)Z
    .locals 0

    .line 198
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->someAlreadyOpen(Ljava/util/Set;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;)Z
    .locals 0

    .line 198
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->tagEncountered(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;I)V
    .locals 0

    .line 198
    invoke-direct {p0, p1, p2}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->addTag(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$1400(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;)V
    .locals 0

    .line 198
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->removeTag(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Lorg/htmlcleaner/HtmlCleaner$TagPos;
    .locals 0

    .line 198
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->findFirstTagPos()Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;)Z
    .locals 0

    .line 198
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->tagExists(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lorg/htmlcleaner/HtmlCleaner$OpenTags;Ljava/lang/String;)Lorg/htmlcleaner/HtmlCleaner$TagPos;
    .locals 0

    .line 198
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->findTag(Ljava/lang/String;)Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Ljava/util/List;
    .locals 0

    .line 198
    iget-object p0, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$700(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Lorg/htmlcleaner/HtmlCleaner$TagPos;
    .locals 0

    .line 198
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->getLastTagPos()Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lorg/htmlcleaner/HtmlCleaner$OpenTags;)Lorg/htmlcleaner/HtmlCleaner$TagPos;
    .locals 0

    .line 198
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->findTagToPlaceRubbish()Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object p0

    return-object p0
.end method

.method private addTag(Ljava/lang/String;I)V
    .locals 2

    .line 208
    new-instance v0, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->this$0:Lorg/htmlcleaner/HtmlCleaner;

    invoke-direct {v0, v1, p2, p1}, Lorg/htmlcleaner/HtmlCleaner$TagPos;-><init>(Lorg/htmlcleaner/HtmlCleaner;ILjava/lang/String;)V

    iput-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->last:Lorg/htmlcleaner/HtmlCleaner$TagPos;

    .line 209
    iget-object p2, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    iget-object p2, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->set:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private findFirstTagPos()Lorg/htmlcleaner/HtmlCleaner$TagPos;
    .locals 2

    .line 227
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    :goto_0
    return-object v0
.end method

.method private findTag(Ljava/lang/String;)Lorg/htmlcleaner/HtmlCleaner$TagPos;
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 236
    iget-object v1, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v1

    .line 238
    iget-object v2, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->this$0:Lorg/htmlcleaner/HtmlCleaner;

    invoke-virtual {v2}, Lorg/htmlcleaner/HtmlCleaner;->getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;

    move-result-object v2

    invoke-interface {v2, p1}, Lorg/htmlcleaner/ITagInfoProvider;->getTagInfo(Ljava/lang/String;)Lorg/htmlcleaner/TagInfo;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 240
    invoke-virtual {v2}, Lorg/htmlcleaner/TagInfo;->getFatalTag()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v0

    .line 243
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 244
    invoke-interface {v1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    .line 245
    invoke-static {v3}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$000(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return-object v3

    :cond_2
    if-eqz v2, :cond_1

    .line 247
    invoke-static {v3}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$000(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_3
    return-object v0
.end method

.method private findTagToPlaceRubbish()Lorg/htmlcleaner/HtmlCleaner$TagPos;
    .locals 4

    .line 265
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 266
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    :cond_0
    move-object v2, v1

    .line 267
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 268
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    .line 269
    invoke-static {v1}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$300(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Lorg/htmlcleaner/TagInfo;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-static {v1}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$300(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Lorg/htmlcleaner/TagInfo;

    move-result-object v3

    invoke-virtual {v3}, Lorg/htmlcleaner/TagInfo;->allowsAnything()Z

    move-result v3

    if-eqz v3, :cond_0

    :cond_1
    if-eqz v2, :cond_0

    return-object v2

    :cond_2
    return-object v1
.end method

.method private getLastTagPos()Lorg/htmlcleaner/HtmlCleaner$TagPos;
    .locals 1

    .line 231
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->last:Lorg/htmlcleaner/HtmlCleaner$TagPos;

    return-object v0
.end method

.method private isEmpty()Z
    .locals 1

    .line 204
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

.method private removeTag(Ljava/lang/String;)V
    .locals 2

    .line 214
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 215
    :cond_0
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 216
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    .line 217
    invoke-static {v1}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$000(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 218
    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V

    .line 223
    :cond_1
    iget-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    :goto_0
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->last:Lorg/htmlcleaner/HtmlCleaner$TagPos;

    return-void
.end method

.method private someAlreadyOpen(Ljava/util/Set;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 290
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    .line 291
    invoke-static {v1}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$000(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private tagEncountered(Ljava/lang/String;)Z
    .locals 1

    .line 282
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->set:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private tagExists(Ljava/lang/String;)Z
    .locals 0

    .line 258
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;->findTag(Ljava/lang/String;)Lorg/htmlcleaner/HtmlCleaner$TagPos;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
