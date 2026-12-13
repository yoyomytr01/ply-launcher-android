.class public Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException;
.super Ljava/lang/Exception;
.source "MirrorTamperedException.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;


# static fields
.field private static final serialVersionUID:J = -0x67d679ae1b576592L


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    return-void
.end method

.method private addButtons(Landroid/app/AlertDialog$Builder;)V
    .locals 2

    .line 27
    new-instance v0, Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException$$ExternalSyntheticLambda0;-><init>()V

    const v1, 0x7f100098

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 32
    new-instance v0, Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException$$ExternalSyntheticLambda1;-><init>()V

    const v1, 0x7f10009b

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 36
    new-instance v0, Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException$$ExternalSyntheticLambda2;-><init>()V

    const/high16 v1, 0x1040000

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    return-void
.end method

.method static synthetic lambda$addButtons$0(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 28
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "downloadSource"

    const-string v0, "default"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 29
    sput-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DOWNLOAD_SOURCE:Ljava/lang/String;

    return-void
.end method

.method static synthetic lambda$addButtons$1(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 33
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo p1, "verifyManifest"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 34
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_VERIFY_MANIFEST:Z

    return-void
.end method

.method static synthetic lambda$addButtons$2(Landroid/content/DialogInterface;I)V
    .locals 0

    return-void
.end method


# virtual methods
.method public executeWithActivity(Landroid/app/Activity;)V
    .locals 2

    .line 18
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10009a

    .line 19
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f100099

    .line 20
    invoke-virtual {p1, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 21
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException;->addButtons(Landroid/app/AlertDialog$Builder;)V

    .line 22
    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/ShowErrorActivity;->installRemoteDialogHandling(Landroid/app/Activity;Landroid/app/AlertDialog$Builder;)V

    .line 23
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public executeWithApplication(Landroid/content/Context;)V
    .locals 0

    return-void
.end method
