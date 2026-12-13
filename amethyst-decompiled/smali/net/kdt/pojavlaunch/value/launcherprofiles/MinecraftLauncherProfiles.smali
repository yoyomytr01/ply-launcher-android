.class public Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;
.super Ljava/lang/Object;
.source "MinecraftLauncherProfiles.java"


# instance fields
.field public analyticsFailcount:I

.field public authenticationDatabase:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftAuthenticationDatabase;",
            ">;"
        }
    .end annotation
.end field

.field public clientToken:Ljava/lang/String;

.field public profiles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;",
            ">;"
        }
    .end annotation
.end field

.field public profilesWereMigrated:Z

.field public selectedUser:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftSelectedUser;

.field public settings:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherSettings;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public toJson()Ljava/lang/String;
    .locals 1

    .line 20
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
