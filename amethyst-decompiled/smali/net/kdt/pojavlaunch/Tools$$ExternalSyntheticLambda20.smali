.class public final synthetic Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/Throwable;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/Throwable;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda20;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda20;->f$1:Ljava/lang/Throwable;

    iput-boolean p3, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda20;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda20;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda20;->f$1:Ljava/lang/Throwable;

    iget-boolean v2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda20;->f$2:Z

    invoke-static {v0, v1, v2, p1, p2}, Lnet/kdt/pojavlaunch/Tools;->lambda$showError$20(Landroid/content/Context;Ljava/lang/Throwable;ZLandroid/content/DialogInterface;I)V

    return-void
.end method
