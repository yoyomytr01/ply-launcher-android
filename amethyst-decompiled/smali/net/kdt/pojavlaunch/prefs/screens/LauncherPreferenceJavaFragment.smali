.class public Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;
.super Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;
.source "LauncherPreferenceJavaFragment.java"


# instance fields
.field private mDialogScreen:Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;

.field private mSwitchAutoJRE:Landroidx/preference/SwitchPreference;

.field private final mVmInstallLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 22
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;-><init>()V

    .line 25
    new-instance v0, Lnet/kdt/pojavlaunch/contracts/OpenDocumentWithExtension;

    const-string/jumbo v1, "xz"

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/contracts/OpenDocumentWithExtension;-><init>(Ljava/lang/String;)V

    new-instance v1, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;)V

    .line 26
    invoke-virtual {p0, v0, v1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->mVmInstallLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method private openMultiRTDialog()V
    .locals 3

    .line 69
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->mDialogScreen:Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;

    if-nez v0, :cond_0

    .line 70
    new-instance v0, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->mDialogScreen:Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;

    .line 71
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->mVmInstallLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->prepare(Landroid/content/Context;Landroidx/activity/result/ActivityResultLauncher;)V

    .line 73
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->mDialogScreen:Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->show()V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$net-kdt-pojavlaunch-prefs-screens-LauncherPreferenceJavaFragment(Landroid/net/Uri;)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    .line 27
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/Tools;->installRuntimeFromUri(Landroid/content/Context;Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onCreatePreferences$1$net-kdt-pojavlaunch-prefs-screens-LauncherPreferenceJavaFragment(Landroidx/preference/Preference;)Z
    .locals 0

    .line 63
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->openMultiRTDialog()V

    const/4 p1, 0x1

    return p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 32
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 33
    const-string p1, "disable_autojre_select"

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreference;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->mSwitchAutoJRE:Landroidx/preference/SwitchPreference;

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Stops automatic selection of which runtime to use in \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v1, 0x7f1000ee

    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/SwitchPreference;->setSummary(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 3

    .line 40
    sget p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    const p2, 0x7f130002

    .line 42
    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->addPreferencesFromResource(I)V

    .line 44
    const-string p2, "allocation"

    const-class v0, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    invoke-virtual {p0, p2, v0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->requirePreference(Ljava/lang/CharSequence;Ljava/lang/Class;)Landroidx/preference/Preference;

    move-result-object p2

    check-cast p2, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;

    .line 48
    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->getTotalDeviceMemory(Landroid/content/Context;)I

    move-result v0

    .line 50
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is32BitsDevice()Z

    move-result v1

    const/16 v2, 0x400

    if-nez v1, :cond_2

    const/16 v1, 0x800

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0xbf8

    if-ge v0, v1, :cond_1

    const/16 v2, 0x320

    :cond_1
    sub-int/2addr v0, v2

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 53
    :goto_1
    invoke-virtual {p2, v0}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setMaxKeepIncrement(I)V

    .line 54
    invoke-virtual {p2, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setValue(I)V

    .line 55
    const-string p1, " MB"

    invoke-virtual {p2, p1}, Lnet/kdt/pojavlaunch/prefs/CustomSeekBarPreference;->setSuffix(Ljava/lang/String;)V

    .line 57
    const-string p1, "javaArgs"

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/EditTextPreference;

    if-eqz p1, :cond_3

    .line 59
    new-instance p2, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, p2}, Landroidx/preference/EditTextPreference;->setOnBindEditTextListener(Landroidx/preference/EditTextPreference$OnBindEditTextListener;)V

    .line 62
    :cond_3
    const-string p1, "install_jre"

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;->requirePreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    new-instance p2, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceJavaFragment;)V

    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method
