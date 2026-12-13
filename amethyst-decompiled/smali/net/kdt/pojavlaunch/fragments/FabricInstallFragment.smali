.class public Lnet/kdt/pojavlaunch/fragments/FabricInstallFragment;
.super Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;
.source "FabricInstallFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "FabricInstallFragment"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 11
    sget-object v0, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->FABRIC_UTILS:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    const-string v1, "FabricInstallFragment"

    invoke-direct {p0, v0, v1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;-><init>(Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;Ljava/lang/String;)V

    return-void
.end method
