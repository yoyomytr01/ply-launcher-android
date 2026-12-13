.class public Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;
.super Landroidx/fragment/app/Fragment;
.source "FileSelectorFragment.java"


# static fields
.field public static final BUNDLE_ROOT_PATH:Ljava/lang/String; = "root_path"

.field public static final BUNDLE_SELECT_FILE:Ljava/lang/String; = "select_file"

.field public static final BUNDLE_SELECT_FOLDER:Ljava/lang/String; = "select_folder"

.field public static final BUNDLE_SHOW_FILE:Ljava/lang/String; = "show_file"

.field public static final BUNDLE_SHOW_FOLDER:Ljava/lang/String; = "show_folder"

.field public static final TAG:Ljava/lang/String; = "FileSelectorFragment"


# instance fields
.field private mCreateFolderButton:Landroid/widget/Button;

.field private mFileListView:Lcom/kdt/pickafile/FileListView;

.field private mFilePathView:Landroid/widget/TextView;

.field private mRootPath:Ljava/lang/String;

.field private mSelectFolder:Z

.field private mSelectFolderButton:Landroid/widget/Button;

.field private mShowFiles:Z

.field private mShowFolders:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    const v0, 0x7f0d0030

    .line 46
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mSelectFolder:Z

    .line 38
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mShowFiles:Z

    .line 39
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mShowFolders:Z

    .line 40
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 41
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    goto :goto_0

    .line 42
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mRootPath:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->removeLockPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private bindViews(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f0a0107

    .line 107
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mSelectFolderButton:Landroid/widget/Button;

    const v0, 0x7f0a0105

    .line 108
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mCreateFolderButton:Landroid/widget/Button;

    const v0, 0x7f0a0104

    .line 109
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/kdt/pickafile/FileListView;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    const v0, 0x7f0a0106

    .line 110
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFilePathView:Landroid/widget/TextView;

    return-void
.end method

.method private parseBundle()V
    .locals 3

    .line 98
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 100
    :cond_0
    const-string v1, "select_folder"

    iget-boolean v2, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mSelectFolder:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mSelectFolder:Z

    .line 101
    const-string v1, "show_file"

    iget-boolean v2, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mShowFiles:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mShowFiles:Z

    .line 102
    const-string v1, "show_folder"

    iget-boolean v2, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mShowFolders:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mShowFolders:Z

    .line 103
    const-string v1, "root_path"

    iget-object v2, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mRootPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mRootPath:Ljava/lang/String;

    return-void
.end method

.method private removeLockPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 94
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mRootPath:Ljava/lang/String;

    const-string v1, "."

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method synthetic lambda$onViewCreated$0$net-kdt-pojavlaunch-fragments-FileSelectorFragment(Ljava/lang/String;)V
    .locals 1

    .line 59
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFilePathView:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->removeLockPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$onViewCreated$1$net-kdt-pojavlaunch-fragments-FileSelectorFragment(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 69
    new-instance p2, Ljava/io/File;

    iget-object p3, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    invoke-virtual {p3}, Lcom/kdt/pickafile/FileListView;->getFullPath()Ljava/io/File;

    move-result-object p3

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, p3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 70
    invoke-virtual {p2}, Ljava/io/File;->mkdir()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 72
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    new-instance p3, Ljava/io/File;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    invoke-virtual {v0}, Lcom/kdt/pickafile/FileListView;->getFullPath()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lcom/kdt/pickafile/FileListView;->listFileAt(Ljava/io/File;)V

    goto :goto_0

    .line 74
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    invoke-virtual {p1}, Lcom/kdt/pickafile/FileListView;->refreshPath()V

    :goto_0
    return-void
.end method

.method synthetic lambda$onViewCreated$2$net-kdt-pojavlaunch-fragments-FileSelectorFragment(Landroid/view/View;)V
    .locals 3

    .line 63
    new-instance p1, Landroid/widget/EditText;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 64
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1000af

    .line 65
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 66
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 67
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;Landroid/widget/EditText;)V

    const p1, 0x7f1000ae

    .line 68
    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 76
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$onViewCreated$3$net-kdt-pojavlaunch-fragments-FileSelectorFragment(Landroid/view/View;)V
    .locals 1

    .line 80
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    invoke-virtual {p1}, Lcom/kdt/pickafile/FileListView;->getFullPath()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->removeLockPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "file_selector"

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 81
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->removeCurrentFragment(Landroidx/fragment/app/FragmentActivity;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 51
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->bindViews(Landroid/view/View;)V

    .line 52
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->parseBundle()V

    .line 53
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mSelectFolder:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mSelectFolderButton:Landroid/widget/Button;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 54
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mSelectFolderButton:Landroid/widget/Button;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    .line 56
    :goto_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    iget-boolean p2, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mShowFiles:Z

    invoke-virtual {p1, p2}, Lcom/kdt/pickafile/FileListView;->setShowFiles(Z)V

    .line 57
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    iget-boolean p2, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mShowFolders:Z

    invoke-virtual {p1, p2}, Lcom/kdt/pickafile/FileListView;->setShowFolders(Z)V

    .line 58
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    new-instance p2, Ljava/io/File;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mRootPath:Ljava/lang/String;

    invoke-direct {p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/kdt/pickafile/FileListView;->lockPathAt(Ljava/io/File;)V

    .line 59
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    new-instance p2, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;)V

    invoke-virtual {p1, p2}, Lcom/kdt/pickafile/FileListView;->setDialogTitleListener(Lcom/kdt/pickafile/DialogTitleListener;)V

    .line 60
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    invoke-virtual {p1}, Lcom/kdt/pickafile/FileListView;->refreshPath()V

    .line 62
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mCreateFolderButton:Landroid/widget/Button;

    new-instance p2, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mSelectFolderButton:Landroid/widget/Button;

    new-instance p2, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 84
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;->mFileListView:Lcom/kdt/pickafile/FileListView;

    new-instance p2, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$1;

    invoke-direct {p2, p0}, Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment$1;-><init>(Lnet/kdt/pojavlaunch/fragments/FileSelectorFragment;)V

    invoke-virtual {p1, p2}, Lcom/kdt/pickafile/FileListView;->setFileSelectedListener(Lcom/kdt/pickafile/FileSelectedListener;)V

    return-void
.end method
