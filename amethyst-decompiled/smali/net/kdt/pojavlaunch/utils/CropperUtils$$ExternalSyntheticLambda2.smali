.class public final synthetic Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;

.field public final synthetic f$2:Lnet/kdt/pojavlaunch/imgcropper/CropperView;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/AlertDialog;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda2;->f$0:Landroidx/appcompat/app/AlertDialog;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda2;->f$1:Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda2;->f$2:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda2;->f$0:Landroidx/appcompat/app/AlertDialog;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda2;->f$1:Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda2;->f$2:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    invoke-static {v0, v1, v2, p1}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->lambda$openCropperDialog$1(Landroidx/appcompat/app/AlertDialog;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/view/View;)V

    return-void
.end method
