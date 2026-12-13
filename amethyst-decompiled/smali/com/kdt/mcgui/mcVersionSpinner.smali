.class public Lcom/kdt/mcgui/mcVersionSpinner;
.super Lfr/spse/extended_view/ExtendedTextView;
.source "mcVersionSpinner.java"


# static fields
.field private static final VERSION_SPINNER_PROFILE_CREATE:I


# instance fields
.field private mListView:Landroid/widget/ListView;

.field private mPopupAnimation:Ljava/lang/Object;

.field private mPopupWindow:Landroid/widget/PopupWindow;

.field private final mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

.field private mSelectedIndex:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 43
    invoke-direct {p0, p1}, Lfr/spse/extended_view/ExtendedTextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 56
    iput-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mListView:Landroid/widget/ListView;

    .line 57
    iput-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    .line 61
    new-instance v0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    const/4 v1, 0x1

    new-array v1, v1, [Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    new-instance v2, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    .line 64
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f080072

    invoke-static {v3, v4, p1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 v3, 0x0

    const v4, 0x7f10006b

    invoke-direct {v2, v3, v4, p1}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;-><init>(IILandroid/graphics/drawable/Drawable;)V

    aput-object v2, v1, v3

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;-><init>([Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V

    iput-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    .line 44
    invoke-direct {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 47
    invoke-direct {p0, p1, p2}, Lfr/spse/extended_view/ExtendedTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 56
    iput-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mListView:Landroid/widget/ListView;

    .line 57
    iput-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    .line 61
    new-instance p2, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    const/4 v0, 0x1

    new-array v0, v0, [Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    new-instance v1, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    .line 64
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f080072

    invoke-static {v2, v3, p1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 v2, 0x0

    const v3, 0x7f10006b

    invoke-direct {v1, v2, v3, p1}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;-><init>(IILandroid/graphics/drawable/Drawable;)V

    aput-object v1, v0, v2

    invoke-direct {p2, v0}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;-><init>([Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V

    iput-object p2, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    .line 48
    invoke-direct {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 51
    invoke-direct {p0, p1, p2, p3}, Lfr/spse/extended_view/ExtendedTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 56
    iput-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mListView:Landroid/widget/ListView;

    .line 57
    iput-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    .line 61
    new-instance p2, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    const/4 p3, 0x1

    new-array p3, p3, [Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    new-instance v0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    .line 64
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080072

    invoke-static {v1, v2, p1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 v1, 0x0

    const v2, 0x7f10006b

    invoke-direct {v0, v1, v2, p1}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;-><init>(IILandroid/graphics/drawable/Drawable;)V

    aput-object v0, p3, v1

    invoke-direct {p2, p3}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;-><init>([Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V

    iput-object p2, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    .line 52
    invoke-direct {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/kdt/mcgui/mcVersionSpinner;)Landroid/widget/PopupWindow;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method static synthetic access$100(Lcom/kdt/mcgui/mcVersionSpinner;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getPopupWindow()V

    return-void
.end method

.method static synthetic access$200(Lcom/kdt/mcgui/mcVersionSpinner;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mSelectedIndex:I

    return p0
.end method

.method static synthetic access$300(Lcom/kdt/mcgui/mcVersionSpinner;)Landroid/widget/ListView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mListView:Landroid/widget/ListView;

    return-object p0
.end method

.method private getPopupWindow()V
    .locals 4

    .line 148
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0d005d

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/kdt/mcgui/mcVersionSpinner;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mListView:Landroid/widget/ListView;

    .line 149
    iget-object v1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 150
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mListView:Landroid/widget/ListView;

    new-instance v1, Lcom/kdt/mcgui/mcVersionSpinner$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/kdt/mcgui/mcVersionSpinner$$ExternalSyntheticLambda2;-><init>(Lcom/kdt/mcgui/mcVersionSpinner;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 161
    new-instance v0, Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mListView:Landroid/widget/ListView;

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070065

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    iput-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    const/high16 v1, 0x40a00000    # 5.0f

    .line 162
    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 163
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setClippingEnabled(Z)V

    .line 166
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 167
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 168
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    new-instance v1, Lcom/kdt/mcgui/mcVersionSpinner$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/kdt/mcgui/mcVersionSpinner$$ExternalSyntheticLambda3;-><init>(Lcom/kdt/mcgui/mcVersionSpinner;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setTouchInterceptor(Landroid/view/View$OnTouchListener;)V

    .line 178
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    .line 179
    new-instance v0, Landroid/transition/Slide;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Landroid/transition/Slide;-><init>(I)V

    iput-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupAnimation:Ljava/lang/Object;

    .line 180
    iget-object v1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    check-cast v0, Landroid/transition/Transition;

    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    .line 181
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupAnimation:Ljava/lang/Object;

    check-cast v1, Landroid/transition/Transition;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    :cond_0
    return-void
.end method

.method private hidePopup(Z)V
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 187
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_1

    .line 188
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    .line 189
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    .line 190
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 191
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupAnimation:Ljava/lang/Object;

    check-cast v0, Landroid/transition/Transition;

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    .line 192
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupAnimation:Ljava/lang/Object;

    check-cast v0, Landroid/transition/Transition;

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/widget/PopupWindow;Landroid/transition/Transition;)V

    goto :goto_0

    .line 194
    :cond_1
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    :goto_0
    return-void
.end method

.method private init()V
    .locals 5

    .line 100
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070024

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/kdt/mcgui/mcVersionSpinner;->setTextSize(IF)V

    const/16 v0, 0x10

    .line 101
    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/mcVersionSpinner;->setGravity(I)V

    .line 102
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f07005f

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    .line 103
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070261

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    .line 104
    invoke-virtual {p0, v0, v1, v2, v1}, Lcom/kdt/mcgui/mcVersionSpinner;->setPaddingRelative(IIII)V

    .line 105
    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/mcVersionSpinner;->setCompoundDrawablePadding(I)V

    .line 108
    const-string v0, "refresh_version"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->consumeValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 110
    const-string v2, "deleted_profile"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 111
    :cond_0
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getProfileAdapter()Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    move-result-object v2

    invoke-virtual {v2, v0}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->resolveProfileIndex(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    .line 113
    :cond_1
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    sget-object v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v3, "currentProfile"

    const-string v4, ""

    .line 114
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 113
    invoke-virtual {v0, v2}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->resolveProfileIndex(Ljava/lang/String;)I

    move-result v0

    .line 116
    :goto_0
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/mcVersionSpinner;->setProfileSelection(I)V

    .line 119
    new-instance v0, Lcom/kdt/mcgui/mcVersionSpinner$1;

    invoke-direct {v0, p0}, Lcom/kdt/mcgui/mcVersionSpinner$1;-><init>(Lcom/kdt/mcgui/mcVersionSpinner;)V

    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/mcVersionSpinner;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private performExtraAction(Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V
    .locals 3

    .line 138
    iget p1, p1, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;->id:I

    if-nez p1, :cond_0

    .line 139
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcVersionSpinner;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    const-class v0, Lnet/kdt/pojavlaunch/fragments/ProfileTypeSelectFragment;

    const-string v1, "ProfileTypeSelectFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getProfileAdapter()Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    return-object v0
.end method

.method synthetic lambda$getPopupWindow$0$com-kdt-mcgui-mcVersionSpinner(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 151
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    invoke-virtual {p1, p3}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    .line 152
    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    .line 153
    invoke-direct {p0, p1}, Lcom/kdt/mcgui/mcVersionSpinner;->hidePopup(Z)V

    .line 154
    invoke-virtual {p0, p3}, Lcom/kdt/mcgui/mcVersionSpinner;->setProfileSelection(I)V

    goto :goto_0

    .line 155
    :cond_0
    instance-of p2, p1, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    if-eqz p2, :cond_1

    const/4 p2, 0x0

    .line 156
    invoke-direct {p0, p2}, Lcom/kdt/mcgui/mcVersionSpinner;->hidePopup(Z)V

    .line 157
    check-cast p1, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    invoke-direct {p0, p1}, Lcom/kdt/mcgui/mcVersionSpinner;->performExtraAction(Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$getPopupWindow$1$com-kdt-mcgui-mcVersionSpinner(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 169
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x4

    if-ne p1, p2, :cond_0

    .line 170
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public openProfileEditor(Landroidx/fragment/app/FragmentActivity;)V
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    iget v1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mSelectedIndex:I

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    .line 85
    instance-of v1, v0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    if-eqz v1, :cond_0

    .line 86
    check-cast v0, Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;

    invoke-direct {p0, v0}, Lcom/kdt/mcgui/mcVersionSpinner;->performExtraAction(Lnet/kdt/pojavlaunch/profiles/ProfileAdapterExtra;)V

    goto :goto_0

    .line 88
    :cond_0
    const-class v0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;

    const-string v1, "ProfileEditorFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    :goto_0
    return-void
.end method

.method public reloadProfiles()V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->reloadProfiles()V

    return-void
.end method

.method public setProfileSelection(I)V
    .locals 2

    .line 70
    invoke-virtual {p0, p1}, Lcom/kdt/mcgui/mcVersionSpinner;->setSelection(I)V

    .line 71
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    .line 73
    invoke-virtual {v1, p1}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 72
    const-string v1, "currentProfile"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 74
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setSelection(I)V
    .locals 3

    .line 78
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mListView:Landroid/widget/ListView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setSelection(I)V

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mProfileAdapter:Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lnet/kdt/pojavlaunch/profiles/ProfileAdapter;->setView(Landroid/view/View;Ljava/lang/Object;Z)V

    .line 80
    iput p1, p0, Lcom/kdt/mcgui/mcVersionSpinner;->mSelectedIndex:I

    return-void
.end method
