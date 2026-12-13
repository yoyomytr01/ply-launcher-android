.class public Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;
.super Ljava/lang/Object;
.source "ProfileAdapterExtra.java"


# instance fields
.field public final icon:Landroid/graphics/drawable/Drawable;

.field public final id:I

.field public final name:I


# direct methods
.method public constructor <init>(IILandroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;->id:I

    .line 12
    iput p2, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;->name:I

    .line 13
    iput-object p3, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method
