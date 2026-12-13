.class public Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceVideoFragment;
.super Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;
.source "LauncherPreferenceVideoFragment.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;-><init>()V

    return-void
.end method

.method private computeVisibility()V
    .locals 2

    .line 58
    const-string v0, "force_vsync"

    const-class v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {p0, v0, v1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceVideoFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/SwitchPreferenceCompat;

    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_USE_ALTERNATE_SURFACE:Z

    .line 59
    invoke-virtual {v0, v1}, Landroidx/preference/SwitchPreferenceCompat;->setVisible(Z)V

    return-void
.end method


# virtual methods
.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 4

    const p1, 0x7f130006

    .line 22
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceVideoFragment;->addPreferencesFromResource(I)V

    .line 23
    sget p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 26
    const-string p2, "ignoreNotch"

    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceVideoFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_0

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_NOTCH_SIZE:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2, v0}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 28
    const-string p2, "resolutionRatio"

    const-class v0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p0, p2, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceVideoFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object p2

    check-cast p2, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    .line 30
    const-string v0, " %"

    invoke-virtual {p2, v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSuffix(Ljava/lang/String;)V

    const/16 v0, 0x19

    if-ge p1, v0, :cond_1

    const/16 p1, 0x64

    .line 34
    invoke-virtual {p2, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    goto :goto_1

    .line 36
    :cond_1
    invoke-virtual {p2, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 40
    :goto_1
    const-string p1, "sustainedPerformance"

    const-class p2, Landroidx/preference/SwitchPreference;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceVideoFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreference;

    .line 42
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x18

    if-lt p2, v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    invoke-virtual {p1, v2}, Landroidx/preference/SwitchPreference;->setVisible(Z)V

    .line 43
    sget-boolean p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SUSTAINED_PERFORMANCE:Z

    invoke-virtual {p1, p2}, Landroidx/preference/SwitchPreference;->setChecked(Z)V

    .line 45
    const-string p1, "alternate_surface"

    const-class p2, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceVideoFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    sget-boolean p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_USE_ALTERNATE_SURFACE:Z

    invoke-virtual {p1, p2}, Landroidx/preference/SwitchPreferenceCompat;->setChecked(Z)V

    .line 46
    const-string p1, "force_vsync"

    const-class p2, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceVideoFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    sget-boolean p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_FORCE_VSYNC:Z

    invoke-virtual {p1, p2}, Landroidx/preference/SwitchPreferenceCompat;->setChecked(Z)V

    .line 48
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceVideoFragment;->computeVisibility()V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 53
    invoke-super {p0, p1, p2}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 54
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceVideoFragment;->computeVisibility()V

    return-void
.end method
