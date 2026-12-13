.class public final Lnet/kdt/pojavlaunch/Tools;
.super Ljava/lang/Object;
.source "Tools.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/Tools$RenderersList;,
        Lnet/kdt/pojavlaunch/Tools$SDL;,
        Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static APP_NAME:Ljava/lang/String; = null

.field public static ASSETS_PATH:Ljava/lang/String; = null

.field public static final BYTE_TO_MB:F = 1048576.0f

.field public static CTRLDEF_FILE:Ljava/lang/String; = null

.field public static CTRLMAP_PATH:Ljava/lang/String; = null

.field public static DEVICE_ARCHITECTURE:I = 0x0

.field public static DIRNAME_HOME_JRE:Ljava/lang/String; = null

.field public static DIR_ACCOUNT_NEW:Ljava/lang/String; = null

.field public static DIR_CACHE:Ljava/io/File; = null

.field public static DIR_DATA:Ljava/lang/String; = null

.field public static DIR_GAME_HOME:Ljava/lang/String; = null

.field public static DIR_GAME_NEW:Ljava/lang/String; = null

.field public static DIR_HOME_CRASH:Ljava/lang/String; = null

.field public static DIR_HOME_LIBRARY:Ljava/lang/String; = null

.field public static DIR_HOME_VERSION:Ljava/lang/String; = null

.field public static GAME_PROFILES_FILE:Ljava/lang/String; = null

.field public static final GLOBAL_GSON:Lcom/google/gson/Gson;

.field public static final LAUNCHERPROFILES_RTPREFIX:Ljava/lang/String; = "amethyst://"

.field public static LOCAL_RENDERER:Ljava/lang/String; = null

.field public static final MAIN_HANDLER:Landroid/os/Handler;

.field public static MULTIRT_HOME:Ljava/lang/String; = null

.field public static NATIVE_LIB_DIR:Ljava/lang/String; = null

.field public static OBSOLETE_RESOURCES_PATH:Ljava/lang/String; = null

.field public static final URL_HOME:Ljava/lang/String; = "https://wiki.angelauramc.dev"

.field private static controllableMitigationLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

.field public static currentDisplayMetrics:Landroid/util/DisplayMetrics;

.field public static iLwjglVersion:I

.field public static lwjglNativesDir:Ljava/lang/String;

.field private static oldL4JMitigationLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

.field private static sCompatibleRenderers:Lnet/kdt/pojavlaunch/Tools$RenderersList;

.field public static sLwjglVersion:Ljava/lang/String;

