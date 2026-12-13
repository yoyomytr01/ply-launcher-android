.class public Lorg/htmlcleaner/HtmlTokenizer;
.super Ljava/lang/Object;
.source "HtmlTokenizer.java"


# static fields
.field private static final WORKING_BUFFER_SIZE:I = 0x400


# instance fields
.field private _asExpected:Z

.field private transient _col:I

.field private transient _currentTagToken:Lorg/htmlcleaner/TagToken;

.field private transient _docType:Lorg/htmlcleaner/DoctypeToken;

.field private transient _isLateForDoctype:Z

.field private _isScriptContext:Z

.field private transient _len:I

.field private transient _namespacePrefixes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private transient _pos:I

.field private _reader:Ljava/io/BufferedReader;

.field private transient _row:I

.field private transient _saved:Ljava/lang/StringBuffer;

.field private transient _tokenList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/htmlcleaner/BaseToken;",
            ">;"
        }
    .end annotation
.end field

.field private _working:[C

.field private cleanTimeValues:Lorg/htmlcleaner/CleanTimeValues;

.field private cleaner:Lorg/htmlcleaner/HtmlCleaner;

.field private props:Lorg/htmlcleaner/CleanerProperties;

.field private transformations:Lorg/htmlcleaner/CleanerTransformations;


# direct methods
.method public constructor <init>(Lorg/htmlcleaner/HtmlCleaner;Ljava/io/Reader;Lorg/htmlcleaner/CleanTimeValues;)V
    .locals 3

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x400

    .line 59
    new-array v0, v0, [C

    iput-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    const/4 v0, -0x1

    .line 62
    iput v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_len:I

    const/4 v0, 0x1

    .line 63
    iput v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_row:I

    .line 64
    iput v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_col:I

    .line 67
    new-instance v1, Ljava/lang/StringBuffer;

    const/16 v2, 0x200

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_saved:Ljava/lang/StringBuffer;

    .line 72
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_tokenList:Ljava/util/List;

    .line 73
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_namespacePrefixes:Ljava/util/Set;

    .line 75
    iput-boolean v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    .line 91
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, p2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_reader:Ljava/io/BufferedReader;

    .line 92
    iput-object p1, p0, Lorg/htmlcleaner/HtmlTokenizer;->cleaner:Lorg/htmlcleaner/HtmlCleaner;

    .line 93
    invoke-virtual {p1}, Lorg/htmlcleaner/HtmlCleaner;->getProperties()Lorg/htmlcleaner/CleanerProperties;

    move-result-object p2

    iput-object p2, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    .line 94
    invoke-virtual {p1}, Lorg/htmlcleaner/HtmlCleaner;->getTransformations()Lorg/htmlcleaner/CleanerTransformations;

    move-result-object p1

    iput-object p1, p0, Lorg/htmlcleaner/HtmlTokenizer;->transformations:Lorg/htmlcleaner/CleanerTransformations;

    .line 95
    iput-object p3, p0, Lorg/htmlcleaner/HtmlTokenizer;->cleanTimeValues:Lorg/htmlcleaner/CleanTimeValues;

    return-void
.end method

.method private addSavedAsContent()Z
    .locals 3

    .line 326
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_saved:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 327
    new-instance v0, Lorg/htmlcleaner/ContentNode;

    iget-object v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->_saved:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/htmlcleaner/ContentNode;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->addToken(Lorg/htmlcleaner/BaseToken;)V

    .line 328
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_saved:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1
.end method

.method private addToken(Lorg/htmlcleaner/BaseToken;)V
    .locals 3

    .line 99
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_row:I

    invoke-interface {p1, v0}, Lorg/htmlcleaner/BaseToken;->setRow(I)V

    .line 100
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_col:I

    invoke-interface {p1, v0}, Lorg/htmlcleaner/BaseToken;->setCol(I)V

    .line 101
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_tokenList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    iget-object p1, p0, Lorg/htmlcleaner/HtmlTokenizer;->cleaner:Lorg/htmlcleaner/HtmlCleaner;

    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_tokenList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v1

    iget-object v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->cleanTimeValues:Lorg/htmlcleaner/CleanTimeValues;

    invoke-virtual {p1, v0, v1, v2}, Lorg/htmlcleaner/HtmlCleaner;->makeTree(Ljava/util/List;Ljava/util/ListIterator;Lorg/htmlcleaner/CleanTimeValues;)V

    return-void
.end method

.method private attributeValue()Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 641
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->skipWhitespaces()V

    const/16 v0, 0x3c

    .line 643
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v1

    if-nez v1, :cond_b

    const/16 v1, 0x3e

    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v2

    if-nez v2, :cond_b

    const-string v2, "/>"

    invoke-direct {p0, v2}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 650
    :cond_0
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v3, 0x27

    .line 652
    invoke-direct {p0, v3}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x22

    if-eqz v4, :cond_1

    .line 654
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 655
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    goto :goto_0

    .line 656
    :cond_1
    invoke-direct {p0, v7}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 658
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 659
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    const/4 v5, 0x0

    const/4 v6, 0x1

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    .line 662
    :goto_0
    iget-object v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v4}, Lorg/htmlcleaner/CleanerProperties;->isAllowMultiWordAttributes()Z

    move-result v4

    .line 664
    iget-object v8, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v8}, Lorg/htmlcleaner/CleanerProperties;->isAllowHtmlInsideAttributes()Z

    move-result v8

    .line 666
    :goto_1
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v9

    if-nez v9, :cond_8

    if-eqz v5, :cond_4

    invoke-direct {p0, v3}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v9

    if-nez v9, :cond_4

    if-nez v8, :cond_3

    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v9

    if-nez v9, :cond_4

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v9

    if-nez v9, :cond_4

    :cond_3
    if-nez v4, :cond_7

    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isWhitespace()Z

    move-result v9

    if-eqz v9, :cond_7

    :cond_4
    if-eqz v6, :cond_6

    invoke-direct {p0, v7}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v9

    if-nez v9, :cond_6

    if-nez v8, :cond_5

    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v9

    if-nez v9, :cond_6

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v9

    if-nez v9, :cond_6

    :cond_5
    if-nez v4, :cond_7

    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isWhitespace()Z

    move-result v9

    if-eqz v9, :cond_7

    :cond_6
    if-nez v5, :cond_8

    if-nez v6, :cond_8

    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isWhitespace()Z

    move-result v9

    if-nez v9, :cond_8

    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v9

    if-nez v9, :cond_8

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v9

    if-nez v9, :cond_8

    .line 672
    :cond_7
    iget-object v9, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    iget v10, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    aget-char v9, v9, v10

    invoke-virtual {v2, v9}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 673
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 674
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    goto :goto_1

    .line 677
    :cond_8
    invoke-direct {p0, v3}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v0

    if-eqz v0, :cond_9

    if-eqz v5, :cond_9

    .line 678
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 679
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    goto :goto_2

    .line 680
    :cond_9
    invoke-direct {p0, v7}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v0

    if-eqz v0, :cond_a

    if-eqz v6, :cond_a

    .line 681
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 682
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    .line 686
    :cond_a
    :goto_2
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 644
    :cond_b
    :goto_3
    const-string v0, ""

    return-object v0
