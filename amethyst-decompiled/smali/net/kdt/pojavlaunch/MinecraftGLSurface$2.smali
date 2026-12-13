.class Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;
.super Ljava/lang/Object;
.source "MinecraftGLSurface.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/MinecraftGLSurface;->start(ZLnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private isCalled:Z

.field final synthetic this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

.field final synthetic val$isAlreadyRunning:Z


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 191
    iput-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->val$isAlreadyRunning:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 192
    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->isCalled:Z

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 195
    iget-object p2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    new-instance p3, Landroid/view/Surface;

    invoke-direct {p3, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p3, p2, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mNativeSurface:Landroid/view/Surface;

    .line 196
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mNativeSurface:Landroid/view/Surface;

    iget-object p3, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {p3}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getParent()Landroid/view/ViewParent;

    move-result-object p3

    check-cast p3, Landroid/view/ViewGroup;

    invoke-static {p1, p2, p3}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->access$100(Landroid/content/Context;Landroid/view/Surface;Landroid/view/ViewGroup;)V

    .line 197
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->isCalled:Z

    if-eqz p1, :cond_1

    .line 198
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mNativeSurface:Landroid/view/Surface;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/JREUtils;->setupBridgeWindow(Ljava/lang/Object;)V

    .line 199
    sget-boolean p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mNativeSurface:Landroid/view/Surface;

    invoke-static {p1}, Lorg/libsdl/app/SDLSurface;->setNativeSurface(Landroid/view/Surface;)V

    :cond_0
    return-void

    :cond_1
    const/4 p1, 0x1

    .line 202
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->isCalled:Z

    .line 204
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iget-object p2, p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mNativeSurface:Landroid/view/Surface;

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->access$000(Lnet/kdt/pojavlaunch/MinecraftGLSurface;Landroid/view/Surface;)V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 1

    .line 222
    sget-boolean p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-eqz p1, :cond_0

    invoke-static {}, Lorg/libsdl/app/SDLActivity;->getSDLSurface()Lorg/libsdl/app/SDLSurface;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lorg/libsdl/app/SDLSurface;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 2

    .line 211
    sget-boolean p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-eqz p1, :cond_0

    invoke-static {}, Lorg/libsdl/app/SDLActivity;->getSDLSurface()Lorg/libsdl/app/SDLSurface;

    move-result-object p1

    sget-object p2, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    sget-object p3, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget p3, p3, Landroid/util/DisplayMetrics;->heightPixels:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, p2, p3}, Lorg/libsdl/app/SDLSurface;->surfaceChanged(Landroid/view/SurfaceHolder;III)V

    .line 212
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->refreshSize()V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method
