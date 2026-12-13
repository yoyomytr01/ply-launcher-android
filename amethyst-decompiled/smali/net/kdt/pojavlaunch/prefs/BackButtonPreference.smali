.class public Lnet/kdt/pojavlaunch/prefs/BackButtonPreference;
.super Landroidx/preference/Preference;
.source "BackButtonPreference.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 19
    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/prefs/BackButtonPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1, p2}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 15
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/prefs/BackButtonPreference;->init()V

    return-void
.end method

.method private init()V
    .locals 1

    .line 23
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/BackButtonPreference;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_0

    const v0, 0x7f100189

    .line 24
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/BackButtonPreference;->setTitle(I)V

    .line 26
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/BackButtonPreference;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    const v0, 0x7f080074

    .line 27
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/prefs/BackButtonPreference;->setIcon(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method protected onClick()V
    .locals 2

    .line 35
    const-string v0, "back_preference"

    const-string/jumbo v1, "true"

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
