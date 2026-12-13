.class public Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;
.super Ljava/lang/Object;
.source "AsyncVersionList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private downloadVersionList(Ljava/lang/String;)Lnet/kdt/pojavlaunch/JMinecraftVersionList;
    .locals 5

    .line 62
    const-string v0, "ExtVL"

    .line 0
    const-string v1, "Downloaded the version list, len="

    const-string v2, "Syncing to external: "

    const/4 v3, 0x0

    .line 64
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 66
    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const-class v4, Lnet/kdt/pojavlaunch/JMinecraftVersionList;

    invoke-virtual {v2, p1, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 67
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList;->versions:[Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    array-length v1, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "/version_list.json"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 73
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v3, v2

    goto :goto_0

    :catch_1
    move-exception p1

    .line 78
    :goto_0
    const-string v0, "AsyncVersionList"

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v2, v3

    :goto_1
    return-object v2
.end method


# virtual methods
.method public getVersionList(Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;Z)V
    .locals 2

    .line 28
    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;ZLnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$getVersionList$0$net-kdt-pojavlaunch-tasks-AsyncVersionList(ZLnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;)V
    .locals 8

    .line 29
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/version_list.json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 32
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    const-wide/32 v6, 0x5265c00

    add-long/2addr v4, v6

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    .line 33
    :cond_0
    const-string v2, "https://piston-meta.mojang.com/mc/game/version_manifest_v2.json"

    invoke-direct {p0, v2}, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;->downloadVersionList(Ljava/lang/String;)Lnet/kdt/pojavlaunch/JMinecraftVersionList;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 36
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Refreshing version list failed :"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "AsyncVersionList"

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    if-nez v1, :cond_2

    .line 43
    :try_start_1
    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    new-instance v3, Lcom/google/gson/stream/JsonReader;

    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V

    const-class v4, Lnet/kdt/pojavlaunch/JMinecraftVersionList;

    invoke-virtual {v2, v3, v4}, Lcom/google/gson/Gson;->fromJson(Lcom/google/gson/stream/JsonReader;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lcom/google/gson/JsonIOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v1, v2

    goto :goto_2

    :catch_1
    move-exception v2

    goto :goto_1

    :catch_2
    move-exception v2

    .line 47
    :goto_1
    invoke-virtual {v2}, Lcom/google/gson/JsonParseException;->printStackTrace()V

    .line 48
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    if-nez p1, :cond_2

    const/4 p1, 0x1

    .line 50
    invoke-virtual {p0, p2, p1}, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;->getVersionList(Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;Z)V

    goto :goto_2

    :catch_3
    move-exception p1

    .line 45
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :cond_2
    :goto_2
    if-eqz p2, :cond_3

    .line 55
    invoke-interface {p2, v1}, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;->onVersionDone(Lnet/kdt/pojavlaunch/JMinecraftVersionList;)V

    :cond_3
    return-void
.end method