.end method

.method private comment()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    .line 725
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->go(I)V

    .line 726
    :goto_0
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v0

    const-string v1, "-->"

    if-nez v0, :cond_0

    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 727
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 728
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    goto :goto_0

    .line 731
    :cond_0
    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    .line 732
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->go(I)V

    .line 735
    :cond_1
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_saved:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-lez v0, :cond_5

    .line 736
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->isOmitComments()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    .line 737
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->getHyphenReplacementInComment()Ljava/lang/String;

    move-result-object v0

    .line 738
    iget-object v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->_saved:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "--"

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 740
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    const/16 v5, 0x2d

    if-lez v3, :cond_2

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v5, :cond_2

    .line 741
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 743
    :cond_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3

    sub-int/2addr v3, v4

    .line 744
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v5, :cond_3

    .line 745
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 748
    :cond_3
    new-instance v0, Lorg/htmlcleaner/CommentNode;

    invoke-direct {v0, v2}, Lorg/htmlcleaner/CommentNode;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->addToken(Lorg/htmlcleaner/BaseToken;)V

    .line 750
    :cond_4
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_saved:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    :cond_5
    return-void
.end method

.method private content()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 690
    :cond_0
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v0

    if-nez v0, :cond_1

    .line 691
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 692
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    .line 693
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isTagStartOrEnd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 698
    :cond_1
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->addSavedAsContent()Z

    move-result v0

    return v0
