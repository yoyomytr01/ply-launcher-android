.class public Lnet/kdt/pojavlaunch/fragments/QuiltInstallFragment;
.super Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;
.source "QuiltInstallFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "QuiltInstallFragment"

.field private static sTaskProxy:Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 12
    sget-object v0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->QUILT_UTILS:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    const-string v1, "QuiltInstallFragment"

    invoke-direct {p0, v0, v1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;-><init>(Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;Ljava/lang/String;)V

    return-void
.end method
