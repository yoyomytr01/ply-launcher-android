.class public Lcom/kdt/pickafile/FileListView;
.super Landroid/widget/LinearLayout;
.source "FileListView.java"


# instance fields
.field private context:Landroid/content/Context;

.field private dialogTitleListener:Lcom/kdt/pickafile/DialogTitleListener;

.field private fileSelectedListener:Lcom/kdt/pickafile/FileSelectedListener;

.field private final fileSuffixes:[Ljava/lang/String;

.field private fullPath:Ljava/io/File;

.field private lockPath:Ljava/io/File;

.field private mainLv:Landroid/widget/ListView;

.field private showFiles:Z

.field private showFolders:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1, v0}, Lcom/kdt/pickafile/FileListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 51
    new-array v0, v0, [Ljava/lang/String;

    invoke-direct {p0, p1, p2, v0}, Lcom/kdt/pickafile/FileListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;[Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I[Ljava/lang/String;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 24
    new-instance p2, Ljava/io/File;

    const-string p3, "/"

    invoke-direct {p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/kdt/pickafile/FileListView;->lockPath:Ljava/io/File;

    const/4 p2, 0x1

    .line 28
    iput-boolean p2, p0, Lcom/kdt/pickafile/FileListView;->showFiles:Z

    .line 29
    iput-boolean p2, p0, Lcom/kdt/pickafile/FileListView;->showFolders:Z

    .line 60
    iput-object p4, p0, Lcom/kdt/pickafile/FileListView;->fileSuffixes:[Ljava/lang/String;

    .line 61
    invoke-virtual {p0, p1}, Lcom/kdt/pickafile/FileListView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;[Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/kdt/pickafile/FileListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I[Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroidx/appcompat/app/AlertDialog;)V
    .locals 3

    .line 32
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v1}, Lcom/kdt/pickafile/FileListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;[Ljava/lang/String;)V

    .line 33
    invoke-direct {p0, p1}, Lcom/kdt/pickafile/FileListView;->dialogToTitleListener(Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

.method public constructor <init>(Landroidx/appcompat/app/AlertDialog;Ljava/lang/String;)V
    .locals 2

    .line 37
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, v0, v1, p2}, Lcom/kdt/pickafile/FileListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;[Ljava/lang/String;)V

    .line 38
    invoke-direct {p0, p1}, Lcom/kdt/pickafile/FileListView;->dialogToTitleListener(Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

.method public constructor <init>(Landroidx/appcompat/app/AlertDialog;[Ljava/lang/String;)V
    .locals 2

    .line 42
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p2}, Lcom/kdt/pickafile/FileListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;[Ljava/lang/String;)V

    .line 43
    invoke-direct {p0, p1}, Lcom/kdt/pickafile/FileListView;->dialogToTitleListener(Landroidx/appcompat/app/AlertDialog;)V

    return-void
.end method

.method private dialogToTitleListener(Landroidx/appcompat/app/AlertDialog;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 65
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda0;-><init>(Landroidx/appcompat/app/AlertDialog;)V

    iput-object v0, p0, Lcom/kdt/pickafile/FileListView;->dialogTitleListener:Lcom/kdt/pickafile/DialogTitleListener;

    :cond_0
    return-void
.end method


# virtual methods
.method public getFullPath()Ljava/io/File;
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/kdt/pickafile/FileListView;->fullPath:Ljava/io/File;

    return-object v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 3

    .line 70
    iput-object p1, p0, Lcom/kdt/pickafile/FileListView;->context:Landroid/content/Context;

    .line 72
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x1

    .line 74
    invoke-virtual {p0, v1}, Lcom/kdt/pickafile/FileListView;->setOrientation(I)V

    .line 76
    new-instance v1, Landroid/widget/ListView;

    invoke-direct {v1, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/kdt/pickafile/FileListView;->mainLv:Landroid/widget/ListView;

    .line 78
    new-instance p1, Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda1;-><init>(Lcom/kdt/pickafile/FileListView;)V

    invoke-virtual {v1, p1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 88
    iget-object p1, p0, Lcom/kdt/pickafile/FileListView;->mainLv:Landroid/widget/ListView;

    new-instance v1, Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/kdt/pickafile/FileListView$$ExternalSyntheticLambda2;-><init>(Lcom/kdt/pickafile/FileListView;)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 97
    iget-object p1, p0, Lcom/kdt/pickafile/FileListView;->mainLv:Landroid/widget/ListView;

    invoke-virtual {p0, p1, v0}, Lcom/kdt/pickafile/FileListView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/kdt/pickafile/FileListView;->listFileAt(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method synthetic lambda$init$0$com-kdt-pickafile-FileListView(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 80
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-nez p3, :cond_0

    .line 81
    iget-object p1, p0, Lcom/kdt/pickafile/FileListView;->lockPath:Ljava/io/File;

    iget-object p3, p0, Lcom/kdt/pickafile/FileListView;->fullPath:Ljava/io/File;

    invoke-virtual {p1, p3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 82
    invoke-virtual {p0}, Lcom/kdt/pickafile/FileListView;->parentDir()V

    goto :goto_0

    .line 84
    :cond_0
    invoke-virtual {p0, p2}, Lcom/kdt/pickafile/FileListView;->listFileAt(Ljava/io/File;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$init$1$com-kdt-pickafile-FileListView(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0

    .line 90
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 91
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 92
    iget-object p1, p0, Lcom/kdt/pickafile/FileListView;->fileSelectedListener:Lcom/kdt/pickafile/FileSelectedListener;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/kdt/pickafile/FileSelectedListener;->onFileLongClick(Ljava/io/File;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public listFileAt(Ljava/io/File;)V
    .locals 13

    .line 113
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 114
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 115
    iput-object p1, p0, Lcom/kdt/pickafile/FileListView;->fullPath:Ljava/io/File;

    .line 117
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 118
    new-instance v2, Lcom/ipaulpro/afilechooser/FileListAdapter;

    iget-object v3, p0, Lcom/kdt/pickafile/FileListView;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/ipaulpro/afilechooser/FileListAdapter;-><init>(Landroid/content/Context;)V

    .line 119
    iget-object v3, p0, Lcom/kdt/pickafile/FileListView;->lockPath:Ljava/io/File;

    invoke-virtual {p1, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 120
    new-instance v3, Ljava/io/File;

    const-string v4, ".."

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/ipaulpro/afilechooser/FileListAdapter;->add(Ljava/io/File;)V

    :cond_0
    if-eqz v0, :cond_6

    .line 123
    array-length v3, v0

    if-eqz v3, :cond_6

    .line 124
    new-instance v3, Lcom/kdt/pickafile/SortFileName;

    invoke-direct {v3}, Lcom/kdt/pickafile/SortFileName;-><init>()V

    invoke-static {v0, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 126
    array-length v3, v0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_6

    aget-object v5, v0, v4

    .line 127
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "."

    if-eqz v6, :cond_2

    .line 128
    :try_start_1
    iget-boolean v6, p0, Lcom/kdt/pickafile/FileListView;->showFolders:Z

    if-eqz v6, :cond_5

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".minecraft"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 129
    :cond_1
    invoke-virtual {v2, v5}, Lcom/ipaulpro/afilechooser/FileListAdapter;->add(Ljava/io/File;)V

    goto :goto_2

    .line 133
    :cond_2
    iget-boolean v6, p0, Lcom/kdt/pickafile/FileListView;->showFiles:Z

    if-eqz v6, :cond_5

    .line 134
    iget-object v6, p0, Lcom/kdt/pickafile/FileListView;->fileSuffixes:[Ljava/lang/String;

    array-length v8, v6

    if-lez v8, :cond_4

    .line 135
    array-length v8, v6

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_5

    aget-object v10, v6, v9

    .line 136
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 137
    invoke-virtual {v2, v5}, Lcom/ipaulpro/afilechooser/FileListAdapter;->add(Ljava/io/File;)V

    goto :goto_2

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 142
    :cond_4
    invoke-virtual {v2, v5}, Lcom/ipaulpro/afilechooser/FileListAdapter;->add(Ljava/io/File;)V

    :cond_5
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 147
    :cond_6
    iget-object v0, p0, Lcom/kdt/pickafile/FileListView;->mainLv:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 148
    iget-object v0, p0, Lcom/kdt/pickafile/FileListView;->dialogTitleListener:Lcom/kdt/pickafile/DialogTitleListener;

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/kdt/pickafile/DialogTitleListener;->onChangeDialogTitle(Ljava/lang/String;)V

    goto :goto_3

    .line 150
    :cond_7
    iget-object v0, p0, Lcom/kdt/pickafile/FileListView;->fileSelectedListener:Lcom/kdt/pickafile/FileSelectedListener;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/kdt/pickafile/FileSelectedListener;->onFileSelected(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_3

    .line 153
    :cond_8
    iget-object p1, p0, Lcom/kdt/pickafile/FileListView;->context:Landroid/content/Context;

    const-string v0, "This folder (or file) doesn\'t exist"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 154
    invoke-virtual {p0}, Lcom/kdt/pickafile/FileListView;->refreshPath()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    .line 157
    iget-object v0, p0, Lcom/kdt/pickafile/FileListView;->context:Landroid/content/Context;

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    :cond_9
    :goto_3
    return-void
.end method

.method public lockPathAt(Ljava/io/File;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/kdt/pickafile/FileListView;->lockPath:Ljava/io/File;

    .line 177
    invoke-virtual {p0, p1}, Lcom/kdt/pickafile/FileListView;->listFileAt(Ljava/io/File;)V

    return-void
.end method

.method public parentDir()V
    .locals 2

    .line 170
    iget-object v0, p0, Lcom/kdt/pickafile/FileListView;->fullPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 171
    iget-object v0, p0, Lcom/kdt/pickafile/FileListView;->fullPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kdt/pickafile/FileListView;->listFileAt(Ljava/io/File;)V

    :cond_0
    return-void
.end method

.method public refreshPath()V
    .locals 1

    .line 166
    invoke-virtual {p0}, Lcom/kdt/pickafile/FileListView;->getFullPath()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/kdt/pickafile/FileListView;->listFileAt(Ljava/io/File;)V

    return-void
.end method

.method public setDialogTitleListener(Lcom/kdt/pickafile/DialogTitleListener;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/kdt/pickafile/FileListView;->dialogTitleListener:Lcom/kdt/pickafile/DialogTitleListener;

    return-void
.end method

.method public setFileSelectedListener(Lcom/kdt/pickafile/FileSelectedListener;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/kdt/pickafile/FileListView;->fileSelectedListener:Lcom/kdt/pickafile/FileSelectedListener;

    return-void
.end method

.method public setShowFiles(Z)V
    .locals 0

    .line 181
    iput-boolean p1, p0, Lcom/kdt/pickafile/FileListView;->showFiles:Z

    return-void
.end method

.method public setShowFolders(Z)V
    .locals 0

    .line 185
    iput-boolean p1, p0, Lcom/kdt/pickafile/FileListView;->showFolders:Z

    return-void
.end method
