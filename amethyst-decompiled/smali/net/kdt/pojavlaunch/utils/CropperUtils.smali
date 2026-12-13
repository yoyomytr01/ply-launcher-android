.class public Lnet/kdt/pojavlaunch/utils/CropperUtils;
.super Ljava/lang/Object;
.source "CropperUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bindViews(Landroidx/appcompat/app/AlertDialog;Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V
    .locals 3

    const v0, 0x7f0a00a3

    .line 131
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    const v1, 0x7f0a00a7

    .line 132
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ToggleButton;

    const v2, 0x7f0a00a5

    .line 133
    invoke-virtual {p0, v2}, Landroidx/appcompat/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 137
    new-instance v2, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda5;

    invoke-direct {v2, p1, v0}, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/widget/ToggleButton;)V

    invoke-virtual {v0, v2}, Landroid/widget/ToggleButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    new-instance v0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1, v1}, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/widget/ToggleButton;)V

    invoke-virtual {v1, v0}, Landroid/widget/ToggleButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    new-instance v0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda7;

    invoke-direct {v0, p1}, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static createBehaviour(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/content/ContentResolver;Landroid/net/Uri;)Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    if-eqz v0, :cond_0

    .line 118
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_0
    return-object v1

    :cond_1
    const/4 v2, 0x0

    .line 109
    :try_start_0
    invoke-static {v0, v2}, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v2

    .line 110
    new-instance v3, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;

    invoke-direct {v3, p0}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;-><init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V

    .line 111
    invoke-virtual {v3, v2}, Lnet/kdt/pojavlaunch/imgcropper/RegionDecoderCropBehaviour;->setRegionDecoder(Landroid/graphics/BitmapRegionDecoder;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 118
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_2
    return-object v3

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 116
    :try_start_1
    const-string v3, "CropperUtils"

    const-string v4, "Failed to load image into BitmapRegionDecoder"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_3

    .line 118
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 121
    :cond_3
    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-nez p1, :cond_5

    if-eqz p1, :cond_4

    .line 127
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_4
    return-object v1

    .line 123
    :cond_5
    :try_start_2
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 124
    new-instance v0, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;-><init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V

    .line 125
    invoke-virtual {v0, p2}, Lnet/kdt/pojavlaunch/imgcropper/BitmapCropBehaviour;->setBitmap(Landroid/graphics/Bitmap;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p1, :cond_6

    .line 127
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_6
    return-object v0

    :catchall_1
    move-exception p0

    if-eqz p1, :cond_7

    .line 121
    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_0
    throw p0

    :goto_1
    if-eqz v0, :cond_8

    .line 106
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_2
    throw p0
.end method

.method private static finishSetup(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;Lnet/kdt/pojavlaunch/imgcropper/CropperView;Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;)V
    .locals 1

    if-nez p3, :cond_0

    .line 90
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void

    :cond_0
    const/16 v0, 0x8

    .line 93
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 94
    invoke-virtual {p2, p3}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->setCropperBehaviour(Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;)V

    .line 95
    invoke-interface {p3}, Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;->applyImage()V

    .line 96
    new-instance p1, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda0;-><init>(Landroidx/appcompat/app/AlertDialog;Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V

    invoke-virtual {p2, p1}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static fixDialogHeight(Landroidx/appcompat/app/AlertDialog;)V
    .locals 2

    .line 79
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, -0x1

    const/4 v1, -0x2

    .line 81
    invoke-virtual {p0, v0, v1}, Landroid/view/Window;->setLayout(II)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$bindViews$5(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/widget/ToggleButton;Landroid/view/View;)V
    .locals 0

    .line 138
    invoke-virtual {p1}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result p1

    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->horizontalLock:Z

    return-void
.end method

.method static synthetic lambda$bindViews$6(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/widget/ToggleButton;Landroid/view/View;)V
    .locals 0

    .line 141
    invoke-virtual {p1}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result p1

    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->verticalLock:Z

    return-void
.end method

.method static synthetic lambda$bindViews$7(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/view/View;)V
    .locals 0

    .line 144
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->resetTransforms()V

    return-void
.end method

.method static synthetic lambda$finishSetup$4(Landroidx/appcompat/app/AlertDialog;Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V
    .locals 0

    .line 97
    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->fixDialogHeight(Landroidx/appcompat/app/AlertDialog;)V

    .line 98
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->requestLayout()V

    return-void
.end method

.method static synthetic lambda$openCropperDialog$1(Landroidx/appcompat/app/AlertDialog;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/view/View;)V
    .locals 0

    .line 60
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    const/high16 p0, 0x428c0000    # 70.0f

    .line 63
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result p0

    float-to-int p0, p0

    invoke-virtual {p2, p0}, Lnet/kdt/pojavlaunch/imgcropper/CropperView;->crop(I)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-interface {p1, p0}, Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;->onCropped(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic lambda$openCropperDialog$2(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;Lnet/kdt/pojavlaunch/imgcropper/CropperView;Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;)V
    .locals 0

    .line 73
    invoke-static {p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->finishSetup(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;Lnet/kdt/pojavlaunch/imgcropper/CropperView;Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;)V

    return-void
.end method

.method static synthetic lambda$openCropperDialog$3(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/content/ContentResolver;Landroid/net/Uri;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .locals 0

    .line 68
    :try_start_0
    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->createBehaviour(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/content/ContentResolver;Landroid/net/Uri;)Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 70
    invoke-interface {p3, p1}, Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;->onFailed(Ljava/lang/Exception;)V

    const/4 p1, 0x0

    .line 73
    :goto_0
    new-instance p2, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;

    invoke-direct {p2, p4, p5, p0, p1}, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda1;-><init>(Landroidx/appcompat/app/AlertDialog;Landroid/view/View;Lnet/kdt/pojavlaunch/imgcropper/CropperView;Lnet/kdt/pojavlaunch/imgcropper/CropperBehaviour;)V

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$registerCropper$0(Landroidx/fragment/app/Fragment;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;Landroid/net/Uri;)V
    .locals 0

    .line 35
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    const p1, 0x7f100073

    const/4 p2, 0x0

    .line 38
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 41
    :cond_1
    invoke-static {p0, p2, p1}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->openCropperDialog(Landroid/content/Context;Landroid/net/Uri;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;)V

    return-void
.end method

.method private static openCropperDialog(Landroid/content/Context;Landroid/net/Uri;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;)V
    .locals 8

    .line 47
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 48
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p0, 0x7f100074

    .line 49
    invoke-virtual {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const v0, 0x7f0d0024

    .line 50
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const v0, 0x104000a

    const/4 v1, 0x0

    .line 51
    invoke-virtual {p0, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 v0, 0x1040000

    .line 52
    invoke-virtual {p0, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    .line 53
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v5

    const p0, 0x7f0a00a6

    .line 54
    invoke-virtual {v5, p0}, Landroidx/appcompat/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lnet/kdt/pojavlaunch/imgcropper/CropperView;

    const p0, 0x7f0a00a4

    .line 55
    invoke-virtual {v5, p0}, Landroidx/appcompat/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 58
    invoke-static {v5, v1}, Lnet/kdt/pojavlaunch/utils/CropperUtils;->bindViews(Landroidx/appcompat/app/AlertDialog;Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V

    const/4 p0, -0x1

    .line 59
    invoke-virtual {v5, p0}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    new-instance v0, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda2;

    invoke-direct {v0, v5, p2, v1}, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda2;-><init>(Landroidx/appcompat/app/AlertDialog;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;Lnet/kdt/pojavlaunch/imgcropper/CropperView;)V

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    sget-object p0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;

    move-object v0, v7

    move-object v3, p1

    move-object v4, p2

    invoke-direct/range {v0 .. v6}, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/imgcropper/CropperView;Landroid/content/ContentResolver;Landroid/net/Uri;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    invoke-interface {p0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static registerCropper(Landroidx/fragment/app/Fragment;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;)Landroidx/activity/result/ActivityResultLauncher;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/fragment/app/Fragment;",
            "Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;",
            ")",
            "Landroidx/activity/result/ActivityResultLauncher<",
            "*>;"
        }
    .end annotation

    .line 34
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContracts$OpenDocument;-><init>()V

    new-instance v1, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lnet/kdt/pojavlaunch/utils/CropperUtils$$ExternalSyntheticLambda4;-><init>(Landroidx/fragment/app/Fragment;Lnet/kdt/pojavlaunch/utils/CropperUtils$CropperListener;)V

    invoke-virtual {p0, v0, v1}, Landroidx/fragment/app/Fragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object p0

    return-object p0
.end method

.method public static startCropper(Landroidx/activity/result/ActivityResultLauncher;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/activity/result/ActivityResultLauncher<",
            "*>;)V"
        }
    .end annotation

    .line 152
    const-string v0, "image/*"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method
