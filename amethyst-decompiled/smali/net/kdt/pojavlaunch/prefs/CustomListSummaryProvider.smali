.class public Lnet/kdt/pojavlaunch/prefs/CustomListSummaryProvider;
.super Ljava/lang/Object;
.source "CustomListSummaryProvider.java"

# interfaces
.implements Landroidx/preference/Preference$SummaryProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public provideSummary(Landroidx/preference/Preference;)Ljava/lang/CharSequence;
    .locals 1

    .line 11
    invoke-virtual {p1}, Landroidx/preference/Preference;->hasKey()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 12
    invoke-virtual {p1}, Landroidx/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 13
    :cond_0
    const-string v0, "@string/mcl_setting_title_renderer_settings"

    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
