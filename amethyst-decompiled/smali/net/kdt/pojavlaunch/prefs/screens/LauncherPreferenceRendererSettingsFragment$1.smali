.class Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;
.super Ljava/lang/Object;
.source "LauncherPreferenceRendererSettingsFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;

.field final synthetic val$editText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;Landroid/widget/EditText;)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 33
    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;->this$0:Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;->val$editText:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 1

    .line 48
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;->val$editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 49
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;->val$editText:Landroid/widget/EditText;

    const-string p2, "0"

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 52
    :cond_0
    :try_start_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;->val$editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/32 p3, 0x7fffffff

    cmp-long v0, p1, p3

    if-gtz v0, :cond_1

    return-void

    .line 54
    :catch_0
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;->val$editText:Landroid/widget/EditText;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;->this$0:Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f10009d

    invoke-virtual {p2, p3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    .line 55
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;->val$editText:Landroid/widget/EditText;

    const p2, 0x7fffffff

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