.end method

.method private doctype()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x9

    .line 755
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->go(I)V

    .line 757
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->skipWhitespaces()V

    .line 758
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->identifier()Ljava/lang/String;

    move-result-object v2

    .line 759
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->skipWhitespaces()V

    .line 760
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->identifier()Ljava/lang/String;

    move-result-object v3

    .line 761
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->skipWhitespaces()V

    .line 762
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->attributeValue()Ljava/lang/String;

    move-result-object v4

    .line 763
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->skipWhitespaces()V

    .line 764
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->attributeValue()Ljava/lang/String;

    move-result-object v5

    .line 765
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->skipWhitespaces()V

    .line 766
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->attributeValue()Ljava/lang/String;

    move-result-object v6

    const/16 v0, 0x3c

    .line 768
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->ignoreUntil(C)V

    if-eqz v6, :cond_1

    .line 770
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 773
    :cond_0
    new-instance v0, Lorg/htmlcleaner/DoctypeToken;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/htmlcleaner/DoctypeToken;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_docType:Lorg/htmlcleaner/DoctypeToken;

    goto :goto_1

    .line 771
    :cond_1
    :goto_0
    new-instance v0, Lorg/htmlcleaner/DoctypeToken;

    invoke-direct {v0, v2, v3, v4, v5}, Lorg/htmlcleaner/DoctypeToken;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_docType:Lorg/htmlcleaner/DoctypeToken;

    :goto_1
    return-void
.end method

.method private go()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 148
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->go(I)V

    return-void
.end method

