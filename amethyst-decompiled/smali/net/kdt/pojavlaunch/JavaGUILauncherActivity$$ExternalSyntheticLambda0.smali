.class public final synthetic Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda0;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda0;->f$2:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->lambda$startModInstaller$3$net-kdt-pojavlaunch-JavaGUILauncherActivity(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method
