.class public Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;
.super Ljava/lang/Object;
.source "DownloadMirror.java"


# static fields
.field public static final DOWNLOAD_CLASS_ASSETS:I = 0x2

.field public static final DOWNLOAD_CLASS_LIBRARIES:I = 0x0

.field public static final DOWNLOAD_CLASS_METADATA:I = 0x1

.field private static final MIRROR_BMCLAPI:[Ljava/lang/String;

.field private static final URL_PROTOCOL_TAIL:Ljava/lang/String; = "://"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 22
    const-string v0, "https://bmclapi2.bangbang93.com"

    const-string v1, "https://bmclapi2.bangbang93.com/assets"

    const-string v2, "https://bmclapi2.bangbang93.com/maven"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->MIRROR_BMCLAPI:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static downloadFileMirrored(ILjava/lang/String;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    :try_start_0
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->getMirrorMapping(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFile(Ljava/lang/String;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 65
    const-string v0, "Cannot find the file on the mirror"

    const-string v1, "DownloadMirror"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    const-string p0, "Falling back to default source"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFile(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method public static downloadFileMirrored(ILjava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    :try_start_0
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->getMirrorMapping(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2, p3, p4}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFileMonitored(Ljava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 45
    const-string v0, "Cannot find the file on the mirror"

    const-string v1, "DownloadMirror"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 46
    const-string p0, "Falling back to default source"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    invoke-static {p1, p2, p3, p4}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFileMonitored(Ljava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V

    return-void
.end method

.method public static downloadStringMirrored(ILjava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    const-string v0, "DownloadMirror"

    .line 105
    :try_start_0
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->getMirrorMapping(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 107
    const-string v1, "Failed to download string from mirror"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    .line 109
    :goto_0
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p0

    .line 112
    :cond_0
    const-string p0, "Downloaded string is invalid, falling back to default"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getBaseUrlTail(Ljava/lang/String;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    .line 154
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    add-int/lit8 v0, v0, 0x3

    const/16 v2, 0x2f

    .line 158
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 159
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_1

    if-eq v2, v0, :cond_1

    if-ne v2, v1, :cond_0

    .line 161
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    :cond_0
    return v2

    .line 160
    :cond_1
    new-instance p0, Ljava/net/MalformedURLException;

    const-string v0, "No hostname"

    invoke-direct {p0, v0}, Ljava/net/MalformedURLException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 156
    :cond_2
    new-instance p0, Ljava/net/MalformedURLException;

    const-string v0, "No protocol, or non path-based URL"

    invoke-direct {p0, v0}, Ljava/net/MalformedURLException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getContentLengthMirrored(ILjava/lang/String;)J
    .locals 5

    .line 81
    const-string v0, "DownloadMirror"

    :try_start_0
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->getMirrorMapping(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->getContentLength(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x1

    cmp-long p0, v1, v3

    if-gez p0, :cond_0

    .line 83
    const-string p0, "Unable to get content length from mirror"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    const-string p0, "Falling back to default source"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->getContentLength(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :cond_0
    return-wide v1

    :catch_0
    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method private static getMirrorMapping(ILjava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    .line 135
    invoke-static {}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->getMirrorSettings()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p1

    .line 137
    :cond_0
    invoke-static {p1}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->getBaseUrlTail(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    .line 138
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 139
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    if-eq p0, v1, :cond_1

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1

    goto :goto_0

    .line 143
    :cond_1
    aget-object v2, v0, p0

    goto :goto_0

    .line 146
    :cond_2
    const-string v1, "libraries.minecraft.net"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    .line 147
    :cond_3
    aget-object v2, v0, p0

    .line 150
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getMirrorSettings()[Ljava/lang/String;
    .locals 3

    .line 126
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DOWNLOAD_SOURCE:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x376c5a

    if-eq v1, v2, :cond_1

    const v2, 0x5c13d641

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const-string v1, "bmclapi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 127
    sget-object v0, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->MIRROR_BMCLAPI:[Ljava/lang/String;

    return-object v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static isMirrored()Z
    .locals 2

    .line 122
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DOWNLOAD_SOURCE:Ljava/lang/String;

    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
