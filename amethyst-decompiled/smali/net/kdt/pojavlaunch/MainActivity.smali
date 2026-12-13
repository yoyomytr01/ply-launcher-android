.class public Lnet/kdt/pojavlaunch/MainActivity;
.super Lnet/kdt/pojavlaunch/BaseActivity;
.source "MainActivity.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/ControlButtonMenuListener;
.implements Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;
.implements Landroid/content/ServiceConnection;
.implements Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;


# static fields
.field public static volatile GLOBAL_CLIPBOARD:Landroid/content/ClipboardManager; = null

.field public static final INTENT_MINECRAFT_VERSION:Ljava/lang/String; = "intent_version"

.field public static final TAG:Ljava/lang/String; = "MainActivity"

.field public static volatile isInputStackCall:Z

.field public static touchCharInput:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

.field private static touchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;


# instance fields
.field private contentFrame:Landroid/widget/FrameLayout;

.field private drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field private gameActionArrayAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private gameActionClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private hasOngoingImeAnimation:Z

.field private imeHeight:I

.field public ingameControlsEditorArrayAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public ingameControlsEditorListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private inputAreaRect:Landroid/graphics/RectF;

.field isInEditor:Z

.field private loggerView:Lcom/kdt/LoggerView;

.field private mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

.field private mDrawerPullButton:Landroid/view/View;

.field private mGyroControl:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

.field private mHotbarView:Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;

.field private mQuickSettingSideDialog:Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;

.field private mServiceBinder:Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;

.field private minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

.field minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

.field private navDrawer:Landroid/widget/ListView;

.field private touchControllerInputView:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 89
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 104
    iput-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mGyroControl:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    return-void
.end method

.method static synthetic access$002(Lnet/kdt/pojavlaunch/MainActivity;Z)Z
    .locals 0

    .line 89
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->hasOngoingImeAnimation:Z

    return p1
.end method

.method static synthetic access$102(Lnet/kdt/pojavlaunch/MainActivity;I)I
    .locals 0

    .line 89
    iput p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->imeHeight:I

    return p1
.end method

