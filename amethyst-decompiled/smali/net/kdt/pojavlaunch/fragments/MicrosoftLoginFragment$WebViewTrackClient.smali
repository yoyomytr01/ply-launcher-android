.class Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$WebViewTrackClient;
.super Landroid/webkit/WebViewClient;
.source "MicrosoftLoginFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "WebViewTrackClient"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 101
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$WebViewTrackClient;->this$0:Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    .line 105
    const-string v0, "ms-xal-00000000402b5328"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 107
    const-string/jumbo v0, "webview_login_done"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-static {v0, p2}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->setValue(Ljava/lang/String;Ljava/lang/Object;)V

    .line 108
    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "Login started !"

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 109
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$WebViewTrackClient;->this$0:Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->backToMainMenu(Landroidx/fragment/app/FragmentActivity;)V

    return v1

    .line 115
    :cond_0
    const-string v0, "res=cancel"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 116
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$WebViewTrackClient;->this$0:Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->onBackPressed()V

    return v1

    .line 121
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
