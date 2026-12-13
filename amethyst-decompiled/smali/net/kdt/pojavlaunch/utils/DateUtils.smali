.class public Lnet/kdt/pojavlaunch/utils/DateUtils;
.super Ljava/lang/Object;
.source "DateUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dateBefore(Ljava/util/Date;III)Z
    .locals 2

    .line 39
    new-instance v0, Ljava/util/Date;

    new-instance v1, Ljava/util/GregorianCalendar;

    invoke-direct {v1, p1, p2, p3}, Ljava/util/GregorianCalendar;-><init>(III)V

    invoke-virtual {v1}, Ljava/util/GregorianCalendar;->getTimeInMillis()J

    move-result-wide p1

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v0}, Ljava/util/Date;->before(Ljava/util/Date;)Z

    move-result p0

    return p0
.end method

.method public static getOriginalReleaseDate(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Ljava/util/Date;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 49
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-static {p0, v1}, Lnet/kdt/pojavlaunch/Tools;->getVersionInfo(Ljava/lang/String;Z)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object p0

    goto :goto_0

    .line 54
    :cond_0
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->id:Ljava/lang/String;

    invoke-static {p0, v1}, Lnet/kdt/pojavlaunch/Tools;->getVersionInfo(Ljava/lang/String;Z)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object p0

    .line 56
    :goto_0
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->releaseTime:Ljava/lang/String;

    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/DateUtils;->parseReleaseDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static parseReleaseDate(Ljava/lang/String;)Ljava/util/Date;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 v0, 0x54

    .line 24
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x0

    .line 25
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 26
    :cond_1
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method
