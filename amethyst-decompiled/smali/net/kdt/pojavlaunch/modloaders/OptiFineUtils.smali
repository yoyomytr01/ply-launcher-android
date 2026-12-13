.class public Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils;
.super Ljava/lang/Object;
.source "OptiFineUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;,
        Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addAutoInstallArgs(Landroid/content/Intent;Ljava/io/File;)V
    .locals 2

    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-javaagent:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/forge_installer/forge_installer.jar=OFNPS -jar "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 25
    const-string v0, "javaArgs"

    invoke-virtual {p0, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void
.end method

.method public static downloadOptiFineVersions()Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    :try_start_0
    const-string v0, "https://optifine.net/downloads"

    const-string v1, "of_downloads_page"

    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;

    invoke-direct {v2}, Lnet/kdt/pojavlaunch/modloaders/OptiFineScraper;-><init>()V

    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadStringCached(Ljava/lang/String;Ljava/lang/String;Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseCallback;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;
    :try_end_0
    .catch Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 19
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils$ParseException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method
