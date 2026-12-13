.class Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$1;
.super Lcom/kdt/pickafile/FileSelectedListener;
.source "ControlLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openLoadDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

.field final synthetic val$dialog:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Landroidx/appcompat/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 548
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$1;->val$dialog:Landroidx/appcompat/app/AlertDialog;

    invoke-direct {p0}, Lcom/kdt/pickafile/FileSelectedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFileSelected(Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 553
    :try_start_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->loadLayout(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 555
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 557
    :goto_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$1;->val$dialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method
