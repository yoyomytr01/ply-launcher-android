.class public Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "RTRecyclerViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RTViewHolder"
.end annotation


# instance fields
.field final mContext:Landroid/content/Context;

.field mCurrentPosition:I

.field mCurrentRuntime:Lnet/kdt/pojavlaunch/multirt/Runtime;

.field final mDefaultColors:Landroid/content/res/ColorStateList;

.field final mDeleteButton:Landroid/widget/ImageButton;

.field final mFullJavaVersionTextView:Landroid/widget/TextView;

.field final mJavaVersionTextView:Landroid/widget/TextView;

.field final mSetDefaultButton:Landroid/widget/Button;

.field final synthetic this$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;Landroid/view/View;)V
    .locals 1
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

    .line 93
    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->this$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;

    .line 94
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f0a0181

    .line 95
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mJavaVersionTextView:Landroid/widget/TextView;

    const p1, 0x7f0a0182

    .line 96
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mFullJavaVersionTextView:Landroid/widget/TextView;

    const v0, 0x7f0a0184

    .line 97
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    const v0, 0x7f0a0183

    .line 98
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mDeleteButton:Landroid/widget/ImageButton;

    .line 100
    invoke-virtual {p1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mDefaultColors:Landroid/content/res/ColorStateList;

    .line 101
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mContext:Landroid/content/Context;

    .line 103
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->setupOnClickListeners()V

    return-void
.end method

.method static synthetic lambda$setupOnClickListeners$1(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 122
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method private setupOnClickListeners()V
    .locals 2

    .line 108
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    new-instance v1, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mDeleteButton:Landroid/widget/ImageButton;

    new-instance v1, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private updateButtonsVisibility()V
    .locals 4

    .line 216
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->this$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->access$000(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;)Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 217
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mDeleteButton:Landroid/widget/ImageButton;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->this$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->access$000(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public bindDownloadableRuntime(Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;I)V
    .locals 3

    .line 175
    iput p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mCurrentPosition:I

    .line 176
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mJavaVersionTextView:Landroid/widget/TextView;

    iget-object v0, p1, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->name:Ljava/lang/String;

    const-string v1, ".tar.xz"

    const-string v2, ""

    .line 177
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, " "

    .line 178
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 176
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mFullJavaVersionTextView:Landroid/widget/TextView;

    const v0, 0x7f1000c4

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(I)V

    .line 180
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mFullJavaVersionTextView:Landroid/widget/TextView;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mDefaultColors:Landroid/content/res/ColorStateList;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 181
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 182
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mDeleteButton:Landroid/widget/ImageButton;

    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 184
    iget-boolean p2, p1, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->isDownloading:Z

    if-eqz p2, :cond_0

    .line 185
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 186
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    const v0, 0x7f1000c0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setText(I)V

    goto :goto_0

    .line 188
    :cond_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 189
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    const v0, 0x7f1000bc

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setText(I)V

    .line 192
    :goto_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    new-instance v0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bindInstalledRuntime(Lnet/kdt/pojavlaunch/multirt/Runtime;I)V
    .locals 4

    .line 144
    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mCurrentRuntime:Lnet/kdt/pojavlaunch/multirt/Runtime;

    .line 145
    iput p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mCurrentPosition:I

    .line 146
    iget-object p2, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->versionString:Ljava/lang/String;

    if-eqz p2, :cond_1

    sget p2, Lnet/kdt/pojavlaunch/Tools;->DEVICE_ARCHITECTURE:I

    iget-object v0, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->arch:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Architecture;->archAsInt(Ljava/lang/String;)I

    move-result v0

    if-ne p2, v0, :cond_1

    .line 147
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mJavaVersionTextView:Landroid/widget/TextView;

    iget-object v0, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    const-string v1, ".tar.xz"

    const-string v2, ""

    .line 148
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, " "

    .line 149
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 147
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mFullJavaVersionTextView:Landroid/widget/TextView;

    iget-object v0, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->versionString:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mFullJavaVersionTextView:Landroid/widget/TextView;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mDefaultColors:Landroid/content/res/ColorStateList;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 153
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->updateButtonsVisibility()V

    .line 155
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->this$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;

    invoke-virtual {p2, p1}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->isDefaultRuntime(Lnet/kdt/pojavlaunch/multirt/Runtime;)Z

    move-result p1

    .line 156
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    xor-int/lit8 v0, p1, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 157
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    if-eqz p1, :cond_0

    const p1, 0x7f100159

    goto :goto_0

    :cond_0
    const p1, 0x7f100158

    :goto_0
    invoke-virtual {p2, p1}, Landroid/widget/Button;->setText(I)V

    return-void

    .line 162
    :cond_1
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mDeleteButton:Landroid/widget/ImageButton;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 163
    iget-object p2, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->versionString:Ljava/lang/String;

    if-nez p2, :cond_2

    .line 164
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mFullJavaVersionTextView:Landroid/widget/TextView;

    const v0, 0x7f100160

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 166
    :cond_2
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mFullJavaVersionTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mContext:Landroid/content/Context;

    iget-object v2, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->arch:Ljava/lang/String;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v0

    const v0, 0x7f100161

    invoke-virtual {v1, v0, v3}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    :goto_1
    iget-object p2, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mJavaVersionTextView:Landroid/widget/TextView;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    iget-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mFullJavaVersionTextView:Landroid/widget/TextView;

    const/high16 p2, -0x10000

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 170
    iget-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$bindDownloadableRuntime$5$net-kdt-pojavlaunch-multirt-RTRecyclerViewAdapter$RTViewHolder(Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;)V
    .locals 1

    .line 205
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->setupOnClickListeners()V

    .line 207
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->this$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->notifyDataSetChanged()V

    const/4 v0, 0x0

    .line 208
    iput-boolean v0, p1, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->isDownloading:Z

    return-void
.end method

.method synthetic lambda$bindDownloadableRuntime$6$net-kdt-pojavlaunch-multirt-RTRecyclerViewAdapter$RTViewHolder(Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;Landroid/view/View;)V
    .locals 2

    .line 197
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    const v1, 0x7f1000c0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 199
    :try_start_0
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->downloadRuntime(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 201
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Ljava/lang/Throwable;)V

    .line 203
    :goto_0
    new-instance v0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$bindDownloadableRuntime$7$net-kdt-pojavlaunch-multirt-RTRecyclerViewAdapter$RTViewHolder(Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;Landroid/view/View;)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    .line 193
    iput-boolean v0, p1, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;->isDownloading:Z

    .line 194
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 195
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mSetDefaultButton:Landroid/widget/Button;

    const v1, 0x7f1000bc

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 196
    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;Landroid/view/View;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$setupOnClickListeners$0$net-kdt-pojavlaunch-multirt-RTRecyclerViewAdapter$RTViewHolder(Landroid/view/View;)V
    .locals 1

    .line 109
    iget-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mCurrentRuntime:Lnet/kdt/pojavlaunch/multirt/Runtime;

    if-eqz p1, :cond_0

    .line 110
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->this$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->setDefault(Lnet/kdt/pojavlaunch/multirt/Runtime;)V

    .line 111
    iget-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->this$0:Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method synthetic lambda$setupOnClickListeners$2$net-kdt-pojavlaunch-multirt-RTRecyclerViewAdapter$RTViewHolder()V
    .locals 1

    .line 131
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->getBindingAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->getBindingAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method synthetic lambda$setupOnClickListeners$3$net-kdt-pojavlaunch-multirt-RTRecyclerViewAdapter$RTViewHolder()V
    .locals 2

    .line 129
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mCurrentRuntime:Lnet/kdt/pojavlaunch/multirt/Runtime;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->removeRuntimeNamed(Ljava/lang/String;)V

    .line 130
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mDeleteButton:Landroid/widget/ImageButton;

    new-instance v1, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 136
    iget-object v1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$setupOnClickListeners$4$net-kdt-pojavlaunch-multirt-RTRecyclerViewAdapter$RTViewHolder(Landroid/view/View;)V
    .locals 2

    .line 116
    iget-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mCurrentRuntime:Lnet/kdt/pojavlaunch/multirt/Runtime;

    if-nez p1, :cond_0

    return-void

    .line 118
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getInstalledRuntimes()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x2

    if-ge p1, v0, :cond_1

    .line 119
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f1000be

    .line 120
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f100157

    .line 121
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda2;-><init>()V

    const v1, 0x104000a

    .line 122
    invoke-virtual {p1, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 123
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    .line 127
    :cond_1
    sget-object p1, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
