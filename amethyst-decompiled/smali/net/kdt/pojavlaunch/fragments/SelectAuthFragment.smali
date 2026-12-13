.class public Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment;
.super Landroidx/fragment/app/Fragment;
.source "SelectAuthFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "AUTH_SELECT_FRAGMENT"


# direct methods
.method public constructor <init>()V
    .locals 1

    const v0, 0x7f0d0038

    .line 20
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onViewCreated$0$net-kdt-pojavlaunch-fragments-SelectAuthFragment(Landroid/view/View;)V
    .locals 3

    .line 28
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class v0, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;

    const-string v1, "LOCAL_LOGIN_FRAGMENT"

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$1$net-kdt-pojavlaunch-fragments-SelectAuthFragment()V
    .locals 4

    .line 29
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;

    const-string v2, "LOCAL_LOGIN_FRAGMENT"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lnet/kdt/pojavlaunch/Tools;->swapFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$2$net-kdt-pojavlaunch-fragments-SelectAuthFragment(Landroid/view/View;)V
    .locals 1

    .line 29
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment;)V

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools;->hasNoOnlineProfileDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const p2, 0x7f0a006b

    .line 25
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setVisibility(I)V

    const v0, 0x7f0a006a

    .line 26
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 28
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 29
    new-instance p2, Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/fragments/SelectAuthFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
