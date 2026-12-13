.class public Lnet/kdt/pojavlaunch/memory/SelfMapsParser;
.super Ljava/lang/Object;
.source "SelfMapsParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/memory/SelfMapsParser$Callback;
    }
.end annotation


# instance fields
.field private final mCallback:Lnet/kdt/pojavlaunch/memory/SelfMapsParser$Callback;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/memory/SelfMapsParser$Callback;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lnet/kdt/pojavlaunch/memory/SelfMapsParser;->mCallback:Lnet/kdt/pojavlaunch/memory/SelfMapsParser$Callback;

    return-void
.end method

.method private forEachLine(Ljava/lang/String;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    const/16 v0, 0x20

    .line 23
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    .line 24
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 25
    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 26
    array-length v2, v0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ge v2, v3, :cond_0

    return v4

    .line 27
    :cond_0
    aget-object v1, v0, v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v6

    .line 28
    aget-object v0, v0, v4

    invoke-static {v0, v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v8

    .line 29
    iget-object v5, p0, Lnet/kdt/pojavlaunch/memory/SelfMapsParser;->mCallback:Lnet/kdt/pojavlaunch/memory/SelfMapsParser$Callback;

    move-object v10, p1

    invoke-interface/range {v5 .. v10}, Lnet/kdt/pojavlaunch/memory/SelfMapsParser$Callback;->process(JJLjava/lang/String;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public run()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    .line 14
    new-instance v0, Ljava/io/FileInputStream;

    const-string v1, "/proc/self/maps"

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 15
    :try_start_0
    new-instance v1, Ljava/util/Scanner;

    invoke-direct {v1, v0}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;)V

    .line 16
    :cond_0
    invoke-virtual {v1}, Ljava/util/Scanner;->hasNextLine()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 17
    invoke-virtual {v1}, Ljava/util/Scanner;->nextLine()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lnet/kdt/pojavlaunch/memory/SelfMapsParser;->forEachLine(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    .line 19
    :cond_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void

    :catchall_0
    move-exception v1

    .line 14
    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method
