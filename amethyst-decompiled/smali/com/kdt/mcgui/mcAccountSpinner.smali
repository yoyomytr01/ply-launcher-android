.class public Lcom/kdt/mcgui/mcAccountSpinner;
.super Landroidx/appcompat/widget/AppCompatSpinner;
.source "mcAccountSpinner.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;
    }
.end annotation


# static fields
.field private static final MAX_LOGIN_STEP:I = 0x5


# instance fields
.field private final mAccountList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mDoneListener:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

.field private final mErrorListener:Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;

.field private mHeadDrawable:Landroid/graphics/drawable/BitmapDrawable;

.field private mLoginBarAnimator:Landroid/animation/ObjectAnimator;

.field private final mLoginBarPaint:Landroid/graphics/Paint;

.field private mLoginBarWidth:F

.field private mLoginStep:I

.field private final mMicrosoftLoginListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lnet/kdt/pojavlaunch/extra/ExtraListener<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private final mMojangLoginListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lnet/kdt/pojavlaunch/extra/ExtraListener<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mProgressListener:Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;

.field private mSelectecAccount:Lnet/kdt/pojavlaunch/value/MinecraftAccount;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, p1, v0}, Lcom/kdt/mcgui/mcAccountSpinner;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatSpinner;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 64
    new-instance p1, Ljava/util/ArrayList;

    const/4 p2, 0x2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    const/4 p1, 0x0

    .line 65
    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mSelectecAccount:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    const/high16 p1, -0x40800000    # -1.0f

    .line 72
    iput p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarWidth:F

    .line 75
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 79
    iput p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginStep:I

    .line 82
    new-instance p1, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda2;-><init>(Lcom/kdt/mcgui/mcAccountSpinner;)V

    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mProgressListener:Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;

    .line 94
    new-instance p1, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda3;-><init>(Lcom/kdt/mcgui/mcAccountSpinner;)V

    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mDoneListener:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

    .line 109
    new-instance p1, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda4;-><init>(Lcom/kdt/mcgui/mcAccountSpinner;)V

    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mErrorListener:Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;

    .line 127
    new-instance p1, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda5;-><init>(Lcom/kdt/mcgui/mcAccountSpinner;)V

    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mMicrosoftLoginListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    .line 135
    new-instance p1, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda6;-><init>(Lcom/kdt/mcgui/mcAccountSpinner;)V

    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mMojangLoginListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    .line 61
    invoke-direct {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/kdt/mcgui/mcAccountSpinner;)V
    .locals 0

    .line 55
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->onDetachedFromWindow()V

    return-void
.end method

.method static synthetic access$100(Lcom/kdt/mcgui/mcAccountSpinner;I)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/kdt/mcgui/mcAccountSpinner;->removeAccount(I)V

    return-void
.end method

