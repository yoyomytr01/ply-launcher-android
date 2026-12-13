.class public final synthetic Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/kdt/pickafile/FileListView;


# direct methods
.method public synthetic constructor <init>(Lcom/kdt/pickafile/FileListView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda2;->f$0:Lcom/kdt/pickafile/FileListView;

    return-void
.end method


# virtual methods
.method public final onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda2;->f$0:Lcom/kdt/pickafile/FileListView;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/kdt/pickafile/FileListView;->lambda$init$1$com-kdt-pickafile-FileListView(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z

    move-result p1

    return p1
.end method
