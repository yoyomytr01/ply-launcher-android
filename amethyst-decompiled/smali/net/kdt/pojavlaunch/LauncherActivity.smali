.class public Lnet/kdt/pojavlaunch/LauncherActivity;
.super Lnet/kdt/pojavlaunch/BaseActivity;
.source "LauncherActivity.java"


# static fields
.field public static final SETTING_FRAGMENT_TAG:Ljava/lang/String; = "SETTINGS_FRAGMENT"


# instance fields
.field private mAccountSpinner:Lcom/kdt/mcgui/mcAccountSpinner;

.field private final mBackPreferenceListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lnet/kdt/pojavlaunch/extra/ExtraListener<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mDoubleLaunchPreventionListener:Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;

.field private final mFragmentCallbackListener:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

.field private mFragmentView:Landroidx/fragment/app/FragmentContainerView;

.field private mInstallTracker:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;

.field private final mLaunchGameListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lnet/kdt/pojavlaunch/extra/ExtraListener<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private mNotificationManager:Landroid/app/NotificationManager;

.field private mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

.field private mProgressServiceKeeper:Lnet/kdt/pojavlaunch/services/ProgressServiceKeeper;

.field private mRequestMicrophonePermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mRequestMicrophonePermissionRunnable:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mRequestNotificationPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mRequestNotificationPermissionRunnable:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final mSelectAuthMethod:Lnet/kdt/pojavlaunch/extra/ExtraListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lnet/kdt/pojavlaunch/extra/ExtraListener<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mSettingButtonListener:Landroid/view/View$OnClickListener;

.field private mSettingsButton:Landroid/widget/ImageButton;

.field public final modInstallerLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final modpackImportLauncher:Landroidx/activity/result/ActivityResultLauncher;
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
    .locals 3

    .line 74
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/BaseActivity;-><init>()V

    .line 77
    new-instance v0, Lnet/kdt/pojavlaunch/contracts/OpenDocumentWithExtension;

    const-string v1, "jar"

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/contracts/OpenDocumentWithExtension;-><init>(Ljava/lang/String;)V

    new-instance v1, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda8;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    .line 78
    invoke-virtual {p0, v0, v1}, Lnet/kdt/pojavlaunch/LauncherActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->modInstallerLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 81
    new-instance v0, Lnet/kdt/pojavlaunch/contracts/OpenDocumentWithExtension;

    const-string/jumbo v1, "zip"

    const-string v2, "mrpack"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/contracts/OpenDocumentWithExtension;-><init>([Ljava/lang/String;)V

    new-instance v1, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda9;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    .line 82
    invoke-virtual {p0, v0, v1}, Lnet/kdt/pojavlaunch/LauncherActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->modpackImportLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 138
    new-instance v0, Lnet/kdt/pojavlaunch/LauncherActivity$1;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$1;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mFragmentCallbackListener:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    .line 147
    new-instance v0, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda10;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mBackPreferenceListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    .line 153
    new-instance v0, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda11;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mSelectAuthMethod:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    .line 163
    new-instance v0, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda12;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mSettingButtonListener:Landroid/view/View$OnClickListener;

    .line 173
    new-instance v0, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda13;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mLaunchGameListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    .line 264
    new-instance v0, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mDoubleLaunchPreventionListener:Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/LauncherActivity;)Landroid/widget/ImageButton;
    .locals 0

    .line 74
    iget-object p0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mSettingsButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method private bindViews()V
    .locals 1

    const v0, 0x7f0a008c

    .line 487
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentContainerView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mFragmentView:Landroidx/fragment/app/FragmentContainerView;

    const v0, 0x7f0a01d7

    .line 488
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mSettingsButton:Landroid/widget/ImageButton;

    const v0, 0x7f0a002e

    .line 489
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/mcgui/mcAccountSpinner;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mAccountSpinner:Lcom/kdt/mcgui/mcAccountSpinner;

    const v0, 0x7f0a01a8

    .line 490
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/LauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/mcgui/ProgressLayout;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    return-void
.end method

