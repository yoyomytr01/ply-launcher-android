.class public Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;
.super Lnet/kdt/pojavlaunch/BaseActivity;
.source "JavaGUILauncherActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mIsVirtualMouseEnabled:Z

.field private mLoggerView:Lcom/kdt/LoggerView;

.field private mMousePointerImageView:Landroid/widget/ImageView;

.field private mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

.field private mTouchCharInput:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

.field private mTouchPad:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 47
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mMousePointerImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;)Landroid/view/GestureDetector;
    .locals 0

    .line 47
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mGestureDetector:Landroid/view/GestureDetector;

    return-object p0
.end method

.method public static classVersionToJavaVersion(I)I
    .locals 1

    const/16 v0, 0x2e

    if-ge p0, v0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    add-int/lit8 p0, p0, -0x2c

    return p0
.end method

.method private finalErrorDialog(Ljava/lang/CharSequence;)V
    .locals 1

    .line 256
    new-instance v0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private findModPath(Ljava/util/List;)Ljava/io/File;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/io/File;"
        }
    .end annotation

    .line 219
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    if-ge v1, v0, :cond_2

    .line 222
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "-jar"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    if-lt v1, v0, :cond_1

    return-object v2

    .line 227
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_2
    return-object v2
.end method

.method private startModInstaller(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 233
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;Ljava/lang/String;Ljava/io/File;)V

    const-string p1, "JREMainThread"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 252
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private startModInstallerWithUri(Landroid/net/Uri;)V
    .locals 3

    .line 189
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mod-installer-temp"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 190
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 192
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 193
    :try_start_1
    invoke-static {p1, v1}, Lorg/apache/commons/io/IOUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 194
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 195
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    const/4 p1, 0x0

    .line 196
    invoke-direct {p0, v0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->startModInstaller(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 192
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1

    .line 191
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Failed to open content stream"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    const/4 v0, 0x1

    .line 198
    invoke-static {p0, p1, v0}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;Z)V

    :goto_1
    return-void
.end method


# virtual methods
.method public forceClose(Landroid/view/View;)V
    .locals 0

    .line 336
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->dialogForceClose(Landroid/content/Context;)V

    return-void
.end method

.method public getJavaVersion(Ljava/io/File;)I
    .locals 6

    const/4 v0, -0x1

    .line 389
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 390
    :try_start_1
    const-string p1, "META-INF/MANIFEST.MF"

    invoke-virtual {v1, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_0

    .line 413
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return v0

    .line 393
    :cond_0
    :try_start_3
    invoke-virtual {v1, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    .line 394
    const-string v2, "Main-Class:"

    const/16 v3, 0xa

    invoke-static {p1, v2, v3}, Lnet/kdt/pojavlaunch/Tools;->extractUntilCharacter(Ljava/lang/String;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez p1, :cond_1

    .line 413
    :try_start_4
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return v0

    .line 397
    :cond_1
    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const/16 v3, 0x2e

    const/16 v4, 0x2f

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".class"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 398
    invoke-virtual {v1, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-nez p1, :cond_2

    .line 413
    :try_start_6
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    return v0

    .line 401
    :cond_2
    :try_start_7
    invoke-virtual {v1, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    const/16 v2, 0x8

    .line 402
    new-array v3, v2, [B

    .line 403
    invoke-virtual {p1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    .line 404
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-ge v4, v2, :cond_3

    .line 413
    :try_start_8
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    return v0

    .line 407
    :cond_3
    :try_start_9
    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 408
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    const v3, -0x35014542    # -8346975.0f

    if-eq v2, v3, :cond_4

    .line 413
    :try_start_a
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    return v0

    .line 409
    :cond_4
    :try_start_b
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    .line 410
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    .line 411
    const-string v3, "JavaGUILauncher"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    invoke-static {p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->classVersionToJavaVersion(I)I

    move-result p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 413
    :try_start_c
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    return p1

    :catchall_0
    move-exception p1

    .line 389
    :try_start_d
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_e
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0

    :catch_0
    move-exception p1

    .line 414
    const-string v1, "JavaVersion"

    const-string v2, "Exception thrown"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method synthetic lambda$finalErrorDialog$4$net-kdt-pojavlaunch-JavaGUILauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 259
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->finish()V

    return-void
.end method

.method synthetic lambda$finalErrorDialog$5$net-kdt-pojavlaunch-JavaGUILauncherActivity(Ljava/lang/CharSequence;)V
    .locals 2

    .line 256
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1000be

    .line 257
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 258
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;)V

    const v1, 0x104000a

    .line 259
    invoke-virtual {p1, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v0, 0x0

    .line 260
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 261
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$onCreate$0$net-kdt-pojavlaunch-JavaGUILauncherActivity()V
    .locals 3

    .line 93
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mMousePointerImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x42100000    # 36.0f

    .line 94
    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESCALE:F

    mul-float v2, v2, v1

    float-to-int v1, v2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/high16 v1, 0x42580000    # 54.0f

    .line 95
    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESCALE:F

    mul-float v2, v2, v1

    float-to-int v1, v2

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-void
.end method

.method synthetic lambda$onCreate$1$net-kdt-pojavlaunch-JavaGUILauncherActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 134
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    .line 135
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 136
    iget-object v1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 137
    iget-object p2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getX()F

    move-result p2

    add-float/2addr p1, p2

    invoke-virtual {p0, p1, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->sendScaledMousePosition(FF)V

    const/16 p1, 0x400

    .line 138
    invoke-static {p1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendMousePress(I)V

    return v2

    .line 142
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v1, 0x2

    if-eq p2, v1, :cond_1

    goto :goto_0

    .line 148
    :cond_1
    iget-object p2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getX()F

    move-result p2

    add-float/2addr p1, p2

    invoke-virtual {p0, p1, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->sendScaledMousePosition(FF)V

    :goto_0
    return v2
.end method

.method synthetic lambda$onCreate$2$net-kdt-pojavlaunch-JavaGUILauncherActivity(Landroid/net/Uri;Landroid/app/ProgressDialog;)V
    .locals 0

    .line 170
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->startModInstallerWithUri(Landroid/net/Uri;)V

    .line 171
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda4;

    invoke-direct {p1, p2}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda4;-><init>(Landroid/app/ProgressDialog;)V

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$startModInstaller$3$net-kdt-pojavlaunch-JavaGUILauncherActivity(Ljava/lang/String;Ljava/io/File;)V
    .locals 4

    .line 0
    if-eqz p1, :cond_0

    .line 235
    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p2, :cond_1

    if-eqz p1, :cond_1

    .line 239
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findModPath(Ljava/util/List;)Ljava/io/File;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, p2

    :goto_1
    if-eqz v0, :cond_3

    .line 242
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v2, "disable_autojre_select"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    .line 247
    :cond_2
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->selectRuntime(Ljava/io/File;)Lnet/kdt/pojavlaunch/multirt/Runtime;

    move-result-object v0

    if-nez v0, :cond_4

    return-void

    .line 244
    :cond_3
    :goto_2
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULT_RUNTIME:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->forceReread(Ljava/lang/String;)Lnet/kdt/pojavlaunch/multirt/Runtime;

    move-result-object v0

    .line 251
    :cond_4
    invoke-virtual {p0, v0, p2, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->launchJavaRuntime(Lnet/kdt/pojavlaunch/multirt/Runtime;Ljava/io/File;Ljava/util/List;)V

    return-void
.end method

.method public launchJavaRuntime(Lnet/kdt/pojavlaunch/multirt/Runtime;Ljava/io/File;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/kdt/pojavlaunch/multirt/Runtime;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "Info: Java arguments: "

    .line 352
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/JREUtils;->redirectAndPrintJRELog()V

    const/4 v1, 0x1

    .line 354
    :try_start_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 356
    iget v3, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->javaVersion:I

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-ne v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-static {v2, v3, p0}, Lnet/kdt/pojavlaunch/Tools;->getCacioJavaArgs(Ljava/util/List;ZLandroid/app/Activity;)V

    if-eqz p3, :cond_1

    .line 358
    invoke-interface {v2, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1
    if-eqz p2, :cond_2

    .line 361
    const-string p3, "-jar"

    invoke-interface {v2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 362
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 365
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-array p3, v5, [Ljava/lang/String;

    invoke-interface {v2, p3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 367
    sget-object p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CUSTOM_JAVA_ARGS:Ljava/lang/String;

    const/4 p3, 0x0

    invoke-static {p0, p1, p3, v2, p2}, Lnet/kdt/pojavlaunch/utils/JREUtils;->launchJavaVM(Landroidx/appcompat/app/AppCompatActivity;Lnet/kdt/pojavlaunch/multirt/Runtime;Ljava/io/File;Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 369
    invoke-static {p0, p1, v1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;Z)V

    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 62
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d001f

    .line 63
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->setContentView(I)V

    const/4 p1, 0x1

    .line 66
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    const-string v2, "latestlog.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to create a new log file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 69
    :cond_1
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Logger;->begin(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 71
    invoke-static {p0, v0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;Z)V

    .line 73
    :goto_1
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    sput-object v0, Lnet/kdt/pojavlaunch/MainActivity;->GLOBAL_CLIPBOARD:Landroid/content/ClipboardManager;

    const v0, 0x7f0a0056

    .line 74
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTouchCharInput:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    .line 75
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/keyboard/AwtCharSender;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/AwtCharSender;-><init>()V

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->setCharacterSender(Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;)V

    const v0, 0x7f0a015b

    .line 77
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTouchPad:Landroid/widget/LinearLayout;

    const v0, 0x7f0a0143

    .line 78
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/LoggerView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mLoggerView:Lcom/kdt/LoggerView;

    const v0, 0x7f0a0159

    .line 79
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mMousePointerImageView:Landroid/widget/ImageView;

    const v0, 0x7f0a0139

    .line 80
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/AWTCanvasView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    .line 81
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lnet/kdt/pojavlaunch/SingleTapConfirm;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/SingleTapConfirm;-><init>()V

    invoke-direct {v0, p0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mGestureDetector:Landroid/view/GestureDetector;

    .line 82
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTouchPad:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 83
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTouchPad:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v0, 0x7f0a0137

    .line 85
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f0a0138

    .line 86
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f0a013d

    .line 87
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f0a013a

    .line 88
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f0a013b

    .line 89
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f0a013c

    .line 90
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 92
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mMousePointerImageView:Landroid/widget/ImageView;

    new-instance v2, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    .line 98
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTouchPad:Landroid/widget/LinearLayout;

    new-instance v2, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;

    invoke-direct {v2, p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;-><init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 133
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    new-instance v2, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;)V

    invoke-virtual {v0, v2}, Lnet/kdt/pojavlaunch/AWTCanvasView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 156
    :try_start_1
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    sget v3, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {p0, v0, v3}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->placeMouseAt(FF)V

    .line 157
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_2

    .line 159
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->finish()V

    return-void

    .line 162
    :cond_2
    const-string v2, "javaArgs"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 163
    const-string v3, "modUri"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;

    .line 164
    const-string v4, "openLogOutput"

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->openLogOutput(Landroid/view/View;)V

    :cond_3
    if-eqz v2, :cond_4

    .line 166
    invoke-direct {p0, v1, v2}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->startModInstaller(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    if-eqz v3, :cond_5

    const v0, 0x7f10015f

    .line 168
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/Tools;->getWaitingDialog(Landroid/content/Context;I)Landroid/app/ProgressDialog;

    move-result-object v0

    .line 169
    sget-object v1, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v3, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;Landroid/net/Uri;Landroid/app/ProgressDialog;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 175
    invoke-static {p0, v0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;Z)V

    .line 179
    :cond_5
    :goto_2
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$2;

    invoke-direct {v1, p0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$2;-><init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;Z)V

    invoke-virtual {v0, v1}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/activity/OnBackPressedCallback;)V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 266
    invoke-super {p0}, Lnet/kdt/pojavlaunch/BaseActivity;->onResume()V

    .line 268
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    .line 269
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 278
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    if-eq p2, v0, :cond_0

    const/4 v2, 0x3

    if-eq p2, v2, :cond_0

    const/4 v2, 0x5

    if-eq p2, v2, :cond_1

    const/4 v2, 0x6

    if-eq p2, v2, :cond_0

    return v1

    :cond_0
    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    .line 292
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const/16 v2, 0x1000

    .line 298
    invoke-static {v2, p2}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendMousePress(IZ)V

    goto :goto_1

    :pswitch_1
    const/16 v2, 0x400

    .line 294
    invoke-static {v2, p2}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendMousePress(IZ)V

    :goto_1
    if-eqz p2, :cond_2

    .line 301
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/16 p2, -0xa

    const/16 v2, 0xa

    packed-switch p1, :pswitch_data_1

    goto :goto_2

    .line 303
    :pswitch_2
    invoke-static {v1, p2}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeMoveWindow(II)V

    goto :goto_2

    .line 312
    :pswitch_3
    invoke-static {v2, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeMoveWindow(II)V

    goto :goto_2

    .line 309
    :pswitch_4
    invoke-static {p2, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeMoveWindow(II)V

    goto :goto_2

    .line 306
    :pswitch_5
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeMoveWindow(II)V

    :cond_2
    :goto_2
    return v0

    :pswitch_data_0
    .packed-switch 0x7f0a0137
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7f0a013a
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method public openLogOutput(Landroid/view/View;)V
    .locals 1

    .line 340
    iget-object p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mLoggerView:Lcom/kdt/LoggerView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/kdt/LoggerView;->setVisibility(I)V

    return-void
.end method

.method public performCopy(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x1

    const/16 v0, 0x20

    const/16 v1, 0x11

    .line 377
    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendKey(CII)V

    const/16 p1, 0x43

    .line 378
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendKey(CI)V

    const/4 p1, 0x0

    .line 379
    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendKey(CII)V

    return-void
.end method

.method public performPaste(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x1

    const/16 v0, 0x20

    const/16 v1, 0x11

    .line 383
    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendKey(CII)V

    const/16 p1, 0x56

    .line 384
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendKey(CI)V

    const/4 p1, 0x0

    .line 385
    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendKey(CII)V

    return-void
.end method

.method public placeMouseAt(FF)V
    .locals 1

    .line 319
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mMousePointerImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setX(F)V

    .line 320
    iget-object p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mMousePointerImageView:Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setY(F)V

    return-void
.end method

.method public selectRuntime(Ljava/io/File;)Lnet/kdt/pojavlaunch/multirt/Runtime;
    .locals 3

    .line 203
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->getJavaVersion(Ljava/io/File;)I

    move-result p1

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    const p1, 0x7f1000a4

    .line 205
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->finalErrorDialog(Ljava/lang/CharSequence;)V

    return-object v1

    .line 208
    :cond_0
    invoke-static {p1}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getNearestJreName(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 210
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    const p1, 0x7f10015d

    invoke-virtual {p0, p1, v0}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->finalErrorDialog(Ljava/lang/CharSequence;)V

    return-object v1

    .line 213
    :cond_1
    invoke-static {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->forceReread(Ljava/lang/String;)Lnet/kdt/pojavlaunch/multirt/Runtime;

    move-result-object v0

    .line 214
    iget v1, v0, Lnet/kdt/pojavlaunch/multirt/Runtime;->javaVersion:I

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    return-object v0
.end method

.method sendScaledMousePosition(FF)V
    .locals 4

    .line 326
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getX()F

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getX()F

    move-result v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-static {p1, v0, v1}, Landroidx/core/math/MathUtils;->clamp(FFF)F

    move-result p1

    .line 327
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getY()F

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getY()F

    move-result v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-static {p2, v0, v1}, Landroidx/core/math/MathUtils;->clamp(FFF)F

    move-result p2

    .line 329
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    .line 330
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getX()F

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getX()F

    move-result v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    const/high16 v2, 0x44340000    # 720.0f

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v3, v2}, Lnet/kdt/pojavlaunch/utils/MathUtils;->map(FFFFF)F

    move-result p1

    float-to-int p1, p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    .line 331
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getY()F

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getY()F

    move-result v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTextureView:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/AWTCanvasView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    const/high16 v2, 0x44160000    # 600.0f

    invoke-static {p2, v0, v1, v3, v2}, Lnet/kdt/pojavlaunch/utils/MathUtils;->map(FFFFF)F

    move-result p2

    float-to-int p2, p2

    .line 329
    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendMousePos(II)V

    return-void
.end method

.method public toggleKeyboard(Landroid/view/View;)V
    .locals 0

    .line 374
    iget-object p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTouchCharInput:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->switchKeyboardState()V

    return-void
.end method

.method public toggleVirtualMouse(Landroid/view/View;)V
    .locals 2

    .line 344
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mIsVirtualMouseEnabled:Z

    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mIsVirtualMouseEnabled:Z

    .line 345
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mTouchPad:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 347
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->mIsVirtualMouseEnabled:Z

    if-eqz p1, :cond_1

    const p1, 0x7f100047

    goto :goto_1

    :cond_1
    const p1, 0x7f100046

    .line 346
    :goto_1
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 348
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
