.class public final synthetic Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;

.field public final synthetic f$1:Ljava/util/concurrent/Future;

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Landroid/graphics/RectF;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;Ljava/util/concurrent/Future;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/Future;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;->f$3:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/Future;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda0;->f$3:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v2, v3}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->lambda$new$0$net-kdt-pojavlaunch-imgcropper-RegionDecoderCropBehaviour(Ljava/util/concurrent/Future;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    return-void
.end method
