.class public final Lfr/spse/extended_view/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/spse/extended_view/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final ExtendedSpinner:[I

.field public static final ExtendedSpinner_drawableStart:I = 0x0

.field public static final ExtendedView:[I

.field public static final ExtendedView_drawableBottomIntegerScaling:I = 0x0

.field public static final ExtendedView_drawableBottomPadding:I = 0x1

.field public static final ExtendedView_drawableBottomSize:I = 0x2

.field public static final ExtendedView_drawableEndIntegerScaling:I = 0x3

.field public static final ExtendedView_drawableEndPadding:I = 0x4

.field public static final ExtendedView_drawableEndSize:I = 0x5

.field public static final ExtendedView_drawableStartIntegerScaling:I = 0x6

.field public static final ExtendedView_drawableStartPadding:I = 0x7

.field public static final ExtendedView_drawableStartSize:I = 0x8

.field public static final ExtendedView_drawableTopIntegerScaling:I = 0x9

.field public static final ExtendedView_drawableTopPadding:I = 0xa

.field public static final ExtendedView_drawableTopSize:I = 0xb


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x7f0400d5

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lfr/spse/extended_view/R$styleable;->ExtendedSpinner:[I

    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lfr/spse/extended_view/R$styleable;->ExtendedView:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0400cb
        0x7f0400cc
        0x7f0400cd
        0x7f0400cf
        0x7f0400d0
        0x7f0400d1
        0x7f0400d7
        0x7f0400d8
        0x7f0400d9
        0x7f0400dd
        0x7f0400de
        0x7f0400df
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
