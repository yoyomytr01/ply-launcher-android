.class public final synthetic Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;Landroid/widget/EditText;ILandroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    iput p3, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;->f$3:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    iget v2, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference$$ExternalSyntheticLambda0;->f$3:Landroid/content/Context;

    move-object v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lnet/kdt/pojavlaunch/prefs/MathQuestionPreference;->lambda$onClick$0$net-kdt-pojavlaunch-prefs-MathQuestionPreference(Landroid/widget/EditText;ILandroid/content/Context;Landroid/content/DialogInterface;I)V

    return-void
.end method
