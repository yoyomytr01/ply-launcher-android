.class public final synthetic Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;

.field public final synthetic f$1:Landroid/widget/ImageButton;

.field public final synthetic f$2:Lfr/spse/gamepad_remapper/RemapperView;

.field public final synthetic f$3:Landroid/widget/Button;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;Landroid/widget/ImageButton;Lfr/spse/gamepad_remapper/RemapperView;Landroid/widget/Button;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;->f$0:Landroid/app/AlertDialog;

    iput-object p2, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;->f$1:Landroid/widget/ImageButton;

    iput-object p3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;->f$2:Lfr/spse/gamepad_remapper/RemapperView;

    iput-object p4, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;->f$3:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;->f$0:Landroid/app/AlertDialog;

    iget-object v1, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;->f$1:Landroid/widget/ImageButton;

    iget-object v2, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;->f$2:Lfr/spse/gamepad_remapper/RemapperView;

    iget-object v3, p0, Lfr/spse/gamepad_remapper/RemapperView$Builder$$ExternalSyntheticLambda0;->f$3:Landroid/widget/Button;

    invoke-static {v0, v1, v2, v3, p1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->lambda$build$2(Landroid/app/AlertDialog;Landroid/widget/ImageButton;Lfr/spse/gamepad_remapper/RemapperView;Landroid/widget/Button;Landroid/content/DialogInterface;)V

    return-void
.end method
