.class public Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;
.super Ljava/lang/Object;
.source "GamepadMapStore.java"


# static fields
.field private static final STORE_FILE:Ljava/io/File;

.field private static sMapStore:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;


# instance fields
.field private mInGameMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

.field private mInMenuMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 14
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    const-string v2, "gamepad_map.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->STORE_FILE:Ljava/io/File;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createDefault()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;
    .locals 2

    .line 19
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;-><init>()V

    .line 20
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->getDefaultGameMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->mInGameMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    .line 21
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->getDefaultMenuMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->mInMenuMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    return-object v0
.end method

.method public static getGameMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 1

    .line 52
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->loadIfNecessary()V

    .line 53
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->sMapStore:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->mInGameMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    return-object v0
.end method

.method public static getMenuMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 1

    .line 57
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->loadIfNecessary()V

    .line 58
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->sMapStore:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->mInMenuMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    return-object v0
.end method

.method public static load()V
    .locals 3

    .line 32
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->STORE_FILE:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 34
    :try_start_0
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 35
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const-class v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;

    invoke-virtual {v1, v0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;
    :try_end_0
    .catch Lcom/google/gson/JsonParseException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 37
    :goto_0
    const-string v1, "GamepadMapStore"

    const-string v2, "Map store failed to load!"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_1

    .line 40
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->createDefault()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;

    move-result-object v0

    .line 41
    :cond_1
    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->sMapStore:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;

    return-void
.end method

.method private static loadIfNecessary()V
    .locals 1

    .line 26
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->sMapStore:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;

    if-nez v0, :cond_0

    return-void

    .line 27
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->load()V

    return-void
.end method

.method public static save()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->sMapStore:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;

    if-eqz v0, :cond_0

    .line 46
    sget-object v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->STORE_FILE:Ljava/io/File;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureParentDirectory(Ljava/io/File;)V

    .line 47
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    sget-object v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->sMapStore:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 48
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/Tools;->write(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 45
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Must load map store first!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
