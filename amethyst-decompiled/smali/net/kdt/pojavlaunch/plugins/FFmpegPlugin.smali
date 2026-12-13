.class public Lnet/kdt/pojavlaunch/plugins/FFmpegPlugin;
.super Ljava/lang/Object;
.source "FFmpegPlugin.java"


# static fields
.field public static executablePath:Ljava/lang/String; = null

.field public static isAvailable:Z = false

.field public static libraryPath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static discover(Landroid/content/Context;)V
    .locals 2

    .line 15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 17
    :try_start_0
    const-string v0, "net.kdt.pojavlaunch.ffmpeg"

    const/16 v1, 0x400

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 18
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    sput-object p0, Lnet/kdt/pojavlaunch/plugins/FFmpegPlugin;->libraryPath:Ljava/lang/String;

    .line 19
    new-instance p0, Ljava/io/File;

    sget-object v0, Lnet/kdt/pojavlaunch/plugins/FFmpegPlugin;->libraryPath:Ljava/lang/String;

    const-string v1, "libffmpeg.so"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/plugins/FFmpegPlugin;->executablePath:Ljava/lang/String;

    .line 22
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/plugins/FFmpegPlugin;->isAvailable:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 24
    const-string v0, "FFmpegPlugin"

    const-string v1, "Failed to discover plugin"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
