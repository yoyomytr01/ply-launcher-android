.class Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;
.super Ljava/lang/Object;
.source "ProgressLayout.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kdt/mcgui/ProgressLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LayoutProgressListener"
.end annotation


# instance fields
.field final params:Landroid/widget/LinearLayout$LayoutParams;

.field final progressKey:Ljava/lang/String;

.field final textView:Lcom/kdt/mcgui/TextProgressBar;

.field final synthetic this$0:Lcom/kdt/mcgui/ProgressLayout;


# direct methods
.method public constructor <init>(Lcom/kdt/mcgui/ProgressLayout;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 132
    iput-object p1, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->this$0:Lcom/kdt/mcgui/ProgressLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    iput-object p2, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->progressKey:Ljava/lang/String;

    .line 134
    new-instance v0, Lcom/kdt/mcgui/TextProgressBar;

    invoke-virtual {p1}, Lcom/kdt/mcgui/ProgressLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/kdt/mcgui/TextProgressBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->textView:Lcom/kdt/mcgui/TextProgressBar;

    .line 135
    invoke-virtual {p1}, Lcom/kdt/mcgui/ProgressLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070278

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/kdt/mcgui/TextProgressBar;->setTextPadding(I)V

    .line 136
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p1}, Lcom/kdt/mcgui/ProgressLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f070085

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    const/4 v3, -0x1

    invoke-direct {v0, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->params:Landroid/widget/LinearLayout$LayoutParams;

    .line 137
    invoke-virtual {p1}, Lcom/kdt/mcgui/ProgressLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 138
    invoke-static {p2, p0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->addListener(Ljava/lang/String;Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onProgressEnded$2$com-kdt-mcgui-ProgressLayout$LayoutProgressListener()V
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->this$0:Lcom/kdt/mcgui/ProgressLayout;

    invoke-static {v0}, Lcom/kdt/mcgui/ProgressLayout;->access$000(Lcom/kdt/mcgui/ProgressLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->textView:Lcom/kdt/mcgui/TextProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$onProgressStarted$0$com-kdt-mcgui-ProgressLayout$LayoutProgressListener()V
    .locals 3

    .line 143
    const-string v0, "ProgressLayout"

    const-string v1, "onProgressStarted"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->this$0:Lcom/kdt/mcgui/ProgressLayout;

    invoke-static {v0}, Lcom/kdt/mcgui/ProgressLayout;->access$000(Lcom/kdt/mcgui/ProgressLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->textView:Lcom/kdt/mcgui/TextProgressBar;

    iget-object v2, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->params:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method synthetic lambda$onProgressUpdated$1$com-kdt-mcgui-ProgressLayout$LayoutProgressListener(II[Ljava/lang/Object;)V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->textView:Lcom/kdt/mcgui/TextProgressBar;

    invoke-virtual {v0, p1}, Lcom/kdt/mcgui/TextProgressBar;->setProgress(I)V

    const/4 p1, -0x1

    if-eq p2, p1, :cond_0

    .line 152
    iget-object p1, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->textView:Lcom/kdt/mcgui/TextProgressBar;

    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->this$0:Lcom/kdt/mcgui/ProgressLayout;

    invoke-virtual {v0}, Lcom/kdt/mcgui/ProgressLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/kdt/mcgui/TextProgressBar;->setText(Ljava/lang/String;)V

    goto :goto_0

    .line 153
    :cond_0
    array-length p1, p3

    if-lez p1, :cond_1

    const/4 p1, 0x0

    aget-object p1, p3, p1

    if-eqz p1, :cond_1

    iget-object p2, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->textView:Lcom/kdt/mcgui/TextProgressBar;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p1}, Lcom/kdt/mcgui/TextProgressBar;->setText(Ljava/lang/String;)V

    goto :goto_0

    .line 154
    :cond_1
    iget-object p1, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->textView:Lcom/kdt/mcgui/TextProgressBar;

    const-string p2, ""

    invoke-virtual {p1, p2}, Lcom/kdt/mcgui/TextProgressBar;->setText(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onProgressEnded()V
    .locals 2

    .line 160
    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->this$0:Lcom/kdt/mcgui/ProgressLayout;

    new-instance v1, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener$$ExternalSyntheticLambda0;-><init>(Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;)V

    invoke-virtual {v0, v1}, Lcom/kdt/mcgui/ProgressLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onProgressStarted()V
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->this$0:Lcom/kdt/mcgui/ProgressLayout;

    new-instance v1, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener$$ExternalSyntheticLambda2;-><init>(Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;)V

    invoke-virtual {v0, v1}, Lcom/kdt/mcgui/ProgressLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public varargs onProgressUpdated(II[Ljava/lang/Object;)V
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->this$0:Lcom/kdt/mcgui/ProgressLayout;

    new-instance v1, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener$$ExternalSyntheticLambda1;-><init>(Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;II[Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/kdt/mcgui/ProgressLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
