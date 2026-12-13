.class public final synthetic Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

.field public final synthetic f$1:Landroid/content/ContentResolver;

.field public final synthetic f$2:Landroid/net/Uri;

.field public final synthetic f$3:Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;

.field public final synthetic f$4:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$5:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/content/ContentResolver;Landroid/net/Uri;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$0:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$1:Landroid/content/ContentResolver;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$2:Landroid/net/Uri;

    iput-object p4, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$3:Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;

    iput-object p5, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$4:Landroidx/appcompat/app/AlertDialog;

    iput-object p6, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$5:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$0:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$1:Landroid/content/ContentResolver;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$2:Landroid/net/Uri;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$3:Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;

    iget-object v4, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$4:Landroidx/appcompat/app/AlertDialog;

    iget-object v5, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;->f$5:Landroid/view/View;

    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->lambda$openCropperDialog$3(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/content/ContentResolver;Landroid/net/Uri;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
