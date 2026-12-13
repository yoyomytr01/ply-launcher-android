.class Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;
.super Landroid/widget/ArrayAdapter;
.source "mcAccountSpinner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kdt/mcgui/mcAccountSpinner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AccountAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final mImageCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/kdt/mcgui/mcAccountSpinner;


# direct methods
.method public constructor <init>(Lcom/kdt/mcgui/mcAccountSpinner;Landroid/content/Context;I[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 365
    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;->this$0:Lcom/kdt/mcgui/mcAccountSpinner;

    .line 366
    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 364
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;->mImageCache:Ljava/util/HashMap;

    return-void
.end method

.method private showDeleteDialog(Landroid/content/Context;I)V
    .locals 2

    .line 412
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p1, 0x7f1001f3

    .line 413
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 414
    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;I)V

    const p2, 0x7f1000bb

    .line 415
    invoke-virtual {p1, p2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 419
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 372
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0d003d

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    :cond_0
    const v1, 0x7f0a002d

    .line 375
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lfr/spse/extended_view/ExtendedTextView;

    const v2, 0x7f0a00b3

    .line 376
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 377
    invoke-super {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Lfr/spse/extended_view/ExtendedTextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x0

    if-nez p1, :cond_1

    .line 381
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f080072

    invoke-static {p1, p3, v3}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1, v3, v3, v3}, Lfr/spse/extended_view/ExtendedTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0x8

    .line 382
    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 385
    :cond_1
    invoke-super {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 386
    iget-object v5, p0, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;->mImageCache:Ljava/util/HashMap;

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Drawable;

    if-nez v5, :cond_2

    .line 388
    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-static {v4}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->getSkinFace(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-direct {v5, p3, v6}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 389
    iget-object p3, p0, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;->mImageCache:Ljava/util/HashMap;

    invoke-virtual {p3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 391
    :cond_2
    invoke-virtual {v1, v5, v3, v3, v3}, Lfr/spse/extended_view/ExtendedTextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 393
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 394
    new-instance p3, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0, p1}, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;I)V

    invoke-virtual {v2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    return-object p2
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 406
    invoke-virtual {p0, p1, p2, p3}, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;->getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0a00b3

    .line 407
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    return-object p1
.end method

.method synthetic lambda$getDropDownView$0$com-kdt-mcgui-mcAccountSpinner$AccountAdapter(ILandroid/view/View;)V
    .locals 0

    .line 395
    invoke-virtual {p0}, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;->showDeleteDialog(Landroid/content/Context;I)V

    return-void
.end method

.method synthetic lambda$showDeleteDialog$1$com-kdt-mcgui-mcAccountSpinner$AccountAdapter(ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 416
    iget-object p2, p0, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;->this$0:Lcom/kdt/mcgui/mcAccountSpinner;

    invoke-static {p2}, Lcom/kdt/mcgui/mcAccountSpinner;->access$000(Lcom/kdt/mcgui/mcAccountSpinner;)V

    .line 417
    iget-object p2, p0, Lcom/kdt/mcgui/mcAccountSpinner$AccountAdapter;->this$0:Lcom/kdt/mcgui/mcAccountSpinner;

    invoke-static {p2, p1}, Lcom/kdt/mcgui/mcAccountSpinner;->access$100(Lcom/kdt/mcgui/mcAccountSpinner;I)V

    return-void
.end method
