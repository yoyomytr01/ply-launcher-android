.class Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$2;
.super Lcom/kdt/pickafile/FileSelectedListener;
.source "ControlLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openSetDefaultDialog()V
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

    .line 572
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$2;->this$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$2;->val$dialog:Landroidx/appcompat/app/AlertDialog;

    invoke-direct {p0}, Lcom/kdt/pickafile/FileSelectedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFileSelected(Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 577
    :try_start_0
    sget-object p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "defaultCtrl"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 578
    sput-object p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULTCTRL_PATH:Ljava/lang/String;

    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$2;->this$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->loadLayout(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 580
    :goto_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$2;->this$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 582
    :goto_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$2;->val$dialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method
