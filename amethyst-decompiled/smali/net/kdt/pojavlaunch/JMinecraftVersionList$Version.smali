.class public Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;
.super Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;
.source "JMinecraftVersionList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/JMinecraftVersionList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Version"
.end annotation


# instance fields
.field public arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

.field public assetIndex:Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;

.field public assets:Ljava/lang/String;

.field public downloads:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lnet/kdt/pojavlaunch/value/MinecraftClientInfo;",
            ">;"
        }
    .end annotation
.end field

.field public inheritsFrom:Ljava/lang/String;

.field public javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

.field public libraries:[Lnet/kdt/pojavlaunch/value/DependentLibrary;

.field public logging:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;

.field public mainClass:Ljava/lang/String;

.field public minecraftArguments:Ljava/lang/String;

.field public minimumLauncherVersion:I

.field public releaseTime:Ljava/lang/String;

.field public time:Ljava/lang/String;

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;-><init>()V

    return-void
.end method
