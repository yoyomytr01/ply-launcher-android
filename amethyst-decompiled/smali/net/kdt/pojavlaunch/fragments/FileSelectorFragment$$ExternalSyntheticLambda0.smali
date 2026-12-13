.class public final synthetic Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    invoke-virtual {v0, v1, p1, p2}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->lambda$onViewCreated$1$net-kdt-pojavlaunch-fragments-FileSelectorFragment(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method
