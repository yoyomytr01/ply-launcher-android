.class public Lnet/kdt/pojavlaunch/utils/JREUtils;
.super Ljava/lang/Object;
.source "JREUtils.java"


# static fields
.field private static final EGL_OPENGL_ES2_BIT:I = 0x4

.field private static final EGL_OPENGL_ES3_BIT_KHR:I = 0x40

.field private static final EGL_OPENGL_ES_BIT:I = 0x1

.field public static LD_LIBRARY_PATH:Ljava/lang/String;

.field public static jvmLibraryPath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 582
    const-string v0, "exithook"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 583
    const-string v0, "pojavexec"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 584
    const-string v0, "pojavexec_awt"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native chdir(Ljava/lang/String;)I
.end method

.method public static native dlopen(Ljava/lang/String;)Z
.end method

.method public static findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 45
    const-string v0, "LD_LIBRARY_PATH"

    invoke-static {v0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    .line 47
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/utils/JREUtils;->LD_LIBRARY_PATH:Ljava/lang/String;

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    .line 48
    invoke-static {v0, v1, v2}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 51
    invoke-virtual {v0}, Landroid/system/ErrnoException;->printStackTrace()V

    :cond_0
    :goto_0
    return-object p0

    .line 55
    :cond_1
    invoke-static {v0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 56
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 58
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return-object p0
.end method

.method public static getDetectedVersion()I
    .locals 1

    .line 570
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->getGlInfo()Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    move-result-object v0

    iget v0, v0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->glesMajorVersion:I

    return v0
.end method

.method public static getJavaArgs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 386
    invoke-static/range {p2 .. p2}, Lnet/kdt/pojavlaunch/utils/JREUtils;->parseJavaArguments(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 388
    new-instance v1, Ljava/io/File;

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    const-string v3, "resolv.conf"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 390
    new-instance v2, Ljava/util/ArrayList;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "-Djava.home="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v4, p1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "-Djava.io.tmpdir="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    .line 392
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "-Djna.boot.library.path="

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v6, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "-Duser.home="

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v8, "-Duser.language="

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string/jumbo v8, "user.language"

    .line 395
    invoke-static {v8}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "-Dos.version=Android-"

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v9, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "-Dpojav.path.minecraft="

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v9, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "-Dpojav.path.private.account="

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v9, Lnet/kdt/pojavlaunch/Tools;->DIR_ACCOUNT_NEW:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "-Duser.timezone="

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 400
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "-Dglfwstub.windowWidth="

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v9, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v9, v9, Landroid/util/DisplayMetrics;->widthPixels:I

    sget v14, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    .line 408
    invoke-static {v9, v14}, Lnet/kdt/pojavlaunch/Tools;->getDisplayFriendlyRes(IF)I

    move-result v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "-Dglfwstub.windowHeight="

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v9, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v9, v9, Landroid/util/DisplayMetrics;->heightPixels:I

    sget v14, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    .line 409
    invoke-static {v9, v14}, Lnet/kdt/pojavlaunch/Tools;->getDisplayFriendlyRes(IF)I

    move-result v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v9, "-Dext.net.resolvPath="

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "-Dnet.minecraft.clientmodname="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    const-string v22, "-Dloader.disable_forked_guis=true"

    const-string v23, "-Djdk.lang.Process.launchMechanism=FORK"

    const-string v9, "-Dos.name=Linux"

    const-string v14, "-Dorg.lwjgl.vulkan.libname=libvulkan.so"

    const-string v17, "-Dglfwstub.initEgl=false"

    const-string v19, "-Dlog4j2.formatMsgNoLookups=true"

    const-string v21, "-Dfml.earlyprogresswindow=false"

    filled-new-array/range {v4 .. v23}, [Ljava/lang/String;

    move-result-object v1

    .line 390
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 419
    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ARC_CAPES:Z

    if-eqz v1, :cond_0

    .line 420
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "-javaagent:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    const-string v5, "arc_dns_injector/arc_dns_injector.jar"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "=23.95.137.176"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 422
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 423
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/16 v4, 0x3d

    .line 424
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 426
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 427
    invoke-virtual {v6, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 435
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Arg skipped: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ArgProcessor"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 433
    :cond_2
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 439
    :cond_3
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method private static hasExtension(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 557
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    :goto_0
    if-ltz v0, :cond_2

    .line 560
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v0, v1

    .line 561
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eq v0, v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x20

    if-ne v1, v2, :cond_0

    goto :goto_1

    .line 564
    :cond_0
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static initJavaRuntime(Ljava/lang/String;)V
    .locals 2

    .line 80
    const-string v0, "libjli.so"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    .line 81
    const-string v0, "libjvm.so"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 82
    const-string v0, "DynamicLoader"

    const-string v1, "Failed to load with no path, trying with full path"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/utils/JREUtils;->jvmLibraryPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/libjvm.so"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    .line 85
    :cond_0
    const-string v0, "libverify.so"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    .line 86
    const-string v0, "libjava.so"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    .line 88
    const-string v0, "libnet.so"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    .line 89
    const-string v0, "libnio.so"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    .line 90
    const-string v0, "libawt.so"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    .line 91
    const-string v0, "libawt_headless.so"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    .line 92
    const-string v0, "libfreetype.so"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    .line 93
    const-string v0, "libfontmanager.so"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    .line 94
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIRNAME_HOME_JRE:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->locateLibs(Ljava/io/File;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 95
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    goto :goto_0

    .line 97
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/libopenal.so"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    return-void
.end method

.method public static native initializeHooks()V
.end method

.method static synthetic lambda$launchJavaVM$0(Landroidx/appcompat/app/AppCompatActivity;)V
    .locals 3

    .line 358
    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const v0, 0x7f100023

    invoke-virtual {p0, v0, v1}, Landroidx/appcompat/app/AppCompatActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$launchJavaVM$1(Landroidx/appcompat/app/AppCompatActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 372
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->shareLog(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$launchJavaVM$2(Landroidx/appcompat/app/AppCompatActivity;ILnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;Landroidx/appcompat/app/AlertDialog$Builder;)V
    .locals 1

    .line 371
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const p1, 0x7f10012f

    invoke-virtual {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lnet/kdt/pojavlaunch/utils/JREUtils$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/utils/JREUtils$$ExternalSyntheticLambda2;-><init>(Landroidx/appcompat/app/AppCompatActivity;)V

    const p0, 0x7f1000f1

    .line 372
    invoke-virtual {p1, p0, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    return-void
.end method

.method public static launchJavaVM(Landroidx/appcompat/app/AppCompatActivity;Lnet/kdt/pojavlaunch/multirt/Runtime;Ljava/io/File;Ljava/util/List;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/appcompat/app/AppCompatActivity;",
            "Lnet/kdt/pojavlaunch/multirt/Runtime;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 304
    const-string v0, "POJAVEXEC_EGL"

    iget-object v1, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getRuntimeHome(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 306
    invoke-static {p1, v1}, Lnet/kdt/pojavlaunch/utils/JREUtils;->relocateLibPath(Lnet/kdt/pojavlaunch/multirt/Runtime;Ljava/lang/String;)V

    .line 308
    invoke-static {p0, v1}, Lnet/kdt/pojavlaunch/utils/JREUtils;->setJavaEnvironment(Landroid/app/Activity;Ljava/lang/String;)V

    .line 309
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/JREUtils;->loadGraphicsLibrary()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    .line 314
    :try_start_0
    const-string v3, "SDL_OPENGL_LIBRARY"

    invoke-static {v3, p1, v2}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 315
    :cond_0
    invoke-static {v0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 316
    const-string v3, "SDL_EGL_LIBRARY"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v2}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 318
    :catch_0
    const-string v0, "RENDER_LIBRARY"

    const-string v2, "Failed to load set SDL env vars"

    invoke-static {v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    :cond_1
    :goto_0
    invoke-static {p0, v1, p4}, Lnet/kdt/pojavlaunch/utils/JREUtils;->getJavaArgs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p4

    .line 324
    const-string v0, "-Xms"

    invoke-static {p4, v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 325
    const-string v2, "-Xmx"

    invoke-static {p4, v2}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 326
    const-string v3, "-d32"

    invoke-static {p4, v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 327
    const-string v3, "-d64"

    invoke-static {p4, v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 328
    const-string v3, "-Xint"

    invoke-static {p4, v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 329
    const-string v3, "-XX:+UseTransparentHugePages"

    invoke-static {p4, v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 330
    const-string v3, "-XX:+UseLargePagesInMetaspace"

    invoke-static {p4, v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 331
    const-string v3, "-XX:+UseLargePages"

    invoke-static {p4, v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 332
    const-string v3, "-Dorg.lwjgl.opengl.libname"

    invoke-static {p4, v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 334
    const-string v3, "-Dorg.lwjgl.freetype.libname"

    invoke-static {p4, v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 336
    const-string v3, "-XX:ActiveProcessorCount"

    invoke-static {p4, v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->purgeArg(Ljava/util/List;Ljava/lang/String;)V

    .line 339
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "M"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 340
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 341
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "-Dorg.lwjgl.opengl.libname="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 345
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "-Dorg.lwjgl.freetype.libname="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->lwjglNativesDir:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/libfreetype.so"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 347
    const-string p1, "-Dorg.lwjgl.spvc.libname=spirv-cross-c-shared"

    invoke-interface {p4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 350
    const-string p1, "-Dorg.lwjgl.system.allocator=system"

    invoke-interface {p4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 353
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "-XX:ActiveProcessorCount="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 355
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "-javaagent:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    const-string v3, "methods_injector_agent/methods_injector_agent.jar"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 357
    invoke-interface {p4, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 358
    new-instance p1, Lnet/kdt/pojavlaunch/utils/JREUtils$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/utils/JREUtils$$ExternalSyntheticLambda0;-><init>(Landroidx/appcompat/app/AppCompatActivity;)V

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 359
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p1, p3}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 361
    invoke-static {v1}, Lnet/kdt/pojavlaunch/utils/JREUtils;->initJavaRuntime(Ljava/lang/String;)V

    .line 362
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getApplication()Landroid/app/Application;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/JREUtils;->setupExitMethod(Landroid/content/Context;)V

    .line 363
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/JREUtils;->initializeHooks()V

    if-nez p2, :cond_3

    .line 364
    sget-object p1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    goto :goto_1

    :cond_3
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/JREUtils;->chdir(Ljava/lang/String;)I

    .line 365
    const-string p1, "java"

    const/4 p2, 0x0

    invoke-interface {p4, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 367
    new-array p1, p2, [Ljava/lang/String;

    invoke-interface {p4, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-static {p1}, Lcom/oracle/dalvik/VMLauncher;->launchJVM([Ljava/lang/String;)I

    move-result p1

    .line 368
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Java Exit code: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    if-eqz p1, :cond_4

    .line 370
    new-instance p2, Lnet/kdt/pojavlaunch/utils/JREUtils$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1}, Lnet/kdt/pojavlaunch/utils/JREUtils$$ExternalSyntheticLambda1;-><init>(Landroidx/appcompat/app/AppCompatActivity;I)V

    .line 374
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    invoke-static {p1, p0, p2}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->haltOnDialog(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)Z

    .line 376
    :cond_4
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->fullyExit()V

    return-void
.end method

.method public static loadGraphicsLibrary()Ljava/lang/String;
    .locals 8

    .line 504
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 506
    :cond_0
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "opengles2"

    const-string v3, "opengles_mobileglues"

    const/4 v4, 0x1

    const/4 v5, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "opengles3"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x6

    goto :goto_0

    :sswitch_1
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x5

    goto :goto_0

    :sswitch_2
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v5, 0x4

    goto :goto_0

    :sswitch_3
    const-string/jumbo v1, "vulkan_zink"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v5, 0x3

    goto :goto_0

    :sswitch_4
    const-string v1, "opengles3_ltw"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_5
    const-string v1, "opengles2_5"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v5, 0x1

    goto :goto_0

    :sswitch_6
    const-string v1, "opengles3_desktopgl_zink_kopper"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v5, 0x0

    .line 516
    :goto_0
    const-string v0, "RENDER_LIBRARY"

    const-string v1, "libng_gl4es.so"

    packed-switch v5, :pswitch_data_0

    const-string v5, "No renderer selected, defaulting to opengles2"

    invoke-static {v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 512
    :pswitch_0
    const-string v5, "libmobileglues.so"

    goto :goto_2

    .line 511
    :pswitch_1
    const-string v5, "libOSMesa.so"

    goto :goto_2

    .line 514
    :pswitch_2
    const-string v5, "libltw.so"

    goto :goto_2

    :goto_1
    :pswitch_3
    move-object v5, v1

    goto :goto_2

    .line 513
    :pswitch_4
    const-string v5, "libglxshim.so"

    .line 521
    :goto_2
    sget-object v6, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 523
    :try_start_0
    const-string v3, "MG_DIR_PATH"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/MobileGlues"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6, v4}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 524
    const-string v3, "POJAVEXEC_EGL"

    invoke-static {v3, v5, v4}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 526
    :catch_0
    const-string v3, "Failed to load MobileGlues settings"

    invoke-static {v0, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    :cond_8
    :goto_3
    invoke-static {v5}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-static {v5}, Lnet/kdt/pojavlaunch/utils/JREUtils;->findInLdLibPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 531
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to load renderer "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ". Falling back to Krypton Wrapper"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    sput-object v2, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    .line 534
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/libng_gl4es.so"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->dlopen(Ljava/lang/String;)Z

    goto :goto_4

    :cond_9
    move-object v1, v5

    :goto_4
    return-object v1

    :sswitch_data_0
    .sparse-switch
        -0x6fe3d603 -> :sswitch_6
        -0x68425f55 -> :sswitch_5
        -0x6118e99a -> :sswitch_4
        0xb5cfbc0 -> :sswitch_3
        0x18eb15da -> :sswitch_2
        0x5c984e35 -> :sswitch_1
        0x5c984e36 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method public static locateLibs(Ljava/io/File;)Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 66
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 68
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 69
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".so"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 70
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 71
    :cond_0
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 72
    invoke-static {v3}, Lnet/kdt/pojavlaunch/utils/JREUtils;->locateLibs(Ljava/io/File;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static parseJavaArguments(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 452
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 453
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v2, " "

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 455
    const-string v10, "-javaagent:"

    const-string v11, "-verbose"

    const-string v4, "-XX:-"

    const-string v5, "-XX:+"

    const-string v6, "-XX:"

    const-string v7, "--"

    const-string v8, "-D"

    const-string v9, "-X"

    filled-new-array/range {v4 .. v11}, [Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    :goto_0
    const/16 v5, 0x8

    if-ge v4, v5, :cond_8

    .line 456
    aget-object v6, v2, v4

    .line 458
    :goto_1
    invoke-virtual {p0, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    const/4 v8, -0x1

    if-ne v7, v8, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v9, 0x0

    const/4 v10, -0x1

    :goto_2
    if-ge v9, v5, :cond_3

    .line 462
    aget-object v11, v2, v9

    .line 463
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v12, v7

    invoke-virtual {p0, v11, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v11

    if-ne v11, v8, :cond_1

    goto :goto_3

    :cond_1
    if-ne v10, v8, :cond_2

    move v10, v11

    goto :goto_3

    .line 469
    :cond_2
    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    :goto_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_3
    if-ne v10, v8, :cond_4

    .line 472
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v10

    .line 475
    :cond_4
    invoke-virtual {p0, v7, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 476
    invoke-virtual {p0, v7, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/16 v8, 0x3d

    .line 479
    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v8

    if-ne v9, v8, :cond_7

    .line 480
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-lez v8, :cond_6

    add-int/lit8 v8, v8, -0x1

    .line 482
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 484
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v9, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x2c

    if-eq v10, v11, :cond_5

    const-string v10, ","

    .line 485
    invoke-virtual {v7, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 486
    :cond_5
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v8, v7}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 490
    :cond_6
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 492
    :cond_7
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Removed improper arguments: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "JAVA ARGS PARSER"

    invoke-static {v8, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    :cond_8
    return-object v0
.end method

.method private static purgeArg(Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 546
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 547
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 548
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 549
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static readCustomEnv(Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 291
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    const-string v2, "custom_env.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 293
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 295
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 297
    const-string v2, "="

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    .line 298
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 300
    :cond_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    :cond_1
    return-void
.end method

.method public static redirectAndPrintJRELog()V
    .locals 2

    .line 102
    const-string v0, "jrelog"

    const-string v1, "Log starts here"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lnet/kdt/pojavlaunch/utils/JREUtils$1;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/utils/JREUtils$1;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 141
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 142
    const-string v0, "jrelog-logcat"

    const-string v1, "Logcat thread started"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static native releaseBridgeWindow()V
.end method

.method public static relocateLibPath(Lnet/kdt/pojavlaunch/multirt/Runtime;Ljava/lang/String;)V
    .locals 8

    .line 147
    iget-object p0, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->arch:Ljava/lang/String;

    .line 148
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Architecture;->archAsInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 149
    const-string p0, "i386/i486/i586"

    .line 152
    :cond_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 153
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "lib/"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 155
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lnet/kdt/pojavlaunch/Tools;->DIRNAME_HOME_JRE:Ljava/lang/String;

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 159
    :cond_2
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is64BitsDevice()Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "lib64"

    goto :goto_1

    :cond_3
    const-string p0, "lib"

    .line 160
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 161
    sget-boolean v3, Lnet/kdt/pojavlaunch/plugins/FFmpegPlugin;->isAvailable:Z

    if-eqz v3, :cond_4

    .line 162
    sget-object v3, Lnet/kdt/pojavlaunch/plugins/FFmpegPlugin;->libraryPath:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    :cond_4
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIRNAME_HOME_JRE:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/jli:"

    .line 166
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lnet/kdt/pojavlaunch/Tools;->DIRNAME_HOME_JRE:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":/system/"

    .line 167
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":/vendor/"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/hw:"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    .line 171
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->sLwjglVersion:Ljava/lang/String;

    if-nez p0, :cond_5

    const-string p0, "3.3.3"

    goto :goto_2

    :cond_5
    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->sLwjglVersion:Ljava/lang/String;

    .line 174
    :goto_2
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->getDeviceArchitecture()I

    move-result p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Architecture;->archAsStringAndroid(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    aput-object v3, v0, v2

    const/4 v2, 0x1

    aput-object p0, v0, v2

    const/4 p0, 0x2

    aput-object p1, v0, p0

    const-string p0, ":%s/lwjgl-%s-natives/%s"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/utils/JREUtils;->LD_LIBRARY_PATH:Ljava/lang/String;

    return-void
.end method

.method public static native renderAWTScreenFrame()[I
.end method

.method public static setJavaEnvironment(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 179
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    .line 180
    const-string v0, "POJAV_NATIVEDIR"

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->NATIVE_LIB_DIR:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    const-string v0, "JAVA_HOME"

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    const-string v0, "HOME"

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMPDIR"

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    const-string v0, "LIBGL_MIPMAP"

    const-string v1, "3"

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    const-string v0, "LIBGL_NOERROR"

    const-string v2, "1"

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    const-string v0, "LIBGL_NOINTOVLHACK"

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    const-string v0, "LIBGL_NORMALIZE"

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DUMP_SHADERS:Z

    if-eqz v0, :cond_0

    .line 196
    const-string v0, "LIBGL_VGPU_DUMP"

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    :cond_0
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_VSYNC_IN_ZINK:Z

    if-eqz v0, :cond_1

    .line 198
    const-string v0, "POJAV_VSYNC_IN_ZINK"

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    :cond_1
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->deviceHasHangingLinker()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 200
    const-string v0, "POJAV_EMUI_ITERATOR_MITIGATE"

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    :cond_2
    const-string v0, "open_gl_version"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "LIBGL_ES"

    invoke-interface {p0, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_FORCE_VSYNC:Z

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    const-string v4, "FORCE_VSYNC"

    invoke-interface {p0, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v4, "MESA_GLSL_CACHE_DIR"

    invoke-interface {p0, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    const-string v0, "force_glsl_extensions_warn"

    const-string/jumbo v4, "true"

    invoke-interface {p0, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    const-string v0, "allow_higher_compat_version"

    invoke-interface {p0, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    const-string v0, "allow_glsl_extension_directive_midshader"

    invoke-interface {p0, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    const-string v0, "MESA_LOADER_DRIVER_OVERRIDE"

    const-string/jumbo v4, "zink"

    invoke-interface {p0, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    new-instance v0, Ljava/io/File;

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    const-string v6, ".virgl_test"

    invoke-direct {v0, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v5, "VTEST_SOCKET_NAME"

    invoke-interface {p0, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    const-string v0, "LD_LIBRARY_PATH"

    sget-object v5, Lnet/kdt/pojavlaunch/utils/JREUtils;->LD_LIBRARY_PATH:Ljava/lang/String;

    invoke-interface {p0, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/bin:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "PATH"

    invoke-static {v5}, Landroid/system/Os;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    sget-boolean v0, Lnet/kdt/pojavlaunch/plugins/FFmpegPlugin;->isAvailable:Z

    if-eqz v0, :cond_3

    .line 218
    const-string v0, "POJAV_FFMPEG_PATH"

    sget-object v5, Lnet/kdt/pojavlaunch/plugins/FFmpegPlugin;->executablePath:Ljava/lang/String;

    invoke-interface {p0, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    :cond_3
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    const-string v5, "2"

    if-eqz v0, :cond_8

    .line 222
    const-string v0, "AMETHYST_RENDERER"

    sget-object v6, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    invoke-interface {p0, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    const-string v6, "opengles3_ltw"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v6, "POJAVEXEC_EGL"

    if-eqz v0, :cond_4

    .line 224
    invoke-interface {p0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    const-string v0, "libltw.so"

    invoke-interface {p0, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    :cond_4
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    const-string v7, "opengles_mobileglues"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 228
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/MobileGlues"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v7, "MG_DIR_PATH"

    invoke-interface {p0, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    const-string v0, "libmobileglues.so"

    invoke-interface {p0, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    :cond_5
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    const-string v7, "opengles2"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 232
    invoke-interface {p0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    :cond_6
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    const-string v7, "opengles3_desktopgl_zink_kopper"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 235
    const-string v0, "libEGL_mesa.so"

    invoke-interface {p0, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->shouldUseUBWC()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "FD_DEV_FEATURES"

    const-string v6, "enable_tp_ubwc_flag_hint=1"

    invoke-interface {p0, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    :cond_7
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 240
    const-string v0, "MESA_GL_VERSION_OVERRIDE"

    const-string v4, "4.6COMPAT"

    invoke-interface {p0, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    const-string v0, "MESA_GLSL_VERSION_OVERRIDE"

    const-string v4, "460"

    invoke-interface {p0, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    :cond_8
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BIG_CORE_AFFINITY:Z

    if-eqz v0, :cond_9

    const-string v0, "POJAV_BIG_CORE_AFFINITY"

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    :cond_9
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    if-lez v0, :cond_a

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    goto :goto_0

    :cond_a
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "AWTSTUB_WIDTH"

    invoke-interface {p0, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    if-lez v0, :cond_b

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    goto :goto_1

    :cond_b
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "AWTSTUB_HEIGHT"

    invoke-interface {p0, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->getGlInfo()Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    move-result-object v0

    .line 250
    invoke-interface {p0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e

    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    if-eqz v4, :cond_e

    .line 251
    iget v4, v0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->glesMajorVersion:I

    .line 252
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "GLES version detected: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "glesDetect"

    invoke-static {v7, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v6, 0x3

    if-ge v4, v6, :cond_c

    .line 256
    invoke-interface {p0, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 257
    :cond_c
    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    const-string v5, "opengles"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 258
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    const-string v4, ""

    invoke-virtual {v1, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "_5"

    invoke-virtual {v1, v5, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 262
    :cond_d
    invoke-interface {p0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    :cond_e
    :goto_2
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->isAdreno()Z

    move-result v0

    if-eqz v0, :cond_f

    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ZINK_PREFER_SYSTEM_DRIVER:Z

    if-nez v0, :cond_f

    .line 267
    const-string v0, "POJAV_LOAD_TURNIP"

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    :cond_f
    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->readCustomEnv(Ljava/util/Map;)V

    .line 272
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 273
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Added custom env: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 275
    :try_start_0
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 277
    const-string v1, "JREUtils"

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 281
    :cond_10
    new-instance p0, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIRNAME_HOME_JRE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/server/libjvm.so"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lnet/kdt/pojavlaunch/Tools;->DIRNAME_HOME_JRE:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_11

    const-string p0, "server"

    goto :goto_4

    :cond_11
    const-string p0, "client"

    :goto_4
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/utils/JREUtils;->jvmLibraryPath:Ljava/lang/String;

    .line 283
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Base LD_LIBRARY_PATH: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Lnet/kdt/pojavlaunch/utils/JREUtils;->LD_LIBRARY_PATH:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DynamicLoader"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Internal LD_LIBRARY_PATH: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lnet/kdt/pojavlaunch/utils/JREUtils;->jvmLibraryPath:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lnet/kdt/pojavlaunch/utils/JREUtils;->LD_LIBRARY_PATH:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Lnet/kdt/pojavlaunch/utils/JREUtils;->jvmLibraryPath:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lnet/kdt/pojavlaunch/utils/JREUtils;->LD_LIBRARY_PATH:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->setLdLibraryPath(Ljava/lang/String;)V

    return-void
.end method

.method public static native setLdLibraryPath(Ljava/lang/String;)V
.end method

.method public static native setupBridgeWindow(Ljava/lang/Object;)V
.end method

.method public static native setupExitMethod(Landroid/content/Context;)V
.end method
