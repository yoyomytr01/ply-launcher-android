.class public abstract Lnet/objecthunter/exp4j/function/Function;
.super Ljava/lang/Object;
.source "Function.java"


# instance fields
.field private final name:Ljava/lang/String;

.field protected final numArguments:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 53
    invoke-direct {p0, p1, v0}, Lnet/objecthunter/exp4j/function/Function;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p2, :cond_1

    .line 39
    invoke-static {p1}, Lnet/objecthunter/exp4j/function/Function;->isValidFunctionName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    iput-object p1, p0, Lnet/objecthunter/exp4j/function/Function;->name:Ljava/lang/String;

    .line 43
    iput p2, p0, Lnet/objecthunter/exp4j/function/Function;->numArguments:I

    return-void

    .line 40
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The function name \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' is invalid"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 36
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The number of function arguments can not be less than 0 for \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static getAllowedFunctionCharacters()[C
    .locals 5

    const/16 v0, 0x35

    .line 90
    new-array v0, v0, [C

    const/4 v1, 0x0

    const/16 v2, 0x41

    :goto_0
    const/16 v3, 0x5b

    if-ge v2, v3, :cond_0

    add-int/lit8 v3, v1, 0x1

    int-to-char v4, v2

    .line 93
    aput-char v4, v0, v1

    add-int/lit8 v2, v2, 0x1

    move v1, v3

    goto :goto_0

    :cond_0
    const/16 v2, 0x61

    :goto_1
    const/16 v3, 0x7b

    if-ge v2, v3, :cond_1

    add-int/lit8 v3, v1, 0x1

    int-to-char v4, v2

    .line 96
    aput-char v4, v0, v1

    add-int/lit8 v2, v2, 0x1

    move v1, v3

    goto :goto_1

    :cond_1
    const/16 v2, 0x5f

    .line 98
    aput-char v2, v0, v1

    return-object v0
.end method

.method public static isValidFunctionName(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 107
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    .line 114
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 115
    invoke-static {v3}, Ljava/lang/Character;->isLetter(C)Z

    move-result v4

    if-nez v4, :cond_4

    const/16 v4, 0x5f

    if-ne v3, v4, :cond_2

    goto :goto_1

    .line 117
    :cond_2
    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_3

    if-lez v2, :cond_3

    goto :goto_1

    :cond_3
    return v0

    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public varargs abstract apply([D)D
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lnet/objecthunter/exp4j/function/Function;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNumArguments()I
    .locals 1

    .line 71
    iget v0, p0, Lnet/objecthunter/exp4j/function/Function;->numArguments:I

    return v0
.end method
