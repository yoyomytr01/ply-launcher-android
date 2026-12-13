.class public Lnet/objecthunter/exp4j/tokenizer/Tokenizer;
.super Ljava/lang/Object;
.source "Tokenizer.java"


# instance fields
.field private final expression:[C

.field private final expressionLength:I

.field private final implicitMultiplication:Z

.field private lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

.field private pos:I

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
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;)V
    .locals 1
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
            ">;)V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    .line 57
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    iput-object p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    .line 58
    array-length p1, p1

    iput p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expressionLength:I

    .line 59
    iput-object p2, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->userFunctions:Ljava/util/Map;

    .line 60
    iput-object p3, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->userOperators:Ljava/util/Map;

    .line 61
    iput-object p4, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->variableNames:Ljava/util/Set;

    const/4 p1, 0x1

    .line 62
    iput-boolean p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->implicitMultiplication:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;Z)V
    .locals 1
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
            ">;Z)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    .line 47
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    iput-object p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    .line 48
    array-length p1, p1

    iput p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expressionLength:I

    .line 49
    iput-object p2, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->userFunctions:Ljava/util/Map;

    .line 50
    iput-object p3, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->userOperators:Ljava/util/Map;

    .line 51
    iput-object p4, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->variableNames:Ljava/util/Set;

    .line 52
    iput-boolean p5, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->implicitMultiplication:Z

    return-void
.end method

.method private getFunction(Ljava/lang/String;)Lnet/objecthunter/exp4j/function/Function;
    .locals 1

    .line 186
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->userFunctions:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 187
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/objecthunter/exp4j/function/Function;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 190
    invoke-static {p1}, Lnet/objecthunter/exp4j/function/Functions;->getBuiltinFunction(Ljava/lang/String;)Lnet/objecthunter/exp4j/function/Function;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method private getOperator(Ljava/lang/String;)Lnet/objecthunter/exp4j/operator/Operator;
    .locals 4

    .line 223
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->userOperators:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 224
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/objecthunter/exp4j/operator/Operator;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_5

    .line 226
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_5

    .line 228
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    if-nez v0, :cond_1

    goto :goto_1

    .line 231
    :cond_1
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_4

    const/4 v1, 0x7

    if-ne v0, v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 235
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    check-cast v0, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;

    invoke-virtual {v0}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->getOperator()Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v0

    .line 236
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/operator/Operator;->getNumOperands()I

    move-result v3

    if-eq v3, v1, :cond_4

    invoke-virtual {v0}, Lnet/objecthunter/exp4j/operator/Operator;->getNumOperands()I

    move-result v3

    if-ne v3, v2, :cond_3

    invoke-virtual {v0}, Lnet/objecthunter/exp4j/operator/Operator;->isLeftAssociative()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v2, 0x2

    :cond_4
    :goto_1
    const/4 v0, 0x0

    .line 242
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1, v2}, Lnet/objecthunter/exp4j/operator/Operators;->getBuiltinOperator(CI)Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v0

    :cond_5
    return-object v0
.end method

.method public static isAlphabetic(I)Z
    .locals 0

    .line 277
    invoke-static {p0}, Ljava/lang/Character;->isLetter(I)Z

    move-result p0

    return p0
.end method

.method private isArgumentSeparator(C)Z
    .locals 1

    const/16 v0, 0x2c

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isCloseParentheses(C)Z
    .locals 1

    const/16 v0, 0x29

    if-eq p1, v0, :cond_1

    const/16 v0, 0x7d

    if-eq p1, v0, :cond_1

    const/16 v0, 0x5d

    if-ne p1, v0, :cond_0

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

