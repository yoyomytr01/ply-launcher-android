.class public Lnet/objecthunter/exp4j/ExpressionBuilder;
.super Ljava/lang/Object;
.source "ExpressionBuilder.java"


# instance fields
.field private expression:Ljava/lang/String;

.field private implicitMultiplication:Z

.field private final userFunctions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lnet/objecthunter/exp4j/function/Function;",
            ">;"
        }
    .end annotation
.end field

.field private final userOperators:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lnet/objecthunter/exp4j/operator/Operator;",
            ">;"
        }
    .end annotation
.end field

.field private final variableNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 40
    iput-boolean v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->implicitMultiplication:Z

    if-eqz p1, :cond_0

    .line 48
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    iput-object p1, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->expression:Ljava/lang/String;

    .line 52
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object p1, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->userOperators:Ljava/util/Map;

    .line 53
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object p1, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->userFunctions:Ljava/util/Map;

    .line 54
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(I)V

    iput-object p1, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->variableNames:Ljava/util/Set;

    return-void

    .line 49
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Expression can not be empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private checkOperatorSymbol(Lnet/objecthunter/exp4j/operator/Operator;)V
    .locals 4

    .line 156
    invoke-virtual {p1}, Lnet/objecthunter/exp4j/operator/Operator;->getSymbol()Ljava/lang/String;

    move-result-object p1

    .line 157
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-char v3, v0, v2

    .line 158
    invoke-static {v3}, Lnet/objecthunter/exp4j/operator/Operator;->isAllowedOperatorChar(C)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 159
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The operator symbol \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' is invalid"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void
.end method


# virtual methods
.method public build()Lnet/objecthunter/exp4j/Expression;
    .locals 6

    .line 196
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->expression:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    .line 201
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->variableNames:Ljava/util/Set;

    const-string v1, "pi"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 202
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->variableNames:Ljava/util/Set;

    const-string/jumbo v1, "\u03c0"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 203
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->variableNames:Ljava/util/Set;

    const-string v1, "e"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 204
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->variableNames:Ljava/util/Set;

    const-string/jumbo v1, "\u03c6"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 207
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->variableNames:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 208
    invoke-static {v1}, Lnet/objecthunter/exp4j/function/Functions;->getBuiltinFunction(Ljava/lang/String;)Lnet/objecthunter/exp4j/function/Function;

    move-result-object v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->userFunctions:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "A variable can not have the same name as a function ["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 213
    :cond_1
    new-instance v0, Lnet/objecthunter/exp4j/Expression;

    iget-object v1, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->expression:Ljava/lang/String;

    iget-object v2, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->userFunctions:Ljava/util/Map;

    iget-object v3, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->userOperators:Ljava/util/Map;

    iget-object v4, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->variableNames:Ljava/util/Set;

    iget-boolean v5, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->implicitMultiplication:Z

    invoke-static {v1, v2, v3, v4, v5}, Lnet/objecthunter/exp4j/shuntingyard/ShuntingYard;->convertToRPN(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;Z)[Lnet/objecthunter/exp4j/tokenizer/Token;

    move-result-object v1

    iget-object v2, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->userFunctions:Ljava/util/Map;

    .line 214
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lnet/objecthunter/exp4j/Expression;-><init>([Lnet/objecthunter/exp4j/tokenizer/Token;Ljava/util/Set;)V

    return-object v0

    .line 197
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The expression can not be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public expression(Ljava/lang/String;)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 0

    .line 64
    iput-object p1, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->expression:Ljava/lang/String;

    return-object p0
.end method

.method public function(Lnet/objecthunter/exp4j/function/Function;)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 2

    .line 75
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->userFunctions:Ljava/util/Map;

    invoke-virtual {p1}, Lnet/objecthunter/exp4j/function/Function;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public functions(Ljava/util/List;)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lnet/objecthunter/exp4j/function/Function;",
            ">;)",
            "Lnet/objecthunter/exp4j/ExpressionBuilder;"
        }
    .end annotation

    .line 99
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/objecthunter/exp4j/function/Function;

    .line 100
    iget-object v1, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->userFunctions:Ljava/util/Map;

    invoke-virtual {v0}, Lnet/objecthunter/exp4j/function/Function;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public varargs functions([Lnet/objecthunter/exp4j/function/Function;)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 5

    .line 86
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 87
    iget-object v3, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->userFunctions:Ljava/util/Map;

    invoke-virtual {v2}, Lnet/objecthunter/exp4j/function/Function;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public implicitMultiplication(Z)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 0

    .line 139
    iput-boolean p1, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->implicitMultiplication:Z

    return-object p0
.end method

.method public operator(Ljava/util/List;)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lnet/objecthunter/exp4j/operator/Operator;",
            ">;)",
            "Lnet/objecthunter/exp4j/ExpressionBuilder;"
        }
    .end annotation

    .line 184
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/objecthunter/exp4j/operator/Operator;

    .line 185
    invoke-virtual {p0, v0}, Lnet/objecthunter/exp4j/ExpressionBuilder;->operator(Lnet/objecthunter/exp4j/operator/Operator;)Lnet/objecthunter/exp4j/ExpressionBuilder;

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public operator(Lnet/objecthunter/exp4j/operator/Operator;)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 2

    .line 150
    invoke-direct {p0, p1}, Lnet/objecthunter/exp4j/ExpressionBuilder;->checkOperatorSymbol(Lnet/objecthunter/exp4j/operator/Operator;)V

    .line 151
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->userOperators:Ljava/util/Map;

    invoke-virtual {p1}, Lnet/objecthunter/exp4j/operator/Operator;->getSymbol()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public varargs operator([Lnet/objecthunter/exp4j/operator/Operator;)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 3

    .line 171
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 172
    invoke-virtual {p0, v2}, Lnet/objecthunter/exp4j/ExpressionBuilder;->operator(Lnet/objecthunter/exp4j/operator/Operator;)Lnet/objecthunter/exp4j/ExpressionBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public variable(Ljava/lang/String;)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 1

    .line 134
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->variableNames:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public variables(Ljava/util/Set;)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lnet/objecthunter/exp4j/ExpressionBuilder;"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->variableNames:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public varargs variables([Ljava/lang/String;)Lnet/objecthunter/exp4j/ExpressionBuilder;
    .locals 1

    .line 123
    iget-object v0, p0, Lnet/objecthunter/exp4j/ExpressionBuilder;->variableNames:Ljava/util/Set;

    invoke-static {v0, p1}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-object p0
.end method
