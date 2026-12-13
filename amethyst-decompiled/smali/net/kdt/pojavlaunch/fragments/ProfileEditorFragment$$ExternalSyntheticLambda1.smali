.class public final synthetic Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/profiles/VersionSelectorListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda1;->f$0:Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;

    return-void
.end method


# virtual methods
.method public final onVersionSelected(Ljava/lang/String;Z)V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment$$ExternalSyntheticLambda1;->f$0:Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;

    invoke-virtual {v0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/ProfileEditorFragment;->lambda$getVersionSelectListener$5$net-kdt-pojavlaunch-fragments-ProfileEditorFragment(Ljava/lang/String;Z)V

    return-void
.end method
