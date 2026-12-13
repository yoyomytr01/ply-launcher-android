.class public Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
.super Ljava/lang/Object;
.source "FabricVersion.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/FabricVersion$LoaderDescriptor;
    }
.end annotation


# instance fields
.field public stable:Z

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;->version:Ljava/lang/String;

    return-object v0
.end method
