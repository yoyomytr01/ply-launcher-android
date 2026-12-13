.class Lnet/kdt/pojavlaunch/LauncherActivity$1;
.super Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/LauncherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/LauncherActivity;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/LauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity$1;->this$0:Lnet/kdt/pojavlaunch/LauncherActivity;

    invoke-direct {p0}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;-><init>()V

    return-void
.end method


# virtual methods
.method public onFragmentResumed(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 1

    .line 141
    iget-object p1, p0, Lnet/kdt/pojavlaunch/LauncherActivity$1;->this$0:Lnet/kdt/pojavlaunch/LauncherActivity;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/LauncherActivity;->access$000(Lnet/kdt/pojavlaunch/LauncherActivity;)Landroid/widget/ImageButton;

    move-result-object p1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity$1;->this$0:Lnet/kdt/pojavlaunch/LauncherActivity;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/LauncherActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    instance-of p2, p2, Lnet/kdt/pojavlaunch/fragments/MainMenuFragment;

    if-eqz p2, :cond_0

    const p2, 0x7f080084

    goto :goto_0

    :cond_0
    const p2, 0x7f080081

    :goto_0
    invoke-static {v0, p2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
