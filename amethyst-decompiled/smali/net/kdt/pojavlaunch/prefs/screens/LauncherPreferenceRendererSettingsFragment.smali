.class public Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;
.super Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;
.source "LauncherPreferenceRendererSettingsFragment.java"


# instance fields
.field ComputeMultiDrawPreference:Landroidx/preference/SwitchPreference;

.field GLSLCachePreference:Landroidx/preference/EditTextPreference;

.field MultiDrawEmulationPreference:Landroidx/preference/ListPreference;

.field MultiDrawSummaryProvider:Landroidx/preference/Preference$SummaryProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;-><init>()V

    return-void
.end method

.method private updateGLSLCacheSummary()V
    .locals 3

    .line 88
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->GLSLCachePreference:Landroidx/preference/EditTextPreference;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/preference/EditTextPreference;

    invoke-virtual {v0}, Landroidx/preference/EditTextPreference;->getText()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->GLSLCachePreference:Landroidx/preference/EditTextPreference;

    invoke-virtual {v0}, Landroidx/preference/EditTextPreference;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 90
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->GLSLCachePreference:Landroidx/preference/EditTextPreference;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->GLSLCachePreference:Landroidx/preference/EditTextPreference;

    invoke-virtual {v2}, Landroidx/preference/EditTextPreference;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " MB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/EditTextPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 89
    :cond_1
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->GLSLCachePreference:Landroidx/preference/EditTextPreference;

    const v1, 0x7f1000c5

    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/EditTextPreference;->setSummary(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 92
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private updateMultiDrawSummary()V
    .locals 2

    .line 71
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->MultiDrawEmulationPreference:Landroidx/preference/ListPreference;

    if-eqz v0, :cond_2

    .line 72
    invoke-virtual {v0}, Landroidx/preference/ListPreference;->getSummaryProvider()Landroidx/preference/Preference$SummaryProvider;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 73
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->MultiDrawEmulationPreference:Landroidx/preference/ListPreference;

    invoke-virtual {v0}, Landroidx/preference/ListPreference;->getSummaryProvider()Landroidx/preference/Preference$SummaryProvider;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->MultiDrawSummaryProvider:Landroidx/preference/Preference$SummaryProvider;

    .line 75
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->ComputeMultiDrawPreference:Landroidx/preference/SwitchPreference;

    invoke-virtual {v0}, Landroidx/preference/SwitchPreference;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 76
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->MultiDrawEmulationPreference:Landroidx/preference/ListPreference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/preference/ListPreference;->setEnabled(Z)V

    .line 77
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->MultiDrawEmulationPreference:Landroidx/preference/ListPreference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/preference/ListPreference;->setSummaryProvider(Landroidx/preference/Preference$SummaryProvider;)V

    .line 78
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->MultiDrawEmulationPreference:Landroidx/preference/ListPreference;

    const-string v1, "(Experimental) Compute"

    invoke-virtual {v0, v1}, Landroidx/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 79
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->MultiDrawEmulationPreference:Landroidx/preference/ListPreference;

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    .line 80
    invoke-virtual {v0, v1}, Landroidx/preference/ListPreference;->setEnabled(Z)V

    .line 81
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->MultiDrawEmulationPreference:Landroidx/preference/ListPreference;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->MultiDrawSummaryProvider:Landroidx/preference/Preference$SummaryProvider;

    invoke-virtual {v0, v1}, Landroidx/preference/ListPreference;->setSummaryProvider(Landroidx/preference/Preference$SummaryProvider;)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreatePreferences$0$net-kdt-pojavlaunch-prefs-screens-LauncherPreferenceRendererSettingsFragment(Landroid/widget/EditText;)V
    .locals 1

    .line 0
    const/4 v0, 0x2

    .line 32
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 33
    new-instance v0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$1;-><init>(Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;Landroid/widget/EditText;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 0

    const p1, 0x7f130005

    .line 27
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->addPreferencesFromResource(I)V

    .line 28
    const-string p1, "mg_renderer_setting_glsl_cache_size"

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/EditTextPreference;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->GLSLCachePreference:Landroidx/preference/EditTextPreference;

    .line 29
    const-string p1, "mg_renderer_multidrawCompute"

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreference;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->ComputeMultiDrawPreference:Landroidx/preference/SwitchPreference;

    .line 30
    const-string p1, "mg_renderer_setting_multidraw"

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/ListPreference;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->MultiDrawEmulationPreference:Landroidx/preference/ListPreference;

    .line 31
    iget-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->GLSLCachePreference:Landroidx/preference/EditTextPreference;

    new-instance p2, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;)V

    invoke-virtual {p1, p2}, Landroidx/preference/EditTextPreference;->setOnBindEditTextListener(Landroidx/preference/EditTextPreference$OnBindEditTextListener;)V

    .line 59
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->updateGLSLCacheSummary()V

    .line 60
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->updateMultiDrawSummary()V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 65
    const-string p1, "mg_renderer_setting_glsl_cache_size"

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/EditTextPreference;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->GLSLCachePreference:Landroidx/preference/EditTextPreference;

    .line 66
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->updateGLSLCacheSummary()V

    .line 67
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceRendererSettingsFragment;->updateMultiDrawSummary()V

    return-void
.end method
