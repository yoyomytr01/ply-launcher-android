.class public final synthetic Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/fragments/SearchModFragment;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;Landroidx/appcompat/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda2;->f$0:Lnet/kdt/pojavlaunch/fragments/SearchModFragment;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda2;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda2;->f$0:Lnet/kdt/pojavlaunch/fragments/SearchModFragment;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda2;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0, v1, p1}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->lambda$displayFilterDialog$6$net-kdt-pojavlaunch-fragments-SearchModFragment(Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
