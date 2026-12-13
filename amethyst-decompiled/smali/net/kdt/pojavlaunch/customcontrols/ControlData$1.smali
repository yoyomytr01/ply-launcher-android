.class Lnet/kdt/pojavlaunch/customcontrols/ControlData$1;
.super Lnet/objecthunter/exp4j/function/Function;
.source "ControlData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/customcontrols/ControlData;->buildExpressionBuilder()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 215
    invoke-direct {p0, p1, p2}, Lnet/objecthunter/exp4j/function/Function;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public varargs apply([D)D
    .locals 2

    const/4 v0, 0x0

    .line 218
    aget-wide v0, p1, v0

    double-to-float p1, v0

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result p1

    float-to-double v0, p1

    return-wide v0
.end method
