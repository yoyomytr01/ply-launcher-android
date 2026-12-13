.class public Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;
.super Landroidx/fragment/app/Fragment;
.source "ProfileEditorFragment.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;


# static fields
.field public static final DELETED_PROFILE:Ljava/lang/String; = "deleted_profile"

.field public static final TAG:Ljava/lang/String; = "ProfileEditorFragment"


# instance fields
.field private mControlSelectButton:Landroid/widget/Button;

.field private final mCropperLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "*>;"
        }
    .end annotation
.end field

.field private mDefaultControl:Landroid/widget/TextView;

.field private mDefaultJvmArgument:Landroid/widget/EditText;

.field private mDefaultName:Landroid/widget/EditText;

.field private mDefaultPath:Landroid/widget/TextView;

.field private mDefaultRenderer:Landroid/widget/Spinner;

.field private mDefaultRuntime:Landroid/widget/Spinner;

.field private mDefaultVersion:Landroid/widget/TextView;

.field private mDeleteButton:Landroid/widget/Button;

.field private mGameDirButton:Landroid/widget/Button;

.field private mProfileIcon:Landroid/widget/ImageView;

.field private mProfileKey:Ljava/lang/String;

.field private mRenderNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mSaveButton:Landroid/widget/Button;

.field private mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

.field private mValueToConsume:Ljava/lang/String;

.field private mVersionSelectButton:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 1

    const v0, 0x7f0d0036

    .line 63
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    .line 52
    const-string v0, ""

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mValueToConsume:Ljava/lang/String;

    .line 58
    invoke-static {p0, p0}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->registerCropper(Landroidx/fragment/app/Fragment;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mCropperLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method

.method private bindViews(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f0a0242

    .line 226
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultControl:Landroid/widget/TextView;

    const v0, 0x7f0a024c

    .line 227
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultRuntime:Landroid/widget/Spinner;

    const v0, 0x7f0a024a

    .line 228
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultRenderer:Landroid/widget/Spinner;

    const v0, 0x7f0a024e

    .line 229
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultVersion:Landroid/widget/TextView;

    const v0, 0x7f0a0245

    .line 231
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultPath:Landroid/widget/TextView;

    const v0, 0x7f0a0248

    .line 232
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultName:Landroid/widget/EditText;

    const v0, 0x7f0a0244

    .line 233
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultJvmArgument:Landroid/widget/EditText;

    const v0, 0x7f0a024b

    .line 235
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mSaveButton:Landroid/widget/Button;

    const v0, 0x7f0a0243

    .line 236
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDeleteButton:Landroid/widget/Button;

    const v0, 0x7f0a0241

    .line 237
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mControlSelectButton:Landroid/widget/Button;

    const v0, 0x7f0a024d

    .line 238
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mVersionSelectButton:Landroid/widget/Button;

    const v0, 0x7f0a0246

    .line 239
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mGameDirButton:Landroid/widget/Button;

    const v0, 0x7f0a0247

    .line 240
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileIcon:Landroid/widget/ImageView;

    return-void
.end method

.method private getControlSelectListener()Landroid/view/View$OnClickListener;
    .locals 1

    .line 144
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;)V

    return-object v0
.end method

.method private getGameDirListener()Landroid/view/View$OnClickListener;
    .locals 1

    .line 131
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;)V

    return-object v0
.end method

