.class public Lnet/kdt/pojavlaunch/multirt/Runtime;
.super Ljava/lang/Object;
.source "Runtime.java"


# instance fields
.field public final arch:Ljava/lang/String;

.field public final javaVersion:I

.field public final name:Ljava/lang/String;

.field public final versionString:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    const/4 p1, 0x0

    .line 12
    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->versionString:Ljava/lang/String;

    .line 13
    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->arch:Ljava/lang/String;

    const/4 p1, 0x0

    .line 14
    iput p1, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->javaVersion:I

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    .line 18
    iput-object p2, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->versionString:Ljava/lang/String;

    .line 19
    iput-object p3, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->arch:Ljava/lang/String;

    .line 20
    iput p4, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->javaVersion:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    if-eqz p1, :cond_2

    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 29
    :cond_1
    check-cast p1, Lnet/kdt/pojavlaunch/multirt/Runtime;

    .line 30
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public hashCode()I
    .locals 3

    .line 34
    iget-object v0, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {v1}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
