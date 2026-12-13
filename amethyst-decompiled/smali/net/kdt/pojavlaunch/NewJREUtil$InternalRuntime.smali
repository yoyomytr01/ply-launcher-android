.class final enum Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;
.super Ljava/lang/Enum;
.source "NewJREUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/NewJREUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "InternalRuntime"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

.field public static final enum JRE_17:Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

.field public static final enum JRE_21:Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

.field public static final enum JRE_25:Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;


# instance fields
.field public final majorVersion:I

.field public final name:Ljava/lang/String;

.field public final path:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;
    .locals 3

    const/4 v0, 0x3

    .line 207
    new-array v0, v0, [Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    sget-object v1, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->JRE_17:Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->JRE_21:Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->JRE_25:Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 208
    new-instance v6, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    const-string v4, "Internal-17"

    const-string v5, "components/jre-new"

    const-string v1, "JRE_17"

    const/4 v2, 0x0

    const/16 v3, 0x11

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->JRE_17:Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    .line 209
    new-instance v0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    const-string v11, "Internal-21"

    const-string v12, "components/jre-21"

    const-string v8, "JRE_21"

    const/4 v9, 0x1

    const/16 v10, 0x15

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->JRE_21:Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    .line 210
    new-instance v0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    const-string v5, "Internal-25"

    const-string v6, "components/jre-25"

    const-string v2, "JRE_25"

    const/4 v3, 0x2

    const/16 v4, 0x19

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->JRE_25:Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    .line 207
    invoke-static {}, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->$values()[Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->$VALUES:[Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 214
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 215
    iput p3, p0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->majorVersion:I

    .line 216
    iput-object p4, p0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->name:Ljava/lang/String;

    .line 217
    iput-object p5, p0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->path:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 207
    const-class v0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    return-object p0
.end method

.method public static values()[Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;
    .locals 1

    .line 207
    sget-object v0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->$VALUES:[Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    invoke-virtual {v0}, [Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    return-object v0
.end method
