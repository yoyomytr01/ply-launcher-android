.class public Lnet/kdt/pojavlaunch/PojavApplication;
.super Landroid/app/Application;
.source "PojavApplication.java"


# static fields
.field public static final CRASH_REPORT_TAG:Ljava/lang/String; = "PojavCrashReport"

.field public static final sExecutorService:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 29
    new-instance v7, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v1, 0x4

    const/4 v2, 0x4

    const-wide/16 v3, 0x1f4

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    sput-object v7, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 95
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/LocaleUtils;->setLocale(Landroid/content/Context;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method synthetic lambda$onCreate$0$net-kdt-pojavlaunch-PojavApplication(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 6

    .line 35
    const-string p1, "\n"

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 36
    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->checkStorageRoot(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 37
    :goto_0
    new-instance v1, Ljava/io/File;

    if-eqz v0, :cond_2

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    :goto_1
    const-string v3, "latestcrash.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    :try_start_0
    invoke-static {v1}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureParentDirectory(Ljava/io/File;)V

    .line 41
    new-instance v2, Ljava/io/PrintStream;

    invoke-direct {v2, v1}, Ljava/io/PrintStream;-><init>(Ljava/io/File;)V

    .line 42
    const-string v3, "Amethyst crash report\n"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    .line 43
    const-string v3, " - Time: "

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    move-result-object v3

    invoke-static {}, Ljava/text/DateFormat;->getDateTimeInstance()Ljava/text/DateFormat;

    move-result-object v4

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    .line 44
    const-string v3, " - Device: "

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    move-result-object v3

    sget-object v4, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    move-result-object v3

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    .line 45
    const-string v3, " - Android version: "

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    move-result-object v3

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    .line 46
    const-string p1, " - Crash stack trace:\n"

    invoke-virtual {v2, p1}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    .line 47
    const-string p1, " - Launcher version: amethyst-legacy-20260731-56194e3-release-1.1.7\n"

    invoke-virtual {v2, p1}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    .line 48
    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/io/PrintStream;->append(Ljava/lang/CharSequence;)Ljava/io/PrintStream;

    .line 49
    invoke-virtual {v2}, Ljava/io/PrintStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 51
    const-string v2, " - Exception attempt saving crash stack trace:"

    const-string v3, "PojavCrashReport"

    invoke-static {v3, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 52
    const-string p1, " - The crash stack trace was:"

    invoke-static {v3, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 55
    :goto_2
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0, p2}, Lnet/kdt/pojavlaunch/FatalErrorActivity;->showError(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/Throwable;)V

    .line 56
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->fullyExit()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 100
    invoke-super {p0, p1}, Landroid/app/Application;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 101
    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/LocaleUtils;->setLocale(Landroid/content/Context;)Landroid/content/ContextWrapper;

    return-void
.end method

.method public onCreate()V
    .locals 4

    .line 33
    invoke-static {p0}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->setApplication(Landroid/app/Application;)V

    .line 34
    new-instance v0, Lnet/kdt/pojavlaunch/PojavApplication$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/PojavApplication$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/PojavApplication;)V

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 60
    :try_start_0
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 61
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->checkStorageRoot(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    invoke-static {p0}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->loadPreferences(Landroid/content/Context;)V

    goto :goto_0

    .line 68
    :cond_0
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->initEarlyConstants(Landroid/content/Context;)V

    .line 70
    :goto_0
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->getDeviceArchitecture()I

    move-result v0

    sput v0, Lnet/kdt/pojavlaunch/Tools;->DEVICE_ARCHITECTURE:I

    .line 72
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->isx86Device()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is32BitsDevice()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 73
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/PojavApplication;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    .line 74
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/PojavApplication;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    const-string v2, "/"

    .line 75
    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    .line 74
    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v2, "/x86"

    .line 76
    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    .line 78
    :cond_1
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/PojavApplication;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/tasks/AsyncAssetManager;->unpackRuntime(Landroid/content/res/AssetManager;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 80
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lnet/kdt/pojavlaunch/FatalErrorActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 81
    const-string/jumbo v2, "throwable"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 82
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 83
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/PojavApplication;->startActivity(Landroid/content/Intent;)V

    :goto_1
    return-void
.end method

.method public onTerminate()V
    .locals 0

    .line 89
    invoke-super {p0}, Landroid/app/Application;->onTerminate()V

    .line 90
    invoke-static {}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->clearApplication()V

    return-void
.end method