.method private init()V
    .locals 3

    .line 154
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060024

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/mcAccountSpinner;->setBackgroundColor(I)V

    .line 155
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060047

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 156
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700f3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 159
    invoke-direct {p0, v0, v1}, Lcom/kdt/mcgui/mcAccountSpinner;->reloadAccounts(ZI)V

    .line 160
    invoke-virtual {p0, p0}, Lcom/kdt/mcgui/mcAccountSpinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 162
    const-string v0, "mojang_login_todo"

    iget-object v1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mMojangLoginListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->addExtraListener(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V

    .line 163
    const-string/jumbo v0, "webview_login_done"

    iget-object v1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mMicrosoftLoginListener:Lnet/kdt/pojavlaunch/extra/ExtraListener;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->addExtraListener(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V

    return-void
.end method

.method static synthetic lambda$setNoAccountBehavior$5(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 240
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 242
    :cond_0
    const-string p0, "start_login_procedure"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return p1
.end method

.method private performLogin(Lnet/kdt/pojavlaunch/value/MinecraftAccount;)V
    .locals 5

    .line 282
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->isOnline(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 285
    :cond_0
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isLocal()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 287
    :cond_1
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060047

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 288
    iget-boolean v0, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isMicrosoft:Z

    goto :cond_2

    .line 289
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->expiresAt:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    .line 291
    new-instance v0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;

    const/4 v1, 0x1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->msaRefreshToken:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;-><init>(ZLjava/lang/String;)V

    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mProgressListener:Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;

    iget-object v1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mDoneListener:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

    iget-object v2, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mErrorListener:Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;

    .line 292
    invoke-virtual {v0, p1, v1, v2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->performLogin(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;)V

    :cond_2
    return-void
.end method

.method private pickAccount(I)V
    .locals 4

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_1

    .line 302
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lnet/kdt/pojavlaunch/PojavProfile;->setCurrentProfile(Landroid/content/Context;Ljava/lang/Object;)V

    .line 303
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v0, v2}, Lnet/kdt/pojavlaunch/PojavProfile;->getCurrentProfileContent(Landroid/content/Context;Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    move-result-object v0

    if-nez v0, :cond_0

    .line 308
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    .line 310
    new-instance v3, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 311
    invoke-virtual {v3, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f10001b

    .line 312
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f1000e5

    .line 313
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda1;-><init>(Lcom/kdt/mcgui/mcAccountSpinner;)V

    const v3, 0x7f100090

    .line 314
    invoke-virtual {v1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 319
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 323
    :cond_0
    invoke-virtual {p0, p1}, Lcom/kdt/mcgui/mcAccountSpinner;->setSelection(I)V

    goto :goto_1

    .line 326
    :cond_1
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/PojavProfile;->getCurrentProfileContent(Landroid/content/Context;Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    move-result-object v0

    if-nez v0, :cond_2

    .line 328
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v2, 0x1

    if-gt p1, v2, :cond_3

    const/4 v2, 0x0

    goto :goto_0

    .line 329
    :cond_2
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 330
    :cond_3
    :goto_0
    invoke-virtual {p0, v2, v1}, Lcom/kdt/mcgui/mcAccountSpinner;->setSelection(IZ)V

    .line 333
    :goto_1
    iput-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mSelectecAccount:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    .line 334
    invoke-direct {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->setImageFromSelectedAccount()V

    return-void
.end method

.method private reloadAccounts(ZI)V
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 254
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 256
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f1000ed

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    new-instance p1, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_ACCOUNT_NEW:Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 258
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 259
    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 260
    iget-object v4, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x5

    invoke-virtual {v3, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 265
    :cond_0
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    .line 266
    new-instance v0, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0d003d

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;-><init>(Lcom/kdt/mcgui/mcAccountSpinner;Landroid/content/Context;I[Ljava/lang/String;)V

    .line 267
    invoke-virtual {v0, v2}, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;->setDropDownViewResource(I)V

    .line 268
    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/mcAccountSpinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    if-nez p2, :cond_1

    const/4 p2, -0x1

    .line 271
    :cond_1
    invoke-direct {p0, p2}, Lcom/kdt/mcgui/mcAccountSpinner;->pickAccount(I)V

    .line 272
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mSelectecAccount:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    if-eqz p1, :cond_2

    .line 273
    invoke-direct {p0, p1}, Lcom/kdt/mcgui/mcAccountSpinner;->performLogin(Lnet/kdt/pojavlaunch/value/MinecraftAccount;)V

    .line 276
    :cond_2
    invoke-direct {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->setNoAccountBehavior()V

    return-void
.end method

.method private removeAccount(I)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 199
    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_ACCOUNT_NEW:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".json"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 201
    :cond_1
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    const/4 p1, 0x0

    .line 203
    invoke-direct {p0, p1, p1}, Lcom/kdt/mcgui/mcAccountSpinner;->reloadAccounts(ZI)V

    return-void
.end method

.method private setImageFromSelectedAccount()V
    .locals 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 340
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mHeadDrawable:Landroid/graphics/drawable/BitmapDrawable;

    .line 342
    iget-object v1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mSelectecAccount:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    if-eqz v1, :cond_1

    .line 343
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getSelectedView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    const v2, 0x7f0a002d

    .line 345
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lfr/spse/extended_view/ExtendedTextView;

    .line 346
    iget-object v2, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mSelectecAccount:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->getSkinFace()Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 348
    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-direct {v4, v5, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v4, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mHeadDrawable:Landroid/graphics/drawable/BitmapDrawable;

    .line 349
    invoke-virtual {v1, v4, v3, v3, v3}, Lfr/spse/extended_view/ExtendedTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 351
    :cond_0
    invoke-virtual {v1, v3, v3, v3, v3}, Lfr/spse/extended_view/ExtendedTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 353
    :goto_0
    invoke-virtual {v1}, Lfr/spse/extended_view/ExtendedTextView;->postProcessDrawables()V

    :cond_1
    if-eqz v0, :cond_2

    .line 358
    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2
    return-void
.end method

.method private setNoAccountBehavior()V
    .locals 2

    .line 232
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    .line 234
    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/mcAccountSpinner;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void

    .line 239
    :cond_0
    new-instance v0, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lcom/kdt/mcgui/mcAccountSpinner;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method


# virtual methods
.method public getLoginState()I
    .locals 1

    .line 222
    iget v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginStep:I

    return v0
.end method

.method public getSelectedAccount()Lnet/kdt/pojavlaunch/value/MinecraftAccount;
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mSelectecAccount:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    return-object v0
.end method

.method public isAccountOnline()Z
    .locals 2

    .line 214
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mSelectecAccount:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->accessToken:Ljava/lang/String;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLoginDone()Z
    .locals 2

    .line 226
    iget v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginStep:I

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$new$0$com-kdt-mcgui-mcAccountSpinner(I)V
    .locals 6

    .line 84
    iput p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginStep:I

    .line 85
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarAnimator:Landroid/animation/ObjectAnimator;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz p1, :cond_0

    .line 86
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 87
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarAnimator:Landroid/animation/ObjectAnimator;

    iget v3, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarWidth:F

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x5

    iget v5, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginStep:I

    mul-int v4, v4, v5

    int-to-float v4, v4

    new-array v2, v2, [F

    aput v3, v2, v1

    aput v4, v2, v0

    invoke-virtual {p1, v2}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    goto :goto_0

    .line 89
    :cond_0
    iget p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarWidth:F

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x5

    iget v4, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginStep:I

    mul-int v3, v3, v4

    int-to-float v3, v3

    new-array v2, v2, [F

    aput p1, v2, v1

    aput v3, v2, v0

    const-string p1, "LoginBarWidth"

    invoke-static {p0, p1, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarAnimator:Landroid/animation/ObjectAnimator;

    .line 91
    :goto_0
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method synthetic lambda$new$1$com-kdt-mcgui-mcAccountSpinner(Lnet/kdt/pojavlaunch/value/MinecraftAccount;)V
    .locals 4

    .line 95
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1000ef

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 99
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 100
    iget-object v3, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 103
    :cond_1
    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mSelectecAccount:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    .line 104
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->invalidate()V

    .line 105
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-direct {p0, v2, p1}, Lcom/kdt/mcgui/mcAccountSpinner;->reloadAccounts(ZI)V

    return-void
.end method

.method synthetic lambda$new$2$com-kdt-mcgui-mcAccountSpinner(Ljava/lang/Throwable;)V
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x10000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 111
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 112
    instance-of v1, p1, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;

    if-eqz v1, :cond_1

    .line 113
    check-cast p1, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;

    .line 114
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_0

    const v1, 0x7f1000be

    .line 116
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;->toString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/Tools;->dialog(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 118
    :cond_0
    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;->toString(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 121
    :cond_1
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 123
    :goto_0
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->invalidate()V

    return-void
.end method

.method synthetic lambda$new$3$com-kdt-mcgui-mcAccountSpinner(Ljava/lang/String;Landroid/net/Uri;)Z
    .locals 3

    const/4 v0, 0x0

    return v0

    .line 128
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060047

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 129
    new-instance p1, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;

    const-string v0, "code"

    invoke-virtual {p2, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-direct {p1, v0, p2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;-><init>(ZLjava/lang/String;)V

    iget-object p2, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mProgressListener:Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;

    iget-object v1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mDoneListener:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

    iget-object v2, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mErrorListener:Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;

    invoke-virtual {p1, p2, v1, v2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->performLogin(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;)V

    return v0
.end method

.method synthetic lambda$new$4$com-kdt-mcgui-mcAccountSpinner(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 3

    .line 0
    const/4 p1, 0x1

    .line 136
    aget-object p1, p2, p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 137
    new-instance p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;-><init>()V

    .line 138
    aget-object p2, p2, v0

    iput-object p2, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    .line 140
    :try_start_0
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->save()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to save the account : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "McAccountSpinner"

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    :goto_0
    iget-object p2, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mDoneListener:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

    invoke-interface {p2, p1}, Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;->onLoginDone(Lnet/kdt/pojavlaunch/value/MinecraftAccount;)V

    :cond_0
    return v0
.end method

.method synthetic lambda$pickAccount$6$com-kdt-mcgui-mcAccountSpinner(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 315
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->removeCurrentAccount()V

    const/4 p1, -0x1

    .line 316
    invoke-direct {p0, p1}, Lcom/kdt/mcgui/mcAccountSpinner;->pickAccount(I)V

    const/4 p1, 0x0

    .line 317
    invoke-virtual {p0, p1}, Lcom/kdt/mcgui/mcAccountSpinner;->setSelection(I)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 187
    iget v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarWidth:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarWidth:F

    .line 189
    :cond_0
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float v6, v0, v1

    .line 190
    iget v5, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarWidth:F

    iget-object v7, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object v2, p1

    move v4, v6

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public final onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    if-nez p3, :cond_1

    .line 170
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mAccountList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x1

    if-le p1, p2, :cond_0

    .line 171
    const-string p1, "start_login_procedure"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void

    .line 176
    :cond_1
    invoke-direct {p0, p3}, Lcom/kdt/mcgui/mcAccountSpinner;->pickAccount(I)V

    .line 177
    iget-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mSelectecAccount:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    if-eqz p1, :cond_2

    .line 178
    invoke-direct {p0, p1}, Lcom/kdt/mcgui/mcAccountSpinner;->performLogin(Lnet/kdt/pojavlaunch/value/MinecraftAccount;)V

    :cond_2
    return-void
.end method

.method public final onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

.method public removeCurrentAccount()V
    .locals 1

    .line 194
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->getSelectedItemPosition()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/kdt/mcgui/mcAccountSpinner;->removeAccount(I)V

    return-void
.end method

.method public setLoginBarWidth(F)V
    .locals 0

    .line 208
    iput p1, p0, Lcom/kdt/mcgui/mcAccountSpinner;->mLoginBarWidth:F

    .line 209
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner;->invalidate()V

    return-void
.end method
