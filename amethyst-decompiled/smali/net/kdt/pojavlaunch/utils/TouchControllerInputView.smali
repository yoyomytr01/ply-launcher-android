.class public Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;
.super Landroid/view/View;
.source "TouchControllerInputView.java"

# interfaces
.implements Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;
.implements Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;,
        Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;,
        Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;,
        Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;
    }
.end annotation


# instance fields
.field public characterSenderStrategy:Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;

.field private client:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

.field private cursorRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

.field public disableFullScreenInput:Z

.field private height:I

.field private inputAreaRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

.field private inputAreaRectListener:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;

.field private inputConnection:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

.field private final inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

.field private inputState:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 63
    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 67
    invoke-direct {p0, p1, p2, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 71
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    .line 44
    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->disableFullScreenInput:Z

    const/4 p2, -0x1

    .line 46
    iput p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->width:I

    .line 47
    iput p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->height:I

    .line 72
    const-class p2, Landroid/view/inputmethod/InputMethodManager;

    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getSystemService(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_0

    return-void

    .line 74
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "No InputMethodManager service"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)Landroid/view/inputmethod/InputMethodManager;
    .locals 0

    .line 43
    iget-object p0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    return-object p0
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;
    .locals 0

    .line 43
    iget-object p0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRectListener:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;

    return-object p0
.end method

.method static synthetic access$200(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Z
    .locals 0

    .line 43
    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->isEmpty(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 0

    .line 43
    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->replaceRange(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;
    .locals 0

    .line 43
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->substring(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;
    .locals 0

    .line 43
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->removeRange(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isEmpty(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Z
    .locals 0

    .line 143
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getLength()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static removeRange(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;
    .locals 3

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static replaceRange(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 3

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static substring(Ljava/lang/String;Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Ljava/lang/String;
    .locals 1

    .line 151
    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v0

    invoke-virtual {p1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private updateCursorAnchorInfo()V
    .locals 8

    .line 208
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputState:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 209
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputConnection:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

    if-eqz v1, :cond_5

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 212
    :cond_0
    new-instance v1, Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    invoke-direct {v1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;-><init>()V

    .line 213
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v3

    invoke-virtual {v3}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setSelectionRange(II)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 214
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-static {v2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->isEmpty(Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 215
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getComposition()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    invoke-static {v0}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputStateKt;->getCompositionText(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setComposingText(ILjava/lang/CharSequence;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 217
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->cursorRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    if-eqz v0, :cond_2

    .line 219
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getLeft()F

    move-result v0

    iget v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->width:I

    int-to-float v2, v2

    mul-float v3, v0, v2

    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->cursorRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    .line 220
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getTop()F

    move-result v0

    iget v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->height:I

    int-to-float v2, v2

    mul-float v4, v0, v2

    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->cursorRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    .line 221
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getLeft()F

    move-result v0

    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->cursorRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getWidth()F

    move-result v2

    add-float/2addr v0, v2

    iget v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->width:I

    int-to-float v2, v2

    mul-float v5, v0, v2

    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->cursorRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    .line 222
    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getTop()F

    move-result v0

    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->cursorRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getHeight()F

    move-result v2

    add-float/2addr v0, v2

    iget v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->height:I

    int-to-float v2, v2

    mul-float v6, v0, v2

    const/4 v7, 0x1

    move-object v2, v1

    .line 218
    invoke-virtual/range {v2 .. v7}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setInsertionMarkerLocation(FFFFI)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 226
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    if-eqz v0, :cond_4

    .line 227
    new-instance v0, Landroid/graphics/RectF;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    .line 228
    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getLeft()F

    move-result v2

    iget v3, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->width:I

    int-to-float v3, v3

    mul-float v2, v2, v3

    iget-object v3, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    .line 229
    invoke-virtual {v3}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getTop()F

    move-result v3

    iget v4, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->height:I

    int-to-float v4, v4

    mul-float v3, v3, v4

    iget-object v4, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    .line 230
    invoke-virtual {v4}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getLeft()F

    move-result v4

    iget-object v5, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    invoke-virtual {v5}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getWidth()F

    move-result v5

    add-float/2addr v4, v5

    iget v5, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->width:I

    int-to-float v5, v5

    mul-float v4, v4, v5

    iget-object v5, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    .line 231
    invoke-virtual {v5}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getTop()F

    move-result v5

    iget-object v6, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    invoke-virtual {v6}, Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;->getHeight()F

    move-result v6

    add-float/2addr v5, v6

    iget v6, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->height:I

    int-to-float v6, v6

    mul-float v5, v5, v6

    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 233
    iget-object v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRectListener:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;

    if-eqz v2, :cond_3

    .line 234
    invoke-interface {v2, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;->updateInputAreaRect(Landroid/graphics/RectF;)V

    .line 236
    :cond_3
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_4

    .line 237
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m()Landroid/view/inputmethod/EditorBoundsInfo$Builder;

    move-result-object v2

    .line 238
    invoke-static {v2, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/inputmethod/EditorBoundsInfo$Builder;Landroid/graphics/RectF;)Landroid/view/inputmethod/EditorBoundsInfo$Builder;

    move-result-object v0

    .line 239
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/inputmethod/EditorBoundsInfo$Builder;)Landroid/view/inputmethod/EditorBoundsInfo;

    move-result-object v0

    .line 240
    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/inputmethod/CursorAnchorInfo$Builder;Landroid/view/inputmethod/EditorBoundsInfo;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 243
    :cond_4
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->setMatrix(Landroid/graphics/Matrix;)Landroid/view/inputmethod/CursorAnchorInfo$Builder;

    .line 244
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v1}, Landroid/view/inputmethod/CursorAnchorInfo$Builder;->build()Landroid/view/inputmethod/CursorAnchorInfo;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->updateCursorAnchorInfo(Landroid/view/View;Landroid/view/inputmethod/CursorAnchorInfo;)V

    :cond_5
    :goto_0
    return-void
.end method


# virtual methods
.method public getClient()Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;
    .locals 1

    .line 159
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->client:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    return-object v0
.end method

.method public hideKeyboard()V
    .locals 0

    return-void
.end method

.method synthetic lambda$showKeyboard$3$net-kdt-pojavlaunch-utils-TouchControllerInputView()V
    .locals 2

    .line 133
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputState:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    if-eqz v0, :cond_0

    .line 134
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$updateArea$2$net-kdt-pojavlaunch-utils-TouchControllerInputView(Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    .line 126
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->updateCursorAnchorInfo()V

    return-void
.end method

.method synthetic lambda$updateCursor$1$net-kdt-pojavlaunch-utils-TouchControllerInputView(Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->cursorRect:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    .line 118
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->updateCursorAnchorInfo()V

    return-void
.end method

.method synthetic lambda$updateState$0$net-kdt-pojavlaunch-utils-TouchControllerInputView(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V
    .locals 4

    .line 82
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputState:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    .line 83
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputState:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    .line 85
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->setVisibility(I)V

    .line 86
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->setFocusable(Z)V

    :cond_0
    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    .line 89
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->setFocusableInTouchMode(Z)V

    .line 90
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->clearFocus()V

    .line 91
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->requestFocus()Z

    .line 92
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, p0, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    if-nez p1, :cond_2

    .line 94
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->clearFocus()V

    .line 95
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputMethodManager:Landroid/view/inputmethod/InputMethodManager;

    .line 96
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    .line 95
    invoke-virtual {v0, v3, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_2
    :goto_0
    if-eqz p1, :cond_3

    .line 101
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputConnection:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

    if-eqz v0, :cond_4

    .line 102
    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->updateState(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V

    goto :goto_1

    :cond_3
    const/16 p1, 0x8

    .line 105
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->setVisibility(I)V

    .line 106
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->setFocusable(Z)V

    .line 107
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRectListener:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;

    if-eqz p1, :cond_4

    const/4 v0, 0x0

    .line 108
    invoke-interface {p1, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;->updateInputAreaRect(Landroid/graphics/RectF;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public onCheckIsTextEditor()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 3

    .line 192
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->client:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    .line 193
    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputState:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_1

    .line 197
    :cond_0
    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getStart()I

    move-result v2

    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    .line 198
    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getSelection()Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;

    move-result-object v2

    invoke-virtual {v2}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextRange;->getEnd()I

    move-result v2

    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    .line 199
    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroidx/core/view/inputmethod/EditorInfoCompat;->setInitialSurroundingText(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    .line 200
    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 201
    iget-boolean v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->disableFullScreenInput:Z

    if-eqz v2, :cond_1

    const/high16 v2, 0x2000000

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 203
    new-instance p1, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda5;-><init>(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;)V

    invoke-direct {p1, p0, v1, v2}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;-><init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputConnection:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

    return-object p1

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public setClient(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;)V
    .locals 2

    .line 163
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->client:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 165
    invoke-virtual {v0, v1}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->setInputHandler(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;)V

    .line 166
    invoke-virtual {v0, v1}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->setKeyboardShowHandler(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;)V

    .line 168
    :cond_0
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->client:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    if-eqz p1, :cond_1

    .line 170
    invoke-virtual {p1, p0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->setInputHandler(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;)V

    .line 171
    invoke-virtual {p1, p0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->setKeyboardShowHandler(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;)V

    :cond_1
    return-void
.end method

.method public setInputAreaRectListener(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->inputAreaRectListener:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputAreaRectListener;

    return-void
.end method

.method public setSize(II)V
    .locals 0

    .line 176
    iput p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->width:I

    .line 177
    iput p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->height:I

    return-void
.end method

.method public showKeyboard()V
    .locals 1

    .line 132
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public updateArea(Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;)V
    .locals 1

    .line 124
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public updateCursor(Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;)V
    .locals 1

    .line 116
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda8;-><init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public updateState(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V
    .locals 1

    .line 81
    new-instance v0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
