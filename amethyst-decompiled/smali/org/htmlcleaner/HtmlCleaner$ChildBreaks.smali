.class Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;
.super Ljava/lang/Object;
.source "HtmlCleaner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/htmlcleaner/HtmlCleaner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChildBreaks"
.end annotation


# instance fields
.field private breakingTags:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lorg/htmlcleaner/HtmlCleaner$TagPos;",
            ">;"
        }
    .end annotation
.end field

.field private closedByChildBreak:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lorg/htmlcleaner/HtmlCleaner$TagPos;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/htmlcleaner/HtmlCleaner;


# direct methods
.method private constructor <init>(Lorg/htmlcleaner/HtmlCleaner;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->this$0:Lorg/htmlcleaner/HtmlCleaner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    new-instance p1, Ljava/util/Stack;

    invoke-direct {p1}, Ljava/util/Stack;-><init>()V

    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->closedByChildBreak:Ljava/util/Stack;

    .line 137
    new-instance p1, Ljava/util/Stack;

    invoke-direct {p1}, Ljava/util/Stack;-><init>()V

    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->breakingTags:Ljava/util/Stack;

    return-void
.end method

.method synthetic constructor <init>(Lorg/htmlcleaner/HtmlCleaner;Lorg/htmlcleaner/HtmlCleaner$1;)V
    .locals 0

    .line 135
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;-><init>(Lorg/htmlcleaner/HtmlCleaner;)V

    return-void
.end method

.method static synthetic access$900(Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;)Ljava/util/Stack;
    .locals 0

    .line 135
    iget-object p0, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->closedByChildBreak:Ljava/util/Stack;

    return-object p0
.end method


# virtual methods
.method public addBreak(Lorg/htmlcleaner/HtmlCleaner$TagPos;Lorg/htmlcleaner/HtmlCleaner$TagPos;)V
    .locals 1

    .line 146
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->closedByChildBreak:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->add(Ljava/lang/Object;)Z

    .line 147
    iget-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->breakingTags:Ljava/util/Stack;

    invoke-virtual {p1, p2}, Ljava/util/Stack;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getLastBreakingTag()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->breakingTags:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    invoke-static {v0}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$000(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLastBreakingTagPosition()I
    .locals 1

    .line 175
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->breakingTags:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->breakingTags:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    invoke-static {v0}, Lorg/htmlcleaner/HtmlCleaner$TagPos;->access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I

    move-result v0

    :goto_0
    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 151
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->closedByChildBreak:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public pop()Lorg/htmlcleaner/HtmlCleaner$TagPos;
    .locals 1

    .line 167
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->breakingTags:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 168
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;->closedByChildBreak:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/htmlcleaner/HtmlCleaner$TagPos;

    return-object v0
.end method
