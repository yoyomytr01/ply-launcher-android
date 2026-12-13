.class public Lnet/objecthunter/exp4j/shuntingyard/ShuntingYard;
.super Ljava/lang/Object;
.source "ShuntingYard.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertToRPN(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;Z)[Lnet/objecthunter/exp4j/tokenizer/Token;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lnet/objecthunter/exp4j/function/Function;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lnet/objecthunter/exp4j/operator/Operator;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)[",
            "Lnet/objecthunter/exp4j/tokenizer/Token;"
        }
    .end annotation

    .line 43
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    .line 44
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 46
    new-instance v8, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;

    move-object v2, v8

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;Z)V

    .line 47
    :cond_0
    :goto_0
    invoke-virtual {v8}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->hasNext()Z

    move-result p0

    const/4 p1, 0x4

    if-eqz p0, :cond_8

    .line 48
    invoke-virtual {v8}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->nextToken()Lnet/objecthunter/exp4j/tokenizer/Token;

    move-result-object p0

    .line 49
    invoke-virtual {p0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result p2

    packed-switch p2, :pswitch_data_0

    .line 93
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unknown Token type encountered. This should not happen"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 58
    :goto_1
    :pswitch_0
    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/objecthunter/exp4j/tokenizer/Token;

    invoke-virtual {p0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result p0

    if-eq p0, p1, :cond_1

    .line 59
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 61
    :cond_1
    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/objecthunter/exp4j/tokenizer/Token;

    invoke-virtual {p0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result p0

    if-ne p0, p1, :cond_2

    goto :goto_0

    .line 62
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Misplaced function separator \',\' or mismatched parentheses"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 84
    :goto_2
    :pswitch_1
    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/objecthunter/exp4j/tokenizer/Token;

    invoke-virtual {p0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result p0

    if-eq p0, p1, :cond_3

    .line 85
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 87
    :cond_3
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 88
    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/objecthunter/exp4j/tokenizer/Token;

    invoke-virtual {p0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result p0

    const/4 p1, 0x3

    if-ne p0, p1, :cond_0

    .line 89
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 81
    :pswitch_2
    invoke-virtual {v0, p0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 55
    :pswitch_3
    invoke-virtual {v0, p0}, Ljava/util/Stack;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 66
    :goto_3
    :pswitch_4
    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result p1

    if-nez p1, :cond_7

    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/objecthunter/exp4j/tokenizer/Token;

    invoke-virtual {p1}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_7

    .line 67
    move-object p1, p0

    check-cast p1, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;

    .line 68
    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;

    .line 69
    invoke-virtual {p1}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object p4

    invoke-virtual {p4}, Lnet/objecthunter/exp4j/operator/Operator;->getNumOperands()I

    move-result p4

    const/4 v2, 0x1

    if-ne p4, v2, :cond_4

    invoke-virtual {p3}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object p4

    invoke-virtual {p4}, Lnet/objecthunter/exp4j/operator/Operator;->getNumOperands()I

    move-result p4

    if-ne p4, p2, :cond_4

    goto :goto_4

    .line 71
    :cond_4
    invoke-virtual {p1}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object p2

    invoke-virtual {p2}, Lnet/objecthunter/exp4j/operator/Operator;->isLeftAssociative()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-virtual {p1}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object p2

    invoke-virtual {p2}, Lnet/objecthunter/exp4j/operator/Operator;->getPrecedence()I

    move-result p2

    invoke-virtual {p3}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object p4

    invoke-virtual {p4}, Lnet/objecthunter/exp4j/operator/Operator;->getPrecedence()I

    move-result p4

    if-le p2, p4, :cond_6

    .line 72
    :cond_5
    invoke-virtual {p1}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object p1

    invoke-virtual {p1}, Lnet/objecthunter/exp4j/operator/Operator;->getPrecedence()I

    move-result p1

    invoke-virtual {p3}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object p2

    invoke-virtual {p2}, Lnet/objecthunter/exp4j/operator/Operator;->getPrecedence()I

    move-result p2

    if-ge p1, p2, :cond_7

    .line 73
    :cond_6
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 78
    :cond_7
    :goto_4
    invoke-virtual {v0, p0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 52
    :pswitch_5
    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 96
    :cond_8
    :goto_5
    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result p0

    if-nez p0, :cond_a

    .line 97
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 98
    invoke-virtual {p0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result p2

    const/4 p3, 0x5

    if-eq p2, p3, :cond_9

    invoke-virtual {p0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result p2

    if-eq p2, p1, :cond_9

    .line 101
    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 99
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Mismatched parentheses detected. Please check the expression"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    const/4 p0, 0x0

    .line 104
    new-array p0, p0, [Lnet/objecthunter/exp4j/tokenizer/Token;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lnet/objecthunter/exp4j/tokenizer/Token;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_5
        :pswitch_0
    .end packed-switch
.end method