.method private go(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 152
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    add-int/2addr v0, p1

    iput v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    add-int/lit8 p1, p1, -0x1

    .line 153
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlTokenizer;->readIfNeeded(I)V

    return-void
.end method

.method private identifier()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 542
    iput-boolean v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    .line 544
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isIdentifierStartChar()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 545
    iput-boolean v3, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    return-object v2

    .line 549
    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 551
    :goto_0
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isIdentifierChar()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 552
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 553
    iget-object v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    iget v5, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    aget-char v4, v4, v5

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 554
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    goto :goto_0

    .line 558
    :cond_1
    :goto_1
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v0

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lorg/htmlcleaner/Utils;->isIdentifierHelperChar(C)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 559
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v0

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 562
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    if-nez v4, :cond_3

    return-object v2

    .line 566
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3a

    .line 568
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_5

    .line 570
    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    add-int/2addr v4, v0

    .line 571
    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 572
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_4

    .line 574
    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_4
    move-object v1, v0

    .line 576
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->isNamespacesAware()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 577
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 578
    const-string/jumbo v0, "xmlns"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 579
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_namespacePrefixes:Ljava/util/Set;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_5
    return-object v1
.end method

.method private ignoreUntil(C)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 715
    :cond_0
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v0

    if-nez v0, :cond_1

    .line 716
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    .line 717
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    iget v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    aget-char v0, v0, v1

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->updateCoordinates(C)V

    .line 718
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_1
    return-void
.end method

.method private isAllRead()Z
    .locals 2

    .line 263
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_len:I

    if-ltz v0, :cond_0

    iget v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    if-lt v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isChar(C)Z
    .locals 1

    .line 221
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    invoke-direct {p0, v0, p1}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(IC)Z

    move-result p1

    return p1
.end method

.method private isChar(IC)Z
    .locals 2

    .line 208
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_len:I

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    if-lt p1, v0, :cond_0

    return v1

    .line 212
    :cond_0
    invoke-static {p2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p2

    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    aget-char p1, v0, p1

    invoke-static {p1}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p1

    if-ne p2, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private isIdentifierChar()Z
    .locals 3

    .line 251
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_len:I

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    iget v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    if-lt v2, v0, :cond_0

    return v1

    .line 255
    :cond_0
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    iget v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    aget-char v0, v0, v2

    .line 256
    invoke-static {v0}, Ljava/lang/Character;->isUnicodeIdentifierStart(C)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v0}, Lorg/htmlcleaner/Utils;->isIdentifierHelperChar(C)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method private isIdentifierStartChar()Z
    .locals 1

    .line 243
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isIdentifierStartChar(I)Z

    move-result v0

    return v0
.end method

.method private isIdentifierStartChar(I)Z
    .locals 1

    .line 230
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_len:I

    if-ltz v0, :cond_0

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 234
    :cond_0
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    aget-char p1, v0, p1

    .line 235
    invoke-static {p1}, Ljava/lang/Character;->isUnicodeIdentifierStart(C)Z

    move-result p1

    return p1
.end method

.method private isReservedTag(Ljava/lang/String;)Z
    .locals 1

    .line 420
    const-string v0, "html"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "head"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "body"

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

.method private isTagStartOrEnd()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 711
    const-string v0, "</"

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    const-string v0, "<!"

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "<?"

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "<"

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    add-int/2addr v0, v1

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isIdentifierStartChar(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method private isWhitespace()Z
    .locals 1

    .line 198
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isWhitespace(I)Z

    move-result v0

    return v0
.end method

.method private isWhitespace(I)Z
    .locals 1

    .line 186
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_len:I

    if-ltz v0, :cond_0

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 190
    :cond_0
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    aget-char p1, v0, p1

    invoke-static {p1}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result p1

    return p1
.end method

.method private readIfNeeded(I)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_len:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    add-int/2addr p1, v0

    const/16 v1, 0x400

    if-lt p1, v1, :cond_6

    rsub-int p1, v0, 0x400

    .line 108
    iget-object v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    const/4 v3, 0x0

    invoke-static {v2, v0, v2, v3, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 109
    iput v3, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    rsub-int v0, p1, 0x400

    move v2, p1

    const/4 v4, 0x0

    .line 116
    :cond_0
    iget-object v5, p0, Lorg/htmlcleaner/HtmlTokenizer;->_reader:Ljava/io/BufferedReader;

    iget-object v6, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    invoke-virtual {v5, v6, v2, v0}, Ljava/io/BufferedReader;->read([CII)I

    move-result v5

    if-ltz v5, :cond_1

    add-int/2addr v4, v5

    add-int/2addr v2, v5

    sub-int/2addr v0, v5

    :cond_1
    if-ltz v5, :cond_2

    if-gtz v0, :cond_0

    :cond_2
    if-lez v0, :cond_3

    add-int/2addr v4, p1

    .line 125
    iput v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_len:I

    .line 130
    :cond_3
    :goto_0
    iget p1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_len:I

    if-ltz p1, :cond_4

    goto :goto_1

    :cond_4
    const/16 p1, 0x400

    :goto_1
    if-ge v3, p1, :cond_6

    .line 131
    iget-object p1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    aget-char v0, p1, v3

    const/4 v2, 0x1

    if-lt v0, v2, :cond_5

    const/16 v2, 0x20

    if-gt v0, v2, :cond_5

    const/16 v4, 0xa

    if-eq v0, v4, :cond_5

    const/16 v4, 0xd

    if-eq v0, v4, :cond_5

    .line 133
    aput-char v2, p1, v3

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method

.method private save(C)V
    .locals 1

    .line 271
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlTokenizer;->updateCoordinates(C)V

    .line 272
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_saved:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    return-void
.end method

.method private saveCurrent()V
    .locals 2

    .line 294
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v0

    if-nez v0, :cond_0

    .line 295
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    iget v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    aget-char v0, v0, v1

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->save(C)V

    :cond_0
    return-void
.end method

.method private saveCurrent(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 304
    invoke-direct {p0, p1}, Lorg/htmlcleaner/HtmlTokenizer;->readIfNeeded(I)V

    .line 305
    iget v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    .line 306
    :goto_0
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v1

    if-nez v1, :cond_0

    if-lez p1, :cond_0

    .line 307
    iget-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    aget-char v1, v1, v0

    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->save(C)V

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private skipWhitespaces()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 319
    :goto_0
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isWhitespace()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 320
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 321
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private startsWith(Ljava/lang/String;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 164
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->readIfNeeded(I)V

    .line 165
    iget v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_len:I

    const/4 v2, 0x0

    if-ltz v1, :cond_0

    iget v3, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    add-int/2addr v3, v0

    if-le v3, v1, :cond_0

    return v2

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 170
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    .line 171
    iget-object v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_working:[C

    iget v5, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    add-int/2addr v5, v1

    aget-char v4, v4, v5

    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v4

    if-eq v3, v4, :cond_1

    return v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method private tagAttributes()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 594
    :cond_0
    :goto_0
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v0

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    if-eqz v0, :cond_6

    const/16 v0, 0x3e

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "/>"

    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 595
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->skipWhitespaces()V

    .line 596
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->identifier()Ljava/lang/String;

    move-result-object v2

    .line 598
    iget-boolean v3, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    if-nez v3, :cond_2

    const/16 v2, 0x3c

    .line 599
    invoke-direct {p0, v2}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 600
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 601
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    .line 604
    :cond_1
    invoke-direct {p0, v2}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 605
    iput-boolean v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    goto :goto_0

    .line 613
    :cond_2
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->skipWhitespaces()V

    const/16 v0, 0x3d

    .line 614
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 615
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 616
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    .line 617
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->attributeValue()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 618
    :cond_3
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->getBooleanAttributeValues()Ljava/lang/String;

    move-result-object v0

    const-string v1, "empty"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 619
    const-string v0, ""

    goto :goto_1

    .line 620
    :cond_4
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v0}, Lorg/htmlcleaner/CleanerProperties;->getBooleanAttributeValues()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    move-object v0, v1

    goto :goto_1

    :cond_5
    move-object v0, v2

    .line 626
    :goto_1
    iget-boolean v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    if-eqz v1, :cond_0

    .line 627
    iget-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_currentTagToken:Lorg/htmlcleaner/TagToken;

    invoke-virtual {v1, v2, v0}, Lorg/htmlcleaner/TagToken;->addAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method private tagEnd()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 487
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent(I)V

    .line 488
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->go(I)V

    .line 489
    iget v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_col:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_col:I

    .line 491
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 495
    :cond_0
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->identifier()Ljava/lang/String;

    move-result-object v0

    .line 496
    iget-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->transformations:Lorg/htmlcleaner/CleanerTransformations;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Lorg/htmlcleaner/CleanerTransformations;->hasTransformationForTag(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 497
    iget-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->transformations:Lorg/htmlcleaner/CleanerTransformations;

    invoke-virtual {v1, v0}, Lorg/htmlcleaner/CleanerTransformations;->getTransformation(Ljava/lang/String;)Lorg/htmlcleaner/TagTransformation;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 499
    invoke-virtual {v1}, Lorg/htmlcleaner/TagTransformation;->getDestTag()Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-eqz v0, :cond_4

    .line 504
    iget-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->cleaner:Lorg/htmlcleaner/HtmlCleaner;

    invoke-virtual {v1}, Lorg/htmlcleaner/HtmlCleaner;->getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;

    move-result-object v1

    .line 505
    invoke-interface {v1, v0}, Lorg/htmlcleaner/ITagInfoProvider;->getTagInfo(Ljava/lang/String;)Lorg/htmlcleaner/TagInfo;

    move-result-object v1

    if-nez v1, :cond_2

    .line 506
    iget-object v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v2}, Lorg/htmlcleaner/CleanerProperties;->isOmitUnknownTags()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v2}, Lorg/htmlcleaner/CleanerProperties;->isTreatUnknownTagsAsContent()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isReservedTag(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lorg/htmlcleaner/TagInfo;->isDeprecated()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v1}, Lorg/htmlcleaner/CleanerProperties;->isOmitDeprecatedTags()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v1}, Lorg/htmlcleaner/CleanerProperties;->isTreatDeprecatedTagsAsContent()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 508
    :cond_3
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->content()Z

    return-void

    .line 513
    :cond_4
    new-instance v1, Lorg/htmlcleaner/EndTagToken;

    invoke-direct {v1, v0}, Lorg/htmlcleaner/EndTagToken;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_currentTagToken:Lorg/htmlcleaner/TagToken;

    .line 515
    iget-boolean v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    if-eqz v1, :cond_8

    .line 516
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->skipWhitespaces()V

    .line 517
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->tagAttributes()V

    if-eqz v0, :cond_5

    .line 520
    iget-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_currentTagToken:Lorg/htmlcleaner/TagToken;

    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->addToken(Lorg/htmlcleaner/BaseToken;)V

    :cond_5
    const/16 v1, 0x3e

    .line 523
    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 524
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    .line 527
    :cond_6
    const-string v1, "script"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    .line 528
    iput-boolean v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_isScriptContext:Z

    :cond_7
    const/4 v0, 0x0

    .line 531
    iput-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_currentTagToken:Lorg/htmlcleaner/TagToken;

    goto :goto_0

    .line 533
    :cond_8
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->addSavedAsContent()Z

    :goto_0
    return-void
.end method

.method private tagStart()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 430
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->saveCurrent()V

    .line 431
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    .line 433
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 437
    :cond_0
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->identifier()Ljava/lang/String;

    move-result-object v0

    .line 438
    iget-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->transformations:Lorg/htmlcleaner/CleanerTransformations;

    invoke-virtual {v1, v0}, Lorg/htmlcleaner/CleanerTransformations;->getTagName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 441
    iget-object v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->cleaner:Lorg/htmlcleaner/HtmlCleaner;

    invoke-virtual {v2}, Lorg/htmlcleaner/HtmlCleaner;->getTagInfoProvider()Lorg/htmlcleaner/ITagInfoProvider;

    move-result-object v2

    .line 442
    invoke-interface {v2, v1}, Lorg/htmlcleaner/ITagInfoProvider;->getTagInfo(Ljava/lang/String;)Lorg/htmlcleaner/TagInfo;

    move-result-object v2

    if-nez v2, :cond_1

    .line 443
    iget-object v3, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v3}, Lorg/htmlcleaner/CleanerProperties;->isOmitUnknownTags()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v3}, Lorg/htmlcleaner/CleanerProperties;->isTreatUnknownTagsAsContent()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-direct {p0, v1}, Lorg/htmlcleaner/HtmlTokenizer;->isReservedTag(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lorg/htmlcleaner/TagInfo;->isDeprecated()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v2}, Lorg/htmlcleaner/CleanerProperties;->isOmitDeprecatedTags()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v2}, Lorg/htmlcleaner/CleanerProperties;->isTreatDeprecatedTagsAsContent()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 445
    :cond_2
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->content()Z

    return-void

    .line 450
    :cond_3
    new-instance v2, Lorg/htmlcleaner/TagNode;

    invoke-direct {v2, v1}, Lorg/htmlcleaner/TagNode;-><init>(Ljava/lang/String;)V

    .line 451
    iput-object v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->_currentTagToken:Lorg/htmlcleaner/TagToken;

    .line 453
    iget-boolean v3, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    if-eqz v3, :cond_8

    .line 454
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->skipWhitespaces()V

    .line 455
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->tagAttributes()V

    if-eqz v1, :cond_5

    .line 458
    iget-object v3, p0, Lorg/htmlcleaner/HtmlTokenizer;->transformations:Lorg/htmlcleaner/CleanerTransformations;

    if-eqz v3, :cond_4

    .line 459
    invoke-virtual {v2}, Lorg/htmlcleaner/TagNode;->getAttributes()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Lorg/htmlcleaner/CleanerTransformations;->transformAttributes(Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/htmlcleaner/TagNode;->setAttributes(Ljava/util/Map;)V

    .line 461
    :cond_4
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_currentTagToken:Lorg/htmlcleaner/TagToken;

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->addToken(Lorg/htmlcleaner/BaseToken;)V

    :cond_5
    const/16 v0, 0x3e

    .line 464
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 465
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    .line 466
    const-string v0, "script"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    .line 467
    iput-boolean v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_isScriptContext:Z

    goto :goto_0

    .line 469
    :cond_6
    const-string v0, "/>"

    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    .line 470
    invoke-direct {p0, v0}, Lorg/htmlcleaner/HtmlTokenizer;->go(I)V

    :cond_7
    :goto_0
    const/4 v0, 0x0

    .line 473
    iput-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_currentTagToken:Lorg/htmlcleaner/TagToken;

    goto :goto_1

    .line 475
    :cond_8
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->addSavedAsContent()Z

    :goto_1
    return-void
.end method

.method private updateCoordinates(C)V
    .locals 2

    const/16 v0, 0xa

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 283
    iget p1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_row:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_row:I

    .line 284
    iput v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_col:I

    goto :goto_0

    .line 286
    :cond_0
    iget p1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_col:I

    add-int/2addr p1, v1

    iput p1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_col:I

    :goto_0
    return-void
.end method


# virtual methods
.method public getDocType()Lorg/htmlcleaner/DoctypeToken;
    .locals 1

    .line 778
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_docType:Lorg/htmlcleaner/DoctypeToken;

    return-object v0
.end method

.method getNamespacePrefixes()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_namespacePrefixes:Ljava/util/Set;

    return-object v0
.end method

.method getTokenList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/htmlcleaner/BaseToken;",
            ">;"
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_tokenList:Ljava/util/List;

    return-object v0
.end method

.method start()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 341
    iput-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_currentTagToken:Lorg/htmlcleaner/TagToken;

    .line 342
    iget-object v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_tokenList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const/4 v1, 0x1

    .line 343
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    const/4 v2, 0x0

    .line 344
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->_isScriptContext:Z

    .line 345
    iput-boolean v2, p0, Lorg/htmlcleaner/HtmlTokenizer;->_isLateForDoctype:Z

    .line 346
    iget-object v3, p0, Lorg/htmlcleaner/HtmlTokenizer;->_namespacePrefixes:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    const/16 v3, 0x400

    .line 348
    iput v3, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    .line 349
    invoke-direct {p0, v2}, Lorg/htmlcleaner/HtmlTokenizer;->readIfNeeded(I)V

    :goto_0
    const/4 v3, 0x1

    .line 353
    :cond_0
    :goto_1
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->isAllRead()Z

    move-result v4

    if-nez v4, :cond_e

    .line 355
    iget-object v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_saved:Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    invoke-virtual {v4, v2, v5}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    .line 356
    iput-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_currentTagToken:Lorg/htmlcleaner/TagToken;

    .line 357
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_asExpected:Z

    const/16 v4, 0xa

    .line 360
    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->readIfNeeded(I)V

    .line 362
    iget-boolean v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_isScriptContext:Z

    const-string v5, "<!--"

    const/16 v6, 0x3e

    if-eqz v4, :cond_5

    .line 363
    const-string v4, "</script"

    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    add-int/lit8 v4, v4, 0x8

    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->isWhitespace(I)Z

    move-result v4

    if-nez v4, :cond_1

    iget v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    add-int/lit8 v4, v4, 0x8

    invoke-direct {p0, v4, v6}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(IC)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 364
    :cond_1
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->tagEnd()V

    goto :goto_2

    :cond_2
    if-eqz v3, :cond_3

    .line 365
    invoke-direct {p0, v5}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 366
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->comment()V

    goto :goto_2

    .line 368
    :cond_3
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->content()Z

    move-result v4

    if-eqz v3, :cond_4

    if-eqz v4, :cond_4

    .line 370
    iget-object v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_tokenList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/htmlcleaner/BaseToken;

    if-eqz v4, :cond_4

    .line 372
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 373
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_4

    const/4 v3, 0x0

    .line 379
    :cond_4
    :goto_2
    iget-boolean v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_isScriptContext:Z

    if-nez v4, :cond_0

    goto :goto_0

    .line 383
    :cond_5
    const-string v4, "<!doctype"

    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/16 v7, 0x3c

    if-eqz v4, :cond_7

    .line 384
    iget-boolean v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_isLateForDoctype:Z

    if-nez v4, :cond_6

    .line 385
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->doctype()V

    .line 386
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_isLateForDoctype:Z

    goto/16 :goto_1

    .line 388
    :cond_6
    invoke-direct {p0, v7}, Lorg/htmlcleaner/HtmlTokenizer;->ignoreUntil(C)V

    goto/16 :goto_1

    .line 390
    :cond_7
    const-string v4, "</"

    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    iget v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    add-int/lit8 v4, v4, 0x2

    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->isIdentifierStartChar(I)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 391
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_isLateForDoctype:Z

    .line 392
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->tagEnd()V

    goto/16 :goto_1

    .line 393
    :cond_8
    invoke-direct {p0, v5}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 394
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->comment()V

    goto/16 :goto_1

    .line 395
    :cond_9
    const-string v4, "<"

    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a

    iget v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->_pos:I

    add-int/2addr v4, v1

    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->isIdentifierStartChar(I)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 396
    iput-boolean v1, p0, Lorg/htmlcleaner/HtmlTokenizer;->_isLateForDoctype:Z

    .line 397
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->tagStart()V

    goto/16 :goto_1

    .line 398
    :cond_a
    iget-object v4, p0, Lorg/htmlcleaner/HtmlTokenizer;->props:Lorg/htmlcleaner/CleanerProperties;

    invoke-virtual {v4}, Lorg/htmlcleaner/CleanerProperties;->isIgnoreQuestAndExclam()Z

    move-result v4

    if-eqz v4, :cond_c

    const-string v4, "<!"

    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    const-string v4, "<?"

    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 399
    :cond_b
    invoke-direct {p0, v6}, Lorg/htmlcleaner/HtmlTokenizer;->ignoreUntil(C)V

    .line 400
    invoke-direct {p0, v6}, Lorg/htmlcleaner/HtmlTokenizer;->isChar(C)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 401
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->go()V

    goto/16 :goto_1

    .line 403
    :cond_c
    const-string v4, "<?xml"

    invoke-direct {p0, v4}, Lorg/htmlcleaner/HtmlTokenizer;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 404
    invoke-direct {p0, v7}, Lorg/htmlcleaner/HtmlTokenizer;->ignoreUntil(C)V

    goto/16 :goto_1

    .line 406
    :cond_d
    invoke-direct {p0}, Lorg/htmlcleaner/HtmlTokenizer;->content()Z

    goto/16 :goto_1

    .line 411
    :cond_e
    iget-object v0, p0, Lorg/htmlcleaner/HtmlTokenizer;->_reader:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    return-void
.end method
