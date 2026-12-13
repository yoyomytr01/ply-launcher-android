.class public Lnet/objecthunter/exp4j/Expression;
.super Ljava/lang/Object;
.source "Expression.java"


# instance fields
.field private final tokens:[Lnet/objecthunter/exp4j/tokenizer/Token;

.field private final userFunctionNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final variables:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lnet/objecthunter/exp4j/Expression;)V
    .locals 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iget-object v0, p1, Lnet/objecthunter/exp4j/Expression;->tokens:[Lnet/objecthunter/exp4j/tokenizer/Token;

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/objecthunter/exp4j/tokenizer/Token;

    iput-object v0, p0, Lnet/objecthunter/exp4j/Expression;->tokens:[Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 51
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnet/objecthunter/exp4j/Expression;->variables:Ljava/util/Map;

    .line 52
    iget-object v1, p1, Lnet/objecthunter/exp4j/Expression;->variables:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 53
    new-instance v0, Ljava/util/HashSet;

    iget-object p1, p1, Lnet/objecthunter/exp4j/Expression;->userFunctionNames:Ljava/util/Set;

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lnet/objecthunter/exp4j/Expression;->userFunctionNames:Ljava/util/Set;

    return-void
.end method

.method constructor <init>([Lnet/objecthunter/exp4j/tokenizer/Token;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lnet/objecthunter/exp4j/Expression;->tokens:[Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 58
    invoke-static {}, Lnet/objecthunter/exp4j/Expression;->createDefaultVariables()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lnet/objecthunter/exp4j/Expression;->variables:Ljava/util/Map;

    .line 59
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lnet/objecthunter/exp4j/Expression;->userFunctionNames:Ljava/util/Set;

    return-void
.end method

.method constructor <init>([Lnet/objecthunter/exp4j/tokenizer/Token;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lnet/objecthunter/exp4j/tokenizer/Token;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lnet/objecthunter/exp4j/Expression;->tokens:[Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 64
    invoke-static {}, Lnet/objecthunter/exp4j/Expression;->createDefaultVariables()Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lnet/objecthunter/exp4j/Expression;->variables:Ljava/util/Map;

    .line 65
    iput-object p2, p0, Lnet/objecthunter/exp4j/Expression;->userFunctionNames:Ljava/util/Set;

    return-void
.end method

.method private checkVariableName(Ljava/lang/String;)V
    .locals 3

    .line 75
    iget-object v0, p0, Lnet/objecthunter/exp4j/Expression;->userFunctionNames:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lnet/objecthunter/exp4j/function/Functions;->getBuiltinFunction(Ljava/lang/String;)Lnet/objecthunter/exp4j/function/Function;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 76
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The variable name \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' is invalid. Since there exists a function with the same name"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static createDefaultVariables()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 36
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    const-wide v1, 0x400921fb54442d18L    # Math.PI

    .line 37
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v2, "pi"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    const-string/jumbo v2, "\u03c0"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v1, 0x3ff9e3779b974695L    # 1.61803398874

    .line 39
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string/jumbo v2, "\u03c6"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v1, 0x4005bf0a8b145769L    # Math.E

    .line 40
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v2, "e"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method


# virtual methods
.method public clearVariables()Lnet/objecthunter/exp4j/Expression;
    .locals 1

    .line 88
    iget-object v0, p0, Lnet/objecthunter/exp4j/Expression;->variables:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-object p0
.end method

.method public evaluate()D
    .locals 13

    .line 169
    new-instance v0, Lnet/objecthunter/exp4j/ArrayStack;

    invoke-direct {v0}, Lnet/objecthunter/exp4j/ArrayStack;-><init>()V

    .line 170
    iget-object v1, p0, Lnet/objecthunter/exp4j/Expression;->tokens:[Lnet/objecthunter/exp4j/tokenizer/Token;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v2, :cond_9

    aget-object v6, v1, v4

    .line 171
    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v7

    if-ne v7, v5, :cond_0

    .line 172
    check-cast v6, Lnet/objecthunter/exp4j/tokenizer/NumberToken;

    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/NumberToken;->getValue()D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lnet/objecthunter/exp4j/ArrayStack;->push(D)V

    goto/16 :goto_2

    .line 173
    :cond_0
    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v7

    const/4 v8, 0x6

    if-ne v7, v8, :cond_2

    .line 174
    check-cast v6, Lnet/objecthunter/exp4j/tokenizer/VariableToken;

    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/VariableToken;->getName()Ljava/lang/String;

    move-result-object v5

    .line 175
    iget-object v6, p0, Lnet/objecthunter/exp4j/Expression;->variables:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Double;

    if-eqz v6, :cond_1

    .line 179
    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lnet/objecthunter/exp4j/ArrayStack;->push(D)V

    goto/16 :goto_2

    .line 177
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No value has been set for the setVariable \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 180
    :cond_2
    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v7

    const/4 v8, 0x2

    if-ne v7, v8, :cond_5

    .line 181
    check-cast v6, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;

    .line 182
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/ArrayStack;->size()I

    move-result v7

    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v9

    invoke-virtual {v9}, Lnet/objecthunter/exp4j/operator/Operator;->getNumOperands()I

    move-result v9

    if-lt v7, v9, :cond_4

    .line 185
    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v7

    invoke-virtual {v7}, Lnet/objecthunter/exp4j/operator/Operator;->getNumOperands()I

    move-result v7

    if-ne v7, v8, :cond_3

    .line 187
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/ArrayStack;->pop()D

    move-result-wide v9

    .line 188
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/ArrayStack;->pop()D

    move-result-wide v11

    .line 189
    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v6

    new-array v7, v8, [D

    aput-wide v11, v7, v3

    aput-wide v9, v7, v5

    invoke-virtual {v6, v7}, Lnet/objecthunter/exp4j/operator/Operator;->apply([D)D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lnet/objecthunter/exp4j/ArrayStack;->push(D)V

    goto/16 :goto_2

    .line 190
    :cond_3
    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v7

    invoke-virtual {v7}, Lnet/objecthunter/exp4j/operator/Operator;->getNumOperands()I

    move-result v7

    if-ne v7, v5, :cond_8

    .line 192
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/ArrayStack;->pop()D

    move-result-wide v7

    .line 193
    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v6

    new-array v5, v5, [D

    aput-wide v7, v5, v3

    invoke-virtual {v6, v5}, Lnet/objecthunter/exp4j/operator/Operator;->apply([D)D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lnet/objecthunter/exp4j/ArrayStack;->push(D)V

    goto :goto_2

    .line 183
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid number of operands available for \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v2

    invoke-virtual {v2}, Lnet/objecthunter/exp4j/operator/Operator;->getSymbol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' operator"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 195
    :cond_5
    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v5

    const/4 v7, 0x3

    if-ne v5, v7, :cond_8

    .line 196
    check-cast v6, Lnet/objecthunter/exp4j/tokenizer/FunctionToken;

    .line 197
    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/FunctionToken;->getFunction()Lnet/objecthunter/exp4j/function/Function;

    move-result-object v5

    invoke-virtual {v5}, Lnet/objecthunter/exp4j/function/Function;->getNumArguments()I

    move-result v5

    .line 198
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/ArrayStack;->size()I

    move-result v7

    if-lt v7, v5, :cond_7

    .line 202
    new-array v7, v5, [D

    add-int/lit8 v5, v5, -0x1

    :goto_1
    if-ltz v5, :cond_6

    .line 204
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/ArrayStack;->pop()D

    move-result-wide v8

    aput-wide v8, v7, v5

    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    .line 206
    :cond_6
    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/FunctionToken;->getFunction()Lnet/objecthunter/exp4j/function/Function;

    move-result-object v5

    invoke-virtual {v5, v7}, Lnet/objecthunter/exp4j/function/Function;->apply([D)D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Lnet/objecthunter/exp4j/ArrayStack;->push(D)V

    goto :goto_2

    .line 199
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid number of arguments available for \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lnet/objecthunter/exp4j/tokenizer/FunctionToken;->getFunction()Lnet/objecthunter/exp4j/function/Function;

    move-result-object v2

    invoke-virtual {v2}, Lnet/objecthunter/exp4j/function/Function;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' function"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 209
    :cond_9
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/ArrayStack;->size()I

    move-result v1

    if-gt v1, v5, :cond_a

    .line 212
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/ArrayStack;->pop()D

    move-result-wide v0

    return-wide v0

    .line 210
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid number of items on the output queue. Might be caused by an invalid number of arguments for a function."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public evaluateAsync(Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/Future;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ExecutorService;",
            ")",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 165
    new-instance v0, Lnet/objecthunter/exp4j/Expression$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/objecthunter/exp4j/Expression$$ExternalSyntheticLambda0;-><init>(Lnet/objecthunter/exp4j/Expression;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    return-object p1
.end method

.method public getVariableNames()Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 93
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 94
    iget-object v1, p0, Lnet/objecthunter/exp4j/Expression;->tokens:[Lnet/objecthunter/exp4j/tokenizer/Token;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 95
    invoke-virtual {v4}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v5

    const/4 v6, 0x6

    if-ne v5, v6, :cond_0

    .line 96
    check-cast v4, Lnet/objecthunter/exp4j/tokenizer/VariableToken;

    invoke-virtual {v4}, Lnet/objecthunter/exp4j/tokenizer/VariableToken;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public setVariable(Ljava/lang/String;D)Lnet/objecthunter/exp4j/Expression;
    .locals 1

    .line 69
    invoke-direct {p0, p1}, Lnet/objecthunter/exp4j/Expression;->checkVariableName(Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Lnet/objecthunter/exp4j/Expression;->variables:Ljava/util/Map;

    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setVariables(Ljava/util/Map;)Lnet/objecthunter/exp4j/Expression;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)",
            "Lnet/objecthunter/exp4j/Expression;"
        }
    .end annotation

    .line 81
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 82
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-virtual {p0, v1, v2, v3}, Lnet/objecthunter/exp4j/Expression;->setVariable(Ljava/lang/String;D)Lnet/objecthunter/exp4j/Expression;

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public validate()Lnet/objecthunter/exp4j/ValidationResult;
    .locals 1

    const/4 v0, 0x1

    .line 161
    invoke-virtual {p0, v0}, Lnet/objecthunter/exp4j/Expression;->validate(Z)Lnet/objecthunter/exp4j/ValidationResult;

    move-result-object v0

    return-object v0
.end method

.method public validate(Z)Lnet/objecthunter/exp4j/ValidationResult;
    .locals 11

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x6

    if-eqz p1, :cond_1

    .line 105
    iget-object p1, p0, Lnet/objecthunter/exp4j/Expression;->tokens:[Lnet/objecthunter/exp4j/tokenizer/Token;

    array-length v3, p1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, p1, v4

    .line 106
    invoke-virtual {v5}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v6

    if-ne v6, v2, :cond_0

    .line 107
    check-cast v5, Lnet/objecthunter/exp4j/tokenizer/VariableToken;

    invoke-virtual {v5}, Lnet/objecthunter/exp4j/tokenizer/VariableToken;->getName()Ljava/lang/String;

    move-result-object v5

    .line 108
    iget-object v6, p0, Lnet/objecthunter/exp4j/Expression;->variables:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 109
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "The setVariable \'"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\' has not been set"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 122
    :cond_1
    iget-object p1, p0, Lnet/objecthunter/exp4j/Expression;->tokens:[Lnet/objecthunter/exp4j/tokenizer/Token;

    array-length v3, p1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    const/4 v6, 0x1

    if-ge v4, v3, :cond_9

    aget-object v7, p1, v4

    .line 123
    invoke-virtual {v7}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v8

    if-eq v8, v6, :cond_6

    const/4 v9, 0x2

    if-eq v8, v9, :cond_5

    const/4 v9, 0x3

    if-eq v8, v9, :cond_2

    if-eq v8, v2, :cond_6

    goto :goto_3

    .line 129
    :cond_2
    check-cast v7, Lnet/objecthunter/exp4j/tokenizer/FunctionToken;

    invoke-virtual {v7}, Lnet/objecthunter/exp4j/tokenizer/FunctionToken;->getFunction()Lnet/objecthunter/exp4j/function/Function;

    move-result-object v7

    .line 130
    invoke-virtual {v7}, Lnet/objecthunter/exp4j/function/Function;->getNumArguments()I

    move-result v8

    if-le v8, v5, :cond_3

    .line 132
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Not enough arguments for \'"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Lnet/objecthunter/exp4j/function/Function;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\'"

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    if-le v8, v6, :cond_4

    add-int/lit8 v8, v8, -0x1

    sub-int/2addr v5, v8

    goto :goto_3

    :cond_4
    if-nez v8, :cond_7

    goto :goto_2

    .line 142
    :cond_5
    check-cast v7, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;

    invoke-virtual {v7}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v7

    .line 143
    invoke-virtual {v7}, Lnet/objecthunter/exp4j/operator/Operator;->getNumOperands()I

    move-result v7

    if-ne v7, v9, :cond_7

    add-int/lit8 v5, v5, -0x1

    goto :goto_3

    :cond_6
    :goto_2
    add-int/lit8 v5, v5, 0x1

    :cond_7
    :goto_3
    if-ge v5, v6, :cond_8

    .line 149
    const-string p1, "Too many operators"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    new-instance p1, Lnet/objecthunter/exp4j/ValidationResult;

    invoke-direct {p1, v1, v0}, Lnet/objecthunter/exp4j/ValidationResult;-><init>(ZLjava/util/List;)V

    return-object p1

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_9
    if-le v5, v6, :cond_a

    .line 154
    const-string p1, "Too many operands"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    :cond_a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_b

    sget-object p1, Lnet/objecthunter/exp4j/ValidationResult;->SUCCESS:Lnet/objecthunter/exp4j/ValidationResult;

    goto :goto_4

    :cond_b
    new-instance p1, Lnet/objecthunter/exp4j/ValidationResult;

    invoke-direct {p1, v1, v0}, Lnet/objecthunter/exp4j/ValidationResult;-><init>(ZLjava/util/List;)V

    :goto_4
    return-object p1
.end method
