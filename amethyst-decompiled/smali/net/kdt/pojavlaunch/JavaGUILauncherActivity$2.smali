.class Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$2;
.super Landroidx/activity/OnBackPressedCallback;
.source "JavaGUILauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;Z)V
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

    .line 179
    iput-object p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$2;->this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 1

    .line 182
    iget-object v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$2;->this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dialogForceClose(Landroid/content/Context;)V

    return-void
.end method
