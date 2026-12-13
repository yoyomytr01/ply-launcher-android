.class public Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;
.super Landroidx/fragment/app/Fragment;
.source "LocalLoginFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "LOCAL_LOGIN_FRAGMENT"


# instance fields
.field private mUsernameEditText:Landroid/widget/EditText;

.field private final mUsernameValidationPattern:Ljava/util/regex/Pattern;


# direct methods
.method public constructor <init>()V
    .locals 1

    const v0, 0x7f0d0032

    .line 30
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    .line 31
    const-string v0, "^[a-zA-Z0-9_]*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;->mUsernameValidationPattern:Ljava/util/regex/Pattern;

    return-void
.end method

.method private checkEditText()Z
    .locals 4

    .line 59
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;->mUsernameEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 61
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;->mUsernameValidationPattern:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 62
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 63
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x3

    if-lt v2, v3, :cond_0

    .line 64
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x10

    if-gt v2, v3, :cond_0

    .line 65
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_ACCOUNT_NEW:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".json"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 66
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method synthetic lambda$onViewCreated$0$net-kdt-pojavlaunch-fragments-LocalLoginFragment(Landroid/view/View;)V
    .locals 3

    .line 42
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;->checkEditText()Z

    move-result v0

    if-nez v0, :cond_0

    .line 43
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1000df

    .line 44
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f1000de

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lnet/kdt/pojavlaunch/Tools;->dialog(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void

    .line 48
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;->mUsernameEditText:Landroid/widget/EditText;

    .line 49
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;-><init>()V

    iput-object p1, v1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    :try_start_ply
    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->save()Ljava/lang/String;
    :try_end_ply
    .catch Ljava/io/IOException; {:try_start_ply .. :try_end_ply} :ply_save_ex

    goto :ply_save_done

    :ply_save_ex
    move-exception v1

    :ply_save_done
    const-string v0, ""

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    .line 48
    const-string v0, "mojang_login_todo"

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 51
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;

    const-string v1, "MainMenuFragment"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 3

    .line 37
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->hasOnlineProfile()Z

    move-result p2

    if-nez p2, :cond_0

    .line 38
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-class v0, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;

    const-string v1, "MainMenuFragment"

    const/4 v2, 0x0

    invoke-static {p2, v0, v1, v2}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    const p2, 0x7f0a0151

    .line 40
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;->mUsernameEditText:Landroid/widget/EditText;

    const p2, 0x7f0a0150

    .line 41
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
