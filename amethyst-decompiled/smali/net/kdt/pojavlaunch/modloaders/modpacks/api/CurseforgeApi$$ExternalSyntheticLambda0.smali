.class public final synthetic Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda0;->f$1:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;

    return-void
.end method


# virtual methods
.method public final getFileInfo()Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda0;->f$1:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->lambda$installCurseforgeZip$0$net-kdt-pojavlaunch-modloaders-modpacks-api-CurseforgeApi(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;

    move-result-object v0

    return-object v0
.end method
