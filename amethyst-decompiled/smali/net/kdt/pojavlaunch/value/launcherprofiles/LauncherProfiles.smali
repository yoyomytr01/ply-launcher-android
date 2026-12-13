.class public Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;
.super Ljava/lang/Object;
.source "LauncherProfiles.java"


# static fields
.field private static final launcherProfilesFile:Ljava/io/File;

.field public static mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->GAME_PROFILES_FILE:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->launcherProfilesFile:Ljava/io/File;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCurrentProfile()Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;
    .locals 3

    .line 56
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    if-nez v0, :cond_0

    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    .line 57
    :cond_0
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "currentProfile"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 58
    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    if-eqz v0, :cond_1

    return-object v0

    .line 59
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "The current profile stopped existing :("

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getFreeProfileKey()Ljava/lang/String;
    .locals 3

    .line 76
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    .line 77
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    .line 78
    :goto_0
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static insertMinecraftProfile(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)V
    .locals 2

    .line 68
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->getFreeProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static load()V
    .locals 3

    .line 23
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->launcherProfilesFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 25
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-class v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    invoke-virtual {v1, v0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    sput-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 27
    const-class v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;

    invoke-virtual {v1}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Failed to load file: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 28
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 33
    :cond_0
    :goto_0
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    if-nez v0, :cond_1

    new-instance v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    .line 34
    :cond_1
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    if-nez v0, :cond_2

    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    .line 35
    :cond_2
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_3

    .line 36
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->getDefaultProfile()Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    :cond_3
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->normalizeProfileIds(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 40
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->write()V

    .line 41
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    :cond_4
    return-void
.end method

.method private static normalizeProfileIds(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;)Z
    .locals 6

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 92
    iget-object v1, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 94
    :try_start_0
    invoke-static {v2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 96
    :catch_0
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    const-class v3, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;

    invoke-virtual {v3}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Illegal profile uuid: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 102
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 103
    iget-object v2, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    .line 104
    invoke-static {v2}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->insertMinecraftProfile(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)V

    .line 105
    iget-object v2, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    return v1
.end method

.method public static write()V
    .locals 3

    .line 48
    :try_start_0
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->launcherProfilesFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->toJson()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/Tools;->write(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 50
    const-class v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;

    invoke-virtual {v1}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Failed to write profile file"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 51
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
