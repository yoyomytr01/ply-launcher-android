.class public final synthetic Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnSystemUiVisibilityChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;ZLandroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda9;->f$0:Landroid/app/Activity;

    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda9;->f$1:Z

    iput-object p3, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda9;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onSystemUiVisibilityChange(I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda9;->f$0:Landroid/app/Activity;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda9;->f$1:Z

    iget-object v2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda9;->f$2:Landroid/view/View;

    invoke-static {v0, v1, v2, p1}, Lnet/kdt/pojavlaunch/Tools;->lambda$setFullscreen$17(Landroid/app/Activity;ZLandroid/view/View;I)V

    return-void
.end method
