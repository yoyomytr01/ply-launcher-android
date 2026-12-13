.class public Lnet/kdt/pojavlaunch/ImportControlActivity;
.super Landroid/app/Activity;
.source "ImportControlActivity.java"


# instance fields
.field private mEditText:Landroid/widget/EditText;

.field private mHasIntentChanged:Z

.field private volatile mIsFileVerified:Z

.field private mUriData:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    .line 33
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mHasIntentChanged:Z

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mIsFileVerified:Z

    return-void
.end method

.method private getUriData()V
    .locals 2

    .line 176
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mUriData:Landroid/net/Uri;

    if-eqz v0, :cond_0

    return-void

    .line 179
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mUriData:Landroid/net/Uri;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private importControlFile()V
    .locals 4

    .line 135
    :try_start_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mUriData:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    .line 136
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/TMP_IMPORT_FILE.json"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 137
    invoke-static {v0, v1}, Lorg/apache/commons/io/IOUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    .line 139
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 140
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 142
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private static isFileNameValid(Ljava/lang/String;)Z
    .locals 2

    .line 152
    invoke-static {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->trimFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 154
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 155
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".json"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/FileUtils;->exists(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static trimFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 165
    const-string v0, ".json"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 166
    const-string v0, "%.."

    const-string v2, "/"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 167
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\"

    .line 168
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 169
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static verify()Z
    .locals 3

    const/4 v0, 0x0

    .line 189
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/TMP_IMPORT_FILE.json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 190
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 191
    const-string/jumbo v1, "version"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "mControlDataList"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    .line 193
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    return v0
.end method


# virtual methods
.method synthetic lambda$onPostResume$0$net-kdt-pojavlaunch-ImportControlActivity()V
    .locals 2

    .line 0
    const v0, 0x7f1000d4

    .line 94
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x0

    .line 92
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 96
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->finishAndRemoveTask()V

    return-void
.end method

.method synthetic lambda$onPostResume$1$net-kdt-pojavlaunch-ImportControlActivity()V
    .locals 1

    .line 88
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->importControlFile()V

    .line 90
    invoke-static {}, Lnet/kdt/pojavlaunch/ImportControlActivity;->verify()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mIsFileVerified:Z

    goto :goto_0

    .line 91
    :cond_0
    new-instance v0, Lnet/kdt/pojavlaunch/ImportControlActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/ImportControlActivity$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/ImportControlActivity;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$onPostResume$2$net-kdt-pojavlaunch-ImportControlActivity()V
    .locals 3

    .line 102
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 103
    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->toggleSoftInput(II)V

    .line 104
    iget-object v0, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 41
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 42
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->checkStorageInteractive(Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 43
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->initStorageConstants(Landroid/content/Context;)V

    const p1, 0x7f0d001e

    .line 49
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/ImportControlActivity;->setContentView(I)V

    const p1, 0x7f0a00f2

    .line 50
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/ImportControlActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mEditText:Landroid/widget/EditText;

    :cond_0
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 59
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/ImportControlActivity;->setIntent(Landroid/content/Intent;)V

    :cond_0
    const/4 p1, 0x1

    .line 60
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mHasIntentChanged:Z

    return-void
.end method

.method protected onPostResume()V
    .locals 4

    .line 68
    invoke-super {p0}, Landroid/app/Activity;->onPostResume()V

    .line 69
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->checkStorageInteractive(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 75
    :cond_0
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mHasIntentChanged:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mIsFileVerified:Z

    .line 77
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getUriData()V

    .line 78
    iget-object v1, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mUriData:Landroid/net/Uri;

    if-nez v1, :cond_2

    .line 79
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->finishAndRemoveTask()V

    return-void

    .line 82
    :cond_2
    iget-object v2, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mEditText:Landroid/widget/EditText;

    invoke-static {p0, v1}, Lnet/kdt/pojavlaunch/Tools;->getFileName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/ImportControlActivity;->trimFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mHasIntentChanged:Z

    .line 87
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lnet/kdt/pojavlaunch/ImportControlActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/ImportControlActivity$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/ImportControlActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 98
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 101
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->MAIN_HANDLER:Landroid/os/Handler;

    new-instance v1, Lnet/kdt/pojavlaunch/ImportControlActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/ImportControlActivity$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/ImportControlActivity;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public startImport(Landroid/view/View;)V
    .locals 5

    .line 113
    iget-object p1, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mEditText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/ImportControlActivity;->trimFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 115
    invoke-static {p1}, Lnet/kdt/pojavlaunch/ImportControlActivity;->isFileNameValid(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const p1, 0x7f1000d5

    .line 116
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 119
    :cond_0
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/ImportControlActivity;->mIsFileVerified:Z

    if-nez v0, :cond_1

    const p1, 0x7f1000d7

    .line 120
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 124
    :cond_1
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/TMP_IMPORT_FILE.json"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->CTRLMAP_PATH:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 125
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1000d2

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 126
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ImportControlActivity;->finishAndRemoveTask()V

    return-void
.end method
