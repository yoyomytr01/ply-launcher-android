.class public final enum Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;
.super Ljava/lang/Enum;
.source "NewJREUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/NewJREUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ExternalRuntime"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

.field public static final enum JRE_17:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

.field public static final enum JRE_21:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

.field public static final enum JRE_25:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

.field public static final enum JRE_8:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;


# instance fields
.field public final downloadLink:Ljava/lang/String;

.field public isDownloading:Z

.field public final majorVersion:I

.field public final name:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;
    .locals 3

    const/4 v0, 0x4

    .line 221
    new-array v0, v0, [Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    sget-object v1, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->JRE_8:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->JRE_17:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->JRE_21:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->JRE_25:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 222
    new-instance v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    const/16 v1, 0x8

    const-string v2, "External-8"

    const-string v3, "JRE_8"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->JRE_8:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    .line 223
    new-instance v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    const/16 v1, 0x11

    const-string v2, "External-17"

    const-string v3, "JRE_17"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->JRE_17:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    .line 224
    new-instance v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    const/16 v1, 0x15

    const-string v2, "External-21"

    const-string v3, "JRE_21"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v1, v2}, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->JRE_21:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    .line 225
    new-instance v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    const/16 v1, 0x19

    const-string v2, "External-25"

    const-string v3, "JRE_25"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->JRE_25:Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    .line 221
    invoke-static {}, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->$values()[Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->$VALUES:[Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0
        }
        names = {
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
            ")V"
        }
    .end annotation

    .line 231
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 229
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->isDownloading:Z

    .line 232
    iput p3, p0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->majorVersion:I

    .line 233
    iput-object p4, p0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->name:Ljava/lang/String;

    .line 234
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->getDeviceArchitecture()I

    move-result p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Architecture;->archAsString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Lnet/kdt/pojavlaunch/NewJREUtil;->access$000(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->downloadLink:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 221
    const-class v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    return-object p0
.end method

.method public static values()[Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;
    .locals 1

    .line 221
    sget-object v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->$VALUES:[Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    invoke-virtual {v0}, [Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    return-object v0
.end method


# virtual methods
.method public downloadRuntime(Landroid/content/Context;)V
    .locals 1

    .line 237
    iget v0, p0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->majorVersion:I

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/NewJREUtil;->access$100(Landroid/content/Context;I)V

    return-void
.end method
