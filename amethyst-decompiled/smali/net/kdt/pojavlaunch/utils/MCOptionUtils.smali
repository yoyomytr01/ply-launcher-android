.class public Lnet/kdt/pojavlaunch/utils/MCOptionUtils;
.super Ljava/lang/Object;
.source "MCOptionUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;
    }
.end annotation


# static fields
.field private static sFileObserver:Landroid/os/FileObserver;

.field private static sOptionFolderPath:Ljava/lang/String;

.field private static final sOptionListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final sParameterMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sParameterMap:Ljava/util/HashMap;

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionListeners:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 29
    sput-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionFolderPath:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addMCOptionListener(Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;)V
    .locals 2

    .line 168
    sget-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionListeners:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static get(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 85
    sget-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sParameterMap:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static getAsList(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 90
    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    .line 93
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 96
    :cond_0
    const-string v0, "["

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 97
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 99
    :cond_1
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getMcScale()I
    .locals 3

    .line 121
    const-string v0, "guiScale"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 122
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 124
    :goto_0
    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    div-int/lit16 v1, v1, 0x140

    sget v2, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    div-int/lit16 v2, v2, 0xf0

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-lt v1, v0, :cond_1

    if-nez v0, :cond_2

    :cond_1
    move v0, v1

    :cond_2
    return v0
.end method

.method public static load()V
    .locals 1

    .line 37
    sget-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionFolderPath:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 38
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    .line 37
    :cond_0
    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->load(Ljava/lang/String;)V

    return-void
.end method

.method public static load(Ljava/lang/String;)V
    .locals 4

    .line 43
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/options.txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 44
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 46
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 47
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 50
    :cond_0
    :goto_0
    sget-object v1, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sFileObserver:Landroid/os/FileObserver;

    if-eqz v1, :cond_1

    sget-object v1, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionFolderPath:Ljava/lang/String;

    invoke-static {v1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 51
    :cond_1
    sput-object p0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionFolderPath:Ljava/lang/String;

    .line 52
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->setupFileObserver()V

    .line 54
    :cond_2
    sput-object p0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionFolderPath:Ljava/lang/String;

    .line 56
    sget-object p0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sParameterMap:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    .line 59
    :try_start_1
    new-instance p0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 61
    :goto_1
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    const/16 v1, 0x3a

    .line 62
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_3

    .line 64
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No colon on line \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\", skipping"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 67
    :cond_3
    sget-object v2, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sParameterMap:Ljava/util/HashMap;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 69
    :cond_4
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p0

    .line 71
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    const-string v1, "Could not load options.txt"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    return-void
.end method

.method public static notifyListeners()V
    .locals 2

    .line 158
    sget-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 159
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;

    if-nez v1, :cond_0

    goto :goto_0

    .line 162
    :cond_0
    invoke-interface {v1}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;->onOptionChanged()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static removeMCOptionListener(Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;)V
    .locals 3

    .line 173
    sget-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 174
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    if-ne v2, p0, :cond_0

    .line 177
    sget-object p0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionListeners:Ljava/util/ArrayList;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_2
    return-void
.end method

.method public static save()V
    .locals 4

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 104
    sget-object v1, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sParameterMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 105
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x3a

    .line 106
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sParameterMap:Ljava/util/HashMap;

    .line 107
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    .line 108
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 111
    :cond_0
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sFileObserver:Landroid/os/FileObserver;

    invoke-virtual {v1}, Landroid/os/FileObserver;->stopWatching()V

    .line 112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionFolderPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/options.txt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/Tools;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    sget-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sFileObserver:Landroid/os/FileObserver;

    invoke-virtual {v0}, Landroid/os/FileObserver;->startWatching()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 115
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->APP_NAME:Ljava/lang/String;

    const-string v2, "Could not save options.txt"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method

.method public static set(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 76
    sget-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sParameterMap:Ljava/util/HashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static set(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 81
    sget-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sParameterMap:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static setupFileObserver()V
    .locals 6

    .line 135
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x2

    const-string v3, "/options.txt"

    if-lt v0, v1, :cond_0

    .line 136
    new-instance v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils$1;

    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionFolderPath:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils$1;-><init>(Ljava/io/File;I)V

    sput-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sFileObserver:Landroid/os/FileObserver;

    goto :goto_0

    .line 144
    :cond_0
    new-instance v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils$2;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sOptionFolderPath:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sFileObserver:Landroid/os/FileObserver;

    .line 153
    :goto_0
    sget-object v0, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->sFileObserver:Landroid/os/FileObserver;

    invoke-virtual {v0}, Landroid/os/FileObserver;->startWatching()V

    return-void
.end method
