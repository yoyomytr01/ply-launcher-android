.class public final synthetic Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda1;->f$0:Ljava/io/File;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda1;->f$1:Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda1;->f$0:Ljava/io/File;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda1;->f$1:Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->lambda$downloadAssetsIndex$2(Ljava/io/File;Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
