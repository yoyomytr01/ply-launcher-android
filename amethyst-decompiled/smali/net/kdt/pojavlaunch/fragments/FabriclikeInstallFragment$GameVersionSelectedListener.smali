.class Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;
.super Ljava/lang/Object;
.source "FabriclikeInstallFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GameVersionSelectedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 249
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 252
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;->version:Ljava/lang/String;

    invoke-static {p2, p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$102(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 253
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$800(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Ljava/util/concurrent/Future;

    move-result-object p2

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$900(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/util/concurrent/Future;)V

    .line 254
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$1000(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 259
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$102(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 260
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$800(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Ljava/util/concurrent/Future;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$800(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Ljava/util/concurrent/Future;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 261
    :cond_0
    invoke-virtual {p1, v1}, Landroid/widget/AdapterView;->setAdapter(Landroid/widget/Adapter;)V

    return-void
.end method
