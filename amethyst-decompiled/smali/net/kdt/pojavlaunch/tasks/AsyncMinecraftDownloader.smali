.class public Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader;
.super Ljava/lang/Object;
.source "AsyncMinecraftDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getListedVersion(Ljava/lang/String;)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;
    .locals 6

    .line 18
    const-string v0, "release_table"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 19
    iget-object v2, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList;->versions:[Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    if-nez v2, :cond_0

    goto :goto_1

    .line 20
    :cond_0
    iget-object v0, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList;->versions:[Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 21
    iget-object v5, v4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->id:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-object v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v1
.end method

.method public static normalizeVersionId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 10
    const-string v0, "release_table"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList;

    if-eqz v0, :cond_2

    .line 11
    iget-object v1, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList;->versions:[Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    if-nez v1, :cond_0

    goto :goto_0

    .line 12
    :cond_0
    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->LATEST_RELEASE:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList;->latest:Ljava/util/Map;

    const-string v1, "release"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 13
    :cond_1
    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->LATEST_SNAPSHOT:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p0, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList;->latest:Ljava/util/Map;

    const-string v0, "snapshot"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    :cond_2
    :goto_0
    return-object p0
.end method
