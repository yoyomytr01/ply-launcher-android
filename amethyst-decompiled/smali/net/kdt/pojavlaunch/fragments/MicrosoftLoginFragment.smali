.class public Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;
.super Landroidx/fragment/app/Fragment;
.source "MicrosoftLoginFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$WebViewTrackClient;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "MICROSOFT_LOGIN_FRAGMENT"


# instance fields
.field private mBlankClient:Z

.field private mWebview:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mBlankClient:Z

    return-void
.end method

.method private restoreWebViewState(Landroid/os/Bundle;)V
    .locals 2

    .line 66
    const-string v0, "Restoring state..."

    const-string v1, "MSAuthFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->restoreState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    move-result-object p1

    if-nez p1, :cond_0

    .line 68
    const-string p1, "Failed to restore state, starting afresh"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->startNewSession()V

    :cond_0
    return-void
.end method

.method private setWebViewSettings()V
    .locals 2

    .line 45
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 46
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 47
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    new-instance v1, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$WebViewTrackClient;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$WebViewTrackClient;-><init>(Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mBlankClient:Z

    return-void
.end method

.method private startNewSession()V
    .locals 2

    .line 52
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;)V

    invoke-virtual {v0, v1}, Landroid/webkit/CookieManager;->removeAllCookies(Landroid/webkit/ValueCallback;)V

    return-void
.end method


# virtual methods
.method public canGoBack()Z
    .locals 1

    .line 97
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    return v0
.end method

.method public goBack()V
    .locals 1

    .line 98
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    return-void
.end method

.method synthetic lambda$startNewSession$0$net-kdt-pojavlaunch-fragments-MicrosoftLoginFragment(Ljava/lang/Boolean;)V
    .locals 1

    .line 53
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->clearHistory()V

    .line 54
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 55
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->clearFormData()V

    .line 56
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->clearHistory()V

    .line 57
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    const-string v0, "https://login.live.com/oauth20_authorize.srf?client_id=00000000402b5328&response_type=code&scope=service%3A%3Auser.auth.xboxlive.com%3A%3AMBI_SSL&redirect_url=https%3A%2F%2Flogin.live.com%2Foauth20_desktop.srf"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const v0, 0x7f0d0033

    const/4 v1, 0x0

    .line 33
    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    .line 34
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->setWebViewSettings()V

    if-nez p3, :cond_0

    .line 35
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->startNewSession()V

    goto :goto_0

    .line 36
    :cond_0
    invoke-direct {p0, p3}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->restoreWebViewState(Landroid/os/Bundle;)V

    .line 37
    :goto_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    return-object p1
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 87
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    new-instance v1, Landroid/webkit/WebViewClient;

    invoke-direct {v1}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    const/4 v0, 0x1

    .line 91
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mBlankClient:Z

    .line 92
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 93
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->saveState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 77
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    .line 80
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mBlankClient:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;->mWebview:Landroid/webkit/WebView;

    new-instance v1, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$WebViewTrackClient;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment$WebViewTrackClient;-><init>(Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    :cond_0
    return-void
.end method
