.class public final synthetic Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Landroid/app/ProgressDialog;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;Landroid/net/Uri;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda3;->f$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda3;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda3;->f$2:Landroid/app/ProgressDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda3;->f$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda3;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda3;->f$2:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->lambda$onCreate$2$net-kdt-pojavlaunch-JavaGUILauncherActivity(Landroid/net/Uri;Landroid/app/ProgressDialog;)V

    return-void
.end method
