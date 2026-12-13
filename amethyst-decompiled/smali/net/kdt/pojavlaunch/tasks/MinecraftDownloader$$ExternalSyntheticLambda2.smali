.class public final synthetic Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda2;->f$0:Ljava/io/File;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda2;->f$1:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda2;->f$0:Ljava/io/File;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda2;->f$1:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->lambda$downloadGameJson$1(Ljava/io/File;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
