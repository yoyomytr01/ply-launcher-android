.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ModItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewHolder"
.end annotation


# instance fields
.field private final mDescription:Landroid/widget/TextView;

.field private mExtendedButton:Landroid/widget/Button;

.field private mExtendedErrorTextView:Landroid/widget/TextView;

.field private mExtendedLayout:Landroid/view/View;

.field private mExtendedSpinner:Landroid/widget/Spinner;

.field private mExtensionFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private final mIconView:Landroid/widget/ImageView;

.field private mImageReceiver:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;

.field private mInstallEnabled:Z

.field private mModDetail:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

.field private mModItem:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

.field private final mSourceView:Landroid/widget/ImageView;

.field private mThumbnailBitmap:Landroid/graphics/Bitmap;

.field private final mTitle:Landroid/widget/TextView;

.field private final mVersionAdapter:Lcom/kdt/SimpleArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/kdt/SimpleArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Landroid/view/View;)V
    .locals 2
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

    .line 167
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    .line 168
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 151
    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModDetail:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    .line 152
    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModItem:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 165
    new-instance v1, Lcom/kdt/SimpleArrayAdapter;

    invoke-direct {v1, v0}, Lcom/kdt/SimpleArrayAdapter;-><init>(Ljava/util/List;)V

    iput-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mVersionAdapter:Lcom/kdt/SimpleArrayAdapter;

    .line 169
    invoke-static {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$100(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 170
    new-instance p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0a0175

    .line 225
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mTitle:Landroid/widget/TextView;

    const p1, 0x7f0a016b

    .line 226
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mDescription:Landroid/widget/TextView;

    const p1, 0x7f0a0174

    .line 227
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mIconView:Landroid/widget/ImageView;

    const p1, 0x7f0a0173

    .line 228
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mSourceView:Landroid/widget/ImageView;

    return-void
.end method

.method static synthetic access$1300(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;)V
    .locals 0

    .line 149
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->updateInstallButtonState()V

    return-void
.end method

.method private closeDetailedView()V
    .locals 2

    .line 297
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedLayout:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 298
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mDescription:Landroid/widget/TextView;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    return-void
.end method

.method private getSourceDrawable(I)I
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const p1, 0x7f080076

    return p1

    .line 323
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Unknown API source"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const p1, 0x7f080086

    return p1
.end method

.method private hasExtended()Z
    .locals 1

    .line 309
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedLayout:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isExtended()Z
    .locals 1

    .line 313
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->hasExtended()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private openDetailedView()V
    .locals 3

    .line 286
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedLayout:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 287
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mDescription:Landroid/widget/TextView;

    const/16 v1, 0x63

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 290
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mDescription:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getBottom()I

    move-result v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mDescription:Landroid/widget/TextView;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->mesureTextviewHeight(Landroid/widget/TextView;)I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mDescription:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 291
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedLayout:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 292
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mIconView:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->getBottom()I

    move-result v2

    if-le v0, v2, :cond_0

    const v0, 0x7f0a016b

    goto :goto_0

    :cond_0
    const v0, 0x7f0a0174

    :goto_0
    iput v0, v1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToBottom:I

    .line 293
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedLayout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setDetailedStateDefault()V
    .locals 2

    const/4 v0, 0x0

    .line 302
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->setInstallEnabled(Z)V

    .line 303
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedSpinner:Landroid/widget/Spinner;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$300(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lcom/kdt/SimpleArrayAdapter;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 304
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedErrorTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 305
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->openDetailedView()V

    return-void
.end method

.method private setInstallEnabled(Z)V
    .locals 0

    .line 328
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mInstallEnabled:Z

    .line 329
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->updateInstallButtonState()V

    return-void
.end method

.method private setStateDetailed(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;)V
    .locals 2

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 272
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->setInstallEnabled(Z)V

    .line 273
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedErrorTextView:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 274
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mVersionAdapter:Lcom/kdt/SimpleArrayAdapter;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionNames:[Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/kdt/SimpleArrayAdapter;->setObjects(Ljava/util/List;)V

    .line 275
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedSpinner:Landroid/widget/Spinner;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mVersionAdapter:Lcom/kdt/SimpleArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    goto :goto_0

    .line 277
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->closeDetailedView()V

    const/4 p1, 0x0

    .line 278
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->setInstallEnabled(Z)V

    .line 279
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedErrorTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 280
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedSpinner:Landroid/widget/Spinner;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 281
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mVersionAdapter:Lcom/kdt/SimpleArrayAdapter;

    invoke-virtual {p1, v0}, Lcom/kdt/SimpleArrayAdapter;->setObjects(Ljava/util/List;)V

    :goto_0
    return-void
.end method

.method private updateInstallButtonState()V
    .locals 2

    .line 333
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedButton:Landroid/widget/Button;

    if-eqz v0, :cond_1

    .line 334
    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mInstallEnabled:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$400(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_1
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$net-kdt-pojavlaunch-modloaders-modpacks-ModItemAdapter$ViewHolder(Landroid/view/View;)V
    .locals 3

    .line 178
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$600(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    move-result-object p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedButton:Landroid/widget/Button;

    .line 179
    invoke-virtual {v0}, Landroid/widget/Button;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModDetail:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedSpinner:Landroid/widget/Spinner;

    .line 181
    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v2

    .line 178
    invoke-interface {p1, v0, v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;->handleInstallation(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)V

    return-void
.end method

.method synthetic lambda$new$1$net-kdt-pojavlaunch-modloaders-modpacks-ModItemAdapter$ViewHolder(Ljava/util/concurrent/Future;)V
    .locals 0

    .line 210
    invoke-interface {p1}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 217
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtensionFuture:Ljava/util/concurrent/Future;

    .line 218
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModDetail:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->setStateDetailed(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;)V

    return-void
.end method

.method synthetic lambda$new$2$net-kdt-pojavlaunch-modloaders-modpacks-ModItemAdapter$ViewHolder(Ljava/util/concurrent/Future;)V
    .locals 2

    .line 201
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$600(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModItem:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    invoke-interface {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;->getModDetails(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModDetail:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    .line 202
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModDetail:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 203
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;Ljava/util/concurrent/Future;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$3$net-kdt-pojavlaunch-modloaders-modpacks-ModItemAdapter$ViewHolder(Landroid/view/View;)V
    .locals 1

    .line 171
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->hasExtended()Z

    move-result v0

    if-nez v0, :cond_0

    const v0, 0x7f0a0172

    .line 173
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewStub;

    invoke-virtual {p1}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedLayout:Landroid/view/View;

    const v0, 0x7f0a0170

    .line 174
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedButton:Landroid/widget/Button;

    .line 175
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedLayout:Landroid/view/View;

    const v0, 0x7f0a0171

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedSpinner:Landroid/widget/Spinner;

    .line 176
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedLayout:Landroid/view/View;

    const v0, 0x7f0a016f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedErrorTextView:Landroid/widget/TextView;

    .line 178
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedButton:Landroid/widget/Button;

    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtendedSpinner:Landroid/widget/Spinner;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$300(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lcom/kdt/SimpleArrayAdapter;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    goto :goto_0

    .line 184
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->isExtended()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->closeDetailedView()V

    goto :goto_0

    .line 185
    :cond_1
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->openDetailedView()V

    .line 188
    :goto_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->isExtended()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModDetail:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    if-nez p1, :cond_2

    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtensionFuture:Ljava/util/concurrent/Future;

    if-nez p1, :cond_2

    .line 189
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->setDetailedStateDefault()V

    .line 195
    new-instance p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;

    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;)V

    invoke-direct {p1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;)V

    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 220
    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->startOnExecutor(Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/Future;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtensionFuture:Ljava/util/concurrent/Future;

    :cond_2
    return-void
.end method

.method synthetic lambda$setStateLimited$4$net-kdt-pojavlaunch-modloaders-modpacks-ModItemAdapter$ViewHolder(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 253
    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mImageReceiver:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;

    .line 254
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mThumbnailBitmap:Landroid/graphics/Bitmap;

    .line 255
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mIconView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/graphics/drawable/RoundedBitmapDrawableFactory;->create(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)Landroidx/core/graphics/drawable/RoundedBitmapDrawable;

    move-result-object v0

    .line 256
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$500(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)F

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float v1, v1, p1

    invoke-virtual {v0, v1}, Landroidx/core/graphics/drawable/RoundedBitmapDrawable;->setCornerRadius(F)V

    .line 257
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mIconView:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setStateLimited(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)V
    .locals 4

    const/4 v0, 0x0

    .line 233
    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModDetail:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    .line 234
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mThumbnailBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 235
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mIconView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 236
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mThumbnailBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 238
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mImageReceiver:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;

    if-eqz v1, :cond_1

    .line 239
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$200(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

    move-result-object v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mImageReceiver:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;

    invoke-virtual {v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;->cancelImage(Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;)V

    .line 241
    :cond_1
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtensionFuture:Ljava/util/concurrent/Future;

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    .line 246
    invoke-interface {v1, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 247
    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mExtensionFuture:Ljava/util/concurrent/Future;

    .line 250
    :cond_2
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModItem:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 252
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mImageReceiver:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;

    .line 259
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$200(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mImageReceiver:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModItem:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->getIconCacheTag()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mModItem:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->imageUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;->getImage(Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ImageReceiver;Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mSourceView:Landroid/widget/ImageView;

    iget v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->apiSource:I

    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->getSourceDrawable(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 261
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mTitle:Landroid/widget/TextView;

    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 262
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->mDescription:Landroid/widget/TextView;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->description:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 264
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->hasExtended()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 265
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->closeDetailedView()V

    :cond_3
    return-void
.end method
