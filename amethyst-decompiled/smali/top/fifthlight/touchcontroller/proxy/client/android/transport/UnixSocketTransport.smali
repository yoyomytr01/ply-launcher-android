.class final Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;
.super Ljava/lang/Object;
.source "UnixSocketTransport.kt"

# interfaces
.implements Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u000c\u001a\u00020\tH\u0002J\u0008\u0010\r\u001a\u00020\u000eH\u0016J\u0010\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016J\u0010\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0010\u001a\u00020\u0011H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;",
        "Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;",
        "serverSocket",
        "Landroid/net/LocalServerSocket;",
        "<init>",
        "(Landroid/net/LocalServerSocket;)V",
        "closed",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "clientSocket",
        "Landroid/net/LocalSocket;",
        "clientLock",
        "Ljava/util/concurrent/locks/ReentrantLock;",
        "acceptClientSocket",
        "close",
        "",
        "send",
        "buffer",
        "Ljava/nio/ByteBuffer;",
        "receive",
        "",
        "proxy-client-android_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final clientLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private clientSocket:Landroid/net/LocalSocket;

.field private final closed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final serverSocket:Landroid/net/LocalServerSocket;


# direct methods
.method public constructor <init>(Landroid/net/LocalServerSocket;)V
    .locals 1

    const-string v0, "serverSocket"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->serverSocket:Landroid/net/LocalServerSocket;

    .line 18
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 21
    new-instance p1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {p1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object p1, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->clientLock:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method

.method private final acceptClientSocket()Landroid/net/LocalSocket;
    .locals 2

    .line 23
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->clientLock:Ljava/util/concurrent/locks/ReentrantLock;

    check-cast v0, Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 24
    :try_start_0
    iget-object v1, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->clientSocket:Landroid/net/LocalSocket;

    if-nez v1, :cond_0

    move-object v1, p0

    check-cast v1, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;

    .line 25
    iget-object v1, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->serverSocket:Landroid/net/LocalServerSocket;

    invoke-virtual {v1}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v1

    .line 26
    iput-object v1, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->clientSocket:Landroid/net/LocalSocket;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    :cond_0
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const-string/jumbo v0, "withLock(...)"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1

    :catchall_0
    move-exception v1

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 32
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->closed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 33
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->clientSocket:Landroid/net/LocalSocket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V

    .line 34
    :cond_0
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->serverSocket:Landroid/net/LocalServerSocket;

    invoke-virtual {v0}, Landroid/net/LocalServerSocket;->close()V

    :cond_1
    return-void
.end method

.method public receive(Ljava/nio/ByteBuffer;)Z
    .locals 9

    const-string v0, "UnixSocketTransport"

    const-string v1, "buffer"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    const/4 v1, 0x0

    .line 84
    :try_start_0
    invoke-direct {p0}, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->acceptClientSocket()Landroid/net/LocalSocket;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 90
    :try_start_1
    invoke-virtual {v2}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 93
    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_0

    .line 96
    invoke-virtual {v2}, Landroid/net/LocalSocket;->close()V

    goto :goto_0

    :cond_0
    if-nez v4, :cond_1

    .line 101
    const-string v1, "Ignore empty packet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 105
    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    if-lt v6, v4, :cond_7

    .line 109
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 111
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v6

    :goto_1
    if-ge v1, v4, :cond_3

    .line 115
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v7

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v8

    add-int/2addr v7, v8

    add-int/2addr v7, v1

    sub-int v8, v4, v1

    invoke-virtual {v3, v6, v7, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    if-ne v7, v5, :cond_2

    .line 118
    invoke-virtual {v2}, Landroid/net/LocalSocket;->close()V

    goto :goto_0

    :cond_2
    add-int/2addr v1, v7

    goto :goto_1

    .line 123
    :cond_3
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_3

    .line 126
    :cond_4
    new-array v6, v4, [B

    :goto_2
    if-ge v1, v4, :cond_6

    sub-int v7, v4, v1

    .line 129
    invoke-virtual {v3, v6, v1, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    if-ne v7, v5, :cond_5

    .line 132
    invoke-virtual {v2}, Landroid/net/LocalSocket;->close()V

    goto :goto_0

    :cond_5
    add-int/2addr v1, v7

    goto :goto_2

    .line 137
    :cond_6
    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    check-cast v1, Ljava/nio/Buffer;

    :goto_3
    const/4 p1, 0x1

    return p1

    .line 106
    :cond_7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Buffer overflow: packet length is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", but the buffer only have "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception v1

    .line 142
    const-string v2, "Send message failed: "

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 144
    :try_start_2
    iget-object v1, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->clientSocket:Landroid/net/LocalSocket;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_8
    const/4 v1, 0x0

    .line 147
    iput-object v1, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->clientSocket:Landroid/net/LocalSocket;

    goto/16 :goto_0

    :catch_2
    return v1
.end method

.method public send(Ljava/nio/ByteBuffer;)V
    .locals 4

    const-string v0, "buffer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    :goto_0
    :try_start_0
    invoke-direct {p0}, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->acceptClientSocket()Landroid/net/LocalSocket;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 47
    :try_start_1
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 49
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    const/16 v2, 0xff

    if-gt v1, v2, :cond_2

    .line 52
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 56
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 58
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isReadOnly()Z

    move-result v1

    if-nez v1, :cond_0

    .line 60
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    .line 61
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 62
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    goto :goto_1

    .line 65
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    new-array v1, v1, [B

    .line 66
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 67
    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    goto :goto_1

    .line 53
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Empty message"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 51
    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Message too big: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception v0

    .line 71
    const-string v1, "Send message failed: "

    check-cast v0, Ljava/lang/Throwable;

    const-string v2, "UnixSocketTransport"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    :try_start_2
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->clientSocket:Landroid/net/LocalSocket;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_3
    const/4 v0, 0x0

    .line 76
    iput-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransport;->clientSocket:Landroid/net/LocalSocket;

    goto/16 :goto_0

    :catch_2
    :goto_1
    return-void
.end method
