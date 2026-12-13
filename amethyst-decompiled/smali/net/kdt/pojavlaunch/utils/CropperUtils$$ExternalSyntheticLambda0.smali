.class public final synthetic Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/imgcropper/CropperView;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/AlertDialog;Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda0;->f$0:Landroidx/appcompat/app/AlertDialog;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda0;->f$1:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda0;->f$0:Landroidx/appcompat/app/AlertDialog;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda0;->f$1:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->lambda$finishSetup$4(Landroidx/appcompat/app/AlertDialog;Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V

    return-void
.end method
