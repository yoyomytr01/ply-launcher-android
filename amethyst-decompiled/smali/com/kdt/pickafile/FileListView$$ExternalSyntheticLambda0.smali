.class public final synthetic Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/kdt/pickafile/DialogTitleListener;


# instance fields
.field public final synthetic f$0:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda0;->f$0:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onChangeDialogTitle(Ljava/lang/String;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda0;->f$0:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method
