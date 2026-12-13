.class public Lnet/kdt/pojavlaunch/Architecture;
.super Ljava/lang/Object;
.source "Architecture.java"


# static fields
.field public static final ADDRESS_SPACE_LIMIT_32_BIT:J = 0xbfffffffL

.field public static final ADDRESS_SPACE_LIMIT_64_BIT:J = 0x7fffffffffL

.field public static final ARCH_ARM:I = 0x2

.field public static final ARCH_ARM64:I = 0x1

.field public static final ARCH_X86:I = 0x4

.field public static final ARCH_X86_64:I = 0x8

.field public static final UNSUPPORTED_ARCH:I = -0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static archAsInt(Ljava/lang/String;)I
    .locals 2

    .line 85
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, " "

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 86
    const-string v0, "arm64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "aarch64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 87
    :cond_0
    const-string v0, "arm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "aarch32"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_2

    .line 88
    :cond_1
    const-string/jumbo v0, "x86_64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "amd64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 89
    :cond_2
    const-string/jumbo v0, "x86"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "i"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "86"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 p0, -0x1

    return p0

    :cond_4
    :goto_0
    const/4 p0, 0x4

    return p0

    :cond_5
    :goto_1
    const/16 p0, 0x8

    return p0

    :cond_6
    :goto_2
    const/4 p0, 0x2

    return p0

    :cond_7
    :goto_3
    const/4 p0, 0x1

    return p0
.end method

.method public static archAsString(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 100
    const-string p0, "arm64"

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    .line 101
    const-string p0, "arm"

    return-object p0

    :cond_1
    const/16 v0, 0x8

    if-ne p0, v0, :cond_2

    .line 102
    const-string/jumbo p0, "x86_64"

    return-object p0

    :cond_2
    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    .line 103
    const-string/jumbo p0, "x86"

    return-object p0

    .line 104
    :cond_3
    const-string p0, "UNSUPPORTED_ARCH"

    return-object p0
.end method

.method public static archAsStringAndroid(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 112
    const-string p0, "arm64-v8a"

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    .line 113
    const-string p0, "armeabi-v7a"

    return-object p0

    :cond_1
    const/16 v0, 0x8

    if-ne p0, v0, :cond_2

    .line 114
    const-string/jumbo p0, "x86_64"

    return-object p0

    :cond_2
    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    .line 115
    const-string/jumbo p0, "x86"

    return-object p0

    .line 116
    :cond_3
    const-string p0, "UNSUPPORTED_ARCH"

    return-object p0
.end method

.method public static getAddressSpaceLimit()J
    .locals 2

    .line 28
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is64BitsDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide v0, 0x7fffffffffL

    goto :goto_0

    :cond_0
    const-wide v0, 0xbfffffffL

    :goto_0
    return-wide v0
.end method

.method public static getDeviceArchitecture()I
    .locals 1

    .line 55
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->isx86Device()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 56
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is64BitsDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    :goto_0
    return v0

    .line 58
    :cond_1
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is64BitsDevice()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x2

    :goto_1
    return v0
.end method

.method public static is32BitsDevice()Z
    .locals 1

    .line 45
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is64BitsDevice()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static is64BitsDevice()Z
    .locals 1

    .line 36
    sget-object v0, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    array-length v0, v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isx86Device()Z
    .locals 6

    .line 69
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is64BitsDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Landroid/os/Build;->SUPPORTED_32_BIT_ABIS:[Ljava/lang/String;

    .line 70
    :goto_0
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is64BitsDevice()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x8

    goto :goto_1

    :cond_1
    const/4 v1, 0x4

    .line 71
    :goto_1
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v2, :cond_3

    aget-object v5, v0, v4

    .line 72
    invoke-static {v5}, Lnet/kdt/pojavlaunch/Architecture;->archAsInt(Ljava/lang/String;)I

    move-result v5

    if-ne v5, v1, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    return v3
.end method
