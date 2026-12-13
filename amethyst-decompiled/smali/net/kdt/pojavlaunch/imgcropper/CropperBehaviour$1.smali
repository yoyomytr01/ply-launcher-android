.class Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour$1;
.super Ljava/lang/Object;
.source "CropperBehaviour.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public applyImage()V
    .locals 0

    return-void
.end method

.method public crop(I)Landroid/graphics/Bitmap;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public drawPreHighlight(Landroid/graphics/Canvas;)V
    .locals 0

    return-void
.end method

.method public getLargestImageSide()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onSelectionRectUpdated()V
    .locals 0

    return-void
.end method

.method public pan(FF)V
    .locals 0

    return-void
.end method

.method public resetTransforms()V
    .locals 0

    return-void
.end method

.method public zoom(FFF)V
    .locals 0

    return-void
.end method
