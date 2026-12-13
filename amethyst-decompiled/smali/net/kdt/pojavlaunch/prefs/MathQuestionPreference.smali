.class public Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;
.super Landroidx/preference/SwitchPreferenceCompat;
.source "MathQuestionPreference.java"


# static fields
.field private static final units:[Ljava/lang/String;


# instance fields
.field private mathDialog:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 51
    const-string v9, "nine"

    const-string v10, "ten"

    const-string/jumbo v0, "zero"

    const-string v1, "one"

    const-string/jumbo v2, "two"

    const-string/jumbo v3, "three"

    const-string v4, "four"

    const-string v5, "five"

    const-string v6, "six"

    const-string v7, "seven"

    const-string v8, "eight"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->units:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 31
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Application;

    new-instance p2, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$1;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$1;-><init>(Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;)V

    .line 32
    invoke-virtual {p1, p2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;)Landroidx/appcompat/app/AlertDialog;
    .locals 0

    .line 27
    iget-object p0, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->mathDialog:Landroidx/appcompat/app/AlertDialog;

    return-object p0
.end method

.method private static intToWord(I)Ljava/lang/String;
    .locals 2

    if-ltz p0, :cond_0

    .line 58
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->units:[Ljava/lang/String;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    .line 59
    aget-object p0, v0, p0

    return-object p0

    .line 61
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "This function only works for numbers 0 to 10"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method synthetic lambda$onClick$0$net-kdt-pojavlaunch-prefs-MathQuestionPreference(Landroid/widget/EditText;ILandroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 88
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-ne p1, p2, :cond_0

    .line 90
    invoke-super {p0}, Landroidx/preference/SwitchPreferenceCompat;->onClick()V

    goto :goto_0

    .line 92
    :cond_0
    const-string p1, "Wrong!"

    const-string p2, "You failed the math test!"

    invoke-static {p3, p1, p2}, Lnet/kdt/pojavlaunch/Tools;->dialog(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 95
    :catch_0
    const-string p1, "Please enter a number."

    const/4 p2, 0x0

    invoke-static {p3, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method protected onClick()V
    .locals 14

    .line 67
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 68
    invoke-super {p0}, Landroidx/preference/SwitchPreferenceCompat;->onClick()V

    return-void

    .line 72
    :cond_0
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/16 v1, 0xa

    .line 73
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 74
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    add-int/2addr v4, v3

    .line 75
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    add-int/2addr v5, v3

    .line 76
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/2addr v0, v3

    mul-int v1, v2, v4

    add-int/2addr v1, v5

    sub-int/2addr v1, v0

    .line 78
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->getContext()Landroid/content/Context;

    move-result-object v13

    .line 79
    new-instance v6, Landroid/widget/EditText;

    invoke-direct {v6, v13}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x1002

    .line 80
    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setInputType(I)V

    .line 82
    new-instance v7, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v7, v13}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v8, 0x7f1001df

    .line 83
    invoke-virtual {v7, v8}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v7

    .line 84
    invoke-static {v2}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->intToWord(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->intToWord(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->intToWord(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->intToWord(I)Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v2, v8, v9

    aput-object v4, v8, v3

    const/4 v2, 0x2

    aput-object v5, v8, v2

    const/4 v2, 0x3

    aput-object v0, v8, v2

    const v0, 0x7f1001de

    invoke-virtual {v13, v0, v8}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 85
    invoke-virtual {v0, v6}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v2, 0x104000a

    .line 86
    invoke-virtual {v13, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    new-instance v3, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v6, v1, v13}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;Landroid/widget/EditText;ILandroid/content/Context;)V

    invoke-virtual {v0, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    .line 98
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 99
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->mathDialog:Landroidx/appcompat/app/AlertDialog;

    const/4 v1, -0x1

    .line 101
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v12

    .line 102
    invoke-virtual {v12, v9}, Landroid/widget/Button;->setEnabled(Z)V

    .line 104
    new-instance v0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;

    const/16 v1, 0x2d

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long v8, v1, v3

    const-wide/16 v10, 0x3e8

    move-object v6, v0

    move-object v7, p0

    invoke-direct/range {v6 .. v13}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;-><init>(Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;JJLandroid/widget/Button;Landroid/content/Context;)V

    .line 116
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;->start()Landroid/os/CountDownTimer;

    return-void
.end method
