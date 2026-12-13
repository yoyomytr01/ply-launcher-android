.class final Lnet/objecthunter/exp4j/function/Functions$28;
.super Lnet/objecthunter/exp4j/function/Function;
.source "Functions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/objecthunter/exp4j/function/Functions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 243
    invoke-direct {p0, p1}, Lnet/objecthunter/exp4j/function/Function;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public varargs apply([D)D
    .locals 5

    const/4 v0, 0x0

    .line 246
    aget-wide v1, p1, v0

    invoke-static {v1, v2}, Ljava/lang/Math;->cosh(D)D

    move-result-wide v1

    aget-wide v3, p1, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->sinh(D)D

    move-result-wide v3

    div-double/2addr v1, v3

    return-wide v1
.end method
