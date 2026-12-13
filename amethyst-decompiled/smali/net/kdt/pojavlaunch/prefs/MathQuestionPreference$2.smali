.class Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;
.super Landroid/os/CountDownTimer;
.source "MathQuestionPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->onClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$positiveButton:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;JJLandroid/widget/Button;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 104
    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;->this$0:Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;

    iput-object p6, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;->val$positiveButton:Landroid/widget/Button;

    iput-object p7, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;->val$ctx:Landroid/content/Context;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 113
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;->val$positiveButton:Landroid/widget/Button;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;->val$ctx:Landroid/content/Context;

    const v2, 0x104000a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 114
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;->val$positiveButton:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method public onTick(J)V
    .locals 4

    const-wide/16 v0, 0x3e8

    .line 107
    div-long/2addr p1, v0

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    .line 108
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;->val$positiveButton:Landroid/widget/Button;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$2;->val$ctx:Landroid/content/Context;

    const v3, 0x104000a

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, p2, v3

    const/4 v2, 0x1

    aput-object p1, p2, v2

    const-string p1, "%s(%d)"

    invoke-static {v1, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
