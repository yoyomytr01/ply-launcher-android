.class public final synthetic Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/LauncherActivity;

.field public final synthetic f$1:Landroidx/preference/Preference;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/LauncherActivity;Landroidx/preference/Preference;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda1;->f$0:Lnet/kdt/pojavlaunch/LauncherActivity;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda1;->f$1:Landroidx/preference/Preference;

    return-void
.end method


# virtual methods
.method public final onPreferenceClick(Landroidx/preference/Preference;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda1;->f$0:Lnet/kdt/pojavlaunch/LauncherActivity;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment$$ExternalSyntheticLambda1;->f$1:Landroidx/preference/Preference;

    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;->lambda$setupNotificationRequestPreference$1(Lnet/kdt/pojavlaunch/LauncherActivity;Landroidx/preference/Preference;Landroidx/preference/Preference;)Z

    move-result p1

    return p1
.end method
