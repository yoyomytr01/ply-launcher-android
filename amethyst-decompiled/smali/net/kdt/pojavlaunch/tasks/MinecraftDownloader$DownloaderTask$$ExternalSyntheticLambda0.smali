.class public final synthetic Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->lambda$downloadFile$0$net-kdt-pojavlaunch-tasks-MinecraftDownloader$DownloaderTask()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
