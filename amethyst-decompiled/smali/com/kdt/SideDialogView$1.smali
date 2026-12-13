.class Lcom/kdt/SideDialogView$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SideDialogView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kdt/SideDialogView;->disappear(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kdt/SideDialogView;


# direct methods
.method constructor <init>(Lcom/kdt/SideDialogView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 215
    iput-object p1, p0, Lcom/kdt/SideDialogView$1;->this$0:Lcom/kdt/SideDialogView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 218
    iget-object p1, p0, Lcom/kdt/SideDialogView$1;->this$0:Lcom/kdt/SideDialogView;

    invoke-static {p1}, Lcom/kdt/SideDialogView;->access$000(Lcom/kdt/SideDialogView;)V

    return-void
.end method
