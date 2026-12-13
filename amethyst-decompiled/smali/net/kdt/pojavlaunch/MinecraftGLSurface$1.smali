.class Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;
.super Ljava/lang/Object;
.source "MinecraftGLSurface.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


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

    .line 148
    iput-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;->val$isAlreadyRunning:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;->isCalled:Z

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 1

    .line 167
    sget-boolean p3, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-eqz p3, :cond_0

    invoke-static {}, Lorg/libsdl/app/SDLActivity;->getSDLSurface()Lorg/libsdl/app/SDLSurface;

    move-result-object p3

    sget-object p4, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget p4, p4, Landroid/util/DisplayMetrics;->widthPixels:I

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {p3, p1, p2, p4, v0}, Lorg/libsdl/app/SDLSurface;->surfaceChanged(Landroid/view/SurfaceHolder;III)V

    .line 168
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->refreshSize()V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 152
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;->isCalled:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 153
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mNativeSurface:Landroid/view/Surface;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/JREUtils;->setupBridgeWindow(Ljava/lang/Object;)V

    .line 154
    sget-boolean p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mNativeSurface:Landroid/view/Surface;

    invoke-static {p1}, Lorg/libsdl/app/SDLSurface;->setNativeSurface(Landroid/view/Surface;)V

    .line 155
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->refreshSize(Z)V

    return-void

    .line 158
    :cond_1
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;->isCalled:Z

    .line 160
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;->this$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iget-object v0, p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mNativeSurface:Landroid/view/Surface;

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->access$000(Lnet/kdt/pojavlaunch/MinecraftGLSurface;Landroid/view/Surface;)V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 180
    sget-boolean v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lorg/libsdl/app/SDLActivity;->getSDLSurface()Lorg/libsdl/app/SDLSurface;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/libsdl/app/SDLSurface;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    :cond_0
    return-void
.end method
