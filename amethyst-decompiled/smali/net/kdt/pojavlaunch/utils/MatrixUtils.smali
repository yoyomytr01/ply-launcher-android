.class public Lnet/kdt/pojavlaunch/utils/MatrixUtils;
.super Ljava/lang/Object;
.source "MatrixUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createInOutDecodeRect(Landroid/graphics/Matrix;)[F
    .locals 0

    .line 121
    invoke-virtual {p0}, Landroid/graphics/Matrix;->isIdentity()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const/16 p0, 0x8

    .line 124
    new-array p0, p0, [F

    return-object p0
.end method

.method public static inverse(Landroid/graphics/Matrix;Landroid/graphics/Matrix;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 140
    invoke-virtual {p0, p1}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x9

    .line 141
    new-array v0, v0, [F

    .line 142
    invoke-virtual {p0, v0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 143
    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->inverseMatrix([F)V

    .line 144
    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->setValues([F)V

    return-void
.end method

.method private static inverseMatrix([F)V
    .locals 24

    const/4 v0, 0x0

    .line 149
    aget v1, p0, v0

    const/4 v2, 0x4

    aget v3, p0, v2

    const/16 v4, 0x8

    aget v5, p0, v4

    mul-float v6, v3, v5

    const/4 v7, 0x5

    aget v8, p0, v7

    const/4 v9, 0x7

    aget v10, p0, v9

    mul-float v11, v8, v10

    sub-float/2addr v6, v11

    mul-float v6, v6, v1

    const/4 v11, 0x1

    aget v12, p0, v11

    const/4 v13, 0x3

    aget v14, p0, v13

    mul-float v15, v14, v5

    const/16 v16, 0x6

    aget v17, p0, v16

    mul-float v18, v8, v17

    sub-float v15, v15, v18

    mul-float v15, v15, v12

    sub-float/2addr v6, v15

    const/4 v15, 0x2

    aget v18, p0, v15

    mul-float v19, v14, v10

    mul-float v20, v3, v17

    sub-float v19, v19, v20

    mul-float v19, v19, v18

    add-float v6, v6, v19

    const/16 v19, 0x0

    cmpl-float v19, v6, v19

    if-eqz v19, :cond_0

    const/high16 v19, 0x3f800000    # 1.0f

    div-float v19, v19, v6

    mul-float v6, v3, v5

    mul-float v20, v8, v10

    sub-float v6, v6, v20

    mul-float v20, v18, v10

    mul-float v21, v12, v5

    sub-float v20, v20, v21

    mul-float v21, v12, v8

    mul-float v22, v18, v3

    sub-float v21, v21, v22

    mul-float v22, v8, v17

    mul-float v23, v14, v5

    sub-float v22, v22, v23

    mul-float v5, v5, v1

    mul-float v23, v18, v17

    sub-float v5, v5, v23

    mul-float v18, v18, v14

    mul-float v8, v8, v1

    sub-float v18, v18, v8

    mul-float v8, v14, v10

    mul-float v23, v3, v17

    sub-float v8, v8, v23

    mul-float v17, v17, v12

    mul-float v10, v10, v1

    sub-float v17, v17, v10

    mul-float v1, v1, v3

    mul-float v12, v12, v14

    sub-float/2addr v1, v12

    mul-float v6, v6, v19

    .line 168
    aput v6, p0, v0

    mul-float v20, v20, v19

    .line 169
    aput v20, p0, v11

    mul-float v21, v21, v19

    .line 170
    aput v21, p0, v15

    mul-float v22, v22, v19

    .line 171
    aput v22, p0, v13

    mul-float v5, v5, v19

    .line 172
    aput v5, p0, v2

    mul-float v18, v18, v19

    .line 173
    aput v18, p0, v7

    mul-float v8, v8, v19

    .line 174
    aput v8, p0, v16

    mul-float v17, v17, v19

    .line 175
    aput v17, p0, v9

    mul-float v1, v1, v19

    .line 176
    aput v1, p0, v4

    return-void

    .line 154
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Matrix is not invertible"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readOutputRect([FLandroid/graphics/Rect;)V
    .locals 1

    const/4 v0, 0x4

    .line 114
    aget v0, p0, v0

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->left:I

    const/4 v0, 0x5

    .line 115
    aget v0, p0, v0

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->top:I

    const/4 v0, 0x6

    .line 116
    aget v0, p0, v0

    float-to-int v0, v0

    iput v0, p1, Landroid/graphics/Rect;->right:I

    const/4 v0, 0x7

    .line 117
    aget p0, p0, v0

    float-to-int p0, p0

    iput p0, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method private static readOutputRect([FLandroid/graphics/RectF;)V
    .locals 1

    const/4 v0, 0x4

    .line 107
    aget v0, p0, v0

    iput v0, p1, Landroid/graphics/RectF;->left:F

    const/4 v0, 0x5

    .line 108
    aget v0, p0, v0

    iput v0, p1, Landroid/graphics/RectF;->top:F

    const/4 v0, 0x6

    .line 109
    aget v0, p0, v0

    iput v0, p1, Landroid/graphics/RectF;->right:F

    const/4 v0, 0x7

    .line 110
    aget p0, p0, v0

    iput p0, p1, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method private static transformPoints([FLandroid/graphics/Matrix;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v2, 0x4

    move-object v0, p1

    move-object v1, p0

    move-object v3, p0

    .line 128
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Matrix;->mapPoints([FI[FII)V

    return-void
.end method

.method public static transformRect(Landroid/graphics/Rect;Landroid/graphics/Matrix;)V
    .locals 0

    .line 17
    invoke-static {p0, p0, p1}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->transformRect(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Matrix;)V

    return-void
.end method

.method public static transformRect(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Matrix;)V
    .locals 1

    .line 68
    invoke-static {p2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->createInOutDecodeRect(Landroid/graphics/Matrix;)[F

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 70
    :cond_0
    invoke-static {v0, p0}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->writeInputRect([FLandroid/graphics/Rect;)V

    .line 71
    invoke-static {v0, p2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->transformPoints([FLandroid/graphics/Matrix;)V

    .line 72
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->readOutputRect([FLandroid/graphics/Rect;)V

    return-void
.end method

.method public static transformRect(Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 1

    .line 53
    invoke-static {p2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->createInOutDecodeRect(Landroid/graphics/Matrix;)[F

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 55
    :cond_0
    invoke-static {v0, p0}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->writeInputRect([FLandroid/graphics/Rect;)V

    .line 56
    invoke-static {v0, p2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->transformPoints([FLandroid/graphics/Matrix;)V

    .line 57
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->readOutputRect([FLandroid/graphics/RectF;)V

    return-void
.end method

.method public static transformRect(Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 0

    .line 27
    invoke-static {p0, p0, p1}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->transformRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix;)V

    return-void
.end method

.method public static transformRect(Landroid/graphics/RectF;Landroid/graphics/Rect;Landroid/graphics/Matrix;)V
    .locals 1

    .line 38
    invoke-static {p2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->createInOutDecodeRect(Landroid/graphics/Matrix;)[F

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 40
    :cond_0
    invoke-static {v0, p0}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->writeInputRect([FLandroid/graphics/RectF;)V

    .line 41
    invoke-static {v0, p2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->transformPoints([FLandroid/graphics/Matrix;)V

    .line 42
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->readOutputRect([FLandroid/graphics/Rect;)V

    return-void
.end method

.method public static transformRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix;)V
    .locals 1

    .line 83
    invoke-static {p2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->createInOutDecodeRect(Landroid/graphics/Matrix;)[F

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 85
    :cond_0
    invoke-static {v0, p0}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->writeInputRect([FLandroid/graphics/RectF;)V

    .line 86
    invoke-static {v0, p2}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->transformPoints([FLandroid/graphics/Matrix;)V

    .line 87
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/utils/MatrixUtils;->readOutputRect([FLandroid/graphics/RectF;)V

    return-void
.end method

.method private static writeInputRect([FLandroid/graphics/Rect;)V
    .locals 2

    .line 100
    iget v0, p1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    const/4 v1, 0x0

    aput v0, p0, v1

    .line 101
    iget v0, p1, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    const/4 v1, 0x1

    aput v0, p0, v1

    .line 102
    iget v0, p1, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    const/4 v1, 0x2

    aput v0, p0, v1

    .line 103
    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    const/4 v0, 0x3

    aput p1, p0, v0

    return-void
.end method

.method private static writeInputRect([FLandroid/graphics/RectF;)V
    .locals 2

    const/4 v0, 0x0

    .line 93
    iget v1, p1, Landroid/graphics/RectF;->left:F

    aput v1, p0, v0

    const/4 v0, 0x1

    .line 94
    iget v1, p1, Landroid/graphics/RectF;->top:F

    aput v1, p0, v0

    const/4 v0, 0x2

    .line 95
    iget v1, p1, Landroid/graphics/RectF;->right:F

    aput v1, p0, v0

    const/4 v0, 0x3

    .line 96
    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    aput p1, p0, v0

    return-void
.end method
