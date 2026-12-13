.class Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;
.super Ljava/lang/IllegalArgumentException;
.source "UnknownFunctionOrVariableException.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final expression:Ljava/lang/String;

.field private final message:Ljava/lang/String;

.field private final position:I

.field private final token:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    .line 21
    iput-object p1, p0, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;->expression:Ljava/lang/String;

    .line 22
    invoke-static {p1, p2, p3}, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;->token(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;->token:Ljava/lang/String;

    .line 23
    iput p2, p0, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;->position:I

    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown function or variable \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\' at pos "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " in expression \'"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;->message:Ljava/lang/String;

    return-void
.end method

.method private static token(Ljava/lang/String;II)Ljava/lang/String;
    .locals 1

    .line 29
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    if-ge v0, p2, :cond_0

    goto :goto_0

    :cond_0
    move v0, p2

    .line 36
    :goto_0
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getExpression()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;->expression:Ljava/lang/String;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()I
    .locals 1

    .line 62
    iget v0, p0, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;->position:I

    return v0
.end method

.method public getToken()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/UnknownFunctionOrVariableException;->token:Ljava/lang/String;

    return-object v0
.end method
