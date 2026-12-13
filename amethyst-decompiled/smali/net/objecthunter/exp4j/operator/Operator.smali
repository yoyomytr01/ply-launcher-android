.class public abstract Lnet/objecthunter/exp4j/operator/Operator;
.super Ljava/lang/Object;
.source "Operator.java"


# static fields
.field public static final ALLOWED_OPERATOR_CHARS:[C

.field public static final PRECEDENCE_ADDITION:I = 0x1f4

.field public static final PRECEDENCE_DIVISION:I = 0x3e8

.field public static final PRECEDENCE_MODULO:I = 0x3e8

.field public static final PRECEDENCE_MULTIPLICATION:I = 0x3e8

.field public static final PRECEDENCE_POWER:I = 0x2710

.field public static final PRECEDENCE_SUBTRACTION:I = 0x1f4

.field public static final PRECEDENCE_UNARY_MINUS:I = 0x1388

.field public static final PRECEDENCE_UNARY_PLUS:I = 0x1388


# instance fields
.field private final leftAssociative:Z

.field private final numOperands:I

.field private final precedence:I

.field private final symbol:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x17

    .line 58
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lnet/objecthunter/exp4j/operator/Operator;->ALLOWED_OPERATOR_CHARS:[C

    return-void

    :array_0
    .array-data 2
        0x2bs
        0x2ds
        0x2as
        0x2fs
        0x25s
        0x5es
        0x21s
        0x23s
        0xa7s
        0x24s
        0x26s
        0x3bs
        0x3as
        0x7es
        0x3cs
        0x3es
        0x7cs
        0x3ds
        0xf7s
        0x221as
        0x221bs
        0x2308s
        0x230as
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;IZI)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput p2, p0, Lnet/objecthunter/exp4j/operator/Operator;->numOperands:I

    .line 78
    iput-boolean p3, p0, Lnet/objecthunter/exp4j/operator/Operator;->leftAssociative:Z

    .line 79
    iput-object p1, p0, Lnet/objecthunter/exp4j/operator/Operator;->symbol:Ljava/lang/String;

    .line 80
    iput p4, p0, Lnet/objecthunter/exp4j/operator/Operator;->precedence:I

    return-void
.end method

.method public static isAllowedOperatorChar(C)Z
    .locals 5

    .line 90
    sget-object v0, Lnet/objecthunter/exp4j/operator/Operator;->ALLOWED_OPERATOR_CHARS:[C

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-char v4, v0, v3

    if-ne p0, v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method


# virtual methods
.method public varargs abstract apply([D)D
.end method

.method public getNumOperands()I
    .locals 1

    .line 139
    iget v0, p0, Lnet/objecthunter/exp4j/operator/Operator;->numOperands:I

    return v0
.end method

.method public getPrecedence()I
    .locals 1

    .line 113
    iget v0, p0, Lnet/objecthunter/exp4j/operator/Operator;->precedence:I

    return v0
.end method

.method public getSymbol()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lnet/objecthunter/exp4j/operator/Operator;->symbol:Ljava/lang/String;

    return-object v0
.end method

.method public isLeftAssociative()Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lnet/objecthunter/exp4j/operator/Operator;->leftAssociative:Z

    return v0
.end method
