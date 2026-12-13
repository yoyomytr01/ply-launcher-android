.class public final synthetic Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/activity/result/ActivityResultCallback;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/LauncherActivity;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda8;->f$0:Lnet/kdt/pojavlaunch/LauncherActivity;

    return-void
.end method


# virtual methods
.method public final onActivityResult(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda8;->f$0:Lnet/kdt/pojavlaunch/LauncherActivity;

    check-cast p1, Landroid/net/Uri;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/LauncherActivity;->lambda$new$0$net-kdt-pojavlaunch-LauncherActivity(Landroid/net/Uri;)V

    return-void
.end method
