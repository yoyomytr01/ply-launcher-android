.class public final synthetic Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;ILandroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;->f$1:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    iput p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;->f$3:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;->f$1:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    iget v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;->f$3:Landroid/content/Context;

    invoke-static {v0, v1, v2, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$-CC;->$private$lambda$handleInstallation$0(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;ILandroid/content/Context;)V

    return-void
.end method