.field private static sodiumMods:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 116
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->MAIN_HANDLER:Landroid/os/Handler;

    .line 117
    const-string v0, "Amethyst"

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    .line 119
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->setPrettyPrinting()Lcom/google/gson/GsonBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const/4 v0, 0x0

    .line 126
    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/games/Amethyst"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    .line 137
    const-string v1, "lib"

    sput-object v1, Lnet/kdt/pojavlaunch/Tools;->DIRNAME_HOME_JRE:Ljava/lang/String;

    const/4 v1, 0x0

    .line 150
    sput v1, Lnet/kdt/pojavlaunch/Tools;->iLwjglVersion:I

    .line 151
    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->sLwjglVersion:Ljava/lang/String;

    .line 152
    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->lwjglNativesDir:Ljava/lang/String;

    .line 382
    const-string v0, "rubidium"

    const-string/jumbo v1, "xenon"

    const-string v2, "sodium"

    const-string v3, "embeddium"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->sodiumMods:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static affectedByLTWRenderDistanceIssue()Z
    .locals 4

    .line 385
    const-string v0, "opengles3_ltw"

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 386
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->affectedByRenderDistanceIssue()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 387
    :cond_1
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->sodiumMods:[Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->hasMods([Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 391
    :cond_2
    :try_start_0
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->load()V

    .line 392
    const-string v0, "renderDistance"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 393
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 395
    const-string v2, "Tools"

    const-string v3, "Failed to check render distance"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v0, 0xc

    :goto_0
    const/4 v2, 0x7

    if-le v0, v2, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method private static affectedByRenderDistanceIssue()Z
    .locals 2

    .line 378
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->getGlInfo()Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    move-result-object v0

    .line 379
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->isAdreno()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v0, v0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->glesMajorVersion:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static artifactToPath(Lnet/kdt/pojavlaunch/value/DependentLibrary;)Ljava/lang/String;
    .locals 5

    .line 875
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->path:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 878
    iget-object p0, p0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object p0, p0, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    iget-object p0, p0, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->path:Ljava/lang/String;

    return-object p0

    .line 879
    :cond_0
    iget-object p0, p0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 880
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    aget-object v1, p0, v1

    const-string v2, "\\."

    const-string v3, "/"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    aget-object v4, p0, v2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, p0, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p0

    const/4 v3, 0x4

    if-ne v2, v3, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x3

    aget-object p0, p0, v1

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p0, ""

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".jar"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static backToMainMenu(Landroidx/fragment/app/FragmentActivity;)V
    .locals 2

    .line 1518
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    const-string v0, "ROOT"

    const/4 v1, 0x0

    .line 1519
    invoke-virtual {p0, v0, v1}, Landroidx/fragment/app/FragmentManager;->popBackStack(Ljava/lang/String;I)V

    return-void
.end method

.method public static buildNotificationChannel(Landroid/content/Context;)V
    .locals 3

    .line 664
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    .line 665
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m()V

    const v0, 0x7f100172

    .line 666
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f100173

    .line 667
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;Ljava/lang/CharSequence;I)Landroid/app/NotificationChannel;

    move-result-object v0

    .line 668
    invoke-static {p0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object p0

    .line 669
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationManagerCompat;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method public static checkRendererCompatible(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 0

    .line 1773
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getCompatibleRenderers(Landroid/content/Context;)Lnet/kdt/pojavlaunch/Tools$RenderersList;

    move-result-object p0

    iget-object p0, p0, Lnet/kdt/pojavlaunch/Tools$RenderersList;->rendererIds:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static checkRules([Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments$ArgValue$ArgRules;)Z
    .locals 7

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 1158
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 1159
    iget-object v5, v4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments$ArgValue$ArgRules;->action:Ljava/lang/String;

    const-string v6, "allow"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, v4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments$ArgValue$ArgRules;->os:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments$ArgValue$ArgRules$ArgOS;

    if-eqz v5, :cond_1

    iget-object v4, v4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments$ArgValue$ArgRules;->os:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments$ArgValue$ArgRules$ArgOS;

    iget-object v4, v4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments$ArgValue$ArgRules$ArgOS;->name:Ljava/lang/String;

    const-string v5, "osx"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static checkStorageInteractive(Landroid/app/Activity;)Z
    .locals 2

    .line 181
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->checkStorageRoot(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 182
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/MissingStorageActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 183
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static checkStorageRoot(Landroid/content/Context;)Z
    .locals 1

    .line 169
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getPojavStorageRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/File;

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_0
    if-eqz p0, :cond_1

    .line 171
    invoke-static {p0}, Landroid/os/Environment;->getExternalStorageState(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "mounted"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public static checkVulkanSupport(Landroid/content/pm/PackageManager;)Z
    .locals 3

    .line 1731
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 1732
    const-string v0, "android.hardware.vulkan.level"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "android.hardware.vulkan.version"

    .line 1733
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method public static compareSHA1(Ljava/io/File;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    .line 1432
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1433
    :try_start_1
    new-instance p0, Ljava/lang/String;

    invoke-static {v1}, Lorg/apache/commons/codec/digest/DigestUtils;->sha1(Ljava/io/InputStream;)[B

    move-result-object v2

    invoke-static {v2}, Lorg/apache/commons/codec/binary/Hex;->encodeHex([B)[C

    move-result-object v2

    invoke-direct {p0, v2}, Ljava/lang/String;-><init>([C)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1434
    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    if-eqz p1, :cond_0

    .line 1436
    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return p0

    :cond_0
    return v0

    :catchall_0
    move-exception p0

    .line 1432
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    .line 1441
    const-string p1, "SHA1"

    const-string v1, "Fake-matching a hash due to a read error"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public static copyAssetFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1023
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1024
    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureDirectory(Ljava/io/File;)V

    .line 1025
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1026
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_0

    if-eqz p4, :cond_1

    .line 1027
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 1028
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1029
    :try_start_1
    invoke-static {p0, p1}, Lorg/apache/commons/io/IOUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1030
    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    .line 1031
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_1
    return-void

    :catchall_0
    move-exception p2

    .line 1028
    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p0, :cond_2

    .line 1027
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p1
.end method

.method public static copyAssetFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1019
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, p2, v0, p3}, Lnet/kdt/pojavlaunch/Tools;->copyAssetFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private static createLibraryInfo(Lnet/kdt/pojavlaunch/value/DependentLibrary;)V
    .locals 2

    .line 1208
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    if-nez v0, :cond_1

    .line 1209
    :cond_0
    new-instance v0, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    new-instance v1, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;-><init>()V

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;-><init>(Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    :cond_1
    return-void
.end method

.method public static deleteSodiumMods()V
    .locals 6

    .line 314
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->getGameDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mods"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 315
    new-instance v1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    .line 317
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 318
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 319
    const-string v5, "sodium"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "beddium"

    .line 320
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "rubidium"

    .line 321
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string/jumbo v5, "xenon"

    .line 322
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "celeritas"

    .line 323
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "relictium"

    .line 324
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string/jumbo v5, "vintagium"

    .line 325
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "podium"

    .line 326
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "indium"

    .line 327
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "lazurite"

    .line 328
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "iris"

    .line 329
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "monocle"

    .line 330
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string/jumbo v5, "voxy"

    .line 331
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "nvidium"

    .line 332
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "chloride"

    .line 333
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "bedrodium"

    .line 334
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "substrate"

    .line 335
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "blendium"

    .line 336
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "ryoamium"

    .line 337
    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 340
    :cond_0
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 341
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Failed to delete Sodium and related mods!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    return-void
.end method

.method public static deviceHasHangingLinker()Z
    .locals 2

    .line 1714
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1717
    :cond_0
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "huawei"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public static deviceSupportsGyro(Landroid/content/Context;)Z
    .locals 1

    .line 1783
    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/SensorManager;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static dialog(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 1

    .line 1144
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1145
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1146
    invoke-virtual {p0, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const p1, 0x104000a

    const/4 p2, 0x0

    .line 1147
    invoke-virtual {p0, p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1148
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public static dialogForceClose(Landroid/content/Context;)V
    .locals 2

    .line 1788
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p0, 0x7f10012e

    .line 1789
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 1790
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance v0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda27;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda27;-><init>()V

    const v1, 0x104000a

    .line 1791
    invoke-virtual {p0, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1797
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static dialogOnUiThread(Landroid/app/Activity;II)V
    .locals 0

    .line 1140
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/Tools;->dialogOnUiThread(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static dialogOnUiThread(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 1

    .line 1137
    new-instance v0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1, p2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda12;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static disableSplash(Ljava/io/File;)V
    .locals 3

    .line 672
    new-instance v0, Ljava/io/File;

    const-string v1, "config"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 673
    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureDirectorySilently(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 674
    new-instance v0, Ljava/io/File;

    const-string v1, "config/splash.properties"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 677
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "enabled=true"

    if-eqz p0, :cond_0

    .line 678
    :try_start_1
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v1

    .line 680
    :goto_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 681
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v2, "enabled=false"

    .line 682
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 681
    invoke-static {v0, p0}, Lnet/kdt/pojavlaunch/Tools;->write(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 685
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    const-string v1, "Could not disable Forge 1.12.2 and below splash screen!"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 688
    :cond_1
    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    const-string v0, "Failed to create the configuration directory"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return-void
.end method

.method public static downloadFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1399
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1400
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFile(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method public static dpToPx(F)F
    .locals 1

    .line 1010
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p0, p0, v0

    return p0
.end method

.method public static extractUntilCharacter(Ljava/lang/String;Ljava/lang/String;C)Ljava/lang/String;
    .locals 3

    .line 1596
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    return-object v1

    .line 1598
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    .line 1599
    invoke-virtual {p0, p2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    if-ne p1, v2, :cond_1

    return-object v1

    .line 1601
    :cond_1
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fromStringArray([Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 854
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 855
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 856
    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 857
    :cond_0
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 860
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fullyExit()V
    .locals 1

    .line 1408
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method public static generateLaunchClasspath(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 898
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 899
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getLibClasspath(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Ljava/lang/String;

    move-result-object p0

    .line 900
    sget v1, Lnet/kdt/pojavlaunch/Tools;->iLwjglVersion:I

    const/16 v2, 0x155

    if-lt v1, v2, :cond_0

    const-string v1, "3.4.1"

    goto :goto_0

    :cond_0
    const-string v1, "3.3.3"

    .line 901
    :goto_0
    new-instance v2, Ljava/io/File;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    const-string v4, "lwjgl3/"

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 902
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/lwjgl.jar"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 903
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/lwjgl-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "-merged-modules.jar"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 904
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "/lwjgl-lwjglx.jar"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 906
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_5

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_5

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_2

    .line 913
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 915
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 917
    new-instance v4, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda11;

    invoke-direct {v4, v1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 925
    array-length v2, v1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v2, :cond_3

    aget-object v6, v1, v4

    .line 926
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 927
    :cond_2
    const-string v1, "generateLaunchClasspath"

    const-string v2, "lwjgl modules are missing from components!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    :cond_3
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 930
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->getClientClasspath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 932
    sget p0, Lnet/kdt/pojavlaunch/Tools;->iLwjglVersion:I

    const/16 p1, 0x12b

    if-gt p0, p1, :cond_4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 933
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 908
    :cond_5
    :goto_2
    :try_start_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_6

    .line 909
    invoke-static {v2}, Lorg/apache/commons/io/FileUtils;->deleteDirectory(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 911
    :catch_0
    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "LWJGL jars incomplete, restart the app to reextract them."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static generateLibClasspath(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)[Ljava/lang/String;
    .locals 9

    .line 1213
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1214
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->libraries:[Lnet/kdt/pojavlaunch/value/DependentLibrary;

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x3e7

    const/16 v5, 0xc8

    if-ge v3, v1, :cond_8

    aget-object v6, p0, v3

    .line 1217
    iget-object v7, v6, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v8, "org.lwjgl.lwjgl:lwjgl:"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/16 v7, 0x16

    goto :goto_1

    .line 1219
    :cond_0
    iget-object v7, v6, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v8, "org.lwjgl:lwjgl:"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    const/16 v7, 0x10

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    :goto_1
    if-eqz v7, :cond_4

    .line 1223
    sget v8, Lnet/kdt/pojavlaunch/Tools;->iLwjglVersion:I

    if-lt v8, v5, :cond_2

    if-le v8, v4, :cond_4

    .line 1224
    :cond_2
    :goto_2
    iget-object v4, v6, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v7, v4, :cond_4

    .line 1225
    iget-object v4, v6, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x30

    if-lt v4, v5, :cond_3

    const/16 v5, 0x39

    if-gt v4, v5, :cond_3

    .line 1227
    sget v5, Lnet/kdt/pojavlaunch/Tools;->iLwjglVersion:I

    mul-int/lit8 v5, v5, 0xa

    add-int/lit8 v4, v4, -0x30

    add-int/2addr v5, v4

    sput v5, Lnet/kdt/pojavlaunch/Tools;->iLwjglVersion:I

    goto :goto_3

    :cond_3
    const/16 v5, 0x2e

    if-ne v4, v5, :cond_4

    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 1237
    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_LIBRARY:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lnet/kdt/pojavlaunch/Tools;->artifactToPath(Lnet/kdt/pojavlaunch/value/DependentLibrary;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1238
    invoke-static {v4}, Lnet/kdt/pojavlaunch/utils/FileUtils;->exists(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 1239
    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Ignored non-exists file: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 1242
    :cond_5
    iget-object v7, v6, Lnet/kdt/pojavlaunch/value/DependentLibrary;->rules:[Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments$ArgValue$ArgRules;

    invoke-static {v7}, Lnet/kdt/pojavlaunch/Tools;->checkRules([Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments$ArgValue$ArgRules;)Z

    move-result v7

    if-nez v7, :cond_6

    goto :goto_4

    .line 1243
    :cond_6
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1245
    iget-object v4, v6, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v7, "org.ow2.asm:asm"

    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    iget-object v4, v6, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v6, "org.ow2.asm:asm-all:"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7

    .line 1246
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_LIBRARY:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v5, Lnet/kdt/pojavlaunch/Tools$1;

    invoke-direct {v5}, Lnet/kdt/pojavlaunch/Tools$1;-><init>()V

    invoke-static {v5}, Lnet/kdt/pojavlaunch/Tools;->artifactToPath(Lnet/kdt/pojavlaunch/value/DependentLibrary;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_7
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 1252
    :cond_8
    sget p0, Lnet/kdt/pojavlaunch/Tools;->iLwjglVersion:I

    if-lt p0, v5, :cond_a

    if-gt p0, v4, :cond_a

    const/16 v1, 0x155

    if-lt p0, v1, :cond_9

    .line 1253
    const-string p0, "3.4.1"

    goto :goto_5

    :cond_9
    const-string p0, "3.3.3"

    :goto_5
    sput-object p0, Lnet/kdt/pojavlaunch/Tools;->sLwjglVersion:Ljava/lang/String;

    .line 1254
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->getDeviceArchitecture()I

    move-result v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Architecture;->archAsStringAndroid(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    aput-object v4, v3, v2

    const/4 v4, 0x1

    aput-object p0, v3, v4

    const/4 p0, 0x2

    aput-object v1, v3, p0

    const-string p0, "%s/lwjgl-%s-natives/%s"

    invoke-static {p0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/Tools;->lwjglNativesDir:Ljava/lang/String;

    .line 1255
    new-array p0, v2, [Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0

    .line 1252
    :cond_a
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Unable to determine LWJGL version, JSON may be corrupt."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static getActiveNetworkInfo(Landroid/content/Context;)Landroid/net/NetworkInfo;
    .locals 1

    .line 1813
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 1814
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p0

    return-object p0
.end method

.method public static getCacioJavaArgs(Ljava/util/List;ZLandroid/app/Activity;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    .line 694
    const-string v0, "-Djava.awt.headless=false"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 695
    const-string v0, "-Dcacio.managed.screensize=720x600"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 696
    const-string v0, "-Dcacio.font.fontmanager=sun.awt.X11FontManager"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 697
    const-string v0, "-Dcacio.font.fontscaler=sun.font.FreetypeFontScaler"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 698
    const-string v0, "-Dswing.defaultlaf=javax.swing.plaf.metal.MetalLookAndFeel"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 700
    const-string p2, "-Dawt.toolkit=net.java.openjdk.cacio.ctc.CTCToolkit"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 701
    const-string p2, "-Djava.awt.graphicsenv=net.java.openjdk.cacio.ctc.CTCGraphicsEnvironment"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 703
    :cond_0
    new-instance v1, Ljava/io/File;

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    const-string v3, "caciocavallo17"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 704
    new-instance v2, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda31;

    invoke-direct {v2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda31;-><init>()V

    invoke-virtual {v1, v2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 705
    array-length v4, v2

    if-ge v4, v3, :cond_2

    .line 707
    :cond_1
    invoke-static {p2}, Lnet/kdt/pojavlaunch/tasks/AsyncAssetManager;->unpackComponents(Landroid/content/Context;)V

    .line 708
    new-instance p2, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda32;

    invoke-direct {p2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda32;-><init>()V

    invoke-virtual {v1, p2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 709
    array-length p2, v2

    if-lt p2, v3, :cond_7

    .line 712
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "-javaagent:"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v1, v2, v0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 713
    const-string p2, "-Dawt.toolkit=com.github.caciocavallosilano.cacio.ctc.CTCToolkit"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 714
    const-string p2, "-Djava.awt.graphicsenv=com.github.caciocavallosilano.cacio.ctc.CTCGraphicsEnvironment"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 717
    const-string p2, "--add-exports=java.desktop/java.awt=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 718
    const-string p2, "--add-exports=java.desktop/java.awt.peer=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 719
    const-string p2, "--add-exports=java.desktop/sun.awt.image=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 720
    const-string p2, "--add-exports=java.desktop/sun.java2d=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 721
    const-string p2, "--add-exports=java.desktop/java.awt.dnd.peer=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 722
    const-string p2, "--add-exports=java.desktop/sun.awt=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 723
    const-string p2, "--add-exports=java.desktop/sun.awt.event=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 724
    const-string p2, "--add-exports=java.desktop/sun.awt.datatransfer=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 725
    const-string p2, "--add-exports=java.desktop/sun.font=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 726
    const-string p2, "--add-exports=java.base/sun.security.action=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 727
    const-string p2, "--add-opens=java.base/java.util=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 728
    const-string p2, "--add-opens=java.desktop/java.awt=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 729
    const-string p2, "--add-opens=java.desktop/sun.font=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 730
    const-string p2, "--add-opens=java.desktop/sun.java2d=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 731
    const-string p2, "--add-opens=java.base/java.lang.reflect=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 734
    const-string p2, "--add-opens=java.base/java.net=ALL-UNNAMED"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 737
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "-Xbootclasspath/"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    .line 738
    const-string v1, "p"

    goto :goto_1

    :cond_3
    const-string v1, "a"

    :goto_1
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 739
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/caciocavallo"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_4

    const-string p1, ""

    goto :goto_2

    :cond_4
    const-string p1, "17"

    :goto_2
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 740
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 742
    array-length v1, p1

    :goto_3
    if-ge v0, v1, :cond_6

    aget-object v2, p1, v0

    .line 743
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".jar"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 744
    const-string v3, ":"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 748
    :cond_6
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 710
    :cond_7
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Failed to extract required assets!"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getClientClasspath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 895
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".jar"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getCompatibleRenderers(Landroid/content/Context;)Lnet/kdt/pojavlaunch/Tools$RenderersList;
    .locals 11

    .line 1745
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->sCompatibleRenderers:Lnet/kdt/pojavlaunch/Tools$RenderersList;

    if-eqz v0, :cond_0

    return-object v0

    .line 1746
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f03000e

    .line 1747
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f03000d

    .line 1748
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 1749
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->checkVulkanSupport(Landroid/content/pm/PackageManager;)Z

    move-result p0

    .line 1751
    new-instance v2, Ljava/io/File;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    const-string v4, "libOSMesa.so"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    .line 1752
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/JREUtils;->getDetectedVersion()I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x0

    if-lt v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 1754
    :goto_0
    new-instance v4, Ljava/io/File;

    sget-object v6, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    const-string v7, "libltw.so"

    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    .line 1755
    new-instance v6, Ljava/util/ArrayList;

    array-length v7, v1

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 1756
    new-instance v7, Ljava/util/ArrayList;

    array-length v8, v0

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v8, 0x0

    .line 1757
    :goto_1
    array-length v9, v1

    if-ge v8, v9, :cond_6

    .line 1758
    aget-object v9, v1, v8

    .line 1759
    const-string/jumbo v10, "vulkan"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    if-nez p0, :cond_2

    goto :goto_2

    .line 1760
    :cond_2
    const-string/jumbo v10, "vulkan_zink"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_3

    if-nez v2, :cond_3

    goto :goto_2

    .line 1761
    :cond_3
    const-string v10, "ltw"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_4

    if-eqz v3, :cond_5

    if-nez v4, :cond_4

    goto :goto_2

    .line 1762
    :cond_4
    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1763
    aget-object v9, v0, v8

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 1765
    :cond_6
    new-instance p0, Lnet/kdt/pojavlaunch/Tools$RenderersList;

    new-array v0, v5, [Ljava/lang/String;

    .line 1766
    invoke-interface {v7, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-direct {p0, v6, v0}, Lnet/kdt/pojavlaunch/Tools$RenderersList;-><init>(Ljava/util/List;[Ljava/lang/String;)V

    sput-object p0, Lnet/kdt/pojavlaunch/Tools;->sCompatibleRenderers:Lnet/kdt/pojavlaunch/Tools$RenderersList;

    return-object p0
.end method

.method public static getDisplayFriendlyRes(IF)I
    .locals 0

    int-to-float p0, p0

    mul-float p0, p0, p1

    float-to-int p0, p0

    .line 1491
    rem-int/lit8 p1, p0, 0x2

    if-eqz p1, :cond_0

    add-int/lit8 p0, p0, -0x1

    :cond_0
    return p0
.end method

.method public static getDisplayMetrics(Landroid/app/Activity;)Landroid/util/DisplayMetrics;
    .locals 3

    .line 937
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 939
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_1

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 941
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    goto :goto_1

    .line 943
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_2

    .line 944
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/Activity;)Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    goto :goto_0

    .line 946
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 948
    :goto_0
    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_IGNORE_NOTCH:Z

    if-nez v1, :cond_4

    .line 950
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne p0, v1, :cond_3

    .line 951
    iget p0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_NOTCH_SIZE:I

    sub-int/2addr p0, v1

    iput p0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    goto :goto_1

    .line 953
    :cond_3
    iget p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_NOTCH_SIZE:I

    sub-int/2addr p0, v1

    iput p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 956
    :cond_4
    :goto_1
    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    return-object v0
.end method

.method public static getFileName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .line 1496
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-nez p0, :cond_0

    .line 1497
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1498
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1499
    const-string v0, "_display_name"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 1500
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1501
    :cond_1
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1502
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1
.end method

.method public static getFreeDeviceMemory(Landroid/content/Context;)I
    .locals 4

    .line 1466
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 1467
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 1468
    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1469
    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method private static getGameDir()Ljava/io/File;
    .locals 1

    .line 273
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->getCurrentProfile()Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->getGameDirPath(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public static getGameDirPath(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)Ljava/io/File;
    .locals 4

    .line 654
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 655
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    const-string v1, "amethyst://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 656
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 658
    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    iget-object p0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 660
    :cond_1
    new-instance p0, Ljava/io/File;

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method private static getLibClasspath(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Ljava/lang/String;
    .locals 4

    .line 884
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 885
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->generateLibClasspath(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)[Ljava/lang/String;

    move-result-object p0

    .line 886
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    .line 887
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 890
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 891
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMaxContinuousAddressSpaceSize()I
    .locals 2

    .line 1482
    :try_start_0
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->internalGetMaxContinuousAddressSpaceSize()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 1484
    :catch_0
    const-string v0, "Tools"

    const-string v1, "Failed to find the largest uninterrupted address space"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    return v0
.end method

.method public static getMimeType(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 1653
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo p0, "vnd.android.document/directory"

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 1655
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1659
    :try_start_1
    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-direct {v2, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1660
    :try_start_2
    invoke-static {v2}, Ljava/net/URLConnection;->guessContentTypeFromStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1661
    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1662
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2

    :catchall_0
    move-exception v3

    .line 1659
    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v2

    .line 1655
    :try_start_7
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    :catch_0
    move-exception v1

    .line 1663
    const-string v2, "FileMimeType"

    const-string v3, "Failed to determine MIME type by stream"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    if-eqz v0, :cond_1

    return-object v0

    .line 1666
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/net/URLConnection;->guessContentTypeFromName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    return-object p0

    .line 1668
    :cond_2
    const-string p0, "*/*"

    return-object p0
.end method

.method public static getMinecraftClientArgs(Lnet/kdt/pojavlaunch/value/MinecraftAccount;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/io/File;)[Ljava/lang/String;
    .locals 8

    .line 799
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    const-string v1, "Demo."

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 800
    iget-object v1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->id:Ljava/lang/String;

    .line 801
    iget-object v3, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 802
    iget-object v1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    .line 805
    :cond_0
    const-string v3, "mojang"

    .line 807
    :try_start_0
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/DateUtils;->getOriginalReleaseDate(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Ljava/util/Date;

    move-result-object v4

    if-eqz v4, :cond_1

    const/16 v5, 0x9

    const/16 v6, 0x1a

    const/16 v7, 0x7e6

    .line 811
    invoke-static {v4, v7, v5, v6}, Lnet/kdt/pojavlaunch/utils/DateUtils;->dateBefore(Ljava/util/Date;III)Z

    move-result v4

    if-nez v4, :cond_1

    .line 812
    const-string v3, "msa"
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 815
    const-string v5, "CheckForProfileKey"

    const-string v6, "Failed to determine profile creation date, using \"mojang\""

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 819
    :cond_1
    :goto_0
    new-instance v4, Landroid/util/ArrayMap;

    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    .line 820
    const-string v5, "auth_session"

    iget-object v6, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->accessToken:Ljava/lang/String;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 821
    const-string v5, "auth_access_token"

    iget-object v6, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->accessToken:Ljava/lang/String;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 822
    const-string v5, "auth_player_name"

    invoke-interface {v4, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 823
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->profileId:Ljava/lang/String;

    const-string v5, "-"

    invoke-virtual {v0, v5, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "auth_uuid"

    invoke-interface {v4, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 824
    const-string v0, "auth_xuid"

    iget-object v2, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->xuid:Ljava/lang/String;

    invoke-interface {v4, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 825
    const-string v0, "assets_root"

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->ASSETS_PATH:Ljava/lang/String;

    invoke-interface {v4, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 826
    const-string v0, "assets_index_name"

    iget-object v2, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->assets:Ljava/lang/String;

    invoke-interface {v4, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 827
    const-string v0, "game_assets"

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->ASSETS_PATH:Ljava/lang/String;

    invoke-interface {v4, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 828
    const-string v0, "game_directory"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v4, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 829
    const-string/jumbo p2, "user_properties"

    const-string/jumbo v0, "{}"

    invoke-interface {v4, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 830
    const-string/jumbo p2, "user_type"

    invoke-interface {v4, p2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 831
    const-string/jumbo p2, "version_name"

    invoke-interface {v4, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 832
    const-string/jumbo p2, "version_type"

    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->type:Ljava/lang/String;

    invoke-interface {v4, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 834
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 835
    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 837
    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;->game:[Ljava/lang/Object;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_3

    aget-object v5, v0, v3

    .line 838
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_2

    .line 839
    check-cast v5, Ljava/lang/String;

    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 844
    :cond_3
    # Ply Launcher: sunucuya otomatik baglan (quickPlayMultiplayer)
    const-string v5, "--quickPlayMultiplayer"

    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v5, "acted-tumor.tun.ply.gg"

    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 844
    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->minecraftArguments:Ljava/lang/String;

    if-nez v0, :cond_4

    .line 845
    new-array p1, v1, [Ljava/lang/String;

    invoke-interface {p2, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->fromStringArray([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 846
    :cond_4
    iget-object p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->minecraftArguments:Ljava/lang/String;

    .line 848
    :goto_2
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isDemo()Z

    move-result p0

    if-eqz p0, :cond_5

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " --demo"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 850
    :cond_5
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->splitAndFilterEmpty(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Lnet/kdt/pojavlaunch/utils/JSONUtils;->insertJSONValueList([Ljava/lang/String;Ljava/util/Map;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMinecraftJVMArgs(Ljava/lang/String;Ljava/io/File;)[Ljava/lang/String;
    .locals 7

    const/4 p1, 0x1

    .line 752
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/Tools;->getVersionInfo(Ljava/lang/String;Z)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object p0

    .line 753
    iget-object p1, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    iget-object p1, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;->jvm:[Ljava/lang/Object;

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 756
    :cond_0
    new-instance p1, Landroid/util/ArrayMap;

    invoke-direct {p1}, Landroid/util/ArrayMap;-><init>()V

    .line 757
    const-string v1, "classpath_separator"

    const-string v2, ":"

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 758
    const-string v1, "library_directory"

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_LIBRARY:Ljava/lang/String;

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 759
    const-string/jumbo v1, "version_name"

    iget-object v2, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->id:Ljava/lang/String;

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 760
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "natives_directory"

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 762
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 763
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;->jvm:[Ljava/lang/Object;

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_7

    aget-object v4, p0, v3

    .line 764
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_6

    .line 766
    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    const-string v6, "java.library.path"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    .line 769
    :cond_1
    const-string v6, "-cp"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    .line 772
    :cond_2
    const-string v6, "${classpath}"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    .line 781
    :cond_3
    const-string v6, "-DignoreList="

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 782
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ",${version_name}.jar"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 787
    :cond_4
    const-string v4, "minecraft.launcher.brand"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "minecraft.launcher.version"

    .line 788
    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    .line 792
    :cond_5
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 795
    :cond_7
    new-array p0, v0, [Ljava/lang/String;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/utils/JSONUtils;->insertJSONValueList([Ljava/lang/String;Ljava/util/Map;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 754
    :cond_8
    :goto_2
    new-array p0, v0, [Ljava/lang/String;

    return-object p0
.end method

.method public static varargs getMods([Ljava/lang/String;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 293
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->getGameDir()Ljava/io/File;

    move-result-object v0

    .line 294
    new-instance v1, Ljava/io/File;

    const-string v2, "mods"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 295
    new-instance v0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda30;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda30;-><init>()V

    invoke-virtual {v1, v0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    .line 296
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 297
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 298
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v0, v4

    .line 299
    array-length v6, p0

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_2

    aget-object v8, p0, v7

    .line 300
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 301
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    const-string v9, ".jar"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 302
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method private static getPojavStorageRoot(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 156
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 157
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0

    .line 159
    :cond_0
    new-instance p0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    const-string v1, "games/Amethyst"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method public static getRuntimeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    return-object p0

    .line 1610
    :cond_0
    const-string v0, "amethyst://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    const/16 v0, 0xb

    .line 1611
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getSelectedRuntime(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)Ljava/lang/String;
    .locals 2

    .line 1615
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULT_RUNTIME:Ljava/lang/String;

    .line 1616
    iget-object p0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaDir:Ljava/lang/String;

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getRuntimeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1618
    invoke-static {p0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->forceReread(Ljava/lang/String;)Lnet/kdt/pojavlaunch/multirt/Runtime;

    move-result-object v1

    iget-object v1, v1, Lnet/kdt/pojavlaunch/multirt/Runtime;->versionString:Ljava/lang/String;

    if-eqz v1, :cond_0

    move-object v0, p0

    :cond_0
    return-object v0
.end method

.method public static getSelectedVanillaMcVer()Ljava/lang/String;
    .locals 4

    .line 1866
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "currentProfile"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1867
    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    if-eqz v0, :cond_1

    .line 1871
    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 1873
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".json"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1876
    :try_start_0
    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v3, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    invoke-virtual {v2, v1, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1881
    :try_start_1
    iget-object v2, v1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v0, v1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_0
    return-object v0

    :catch_0
    move-exception v0

    .line 1883
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_1
    move-exception v0

    .line 1878
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1869
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "No profile selected, how did you reach this? Go ask in the discord or github"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getTotalDeviceMemory(Landroid/content/Context;)I
    .locals 4

    .line 1459
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 1460
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 1461
    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1462
    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method public static getVersionInfo(Ljava/lang/String;)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;
    .locals 1

    const/4 v0, 0x0

    .line 1259
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/Tools;->getVersionInfo(Ljava/lang/String;Z)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object p0

    return-object p0
.end method

.method public static getVersionInfo(Ljava/lang/String;Z)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;
    .locals 17

    move-object/from16 v0, p0

    .line 1265
    const-string v1, "--"

    const-string v2, ".json"

    const-string v3, ":"

    const-string v4, "/"

    .line 0
    const-string v5, "Can\'t find the source version for "

    .line 1265
    :try_start_0
    sget-object v6, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-class v8, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    invoke-virtual {v6, v7, v8}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    if-nez p1, :cond_a

    .line 1266
    iget-object v8, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    if-eqz v8, :cond_a

    iget-object v8, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    iget-object v9, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->id:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v8, :cond_0

    goto/16 :goto_3

    .line 1272
    :cond_0
    :try_start_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-class v4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    invoke-virtual {v6, v2, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1277
    :try_start_2
    const-string v8, "assetIndex"

    const-string v9, "assets"

    const-string v10, "id"

    const-string v11, "mainClass"

    const-string v12, "minecraftArguments"

    const-string v13, "releaseTime"

    const-string/jumbo v14, "time"

    const-string/jumbo v15, "type"

    const-string v16, "inheritsFrom"

    filled-new-array/range {v8 .. v16}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v7, v0}, Lnet/kdt/pojavlaunch/Tools;->insertSafety(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;[Ljava/lang/String;)V

    .line 1284
    new-instance v0, Ljava/util/ArrayList;

    iget-object v4, v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->libraries:[Lnet/kdt/pojavlaunch/value/DependentLibrary;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1286
    iget-object v4, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->libraries:[Lnet/kdt/pojavlaunch/value/DependentLibrary;

    array-length v5, v4

    const/4 v6, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v5, :cond_3

    aget-object v9, v4, v8

    .line 1288
    iget-object v10, v9, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    iget-object v9, v9, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    invoke-virtual {v9, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v10, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 1290
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lnet/kdt/pojavlaunch/value/DependentLibrary;

    .line 1291
    iget-object v12, v11, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    iget-object v13, v11, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    invoke-virtual {v13, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v12, v6, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    .line 1293
    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 1294
    sget-object v10, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Library "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ": Replaced version "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1295
    invoke-virtual {v9, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v14

    add-int/lit8 v14, v14, 0x1

    invoke-virtual {v9, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " with "

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1296
    invoke-virtual {v12, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v12, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1294
    invoke-static {v10, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1299
    invoke-interface {v0, v11}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 1306
    :cond_3
    iget-object v3, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->libraries:[Lnet/kdt/pojavlaunch/value/DependentLibrary;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1307
    new-array v3, v6, [Lnet/kdt/pojavlaunch/value/DependentLibrary;

    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/kdt/pojavlaunch/value/DependentLibrary;

    iput-object v0, v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->libraries:[Lnet/kdt/pojavlaunch/value/DependentLibrary;

    .line 1308
    iget-object v0, v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->libraries:[Lnet/kdt/pojavlaunch/value/DependentLibrary;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->preProcessLibraries([Lnet/kdt/pojavlaunch/value/DependentLibrary;)V

    .line 1312
    iget-object v0, v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    if-eqz v0, :cond_9

    iget-object v0, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    if-eqz v0, :cond_9

    .line 1313
    new-instance v0, Ljava/util/ArrayList;

    iget-object v3, v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;->game:[Ljava/lang/Object;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1316
    :goto_1
    iget-object v5, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    iget-object v5, v5, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;->game:[Ljava/lang/Object;

    array-length v5, v5

    if-ge v3, v5, :cond_8

    if-lez v4, :cond_4

    add-int/lit8 v4, v4, -0x1

    goto :goto_2

    .line 1322
    :cond_4
    iget-object v5, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    iget-object v5, v5, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;->game:[Ljava/lang/Object;

    aget-object v5, v5, v3

    .line 1323
    instance-of v8, v5, Ljava/lang/String;

    if-eqz v8, :cond_6

    .line 1324
    check-cast v5, Ljava/lang/String;

    .line 1326
    invoke-virtual {v5, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 1327
    iget-object v5, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    iget-object v5, v5, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;->game:[Ljava/lang/Object;

    add-int/lit8 v8, v3, 0x1

    aget-object v5, v5, v8

    .line 1328
    instance-of v8, v5, Ljava/lang/String;

    if-eqz v8, :cond_7

    .line 1329
    check-cast v5, Ljava/lang/String;

    .line 1331
    invoke-virtual {v5, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1336
    :cond_5
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1338
    :cond_6
    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    .line 1339
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1343
    :cond_8
    iget-object v1, v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    new-array v3, v6, [Ljava/lang/Object;

    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;->game:[Ljava/lang/Object;

    :cond_9
    move-object v7, v2

    goto :goto_4

    .line 1274
    :catch_0
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (req version="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1267
    :cond_a
    :goto_3
    iget-object v0, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->libraries:[Lnet/kdt/pojavlaunch/value/DependentLibrary;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->preProcessLibraries([Lnet/kdt/pojavlaunch/value/DependentLibrary;)V

    .line 1350
    :goto_4
    iget-object v0, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

    if-eqz v0, :cond_b

    iget-object v0, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

    iget v0, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;->majorVersion:I

    if-nez v0, :cond_b

    .line 1351
    iget-object v0, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

    iget-object v1, v7, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

    iget v1, v1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;->version:I

    iput v1, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;->majorVersion:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :cond_b
    return-object v7

    :catch_1
    move-exception v0

    .line 1355
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static getWaitingDialog(Landroid/content/Context;I)Landroid/app/ProgressDialog;
    .locals 1

    .line 1560
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-direct {v0, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 1561
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    .line 1562
    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 1563
    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 1564
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-object v0
.end method

.method public static getWeakReference(Ljava/lang/ref/WeakReference;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/ref/WeakReference<",
            "TT;>;)TT;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1740
    :cond_0
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static varargs hasMods([Ljava/lang/String;)Z
    .locals 0

    .line 283
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getMods([Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static hasNoOnlineProfileDialog(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x0

    .line 1856
    invoke-static {p0, v0, v0, v0}, Lnet/kdt/pojavlaunch/Tools;->hasNoOnlineProfileDialog(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static hasNoOnlineProfileDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x0

    .line 1859
    invoke-static {p0, p1, v0, v0}, Lnet/kdt/pojavlaunch/Tools;->hasNoOnlineProfileDialog(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static hasNoOnlineProfileDialog(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1843
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->hasOnlineProfile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->isDemoProfile(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_3

    .line 1845
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    const p1, 0x7f10016e

    .line 1848
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    :cond_1
    if-nez p3, :cond_2

    const p1, 0x7f1000ad

    .line 1849
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p3

    .line 1850
    :cond_2
    invoke-static {p0, p2, p3}, Lnet/kdt/pojavlaunch/Tools;->dialogOnUiThread(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static hasNoOnlineProfileDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1862
    invoke-static {p0, v0, p1, p2}, Lnet/kdt/pojavlaunch/Tools;->hasNoOnlineProfileDialog(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static hasOnlineProfile()Z
    .locals 3

    const/4 v0, 0x1

    return v0

    .line 1834
    invoke-static {}, Lnet/kdt/pojavlaunch/PojavProfile;->getAllProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    .line 1835
    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isLocal()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isDemo()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static hasTouchController(Ljava/io/File;)Z
    .locals 5

    .line 352
    new-instance v0, Ljava/io/File;

    const-string v1, "mods"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 353
    new-instance p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda8;

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda8;-><init>()V

    invoke-virtual {v0, p0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 357
    :cond_0
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 358
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 359
    const-string/jumbo v4, "touchcontroller"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static ignoreNotch(ZLandroid/app/Activity;)V
    .locals 2

    .line 1447
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    if-eqz p0, :cond_0

    .line 1449
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowManager$LayoutParams;I)V

    goto :goto_0

    .line 1451
    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowManager$LayoutParams;I)V

    .line 1453
    :goto_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x100

    invoke-virtual {p0, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 1454
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->updateWindowSize(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method public static initEarlyConstants(Landroid/content/Context;)V
    .locals 2

    .line 197
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    .line 198
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/runtimes"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->MULTIRT_HOME:Ljava/lang/String;

    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/accounts"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_ACCOUNT_NEW:Ljava/lang/String;

    .line 201
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    sput-object p0, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    return-void
.end method

.method public static initStorageConstants(Landroid/content/Context;)V
    .locals 2

    .line 210
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->initEarlyConstants(Landroid/content/Context;)V

    .line 211
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getPojavStorageRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/.minecraft"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/versions"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    .line 214
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/libraries"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_LIBRARY:Ljava/lang/String;

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/crash-reports"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_CRASH:Ljava/lang/String;

    .line 216
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/assets"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->ASSETS_PATH:Ljava/lang/String;

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/resources"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->OBSOLETE_RESOURCES_PATH:Ljava/lang/String;

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/controlmap"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/controlmap/default.json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->CTRLDEF_FILE:Ljava/lang/String;

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/launcher_profiles.json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->GAME_PROFILES_FILE:Ljava/lang/String;

    .line 221
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->isDemoProfile(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->switchDemo(Z)V

    return-void
.end method

.method private static varargs insertSafety(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;[Ljava/lang/String;)V
    .locals 8

    .line 1361
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p2, v1

    const/4 v3, 0x0

    .line 1364
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 1365
    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1366
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_0
    if-eqz v3, :cond_2

    .line 1367
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 1368
    invoke-virtual {v4, p0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v4

    .line 1371
    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Unable to insert "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static installMod(Landroid/app/Activity;Z)V
    .locals 3

    const/16 v0, 0x8

    .line 1528
    invoke-static {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getExactJreName(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const p1, 0x7f10015e

    const/4 v0, 0x1

    .line 1529
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_2

    .line 1534
    instance-of p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;

    if-eqz p1, :cond_1

    .line 1536
    check-cast p0, Lnet/kdt/pojavlaunch/LauncherActivity;

    .line 1537
    iget-object p0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->modInstallerLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p0, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void

    .line 1535
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Cannot start Mod Installer without LauncherActivity"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1542
    :cond_2
    new-instance p1, Landroid/widget/EditText;

    invoke-direct {p1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1543
    invoke-virtual {p1}, Landroid/widget/EditText;->setSingleLine()V

    .line 1544
    const-string v1, "-jar/-cp /path/to/file.jar ..."

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1546
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f10001d

    .line 1547
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const/high16 v2, 0x1040000

    .line 1548
    invoke-virtual {v1, v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1549
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda10;-><init>(Landroid/app/Activity;Landroid/widget/EditText;)V

    const p0, 0x104000a

    .line 1550
    invoke-virtual {v0, p0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1555
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public static installRuntimeFromUri(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 2

    .line 1580
    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda23;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static internalGetMaxContinuousAddressSpaceSize()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1473
    new-instance v0, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;-><init>()V

    .line 1474
    new-instance v1, Lnet/kdt/pojavlaunch/memory/SelfMapsParser;

    invoke-direct {v1, v0}, Lnet/kdt/pojavlaunch/memory/SelfMapsParser;-><init>(Lnet/kdt/pojavlaunch/memory/SelfMapsParser$Callback;)V

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/memory/SelfMapsParser;->run()V

    .line 1475
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/memory/MemoryHoleFinder;->getLargestHole()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    const-wide/32 v2, 0x100000

    .line 1477
    div-long/2addr v0, v2

    long-to-int v1, v0

    return v1
.end method

.method private static isAdreno740()Z
    .locals 4

    const/4 v0, 0x0

    .line 233
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    const-string v3, "/sys/class/kgsl/kgsl-3d0/gpu_model"

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 236
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 238
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "adreno"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "740"

    .line 239
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

.method public static isAndroid8OrHigher()Z
    .locals 2

    .line 1404
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isDemoProfile(Landroid/content/Context;)Z
    .locals 1

    const/4 v0, 0x0

    .line 1825
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/PojavProfile;->getCurrentProfileContent(Landroid/content/Context;Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1826
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isDemo()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isLocalProfile(Landroid/content/Context;)Z
    .locals 1

    const/4 v0, 0x0

    .line 1830
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/PojavProfile;->getCurrentProfileContent(Landroid/content/Context;Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1831
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isLocal()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isOnline(Landroid/content/Context;)Z
    .locals 0

    .line 1819
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getActiveNetworkInfo(Landroid/content/Context;)Landroid/net/NetworkInfo;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1821
    :cond_0
    invoke-virtual {p0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p0

    return p0
.end method

.method public static isPointerDeviceConnected()Z
    .locals 7

    .line 1915
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    .line 1916
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget v4, v0, v3

    .line 1917
    invoke-static {v4}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v4

    if-nez v4, :cond_0

    goto :goto_1

    .line 1919
    :cond_0
    invoke-virtual {v4}, Landroid/view/InputDevice;->getSources()I

    move-result v4

    and-int/lit16 v5, v4, 0x2002

    const/16 v6, 0x2002

    if-eq v5, v6, :cond_2

    const v5, 0x100008

    and-int v6, v4, v5

    if-eq v6, v5, :cond_2

    const v5, 0x10004

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_1

    goto :goto_2

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    const/4 v0, 0x1

    return v0

    :cond_3
    return v2
.end method

.method public static isValidString(Ljava/lang/String;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 1605
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$deleteSodiumMods$1(Ljava/io/File;)Z
    .locals 1

    .line 315
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".jar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$dialogForceClose$25(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1793
    :try_start_0
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->fullyExit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1795
    sget-object p1, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    const-string v0, "Could not enable System.exit() method!"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method static synthetic lambda$dialogOnUiThread$22(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 0

    .line 1137
    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/Tools;->dialog(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$generateLaunchClasspath$16(Ljava/lang/String;Ljava/io/File;)Z
    .locals 3

    .line 918
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".jar"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 920
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "lwjgl.jar"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 921
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "lwjgl-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "-merged-modules.jar"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 922
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "lwjglx.jar"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$getCacioJavaArgs$14(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 704
    const-string p0, "cacio-tta"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getCacioJavaArgs$15(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 708
    const-string p0, "cacio-tta"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getMods$0(Ljava/io/File;)Z
    .locals 1

    .line 295
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".jar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$hasTouchController$2(Ljava/io/File;)Z
    .locals 1

    .line 353
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".jar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$installMod$23(Landroid/app/Activity;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1551
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-direct {p2, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1552
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "javaArgs"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1553
    invoke-virtual {p0, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic lambda$installRuntimeFromUri$24(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 3

    .line 1582
    :try_start_0
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/Tools;->getFileName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 1583
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    .line 1585
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 1583
    invoke-static {v1, p1, v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->installRuntimeNamed(Ljava/lang/String;Ljava/io/InputStream;Ljava/lang/String;)V

    .line 1588
    invoke-static {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->postPrepare(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1590
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$launchMinecraft$3(Landroid/content/DialogInterface;I)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$launchMinecraft$4(Landroidx/appcompat/app/AppCompatActivity;IILnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;Landroidx/appcompat/app/AlertDialog$Builder;)V
    .locals 2

    .line 419
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget p3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 p2, 0x1

    aput-object p3, v0, p2

    invoke-virtual {p0, p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p4, p0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda22;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda22;-><init>()V

    const p2, 0x104000a

    .line 420
    invoke-virtual {p0, p2, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-void
.end method

.method static synthetic lambda$launchMinecraft$5(Landroid/content/DialogInterface;I)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$launchMinecraft$6(Landroidx/appcompat/app/AppCompatActivity;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;Landroidx/appcompat/app/AlertDialog$Builder;)V
    .locals 0

    const p1, 0x7f1000ea

    .line 434
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda26;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda26;-><init>()V

    const p2, 0x104000a

    .line 435
    invoke-virtual {p0, p2, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-void
.end method

.method static synthetic lambda$setFullscreen$17(Landroid/app/Activity;ZLandroid/view/View;I)V
    .locals 3

    .line 963
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p1, :cond_1

    if-nez p0, :cond_1

    and-int/lit8 p0, p3, 0x4

    if-nez p0, :cond_2

    const/16 p0, 0x1706

    .line 968
    invoke-virtual {p2, p0}, Landroid/view/View;->setSystemUiVisibility(I)V

    goto :goto_1

    .line 976
    :cond_1
    invoke-virtual {p2, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic lambda$showError$18(ZLandroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    if-eqz p0, :cond_1

    .line 1077
    instance-of p0, p1, Lnet/kdt/pojavlaunch/MainActivity;

    if-eqz p0, :cond_0

    .line 1078
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->fullyExit()V

    goto :goto_0

    .line 1079
    :cond_0
    instance-of p0, p1, Landroid/app/Activity;

    if-eqz p0, :cond_1

    .line 1080
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$showError$19(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZLandroid/content/DialogInterface;I)V
    .locals 6

    xor-int/lit8 v5, p5, 0x1

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 1084
    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZ)V

    return-void
.end method

.method static synthetic lambda$showError$20(Landroid/content/Context;Ljava/lang/Throwable;ZLandroid/content/DialogInterface;I)V
    .locals 0

    .line 1086
    const-string p3, "clipboard"

    invoke-virtual {p0, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/ClipboardManager;

    .line 1087
    const-string p4, "error"

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->printToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    if-eqz p2, :cond_1

    .line 1089
    instance-of p1, p0, Lnet/kdt/pojavlaunch/MainActivity;

    if-eqz p1, :cond_0

    .line 1090
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->fullyExit()V

    goto :goto_0

    .line 1092
    :cond_0
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$showError$21(ZLjava/lang/Throwable;Ljava/lang/String;Landroid/content/Context;IZ)V
    .locals 10

    if-eqz p0, :cond_0

    .line 1071
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->printToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    move-object v0, p2

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 1072
    :goto_0
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v1, p3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1073
    invoke-virtual {v1, p4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1074
    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda18;

    invoke-direct {v1, p5, p3}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda18;-><init>(ZLandroid/content/Context;)V

    const v2, 0x104000a

    .line 1075
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    if-eqz p0, :cond_2

    const v1, 0x7f1000a0

    goto :goto_1

    :cond_2
    const v1, 0x7f1000a1

    .line 1084
    :goto_1
    new-instance v9, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;

    move-object v2, v9

    move-object v3, p3

    move v4, p4

    move-object v5, p2

    move-object v6, p1

    move v7, p5

    move v8, p0

    invoke-direct/range {v2 .. v8}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZ)V

    invoke-virtual {v0, v1, v9}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p2, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda20;

    invoke-direct {p2, p3, p1, p5}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda20;-><init>(Landroid/content/Context;Ljava/lang/Throwable;Z)V

    const p1, 0x1040001

    .line 1085
    invoke-virtual {p0, p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    xor-int/lit8 p1, p5, 0x1

    .line 1096
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 1098
    :try_start_0
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 1100
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    return-void
.end method

.method static synthetic lambda$startControllableMitigation$10(Ljava/lang/Thread;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 600
    const-string v0, "Sound engine started"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 601
    const-string p2, "Nothing happened. Ending Controllable crash mitigation.."

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    sget-object p1, Lnet/kdt/pojavlaunch/Tools;->controllableMitigationLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Logger;->removeLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V

    .line 603
    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$startControllableMitigation$7(Ljava/io/File;)Z
    .locals 1

    .line 560
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".jar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$startControllableMitigation$8(Landroid/app/Activity;)V
    .locals 2

    const v0, 0x7f1000ce

    .line 572
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f10004f

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lnet/kdt/pojavlaunch/Tools;->dialog(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$startControllableMitigation$9(Ljava/lang/String;Ljava/io/File;)V
    .locals 2

    .line 576
    const-string v0, "Controllable detected! Starting mitigation thread"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    :try_start_0
    invoke-static {p1}, Lorg/apache/commons/io/FileUtils;->deleteDirectory(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 578
    :cond_0
    :goto_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1

    .line 582
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 583
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_0

    .line 584
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_0

    .line 585
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 586
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 595
    :cond_1
    const-string p1, "Success! Ending Controllable crash mitigation.."

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$startOldLegacy4JMitigation$11(Ljava/io/File;)Z
    .locals 1

    .line 623
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".jar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$startOldLegacy4JMitigation$12(Landroid/app/Activity;)V
    .locals 2

    const v0, 0x7f1000ce

    .line 641
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f100180

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lnet/kdt/pojavlaunch/Tools;->dialog(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$startOldLegacy4JMitigation$13(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 637
    const-string v0, "literal{SDL3 (isXander\'s libsdl4j)} isn\'t supported in this system. GLFW will be used instead."

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 638
    const-string p1, "Amethyst-Android: Broken version of Legacy4J (below 1.8.51.8.5.2537.1) detected! Force enabling SDL"

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 639
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools$SDL;->initializeControllerSubsystems()V

    .line 640
    new-instance p1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda17;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda17;-><init>(Landroid/app/Activity;)V

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 643
    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->oldL4JMitigationLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Logger;->removeLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V

    goto :goto_0

    .line 644
    :cond_0
    const-string p0, "Added SDL Controller Mappings"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 645
    const-string p0, "Amethyst-Android: Fixed version of Legacy4J (1.8.5.2537.1 or higher) detected! Have fun!"

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 646
    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->oldL4JMitigationLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Logger;->removeLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static launchMinecraft(Landroidx/appcompat/app/AppCompatActivity;Lnet/kdt/pojavlaunch/value/MinecraftAccount;Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;Ljava/lang/String;I)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 405
    invoke-static/range {p0 .. p0}, Lnet/kdt/pojavlaunch/Tools;->getFreeDeviceMemory(Landroid/content/Context;)I

    move-result v0

    .line 407
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is32BitsDevice()Z

    move-result v4

    const/4 v5, -0x1

    if-eqz v4, :cond_0

    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->getMaxContinuousAddressSpaceSize()I

    move-result v4

    goto :goto_0

    :cond_0
    const/4 v4, -0x1

    .line 408
    :goto_0
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Free RAM: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " Addressable: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "MemStat"

    invoke-static {v7, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-le v0, v4, :cond_1

    if-eq v4, v5, :cond_1

    const v0, 0x7f10001c

    move v0, v4

    const v4, 0x7f10001c

    goto :goto_1

    :cond_1
    const v4, 0x7f100131

    .line 416
    :goto_1
    sget v5, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    if-le v5, v0, :cond_2

    .line 418
    new-instance v5, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda24;

    invoke-direct {v5, v1, v4, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda24;-><init>(Landroidx/appcompat/app/AppCompatActivity;II)V

    .line 422
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v0

    invoke-static {v0, v1, v5}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->haltOnDialog(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 428
    :cond_2
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    .line 429
    invoke-static/range {p2 .. p2}, Lnet/kdt/pojavlaunch/Tools;->getGameDirPath(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)Ljava/io/File;

    move-result-object v4

    .line 430
    invoke-static {v1, v4}, Lnet/kdt/pojavlaunch/Tools;->startControllableMitigation(Landroid/app/Activity;Ljava/io/File;)V

    .line 431
    invoke-static {v1, v4}, Lnet/kdt/pojavlaunch/Tools;->startOldLegacy4JMitigation(Landroid/app/Activity;Ljava/io/File;)V

    .line 432
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->affectedByLTWRenderDistanceIssue()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 433
    new-instance v0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda25;

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda25;-><init>(Landroidx/appcompat/app/AppCompatActivity;)V

    .line 436
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v5

    invoke-static {v5, v1, v0}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->haltOnDialog(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 441
    :cond_3
    :try_start_0
    const-string v0, "renderDistance"

    const-string v5, "7"

    invoke-static {v0, v5}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->save()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 444
    const-string v5, "Tools"

    const-string v6, "Failed to fix render distance setting"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4
    :goto_2
    move/from16 v5, p4

    .line 449
    invoke-static {v2, v5}, Lnet/kdt/pojavlaunch/Tools;->pickRuntime(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->forceReread(Ljava/lang/String;)Lnet/kdt/pojavlaunch/multirt/Runtime;

    move-result-object v0

    .line 450
    invoke-static/range {p3 .. p3}, Lnet/kdt/pojavlaunch/Tools;->getVersionInfo(Ljava/lang/String;)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object v5

    .line 454
    invoke-static {v4}, Lnet/kdt/pojavlaunch/Tools;->disableSplash(Ljava/io/File;)V

    move-object/from16 v6, p1

    .line 455
    invoke-static {v6, v5, v4}, Lnet/kdt/pojavlaunch/Tools;->getMinecraftClientArgs(Lnet/kdt/pojavlaunch/value/MinecraftAccount;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/io/File;)[Ljava/lang/String;

    move-result-object v6

    .line 458
    invoke-static {v5}, Lnet/kdt/pojavlaunch/utils/OldVersionsUtils;->selectOpenGlVersion(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V

    .line 461
    invoke-static {v5, v3}, Lnet/kdt/pojavlaunch/Tools;->generateLaunchClasspath(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 463
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 465
    iget v9, v0, Lnet/kdt/pojavlaunch/multirt/Runtime;->javaVersion:I

    const/16 v10, 0x8

    const/4 v12, 0x0

    if-ne v9, v10, :cond_5

    const/4 v9, 0x1

    goto :goto_3

    :cond_5
    const/4 v9, 0x0

    :goto_3
    invoke-static {v8, v9, v1}, Lnet/kdt/pojavlaunch/Tools;->getCacioJavaArgs(Ljava/util/List;ZLandroid/app/Activity;)V

    .line 467
    iget-object v9, v5, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->logging:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;

    if-eqz v9, :cond_7

    .line 468
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v10, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/security/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v5, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->logging:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;

    iget-object v10, v10, Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;->client:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig$LoggingClientConfig;

    iget-object v10, v10, Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig$LoggingClientConfig;->file:Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;

    iget-object v10, v10, Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;->id:Ljava/lang/String;

    const-string v13, "client"

    const-string v14, "log4j-rce-patch"

    invoke-virtual {v10, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 469
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v10

    if-nez v10, :cond_6

    .line 470
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v10, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v5, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->logging:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;

    iget-object v10, v10, Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;->client:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig$LoggingClientConfig;

    iget-object v10, v10, Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig$LoggingClientConfig;->file:Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;

    iget-object v10, v10, Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;->id:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 472
    :cond_6
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v13, "-Dlog4j.configurationFile="

    invoke-direct {v10, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 475
    :cond_7
    new-instance v9, Ljava/io/File;

    sget-object v10, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "natives/"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v9, v10, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 476
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 479
    sget-object v13, Lnet/kdt/pojavlaunch/Tools;->lwjglNativesDir:Ljava/lang/String;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ":"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    sget-object v14, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v14

    if-eqz v14, :cond_8

    .line 484
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    .line 485
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 486
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "-Djna.boot.library.path="

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 488
    :cond_8
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v13, "-Djava.library.path="

    invoke-direct {v9, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 490
    invoke-static {v3, v4}, Lnet/kdt/pojavlaunch/Tools;->getMinecraftJVMArgs(Ljava/lang/String;Ljava/io/File;)[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 491
    const-string v3, "-cp"

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 495
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "-Dorg.lwjgl.librarypath="

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lnet/kdt/pojavlaunch/Tools;->lwjglNativesDir:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 501
    const-string v3, "-Dfml.ignoreInvalidMinecraftCertificates=true"

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 505
    const-string v3, "-Dimgui.library.name=imgui-java"

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 507
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "-DZstdNativePath="

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/libzstd-jni-1.5.7-6-dhcompat.so"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 510
    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->sodiumMods:[Ljava/lang/String;

    array-length v7, v3

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_4
    if-ge v9, v7, :cond_d

    aget-object v13, v3, v9

    .line 511
    sget-object v14, Lnet/kdt/pojavlaunch/Tools;->sodiumMods:[Ljava/lang/String;

    invoke-static {v14}, Lnet/kdt/pojavlaunch/Tools;->hasMods([Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_c

    .line 513
    new-instance v10, Ljava/io/File;

    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->getGameDir()Ljava/io/File;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v11, "config/"

    invoke-direct {v15, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "-mixins.properties"

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v14, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 515
    const-string v11, "mixin.features.buffer_builder.intrinsics=false"

    const-string v13, "mixin.features.chunk_rendering=false"

    filled-new-array {v11, v13}, [Ljava/lang/String;

    move-result-object v11

    .line 521
    :try_start_1
    const-string v13, "UTF-8"

    invoke-static {v10, v13}, Lorg/apache/commons/io/FileUtils;->readLines(Ljava/io/File;Ljava/lang/String;)Ljava/util/List;

    move-result-object v13
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    :catch_1
    const/4 v13, 0x0

    :goto_5
    if-nez v13, :cond_9

    .line 524
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    :cond_9
    const/4 v14, 0x0

    :goto_6
    const/4 v15, 0x2

    if-ge v14, v15, :cond_b

    .line 526
    aget-object v15, v11, v14

    .line 527
    invoke-interface {v13, v15}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_a

    .line 528
    invoke-interface {v13, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    add-int/lit8 v14, v14, 0x1

    goto :goto_6

    .line 532
    :cond_b
    :try_start_2
    invoke-static {v10, v13}, Lorg/apache/commons/io/FileUtils;->writeLines(Ljava/io/File;Ljava/util/Collection;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    const/4 v10, 0x1

    :cond_c
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_d
    if-eqz v10, :cond_e

    .line 538
    const-string v3, "-Dsodium.checks.issue2561=false"

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 539
    :cond_e
    iget-object v3, v5, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->mainClass:Ljava/lang/String;

    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 540
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v8, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 542
    sget-object v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CUSTOM_JAVA_ARGS:Ljava/lang/String;

    .line 543
    iget-object v5, v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    invoke-static {v5}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f

    iget-object v3, v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    .line 544
    :cond_f
    invoke-static/range {p0 .. p0}, Lnet/kdt/pojavlaunch/plugins/FFmpegPlugin;->discover(Landroid/content/Context;)V

    .line 545
    invoke-static {v1, v0, v4, v8, v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->launchJavaVM(Landroidx/appcompat/app/AppCompatActivity;Lnet/kdt/pojavlaunch/multirt/Runtime;Ljava/io/File;Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static launchModInstaller(Landroid/app/Activity;Landroid/net/Uri;)V
    .locals 2

    .line 1573
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1574
    const-string v1, "modUri"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1575
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static mcVersiontoInt(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 7

    .line 1889
    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x3

    .line 1890
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v0, :cond_0

    .line 1895
    :try_start_0
    const-string v5, "%3s"

    aget-object v6, p0, v3

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v6, v4, v2

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x20

    const/16 v6, 0x30

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    aput-object v4, p0, v3

    .line 1897
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, p0, v3
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1905
    :try_start_1
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 1906
    aget-object v4, p0, v3

    aput-object v4, v1, v3
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 1908
    :catch_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Tools(mcVersiontoInt): Invalid version string"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1900
    :catch_1
    const-string v4, "000"

    aput-object v4, v1, v3

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1911
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v0, v1, v2

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v1, v4

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x2

    aget-object v0, v1, v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static mesureTextviewHeight(Landroid/widget/TextView;)I
    .locals 2

    .line 1697
    invoke-virtual {p0}, Landroid/widget/TextView;->getWidth()I

    move-result v0

    const/high16 v1, -0x80000000

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    const/4 v1, 0x0

    .line 1698
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 1699
    invoke-virtual {p0, v0, v1}, Landroid/widget/TextView;->measure(II)V

    .line 1700
    invoke-virtual {p0}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result p0

    return p0
.end method

.method public static openPath(Landroid/content/Context;Ljava/io/File;Z)V
    .locals 3

    const v0, 0x7f1001e6

    .line 1678
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/provider/DocumentsContract;->buildDocumentUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1679
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->getMimeType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 1680
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    if-eqz p2, :cond_0

    .line 1682
    const-string p2, "android.intent.action.SEND"

    invoke-virtual {v2, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1683
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->getMimeType(Ljava/io/File;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1684
    const-string p2, "android.intent.extra.STREAM"

    invoke-virtual {v2, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto :goto_0

    .line 1686
    :cond_0
    const-string p2, "android.intent.action.VIEW"

    invoke-virtual {v2, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1687
    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    :goto_0
    const/4 p2, 0x1

    .line 1689
    invoke-virtual {v2, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 p2, 0x10000000

    .line 1690
    invoke-virtual {v2, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1691
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 1692
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static openURL(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 1152
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1153
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static pickRuntime(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;I)Ljava/lang/String;
    .locals 4

    .line 1630
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getSelectedRuntime(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)Ljava/lang/String;

    move-result-object v0

    .line 1631
    iget-object v1, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaDir:Ljava/lang/String;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->getRuntimeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1632
    invoke-static {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->read(Ljava/lang/String;)Lnet/kdt/pojavlaunch/multirt/Runtime;

    move-result-object v2

    if-eqz v0, :cond_0

    .line 1633
    iget v3, v2, Lnet/kdt/pojavlaunch/multirt/Runtime;->javaVersion:I

    if-eqz v3, :cond_0

    iget v2, v2, Lnet/kdt/pojavlaunch/multirt/Runtime;->javaVersion:I

    if-ge v2, p1, :cond_1

    .line 1634
    :cond_0
    invoke-static {p1}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getNearestJreName(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz v1, :cond_1

    .line 1636
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "amethyst://"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaDir:Ljava/lang/String;

    :cond_1
    return-object v0

    .line 1635
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Failed to autopick runtime!"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static preProcessLibraries([Lnet/kdt/pojavlaunch/value/DependentLibrary;)V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1167
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_6

    .line 1168
    aget-object v2, p0, v1

    .line 1169
    iget-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    aget-object v3, v3, v4

    const-string v5, "\\."

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1170
    iget-object v5, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v6, "net.java.dev.jna:jna:"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x5

    const/4 v7, 0x1

    const-string v8, "Library "

    if-eqz v5, :cond_1

    .line 1173
    aget-object v4, v3, v0

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-lt v4, v6, :cond_0

    aget-object v3, v3, v7

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0xd

    if-lt v3, v4, :cond_0

    goto/16 :goto_1

    .line 1174
    :cond_0
    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " has been changed to version 5.13.0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1175
    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->createLibraryInfo(Lnet/kdt/pojavlaunch/value/DependentLibrary;)V

    .line 1176
    const-string v3, "net.java.dev.jna:jna:5.13.0"

    iput-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    .line 1177
    iget-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    const-string v4, "net/java/dev/jna/jna/5.13.0/jna-5.13.0.jar"

    iput-object v4, v3, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->path:Ljava/lang/String;

    .line 1178
    iget-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    const-string v4, "1200e7ebeedbe0d10062093f32925a912020e747"

    iput-object v4, v3, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->sha1:Ljava/lang/String;

    .line 1179
    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    const-string v3, "https://repo1.maven.org/maven2/net/java/dev/jna/jna/5.13.0/jna-5.13.0.jar"

    iput-object v3, v2, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->url:Ljava/lang/String;

    goto/16 :goto_1

    .line 1180
    :cond_1
    iget-object v5, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v9, "com.github.oshi:oshi-core:"

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1184
    aget-object v5, v3, v0

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x6

    if-ne v5, v6, :cond_5

    aget-object v3, v3, v7

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-eq v3, v4, :cond_2

    goto/16 :goto_1

    .line 1185
    :cond_2
    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " has been changed to version 6.3.0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1186
    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->createLibraryInfo(Lnet/kdt/pojavlaunch/value/DependentLibrary;)V

    .line 1187
    const-string v3, "com.github.oshi:oshi-core:6.3.0"

    iput-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    .line 1188
    iget-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    const-string v4, "com/github/oshi/oshi-core/6.3.0/oshi-core-6.3.0.jar"

    iput-object v4, v3, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->path:Ljava/lang/String;

    .line 1189
    iget-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    const-string v4, "9e98cf55be371cafdb9c70c35d04ec2a8c2b42ac"

    iput-object v4, v3, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->sha1:Ljava/lang/String;

    .line 1190
    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    const-string v3, "https://repo1.maven.org/maven2/com/github/oshi/oshi-core/6.3.0/oshi-core-6.3.0.jar"

    iput-object v3, v2, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->url:Ljava/lang/String;

    goto :goto_1

    .line 1191
    :cond_3
    iget-object v4, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v5, "org.ow2.asm:asm-all:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 1195
    aget-object v3, v3, v0

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-lt v3, v6, :cond_4

    goto :goto_1

    .line 1196
    :cond_4
    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " has been changed to version 5.0.4"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1197
    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->createLibraryInfo(Lnet/kdt/pojavlaunch/value/DependentLibrary;)V

    .line 1198
    const-string v3, "org.ow2.asm:asm-all:5.0.4"

    iput-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const/4 v3, 0x0

    .line 1199
    iput-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->url:Ljava/lang/String;

    .line 1200
    iget-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    const-string v4, "org/ow2/asm/asm-all/5.0.4/asm-all-5.0.4.jar"

    iput-object v4, v3, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->path:Ljava/lang/String;

    .line 1201
    iget-object v3, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    const-string v4, "e6244859997b3d4237a552669279780876228909"

    iput-object v4, v3, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->sha1:Ljava/lang/String;

    .line 1202
    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    const-string v3, "https://repo1.maven.org/maven2/org/ow2/asm/asm-all/5.0.4/asm-all-5.0.4.jar"

    iput-object v3, v2, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->url:Ljava/lang/String;

    :cond_5
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method public static printLauncherInfo(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    .line 1412
    const-string v0, "Info: Launcher version: amethyst-legacy-20260731-56194e3-release-1.1.7"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 1413
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Info: Architecture: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lnet/kdt/pojavlaunch/Tools;->DEVICE_ARCHITECTURE:I

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Architecture;->archAsString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 1414
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Info: Device model: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 1415
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string/jumbo p2, "unavailable"

    :goto_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v0, v2

    const-string p2, "Info: Total RAM: %s MB"

    invoke-static {p2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 1416
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Info: Allocated RAM: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "MB"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 1417
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Info: API version: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 1418
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Info: Selected Minecraft version: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 1419
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Info: Custom Java arguments: \""

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 1420
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->getGlInfo()Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    move-result-object p0

    .line 1421
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Info: Graphics device: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->vendor:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->renderer:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " (OpenGL ES "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->glesMajorVersion:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    return-void
.end method

.method public static printToString(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 1036
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 1037
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 1038
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 1039
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 1040
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static pxToDp(F)F
    .locals 1

    .line 1015
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p0, v0

    return p0
.end method

.method public static read(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1387
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static read(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1377
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0}, Lorg/apache/commons/io/IOUtils;->toString(Ljava/io/InputStream;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    .line 1378
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object v0
.end method

.method public static read(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1383
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static releaseRenderersCache()V
    .locals 1

    const/4 v0, 0x0

    .line 1778
    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->sCompatibleRenderers:Lnet/kdt/pojavlaunch/Tools$RenderersList;

    .line 1779
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method

.method public static removeCurrentFragment(Landroidx/fragment/app/FragmentActivity;)V
    .locals 0

    .line 1524
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method public static runMethodbyReflection(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 1930
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const/4 v0, 0x0

    .line 1931
    invoke-virtual {p0, p1, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const/4 p1, 0x1

    .line 1932
    invoke-virtual {p0, p1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1933
    invoke-virtual {p0, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static runOnUiThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 1626
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->MAIN_HANDLER:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static setFullscreen(Landroid/app/Activity;Z)V
    .locals 2

    .line 961
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 962
    new-instance v1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;ZLandroid/view/View;)V

    .line 980
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    .line 981
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p0

    invoke-interface {v1, p0}, Landroid/view/View$OnSystemUiVisibilityChangeListener;->onSystemUiVisibilityChange(I)V

    return-void
.end method

.method public static shareLog(Landroid/content/Context;)V
    .locals 3

    .line 1644
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    const-string v2, "latestlog.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lnet/kdt/pojavlaunch/Tools;->openPath(Landroid/content/Context;Ljava/io/File;Z)V

    return-void
.end method

.method public static shouldUseUBWC()Z
    .locals 3

    const/4 v0, 0x0

    .line 259
    :try_start_0
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v2, "samsung"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    .line 260
    const-string v2, "ro.build.version.oneui"

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->systemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticBackport6;->m(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    if-eqz v1, :cond_0

    .line 261
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->isAdreno740()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

.method private static showError(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZ)V
    .locals 8

    .line 1064
    instance-of v0, p3, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;

    if-eqz v0, :cond_0

    .line 1065
    check-cast p3, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;

    invoke-static {p3}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->execute(Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;)V

    return-void

    .line 1068
    :cond_0
    invoke-virtual {p3}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1070
    new-instance v7, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;

    move-object v0, v7

    move v1, p5

    move-object v2, p3

    move-object v3, p2

    move-object v4, p0

    move v5, p1

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;-><init>(ZLjava/lang/Throwable;Ljava/lang/String;Landroid/content/Context;IZ)V

    .line 1104
    instance-of p1, p0, Landroid/app/Activity;

    if-eqz p1, :cond_1

    .line 1105
    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 1107
    :cond_1
    invoke-interface {v7}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method public static showError(Landroid/content/Context;ILjava/lang/Throwable;)V
    .locals 6

    .line 1051
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v1, 0x7f1000be

    move-object v0, p0

    move-object v3, p2

    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZ)V

    return-void
.end method

.method public static showError(Landroid/content/Context;ILjava/lang/Throwable;Z)V
    .locals 6

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move v4, p3

    .line 1060
    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZ)V

    return-void
.end method

.method public static showError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v1, 0x7f1000be

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    .line 1054
    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZ)V

    return-void
.end method

.method public static showError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;Z)V
    .locals 6

    const v1, 0x7f1000be

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    .line 1057
    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZ)V

    return-void
.end method

.method public static showError(Landroid/content/Context;Ljava/lang/Throwable;)V
    .locals 1

    const/4 v0, 0x0

    .line 1044
    invoke-static {p0, p1, v0}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;Z)V

    return-void
.end method

.method public static showError(Landroid/content/Context;Ljava/lang/Throwable;Z)V
    .locals 6

    const/4 v2, 0x0

    const/4 v5, 0x0

    const v1, 0x7f1000be

    move-object v0, p0

    move-object v3, p1

    move v4, p2

    .line 1048
    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZ)V

    return-void
.end method

.method public static showErrorRemote(Landroid/content/Context;ILjava/lang/Throwable;)V
    .locals 0

    .line 1123
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static showErrorRemote(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 1131
    new-instance v0, Lnet/kdt/pojavlaunch/ShowErrorActivity$RemoteErrorTask;

    invoke-direct {v0, p1, p0}, Lnet/kdt/pojavlaunch/ShowErrorActivity$RemoteErrorTask;-><init>(Ljava/lang/Throwable;Ljava/lang/String;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->execute(Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;)V

    return-void
.end method

.method public static showErrorRemote(Ljava/lang/Throwable;)V
    .locals 1

    const/4 v0, 0x0

    .line 1120
    invoke-static {v0, p0}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private static splitAndFilterEmpty(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 864
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 865
    const-string v1, " "

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    .line 866
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 867
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 871
    :cond_1
    new-array p0, v2, [Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private static startControllableMitigation(Landroid/app/Activity;Ljava/io/File;)V
    .locals 5

    .line 557
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/controllable_natives/SDL"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 559
    new-instance v1, Ljava/io/File;

    const-string v2, "mods"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 560
    new-instance p1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda13;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda13;-><init>()V

    invoke-virtual {v1, p1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 562
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 563
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 564
    const-string v4, "controllable"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 571
    new-instance p1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda14;-><init>(Landroid/app/Activity;)V

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 574
    new-instance p0, Ljava/lang/Thread;

    new-instance p1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda15;

    const-string v1, "ControllableMitigation"

    invoke-direct {p1, v1, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda15;-><init>(Ljava/lang/String;Ljava/io/File;)V

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 597
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 598
    new-instance p1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda16;

    invoke-direct {p1, p0, v1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda16;-><init>(Ljava/lang/Thread;Ljava/lang/String;)V

    sput-object p1, Lnet/kdt/pojavlaunch/Tools;->controllableMitigationLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

    .line 606
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Logger;->addLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private static startOldLegacy4JMitigation(Landroid/app/Activity;Ljava/io/File;)V
    .locals 4

    .line 622
    new-instance v0, Ljava/io/File;

    const-string v1, "mods"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 623
    new-instance p1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda28;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda28;-><init>()V

    invoke-virtual {v0, p1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 625
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 626
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 627
    const-string v3, "Legacy4J"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 634
    const-string p1, "OldLegacy4JMitigation"

    .line 635
    const-string v0, "Legacy4J detected!"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    new-instance p1, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda29;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda29;-><init>(Landroid/app/Activity;)V

    sput-object p1, Lnet/kdt/pojavlaunch/Tools;->oldL4JMitigationLogListener:Lnet/kdt/pojavlaunch/Logger$eventLogListener;

    .line 649
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Logger;->addLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public static swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/fragment/app/FragmentActivity;",
            "Ljava/lang/Class<",
            "+",
            "Landroidx/fragment/app/Fragment;",
            ">;",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 1511
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    const/4 v0, 0x1

    .line 1512
    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentTransaction;->setReorderingAllowed(Z)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 1513
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    const v0, 0x7f0a008c

    .line 1514
    invoke-virtual {p0, v0, p1, p3, p2}, Landroidx/fragment/app/FragmentTransaction;->replace(ILjava/lang/Class;Landroid/os/Bundle;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method public static switchDemo(Z)V
    .locals 1

    if-eqz p0, :cond_0

    .line 1802
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/demo/.minecraft"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    goto :goto_0

    .line 1804
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/.minecraft"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    .line 1806
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/versions"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    .line 1807
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/libraries"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_LIBRARY:Ljava/lang/String;

    .line 1808
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/assets"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/Tools;->ASSETS_PATH:Ljava/lang/String;

    .line 1809
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/resources"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/Tools;->OBSOLETE_RESOURCES_PATH:Ljava/lang/String;

    return-void
.end method

.method private static systemPropertiesGet(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/ClassNotFoundException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 226
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    .line 227
    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "get"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 228
    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v4

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static updateWindowSize(Landroid/app/Activity;)V
    .locals 4

    .line 987
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getDisplayMetrics(Landroid/app/Activity;)Landroid/util/DisplayMetrics;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    const v0, 0x7f0a00b7

    .line 989
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 992
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 993
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    .line 994
    const-string v1, "Tools"

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    .line 995
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Using dimension_tracker for display dimensions; W="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " H="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 996
    sput v0, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    .line 997
    sput p0, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    return-void

    .line 1000
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    const-string v0, "Dimension tracker detected but dimensions out of date. Please check usage."

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1004
    :cond_1
    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    sput p0, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    .line 1005
    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    sput p0, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    return-void
.end method

.method public static write(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1391
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1392
    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureParentDirectory(Ljava/io/File;)V

    .line 1393
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1394
    :try_start_0
    invoke-static {p1, p0}, Lorg/apache/commons/io/IOUtils;->write(Ljava/lang/String;Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1395
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 1393
    :try_start_1
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method
