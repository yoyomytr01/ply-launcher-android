.class public abstract Lnet/kdt/pojavlaunch/BaseActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "BaseActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 14
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/LocaleUtils;->setLocale(Landroid/content/Context;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 19
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/LocaleUtils;->setLocale(Landroid/content/Context;)Landroid/content/ContextWrapper;

    .line 21
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->setFullscreen()Z

    move-result p1

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/Tools;->setFullscreen(Landroid/app/Activity;Z)V

    .line 22
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->updateWindowSize(Landroid/app/Activity;)V

    return-void
.end method

.method protected onPostResume()V
    .locals 1

    .line 45
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPostResume()V

    .line 46
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->setFullscreen()Z

    move-result v0

    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/Tools;->setFullscreen(Landroid/app/Activity;Z)V

    .line 47
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->shouldIgnoreNotch()Z

    move-result v0

    invoke-static {v0, p0}, Lnet/kdt/pojavlaunch/Tools;->ignoreNotch(ZLandroid/app/Activity;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 39
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 40
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->checkStorageInteractive(Landroid/app/Activity;)Z

    return-void
.end method

.method public setFullscreen()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected shouldIgnoreNotch()Z
    .locals 1

    .line 52
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_IGNORE_NOTCH:Z

    return v0
.end method

.method public startActivity(Landroid/content/Intent;)V
    .locals 0

    .line 33
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