.method private getProfile(Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;
    .locals 2

    .line 203
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_1

    .line 210
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    .line 211
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    if-eqz v0, :cond_0

    .line 214
    new-instance v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-direct {v1, v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;-><init>(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)V

    goto :goto_0

    .line 215
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->createTemplate()Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    move-result-object v1

    .line 216
    :goto_0
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileKey:Ljava/lang/String;

    goto :goto_1

    .line 218
    :cond_1
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->createTemplate()Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    move-result-object v1

    .line 219
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->getFreeProfileKey()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileKey:Ljava/lang/String;

    :goto_1
    return-object v1
.end method

.method private getVersionSelectListener()Landroid/view/View$OnClickListener;
    .locals 1

    .line 156
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;)V

    return-object v0
.end method

.method private loadValues(Ljava/lang/String;Landroid/content/Context;)V
    .locals 4

    .line 164
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    if-nez v0, :cond_0

    .line 165
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->getProfile(Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    .line 169
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    const-string/jumbo v0, "vulkan_zink"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    const-string v0, "opengles3_desktopgl_zink_kopper"

    iput-object v0, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    .line 170
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileIcon:Landroid/widget/ImageView;

    .line 171
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileKey:Ljava/lang/String;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->icon:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/profiles/ProfileIconCache;->fetchIcon(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 170
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 175
    invoke-static {}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getInstalledRuntimes()Ljava/util/List;

    move-result-object p1

    .line 176
    new-instance v0, Lnet/kdt/pojavlaunch/multirt/Runtime;

    const-string v1, "<Default>"

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/multirt/Runtime;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 177
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaDir:Ljava/lang/String;

    const/4 v2, -0x1

    if-eqz v1, :cond_2

    .line 178
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaDir:Ljava/lang/String;

    const/16 v3, 0xb

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 179
    new-instance v3, Lnet/kdt/pojavlaunch/multirt/Runtime;

    invoke-direct {v3, v1}, Lnet/kdt/pojavlaunch/multirt/Runtime;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-eq v1, v2, :cond_2

    move v0, v1

    .line 182
    :cond_2
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultRuntime:Landroid/widget/Spinner;

    new-instance v3, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;

    invoke-direct {v3, p2, p1}, Lnet/kdt/pojavlaunch/multirt/RTSpinnerAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {v1, v3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    if-ne v0, v2, :cond_3

    .line 183
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 v0, p1, -0x1

    .line 184
    :cond_3
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultRuntime:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 187
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultRenderer:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object p1

    invoke-interface {p1}, Landroid/widget/SpinnerAdapter;->getCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 188
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    if-eqz p2, :cond_4

    .line 189
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mRenderNames:Ljava/util/List;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p2

    if-eq p2, v2, :cond_4

    move p1, p2

    .line 192
    :cond_4
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultRenderer:Landroid/widget/Spinner;

    invoke-virtual {p2, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 194
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultVersion:Landroid/widget/TextView;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 195
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultJvmArgument:Landroid/widget/EditText;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    const-string v0, ""

    if-nez p2, :cond_5

    move-object p2, v0

    goto :goto_0

    :cond_5
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 196
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultName:Landroid/widget/EditText;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 197
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultPath:Landroid/widget/TextView;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    if-nez p2, :cond_6

    move-object p2, v0

    goto :goto_1

    :cond_6
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    :goto_1
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultControl:Landroid/widget/TextView;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    if-nez p2, :cond_7

    goto :goto_2

    :cond_7
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v0, p2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private save()V
    .locals 5

    .line 245
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultVersion:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 246
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultControl:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    .line 247
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultName:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    .line 248
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultJvmArgument:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "[\r\n]+"

    const-string v3, " "

    .line 249
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 250
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    .line 251
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultPath:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    .line 253
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    .line 254
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    .line 255
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    .line 257
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultRuntime:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/multirt/Runtime;

    .line 258
    iget-object v2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v3, v0, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    const-string v4, "<Default>"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    iget-object v3, v0, Lnet/kdt/pojavlaunch/multirt/Runtime;->versionString:Ljava/lang/String;

    if-nez v3, :cond_3

    goto :goto_0

    .line 259
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "amethyst://"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    :goto_0
    move-object v0, v1

    :goto_1
    iput-object v0, v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaDir:Ljava/lang/String;

    .line 261
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultRenderer:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    iget-object v2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mRenderNames:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v0, v2, :cond_5

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    goto :goto_2

    .line 262
    :cond_5
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mRenderNames:Ljava/util/List;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultRenderer:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    .line 265
    :goto_2
    sget-object v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileKey:Ljava/lang/String;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->write()V

    .line 267
    const-string v0, "refresh_version"

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileKey:Ljava/lang/String;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$getControlSelectListener$4$net-kdt-pojavlaunch-fragments-ProfileEditorFragment(Landroid/view/View;)V
    .locals 3

    .line 145
    new-instance p1, Landroid/os/Bundle;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/os/Bundle;-><init>(I)V

    .line 146
    const-string v0, "select_folder"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 147
    const-string v0, "root_path"

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    const-string v0, "select_file"

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mValueToConsume:Ljava/lang/String;

    .line 150
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;

    const-string v2, "FileSelectorFragment"

    invoke-static {v0, v1, v2, p1}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$getGameDirListener$3$net-kdt-pojavlaunch-fragments-ProfileEditorFragment(Landroid/view/View;)V
    .locals 3

    .line 132
    new-instance p1, Landroid/os/Bundle;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/os/Bundle;-><init>(I)V

    const/4 v0, 0x1

    .line 133
    const-string v1, "select_folder"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 134
    const-string v0, "root_path"

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    const-string v0, "show_file"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 136
    iput-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mValueToConsume:Ljava/lang/String;

    .line 138
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;

    const-string v2, "FileSelectorFragment"

    invoke-static {v0, v1, v2, p1}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$getVersionSelectListener$5$net-kdt-pojavlaunch-fragments-ProfileEditorFragment(Ljava/lang/String;Z)V
    .locals 0

    .line 157
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iput-object p1, p2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 158
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultVersion:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$getVersionSelectListener$6$net-kdt-pojavlaunch-fragments-ProfileEditorFragment(Landroid/view/View;)V
    .locals 2

    .line 156
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;)V

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog;->open(Landroid/content/Context;ZLnet/kdt/pojavlaunch/profiles/VersionSelectorListener;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$0$net-kdt-pojavlaunch-fragments-ProfileEditorFragment(Landroid/view/View;)V
    .locals 0

    .line 94
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileKey:Ljava/lang/String;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/profiles/ProfileIconCache;->dropIcon(Ljava/lang/String;)V

    .line 95
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->save()V

    .line 96
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->backToMainMenu(Landroidx/fragment/app/FragmentActivity;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$1$net-kdt-pojavlaunch-fragments-ProfileEditorFragment(Landroid/view/View;)V
    .locals 1

    .line 100
    sget-object p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    .line 101
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileKey:Ljava/lang/String;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/profiles/ProfileIconCache;->dropIcon(Ljava/lang/String;)V

    .line 102
    sget-object p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileKey:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->write()V

    .line 104
    const-string p1, "refresh_version"

    const-string v0, "deleted_profile"

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 107
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->removeCurrentFragment(Landroidx/fragment/app/FragmentActivity;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$2$net-kdt-pojavlaunch-fragments-ProfileEditorFragment(Landroid/view/View;)V
    .locals 0

    .line 125
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mCropperLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->startCropper(Landroidx/activity/result/ActivityResultLauncher;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3

    .line 70
    const-string v0, "file_selector"

    invoke-static {v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->consumeValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 72
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mValueToConsume:Ljava/lang/String;

    const-string v2, "select_folder"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 73
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iput-object v0, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    goto :goto_0

    .line 75
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iput-object v0, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    .line 78
    :cond_1
    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onCropped(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 272
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "w="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " h="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bitmap"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 275
    :try_start_0
    new-instance v1, Landroid/util/Base64OutputStream;

    const/4 v2, 0x2

    invoke-direct {v1, v0, v2}, Landroid/util/Base64OutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 277
    :try_start_1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-ge v2, v3, :cond_0

    .line 281
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->WEBP:Landroid/graphics/Bitmap$CompressFormat;

    goto :goto_0

    .line 284
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m()Landroid/graphics/Bitmap$CompressFormat;

    move-result-object v2

    :goto_0
    const/16 v3, 0x3c

    .line 276
    invoke-virtual {p1, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 288
    invoke-virtual {v1}, Landroid/util/Base64OutputStream;->flush()V

    .line 289
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 290
    :try_start_2
    invoke-virtual {v1}, Landroid/util/Base64OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 294
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 295
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mTempProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    const-string v1, "data:image/webp;base64,"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->icon:Ljava/lang/String;

    return-void

    :catchall_0
    move-exception p1

    .line 275
    :try_start_3
    invoke-virtual {v1}, Landroid/util/Base64OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 291
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onFailed(Ljava/lang/Exception;)V
    .locals 0

    .line 300
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 4

    .line 83
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->bindViews(Landroid/view/View;)V

    .line 85
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Tools;->getCompatibleRenderers(Landroid/content/Context;)Lnet/kdt/pojavlaunch/Tools$RenderersList;

    move-result-object p2

    .line 86
    iget-object v0, p2, Lnet/kdt/pojavlaunch/Tools$RenderersList;->rendererIds:Ljava/util/List;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mRenderNames:Ljava/util/List;

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p2, Lnet/kdt/pojavlaunch/Tools$RenderersList;->rendererDisplayNames:[Ljava/lang/String;

    array-length v1, v1

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 88
    iget-object p2, p2, Lnet/kdt/pojavlaunch/Tools$RenderersList;->rendererDisplayNames:[Ljava/lang/String;

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 89
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const v1, 0x7f1000ba

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultRenderer:Landroid/widget/Spinner;

    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0d003f

    invoke-direct {v1, v2, v3, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {p2, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 93
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mSaveButton:Landroid/widget/Button;

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDeleteButton:Landroid/widget/Button;

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->getGameDirListener()Landroid/view/View$OnClickListener;

    move-result-object p2

    .line 112
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mGameDirButton:Landroid/widget/Button;

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultPath:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->getControlSelectListener()Landroid/view/View$OnClickListener;

    move-result-object p2

    .line 116
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mControlSelectButton:Landroid/widget/Button;

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultControl:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->getVersionSelectListener()Landroid/view/View$OnClickListener;

    move-result-object p2

    .line 121
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mVersionSelectButton:Landroid/widget/Button;

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mDefaultVersion:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->mProfileIcon:Landroid/widget/ImageView;

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    sget-object p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "currentProfile"

    const-string v1, ""

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->loadValues(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method
