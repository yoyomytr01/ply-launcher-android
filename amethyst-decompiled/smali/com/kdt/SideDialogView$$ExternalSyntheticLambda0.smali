.class public final synthetic Lcom/kdt/SideDialogView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kdt/SideDialogView;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/kdt/SideDialogView;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kdt/SideDialogView$$ExternalSyntheticLambda0;->f$0:Lcom/kdt/SideDialogView;

    iput-boolean p2, p0, Lcom/kdt/SideDialogView$$ExternalSyntheticLambda0;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/kdt/SideDialogView$$ExternalSyntheticLambda0;->f$0:Lcom/kdt/SideDialogView;

    iget-boolean v1, p0, Lcom/kdt/SideDialogView$$ExternalSyntheticLambda0;->f$1:Z

    invoke-virtual {v0, v1}, Lcom/kdt/SideDialogView;->lambda$appear$0$com-kdt-SideDialogView(Z)V

    return-void
.end method
