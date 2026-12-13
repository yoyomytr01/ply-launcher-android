.class Lnet/kdt/pojavlaunch/fragments/SearchModFragment$1;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "SearchModFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/fragments/SearchModFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/fragments/SearchModFragment;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$1;->this$0:Lnet/kdt/pojavlaunch/fragments/SearchModFragment;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 1

    .line 39
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$1;->this$0:Lnet/kdt/pojavlaunch/fragments/SearchModFragment;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->access$000(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)Landroid/view/View;

    move-result-object p1

    iget-object p2, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$1;->this$0:Lnet/kdt/pojavlaunch/fragments/SearchModFragment;

    invoke-static {p2}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->access$000(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getY()F

    move-result p2

    int-to-float p3, p3

    sub-float/2addr p2, p3

    iget-object p3, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$1;->this$0:Lnet/kdt/pojavlaunch/fragments/SearchModFragment;

    invoke-static {p3}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->access$000(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result p3

    neg-int p3, p3

    int-to-float p3, p3

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/SearchModFragment$1;->this$0:Lnet/kdt/pojavlaunch/fragments/SearchModFragment;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/fragments/SearchModFragment;->access$100(Lnet/kdt/pojavlaunch/fragments/SearchModFragment;)F

    move-result v0

    invoke-static {p2, p3, v0}, Landroidx/core/math/MathUtils;->clamp(FFF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setY(F)V

    return-void
.end method
