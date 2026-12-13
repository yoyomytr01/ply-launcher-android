.class public final synthetic Lnet/kdt/pojavlaunch/NewJREUtil$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getValue(Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/NewJREUtil;->lambda$installNewJreIfNeeded$2(Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;)I

    move-result p1

    return p1
.end method
