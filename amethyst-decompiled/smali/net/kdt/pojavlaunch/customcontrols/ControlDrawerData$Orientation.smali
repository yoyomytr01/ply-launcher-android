.class public final enum Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;
.super Ljava/lang/Enum;
.source "ControlDrawerData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Orientation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

.field public static final enum DOWN:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

.field public static final enum FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

.field public static final enum LEFT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

.field public static final enum RIGHT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

.field public static final enum UP:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;


# direct methods
.method private static synthetic $values()[Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;
    .locals 3

    const/4 v0, 0x5

    .line 20
    new-array v0, v0, [Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->DOWN:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->LEFT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->UP:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->RIGHT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 22
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const-string v1, "DOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->DOWN:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    .line 23
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const-string v1, "LEFT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->LEFT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    .line 24
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const-string v1, "UP"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->UP:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    .line 25
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const-string v1, "RIGHT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->RIGHT:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    .line 26
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    const-string v1, "FREE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    .line 20
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->$values()[Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->$VALUES:[Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 20
    const-class v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    return-object p0
.end method

.method public static values()[Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;
    .locals 1

    .line 20
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->$VALUES:[Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    invoke-virtual {v0}, [Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    return-object v0
.end method
