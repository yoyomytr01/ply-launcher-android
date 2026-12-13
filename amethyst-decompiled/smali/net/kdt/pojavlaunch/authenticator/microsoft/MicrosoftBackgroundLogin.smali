.class public Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;
.super Ljava/lang/Object;
.source "MicrosoftBackgroundLogin.java"


# static fields
.field private static final XSTS_ERRORS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final authTokenUrl:Ljava/lang/String; = "https://login.live.com/oauth20_token.srf"

.field private static final mcLoginUrl:Ljava/lang/String; = "https://api.minecraftservices.com/authentication/login_with_xbox"

.field private static final mcProfileUrl:Ljava/lang/String; = "https://api.minecraftservices.com/minecraft/profile"

.field private static final mcStoreUrl:Ljava/lang/String; = "https://api.minecraftservices.com/entitlements/mcstore"

.field private static final xblAuthUrl:Ljava/lang/String; = "https://user.auth.xboxlive.com/user/authenticate"

.field private static final xstsAuthUrl:Ljava/lang/String; = "https://xsts.auth.xboxlive.com/xsts/authorize"


# instance fields
.field public doesOwnGame:Z

.field public expiresAt:J

.field public hasProfile:Z

.field private final mAuthCode:Ljava/lang/String;

.field private final mIsRefresh:Z

.field public mcName:Ljava/lang/String;

.field public mcToken:Ljava/lang/String;

.field public mcUuid:Ljava/lang/String;

.field public msRefreshToken:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 50
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->XSTS_ERRORS:Ljava/util/Map;

    const-wide v1, 0x8015dc09L

    .line 51
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const v2, 0x7f1001f6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v1, 0x8015dc0bL

    .line 52
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const v2, 0x7f1001f7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v1, 0x8015dc0cL

    .line 53
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const v2, 0x7f1001f4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v3, 0x8015dc0dL

    .line 54
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v1, 0x8015dc0eL

    .line 55
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const v2, 0x7f1001f5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(ZLjava/lang/String;)V
    .locals 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->hasProfile:Z

    .line 67
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mIsRefresh:Z

    .line 68
    iput-object p2, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mAuthCode:Ljava/lang/String;

    return-void
.end method

