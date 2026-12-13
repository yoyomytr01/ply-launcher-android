.class public interface abstract Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;
.super Ljava/lang/Object;
.source "CropperBehaviour.java"


# static fields
.field public static final DUMMY:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 59
    new-instance v0, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour$1;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour$1;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->DUMMY:Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    return-void
.end method


# virtual methods
.method public abstract applyImage()V
.end method

.method public abstract crop(I)Landroid/graphics/Bitmap;
.end method

.method public abstract drawPreHighlight(Landroid/graphics/Canvas;)V
.end method

.method public abstract getLargestImageSide()I
.end method

.method public abstract onSelectionRectUpdated()V
.end method

.method public abstract pan(FF)V
.end method

.method public abstract resetTransforms()V
.end method

.method public abstract zoom(FFF)V
.end method
