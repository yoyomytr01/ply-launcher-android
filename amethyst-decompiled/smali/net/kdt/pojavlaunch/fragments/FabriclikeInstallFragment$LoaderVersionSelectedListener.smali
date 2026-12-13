.class Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoaderVersionSelectedListener;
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
    name = "LoaderVersionSelectedListener"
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

    .line 203
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoaderVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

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

    .line 207
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoaderVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;->version:Ljava/lang/String;

    invoke-static {p2, p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$002(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 208
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoaderVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$200(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Landroid/widget/Button;

    move-result-object p1

    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoaderVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {p2}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$100(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    .line 213
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoaderVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$002(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 214
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoaderVersionSelectedListener;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$200(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Landroid/widget/Button;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method
