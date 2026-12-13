.class public Lnet/kdt/pojavlaunch/prefs/GamepadRemapPreference;
.super Landroidx/preference/Preference;
.source "GamepadRemapPreference.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 24
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/GamepadRemapPreference;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/GamepadRemapPreference;->init()V

    return-void
.end method

.method private init()V
    .locals 1

    .line 28
    new-instance v0, Lnet/kdt/pojavlaunch/prefs/GamepadRemapPreference$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/prefs/GamepadRemapPreference$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/prefs/GamepadRemapPreference;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/GamepadRemapPreference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$init$0$net-kdt-pojavlaunch-prefs-GamepadRemapPreference(Landroidx/preference/Preference;)Z
    .locals 2

    .line 29
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/GamepadRemapPreference;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lfr/spse/gamepad_remapper/Remapper;->wipePreferences(Landroid/content/Context;)V

    .line 30
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/GamepadRemapPreference;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f100198

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const/4 p1, 0x1

    return p1
.end method
