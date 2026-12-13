.class public Lorg/htmlcleaner/HtmlCleaner$NestingState;
.super Ljava/lang/Object;
.source "HtmlCleaner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/htmlcleaner/HtmlCleaner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "NestingState"
.end annotation


# instance fields
.field private childBreaks:Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

.field private openTags:Lorg/htmlcleaner/HtmlCleaner$OpenTags;

.field final synthetic this$0:Lorg/htmlcleaner/HtmlCleaner;


# direct methods
.method protected constructor <init>(Lorg/htmlcleaner/HtmlCleaner;)V
    .locals 2

    .line 180
    iput-object p1, p0, Lorg/htmlcleaner/HtmlCleaner$NestingState;->this$0:Lorg/htmlcleaner/HtmlCleaner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 182
    new-instance v0, Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    invoke-direct {v0, p1}, Lorg/htmlcleaner/HtmlCleaner$OpenTags;-><init>(Lorg/htmlcleaner/HtmlCleaner;)V

    iput-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$NestingState;->openTags:Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    .line 183
    new-instance v0, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;-><init>(Lorg/htmlcleaner/HtmlCleaner;Lorg/htmlcleaner/HtmlCleaner$1;)V

    iput-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$NestingState;->childBreaks:Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    return-void
.end method


# virtual methods
.method public getChildBreaks()Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;
    .locals 1

    .line 189
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$NestingState;->childBreaks:Lorg/htmlcleaner/HtmlCleaner$ChildBreaks;

    return-object v0
.end method

.method public getOpenTags()Lorg/htmlcleaner/HtmlCleaner$OpenTags;
    .locals 1

    .line 186
    iget-object v0, p0, Lorg/htmlcleaner/HtmlCleaner$NestingState;->openTags:Lorg/htmlcleaner/HtmlCleaner$OpenTags;

    return-object v0
.end method
