.class public Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;
.super Ljava/lang/Object;
.source "ControlDrawerData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;
    }
.end annotation


# instance fields
.field public final buttonProperties:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlData;",
            ">;"
        }
    .end annotation
.end field

.field public orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

.field public final properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;-><init>(Ljava/util/ArrayList;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlData;",
            ">;)V"
        }
    .end annotation

    .line 60
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v1, 0x0

    new-array v1, v1, [I

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v4, v4

    div-float/2addr v4, v3

    const-string v3, "Drawer"

    invoke-direct {v0, v3, v1, v2, v4}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;[IFF)V

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;-><init>(Ljava/util/ArrayList;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlData;",
            ">;",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlData;",
            ")V"
        }
    .end annotation

    .line 64
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->LEFT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    invoke-direct {p0, p1, p2, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;-><init>(Ljava/util/ArrayList;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlData;",
            ">;",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlData;",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;",
            ")V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    .line 70
    iput-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    .line 71
    iput-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    return-void
.end method

.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)V
    .locals 4

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    .line 76
    iget-object v0, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    .line 77
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    new-instance v3, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-direct {v3, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 79
    :cond_0
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-object v1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    .line 80
    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    return-void
.end method

.method public static getOrientations()[Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;
    .locals 3

    const/4 v0, 0x5

    .line 30
    new-array v0, v0, [Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const/4 v1, 0x0

    sget-object v2, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->DOWN:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->LEFT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->UP:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->RIGHT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static intToOrientation(I)Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;
    .locals 1

    if-eqz p0, :cond_4

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 50
    :cond_0
    sget-object p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    return-object p0

    .line 49
    :cond_1
    sget-object p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->RIGHT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    return-object p0

    .line 48
    :cond_2
    sget-object p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->UP:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    return-object p0

    .line 47
    :cond_3
    sget-object p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->LEFT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    return-object p0

    .line 46
    :cond_4
    sget-object p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->DOWN:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    return-object p0
.end method

.method public static orientationToInt(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;)I
    .locals 1

    .line 34
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->ordinal()I

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
