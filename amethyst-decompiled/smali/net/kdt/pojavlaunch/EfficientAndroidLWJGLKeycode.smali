.class public Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;
.super Ljava/lang/Object;
.source "EfficientAndroidLWJGLKeycode.java"


# static fields
.field private static final KEYCODE_COUNT:I = 0x6a

.field private static androidKeyNameArray:[Ljava/lang/String;

.field private static final buffer:[C

.field private static final mKcm:Landroid/view/KeyCharacterMap;

.field private static mTmpCount:I

.field private static final sAndroidKeycodes:[I

.field private static final sLwjglKeycodes:[S

.field private static final sLwjglKeycodesReversed:[I


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const/16 v0, 0x6a

    .line 18
    new-array v1, v0, [I

    sput-object v1, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sAndroidKeycodes:[I

    const/16 v1, 0x15c

    .line 19
    new-array v1, v1, [I

    sput-object v1, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sLwjglKeycodesReversed:[I

    .line 20
    new-array v0, v0, [S

    sput-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sLwjglKeycodes:[S

    const/4 v0, -0x1

    .line 23
    invoke-static {v0}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->mKcm:Landroid/view/KeyCharacterMap;

    const/4 v0, 0x0

    .line 30
    invoke-static {v0, v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/4 v0, 0x3

    const/16 v1, 0x10c

    .line 31
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/4 v0, 0x4

    const/16 v2, 0x100

    .line 33
    invoke-static {v0, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/4 v0, 0x7

    const/16 v3, 0x30

    .line 36
    invoke-static {v0, v3}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x8

    const/16 v4, 0x31

    .line 37
    invoke-static {v0, v4}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x9

    const/16 v5, 0x32

    .line 38
    invoke-static {v0, v5}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0xa

    const/16 v6, 0x33

    .line 39
    invoke-static {v0, v6}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0xb

    const/16 v7, 0x34

    .line 40
    invoke-static {v0, v7}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0xc

    const/16 v8, 0x35

    .line 41
    invoke-static {v0, v8}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0xd

    const/16 v9, 0x36

    .line 42
    invoke-static {v0, v9}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0xe

    const/16 v10, 0x37

    .line 43
    invoke-static {v0, v10}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0xf

    const/16 v11, 0x38

    .line 44
    invoke-static {v0, v11}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x10

    const/16 v12, 0x39

    .line 45
    invoke-static {v0, v12}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x12

    .line 47
    invoke-static {v0, v6}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x13

    const/16 v13, 0x109

    .line 50
    invoke-static {v0, v13}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x14

    const/16 v13, 0x108

    .line 51
    invoke-static {v0, v13}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x15

    const/16 v13, 0x107

    .line 52
    invoke-static {v0, v13}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x16

    const/16 v13, 0x106

    .line 53
    invoke-static {v0, v13}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x1d

    const/16 v13, 0x41

    .line 56
    invoke-static {v0, v13}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x1e

    const/16 v13, 0x42

    .line 57
    invoke-static {v0, v13}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x1f

    const/16 v14, 0x43

    .line 58
    invoke-static {v0, v14}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x20

    const/16 v15, 0x44

    .line 59
    invoke-static {v0, v15}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x21

    const/16 v2, 0x45

    .line 60
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x22

    const/16 v2, 0x46

    .line 61
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x23

    const/16 v2, 0x47

    .line 62
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x24

    const/16 v2, 0x48

    .line 63
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x25

    const/16 v2, 0x49

    .line 64
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x26

    const/16 v2, 0x4a

    .line 65
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x27

    const/16 v2, 0x4b

    .line 66
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x28

    const/16 v2, 0x4c

    .line 67
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x29

    const/16 v2, 0x4d

    .line 68
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x2a

    const/16 v2, 0x4e

    .line 69
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x2b

    const/16 v2, 0x4f

    .line 70
    invoke-static {v1, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x50

    const/16 v2, 0x2c

    .line 71
    invoke-static {v2, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x2d

    const/16 v15, 0x51

    .line 72
    invoke-static {v1, v15}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x2e

    const/16 v15, 0x52

    .line 73
    invoke-static {v1, v15}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x2f

    const/16 v15, 0x53

    .line 74
    invoke-static {v1, v15}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x54

    .line 75
    invoke-static {v3, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x55

    .line 76
    invoke-static {v4, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x56

    .line 77
    invoke-static {v5, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x57

    .line 78
    invoke-static {v6, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x58

    .line 79
    invoke-static {v7, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x59

    .line 80
    invoke-static {v8, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x5a

    .line 81
    invoke-static {v9, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    .line 84
    invoke-static {v10, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x2e

    .line 85
    invoke-static {v11, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x156

    .line 88
    invoke-static {v12, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x3a

    const/16 v3, 0x15a

    .line 89
    invoke-static {v1, v3}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x3b

    const/16 v3, 0x154

    .line 92
    invoke-static {v1, v3}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x3c

    const/16 v3, 0x158

    .line 93
    invoke-static {v1, v3}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x102

    const/16 v3, 0x3d

    .line 95
    invoke-static {v3, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v1, 0x3e

    .line 96
    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x101

    .line 97
    invoke-static {v13, v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x103

    .line 98
    invoke-static {v14, v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x60

    const/16 v1, 0x44

    .line 99
    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x2d

    const/16 v1, 0x45

    .line 100
    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x46

    .line 101
    invoke-static {v0, v3}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x47

    const/16 v1, 0x5b

    .line 102
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x48

    const/16 v1, 0x5d

    .line 103
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x49

    const/16 v1, 0x5c

    .line 104
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x4a

    const/16 v1, 0x3b

    .line 105
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x4b

    const/16 v1, 0x27

    .line 106
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x4c

    const/16 v1, 0x2f

    .line 107
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x4d

    .line 108
    invoke-static {v0, v5}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x51

    const/16 v1, 0x14e

    .line 110
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x5c

    const/16 v1, 0x10a

    .line 113
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x5d

    const/16 v1, 0x10b

    .line 114
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x6f

    const/16 v1, 0x100

    .line 116
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x71

    const/16 v1, 0x155

    .line 119
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x72

    const/16 v1, 0x159

    .line 120
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x73

    const/16 v1, 0x118

    .line 122
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x79

    const/16 v1, 0x11c

    .line 123
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x7a

    const/16 v1, 0x10c

    .line 124
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x7b

    const/16 v1, 0x10d

    .line 125
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x7c

    const/16 v1, 0x104

    .line 126
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x83

    const/16 v1, 0x122

    .line 130
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x84

    const/16 v1, 0x123

    .line 131
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x85

    const/16 v1, 0x124

    .line 132
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x86

    const/16 v1, 0x125

    .line 133
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x87

    const/16 v1, 0x126

    .line 134
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x88

    const/16 v1, 0x127

    .line 135
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x89

    const/16 v1, 0x128

    .line 136
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x8a

    const/16 v1, 0x129

    .line 137
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x8b

    const/16 v1, 0x12a

    .line 138
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x8c

    const/16 v1, 0x12b

    .line 139
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x8d

    const/16 v1, 0x12c

    .line 140
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x8e

    const/16 v1, 0x12d

    .line 141
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x8f

    const/16 v1, 0x11a

    .line 144
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x90

    const/16 v1, 0x140

    .line 145
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x91

    const/16 v1, 0x141

    .line 146
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x92

    const/16 v1, 0x142

    .line 147
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x93

    const/16 v1, 0x143

    .line 148
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x94

    const/16 v1, 0x144

    .line 149
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x95

    const/16 v1, 0x145

    .line 150
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x96

    const/16 v1, 0x146

    .line 151
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x97

    const/16 v1, 0x147

    .line 152
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x98

    const/16 v1, 0x148

    .line 153
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x99

    const/16 v1, 0x149

    .line 154
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x9a

    const/16 v1, 0x14b

    .line 155
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x9b

    const/16 v1, 0x14c

    .line 156
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x9c

    const/16 v1, 0x14d

    .line 157
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x9d

    const/16 v1, 0x14e

    .line 158
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x9e

    const/16 v1, 0x14a

    .line 159
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0x9f

    .line 160
    invoke-static {v0, v2}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0xa0

    const/16 v1, 0x14f

    .line 161
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/16 v0, 0xa1

    .line 162
    invoke-static {v0, v3}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->add(IS)V

    const/4 v0, 0x1

    .line 235
    new-array v0, v0, [C

    sput-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->buffer:[C

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(IS)V
    .locals 2

    .line 268
    sget-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sAndroidKeycodes:[I

    sget v1, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->mTmpCount:I

    aput p0, v0, v1

    .line 269
    sget-object p0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sLwjglKeycodes:[S

    aput-short p1, p0, v1

    .line 270
    sget-object p0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sLwjglKeycodesReversed:[I

    aput v1, p0, p1

    add-int/lit8 v1, v1, 0x1

    .line 271
    sput v1, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->mTmpCount:I

    return-void
.end method

.method public static containsIndex(I)Z
    .locals 0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static execKey(Landroid/view/KeyEvent;I)V
    .locals 3

    .line 183
    invoke-virtual {p0}, Landroid/view/KeyEvent;->isAltPressed()Z

    move-result v0

    sput-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->holdingAlt:Z

    .line 184
    invoke-virtual {p0}, Landroid/view/KeyEvent;->isCapsLockOn()Z

    move-result v0

    sput-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->holdingCapslock:Z

    .line 185
    invoke-virtual {p0}, Landroid/view/KeyEvent;->isCtrlPressed()Z

    move-result v0

    sput-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->holdingCtrl:Z

    .line 186
    invoke-virtual {p0}, Landroid/view/KeyEvent;->isNumLockOn()Z

    move-result v0

    sput-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->holdingNumlock:Z

    .line 187
    invoke-virtual {p0}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v0

    sput-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->holdingShift:Z

    .line 189
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDisplayLabel()C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 190
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    int-to-char v0, v0

    .line 192
    invoke-static {p1}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getValueByIndex(I)S

    move-result p1

    .line 195
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result v2

    .line 196
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    .line 191
    :goto_1
    invoke-static {p1, v0, v1, v2, p0}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(ICIIZ)V

    return-void
.end method

.method public static execKeyIndex(I)V
    .locals 0

    .line 201
    invoke-static {p0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getValueByIndex(I)S

    move-result p0

    invoke-static {p0}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(I)V

    return-void
.end method

.method public static generateKeyName()[Ljava/lang/String;
    .locals 5

    .line 172
    sget-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->androidKeyNameArray:[Ljava/lang/String;

    if-nez v0, :cond_0

    .line 173
    sget-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sAndroidKeycodes:[I

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->androidKeyNameArray:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 174
    :goto_0
    sget-object v1, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->androidKeyNameArray:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 175
    sget-object v2, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sAndroidKeycodes:[I

    aget v2, v2, v0

    invoke-static {v2}, Landroid/view/KeyEvent;->keyCodeToString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "KEYCODE_"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 178
    :cond_0
    sget-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->androidKeyNameArray:[Ljava/lang/String;

    return-object v0
.end method

.method public static getAndroidKeycode(C)I
    .locals 2

    .line 243
    sget-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->buffer:[C

    const/4 v1, 0x0

    aput-char p0, v0, v1

    .line 244
    sget-object p0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->mKcm:Landroid/view/KeyCharacterMap;

    invoke-virtual {p0, v0}, Landroid/view/KeyCharacterMap;->getEvents([C)[Landroid/view/KeyEvent;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 245
    array-length v0, p0

    if-lez v0, :cond_0

    .line 246
    aget-object p0, p0, v1

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    :cond_0
    return v1
.end method

.method public static getAndroidKeycode(I)I
    .locals 2

    const/16 v0, 0x32

    if-ne p0, v0, :cond_0

    const/16 p0, 0x9

    return p0

    :cond_0
    const/16 v0, 0x33

    if-ne p0, v0, :cond_1

    const/16 p0, 0xa

    return p0

    .line 232
    :cond_1
    sget-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sAndroidKeycodes:[I

    sget-object v1, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sLwjglKeycodesReversed:[I

    aget p0, v1, p0

    aget p0, v0, p0

    return p0
.end method

.method public static getIndexByKey(I)I
    .locals 1

    .line 255
    sget-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sAndroidKeycodes:[I

    invoke-static {v0, p0}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p0

    return p0
.end method

.method public static getIndexByValue(I)I
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 261
    :goto_0
    sget-object v2, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sLwjglKeycodes:[S

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 262
    aget-short v2, v2, v1

    if-ne v2, p0, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static getLwjglChar(I)C
    .locals 4

    .line 212
    sget-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->mKcm:Landroid/view/KeyCharacterMap;

    invoke-static {p0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getAndroidKeycode(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/KeyCharacterMap;->getDisplayLabel(I)C

    move-result p0

    .line 213
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result v0

    .line 214
    invoke-static {p0}, Ljava/lang/Character;->isLetter(C)Z

    move-result v1

    if-eqz v1, :cond_2

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    :cond_1
    xor-int v0, v1, v2

    if-eqz v0, :cond_2

    .line 218
    invoke-static {p0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p0

    :cond_2
    return p0
.end method

.method public static getValueByIndex(I)S
    .locals 1

    .line 251
    sget-object v0, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->sLwjglKeycodes:[S

    aget-short p0, v0, p0

    return p0
.end method
