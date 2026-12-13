.class public final synthetic Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# instance fields
.field public final synthetic f$0:Landroidx/fragment/app/Fragment;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/Fragment;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda4;->f$0:Landroidx/fragment/app/Fragment;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda4;->f$1:Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda4;->f$0:Landroidx/fragment/app/Fragment;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda4;->f$1:Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;

    check-cast p1, Landroid/net/Uri;

    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->lambda$registerCropper$0(Landroidx/fragment/app/Fragment;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;Landroid/net/Uri;)V

    return-void
.end method
