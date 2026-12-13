.class public abstract Lnet/objecthunter/exp4j/operator/Operators;
.super Ljava/lang/Object;
.source "Operators.java"


# static fields
.field private static final BUILT_IN_OPERATORS:[Lnet/objecthunter/exp4j/operator/Operator;

.field private static final INDEX_ADDITION:I = 0x0

.field private static final INDEX_DIVISION:I = 0x3

.field private static final INDEX_MODULO:I = 0x5

.field private static final INDEX_MULTIPLICATION:I = 0x2

.field private static final INDEX_POWER:I = 0x4

.field private static final INDEX_SUBTRACTION:I = 0x1

.field private static final INDEX_UNARY_MINUS:I = 0x6

.field private static final INDEX_UNARY_PLUS:I = 0x7


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/16 v0, 0x8

    .line 28
    new-array v0, v0, [Lnet/objecthunter/exp4j/operator/Operator;

    sput-object v0, Lnet/objecthunter/exp4j/operator/Operators;->BUILT_IN_OPERATORS:[Lnet/objecthunter/exp4j/operator/Operator;

    .line 31
    new-instance v1, Lnet/objecthunter/exp4j/operator/Operators$1;

    const-string v2, "+"

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/16 v5, 0x1f4

    invoke-direct {v1, v2, v3, v4, v5}, Lnet/objecthunter/exp4j/operator/Operators$1;-><init>(Ljava/lang/String;IZI)V

    const/4 v6, 0x0

    aput-object v1, v0, v6

    .line 37
    new-instance v1, Lnet/objecthunter/exp4j/operator/Operators$2;

    const-string v7, "-"

    invoke-direct {v1, v7, v3, v4, v5}, Lnet/objecthunter/exp4j/operator/Operators$2;-><init>(Ljava/lang/String;IZI)V

    aput-object v1, v0, v4

    .line 43
    new-instance v1, Lnet/objecthunter/exp4j/operator/Operators$3;

    const/16 v5, 0x1388

    invoke-direct {v1, v7, v4, v6, v5}, Lnet/objecthunter/exp4j/operator/Operators$3;-><init>(Ljava/lang/String;IZI)V

    const/4 v7, 0x6

    aput-object v1, v0, v7

    .line 49
    new-instance v1, Lnet/objecthunter/exp4j/operator/Operators$4;

    invoke-direct {v1, v2, v4, v6, v5}, Lnet/objecthunter/exp4j/operator/Operators$4;-><init>(Ljava/lang/String;IZI)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 55
    new-instance v1, Lnet/objecthunter/exp4j/operator/Operators$5;

    const-string v2, "*"

    const/16 v5, 0x3e8

    invoke-direct {v1, v2, v3, v4, v5}, Lnet/objecthunter/exp4j/operator/Operators$5;-><init>(Ljava/lang/String;IZI)V

    aput-object v1, v0, v3

    .line 61
    new-instance v1, Lnet/objecthunter/exp4j/operator/Operators$6;

    const-string v2, "/"

    invoke-direct {v1, v2, v3, v4, v5}, Lnet/objecthunter/exp4j/operator/Operators$6;-><init>(Ljava/lang/String;IZI)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 70
    new-instance v1, Lnet/objecthunter/exp4j/operator/Operators$7;

    const-string v2, "^"

    const/16 v7, 0x2710

    invoke-direct {v1, v2, v3, v6, v7}, Lnet/objecthunter/exp4j/operator/Operators$7;-><init>(Ljava/lang/String;IZI)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 76
    new-instance v1, Lnet/objecthunter/exp4j/operator/Operators$8;

    const-string v2, "%"

    invoke-direct {v1, v2, v3, v4, v5}, Lnet/objecthunter/exp4j/operator/Operators$8;-><init>(Ljava/lang/String;IZI)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBuiltinOperator(CI)Lnet/objecthunter/exp4j/operator/Operator;
    .locals 2

    const/16 v0, 0x25

    if-eq p0, v0, :cond_7

    const/16 v0, 0x2d

    const/4 v1, 0x1

    if-eq p0, v0, :cond_5

    const/16 v0, 0x2f

    if-eq p0, v0, :cond_4

    const/16 v0, 0x5e

    if-eq p0, v0, :cond_3

    const/16 v0, 0xf7

    if-eq p0, v0, :cond_4

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_2

    const/16 v0, 0x2b

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-eq p1, v1, :cond_1

    .line 91
    sget-object p0, Lnet/objecthunter/exp4j/operator/Operators;->BUILT_IN_OPERATORS:[Lnet/objecthunter/exp4j/operator/Operator;

    const/4 p1, 0x0

    aget-object p0, p0, p1

    return-object p0

    .line 94
    :cond_1
    sget-object p0, Lnet/objecthunter/exp4j/operator/Operators;->BUILT_IN_OPERATORS:[Lnet/objecthunter/exp4j/operator/Operator;

    const/4 p1, 0x7

    aget-object p0, p0, p1

    return-object p0

    .line 102
    :cond_2
    sget-object p0, Lnet/objecthunter/exp4j/operator/Operators;->BUILT_IN_OPERATORS:[Lnet/objecthunter/exp4j/operator/Operator;

    const/4 p1, 0x2

    aget-object p0, p0, p1

    return-object p0

    .line 107
    :cond_3
    sget-object p0, Lnet/objecthunter/exp4j/operator/Operators;->BUILT_IN_OPERATORS:[Lnet/objecthunter/exp4j/operator/Operator;

    const/4 p1, 0x4

    aget-object p0, p0, p1

    return-object p0

    .line 105
    :cond_4
    sget-object p0, Lnet/objecthunter/exp4j/operator/Operators;->BUILT_IN_OPERATORS:[Lnet/objecthunter/exp4j/operator/Operator;

    const/4 p1, 0x3

    aget-object p0, p0, p1

    return-object p0

    :cond_5
    if-eq p1, v1, :cond_6

    .line 97
    sget-object p0, Lnet/objecthunter/exp4j/operator/Operators;->BUILT_IN_OPERATORS:[Lnet/objecthunter/exp4j/operator/Operator;

    aget-object p0, p0, v1

    return-object p0

    .line 100
    :cond_6
    sget-object p0, Lnet/objecthunter/exp4j/operator/Operators;->BUILT_IN_OPERATORS:[Lnet/objecthunter/exp4j/operator/Operator;

    const/4 p1, 0x6

    aget-object p0, p0, p1

    return-object p0

    .line 109
    :cond_7
    sget-object p0, Lnet/objecthunter/exp4j/operator/Operators;->BUILT_IN_OPERATORS:[Lnet/objecthunter/exp4j/operator/Operator;

    const/4 p1, 0x5

    aget-object p0, p0, p1

    return-object p0
.end method
