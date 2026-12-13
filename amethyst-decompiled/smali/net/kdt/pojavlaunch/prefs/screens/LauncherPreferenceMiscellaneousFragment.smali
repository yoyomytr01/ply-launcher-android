.class public Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceMiscellaneousFragment;
.super Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;
.source "LauncherPreferenceMiscellaneousFragment.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 0

    const p1, 0x7f130004

    .line 15
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceMiscellaneousFragment;->addPreferencesFromResource(I)V

    .line 16
    const-string/jumbo p1, "zinkPreferSystemDriver"

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceMiscellaneousFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    .line 17
    invoke-virtual {p1}, Landroidx/preference/Preference;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    .line 18
    invoke-static {p2}, Lnet/kdt/pojavlaunch/Tools;->checkVulkanSupport(Landroid/content/pm/PackageManager;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-static {}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils;->getGlInfo()Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;

    move-result-object p2

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/utils/GLInfoUtils$GLInfo;->isAdreno()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 19
    :goto_0
    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->setVisible(Z)V

    return-void
.end method
