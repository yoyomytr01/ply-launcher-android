.class public final Lnet/objecthunter/exp4j/tokenizer/NumberToken;
.super Lnet/objecthunter/exp4j/tokenizer/Token;
.source "NumberToken.java"


# instance fields
.field private final value:D


# direct methods
.method public constructor <init>(D)V
    .locals 1

    const/4 v0, 0x1

    .line 30
    invoke-direct {p0, v0}, Lnet/objecthunter/exp4j/tokenizer/Token;-><init>(I)V

    .line 31
    iput-wide p1, p0, Lnet/objecthunter/exp4j/tokenizer/NumberToken;->value:D

    return-void
.end method

.method constructor <init>([CII)V
    .locals 0

    .line 35
    invoke-static {p1, p2, p3}, Ljava/lang/String;->valueOf([CII)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lnet/objecthunter/exp4j/tokenizer/NumberToken;-><init>(D)V

    return-void
.end method


# virtual methods
.method public getValue()D
    .locals 2

    .line 44
    iget-wide v0, p0, Lnet/objecthunter/exp4j/tokenizer/NumberToken;->value:D

    return-wide v0
.end method
