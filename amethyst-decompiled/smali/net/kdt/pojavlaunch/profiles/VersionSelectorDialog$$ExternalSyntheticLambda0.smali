.class public final synthetic Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/profiles/VersionSelectorListener;

.field public final synthetic f$2:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;Lnet/kdt/pojavlaunch/profiles/VersionSelectorListener;Landroidx/appcompat/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog$$ExternalSyntheticLambda0;->f$1:Lnet/kdt/pojavlaunch/profiles/VersionSelectorListener;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog$$ExternalSyntheticLambda0;->f$2:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 9

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog$$ExternalSyntheticLambda0;->f$1:Lnet/kdt/pojavlaunch/profiles/VersionSelectorListener;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog$$ExternalSyntheticLambda0;->f$2:Landroidx/appcompat/app/AlertDialog;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move-wide v7, p5

    invoke-static/range {v0 .. v8}, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog;->lambda$open$0(Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;Lnet/kdt/pojavlaunch/profiles/VersionSelectorListener;Landroidx/appcompat/app/AlertDialog;Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z

    move-result p1

    return p1
.end method
