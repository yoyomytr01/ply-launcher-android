.class public abstract Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;
.super Landroidx/fragment/app/Fragment;
.source "FabriclikeInstallFragment.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;,
        Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoaderVersionSelectedListener;,
        Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;,
        Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadGameVersionsTask;
    }
.end annotation


# instance fields
.field private final mExtraTag:Ljava/lang/String;

.field private final mFabriclikeUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

.field private mGameVersionArray:[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

.field private mGameVersionFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private mGameVersionSpinner:Landroid/widget/Spinner;

.field private mLoaderVersionArray:[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

.field private mLoaderVersionFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private mLoaderVersionSpinner:Landroid/widget/Spinner;

.field private mOnlyStableCheckbox:Landroid/widget/CheckBox;

.field private mProgressBar:Landroid/widget/ProgressBar;

.field private mRetryView:Landroid/view/View;

.field private mSelectedGameVersion:Ljava/lang/String;

.field private mSelectedLoaderVersion:Ljava/lang/String;

.field private mStartButton:Landroid/widget/Button;


# direct methods
.method public static synthetic $r8$lambda$LbwVKuyHLCnu-vr08k30Ed0Z8rQ(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->onClickRetry(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$c9uxDt8K5GK1wr7UHNPNmiHC5hk(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->onClickStart(Landroid/view/View;)V

    return-void
.end method

.method protected constructor <init>(Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;Ljava/lang/String;)V
    .locals 1

    const v0, 0x7f0d002f

    .line 54
    invoke-direct {p0, v0}, Landroidx/fragment/app/Fragment;-><init>(I)V

    .line 55
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mFabriclikeUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    .line 56
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "_proxy"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mExtraTag:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$002(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 38
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mSelectedLoaderVersion:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mSelectedGameVersion:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->updateLoaderVersions()V

    return-void
.end method

.method static synthetic access$102(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 38
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mSelectedGameVersion:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    .locals 0

    .line 38
    iget-object p0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mGameVersionArray:[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    return-object p0
.end method

.method static synthetic access$1102(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    .locals 0

    .line 38
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mGameVersionArray:[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    return-object p1
.end method

.method static synthetic access$1200(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->updateGameSpinner()V

    return-void
.end method

.method static synthetic access$200(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Landroid/widget/Button;
    .locals 0

    .line 38
    iget-object p0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mStartButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$300(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    .locals 0

    .line 38
    iget-object p0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mLoaderVersionArray:[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    return-object p0
.end method

.method static synthetic access$302(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;
    .locals 0

    .line 38
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mLoaderVersionArray:[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    return-object p1
.end method

.method static synthetic access$400(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;
    .locals 0

    .line 38
    iget-object p0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mFabriclikeUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    return-object p0
.end method

.method static synthetic access$500(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/util/concurrent/Future;Ljava/lang/Exception;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->onException(Ljava/util/concurrent/Future;Ljava/lang/Exception;)V

    return-void
.end method

.method static synthetic access$600(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->stopLoading()V

    return-void
.end method

.method static synthetic access$700(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->updateLoaderSpinner()V

    return-void
.end method

.method static synthetic access$800(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Ljava/util/concurrent/Future;
    .locals 0

    .line 38
    iget-object p0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mLoaderVersionFuture:Ljava/util/concurrent/Future;

    return-object p0
.end method

.method static synthetic access$900(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/util/concurrent/Future;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->cancelFutureChecked(Ljava/util/concurrent/Future;)V

    return-void
.end method

.method private cancelFutureChecked(Ljava/util/concurrent/Future;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "*>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 166
    invoke-interface {p1}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_0
    return-void
.end method

.method private createAdapter([Lnet/kdt/pojavlaunch/modloaders/FabricVersion;Z)Landroid/widget/ArrayAdapter;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lnet/kdt/pojavlaunch/modloaders/FabricVersion;",
            "Z)",
            "Landroid/widget/ArrayAdapter<",
            "Lnet/kdt/pojavlaunch/modloaders/FabricVersion;",
            ">;"
        }
    .end annotation

    .line 180
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 181
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    if-eqz p2, :cond_0

    .line 182
    iget-boolean v4, v3, Lnet/kdt/pojavlaunch/modloaders/FabricVersion;->stable:Z

    if-eqz v4, :cond_1

    :cond_0
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 184
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->trimToSize()V

    .line 185
    new-instance p1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->requireContext()Landroid/content/Context;

    move-result-object p2

    const v1, 0x1090009

    invoke-direct {p1, p2, v1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-object p1
.end method

.method private getListenerProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;
    .locals 1

    .line 297
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mExtraTag:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    return-object v0
.end method

.method private onClickRetry(Landroid/view/View;)V
    .locals 1

    .line 113
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mStartButton:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 114
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mRetryView:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 115
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mLoaderVersionSpinner:Landroid/widget/Spinner;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 116
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mGameVersionArray:[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    if-nez p1, :cond_0

    .line 117
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mGameVersionSpinner:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 118
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->updateGameVersions()V

    return-void

    .line 121
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->updateLoaderVersions()V

    return-void
.end method

.method private onClickStart(Landroid/view/View;)V
    .locals 7

    .line 99
    invoke-static {}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->hasOngoingTasks()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1001e9

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 103
    :cond_0
    new-instance p1, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;-><init>()V

    .line 104
    new-instance v6, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mFabriclikeUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mSelectedGameVersion:Ljava/lang/String;

    iget-object v4, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mSelectedLoaderVersion:Ljava/lang/String;

    const/4 v5, 0x1

    move-object v0, v6

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeDownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 106
    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->attachListener(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;)V

    .line 107
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->setListenerProxy(Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)V

    .line 108
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mStartButton:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 109
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private onException(Ljava/util/concurrent/Future;Ljava/lang/Exception;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "*>;",
            "Ljava/lang/Exception;",
            ")V"
        }
    .end annotation

    .line 189
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/util/concurrent/Future;Ljava/lang/Exception;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private setListenerProxy(Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)V
    .locals 1

    .line 300
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mExtraTag:Ljava/lang/String;

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private startLoading()V
    .locals 2

    .line 170
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mProgressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 171
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mStartButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method private stopLoading()V
    .locals 2

    .line 175
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mProgressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method private updateGameSpinner()V
    .locals 3

    .line 292
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mGameVersionArray:[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    if-nez v0, :cond_0

    return-void

    .line 293
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mGameVersionSpinner:Landroid/widget/Spinner;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mOnlyStableCheckbox:Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    invoke-direct {p0, v0, v2}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->createAdapter([Lnet/kdt/pojavlaunch/modloaders/FabricVersion;Z)Landroid/widget/ArrayAdapter;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method private updateGameVersions()V
    .locals 2

    .line 287
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->startLoading()V

    .line 288
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;

    new-instance v1, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadGameVersionsTask;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadGameVersionsTask;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;)V

    sget-object v1, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->startOnExecutor(Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mGameVersionFuture:Ljava/util/concurrent/Future;

    return-void
.end method

.method private updateLoaderSpinner()V
    .locals 3

    .line 245
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mLoaderVersionArray:[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    if-nez v0, :cond_0

    return-void

    .line 246
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mLoaderVersionSpinner:Landroid/widget/Spinner;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mOnlyStableCheckbox:Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    invoke-direct {p0, v0, v2}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->createAdapter([Lnet/kdt/pojavlaunch/modloaders/FabricVersion;Z)Landroid/widget/ArrayAdapter;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    return-void
.end method

.method private updateLoaderVersions()V
    .locals 2

    .line 240
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->startLoading()V

    .line 241
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;

    new-instance v1, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;)V

    sget-object v1, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->startOnExecutor(Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mLoaderVersionFuture:Ljava/util/concurrent/Future;

    return-void
.end method


# virtual methods
.method synthetic lambda$onDataNotAvailable$1$net-kdt-pojavlaunch-fragments-FabriclikeInstallFragment()V
    .locals 5

    .line 144
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    .line 145
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->getListenerProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->detachListener()V

    const/4 v1, 0x0

    .line 146
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->setListenerProxy(Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)V

    .line 147
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mStartButton:Landroid/widget/Button;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    const v1, 0x7f1000be

    .line 149
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mFabriclikeUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    .line 150
    invoke-virtual {v3}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->getName()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const v3, 0x7f1000a6

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 148
    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/Tools;->dialog(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$onDownloadError$2$net-kdt-pojavlaunch-fragments-FabriclikeInstallFragment(Ljava/lang/Exception;)V
    .locals 3

    .line 157
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    .line 158
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->getListenerProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->detachListener()V

    const/4 v1, 0x0

    .line 159
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->setListenerProxy(Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)V

    .line 160
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mStartButton:Landroid/widget/Button;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 161
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    return-void
.end method

.method synthetic lambda$onDownloadFinished$0$net-kdt-pojavlaunch-fragments-FabriclikeInstallFragment()V
    .locals 2

    .line 128
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->getListenerProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->detachListener()V

    const/4 v0, 0x0

    .line 129
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->setListenerProxy(Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)V

    .line 130
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mStartButton:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 137
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->popBackStackImmediate()Z

    return-void
.end method

.method synthetic lambda$onException$3$net-kdt-pojavlaunch-fragments-FabriclikeInstallFragment(Ljava/util/concurrent/Future;Ljava/lang/Exception;)V
    .locals 0

    .line 190
    invoke-interface {p1}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 191
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->stopLoading()V

    if-eqz p2, :cond_1

    .line 192
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    .line 193
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mRetryView:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 61
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 199
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->updateGameSpinner()V

    .line 200
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->updateLoaderSpinner()V

    return-void
.end method

.method public onDataNotAvailable()V
    .locals 1

    .line 143
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDownloadError(Ljava/lang/Exception;)V
    .locals 1

    .line 156
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/lang/Exception;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDownloadFinished(Ljava/io/File;)V
    .locals 0

    .line 126
    new-instance p1, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 89
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mGameVersionFuture:Ljava/util/concurrent/Future;

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->cancelFutureChecked(Ljava/util/concurrent/Future;)V

    .line 90
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mLoaderVersionFuture:Ljava/util/concurrent/Future;

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->cancelFutureChecked(Ljava/util/concurrent/Future;)V

    .line 91
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->getListenerProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->detachListener()V

    .line 95
    :cond_0
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    .line 66
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f0a0103

    .line 67
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mStartButton:Landroid/widget/Button;

    .line 68
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a00fa

    .line 69
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mGameVersionSpinner:Landroid/widget/Spinner;

    .line 70
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$GameVersionSelectedListener;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const p2, 0x7f0a00fe

    .line 71
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mLoaderVersionSpinner:Landroid/widget/Spinner;

    .line 72
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoaderVersionSelectedListener;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoaderVersionSelectedListener;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    const p2, 0x7f0a0100

    .line 73
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mProgressBar:Landroid/widget/ProgressBar;

    const p2, 0x7f0a0102

    .line 74
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mRetryView:Landroid/view/View;

    const p2, 0x7f0a00ff

    .line 75
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mOnlyStableCheckbox:Landroid/widget/CheckBox;

    .line 76
    invoke-virtual {p2, p0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const p2, 0x7f0a0101

    .line 77
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a00fc

    .line 78
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mFabriclikeUtils:Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->getName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const p2, 0x7f1000aa

    invoke-virtual {p0, p2, v0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->getListenerProxy()Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 81
    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->mStartButton:Landroid/widget/Button;

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 82
    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->attachListener(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;)V

    .line 84
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->updateGameVersions()V

    return-void
.end method
