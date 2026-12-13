.class public final synthetic Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;

    return-void
.end method


# virtual methods
.method public final installModpack(Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;

    invoke-static {v0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;->$r8$lambda$oB6341vUP8-mjcHRv6mo-QpESwc(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModrinthApi;Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p1

    return-object p1
.end method
