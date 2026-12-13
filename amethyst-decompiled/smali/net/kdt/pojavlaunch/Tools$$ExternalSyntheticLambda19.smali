.class public final synthetic Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/Throwable;

.field public final synthetic f$4:Z

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$0:Landroid/content/Context;

    iput p2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$1:I

    iput-object p3, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$3:Ljava/lang/Throwable;

    iput-boolean p5, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$4:Z

    iput-boolean p6, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$5:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$0:Landroid/content/Context;

    iget v1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$1:I

    iget-object v2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$3:Ljava/lang/Throwable;

    iget-boolean v4, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$4:Z

    iget-boolean v5, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda19;->f$5:Z

    move-object v6, p1

    move v7, p2

    invoke-static/range {v0 .. v7}, Lnet/kdt/pojavlaunch/Tools;->lambda$showError$19(Landroid/content/Context;ILjava/lang/String;Ljava/lang/Throwable;ZZLandroid/content/DialogInterface;I)V

    return-void
.end method
