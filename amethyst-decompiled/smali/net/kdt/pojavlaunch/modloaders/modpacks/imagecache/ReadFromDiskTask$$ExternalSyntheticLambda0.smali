.class public final synthetic Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ReadFromDiskTask;->lambda$run$0$net-kdt-pojavlaunch-modloaders-modpacks-imagecache-ReadFromDiskTask(Landroid/graphics/Bitmap;)V

    return-void
.end method
