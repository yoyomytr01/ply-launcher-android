.class public final synthetic Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;

.field public final synthetic f$3:Landroid/app/Activity;

.field public final synthetic f$4:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;Ljava/lang/String;Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;->f$2:Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;

    iput-object p4, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;->f$3:Landroid/app/Activity;

    iput-object p5, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;->f$4:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;->f$2:Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;->f$3:Landroid/app/Activity;

    iget-object v4, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;->f$4:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    invoke-virtual {v0, v1, v2, v3, v4}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->lambda$start$0$net-kdt-pojavlaunch-tasks-MinecraftDownloader(Ljava/lang/String;Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V

    return-void
.end method
