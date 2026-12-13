.class public Lnet/kdt/pojavlaunch/utils/GLInfoUtils;
.super Ljava/lang/Object;
.source "GLInfoUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;
    }
.end annotation


# static fields
.field public static GLES_VERSION_PREFIX:Ljava/lang/String; = "OpenGL ES "

.field private static info:Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getGlInfo()Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;
    .locals 3

    .line 137
    sget-object v0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->info:Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    if-eqz v0, :cond_0

    return-object v0

    .line 138
    :cond_0
    const-string v0, "Querying graphics device info..."

    const-string v1, "GLInfoUtils"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    :try_start_0
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->initAndQueryInfo()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 143
    const-string v2, "Throwable when trying to initialize GL info"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 145
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->initDummyInfo()V

    .line 146
    :cond_1
    sget-object v0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->info:Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    return-object v0
.end method

.method private static getMajorGLVersion(Ljava/lang/String;)I
    .locals 2

    .line 17
    sget-object v0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->GLES_VERSION_PREFIX:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 18
    sget-object v0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->GLES_VERSION_PREFIX:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/16 v0, 0x2e

    .line 20
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    .line 21
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 22
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static initAndQueryInfo()Z
    .locals 14

    const/4 v0, 0x2

    .line 73
    new-array v1, v0, [I

    const/4 v2, 0x0

    .line 74
    invoke-static {v2}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v11

    .line 75
    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v11, v3, :cond_7

    const/4 v12, 0x1

    invoke-static {v11, v1, v2, v1, v12}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    const/16 v1, 0xf

    .line 76
    new-array v4, v1, [I

    fill-array-data v4, :array_0

    .line 86
    new-array v1, v12, [Landroid/opengl/EGLConfig;

    .line 87
    filled-new-array {v2}, [I

    move-result-object v13

    const/4 v8, 0x1

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v3, v11

    move-object v6, v1

    move-object v9, v13

    .line 88
    invoke-static/range {v3 .. v10}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v3

    const-string v4, "GLInfoUtils"

    if-eqz v3, :cond_6

    aget v3, v13, v2

    if-nez v3, :cond_1

    goto :goto_2

    :cond_1
    const/16 v3, 0x3057

    const/16 v5, 0x3056

    const/16 v6, 0x10

    const/16 v7, 0x3038

    .line 95
    filled-new-array {v3, v6, v5, v6, v7}, [I

    move-result-object v3

    .line 101
    aget-object v5, v1, v2

    invoke-static {v11, v5, v3, v2}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 102
    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-ne v3, v5, :cond_2

    goto :goto_1

    .line 109
    :cond_2
    aget-object v5, v1, v2

    const/4 v6, 0x3

    invoke-static {v11, v5, v3, v6}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->tryMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLSurface;I)Landroid/opengl/EGLContext;

    move-result-object v5

    if-nez v5, :cond_3

    .line 112
    aget-object v1, v1, v2

    invoke-static {v11, v1, v3, v0}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->tryMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLSurface;I)Landroid/opengl/EGLContext;

    move-result-object v5

    goto :goto_0

    :cond_3
    const/4 v0, 0x3

    :goto_0
    if-nez v5, :cond_4

    .line 117
    const-string v0, "Failed to create and make context current"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    invoke-static {v11, v3}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 119
    invoke-static {v11}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    return v2

    .line 123
    :cond_4
    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->queryInfo(I)Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->info:Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    .line 125
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v11, v0, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 126
    invoke-static {v11, v5}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 127
    invoke-static {v11}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    return v12

    .line 103
    :cond_5
    :goto_1
    const-string v0, "Failed to create pbuffer surface"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    invoke-static {v11}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    return v2

    .line 89
    :cond_6
    :goto_2
    invoke-static {v11}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    .line 90
    const-string v0, "Failed to choose an EGL config"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_3
    return v2

    :array_0
    .array-data 4
        0x3022
        0x8
        0x3023
        0x8
        0x3024
        0x8
        0x3021
        0x8
        0x3025
        0x18
        0x3033
        0x1
        0x3040
        0x4
        0x3038
    .end array-data
.end method

.method private static initDummyInfo()V
    .locals 3

    .line 43
    const-string v0, "GLInfoUtils"

    const-string v1, "An error happened during info query. Will use dummy info. This should be investigated."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    new-instance v0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    const-string v1, "<Unknown>"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v1, v2}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->info:Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    return-void
.end method

.method private static queryInfo(I)Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;
    .locals 5

    const/16 v0, 0x1f00

    .line 26
    invoke-static {v0}, Landroid/opengl/GLES20;->glGetString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1f01

    .line 27
    invoke-static {v1}, Landroid/opengl/GLES20;->glGetString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x1f02

    .line 28
    invoke-static {v2}, Landroid/opengl/GLES20;->glGetString(I)Ljava/lang/String;

    move-result-object v2

    .line 31
    :try_start_0
    invoke-static {v2}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->getMajorGLVersion(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 33
    const-string v3, "GLInfoUtils"

    const-string v4, "Failed to parse GL version number, falling back to 2"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v2, 0x2

    .line 38
    :goto_0
    invoke-static {v2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 39
    new-instance v2, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    invoke-direct {v2, v0, v1, p0}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object v2
.end method

.method private static tryCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I)Landroid/opengl/EGLContext;
    .locals 3

    const/16 v0, 0x3098

    const/16 v1, 0x3038

    .line 48
    filled-new-array {v0, p2, v1}, [I

    move-result-object v0

    .line 49
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/4 v2, 0x0

    invoke-static {p0, p1, v1, v0, v2}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object p0

    .line 50
    sget-object p1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq p0, p1, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    return-object p0

    .line 51
    :cond_1
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Failed to create a context with major version "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GLInfoUtils"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static tryMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLSurface;I)Landroid/opengl/EGLContext;
    .locals 2

    .line 58
    invoke-static {p0, p1, p3}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->tryCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;I)Landroid/opengl/EGLContext;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 62
    :cond_0
    invoke-static {p0, p2, p2, p1}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 64
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Failed to make context GL version "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " current"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "GLInfoUtils"

    invoke-static {p3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    invoke-static {p0, p1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    return-object v0

    :cond_1
    return-object p1
.end method
