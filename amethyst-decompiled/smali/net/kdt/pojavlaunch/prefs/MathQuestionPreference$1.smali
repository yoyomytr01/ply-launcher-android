.class Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$1;
.super Ljava/lang/Object;
.source "MathQuestionPreference.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    .line 35
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->access$000(Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;)Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->access$000(Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;)Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 36
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$1;->this$0:Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->access$000(Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;)Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
