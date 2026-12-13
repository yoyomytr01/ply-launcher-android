.class public final synthetic Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:[B


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/io/File;[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$$ExternalSyntheticLambda1;->f$2:[B

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$$ExternalSyntheticLambda1;->f$2:[B

    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller;->lambda$installModpack$0(Ljava/lang/String;Ljava/io/File;[B)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method