.method private acquireMinecraftToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 240
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://api.minecraftservices.com/authentication/login_with_xbox"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 242
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 243
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "XBL3.0 x="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ";"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "identityToken"

    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 245
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 246
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p2

    check-cast p2, Ljava/net/HttpURLConnection;

    .line 247
    invoke-static {p2, p1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->setCommonProperties(Ljava/net/HttpURLConnection;Ljava/lang/String;)V

    .line 248
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->connect()V

    .line 250
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 251
    :try_start_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 252
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 254
    :cond_0
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v0, 0xc8

    if-lt p1, v0, :cond_1

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v0, 0x12c

    if-ge p1, v0, :cond_1

    .line 255
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    add-long/2addr v0, v2

    iput-wide v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->expiresAt:J

    .line 256
    new-instance p1, Lorg/json/JSONObject;

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 257
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 258
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "MC token: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "access_token"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "MicrosoftLogin"

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mcToken:Ljava/lang/String;

    .line 261
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 263
    :cond_1
    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->getResponseThrowable(Ljava/net/HttpURLConnection;)Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1

    :catchall_0
    move-exception p1

    if-eqz v0, :cond_2

    .line 250
    :try_start_1
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p1
.end method

.method private acquireXBLToken(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 164
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://user.auth.xboxlive.com/user/authenticate"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 166
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 167
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 168
    const-string v3, "AuthMethod"

    const-string v4, "RPS"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 169
    const-string v3, "SiteName"

    const-string/jumbo v4, "user.auth.xboxlive.com"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 170
    const-string v3, "RpsTicket"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 171
    const-string p1, "Properties"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 172
    const-string p1, "RelyingParty"

    const-string v2, "http://auth.xboxlive.com"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 173
    const-string p1, "TokenType"

    const-string v2, "JWT"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 175
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 176
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 177
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->setCommonProperties(Ljava/net/HttpURLConnection;Ljava/lang/String;)V

    .line 178
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    .line 180
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 181
    :try_start_0
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 182
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 183
    :cond_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v1, 0xc8

    if-lt p1, v1, :cond_1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v1, 0x12c

    if-ge p1, v1, :cond_1

    .line 184
    new-instance p1, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 185
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Xbl Token = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "Token"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MicrosoftLogin"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 190
    :cond_1
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->getResponseThrowable(Ljava/net/HttpURLConnection;)Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1

    :catchall_0
    move-exception p1

    if-eqz v1, :cond_2

    .line 180
    :try_start_1
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw p1
.end method

.method private acquireXsts(Ljava/lang/String;)[Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 196
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://xsts.auth.xboxlive.com/xsts/authorize"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 198
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 199
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 200
    const-string v3, "SandboxId"

    const-string v4, "RETAIL"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 201
    new-instance v3, Lorg/json/JSONArray;

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {v3, p1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string p1, "UserTokens"

    invoke-virtual {v2, p1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 202
    const-string p1, "Properties"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 203
    const-string p1, "RelyingParty"

    const-string v2, "rp://api.minecraftservices.com/"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 204
    const-string p1, "TokenType"

    const-string v2, "JWT"

    invoke-virtual {v1, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 206
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 207
    const-string v1, "MicroAuth"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 209
    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->setCommonProperties(Ljava/net/HttpURLConnection;Ljava/lang/String;)V

    .line 210
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    .line 213
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 214
    :try_start_0
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 215
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 217
    :cond_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v1, 0xc8

    const/4 v2, 0x0

    if-lt p1, v1, :cond_1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v1, 0x12c

    if-ge p1, v1, :cond_1

    .line 218
    new-instance p1, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 219
    const-string v1, "DisplayClaims"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string/jumbo v3, "xui"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string/jumbo v2, "uhs"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 220
    const-string v2, "Token"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 221
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Xbl Xsts = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; Uhs = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "MicrosoftLogin"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 225
    :cond_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v1, 0x191

    if-ne p1, v1, :cond_3

    .line 226
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    .line 227
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 228
    const-string v1, "XErr"

    const-wide/16 v3, -0x1

    invoke-virtual {v0, v1, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 229
    sget-object v3, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->XSTS_ERRORS:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_2

    .line 231
    new-instance v0, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {v0, v1, p1, v2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;-><init>(Ljava/lang/Throwable;I[Ljava/lang/Object;)V

    throw v0

    .line 233
    :cond_2
    new-instance v3, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;

    new-instance v4, Ljava/lang/RuntimeException;

    invoke-direct {v4, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const p1, 0x7f1001f8

    invoke-direct {v3, v4, p1, v0}, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;-><init>(Ljava/lang/Throwable;I[Ljava/lang/Object;)V

    throw v3

    .line 235
    :cond_3
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->getResponseThrowable(Ljava/net/HttpURLConnection;)Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1

    :catchall_0
    move-exception p1

    if-eqz v1, :cond_4

    .line 213
    :try_start_1
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_0
    throw p1
.end method

.method private checkMcProfile(Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .line 331
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://api.minecraftservices.com/minecraft/profile"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x5

    if-ge v2, v3, :cond_4

    .line 336
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;

    .line 337
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Bearer "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Authorization"

    invoke-virtual {v3, v5, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 339
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->connect()V

    .line 341
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xc8

    const-string v6, "MicrosoftLogin"

    if-lt v4, v5, :cond_0

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0x12c

    if-ge v4, v5, :cond_0

    .line 342
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    .line 343
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 344
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "profile:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 346
    const-string p1, "name"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 347
    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 348
    const-string v1, "(\\p{XDigit}{8})(\\p{XDigit}{4})(\\p{XDigit}{4})(\\p{XDigit}{4})(\\p{XDigit}+)"

    const-string v2, "$1-$2-$3-$4-$5"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 351
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->doesOwnGame:Z

    .line 352
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->hasProfile:Z

    .line 353
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UserName = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Uuid Minecraft = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    iput-object p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mcName:Ljava/lang/String;

    .line 356
    iput-object v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mcUuid:Ljava/lang/String;

    goto :goto_1

    .line 358
    :cond_0
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0x194

    if-ne v4, v5, :cond_1

    .line 359
    const-string p1, "It seems that this Microsoft Account does not have a Minecraft profile, checking for ownership."

    invoke-static {v6, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->hasProfile:Z

    goto :goto_1

    .line 362
    :cond_1
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0x191

    if-eq v4, v5, :cond_3

    const/4 v4, 0x4

    if-eq v2, v4, :cond_2

    const-wide/16 v3, 0x1

    shl-long/2addr v3, v2

    const-wide/16 v5, 0x1f4

    mul-long v3, v3, v5

    .line 368
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 366
    :cond_2
    invoke-direct {p0, v3}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->getResponseThrowable(Ljava/net/HttpURLConnection;)Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1

    .line 363
    :cond_3
    const-string p1, "You screwed up the auth code somewhere"

    invoke-static {v6, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    invoke-direct {p0, v3}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->getResponseThrowable(Ljava/net/HttpURLConnection;)Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1

    :cond_4
    :goto_1
    return-void
.end method

.method private static varargs convertToFormData([Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 403
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 404
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 405
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    const-string v2, "&"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 406
    :cond_0
    aget-object v2, p0, v1

    const-string v3, "UTF-8"

    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    .line 407
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v1, 0x1

    aget-object v2, p0, v2

    .line 408
    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 410
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private fetchOwnedItems(Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 269
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->hasProfile:Z

    if-eqz v0, :cond_0

    return-void

    .line 270
    :cond_0
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://api.minecraftservices.com/entitlements/mcstore"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    const/4 v4, 0x5

    if-ge v2, v4, :cond_3

    .line 276
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    check-cast v5, Ljava/net/HttpURLConnection;

    .line 277
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Bearer "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Authorization"

    invoke-virtual {v5, v7, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    invoke-virtual {v5, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 279
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->connect()V

    .line 280
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v7, 0xc8

    if-lt v6, v7, :cond_1

    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    const/16 v7, 0x12c

    if-ge v6, v7, :cond_1

    .line 281
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    .line 282
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_1

    :cond_1
    if-eq v2, v3, :cond_2

    const-wide/16 v3, 0x1

    shl-long/2addr v3, v2

    const-wide/16 v5, 0x1f4

    mul-long v3, v3, v5

    .line 287
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 285
    :cond_2
    invoke-direct {p0, v5}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->getResponseThrowable(Ljava/net/HttpURLConnection;)Ljava/lang/RuntimeException;

    move-result-object p1

    throw p1

    .line 275
    :cond_3
    const-string p1, ""

    .line 291
    :goto_1
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "signature"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 292
    const-string v0, "\\."

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    aget-object p1, p1, v0

    .line 294
    new-instance v2, Ljava/lang/String;

    .line 295
    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 298
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 299
    const-string v2, "entitlements"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v2, 0x0

    .line 300
    :goto_2
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_6

    .line 301
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, 0x3

    const/4 v8, 0x2

    sparse-switch v6, :sswitch_data_0

    goto/16 :goto_3

    :sswitch_0
    const-string v6, "game_minecraft_bedrock"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x3

    goto :goto_4

    :sswitch_1
    const-string v6, "product_minecraft"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x0

    goto :goto_4

    :sswitch_2
    const-string v6, "game_dungeons"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x7

    goto :goto_4

    :sswitch_3
    const-string v6, "product_dungeons"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x6

    goto :goto_4

    :sswitch_4
    const-string v6, "game_minecraft"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x1

    goto :goto_4

    :sswitch_5
    const-string v6, "product_game_pass_ultimate"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x5

    goto :goto_4

    :sswitch_6
    const-string v6, "product_minecraft_bedrock"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x2

    goto :goto_4

    :sswitch_7
    const-string v6, "product_game_pass_pc"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/4 v5, 0x4

    goto :goto_4

    :sswitch_8
    const-string v6, "game_legends"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x9

    goto :goto_4

    :sswitch_9
    const-string v6, "product_legends"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x8

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v5, -0x1

    :goto_4
    if-eqz v5, :cond_5

    if-eq v5, v0, :cond_5

    if-eq v5, v8, :cond_5

    if-eq v5, v7, :cond_5

    goto :goto_5

    .line 307
    :cond_5
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->doesOwnGame:Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_2

    .line 324
    :catch_1
    const-string p1, "MicrosoftLogin"

    const-string v0, "Either the Auth API was changed or this account does not own Minecraft! Assuming the latter."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->doesOwnGame:Z

    :cond_6
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6b356d4a -> :sswitch_9
        -0x6ab4a147 -> :sswitch_8
        -0x40537d1c -> :sswitch_7
        -0x1432907c -> :sswitch_6
        0x53a9082 -> :sswitch_5
        0x156e79a0 -> :sswitch_4
        0x1fec3e49 -> :sswitch_3
        0x2f84f2a6 -> :sswitch_2
        0x31f0a25d -> :sswitch_1
        0x496d53c7 -> :sswitch_0
    .end sparse-switch
.end method

.method private getResponseThrowable(Ljava/net/HttpURLConnection;)Ljava/lang/RuntimeException;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error code: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MicrosoftLogin"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0x1ad

    if-ne v0, v1, :cond_0

    .line 416
    new-instance p1, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const v1, 0x7f100143

    invoke-direct {p1, v1, v0}, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;-><init>(I[Ljava/lang/Object;)V

    return-object p1

    .line 418
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic lambda$notifyProgress$3(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;I)V
    .locals 0

    .line 376
    invoke-interface {p0, p1}, Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;->onLoginProgress(I)V

    return-void
.end method

.method static synthetic lambda$performLogin$0(Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/value/MinecraftAccount;)V
    .locals 0

    .line 112
    invoke-interface {p0, p1}, Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;->onLoginDone(Lnet/kdt/pojavlaunch/value/MinecraftAccount;)V

    return-void
.end method

.method static synthetic lambda$performLogin$1(Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;Ljava/lang/Exception;)V
    .locals 0

    .line 118
    invoke-interface {p0, p1}, Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;->onLoginError(Ljava/lang/Throwable;)V

    return-void
.end method

.method private notifyProgress(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 376
    new-instance v0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1, p2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;I)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    mul-int/lit8 p2, p2, 0x14

    .line 378
    const-string p1, "authenticate_microsoft"

    invoke-static {p1, p2}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;I)V

    return-void
.end method

.method private static setCommonProperties(Ljava/net/HttpURLConnection;Ljava/lang/String;)V
    .locals 2

    .line 384
    const-string v0, "Content-Type"

    const-string v1, "application/json"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    const-string v0, "Accept"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    const-string v0, "charset"

    const-string/jumbo v1, "utf-8"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    :try_start_0
    const-string v0, "Content-Length"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    array-length p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    const-string p1, "POST"

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/net/ProtocolException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 391
    const-string v0, "MicrosoftAuth"

    invoke-virtual {p1}, Ljava/net/ProtocolException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/4 p1, 0x0

    .line 393
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const/4 p1, 0x1

    .line 394
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 395
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    return-void
.end method


# virtual methods
.method public acquireAccessToken(ZLjava/lang/String;)Ljava/lang/String;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v0, p1

    .line 125
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://login.live.com/oauth20_token.srf"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 126
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "isRefresh="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", authCode= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v15, "MicrosoftLogin"

    invoke-static {v15, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    const-string v3, "refresh_token"

    if-eqz v0, :cond_0

    move-object v7, v3

    goto :goto_0

    :cond_0
    const-string v5, "code"

    move-object v7, v5

    :goto_0
    if-eqz v0, :cond_1

    move-object v10, v3

    goto :goto_1

    .line 131
    :cond_1
    const-string v0, "authorization_code"

    move-object v10, v0

    :goto_1
    const-string v13, "scope"

    const-string v14, "service::user.auth.xboxlive.com::MBI_SSL"

    const-string v5, "client_id"

    const-string v6, "00000000402b5328"

    const-string v9, "grant_type"

    const-string v11, "redirect_url"

    const-string v12, "https://login.live.com/oauth20_desktop.srf"

    move-object/from16 v8, p2

    filled-new-array/range {v5 .. v14}, [Ljava/lang/String;

    move-result-object v0

    .line 128
    invoke-static {v0}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->convertToFormData([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 136
    const-string v4, "MicroAuth"

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 140
    const-string v4, "Content-Type"

    const-string v5, "application/x-www-form-urlencoded"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const-string v4, "charset"

    const-string/jumbo v5, "utf-8"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    array-length v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "Content-Length"

    invoke-virtual {v2, v5, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const-string v4, "POST"

    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 144
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const/4 v4, 0x1

    .line 145
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 146
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 147
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->connect()V

    .line 148
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    .line 149
    :try_start_0
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_2

    .line 150
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 151
    :cond_2
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v4, 0xc8

    if-lt v0, v4, :cond_3

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v4, 0x12c

    if-ge v0, v4, :cond_3

    .line 152
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-static {v4}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 153
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->msRefreshToken:Ljava/lang/String;

    .line 154
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 155
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Acess Token = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "access_token"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 159
    :cond_3
    invoke-direct {v1, v2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->getResponseThrowable(Ljava/net/HttpURLConnection;)Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v4, :cond_4

    .line 148
    :try_start_1
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw v2
.end method

.method synthetic lambda$performLogin$2$net-kdt-pojavlaunch-authenticator-microsoft-MicrosoftBackgroundLogin(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;)V
    .locals 5

    .line 0
    const/4 v0, 0x1

    .line 77
    :try_start_0
    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->notifyProgress(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;I)V

    .line 78
    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mIsRefresh:Z

    iget-object v2, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mAuthCode:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->acquireAccessToken(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    .line 79
    invoke-direct {p0, p1, v2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->notifyProgress(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;I)V

    .line 80
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->acquireXBLToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    .line 81
    invoke-direct {p0, p1, v2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->notifyProgress(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;I)V

    .line 82
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->acquireXsts(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    .line 83
    invoke-direct {p0, p1, v2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->notifyProgress(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;I)V

    const/4 v2, 0x0

    .line 84
    aget-object v3, v1, v2

    aget-object v4, v1, v0

    invoke-direct {p0, v3, v4}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->acquireMinecraftToken(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x5

    .line 85
    invoke-direct {p0, p1, v4}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->notifyProgress(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;I)V

    .line 86
    invoke-direct {p0, v3}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->checkMcProfile(Ljava/lang/String;)V

    .line 87
    invoke-direct {p0, v3}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->fetchOwnedItems(Ljava/lang/String;)V

    .line 89
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->hasProfile:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->doesOwnGame:Z

    if-nez p1, :cond_0

    goto :goto_0

    .line 90
    :cond_0
    new-instance p1, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;

    new-array p2, v2, [Ljava/lang/Object;

    const v0, 0x7f100145

    invoke-direct {p1, v0, p2}, Lnet/kdt/pojavlaunch/authenticator/microsoft/PresentedException;-><init>(I[Ljava/lang/Object;)V

    throw p1

    .line 91
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->doesOwnGame:Z

    if-nez p1, :cond_2

    .line 92
    const-string p1, "Demo.Player"

    iput-object p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mcName:Ljava/lang/String;

    .line 93
    const-string p1, "00000000-0000-0000-0000-000000000000"

    iput-object p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mcUuid:Ljava/lang/String;

    goto :goto_1

    .line 94
    :cond_2
    iget-object p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mcName:Ljava/lang/String;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mcUuid:Ljava/lang/String;

    if-eqz p1, :cond_4

    .line 97
    :goto_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mcName:Ljava/lang/String;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->load(Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    move-result-object p1

    if-nez p1, :cond_3

    .line 98
    new-instance p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;-><init>()V

    .line 99
    :cond_3
    aget-object v1, v1, v2

    iput-object v1, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->xuid:Ljava/lang/String;

    .line 100
    const-string v1, "0"

    iput-object v1, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->clientToken:Ljava/lang/String;

    .line 101
    iput-object v3, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->accessToken:Ljava/lang/String;

    .line 102
    iget-object v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mcName:Ljava/lang/String;

    iput-object v1, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    .line 103
    iget-object v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->mcUuid:Ljava/lang/String;

    iput-object v1, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->profileId:Ljava/lang/String;

    .line 104
    iput-boolean v0, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isMicrosoft:Z

    .line 105
    iget-object v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->msRefreshToken:Ljava/lang/String;

    iput-object v0, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->msaRefreshToken:Ljava/lang/String;

    .line 106
    iget-wide v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->expiresAt:J

    iput-wide v0, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->expiresAt:J

    .line 107
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->updateSkinFace()V

    .line 108
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->save()Ljava/lang/String;

    if-eqz p2, :cond_5

    .line 112
    new-instance v0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2, p1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/value/MinecraftAccount;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 95
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "This should never happen, please report this as a bug"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 116
    const-string p2, "MicroAuth"

    const-string v0, "Exception thrown during authentication"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz p3, :cond_5

    .line 118
    new-instance p2, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda1;

    invoke-direct {p2, p3, p1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;Ljava/lang/Exception;)V

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 120
    :cond_5
    :goto_2
    const-string p1, "authenticate_microsoft"

    invoke-static {p1}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    return-void
.end method

.method public performLogin(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;)V
    .locals 2

    .line 75
    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;-><init>(Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
