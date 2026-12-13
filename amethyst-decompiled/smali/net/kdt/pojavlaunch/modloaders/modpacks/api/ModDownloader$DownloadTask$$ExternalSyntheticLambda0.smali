.class public final synthetic Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->lambda$run$0$net-kdt-pojavlaunch-modloaders-modpacks-api-ModDownloader$DownloadTask(Ljava/lang/String;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
