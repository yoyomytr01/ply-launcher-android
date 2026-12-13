.class public final synthetic Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda2;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;

    return-void
.end method


# virtual methods
.method public final installModpack(Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda2;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;

    invoke-static {v0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->$r8$lambda$ojA6KndzIxFubu3AUgk2z4gIR64(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p1

    return-object p1
.end method
