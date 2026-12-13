.class public abstract Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;
.super Landroidx/fragment/app/Fragment;
.source "ModVersionListFragment.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/ExpandableListView$OnChildClickListener;
.implements Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroidx/fragment/app/Fragment;",
        "Ljava/lang/Runnable;",
        "Landroid/view/View$OnClickListener;",
        "Landroid/widget/ExpandableListView$OnChildClickListener;",
        "Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;"
    }
.end annotation


# instance fields
.field private mExpandableListView:Landroid/widget/ExpandableListView;

.field private final mExtraTag:Ljava/lang/String;

.field private mInflater:Landroid/view/LayoutInflater;

.field private mProgressBar:Landroid/widget/ProgressBar;

.field private mRetryView:Landroid/view/View;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0d0035

    .line 35
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_proxy"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExtraTag:Ljava/lang/String;

    return-void
.end method

.method private deleteTaskProxy()V
    .locals 1

    .line 156
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExtraTag:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->removeValue(Ljava/lang/String;)V

    return-void
.end method

.method private getTaskProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;
    .locals 1

    .line 160
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExtraTag:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    return-object v0
.end method

.method private setTaskProxyValue(Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)V
    .locals 1

    .line 153
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExtraTag:Ljava/lang/String;

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public abstract createAdapter(Ljava/lang/Object;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Landroid/view/LayoutInflater;",
            ")",
            "Landroid/widget/ExpandableListAdapter;"
        }
    .end annotation
.end method

.method public abstract createDownloadTask(Ljava/lang/Object;Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)Ljava/lang/Runnable;
.end method

.method public abstract getNoDataMsg()I
.end method

.method public abstract getTitleText()I
.end method

.method synthetic lambda$onDataNotAvailable$3$net-kdt-pojavlaunch-fragments-ModVersionListFragment()V
    .locals 3

    .line 131
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    .line 132
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->getTaskProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->detachListener()V

    .line 133
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->deleteTaskProxy()V

    .line 134
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExpandableListView:Landroid/widget/ExpandableListView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setEnabled(Z)V

    const v1, 0x7f1000be

    .line 136
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 137
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->getNoDataMsg()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 135
    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/Tools;->dialog(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$onDownloadError$4$net-kdt-pojavlaunch-fragments-ModVersionListFragment(Ljava/lang/Exception;)V
    .locals 3

    .line 144
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    .line 145
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->getTaskProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->detachListener()V

    .line 146
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->deleteTaskProxy()V

    .line 147
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExpandableListView:Landroid/widget/ExpandableListView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setEnabled(Z)V

    .line 148
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    return-void
.end method

.method synthetic lambda$onDownloadFinished$2$net-kdt-pojavlaunch-fragments-ModVersionListFragment(Ljava/io/File;)V
    .locals 3

    .line 118
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    .line 119
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->getTaskProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->detachListener()V

    .line 120
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->deleteTaskProxy()V

    .line 121
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExpandableListView:Landroid/widget/ExpandableListView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setEnabled(Z)V

    .line 123
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->popBackStackImmediate()Z

    .line 124
    invoke-virtual {p0, v0, p1}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->onDownloadFinished(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$run$0$net-kdt-pojavlaunch-fragments-ModVersionListFragment(Ljava/lang/Object;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_0

    .line 75
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExpandableListView:Landroid/widget/ExpandableListView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mInflater:Landroid/view/LayoutInflater;

    invoke-virtual {p0, p1, v1}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->createAdapter(Ljava/lang/Object;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    goto :goto_0

    .line 77
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mRetryView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 79
    :goto_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mProgressBar:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$run$1$net-kdt-pojavlaunch-fragments-ModVersionListFragment(Ljava/io/IOException;)V
    .locals 1

    .line 83
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 84
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 85
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mRetryView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 86
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mProgressBar:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public abstract loadVersionList()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 41
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    .line 42
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 0

    .line 101
    invoke-static {}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->hasOngoingTasks()Z

    move-result p2

    const/4 p5, 0x1

    if-eqz p2, :cond_0

    .line 102
    invoke-virtual {p1}, Landroid/widget/ExpandableListView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f1001e9

    invoke-static {p1, p2, p5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return p5

    .line 105
    :cond_0
    invoke-virtual {p1}, Landroid/widget/ExpandableListView;->getExpandableListAdapter()Landroid/widget/ExpandableListAdapter;

    move-result-object p1

    invoke-interface {p1, p3, p4}, Landroid/widget/ExpandableListAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    .line 106
    new-instance p2, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    invoke-direct {p2}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;-><init>()V

    .line 107
    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->createDownloadTask(Ljava/lang/Object;Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)Ljava/lang/Runnable;

    move-result-object p1

    .line 108
    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->setTaskProxyValue(Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)V

    .line 109
    invoke-virtual {p2, p0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->attachListener(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;)V

    .line 110
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExpandableListView:Landroid/widget/ExpandableListView;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setEnabled(Z)V

    .line 111
    new-instance p2, Ljava/lang/Thread;

    invoke-direct {p2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return p5
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 94
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mRetryView:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 95
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mProgressBar:Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 96
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onDataNotAvailable()V
    .locals 1

    .line 130
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDownloadError(Ljava/lang/Exception;)V
    .locals 1

    .line 143
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;Ljava/lang/Exception;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public abstract onDownloadFinished(Landroid/content/Context;Ljava/io/File;)V
.end method

.method public onDownloadFinished(Ljava/io/File;)V
    .locals 1

    .line 117
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;Ljava/io/File;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 64
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->getTaskProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->detachListener()V

    .line 66
    :cond_0
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 47
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f0a021d

    .line 48
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->getTitleText()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(I)V

    const p2, 0x7f0a016d

    .line 49
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mProgressBar:Landroid/widget/ProgressBar;

    const p2, 0x7f0a016c

    .line 50
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ExpandableListView;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExpandableListView:Landroid/widget/ExpandableListView;

    .line 51
    invoke-virtual {p2, p0}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    const p2, 0x7f0a016e

    .line 52
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mRetryView:Landroid/view/View;

    const p2, 0x7f0a010a

    .line 53
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->getTaskProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 56
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->mExpandableListView:Landroid/widget/ExpandableListView;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/ExpandableListView;->setEnabled(Z)V

    .line 57
    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->attachListener(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;)V

    .line 59
    :cond_0
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public run()V
    .locals 2

    .line 72
    :try_start_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->loadVersionList()Ljava/lang/Object;

    move-result-object v0

    .line 73
    new-instance v1, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;Ljava/lang/Object;)V

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 82
    new-instance v1, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;Ljava/io/IOException;)V

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method
