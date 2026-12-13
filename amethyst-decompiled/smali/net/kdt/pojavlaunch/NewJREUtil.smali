.class public Lnet/kdt/pojavlaunch/NewJREUtil;
.super Ljava/lang/Object;
.source "NewJREUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;,
        Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(ILjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 29
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/NewJREUtil;->getJreSource(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;I)V
    .locals 0

    .line 29
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/NewJREUtil;->tryDownloadRuntime(Landroid/content/Context;I)V

    return-void
.end method

.method private static checkInternalRuntime(Landroid/content/res/AssetManager;Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;)Z
    .locals 4

    .line 32
    iget-object v0, p1, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->name:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->readInternalRuntimeVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 34
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->path:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/version"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 43
    invoke-static {p0, p1, v2}, Lnet/kdt/pojavlaunch/NewJREUtil;->unpackInternalRuntime(Landroid/content/res/AssetManager;Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    return v1

    :catch_0
    nop

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static getInternalRuntime(Lnet/kdt/pojavlaunch/multirt/Runtime;)Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;
    .locals 6

    .line 62
    invoke-static {}, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->values()[Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 63
    iget-object v4, v3, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->name:Ljava/lang/String;

    iget-object v5, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getJreSource(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 176
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    aput-object p1, v0, p0

    const-string p0, "https://github.com/AngelAuraMC/angelauramc-openjdk-build/releases/download/download_jre%1$s/jre%1$s-android-%2$s.tar.xz"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getNearestInstalledRuntime(I)Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue<",
            "Lnet/kdt/pojavlaunch/multirt/Runtime;",
            ">;"
        }
    .end annotation

    .line 69
    invoke-static {}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getInstalledRuntimes()Ljava/util/List;

    move-result-object v0

    .line 70
    new-instance v1, Lnet/kdt/pojavlaunch/NewJREUtil$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/NewJREUtil$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0, v1}, Lnet/kdt/pojavlaunch/utils/MathUtils;->findNearestPositive(ILjava/util/List;Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider;)Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;

    move-result-object p0

    return-object p0
.end method

.method private static getNearestInternalRuntime(I)Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue<",
            "Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;",
            ">;"
        }
    .end annotation

    .line 74
    invoke-static {}, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->values()[Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 75
    new-instance v1, Lnet/kdt/pojavlaunch/NewJREUtil$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/NewJREUtil$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p0, v0, v1}, Lnet/kdt/pojavlaunch/utils/MathUtils;->findNearestPositive(ILjava/util/List;Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider;)Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;

    move-result-object p0

    return-object p0
.end method

.method public static installNewJreIfNeeded(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Z
    .locals 7

    .line 82
    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

    const/4 v1, 0x1

    if-eqz v0, :cond_9

    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;->component:Ljava/lang/String;

    const-string v2, "jre-legacy"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 85
    :cond_0
    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

    iget v0, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;->majorVersion:I

    .line 87
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    .line 88
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    .line 89
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->getCurrentProfile()Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    move-result-object v3

    .line 90
    invoke-static {v3}, Lnet/kdt/pojavlaunch/Tools;->getSelectedRuntime(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)Ljava/lang/String;

    move-result-object v4

    .line 91
    invoke-static {v4}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->read(Ljava/lang/String;)Lnet/kdt/pojavlaunch/multirt/Runtime;

    move-result-object v4

    .line 93
    iget v5, v4, Lnet/kdt/pojavlaunch/multirt/Runtime;->javaVersion:I

    if-lt v5, v0, :cond_2

    .line 95
    invoke-static {v4}, Lnet/kdt/pojavlaunch/NewJREUtil;->getInternalRuntime(Lnet/kdt/pojavlaunch/multirt/Runtime;)Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 99
    invoke-static {v2, p0}, Lnet/kdt/pojavlaunch/NewJREUtil;->checkInternalRuntime(Landroid/content/res/AssetManager;Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;)Z

    move-result p0

    return p0

    :cond_1
    return v1

    .line 106
    :cond_2
    invoke-static {v0}, Lnet/kdt/pojavlaunch/NewJREUtil;->getNearestInstalledRuntime(I)Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;

    move-result-object v4

    .line 107
    invoke-static {v0}, Lnet/kdt/pojavlaunch/NewJREUtil;->getNearestInternalRuntime(I)Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;

    move-result-object v5

    .line 109
    new-instance v6, Lnet/kdt/pojavlaunch/NewJREUtil$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Lnet/kdt/pojavlaunch/NewJREUtil$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v5, v4, v6}, Lnet/kdt/pojavlaunch/utils/MathUtils;->objectMin(Ljava/lang/Object;Ljava/lang/Object;Lnet/kdt/pojavlaunch/utils/MathUtils$ValueProvider;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;

    .line 115
    iget-object v6, v5, Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;->value:Ljava/lang/Object;

    instance-of v6, v6, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    if-eqz v6, :cond_4

    .line 116
    iget-object v6, v5, Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;->value:Ljava/lang/Object;

    check-cast v6, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    invoke-static {v2, v6}, Lnet/kdt/pojavlaunch/NewJREUtil;->checkInternalRuntime(Landroid/content/res/AssetManager;Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;)Z

    move-result v6

    if-nez v6, :cond_4

    if-nez v4, :cond_3

    .line 118
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/NewJREUtil;->tryDownloadRuntime(Landroid/content/Context;I)V

    .line 121
    :cond_3
    invoke-static {v0}, Lnet/kdt/pojavlaunch/NewJREUtil;->getNearestInstalledRuntime(I)Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;

    move-result-object v5

    :cond_4
    const/4 v0, 0x0

    if-nez v5, :cond_5

    .line 127
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/NewJREUtil;->showRuntimeFail(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V

    return v0

    .line 131
    :cond_5
    iget-object p0, v5, Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;->value:Ljava/lang/Object;

    .line 136
    instance-of p1, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;

    if-eqz p1, :cond_6

    .line 139
    check-cast p0, Lnet/kdt/pojavlaunch/multirt/Runtime;

    .line 140
    iget-object p1, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    .line 141
    invoke-static {p0}, Lnet/kdt/pojavlaunch/NewJREUtil;->getInternalRuntime(Lnet/kdt/pojavlaunch/multirt/Runtime;)Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    move-result-object p0

    goto :goto_0

    .line 142
    :cond_6
    instance-of p1, p0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    if-eqz p1, :cond_8

    .line 144
    check-cast p0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;

    .line 145
    iget-object p1, p0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->name:Ljava/lang/String;

    :goto_0
    if-eqz p0, :cond_7

    .line 151
    invoke-static {v2, p0}, Lnet/kdt/pojavlaunch/NewJREUtil;->checkInternalRuntime(Landroid/content/res/AssetManager;Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;)Z

    move-result p0

    if-nez p0, :cond_7

    return v0

    .line 156
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "amethyst://"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaDir:Ljava/lang/String;

    .line 157
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->write()V

    return v1

    .line 147
    :cond_8
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected type of selected: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_9
    :goto_1
    return v1
.end method

.method public static isJavaVersionAvailableForDownload(I)Z
    .locals 5

    .line 167
    invoke-static {}, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->values()[Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 168
    iget v4, v4, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->majorVersion:I

    if-ne v4, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method static synthetic lambda$getNearestInstalledRuntime$0(Lnet/kdt/pojavlaunch/multirt/Runtime;)I
    .locals 0

    .line 70
    iget p0, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->javaVersion:I

    return p0
.end method

.method static synthetic lambda$getNearestInternalRuntime$1(Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;)I
    .locals 0

    .line 75
    iget p0, p0, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->majorVersion:I

    return p0
.end method

.method static synthetic lambda$installNewJreIfNeeded$2(Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;)I
    .locals 0

    .line 110
    iget p0, p0, Lnet/kdt/pojavlaunch/utils/MathUtils$RankedValue;->rank:I

    return p0
.end method

.method private static showRuntimeFail(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V
    .locals 3

    const v0, 0x7f1000be

    .line 162
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

    iget p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;->majorVersion:I

    .line 163
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const p1, 0x7f10015d

    invoke-virtual {p0, p1, v1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 162
    invoke-static {p0, v0, p1}, Lnet/kdt/pojavlaunch/Tools;->dialogOnUiThread(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static tryDownloadRuntime(Landroid/content/Context;I)V
    .locals 7

    const-string v0, "External-"

    .line 182
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->isOnline(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 183
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->getDeviceArchitecture()I

    move-result p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Architecture;->archAsString(I)Ljava/lang/String;

    move-result-object p0

    .line 185
    invoke-static {p1}, Lnet/kdt/pojavlaunch/NewJREUtil;->isJavaVersionAvailableForDownload(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 186
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->getDeviceArchitecture()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1

    const/16 v1, 0x15

    if-ge p1, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "x86 is not supported on Java"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 188
    :cond_1
    :goto_0
    :try_start_0
    new-instance v1, Ljava/io/File;

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    const-string v3, "jre%s-android-%s.tar.xz"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    const/4 v4, 0x1

    aput-object p0, v5, v4

    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 189
    new-instance v2, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;

    const-string/jumbo v3, "unpack_runtime"

    const v4, 0x7f10016a

    invoke-direct {v2, v4, v3}, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;-><init>(ILjava/lang/String;)V

    .line 191
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;->extraString:Ljava/lang/String;

    .line 193
    invoke-static {p1, p0}, Lnet/kdt/pojavlaunch/NewJREUtil;->getJreSource(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 192
    invoke-static {v3, v1, v4, v2}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFileMonitored(Ljava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V

    .line 198
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 199
    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v2, v3, v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->installRuntimeNamed(Ljava/lang/String;Ljava/io/InputStream;Ljava/lang/String;)V

    .line 200
    invoke-static {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->postPrepare(Ljava/lang/String;)V

    .line 201
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 203
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to download Java "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 185
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "This is not an available JRE version"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 182
    :cond_3
    new-instance p1, Ljava/lang/RuntimeException;

    const v0, 0x7f10015c

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static unpackInternalRuntime(Landroid/content/res/AssetManager;Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;Ljava/lang/String;)Z
    .locals 3

    .line 49
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/universal.tar.xz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 50
    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/bin-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lnet/kdt/pojavlaunch/Tools;->DEVICE_ARCHITECTURE:I

    .line 51
    invoke-static {v2}, Lnet/kdt/pojavlaunch/Architecture;->archAsString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".tar.xz"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    iget-object v1, p1, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->name:Ljava/lang/String;

    .line 49
    invoke-static {v0, p0, v1, p2}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->installRuntimeNamedBinpack(Ljava/io/InputStream;Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    iget-object p0, p1, Lnet/kdt/pojavlaunch/NewJREUtil$InternalRuntime;->name:Ljava/lang/String;

    invoke-static {p0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->postPrepare(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    .line 56
    const-string p1, "NewJREAuto"

    const-string p2, "Internal JRE unpack failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method
