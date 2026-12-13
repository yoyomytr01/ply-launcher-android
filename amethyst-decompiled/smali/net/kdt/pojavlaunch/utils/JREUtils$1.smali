.class Lnet/kdt/pojavlaunch/utils/JREUtils$1;
.super Ljava/lang/Object;
.source "JREUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/utils/JREUtils;->redirectAndPrintJRELog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field failTime:I

.field logcatPb:Ljava/lang/ProcessBuilder;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 104
    iput v0, p0, Lnet/kdt/pojavlaunch/utils/JREUtils$1;->failTime:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 109
    const-string v0, "jrelog-logcat"

    :try_start_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/JREUtils$1;->logcatPb:Ljava/lang/ProcessBuilder;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 111
    new-instance v1, Ljava/lang/ProcessBuilder;

    new-array v4, v3, [Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const-string v5, "logcat"

    const-string v6, "-v"

    const-string v7, "brief"

    const-string v8, "-s"

    const-string v9, "jrelog"

    const-string v10, "LIBGL"

    const-string v11, "NativeInput"

    filled-new-array/range {v5 .. v11}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/ProcessBuilder;->command([Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    iput-object v1, p0, Lnet/kdt/pojavlaunch/utils/JREUtils$1;->logcatPb:Ljava/lang/ProcessBuilder;

    .line 114
    :cond_0
    const-string v1, "Clearing logcat"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    new-instance v1, Ljava/lang/ProcessBuilder;

    new-array v4, v3, [Ljava/lang/String;

    invoke-direct {v1, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const-string v4, "logcat"

    const-string v5, "-c"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/ProcessBuilder;->command([Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    .line 116
    const-string v1, "Starting logcat"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/JREUtils$1;->logcatPb:Ljava/lang/ProcessBuilder;

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    const/16 v4, 0x400

    .line 119
    new-array v4, v4, [B

    .line 121
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_1

    .line 122
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v4, v3, v5}, Ljava/lang/String;-><init>([BII)V

    .line 123
    invoke-static {v6}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    goto :goto_0

    .line 126
    :cond_1
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I

    move-result v3

    if-eqz v3, :cond_4

    .line 127
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Logcat exited with code "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Process;->exitValue()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iget v1, p0, Lnet/kdt/pojavlaunch/utils/JREUtils$1;->failTime:I

    add-int/2addr v1, v2

    iput v1, p0, Lnet/kdt/pojavlaunch/utils/JREUtils$1;->failTime:I

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lnet/kdt/pojavlaunch/utils/JREUtils$1;->failTime:I

    const/16 v3, 0xa

    if-gt v2, v3, :cond_2

    const-string v2, "Restarting logcat"

    goto :goto_1

    :cond_2
    const-string v2, "Too many restart fails"

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (attempt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lnet/kdt/pojavlaunch/utils/JREUtils$1;->failTime:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/10"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    iget v1, p0, Lnet/kdt/pojavlaunch/utils/JREUtils$1;->failTime:I

    if-gt v1, v3, :cond_3

    .line 131
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/utils/JREUtils$1;->run()V

    goto :goto_2

    .line 133
    :cond_3
    const-string v1, "ERROR: Unable to get more log."

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    .line 137
    const-string v2, "Exception on logging thread"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Exception on logging thread:\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void
.end method
