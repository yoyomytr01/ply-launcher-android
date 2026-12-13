.class public final synthetic Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

.field public final synthetic f$3:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;Lnet/kdt/pojavlaunch/imgcropper/CropperView;Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;->f$0:Landroidx/appcompat/app/AlertDialog;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;->f$1:Landroid/view/View;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;->f$2:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iput-object p4, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;->f$3:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;->f$0:Landroidx/appcompat/app/AlertDialog;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;->f$1:Landroid/view/View;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;->f$2:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;->f$3:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    invoke-static {v0, v1, v2, v3}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->lambda$openCropperDialog$2(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;Lnet/kdt/pojavlaunch/imgcropper/CropperView;Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;)V

    return-void
.end method