.method private checkNotificationPermission()V
    .locals 1

    .line 428
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SKIP_NOTIFICATION_PERMISSION_CHECK:Z

    if-nez v0, :cond_2

    .line 429
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->checkForNotificationPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 433
    :cond_0
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-static {p0, v0}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 436
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->showNotificationPermissionReasoning()V

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 439
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/LauncherActivity;->askForNotificationPermission(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private getVisibleFragment(I)Landroidx/fragment/app/Fragment;
    .locals 1

    .line 420
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 421
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getVisibleFragment(Ljava/lang/String;)Landroidx/fragment/app/Fragment;
    .locals 1

    .line 411
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 412
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private handleNoNotificationPermission()V
    .locals 3

    const/4 v0, 0x1

    .line 452
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SKIP_NOTIFICATION_PERMISSION_CHECK:Z

    .line 453
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "skipNotificationPermissionCheck"

    .line 454
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 455
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const v1, 0x7f10017b

    .line 456
    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$onCreate$11(Lnet/kdt/pojavlaunch/JMinecraftVersionList;)V
    .locals 1

    .line 341
    const-string v0, "release_table"

    invoke-static {v0, p0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private showNotificationPermissionReasoning()V
    .locals 3

    .line 443
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10017a

    .line 444
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f100179

    .line 445
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    const v2, 0x104000a

    .line 446
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    const/high16 v2, 0x1040000

    .line 447
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 448
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public askForMicrophonePermission(Ljava/lang/Runnable;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 480
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mRequestMicrophonePermissionRunnable:Ljava/lang/ref/WeakReference;

    .line 482
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mRequestMicrophonePermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p1, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method

.method public askForNotificationPermission(Ljava/lang/Runnable;)V
    .locals 2

    .line 471
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 473
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mRequestNotificationPermissionRunnable:Ljava/lang/ref/WeakReference;

    .line 475
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mRequestNotificationPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p1, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method

.method public checkForMicrophonePermission()Z
    .locals 2

    .line 465
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public checkForNotificationPermission()Z
    .locals 2

    .line 460
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method synthetic lambda$new$0$net-kdt-pojavlaunch-LauncherActivity(Landroid/net/Uri;)V
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    .line 79
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/Tools;->launchModInstaller(Landroid/app/Activity;Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$1$net-kdt-pojavlaunch-LauncherActivity(Landroid/net/Uri;)V
    .locals 17

    .line 0
    move-object/from16 v1, p0

    .line 87
    const-string v2, "install_modpack"

    .line 88
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v0, "_size"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object/from16 v4, p1

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_6

    const/4 v0, 0x0

    if-eqz v3, :cond_1

    .line 89
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 90
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v4, v0

    if-eqz v3, :cond_0

    .line 88
    :try_start_2
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_3
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v4

    :cond_1
    const-wide/16 v4, -0x1

    :goto_1
    if-eqz v3, :cond_2

    .line 92
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 93
    :cond_2
    new-instance v3, Ljava/io/File;

    sget-object v6, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    const-string v7, "import_modpack_placeholdername.cf"

    invoke-direct {v3, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 94
    invoke-virtual/range {p0 .. p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    move-object/from16 v7, p1

    invoke-virtual {v6, v7}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v6
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_6

    .line 95
    :try_start_4
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v8, 0x40000

    .line 96
    new-array v8, v8, [B

    const/4 v9, 0x0

    .line 99
    :goto_2
    invoke-virtual {v6, v8}, Ljava/io/InputStream;->read([B)I

    move-result v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    const/4 v11, -0x1

    if-eq v10, v11, :cond_6

    .line 100
    :try_start_5
    invoke-virtual {v7, v8, v0, v10}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    add-int/2addr v9, v10

    const-wide/16 v10, 0x0

    const-wide/high16 v12, 0x4130000000000000L    # 1048576.0

    .line 102
    const-string v14, "%.2f"

    const-string/jumbo v15, "unknown"

    cmp-long v16, v4, v10

    if-lez v16, :cond_3

    :try_start_6
    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-double v0, v9

    div-double/2addr v0, v12

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const/4 v1, 0x1

    new-array v11, v1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v0, v11, v1

    invoke-static {v10, v14, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_3
    move-object v0, v15

    :goto_3
    if-lez v16, :cond_4

    .line 103
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double v10, v4

    div-double/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    const/4 v11, 0x1

    new-array v12, v11, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v10, v12, v11

    invoke-static {v1, v14, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    :cond_4
    if-lez v16, :cond_5

    int-to-long v10, v9

    const-wide/16 v12, 0x64

    mul-long v10, v10, v12

    .line 104
    div-long/2addr v10, v4

    long-to-int v1, v10

    goto :goto_4

    :cond_5
    const/4 v1, 0x0

    :goto_4
    const/4 v10, 0x2

    .line 105
    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v0, v10, v11

    const/4 v0, 0x1

    aput-object v15, v10, v0

    const v0, 0x7f1000d8

    invoke-static {v2, v1, v0, v10}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    const/4 v0, 0x0

    move-object/from16 v1, p0

    goto :goto_2

    .line 107
    :cond_6
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->flush()V

    .line 108
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v6, :cond_7

    .line 109
    :try_start_7
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 110
    :cond_7
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_7 .. :try_end_7} :catch_0

    const v1, 0x7f100075

    move-object/from16 v4, p0

    :try_start_8
    invoke-virtual {v4, v1}, Lnet/kdt/pojavlaunch/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->importModpack(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object v0

    .line 111
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    if-nez v0, :cond_8

    return-void

    .line 113
    :cond_8
    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;

    invoke-direct {v1, v4, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;-><init>(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;)V

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->getDownloadTask(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_8} :catch_4
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_8 .. :try_end_8} :catch_3

    goto :goto_a

    :catch_0
    move-exception v0

    move-object/from16 v4, p0

    goto :goto_7

    :catch_1
    move-exception v0

    move-object/from16 v4, p0

    goto :goto_8

    :catch_2
    move-exception v0

    move-object/from16 v4, p0

    goto :goto_9

    :catchall_2
    move-exception v0

    move-object/from16 v4, p0

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object v4, v1

    :goto_5
    move-object v1, v0

    if-eqz v6, :cond_9

    .line 94
    :try_start_9
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v0

    move-object v3, v0

    :try_start_a
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_6
    throw v1
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_a} :catch_4
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_a .. :try_end_a} :catch_3

    :catch_3
    move-exception v0

    goto :goto_7

    :catch_4
    move-exception v0

    goto :goto_8

    :catch_5
    move-exception v0

    goto :goto_9

    :catch_6
    move-exception v0

    move-object v4, v1

    .line 121
    :goto_7
    invoke-static {v2}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    .line 123
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_7
    move-exception v0

    move-object v4, v1

    :goto_8
    const v1, 0x7f100170

    .line 118
    invoke-static {v4, v1, v0}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;ILjava/lang/Throwable;)V

    .line 119
    invoke-static {v2}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    goto :goto_a

    :catch_8
    move-exception v0

    move-object v4, v1

    :goto_9
    const v1, 0x7f100151

    .line 115
    invoke-static {v4, v1, v0}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Landroid/content/Context;ILjava/lang/Throwable;)V

    .line 116
    invoke-static {v2}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    :goto_a
    return-void
.end method

.method synthetic lambda$new$2$net-kdt-pojavlaunch-LauncherActivity(Landroid/net/Uri;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_0

    .line 84
    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;Landroid/net/Uri;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$3$net-kdt-pojavlaunch-LauncherActivity(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 148
    const-string/jumbo p1, "true"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->onBackPressed()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$new$4$net-kdt-pojavlaunch-LauncherActivity(Ljava/lang/String;Ljava/lang/Boolean;)Z
    .locals 2

    .line 154
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    iget-object p2, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mFragmentView:Landroidx/fragment/app/FragmentContainerView;

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentContainerView;->getId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p1

    .line 156
    instance-of p1, p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;

    const/4 p2, 0x0

    if-nez p1, :cond_0

    return p2

    .line 158
    :cond_0
    const-class p1, Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment;

    const-string v0, "AUTH_SELECT_FRAGMENT"

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return p2
.end method

.method synthetic lambda$new$5$net-kdt-pojavlaunch-LauncherActivity(Landroid/view/View;)V
    .locals 2

    .line 164
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mFragmentView:Landroidx/fragment/app/FragmentContainerView;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentContainerView;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p1

    .line 165
    instance-of p1, p1, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;

    if-eqz p1, :cond_0

    .line 166
    const-class p1, Lnet/kdt/pojavlaunch/prefs/screens/LauncherPreferenceFragment;

    const-string v0, "SETTINGS_FRAGMENT"

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_0

    .line 169
    :cond_0
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->backToMainMenu(Landroidx/fragment/app/FragmentActivity;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$new$6$net-kdt-pojavlaunch-LauncherActivity(Ljava/lang/String;Ljava/lang/Boolean;)Z
    .locals 7

    .line 174
    invoke-static {}, Lcom/kdt/mcgui/ProgressLayout;->hasProcesses()Z

    move-result p1

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const p1, 0x7f1001e9

    .line 175
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v0

    .line 179
    :cond_0
    sget-object p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "currentProfile"

    const-string v2, ""

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 180
    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    const v2, 0x7f10009f

    if-eqz v1, :cond_b

    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 184
    :cond_1
    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    if-eqz v1, :cond_a

    .line 185
    iget-object v3, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    if-eqz v3, :cond_a

    const-string v3, "Unknown"

    iget-object v4, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto/16 :goto_2

    .line 190
    :cond_2
    iget-object v2, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mAccountSpinner:Lcom/kdt/mcgui/mcAccountSpinner;

    invoke-virtual {v2}, Lcom/kdt/mcgui/mcAccountSpinner;->getSelectedAccount()Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    move-result-object v2

    if-nez v2, :cond_3

    const p1, 0x7f10016f

    .line 191
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 192
    const-string p1, "start_login_procedure"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return v0

    .line 197
    :cond_3
    const-string v2, "lwjgl3ify-3"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->getMods([Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 198
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const v4, 0x7f1000be

    if-nez v3, :cond_7

    .line 199
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const v5, 0x7f1000f2

    if-le v3, p2, :cond_4

    .line 201
    invoke-static {p0, v4, v5}, Lnet/kdt/pojavlaunch/Tools;->dialogOnUiThread(Landroid/app/Activity;II)V

    return v0

    .line 205
    :cond_4
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 209
    iget-object v3, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v6, "lwjgl3ify"

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 211
    :try_start_0
    invoke-static {v2}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->installJson(Ljava/io/File;)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object v3

    iget-object v3, v3, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->id:Ljava/lang/String;

    iput-object v3, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 215
    sget-object v3, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v3, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->write()V

    goto :goto_0

    :catch_0
    move-exception p1

    .line 213
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 223
    :cond_5
    :goto_0
    :try_start_1
    invoke-static {v2}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getProfileID(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getJsonPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 224
    new-instance v2, Ljava/io/File;

    const-string v3, ".json"

    const-string v6, ".jar"

    invoke-virtual {p1, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 225
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_7

    .line 226
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mAccountSpinner:Lcom/kdt/mcgui/mcAccountSpinner;

    invoke-virtual {p1}, Lcom/kdt/mcgui/mcAccountSpinner;->getSelectedAccount()Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    move-result-object p1

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isLocal()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->isOnline(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_7

    .line 227
    :cond_6
    invoke-static {p0, v4, v5}, Lnet/kdt/pojavlaunch/Tools;->dialogOnUiThread(Landroid/app/Activity;II)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    return v0

    :catch_1
    move-exception p1

    .line 232
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 236
    :cond_7
    iget-object p1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader;->normalizeVersionId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 237
    invoke-static {p1}, Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader;->getListedVersion(Ljava/lang/String;)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object v1

    .line 240
    iget-object v2, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mAccountSpinner:Lcom/kdt/mcgui/mcAccountSpinner;

    invoke-virtual {v2}, Lcom/kdt/mcgui/mcAccountSpinner;->getSelectedAccount()Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    move-result-object v2

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isDemo()Z

    move-result v2

    if-eqz v2, :cond_9

    if-eqz v1, :cond_8

    .line 245
    :try_start_2
    iget-object v2, v1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->releaseTime:Ljava/lang/String;

    invoke-static {v2}, Lnet/kdt/pojavlaunch/utils/DateUtils;->parseReleaseDate(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    const/4 v3, 0x6

    const/16 v5, 0x16

    const/16 v6, 0x7dc

    invoke-static {v2, v6, v3, v5}, Lnet/kdt/pojavlaunch/utils/DateUtils;->dateBefore(Ljava/util/Date;III)Z

    move-result p2
    :try_end_2
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    nop

    :cond_8
    :goto_1
    if-eqz p2, :cond_9

    .line 250
    invoke-virtual {p0, v4}, Lnet/kdt/pojavlaunch/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const p2, 0x7f100093

    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/Tools;->hasNoOnlineProfileDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return v0

    .line 255
    :cond_9
    new-instance p2, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-direct {p2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;-><init>()V

    new-instance v2, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;

    invoke-direct {v2, p0, p1}, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p2, p0, v1, p1, v2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->start(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;)V

    return v0

    .line 186
    :cond_a
    :goto_2
    invoke-static {p0, v2, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v0

    .line 181
    :cond_b
    :goto_3
    invoke-static {p0, v2, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v0
.end method

.method synthetic lambda$new$7$net-kdt-pojavlaunch-LauncherActivity()V
    .locals 2

    .line 269
    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mNotificationManager:Landroid/app/NotificationManager;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method

.method synthetic lambda$new$8$net-kdt-pojavlaunch-LauncherActivity(I)V
    .locals 0

    .line 0
    if-lez p1, :cond_0

    .line 268
    new-instance p1, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$10$net-kdt-pojavlaunch-LauncherActivity(Ljava/lang/Boolean;)V
    .locals 0

    .line 320
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->handleNoNotificationPermission()V

    goto :goto_0

    .line 322
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mRequestMicrophonePermissionRunnable:Ljava/lang/ref/WeakReference;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->getWeakReference(Ljava/lang/ref/WeakReference;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 323
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$9$net-kdt-pojavlaunch-LauncherActivity(Ljava/lang/Boolean;)V
    .locals 0

    .line 310
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->handleNoNotificationPermission()V

    goto :goto_0

    .line 312
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mRequestNotificationPermissionRunnable:Ljava/lang/ref/WeakReference;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->getWeakReference(Ljava/lang/ref/WeakReference;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 313
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$showNotificationPermissionReasoning$12$net-kdt-pojavlaunch-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 446
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/LauncherActivity;->askForNotificationPermission(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showNotificationPermissionReasoning$13$net-kdt-pojavlaunch-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 447
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->handleNoNotificationPermission()V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 0

    .line 406
    invoke-static {p0}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->computeNotchSize(Landroid/app/Activity;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 388
    const-string v0, "MICROSOFT_LOGIN_FRAGMENT"

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getVisibleFragment(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;

    if-eqz v0, :cond_0

    .line 390
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->canGoBack()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 391
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->goBack()V

    return-void

    .line 397
    :cond_0
    const-string v0, "ROOT"

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getVisibleFragment(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 398
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->finish()V

    .line 401
    :cond_1
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 291
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d0020

    .line 292
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/LauncherActivity;->setContentView(I)V

    .line 293
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    .line 295
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_0

    .line 299
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 300
    invoke-virtual {p1, v2}, Landroidx/fragment/app/FragmentTransaction;->setReorderingAllowed(Z)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 301
    const-string v0, "ROOT"

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    const v2, 0x7f0a008c

    const-class v3, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;

    .line 302
    invoke-virtual {p1, v2, v3, v1, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILjava/lang/Class;Landroid/os/Bundle;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 306
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;->runJanitor()V

    .line 307
    new-instance p1, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;

    invoke-direct {p1}, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V

    new-instance v0, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    invoke-virtual {p0, p1, v0}, Lnet/kdt/pojavlaunch/LauncherActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mRequestNotificationPermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 317
    new-instance p1, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;

    invoke-direct {p1}, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V

    new-instance v0, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V

    invoke-virtual {p0, p1, v0}, Lnet/kdt/pojavlaunch/LauncherActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mRequestMicrophonePermissionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 327
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 328
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->bindViews()V

    .line 329
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->checkNotificationPermission()V

    .line 330
    const-string p1, "notification"

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mNotificationManager:Landroid/app/NotificationManager;

    .line 331
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mDoubleLaunchPreventionListener:Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->addTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V

    .line 332
    new-instance p1, Lnet/kdt/pojavlaunch/services/ProgressServiceKeeper;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/services/ProgressServiceKeeper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressServiceKeeper:Lnet/kdt/pojavlaunch/services/ProgressServiceKeeper;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->addTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V

    .line 334
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mSettingsButton:Landroid/widget/ImageButton;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mSettingButtonListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 335
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->addTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V

    .line 336
    const-string p1, "back_preference"

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mBackPreferenceListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->addExtraListener(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V

    .line 337
    const-string p1, "start_login_procedure"

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mSelectAuthMethod:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->addExtraListener(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V

    .line 339
    const-string p1, "launch_game"

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mLaunchGameListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->addExtraListener(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V

    .line 341
    new-instance p1, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;-><init>()V

    new-instance v0, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/LauncherActivity$$ExternalSyntheticLambda6;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;->getVersionList(Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;Z)V

    .line 343
    new-instance p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mInstallTracker:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;

    .line 345
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string v0, "download_minecraft"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 346
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string/jumbo v0, "unpack_runtime"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 347
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string v0, "install_modpack"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 348
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string v0, "authenticate_microsoft"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 349
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    const-string v0, "download_verlist"

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/ProgressLayout;->observe(Ljava/lang/String;)V

    .line 351
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->autoImportModpackIfFirstLaunch()V

    return-void
.end method

.method private autoImportModpackIfFirstLaunch()V
    .locals 6
    .line 0
    const-string v0, "ply_prefs"

    invoke-static {p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ply_modpack_imported"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_skip

    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "create-fly-high.mrpack"

    const-string v3, "create-fly-high.mrpack"

    const/4 v4, 0x1

    invoke-static {p0, v2, v1, v3, v4}, Lnet/kdt/pojavlaunch/Tools;->copyAssetFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    const-string v2, "create-fly-high.mrpack"

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const v4, 0x7f100075

    invoke-virtual {p0, v4}, Lnet/kdt/pojavlaunch/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;

    invoke-direct {v1, v4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->importModpack(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object v1

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    if-eqz v1, :try_end_0

    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;

    invoke-direct {v2, p0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;-><init>(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;)V

    invoke-virtual {v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->getDownloadTask(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModloaderDownloadListener;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    const-string v2, "ply_prefs"

    invoke-static {p0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "ply_modpack_imported"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :try_end_0

    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1

    :cond_skip
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 374
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onDestroy()V

    .line 375
    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    invoke-virtual {v0}, Lcom/kdt/mcgui/ProgressLayout;->cleanUpObservers()V

    .line 376
    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressLayout:Lcom/kdt/mcgui/ProgressLayout;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->removeTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V

    .line 377
    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mProgressServiceKeeper:Lnet/kdt/pojavlaunch/services/ProgressServiceKeeper;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->removeTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V

    .line 378
    const-string v0, "back_preference"

    iget-object v1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mBackPreferenceListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->removeExtraListenerFromValue(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V

    .line 379
    const-string v0, "start_login_procedure"

    iget-object v1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mSelectAuthMethod:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->removeExtraListenerFromValue(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V

    .line 380
    const-string v0, "launch_game"

    iget-object v1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mLaunchGameListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->removeExtraListenerFromValue(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V

    .line 382
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mFragmentCallbackListener:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->unregisterFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 361
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onPause()V

    .line 362
    invoke-static {}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->clearActivity()V

    .line 363
    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mInstallTracker:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->detach()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 354
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onResume()V

    .line 355
    invoke-static {p0}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->setActivity(Landroid/app/Activity;)V

    .line 356
    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mInstallTracker:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->attach()V

    return-void
.end method

.method protected onStart()V
    .locals 3

    .line 368
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onStart()V

    .line 369
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/LauncherActivity;->mFragmentCallbackListener:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentManager;->registerFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;Z)V

    return-void
.end method

.method public setFullscreen()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected shouldIgnoreNotch()Z
    .locals 2

    .line 281
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