.method static synthetic access$200(Lnet/kdt/pojavlaunch/MainActivity;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/MainActivity;->refreshImeTranslation()V

    return-void
.end method

.method static synthetic access$300(Lnet/kdt/pojavlaunch/MainActivity;)Lnet/kdt/pojavlaunch/MinecraftGLSurface;
    .locals 0

    .line 89
    iget-object p0, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    return-object p0
.end method

.method static synthetic access$400(Lnet/kdt/pojavlaunch/MainActivity;)Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;
    .locals 0

    .line 89
    iget-object p0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mHotbarView:Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;

    return-object p0
.end method

.method static synthetic access$500(Lnet/kdt/pojavlaunch/MainActivity;)Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;
    .locals 0

    .line 89
    iget-object p0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mGyroControl:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    return-object p0
.end method

.method private bindValues()V
    .locals 2

    const v0, 0x7f0a0156

    .line 328
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iput-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    const v1, 0x7f0a0158

    .line 329
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iput-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    const v1, 0x7f0a015b

    .line 330
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    sput-object v1, Lnet/kdt/pojavlaunch/MainActivity;->touchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    const v1, 0x7f0a0157

    .line 331
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v1, 0x7f0a015a

    .line 332
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    iput-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->navDrawer:Landroid/widget/ListView;

    const v1, 0x7f0a0154

    .line 333
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/kdt/LoggerView;

    iput-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->loggerView:Lcom/kdt/LoggerView;

    .line 334
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    const v0, 0x7f0a0155

    .line 335
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    sput-object v0, Lnet/kdt/pojavlaunch/MainActivity;->touchCharInput:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    const v0, 0x7f0a0222

    .line 336
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->touchControllerInputView:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    const v0, 0x7f0a00c7

    .line 337
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mDrawerPullButton:Landroid/view/View;

    const v0, 0x7f0a0127

    .line 338
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mHotbarView:Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;

    const v0, 0x7f0a008f

    .line 339
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->contentFrame:Landroid/widget/FrameLayout;

    return-void
.end method

.method private checkCaptureDispatchConditions(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 697
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result p1

    const v0, 0x20004

    and-int/2addr v0, p1

    if-nez v0, :cond_1

    and-int/lit16 p1, p1, 0x2002

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private dialogSendCustomKey()V
    .locals 3

    .line 509
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10003d

    .line 510
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 511
    invoke-static {}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->generateKeyName()[Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda12;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 512
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static synthetic lambda$dialogSendCustomKey$11(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 511
    invoke-static {p1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->execKeyIndex(I)V

    return-void
.end method

.method static synthetic lambda$initLayout$4()V
    .locals 1

    .line 279
    sget-object v0, Lnet/kdt/pojavlaunch/MainActivity;->touchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->switchState()Z

    return-void
.end method

.method static synthetic lambda$openLink$12(Ljava/lang/String;Landroid/content/Context;)V
    .locals 2

    .line 590
    :try_start_0
    const-string v0, "file:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 592
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_0

    :cond_0
    const/4 v0, 0x5

    .line 593
    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 594
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-static {p1, v0, p0}, Lnet/kdt/pojavlaunch/Tools;->openPath(Landroid/content/Context;Ljava/io/File;Z)V

    goto :goto_1

    .line 596
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 597
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    const-string v1, "*/*"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 598
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 601
    invoke-static {p1, p0}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method static synthetic lambda$openPath$13(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 611
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p0, v0, p1}, Lnet/kdt/pojavlaunch/Tools;->openPath(Landroid/content/Context;Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 613
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$putClipboardData$15(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 641
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    const-string v0, "text/html"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "AWT Paste"

    if-nez v0, :cond_1

    const-string v0, "text/plain"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 643
    :cond_0
    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p0

    goto :goto_0

    .line 646
    :cond_1
    invoke-static {v1, p1, p1}, Landroid/content/ClipData;->newHtmlText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;)Landroid/content/ClipData;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_2

    .line 648
    sget-object p1, Lnet/kdt/pojavlaunch/MainActivity;->GLOBAL_CLIPBOARD:Landroid/content/ClipboardManager;

    invoke-virtual {p1, p0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    :cond_2
    return-void
.end method

.method static synthetic lambda$querySystemClipboard$14()V
    .locals 3

    .line 621
    sget-object v0, Lnet/kdt/pojavlaunch/MainActivity;->GLOBAL_CLIPBOARD:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 623
    invoke-static {v1, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeClipboardReceived(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 626
    invoke-virtual {v0, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    .line 628
    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_1

    .line 630
    invoke-static {v1, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeClipboardReceived(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 633
    :cond_1
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "plain"

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeClipboardReceived(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private loadControls()V
    .locals 3

    .line 298
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    .line 299
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 300
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULTCTRL_PATH:Ljava/lang/String;

    goto :goto_0

    .line 301
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 298
    :goto_0
    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->loadLayout(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 310
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    goto :goto_1

    :catch_0
    move-exception v0

    .line 304
    :try_start_1
    const-string v1, "MainActivity"

    const-string v2, "Unable to load the control file, loading the default now"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 305
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->CTRLDEF_FILE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->loadLayout(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 307
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 312
    :goto_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mDrawerPullButton:Landroid/view/View;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->hasMenuButton()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x8

    goto :goto_2

    :cond_1
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 313
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->toggleControlVisible()V

    return-void
.end method

.method private openCustomControls()V
    .locals 3

    .line 517
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->ingameControlsEditorListener:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->ingameControlsEditorArrayAdapter:Landroid/widget/ArrayAdapter;

    if-nez v0, :cond_0

    goto :goto_0

    .line 519
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setModifiable(Z)V

    .line 520
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->navDrawer:Landroid/widget/ListView;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/MainActivity;->ingameControlsEditorArrayAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 521
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->navDrawer:Landroid/widget/ListView;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/MainActivity;->ingameControlsEditorListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 522
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mDrawerPullButton:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 523
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->isInEditor:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static openLink(Ljava/lang/String;)V
    .locals 3

    .line 587
    sget-object v0, Lnet/kdt/pojavlaunch/MainActivity;->touchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 588
    move-object v1, v0

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private openLogOutput()V
    .locals 2

    .line 527
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->loggerView:Lcom/kdt/LoggerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/kdt/LoggerView;->setVisibility(I)V

    return-void
.end method

.method public static openPath(Ljava/lang/String;)V
    .locals 3

    .line 608
    sget-object v0, Lnet/kdt/pojavlaunch/MainActivity;->touchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 609
    move-object v1, v0

    check-cast v1, Landroid/app/Activity;

    new-instance v2, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, v0, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda15;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private openQuickSettings()V
    .locals 2

    .line 531
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mQuickSettingSideDialog:Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;

    if-nez v0, :cond_0

    .line 532
    new-instance v0, Lnet/kdt/pojavlaunch/MainActivity$2;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-direct {v0, p0, p0, v1}, Lnet/kdt/pojavlaunch/MainActivity$2;-><init>(Lnet/kdt/pojavlaunch/MainActivity;Landroid/content/Context;Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mQuickSettingSideDialog:Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;

    .line 550
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mQuickSettingSideDialog:Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->appear(Z)V

    return-void
.end method

.method public static putClipboardData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 639
    new-instance v0, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p1, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda13;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static querySystemClipboard()V
    .locals 1

    .line 620
    new-instance v0, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private refreshImeTranslation()V
    .locals 2

    .line 739
    iget v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->imeHeight:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 741
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->contentFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    return-void

    .line 746
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->inputAreaRect:Landroid/graphics/RectF;

    if-eqz v0, :cond_1

    .line 747
    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    float-to-int v0, v0

    goto :goto_0

    .line 748
    :cond_1
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_KEYBOARD_PANNING:Z

    if-eqz v0, :cond_2

    .line 749
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->contentFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    .line 755
    :goto_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->contentFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    sub-int/2addr v1, v0

    .line 756
    iget v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->imeHeight:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 758
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->contentFrame:Landroid/widget/FrameLayout;

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    return-void

    .line 751
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->contentFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    return-void
.end method

.method private runCraft(Ljava/lang/String;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 431
    const-string v0, "/"

    :try_start_0
    iget-object v1, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    const v2, 0x7f1000a2

    if-eqz v1, :cond_1

    .line 432
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".json"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 435
    :try_start_1
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v3, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    invoke-virtual {v0, v1, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 440
    :try_start_2
    iget-object v1, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->assets:Ljava/lang/String;

    iget-object v3, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->assetIndex:Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;->id:Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 441
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Ljava/lang/Throwable;)V

    .line 442
    :cond_0
    iget-object v0, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->assets:Ljava/lang/String;

    goto :goto_0

    .line 437
    :catch_0
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 445
    :cond_1
    iget-object v0, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->assets:Ljava/lang/String;

    iget-object v1, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->assetIndex:Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;->id:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 446
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Ljava/lang/Throwable;)V

    .line 447
    :cond_2
    iget-object v0, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->assets:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    .line 450
    :catch_1
    const-string v0, "legacy"

    .line 455
    :goto_0
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    const-string v2, "opengles_mobileglues"

    if-nez v1, :cond_4

    .line 459
    const-string v1, "opengles2"

    sput-object v1, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    .line 462
    const-string v1, "\\d+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "1.17"

    .line 463
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "1.18"

    .line 464
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "1.19"

    .line 465
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "angelica"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 467
    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->hasMods([Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    sput-object v2, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    .line 469
    :cond_4
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    invoke-static {p0, v1}, Lnet/kdt/pojavlaunch/Tools;->checkRendererCompatible(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 470
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getCompatibleRenderers(Landroid/content/Context;)Lnet/kdt/pojavlaunch/Tools$RenderersList;

    move-result-object v1

    .line 471
    iget-object v1, v1, Lnet/kdt/pojavlaunch/Tools$RenderersList;->rendererIds:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 472
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Incompatible renderer "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " will be replaced with "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "runCraft"

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    sput-object v1, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    .line 474
    new-instance v1, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda9;-><init>(Lnet/kdt/pojavlaunch/MainActivity;)V

    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 475
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->releaseRenderersCache()V

    .line 482
    :cond_5
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-static {v3}, Lnet/kdt/pojavlaunch/Tools;->getGameDirPath(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)Ljava/io/File;

    move-result-object v3

    const-string v4, "server-resource-pack"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 484
    :try_start_3
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v3, 0xc

    if-gt v0, v3, :cond_6

    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    .line 485
    :catch_2
    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z

    :cond_6
    :goto_1
    const/4 v0, 0x0

    .line 487
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/PojavProfile;->getCurrentProfileContent(Landroid/content/Context;Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    move-result-object v0

    .line 488
    const-string v1, "sodium"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->hasMods([Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 489
    const-string v1, "WARNING: Sodium is being used, Amethyst-Android does NOT support this mod, you are on your own"

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 490
    :cond_7
    const-string v1, "--------- Starting game with Launcher Debug!"

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 491
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->javaArgs:Ljava/lang/String;

    goto :goto_2

    :cond_8
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CUSTOM_JAVA_ARGS:Ljava/lang/String;

    :goto_2
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getTotalDeviceMemory(Landroid/content/Context;)I

    move-result v3

    invoke-static {p1, v1, v3}, Lnet/kdt/pojavlaunch/Tools;->printLauncherInfo(Ljava/lang/String;Ljava/lang/String;I)V

    .line 492
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 493
    invoke-static {}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->writeMGRendererSettings()V

    .line 495
    :cond_9
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/JREUtils;->redirectAndPrintJRELog()V

    .line 496
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->load()V

    .line 498
    iget-object v1, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

    if-eqz v1, :cond_a

    iget-object p2, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->javaVersion:Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;

    iget p2, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;->majorVersion:I

    goto :goto_3

    :cond_a
    const/16 p2, 0x8

    .line 499
    :goto_3
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-static {p0, v0, v1, p1, p2}, Lnet/kdt/pojavlaunch/Tools;->launchMinecraft(Landroidx/appcompat/app/AppCompatActivity;Lnet/kdt/pojavlaunch/value/MinecraftAccount;Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;Ljava/lang/String;I)V

    .line 501
    new-instance p1, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda10;-><init>(Lnet/kdt/pojavlaunch/MainActivity;)V

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static switchKeyboardState()V
    .locals 1

    .line 582
    sget-object v0, Lnet/kdt/pojavlaunch/MainActivity;->touchCharInput:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->switchKeyboardState()V

    :cond_0
    return-void
.end method

.method public static toggleMouse(Landroid/content/Context;)V
    .locals 2

    .line 554
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 556
    :cond_0
    sget-object v0, Lnet/kdt/pojavlaunch/MainActivity;->touchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->switchState()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f100047

    goto :goto_0

    :cond_1
    const v0, 0x7f100046

    :goto_0
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    .line 558
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    .line 563
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->isInEditor:Z

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 564
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 565
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->askToExit(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    :cond_0
    return v2

    .line 568
    :cond_1
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/BaseActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 571
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->processKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 572
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    if-ne v3, v1, :cond_4

    sget-object v1, Lnet/kdt/pojavlaunch/MainActivity;->touchCharInput:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_4

    .line 573
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-eq p1, v2, :cond_3

    return v2

    :cond_3
    const/16 p1, 0x100

    .line 574
    invoke-static {p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(I)V

    return v2

    :cond_4
    return v0
.end method

.method public dispatchTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 708
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->isAndroid8OrHigher()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/MainActivity;->checkCaptureDispatchConditions(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 709
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Lnet/kdt/pojavlaunch/MinecraftGLSurface;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 710
    :cond_0
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/BaseActivity;->dispatchTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public exitEditor()V
    .locals 4

    const/4 v0, 0x0

    .line 661
    :try_start_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    const/4 v2, 0x0

    move-object v3, v2

    check-cast v3, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    invoke-virtual {v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->loadLayout(Lnet/kdt/pojavlaunch/customcontrols/CustomControls;)V

    .line 662
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {v1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setModifiable(Z)V

    .line 663
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 664
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    .line 665
    iget-object v2, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    if-nez v2, :cond_0

    .line 666
    sget-object v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULTCTRL_PATH:Ljava/lang/String;

    goto :goto_0

    .line 667
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->controlFile:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 664
    :goto_0
    invoke-virtual {v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->loadLayout(Ljava/lang/String;)V

    .line 668
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mDrawerPullButton:Landroid/view/View;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->hasMenuButton()Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v2, 0x8

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    .line 670
    invoke-static {p0, v1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 673
    :goto_2
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->navDrawer:Landroid/widget/ListView;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/MainActivity;->gameActionArrayAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 674
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->navDrawer:Landroid/widget/ListView;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/MainActivity;->gameActionClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 675
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->isInEditor:Z

    return-void
.end method

.method protected initLayout(I)V
    .locals 5

    const-string v0, "__P_renderer="

    const-string v1, "Minecraft "

    .line 215
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/MainActivity;->setContentView(I)V

    .line 216
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/MainActivity;->bindValues()V

    .line 217
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setMenuListener(Lnet/kdt/pojavlaunch/customcontrols/ControlButtonMenuListener;)V

    .line 219
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mDrawerPullButton:Landroid/view/View;

    new-instance v2, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/MainActivity;)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 220
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroidx/drawerlayout/widget/DrawerLayout;->setDrawerLockMode(I)V

    .line 223
    :try_start_0
    new-instance p1, Ljava/io/File;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    const-string v4, "latestlog.txt"

    invoke-direct {p1, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 225
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Failed to create a new log file"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 226
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Logger;->begin(Ljava/lang/String;)V

    .line 228
    const-string p1, "clipboard"

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    sput-object p1, Lnet/kdt/pojavlaunch/MainActivity;->GLOBAL_CLIPBOARD:Landroid/content/ClipboardManager;

    .line 229
    sget-object p1, Lnet/kdt/pojavlaunch/MainActivity;->touchCharInput:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    new-instance v3, Lnet/kdt/pojavlaunch/customcontrols/keyboard/LwjglCharSender;

    invoke-direct {v3}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/LwjglCharSender;-><init>()V

    invoke-virtual {p1, v3}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->setCharacterSender(Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;)V

    .line 231
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->touchControllerInputView:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->setInputAreaRectListener(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;)V

    .line 233
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 234
    const-string p1, "RdrDebug"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    sput-object p1, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    .line 238
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->pojavRendererName:Ljava/lang/String;

    const-string/jumbo v0, "vulkan_zink"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "opengles3_desktopgl_zink_kopper"

    sput-object p1, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    .line 241
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/MainActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 245
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "intent_version"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3

    .line 246
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 248
    :cond_3
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->getVersionInfo(Ljava/lang/String;)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object v0

    .line 249
    iget-object v1, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->arguments:Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;

    if-eqz v1, :cond_4

    const/4 v1, 0x1

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    :goto_1
    sput-boolean v1, Lnet/kdt/pojavlaunch/MainActivity;->isInputStackCall:Z

    .line 250
    sget-boolean v1, Lnet/kdt/pojavlaunch/MainActivity;->isInputStackCall:Z

    invoke-static {v1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSetUseInputStackQueue(Z)V

    .line 252
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getDisplayMetrics(Landroid/app/Activity;)Landroid/util/DisplayMetrics;

    .line 253
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v3}, Lnet/kdt/pojavlaunch/Tools;->getDisplayFriendlyRes(IF)I

    move-result v1

    sput v1, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    .line 254
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v3}, Lnet/kdt/pojavlaunch/Tools;->getDisplayFriendlyRes(IF)I

    move-result v1

    sput v1, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    .line 258
    new-instance v1, Landroid/widget/ArrayAdapter;

    .line 259
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f030004

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    const v4, 0x1090003

    invoke-direct {v1, p0, v4, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iput-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->gameActionArrayAdapter:Landroid/widget/ArrayAdapter;

    .line 260
    new-instance v1, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/MainActivity;)V

    iput-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->gameActionClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 270
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->navDrawer:Landroid/widget/ListView;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/MainActivity;->gameActionArrayAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 271
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->navDrawer:Landroid/widget/ListView;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/MainActivity;->gameActionClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 272
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v1}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    .line 275
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    new-instance v3, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, p1, v0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda8;-><init>(Lnet/kdt/pojavlaunch/MainActivity;Ljava/lang/String;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V

    invoke-virtual {v1, v3}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->setSurfaceReadyListener(Lnet/kdt/pojavlaunch/MinecraftGLSurface$SurfaceReadyListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 291
    invoke-static {p0, p1, v2}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;Z)V

    :goto_2
    return-void
.end method

.method synthetic lambda$initLayout$2$net-kdt-pojavlaunch-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 219
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->onClickedMenu()V

    return-void
.end method

.method synthetic lambda$initLayout$3$net-kdt-pojavlaunch-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 0
    if-eqz p3, :cond_4

    const/4 p1, 0x1

    if-eq p3, p1, :cond_3

    const/4 p1, 0x2

    if-eq p3, p1, :cond_2

    const/4 p1, 0x3

    if-eq p3, p1, :cond_1

    const/4 p1, 0x4

    if-eq p3, p1, :cond_0

    goto :goto_0

    .line 266
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/MainActivity;->openCustomControls()V

    goto :goto_0

    .line 265
    :cond_1
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/MainActivity;->openQuickSettings()V

    goto :goto_0

    .line 264
    :cond_2
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/MainActivity;->dialogSendCustomKey()V

    goto :goto_0

    .line 263
    :cond_3
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/MainActivity;->openLogOutput()V

    goto :goto_0

    .line 262
    :cond_4
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->dialogForceClose(Landroid/content/Context;)V

    .line 268
    :goto_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {p1}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    return-void
.end method

.method synthetic lambda$initLayout$5$net-kdt-pojavlaunch-MainActivity(Ljava/lang/String;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V
    .locals 3

    .line 278
    :try_start_0
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_VIRTUAL_MOUSE_START:Z

    if-eqz v0, :cond_0

    .line 279
    sget-object v0, Lnet/kdt/pojavlaunch/MainActivity;->touchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    new-instance v1, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->post(Ljava/lang/Runnable;)Z

    .line 283
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->touchControllerInputView:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getWidth()I

    move-result v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->setSize(II)V

    .line 285
    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/MainActivity;->runCraft(Ljava/lang/String;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 287
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$6$net-kdt-pojavlaunch-MainActivity()V
    .locals 0

    .line 321
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getDisplayMetrics(Landroid/app/Activity;)Landroid/util/DisplayMetrics;

    .line 322
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/MainActivity;->loadControls()V

    return-void
.end method

.method synthetic lambda$onConfigurationChanged$7$net-kdt-pojavlaunch-MainActivity()V
    .locals 3

    .line 395
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->setFullscreen()Z

    move-result v0

    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/Tools;->setFullscreen(Landroid/app/Activity;Z)V

    .line 396
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->refreshSize()V

    .line 397
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->updateWindowSize(Landroid/app/Activity;)V

    .line 398
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->refreshControlButtonPositions()V

    .line 399
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->touchControllerInputView:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getWidth()I

    move-result v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->setSize(II)V

    return-void
.end method

.method synthetic lambda$onCreate$0$net-kdt-pojavlaunch-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 0
    packed-switch p3, :pswitch_data_0

    goto :goto_0

    .line 165
    :pswitch_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openExitDialog(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    goto :goto_0

    .line 164
    :pswitch_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openSetDefaultDialog()V

    goto :goto_0

    .line 163
    :pswitch_2
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openSaveDialog(Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V

    goto :goto_0

    .line 162
    :pswitch_3
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->openLoadDialog()V

    goto :goto_0

    .line 161
    :pswitch_4
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    new-instance p2, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    invoke-direct {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;-><init>()V

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addJoystickButton(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V

    goto :goto_0

    .line 160
    :pswitch_5
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    new-instance p2, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    invoke-direct {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;-><init>()V

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addDrawer(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)V

    goto :goto_0

    .line 159
    :pswitch_6
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    new-instance p2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const-string p3, "New"

    invoke-direct {p2, p3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addControlButton(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method synthetic lambda$onCreate$1$net-kdt-pojavlaunch-MainActivity(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    .line 200
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->hasOngoingImeAnimation:Z

    if-nez p1, :cond_0

    .line 201
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result p1

    invoke-virtual {p2, p1}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroidx/core/graphics/Insets;->bottom:I

    iput p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->imeHeight:I

    .line 202
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/MainActivity;->refreshImeTranslation()V

    :cond_0
    return-object p2
.end method

.method synthetic lambda$onPostResume$8$net-kdt-pojavlaunch-MainActivity()V
    .locals 1

    .line 407
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->refreshSize()V

    return-void
.end method

.method synthetic lambda$runCraft$10$net-kdt-pojavlaunch-MainActivity()V
    .locals 2

    .line 501
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mServiceBinder:Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;->isActive:Z

    return-void
.end method

.method synthetic lambda$runCraft$9$net-kdt-pojavlaunch-MainActivity()V
    .locals 2

    .line 0
    const v0, 0x7f100024

    const/4 v1, 0x1

    .line 474
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 412
    invoke-super {p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, 0x1

    if-ne p1, p3, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 418
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->checkStorageRoot(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 419
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->loadPreferences(Landroid/content/Context;)V

    .line 421
    :try_start_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    sget-object p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULTCTRL_PATH:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->loadLayout(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 423
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 2

    .line 319
    invoke-static {p0}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->computeNotchSize(Landroid/app/Activity;)V

    .line 320
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    new-instance v1, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/MainActivity;)V

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 729
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onBackPressed()V

    return-void
.end method

.method public onClickedMenu()V
    .locals 2

    .line 654
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/MainActivity;->navDrawer:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(Landroid/view/View;)V

    .line 655
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->navDrawer:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->requestLayout()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 387
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/BaseActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 388
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mGyroControl:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->updateOrientation()V

    .line 392
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->requestLayout()V

    .line 393
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    new-instance v0, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda14;-><init>(Lnet/kdt/pojavlaunch/MainActivity;)V

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 126
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 127
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V

    .line 129
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->getCurrentProfile()Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftProfile:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    .line 131
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->getGameDirPath(Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 132
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->load(Ljava/lang/String;)V

    .line 134
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lnet/kdt/pojavlaunch/services/GameService;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 136
    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V

    const v2, 0x7f0d001c

    .line 137
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/MainActivity;->initLayout(I)V

    .line 138
    sget-object v2, Lnet/kdt/pojavlaunch/MainActivity;->touchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    invoke-static {v2}, Lorg/lwjgl/glfw/CallbackBridge;->addGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    .line 139
    iget-object v2, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-static {v2}, Lorg/lwjgl/glfw/CallbackBridge;->addGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    .line 141
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->hasTouchController(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_0

    sget-boolean p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_FORCE_ENABLE_TOUCHCONTROLLER:Z

    if-eqz p1, :cond_1

    .line 142
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->touchControllerInputView:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->initialize(Landroid/content/Context;Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)V

    .line 145
    :cond_1
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mGyroControl:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    .line 148
    sget-boolean p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_USE_ALTERNATE_SURFACE:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 149
    :cond_2
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/high16 v3, -0x1000000

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 152
    :goto_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt p1, v2, :cond_3

    .line 153
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    sget-boolean v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SUSTAINED_PERFORMANCE:Z

    invoke-static {p1, v2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/Window;Z)V

    .line 155
    :cond_3
    new-instance p1, Landroid/widget/ArrayAdapter;

    .line 156
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f030002

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    const v3, 0x1090003

    invoke-direct {p1, p0, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->ingameControlsEditorArrayAdapter:Landroid/widget/ArrayAdapter;

    .line 157
    new-instance p1, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda16;-><init>(Lnet/kdt/pojavlaunch/MainActivity;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->ingameControlsEditorListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 170
    new-instance p1, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda17;-><init>()V

    .line 171
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->addMCOptionListener(Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;)V

    .line 172
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->setModifiable(Z)V

    .line 175
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->contentFrame:Landroid/widget/FrameLayout;

    new-instance v2, Lnet/kdt/pojavlaunch/MainActivity$1;

    invoke-direct {v2, p0, v0}, Lnet/kdt/pojavlaunch/MainActivity$1;-><init>(Lnet/kdt/pojavlaunch/MainActivity;I)V

    invoke-static {p1, v2}, Landroidx/core/view/ViewCompat;->setWindowInsetsAnimationCallback(Landroid/view/View;Landroidx/core/view/WindowInsetsAnimationCompat$Callback;)V

    .line 198
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->contentFrame:Landroid/widget/FrameLayout;

    new-instance v2, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda18;-><init>(Lnet/kdt/pojavlaunch/MainActivity;)V

    invoke-static {p1, v2}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 209
    invoke-static {p0}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->setActivity(Landroid/app/Activity;)V

    .line 211
    invoke-virtual {p0, v1, p0, v0}, Lnet/kdt/pojavlaunch/MainActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 379
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onDestroy()V

    .line 380
    sget-object v0, Lnet/kdt/pojavlaunch/MainActivity;->touchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    invoke-static {v0}, Lorg/lwjgl/glfw/CallbackBridge;->removeGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    .line 381
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-static {v0}, Lorg/lwjgl/glfw/CallbackBridge;->removeGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    .line 382
    invoke-static {}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->clearActivity()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 352
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mGyroControl:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->disable()V

    .line 353
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x100

    .line 354
    invoke-static {v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(I)V

    .line 356
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mQuickSettingSideDialog:Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;

    if-eqz v0, :cond_1

    .line 357
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;->cancel()V

    :cond_1
    const v0, 0x20001

    const/4 v1, 0x0

    .line 359
    invoke-static {v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSetWindowAttrib(II)V

    const v0, 0x2000b

    .line 360
    invoke-static {v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSetWindowAttrib(II)V

    .line 362
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onPause()V

    return-void
.end method

.method protected onPostResume()V
    .locals 4

    .line 405
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onPostResume()V

    .line 406
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    if-eqz v0, :cond_0

    .line 407
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v1, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/MainActivity$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/MainActivity;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 344
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onResume()V

    .line 345
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mGyroControl:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->enable()V

    :cond_0
    const v0, 0x20001

    const/4 v1, 0x1

    .line 346
    invoke-static {v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSetWindowAttrib(II)V

    const v0, 0x2000b

    .line 347
    invoke-static {v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSetWindowAttrib(II)V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    .line 680
    check-cast p2, Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;

    .line 681
    iput-object p2, p0, Lnet/kdt/pojavlaunch/MainActivity;->mServiceBinder:Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;

    .line 682
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->minecraftGLView:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iget-boolean v0, p2, Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;->isActive:Z

    sget-object v1, Lnet/kdt/pojavlaunch/MainActivity;->touchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    invoke-virtual {p1, v0, v1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->start(ZLnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;)V

    const/4 p1, 0x1

    .line 683
    iput-boolean p1, p2, Lnet/kdt/pojavlaunch/services/GameService$LocalBinder;->isActive:Z

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 367
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onStart()V

    const v0, 0x20004

    const/4 v1, 0x1

    .line 368
    invoke-static {v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSetWindowAttrib(II)V

    return-void
.end method

.method protected onStop()V
    .locals 2

    const v0, 0x20004

    const/4 v1, 0x0

    .line 373
    invoke-static {v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSetWindowAttrib(II)V

    .line 374
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onStop()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 0

    .line 724
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/BaseActivity;->onTrimMemory(I)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 716
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MainActivity;->setFullscreen()Z

    move-result v0

    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/Tools;->setFullscreen(Landroid/app/Activity;Z)V

    .line 718
    :cond_0
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/BaseActivity;->onWindowFocusChanged(Z)V

    const v0, 0x20001

    .line 719
    invoke-static {v0, p1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSetWindowAttrib(II)V

    return-void
.end method

.method public setmLastIndex(I)V
    .locals 1

    .line 505
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity;->mHotbarView:Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->setmLastIndex(I)V

    return-void
.end method

.method public updateInputAreaRect(Landroid/graphics/RectF;)V
    .locals 0

    .line 734
    iput-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity;->inputAreaRect:Landroid/graphics/RectF;

    .line 735
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/MainActivity;->refreshImeTranslation()V

    return-void
.end method
