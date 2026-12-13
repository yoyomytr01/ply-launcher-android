.class public Lnet/kdt/pojavlaunch/TestStorageActivity;
.super Landroid/app/Activity;
.source "TestStorageActivity.java"


# instance fields
.field private final REQUEST_STORAGE_REQUEST_CODE:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    .line 21
    iput v0, p0, Lnet/kdt/pojavlaunch/TestStorageActivity;->REQUEST_STORAGE_REQUEST_CODE:I

    return-void
.end method

.method private exit()V
    .locals 2

    .line 60
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->checkStorageRoot(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 61
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/MissingStorageActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/TestStorageActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 65
    :cond_0
    invoke-static {p0}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->loadPreferences(Landroid/content/Context;)V

    .line 66
    invoke-static {p0}, Lnet/kdt/pojavlaunch/tasks/AsyncAssetManager;->unpackComponents(Landroid/content/Context;)V

    .line 67
    invoke-static {p0}, Lnet/kdt/pojavlaunch/tasks/AsyncAssetManager;->unpackSingleFiles(Landroid/content/Context;)V

    .line 69
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/LauncherActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 70
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/TestStorageActivity;->startActivity(Landroid/content/Intent;)V

    .line 71
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/TestStorageActivity;->finish()V

    return-void
.end method

.method public static isStorageAllowed(Landroid/content/Context;)Z
    .locals 2

    .line 44
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 45
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    if-nez v0, :cond_0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private requestStoragePermission()V
    .locals 2

    .line 55
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 24
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 25
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-ge p1, v0, :cond_0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/TestStorageActivity;->isStorageAllowed(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/TestStorageActivity;->requestStoragePermission()V

    goto :goto_0

    .line 26
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/TestStorageActivity;->exit()V

    :goto_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 31
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p2, 0x1

    if-ne p1, p2, :cond_1

    .line 33
    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_0

    .line 34
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/TestStorageActivity;->exit()V

    goto :goto_0

    :cond_0
    const p1, 0x7f1001ec

    .line 36
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 37
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/TestStorageActivity;->requestStoragePermission()V

    :cond_1
    :goto_0
    return-void
.end method
