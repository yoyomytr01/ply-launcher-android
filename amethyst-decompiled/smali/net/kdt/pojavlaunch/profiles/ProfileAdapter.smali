.class public Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;
.super Landroid/widget/BaseAdapter;
.source "ProfileAdapter.java"


# instance fields
.field private final dummy:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

.field private mExtraEntires:[Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

.field private mProfileList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mProfiles:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 31
    new-instance v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->dummy:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    .line 36
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->reloadProfiles([Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 2

    .line 44
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfileList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mExtraEntires:[Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    array-length v1, v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 2

    .line 53
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfileList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int v1, p1, v0

    if-ge p1, v0, :cond_0

    .line 56
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfileList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 57
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfiles:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    :cond_0
    if-ltz v1, :cond_1

    .line 58
    iget-object p1, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mExtraEntires:[Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    array-length v0, p1

    if-ge v1, v0, :cond_1

    .line 59
    aget-object p1, p1, v1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 85
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0d0040

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 86
    :cond_0
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    const/4 p3, 0x1

    invoke-virtual {p0, p2, p1, p3}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->setView(Landroid/view/View;Ljava/lang/Object;Z)V

    return-object p2
.end method

.method public notifyDataSetChanged()V
    .locals 3

    .line 77
    new-instance v0, Ljava/util/HashMap;

    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfiles:Ljava/util/Map;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfiles:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfileList:Ljava/util/List;

    .line 79
    invoke-super {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public reloadProfiles()V
    .locals 3

    .line 138
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    .line 139
    new-instance v0, Ljava/util/HashMap;

    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfiles:Ljava/util/Map;

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfiles:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfileList:Ljava/util/List;

    .line 141
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public reloadProfiles([Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 146
    new-array p1, p1, [Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mExtraEntires:[Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    goto :goto_0

    .line 147
    :cond_0
    iput-object p1, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mExtraEntires:[Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    .line 148
    :goto_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->reloadProfiles()V

    return-void
.end method

.method public resolveProfileIndex(Ljava/lang/String;)I
    .locals 1

    .line 67
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfileList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public setView(Landroid/view/View;Ljava/lang/Object;Z)V
    .locals 1

    .line 129
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 130
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->setViewProfile(Landroid/view/View;Ljava/lang/String;Z)V

    goto :goto_0

    .line 131
    :cond_0
    instance-of p3, p2, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    if-eqz p3, :cond_1

    .line 132
    check-cast p2, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->setViewExtra(Landroid/view/View;Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setViewExtra(Landroid/view/View;Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V
    .locals 3

    .line 122
    check-cast p1, Lfr/spse/extended_view/ExtendedTextView;

    .line 123
    iget-object v0, p2, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Lfr/spse/extended_view/ExtendedTextView;->getCompoundsDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x2

    aget-object v1, v1, v2

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1, v2}, Lfr/spse/extended_view/ExtendedTextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 124
    iget p2, p2, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;->name:I

    invoke-virtual {p1, p2}, Lfr/spse/extended_view/ExtendedTextView;->setText(I)V

    const/4 p2, 0x0

    .line 125
    invoke-virtual {p1, p2}, Lfr/spse/extended_view/ExtendedTextView;->setBackgroundColor(I)V

    return-void
.end method

.method public setViewProfile(Landroid/view/View;Ljava/lang/String;Z)V
    .locals 6

    .line 91
    move-object v0, p1

    check-cast v0, Lfr/spse/extended_view/ExtendedTextView;

    .line 93
    iget-object v1, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->mProfiles:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    if-nez v1, :cond_0

    .line 94
    iget-object v1, p0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->dummy:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    .line 95
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget-object v3, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->icon:Ljava/lang/String;

    invoke-static {v2, p2, v3}, Lnet/kdt/pojavlaunch/profiles/ProfileIconCache;->fetchIcon(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 96
    invoke-virtual {v0}, Lfr/spse/extended_view/ExtendedTextView;->getCompoundsDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const/4 v4, 0x2

    aget-object v3, v3, v4

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5, v3, v5}, Lfr/spse/extended_view/ExtendedTextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 100
    iget-object v2, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "New"

    iget-object v3, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v5, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    .line 101
    :cond_1
    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 103
    sget-object v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->LATEST_RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 104
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f1001cf

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 105
    :cond_2
    sget-object v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->LATEST_SNAPSHOT:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 106
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f1001d0

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    if-nez v1, :cond_4

    if-eqz v5, :cond_4

    .line 109
    invoke-virtual {v0, v5}, Lfr/spse/extended_view/ExtendedTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_4
    if-eqz v1, :cond_5

    if-nez v5, :cond_5

    .line 111
    invoke-virtual {v0, v1}, Lfr/spse/extended_view/ExtendedTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 112
    :cond_5
    new-array v2, v4, [Ljava/lang/Object;

    aput-object v5, v2, p1

    const/4 v3, 0x1

    aput-object v1, v2, v3

    const-string v1, "%s - %s"

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lfr/spse/extended_view/ExtendedTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    if-eqz p3, :cond_7

    .line 116
    sget-object p3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "currentProfile"

    const-string v2, ""

    invoke-interface {p3, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 117
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    const/4 p1, -0x1

    const/16 p2, 0x3c

    invoke-static {p1, p2}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    :cond_6
    invoke-virtual {v0, p1}, Lfr/spse/extended_view/ExtendedTextView;->setBackgroundColor(I)V

    goto :goto_2

    .line 118
    :cond_7
    invoke-virtual {v0, p1}, Lfr/spse/extended_view/ExtendedTextView;->setBackgroundColor(I)V

    :goto_2
    return-void
.end method
