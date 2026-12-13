.class public final synthetic Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Ljava/lang/Throwable;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:I

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(ZLjava/lang/Throwable;Ljava/lang/String;Landroid/content/Context;IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$0:Z

    iput-object p2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$1:Ljava/lang/Throwable;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$3:Landroid/content/Context;

    iput p5, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$4:I

    iput-boolean p6, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$5:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$0:Z

    iget-object v1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$1:Ljava/lang/Throwable;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$3:Landroid/content/Context;

    iget v4, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$4:I

    iget-boolean v5, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda21;->f$5:Z

    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/Tools;->lambda$showError$21(ZLjava/lang/Throwable;Ljava/lang/String;Landroid/content/Context;IZ)V

    return-void
.end method
