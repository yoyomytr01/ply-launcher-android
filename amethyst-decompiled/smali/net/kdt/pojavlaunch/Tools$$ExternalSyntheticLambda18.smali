.class public final synthetic Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(ZLandroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda18;->f$0:Z

    iput-object p2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda18;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda18;->f$0:Z

    iget-object v1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda18;->f$1:Landroid/content/Context;

    invoke-static {v0, v1, p1, p2}, Lnet/kdt/pojavlaunch/Tools;->lambda$showError$18(ZLandroid/content/Context;Landroid/content/DialogInterface;I)V

    return-void
.end method
