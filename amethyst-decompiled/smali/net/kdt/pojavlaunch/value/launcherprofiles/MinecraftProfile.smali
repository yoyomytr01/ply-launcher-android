.class public Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;
.super Ljava/lang/Object;
.source "MinecraftProfile.java"


# static fields
.field public static LATEST_RELEASE:Ljava/lang/String; = "latest-release"

.field public static LATEST_SNAPSHOT:Ljava/lang/String; = "latest-snapshot"


# instance fields
.field public controlFile:Ljava/lang/String;

.field public created:Ljava/lang/String;

.field public gameDir:Ljava/lang/String;

.field public icon:Ljava/lang/String;

.field public javaArgs:Ljava/lang/String;

.field public javaDir:Ljava/lang/String;

.field public lastUsed:Ljava/lang/String;

.field public lastVersionId:Ljava/lang/String;

.field public logConfig:Ljava/lang/String;

.field public logConfigIsXML:Z

.field public name:Ljava/lang/String;

.field public pojavRendererName:Ljava/lang/String;

.field public resolution:[Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftResolution;

.field public type:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    .line 45
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->type:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->type:Ljava/lang/String;

    .line 46
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->created:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->created:Ljava/lang/String;

    .line 47
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastUsed:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastUsed:Ljava/lang/String;

    .line 48
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->icon:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->icon:Ljava/lang/String;

    .line 49
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 50
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    .line 51
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaDir:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaDir:Ljava/lang/String;

    .line 52
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    .line 53
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->logConfig:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->logConfig:Ljava/lang/String;

    .line 54
    iget-boolean v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->logConfigIsXML:Z

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->logConfigIsXML:Z

    .line 55
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    .line 56
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    .line 57
    iget-object p1, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->resolution:[Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftResolution;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->resolution:[Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftResolution;

    return-void
.end method

.method public static createTemplate()Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;
    .locals 2

    .line 28
    new-instance v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;-><init>()V

    .line 29
    const-string v1, ""

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    .line 30
    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->LATEST_RELEASE:Ljava/lang/String;

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    return-object v0
.end method

.method public static getDefaultProfile()Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;
    .locals 2

    .line 35
    new-instance v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;-><init>()V

    .line 36
    const-string v1, "Default"

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    .line 37
    const-string v1, "1.7.10"

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    return-object v0
.end method
