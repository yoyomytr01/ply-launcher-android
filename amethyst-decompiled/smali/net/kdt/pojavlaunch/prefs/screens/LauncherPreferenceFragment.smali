.class public Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;
.super Landroidx/preference/PreferenceFragmentCompat;
.source "LauncherPreferenceFragment.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroidx/preference/PreferenceFragmentCompat;-><init>()V

    return-void
.end method

.method static synthetic lambda$setupNotificationRequestPreference$0(Landroidx/preference/Preference;)V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-virtual {p0, v0}, Landroidx/preference/Preference;->setVisible(Z)V

    return-void
.end method

.method static synthetic lambda$setupNotificationRequestPreference$1(Lnet/kdt/pojavlaunch/LauncherActivity;Landroidx/preference/Preference;Landroidx/preference/Preference;)Z
    .locals 0

    .line 44
    new-instance p2, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda0;-><init>(Landroidx/preference/Preference;)V

    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/LauncherActivity;->askForNotificationPermission(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$setupNotificationRequestPreference$2(Landroidx/preference/Preference;)V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p0, v0}, Landroidx/preference/Preference;->setVisible(Z)V

    return-void
.end method

.method static synthetic lambda$setupNotificationRequestPreference$3(Lnet/kdt/pojavlaunch/LauncherActivity;Landroidx/preference/Preference;Landroidx/preference/Preference;)Z
    .locals 0

    .line 49
    new-instance p2, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda3;

    invoke-direct {p2, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda3;-><init>(Landroidx/preference/Preference;)V

    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/LauncherActivity;->askForMicrophonePermission(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0
.end method

.method private setupNotificationRequestPreference()V
    .locals 4

    .line 37
    const-string v0, "notification_permission_request"

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 38
    const-string v1, "microphone_permission_request"

    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    .line 39
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    .line 40
    instance-of v3, v2, Lnet/kdt/pojavlaunch/LauncherActivity;

    if-eqz v3, :cond_0

    .line 41
    check-cast v2, Lnet/kdt/pojavlaunch/LauncherActivity;

    .line 42
    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/LauncherActivity;->checkForNotificationPermission()Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v3}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 43
    new-instance v3, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda1;

    invoke-direct {v3, v2, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;Landroidx/preference/Preference;)V

    invoke-virtual {v0, v3}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 47
    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/LauncherActivity;->checkForMicrophonePermission()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->setVisible(Z)V

    .line 48
    new-instance v0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda2;

    invoke-direct {v0, v2, v1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;Landroidx/preference/Preference;)V

    invoke-virtual {v1, v0}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 53
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setVisible(Z)V

    :goto_0
    return-void
.end method


# virtual methods
.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 0

    const p1, 0x7f130003

    .line 32
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->addPreferencesFromResource(I)V

    .line 33
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->setupNotificationRequestPreference()V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 66
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->getPreferenceManager()Landroidx/preference/PreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/preference/PreferenceManager;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 67
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 68
    :cond_0
    invoke-super {p0}, Landroidx/preference/PreferenceFragmentCompat;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 59
    invoke-super {p0}, Landroidx/preference/PreferenceFragmentCompat;->onResume()V

    .line 60
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->getPreferenceManager()Landroidx/preference/PreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/preference/PreferenceManager;->getSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 61
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    :cond_0
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 73
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->loadPreferences(Landroid/content/Context;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    .line 26
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06001d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 27
    invoke-super {p0, p1, p2}, Landroidx/preference/PreferenceFragmentCompat;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method

.method protected requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;
    .locals 3

    .line 77
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 79
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Preference "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is null"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroidx/preference/Preference;",
            ">(",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 83
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    .line 84
    invoke-virtual {p2, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 85
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Preference "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not an instance of "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
