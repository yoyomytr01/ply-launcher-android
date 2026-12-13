.class public Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;
.super Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;
.source "LauncherPreferenceControlFragment.java"


# instance fields
.field private mGyroAvailable:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->mGyroAvailable:Z

    return-void
.end method

.method private computeVisibility()V
    .locals 2

    .line 93
    const-string/jumbo v0, "timeLongPressTrigger"

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 94
    const-string v0, "gyroSensitivity"

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 95
    const-string v0, "gyroSampleRate"

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 96
    const-string v0, "gyroInvertX"

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 97
    const-string v0, "gyroInvertY"

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 98
    const-string v0, "gyroSmoothing"

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    return-void
.end method


# virtual methods
.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 9

    .line 20
    sget p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_LONGPRESS_TRIGGER:I

    .line 21
    sget p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTONSIZE:F

    float-to-int p2, p2

    .line 22
    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESCALE:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 23
    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SAMPLE_RATE:I

    .line 24
    sget v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_TOUCHCONTROLLER_VIBRATE_LENGTH:I

    .line 25
    sget v4, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESPEED:F

    .line 26
    sget v5, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SENSITIVITY:F

    .line 27
    sget v6, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEADZONE_SCALE:F

    const/high16 v7, 0x7f130000

    .line 31
    invoke-virtual {p0, v7}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->addPreferencesFromResource(I)V

    .line 33
    const-string/jumbo v7, "timeLongPressTrigger"

    const-class v8, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p0, v7, v8}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object v7

    check-cast v7, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    .line 35
    invoke-virtual {v7, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 36
    const-string p1, " ms"

    invoke-virtual {v7, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSuffix(Ljava/lang/String;)V

    .line 38
    const-string v7, "buttonscale"

    const-class v8, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p0, v7, v8}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object v7

    check-cast v7, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    .line 40
    invoke-virtual {v7, p2}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 41
    const-string p2, " %"

    invoke-virtual {v7, p2}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSuffix(Ljava/lang/String;)V

    .line 43
    const-string v7, "mousescale"

    const-class v8, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p0, v7, v8}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object v7

    check-cast v7, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    .line 45
    invoke-virtual {v7, v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 46
    invoke-virtual {v7, p2}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSuffix(Ljava/lang/String;)V

    .line 48
    const-string v0, "mousespeed"

    const-class v7, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p0, v0, v7}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    mul-float v4, v4, v1

    float-to-int v4, v4

    .line 50
    invoke-virtual {v0, v4}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 51
    invoke-virtual {v0, p2}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSuffix(Ljava/lang/String;)V

    .line 53
    const-string v0, "gamepad_deadzone_scale"

    const-class v4, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p0, v0, v4}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    mul-float v6, v6, v1

    float-to-int v4, v6

    .line 55
    invoke-virtual {v0, v4}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 56
    invoke-virtual {v0, p2}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSuffix(Ljava/lang/String;)V

    .line 59
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 61
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->deviceSupportsGyro(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->mGyroAvailable:Z

    .line 63
    :cond_0
    const-string v0, "gyroCategory"

    const-class v4, Landroidx/preference/PreferenceCategory;

    invoke-virtual {p0, v0, v4}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Landroidx/preference/PreferenceCategory;

    .line 65
    iget-boolean v4, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->mGyroAvailable:Z

    invoke-virtual {v0, v4}, Landroidx/preference/PreferenceCategory;->setVisible(Z)V

    .line 67
    const-string v0, "gyroSensitivity"

    const-class v4, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p0, v0, v4}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    mul-float v5, v5, v1

    float-to-int v1, v5

    .line 69
    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 70
    invoke-virtual {v0, p2}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSuffix(Ljava/lang/String;)V

    .line 72
    const-string p2, "gyroSampleRate"

    const-class v0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p0, p2, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object p2

    check-cast p2, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    .line 74
    invoke-virtual {p2, v2}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 75
    invoke-virtual {p2, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSuffix(Ljava/lang/String;)V

    .line 77
    const-string/jumbo p2, "touchControllerVibrateLength"

    const-class v0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p0, p2, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object p2

    check-cast p2, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    .line 80
    invoke-virtual {p2, v3}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 81
    invoke-virtual {p2, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSuffix(Ljava/lang/String;)V

    .line 83
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->computeVisibility()V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 88
    invoke-super {p0, p1, p2}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 89
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceControlFragment;->computeVisibility()V

    return-void
.end method
