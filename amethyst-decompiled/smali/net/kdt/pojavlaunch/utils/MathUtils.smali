.class public Lnet/kdt/pojavlaunch/utils/MathUtils;
.super Ljava/lang/Object;
.source "MathUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider;,
        Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dist(FFFF)F
    .locals 0

    sub-float/2addr p2, p0

    sub-float/2addr p3, p1

    float-to-double p0, p2

    float-to-double p2, p3

    .line 16
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static findNearestPositive(ILjava/util/List;Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider;)Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/util/List<",
            "TT;>;",
            "Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider<",
            "TT;>;)",
            "Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue<",
            "TT;>;"
        }
    .end annotation

    .line 31
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const v0, 0x7fffffff

    const/4 v1, 0x0

    move-object v2, v1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 32
    invoke-interface {p2, v3}, Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider;->getValue(Ljava/lang/Object;)I

    move-result v4

    if-ge v4, p0, :cond_0

    goto :goto_0

    :cond_0
    sub-int/2addr v4, p0

    if-nez v4, :cond_1

    .line 36
    new-instance p0, Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;

    const/4 p1, 0x0

    invoke-direct {p0, v3, p1}, Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;-><init>(Ljava/lang/Object;I)V

    return-object p0

    :cond_1
    if-lt v4, v0, :cond_2

    goto :goto_0

    :cond_2
    move-object v2, v3

    move v0, v4

    goto :goto_0

    :cond_3
    if-nez v2, :cond_4

    return-object v1

    .line 43
    :cond_4
    new-instance p0, Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;

    invoke-direct {p0, v2, v0}, Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;-><init>(Ljava/lang/Object;I)V

    return-object p0
.end method

.method public static map(FFFFF)F
    .locals 0

    sub-float/2addr p0, p1

    sub-float/2addr p4, p3

    mul-float p0, p0, p4

    sub-float/2addr p2, p1

    div-float/2addr p0, p2

    add-float/2addr p0, p3

    return p0
.end method

.method public static objectMin(Ljava/lang/Object;Ljava/lang/Object;Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;",
            "Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider<",
            "TT;>;)TT;"
        }
    .end annotation

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    if-nez p1, :cond_1

    return-object p0

    .line 71
    :cond_1
    invoke-interface {p2, p0}, Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider;->getValue(Ljava/lang/Object;)I

    move-result v0

    .line 72
    invoke-interface {p2, p1}, Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider;->getValue(Ljava/lang/Object;)I

    move-result p2

    if-gt v0, p2, :cond_2

    return-object p0

    :cond_2
    return-object p1
.end method
