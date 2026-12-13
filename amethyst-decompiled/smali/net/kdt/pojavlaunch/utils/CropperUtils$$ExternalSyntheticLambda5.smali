.class public final synthetic Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

.field public final synthetic f$1:Landroid/widget/ToggleButton;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/widget/ToggleButton;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda5;->f$0:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda5;->f$1:Landroid/widget/ToggleButton;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda5;->f$0:Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda5;->f$1:Landroid/widget/ToggleButton;

    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->lambda$bindViews$5(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/widget/ToggleButton;Landroid/view/View;)V

    return-void
.end method
