.class public Lnet/kdt/pojavlaunch/modloaders/FabricVersion$LoaderDescriptor;
.super Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
.source "FabricVersion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LoaderDescriptor"
.end annotation


# instance fields
.field public loader:Lnet/kdt/pojavlaunch/modloaders/FabricVersion;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/FabricVersion$LoaderDescriptor;->loader:Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "null"

    :goto_0
    return-object v0
.end method
