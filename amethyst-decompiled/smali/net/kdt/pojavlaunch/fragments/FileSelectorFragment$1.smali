.class Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$1;
.super Lcom/kdt/pickafile/FileSelectedListener;
.source "FileSelectorFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$1;->this$0:Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;

    invoke-direct {p0}, Lcom/kdt/pickafile/FileSelectedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFileSelected(Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 87
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$1;->this$0:Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->access$000(Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "file_selector"

    invoke-static {p2, p1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 88
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$1;->this$0:Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->removeCurrentFragment(Landroidx/fragment/app/FragmentActivity;)V

    return-void
.end method
