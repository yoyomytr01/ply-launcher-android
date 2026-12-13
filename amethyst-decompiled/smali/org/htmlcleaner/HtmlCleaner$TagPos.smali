.class Lorg/htmlcleaner/HtmlCleaner$TagPos;
.super Ljava/lang/Object;
.source "HtmlCleaner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/htmlcleaner/HtmlCleaner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TagPos"
.end annotation


# instance fields
.field private info:Lorg/htmlcleaner/TagInfo;

.field private name:Ljava/lang/String;

.field private position:I

.field final synthetic this$0:Lorg/htmlcleaner/HtmlCleaner;


# direct methods
.method constructor <init>(Lorg/htmlcleaner/HtmlCleaner;ILjava/lang/String;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$TagPos;->this$0:Lorg/htmlcleaner/HtmlCleaner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput p2, p0, Lorg/htmlcleaner/HtmlCleaner$TagPos;->position:I

    .line 123
    iput-object p3, p0, Lorg/htmlcleaner/HtmlCleaner$TagPos;->name:Ljava/lang/String;

    .line 124
    invoke-virtual {p1}, Lorg/htmlcleaner/HtmlCleaner;->getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;

    move-result-object p1

    invoke-interface {p1, p3}, Lorg/htmlcleaner/ITagInfoProvider;->getTagInfo(Ljava/lang/String;)Lorg/htmlcleaner/TagInfo;

    move-result-object p1

    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$TagPos;->info:Lorg/htmlcleaner/TagInfo;

    return-void
.end method

.method static synthetic access$000(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Ljava/lang/String;
    .locals 0

    .line 116
    iget-object p0, p0, Lorg/htmlcleaner/HtmlCleaner$TagPos;->name:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lorg/htmlcleaner/HtmlCleaner$TagPos;)I
    .locals 0

    .line 116
    iget p0, p0, Lorg/htmlcleaner/HtmlCleaner$TagPos;->position:I

    return p0
.end method

.method static synthetic access$300(Lorg/htmlcleaner/HtmlCleaner$TagPos;)Lorg/htmlcleaner/TagInfo;
    .locals 0

    .line 116
    iget-object p0, p0, Lorg/htmlcleaner/HtmlCleaner$TagPos;->info:Lorg/htmlcleaner/TagInfo;

    return-object p0
.end method
