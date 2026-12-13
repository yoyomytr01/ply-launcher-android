.class public final synthetic Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/profiles/VersionSelectorListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda6;->f$0:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onVersionSelected(Ljava/lang/String;Z)V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$$ExternalSyntheticLambda6;->f$0:Landroid/widget/TextView;

    invoke-static {v0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->lambda$displayFilterDialog$3(Landroid/widget/TextView;Ljava/lang/String;Z)V

    return-void
.end method
