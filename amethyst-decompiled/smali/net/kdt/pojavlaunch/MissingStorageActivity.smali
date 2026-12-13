.class public Lnet/kdt/pojavlaunch/MissingStorageActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MissingStorageActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 10
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d005f

    .line 11
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/MissingStorageActivity;->setContentView(I)V

    return-void
.end method
