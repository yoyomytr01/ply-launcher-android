.class public Lnet/objecthunter/exp4j/tokenizer/OperatorToken;
.super Lnet/objecthunter/exp4j/tokenizer/Token;
.source "OperatorToken.java"


# instance fields
.field private final operator:Lnet/objecthunter/exp4j/operator/Operator;


# direct methods
.method public constructor <init>(Lnet/objecthunter/exp4j/operator/Operator;)V
    .locals 1

    const/4 v0, 0x2

    .line 32
    invoke-direct {p0, v0}, Lnet/objecthunter/exp4j/tokenizer/Token;-><init>(I)V

    if-eqz p1, :cond_0

    .line 36
    iput-object p1, p0, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->operator:Lnet/objecthunter/exp4j/operator/Operator;

    return-void

    .line 34
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Operator is unknown for token."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getOperator()Lnet/objecthunter/exp4j/operator/Operator;
    .locals 1

    .line 45
    iget-object v0, p0, Lnet/objecthunter/exp4j/tokenizer/OperatorToken;->operator:Lnet/objecthunter/exp4j/operator/Operator;

    return-object v0
.end method
