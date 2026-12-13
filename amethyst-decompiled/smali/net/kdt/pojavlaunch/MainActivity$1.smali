.class Lnet/kdt/pojavlaunch/MainActivity$1;
.super Landroidx/core/view/WindowInsetsAnimationCompat$Callback;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/MainActivity;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/MainActivity;I)V
    .locals 0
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

    .line 175
    iput-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity$1;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    invoke-direct {p0, p2}, Landroidx/core/view/WindowInsetsAnimationCompat$Callback;-><init>(I)V

    return-void
.end method


# virtual methods
.method public onEnd(Landroidx/core/view/WindowInsetsAnimationCompat;)V
    .locals 1

    .line 193
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsAnimationCompat;->getTypeMask()I

    move-result p1

    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v0

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    .line 194
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity$1;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/MainActivity;->access$002(Lnet/kdt/pojavlaunch/MainActivity;Z)Z

    :cond_0
    return-void
.end method

.method public onPrepare(Landroidx/core/view/WindowInsetsAnimationCompat;)V
    .locals 1

    .line 178
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsAnimationCompat;->getTypeMask()I

    move-result p1

    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v0

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    .line 179
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity$1;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/MainActivity;->access$002(Lnet/kdt/pojavlaunch/MainActivity;Z)Z

    :cond_0
    return-void
.end method

.method public onProgress(Landroidx/core/view/WindowInsetsCompat;Ljava/util/List;)Landroidx/core/view/WindowInsetsCompat;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/core/view/WindowInsetsCompat;",
            "Ljava/util/List<",
            "Landroidx/core/view/WindowInsetsAnimationCompat;",
            ">;)",
            "Landroidx/core/view/WindowInsetsCompat;"
        }
    .end annotation

    .line 186
    iget-object p2, p0, Lnet/kdt/pojavlaunch/MainActivity$1;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroidx/core/graphics/Insets;->bottom:I

    invoke-static {p2, v0}, Lnet/kdt/pojavlaunch/MainActivity;->access$102(Lnet/kdt/pojavlaunch/MainActivity;I)I

    .line 187
    iget-object p2, p0, Lnet/kdt/pojavlaunch/MainActivity$1;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    invoke-static {p2}, Lnet/kdt/pojavlaunch/MainActivity;->access$200(Lnet/kdt/pojavlaunch/MainActivity;)V

    return-object p1
.end method
