.class public final synthetic Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog$$ExternalSyntheticLambda2;->f$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog$$ExternalSyntheticLambda2;->f$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;->lambda$prepare$2(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;Landroid/content/DialogInterface;)V

    return-void
.end method