.method private isEndOfExpression(I)Z
    .locals 1

    .line 288
    iget v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expressionLength:I

    if-gt v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private static isNumeric(CZ)Z
    .locals 1

    .line 272
    invoke-static {p0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_1

    const/16 v0, 0x65

    if-eq p0, v0, :cond_1

    const/16 v0, 0x45

    if-eq p0, v0, :cond_1

    if-eqz p1, :cond_0

    const/16 p1, 0x2d

    if-eq p0, p1, :cond_1

    const/16 p1, 0x2b

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private isOpenParentheses(C)Z
    .locals 1

    const/16 v0, 0x28

    if-eq p1, v0, :cond_1

    const/16 v0, 0x7b

    if-eq p1, v0, :cond_1

    const/16 v0, 0x5b

    if-ne p1, v0, :cond_0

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

.method public static isVariableOrFunctionCharacter(I)Z
    .locals 1

    .line 281
    invoke-static {p0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isAlphabetic(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 282
    invoke-static {p0}, Ljava/lang/Character;->isDigit(I)Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, 0x5f

    if-eq p0, v0, :cond_1

    const/16 v0, 0x2e

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private parseArgumentSeparatorToken()Lnet/objecthunter/exp4j/tokenizer/Token;
    .locals 1

    .line 123
    iget v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    .line 124
    new-instance v0, Lnet/objecthunter/exp4j/tokenizer/ArgumentSeparatorToken;

    invoke-direct {v0}, Lnet/objecthunter/exp4j/tokenizer/ArgumentSeparatorToken;-><init>()V

    iput-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    return-object v0
.end method

.method private parseFunctionOrVariable()Lnet/objecthunter/exp4j/tokenizer/Token;
    .locals 7

    .line 151
    iget v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    .line 156
    invoke-direct {p0, v0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isEndOfExpression(I)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 157
    iget v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    add-int/2addr v1, v2

    iput v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    :cond_0
    const/4 v1, 0x0

    move v3, v0

    const/4 v4, 0x1

    const/4 v5, 0x1

    .line 160
    :goto_0
    invoke-direct {p0, v3}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isEndOfExpression(I)Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    aget-char v3, v6, v3

    .line 161
    invoke-static {v3}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isVariableOrFunctionCharacter(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 162
    new-instance v3, Ljava/lang/String;

    iget-object v6, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    invoke-direct {v3, v6, v0, v5}, Ljava/lang/String;-><init>([CII)V

    .line 163
    iget-object v6, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->variableNames:Ljava/util/Set;

    if-eqz v6, :cond_1

    invoke-interface {v6, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 165
    new-instance v1, Lnet/objecthunter/exp4j/tokenizer/VariableToken;

    invoke-direct {v1, v3}, Lnet/objecthunter/exp4j/tokenizer/VariableToken;-><init>(Ljava/lang/String;)V

    goto :goto_1

    .line 167
    :cond_1
    invoke-direct {p0, v3}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->getFunction(Ljava/lang/String;)Lnet/objecthunter/exp4j/function/Function;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 170
    new-instance v1, Lnet/objecthunter/exp4j/tokenizer/FunctionToken;

    invoke-direct {v1, v3}, Lnet/objecthunter/exp4j/tokenizer/FunctionToken;-><init>(Lnet/objecthunter/exp4j/function/Function;)V

    :goto_1
    move v4, v5

    :cond_2
    add-int/lit8 v5, v5, 0x1

    add-int v3, v0, v5

    sub-int/2addr v3, v2

    goto :goto_0

    :cond_3
    if-eqz v1, :cond_4

    .line 179
    iget v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    add-int/2addr v0, v4

    iput v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    .line 180
    iput-object v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    return-object v1

    .line 177
    :cond_4
    new-instance v0, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;

    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([C)V

    iget v2, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    invoke-direct {v0, v1, v2, v5}, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;-><init>(Ljava/lang/String;II)V

    throw v0
.end method

.method private parseNumberToken(C)Lnet/objecthunter/exp4j/tokenizer/Token;
    .locals 8

    .line 248
    iget v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    add-int/lit8 v1, v0, 0x1

    .line 250
    iput v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    add-int/lit8 v1, v0, 0x1

    .line 251
    invoke-direct {p0, v1}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isEndOfExpression(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 252
    new-instance v0, Lnet/objecthunter/exp4j/tokenizer/NumberToken;

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lnet/objecthunter/exp4j/tokenizer/NumberToken;-><init>(D)V

    iput-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    return-object v0

    :cond_0
    const/4 p1, 0x1

    const/4 v1, 0x1

    :goto_0
    add-int v2, v0, v1

    .line 255
    invoke-direct {p0, v2}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isEndOfExpression(I)Z

    move-result v3

    const/16 v4, 0x45

    const/16 v5, 0x65

    if-nez v3, :cond_3

    iget-object v3, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    aget-char v6, v3, v2

    add-int/lit8 v7, v2, -0x1

    aget-char v3, v3, v7

    if-eq v3, v5, :cond_2

    if-ne v3, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v3, 0x1

    .line 256
    :goto_2
    invoke-static {v6, v3}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isNumeric(CZ)Z

    move-result v3

    if-eqz v3, :cond_3

    add-int/lit8 v1, v1, 0x1

    .line 259
    iget v2, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    add-int/2addr v2, p1

    iput v2, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    goto :goto_0

    .line 262
    :cond_3
    iget-object v3, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    sub-int/2addr v2, p1

    aget-char v2, v3, v2

    if-eq v2, v5, :cond_4

    if-ne v2, v4, :cond_5

    :cond_4
    add-int/lit8 v1, v1, -0x1

    .line 265
    iget v2, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    sub-int/2addr v2, p1

    iput v2, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    .line 267
    :cond_5
    new-instance p1, Lnet/objecthunter/exp4j/tokenizer/NumberToken;

    invoke-direct {p1, v3, v0, v1}, Lnet/objecthunter/exp4j/tokenizer/NumberToken;-><init>([CII)V

    iput-object p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    return-object p1
.end method

.method private parseOperatorToken(C)Lnet/objecthunter/exp4j/tokenizer/Token;
    .locals 5

    .line 196
    iget v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    .line 198
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 200
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 p1, 0x1

    const/4 v2, 0x1

    :goto_0
    add-int v3, v0, v2

    .line 202
    invoke-direct {p0, v3}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isEndOfExpression(I)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    aget-char v4, v4, v3

    invoke-static {v4}, Lnet/objecthunter/exp4j/operator/Operator;->isAllowedOperatorChar(C)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 203
    iget-object v4, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    add-int/lit8 v2, v2, 0x1

    aget-char v3, v4, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 206
    :cond_0
    :goto_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 207
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->getOperator(Ljava/lang/String;)Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v0

    if-nez v0, :cond_2

    .line 209
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 216
    :cond_2
    iget p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/2addr p1, v1

    iput p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    .line 217
    new-instance p1, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;

    invoke-direct {p1, v0}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;-><init>(Lnet/objecthunter/exp4j/operator/Operator;)V

    iput-object p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    return-object p1
.end method

.method private parseParentheses(Z)Lnet/objecthunter/exp4j/tokenizer/Token;
    .locals 0

    if-eqz p1, :cond_0

    .line 134
    new-instance p1, Lnet/objecthunter/exp4j/tokenizer/OpenParenthesesToken;

    invoke-direct {p1}, Lnet/objecthunter/exp4j/tokenizer/OpenParenthesesToken;-><init>()V

    iput-object p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    goto :goto_0

    .line 136
    :cond_0
    new-instance p1, Lnet/objecthunter/exp4j/tokenizer/CloseParenthesesToken;

    invoke-direct {p1}, Lnet/objecthunter/exp4j/tokenizer/CloseParenthesesToken;-><init>()V

    iput-object p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 138
    :goto_0
    iget p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    .line 139
    iget-object p1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    return-object p1
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 66
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    array-length v0, v0

    iget v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nextToken()Lnet/objecthunter/exp4j/tokenizer/Token;
    .locals 12

    .line 70
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    iget v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    aget-char v0, v0, v1

    .line 71
    :goto_0
    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 72
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->expression:[C

    iget v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    add-int/2addr v1, v2

    iput v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    aget-char v0, v0, v1

    goto :goto_0

    .line 74
    :cond_0
    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    const-string v3, "]"

    const-string v4, ") at ["

    const-string v5, "\' (Code:"

    const-string v6, "Unable to parse char \'"

    const/16 v7, 0x2a

    const/4 v8, 0x7

    const/4 v9, 0x3

    const/4 v10, 0x4

    const/4 v11, 0x2

    if-nez v1, :cond_a

    const/16 v1, 0x2e

    if-ne v0, v1, :cond_1

    goto/16 :goto_2

    .line 88
    :cond_1
    invoke-direct {p0, v0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isArgumentSeparator(C)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 89
    invoke-direct {p0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->parseArgumentSeparatorToken()Lnet/objecthunter/exp4j/tokenizer/Token;

    move-result-object v0

    return-object v0

    .line 90
    :cond_2
    invoke-direct {p0, v0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isOpenParentheses(C)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 91
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    if-eqz v0, :cond_3

    iget-boolean v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->implicitMultiplication:Z

    if-eqz v1, :cond_3

    .line 92
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v0

    if-eq v0, v11, :cond_3

    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 93
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v0

    if-eq v0, v10, :cond_3

    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 94
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v0

    if-eq v0, v9, :cond_3

    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 95
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v0

    if-eq v0, v8, :cond_3

    .line 97
    new-instance v0, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;

    invoke-static {v7, v11}, Lnet/objecthunter/exp4j/operator/Operators;->getBuiltinOperator(CI)Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;-><init>(Lnet/objecthunter/exp4j/operator/Operator;)V

    iput-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    return-object v0

    .line 100
    :cond_3
    invoke-direct {p0, v2}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->parseParentheses(Z)Lnet/objecthunter/exp4j/tokenizer/Token;

    move-result-object v0

    return-object v0

    .line 101
    :cond_4
    invoke-direct {p0, v0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isCloseParentheses(C)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v0, 0x0

    .line 102
    invoke-direct {p0, v0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->parseParentheses(Z)Lnet/objecthunter/exp4j/tokenizer/Token;

    move-result-object v0

    return-object v0

    .line 103
    :cond_5
    invoke-static {v0}, Lnet/objecthunter/exp4j/operator/Operator;->isAllowedOperatorChar(C)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 104
    invoke-direct {p0, v0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->parseOperatorToken(C)Lnet/objecthunter/exp4j/tokenizer/Token;

    move-result-object v0

    return-object v0

    .line 105
    :cond_6
    invoke-static {v0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->isAlphabetic(I)Z

    move-result v1

    if-nez v1, :cond_8

    const/16 v1, 0x5f

    if-ne v0, v1, :cond_7

    goto :goto_1

    .line 119
    :cond_7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 107
    :cond_8
    :goto_1
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    if-eqz v0, :cond_9

    iget-boolean v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->implicitMultiplication:Z

    if-eqz v1, :cond_9

    .line 108
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v0

    if-eq v0, v11, :cond_9

    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 109
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v0

    if-eq v0, v10, :cond_9

    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 110
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v0

    if-eq v0, v9, :cond_9

    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 111
    invoke-virtual {v0}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v0

    if-eq v0, v8, :cond_9

    .line 113
    new-instance v0, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;

    invoke-static {v7, v11}, Lnet/objecthunter/exp4j/operator/Operators;->getBuiltinOperator(CI)Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;-><init>(Lnet/objecthunter/exp4j/operator/Operator;)V

    iput-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    return-object v0

    .line 116
    :cond_9
    invoke-direct {p0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->parseFunctionOrVariable()Lnet/objecthunter/exp4j/tokenizer/Token;

    move-result-object v0

    return-object v0

    .line 75
    :cond_a
    :goto_2
    iget-object v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    if-eqz v1, :cond_c

    .line 76
    invoke-virtual {v1}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v1

    if-eq v1, v2, :cond_b

    .line 78
    iget-boolean v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->implicitMultiplication:Z

    if-eqz v1, :cond_c

    iget-object v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    invoke-virtual {v1}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v1

    if-eq v1, v11, :cond_c

    iget-object v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 79
    invoke-virtual {v1}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v1

    if-eq v1, v10, :cond_c

    iget-object v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 80
    invoke-virtual {v1}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v1

    if-eq v1, v9, :cond_c

    iget-object v1, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    .line 81
    invoke-virtual {v1}, Lnet/objecthunter/exp4j/tokenizer/Token;->getType()I

    move-result v1

    if-eq v1, v8, :cond_c

    .line 83
    new-instance v0, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;

    invoke-static {v7, v11}, Lnet/objecthunter/exp4j/operator/Operators;->getBuiltinOperator(CI)Lnet/objecthunter/exp4j/operator/Operator;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;-><init>(Lnet/objecthunter/exp4j/operator/Operator;)V

    iput-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->lastToken:Lnet/objecthunter/exp4j/tokenizer/Token;

    return-object v0

    .line 77
    :cond_b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->pos:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 87
    :cond_c
    invoke-direct {p0, v0}, Lnet/objecthunter/exp4j/tokenizer/Tokenizer;->parseNumberToken(C)Lnet/objecthunter/exp4j/tokenizer/Token;

    move-result-object v0

    return-object v0
.end method
