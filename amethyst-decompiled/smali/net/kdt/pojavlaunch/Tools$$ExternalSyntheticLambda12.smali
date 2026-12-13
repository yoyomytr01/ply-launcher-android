.class public final synthetic Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/CharSequence;

.field public final synthetic f$2:Ljava/lang/CharSequence;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda12;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda12;->f$1:Ljava/lang/CharSequence;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda12;->f$2:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda12;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda12;->f$1:Ljava/lang/CharSequence;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda12;->f$2:Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/Tools;->lambda$dialogOnUiThread$22(Landroid/app/Activity;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void
.end method
