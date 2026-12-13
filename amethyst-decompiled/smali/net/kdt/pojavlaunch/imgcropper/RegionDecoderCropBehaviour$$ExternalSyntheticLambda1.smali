.class public final synthetic Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;

.field public final synthetic f$1:Landroid/graphics/RectF;

.field public final synthetic f$2:Landroid/graphics/RectF;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda1;->f$0:Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda1;->f$1:Landroid/graphics/RectF;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda1;->f$2:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method public final run(Ljava/util/concurrent/Future;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda1;->f$0:Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda1;->f$1:Landroid/graphics/RectF;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour$$ExternalSyntheticLambda1;->f$2:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v2, p1}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->lambda$new$1$net-kdt-pojavlaunch-imgcropper-RegionDecoderCropBehaviour(Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/util/concurrent/Future;)V

    return-void
.end method
