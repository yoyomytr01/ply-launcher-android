.class Lcom/kdt/mcgui/mcVersionSpinner$1;
.super Ljava/lang/Object;
.source "mcVersionSpinner.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kdt/mcgui/mcVersionSpinner;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final offset:I

.field final synthetic this$0:Lcom/kdt/mcgui/mcVersionSpinner;


# direct methods
.method constructor <init>(Lcom/kdt/mcgui/mcVersionSpinner;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 119
    iput-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->this$0:Lcom/kdt/mcgui/mcVersionSpinner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    invoke-virtual {p1}, Lcom/kdt/mcgui/mcVersionSpinner;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0701e7

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    neg-int p1, p1

    iput p1, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->offset:I

    return-void
.end method


# virtual methods
.method synthetic lambda$onClick$0$com-kdt-mcgui-mcVersionSpinner$1()V
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->this$0:Lcom/kdt/mcgui/mcVersionSpinner;

    invoke-static {v0}, Lcom/kdt/mcgui/mcVersionSpinner;->access$300(Lcom/kdt/mcgui/mcVersionSpinner;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->this$0:Lcom/kdt/mcgui/mcVersionSpinner;

    invoke-static {v1}, Lcom/kdt/mcgui/mcVersionSpinner;->access$200(Lcom/kdt/mcgui/mcVersionSpinner;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 123
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->this$0:Lcom/kdt/mcgui/mcVersionSpinner;

    invoke-static {p1}, Lcom/kdt/mcgui/mcVersionSpinner;->access$000(Lcom/kdt/mcgui/mcVersionSpinner;)Landroid/widget/PopupWindow;

    move-result-object p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->this$0:Lcom/kdt/mcgui/mcVersionSpinner;

    invoke-static {p1}, Lcom/kdt/mcgui/mcVersionSpinner;->access$100(Lcom/kdt/mcgui/mcVersionSpinner;)V

    .line 125
    :cond_0
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->this$0:Lcom/kdt/mcgui/mcVersionSpinner;

    invoke-static {p1}, Lcom/kdt/mcgui/mcVersionSpinner;->access$000(Lcom/kdt/mcgui/mcVersionSpinner;)Landroid/widget/PopupWindow;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 126
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->this$0:Lcom/kdt/mcgui/mcVersionSpinner;

    invoke-static {p1}, Lcom/kdt/mcgui/mcVersionSpinner;->access$000(Lcom/kdt/mcgui/mcVersionSpinner;)Landroid/widget/PopupWindow;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    return-void

    .line 129
    :cond_1
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->this$0:Lcom/kdt/mcgui/mcVersionSpinner;

    invoke-static {p1}, Lcom/kdt/mcgui/mcVersionSpinner;->access$000(Lcom/kdt/mcgui/mcVersionSpinner;)Landroid/widget/PopupWindow;

    move-result-object p1

    iget-object v0, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->this$0:Lcom/kdt/mcgui/mcVersionSpinner;

    const/4 v1, 0x0

    iget v2, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->offset:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    .line 131
    iget-object p1, p0, Lcom/kdt/mcgui/mcVersionSpinner$1;->this$0:Lcom/kdt/mcgui/mcVersionSpinner;

    new-instance v0, Lcom/kdt/mcgui/mcVersionSpinner$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/kdt/mcgui/mcVersionSpinner$1$$ExternalSyntheticLambda0;-><init>(Lcom/kdt/mcgui/mcVersionSpinner$1;)V

    invoke-virtual {p1, v0}, Lcom/kdt/mcgui/mcVersionSpinner;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
