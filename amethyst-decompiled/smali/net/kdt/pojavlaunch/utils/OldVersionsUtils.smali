.class public Lnet/kdt/pojavlaunch/utils/OldVersionsUtils;
.super Ljava/lang/Object;
.source "OldVersionsUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static selectOpenGlVersion(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V
    .locals 6

    .line 20
    const-string v0, "GL_SELECT"

    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->time:Ljava/lang/String;

    .line 21
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "2"

    const-string v3, "open_gl_version"

    if-nez v1, :cond_0

    .line 22
    invoke-static {v3, v2}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    .line 27
    :cond_0
    :try_start_0
    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/DateUtils;->parseReleaseDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    if-nez p0, :cond_1

    .line 29
    const-string p0, "Failed to parse version date"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    invoke-static {v3, v2}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_1
    const/4 v1, 0x6

    const/16 v4, 0x8

    const/16 v5, 0x7db

    .line 33
    invoke-static {p0, v5, v1, v4}, Lnet/kdt/pojavlaunch/utils/DateUtils;->dateBefore(Ljava/util/Date;III)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "1"

    goto :goto_0

    :cond_2
    move-object p0, v2

    .line 34
    :goto_0
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    invoke-static {v3, p0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 37
    invoke-virtual {p0}, Ljava/text/ParseException;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    invoke-static {v3, v2}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    :goto_1
    return-void
.end method
