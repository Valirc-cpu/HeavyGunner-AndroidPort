.class public Lcom/com2us/wrapper/WrapperHttp;
.super Ljava/lang/Object;
.source "WrapperHttp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/wrapper/WrapperHttp$RequestMethod;
    }
.end annotation


# static fields
.field public static final STATUS_CALLBACK:I = 0x2

.field public static final STATUS_CONNECT:I = 0x1

.field public static final STATUS_DISCONNECT:I = 0x3

.field public static final STATUS_ERROR:I = -0x1

.field public static final STATUS_INIT:I


# instance fields
.field private builderReceiveMessage:Ljava/lang/StringBuilder;

.field private conn:Ljava/net/HttpURLConnection;

.field private eRequestMethod:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

.field private iHttpStatus:I

.field private iReadStatus:I

.field private iTimeout:I

.field private requestPropertyMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private strPostMessage:Ljava/lang/String;

.field private targetURL:Ljava/net/URL;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    sget-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->GET:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->eRequestMethod:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    .line 32
    iput-object v1, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    .line 34
    iput-object v1, p0, Lcom/com2us/wrapper/WrapperHttp;->builderReceiveMessage:Ljava/lang/StringBuilder;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->requestPropertyMap:Ljava/util/HashMap;

    .line 37
    const/16 v0, 0x1388

    iput v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iTimeout:I

    .line 38
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/URL;
    .locals 1

    .prologue
    .line 377
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->targetURL:Ljava/net/URL;

    return-object v0
.end method

.method static synthetic access$1(Lcom/com2us/wrapper/WrapperHttp;Ljava/net/HttpURLConnection;)V
    .locals 0

    .prologue
    .line 376
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    return-void
.end method

.method static synthetic access$10(Lcom/com2us/wrapper/WrapperHttp;I)V
    .locals 0

    .prologue
    .line 382
    iput p1, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    return-void
.end method

.method static synthetic access$11(Lcom/com2us/wrapper/WrapperHttp;)I
    .locals 1

    .prologue
    .line 381
    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iReadStatus:I

    return v0
.end method

.method static synthetic access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;
    .locals 1

    .prologue
    .line 376
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method static synthetic access$3(Lcom/com2us/wrapper/WrapperHttp;)Lcom/com2us/wrapper/WrapperHttp$RequestMethod;
    .locals 1

    .prologue
    .line 384
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->eRequestMethod:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    return-object v0
.end method

.method static synthetic access$4(Lcom/com2us/wrapper/WrapperHttp;)Ljava/util/HashMap;
    .locals 1

    .prologue
    .line 380
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->requestPropertyMap:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$5(Lcom/com2us/wrapper/WrapperHttp;)I
    .locals 1

    .prologue
    .line 385
    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iTimeout:I

    return v0
.end method

.method static synthetic access$6(Lcom/com2us/wrapper/WrapperHttp;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 386
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->strPostMessage:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$7(Lcom/com2us/wrapper/WrapperHttp;Ljava/lang/StringBuilder;)V
    .locals 0

    .prologue
    .line 387
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperHttp;->builderReceiveMessage:Ljava/lang/StringBuilder;

    return-void
.end method

.method static synthetic access$8(Lcom/com2us/wrapper/WrapperHttp;)Ljava/lang/StringBuilder;
    .locals 1

    .prologue
    .line 387
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->builderReceiveMessage:Ljava/lang/StringBuilder;

    return-object v0
.end method

.method static synthetic access$9(Lcom/com2us/wrapper/WrapperHttp;I)V
    .locals 0

    .prologue
    .line 381
    iput p1, p0, Lcom/com2us/wrapper/WrapperHttp;->iReadStatus:I

    return-void
.end method

.method public static native nativeConnectCB(II)V
.end method

.method private setURL(Ljava/lang/String;)V
    .locals 2
    .param p1, "_url"    # Ljava/lang/String;

    .prologue
    .line 220
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/com2us/wrapper/WrapperHttp;->targetURL:Ljava/net/URL;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 225
    :goto_0
    return-void

    .line 221
    :catch_0
    move-exception v0

    .line 222
    .local v0, "e":Ljava/net/MalformedURLException;
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/com2us/wrapper/WrapperHttp;->targetURL:Ljava/net/URL;

    .line 223
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    goto :goto_0
.end method


# virtual methods
.method public getHttpStatus()I
    .locals 1

    .prologue
    .line 367
    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    return v0
.end method

.method public getReadStatus()I
    .locals 1

    .prologue
    .line 194
    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iReadStatus:I

    return v0
.end method

.method public isConnected()Z
    .locals 3

    .prologue
    const/4 v0, 0x1

    .line 359
    iget v1, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    if-eq v1, v0, :cond_0

    iget v1, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 362
    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public netHttpCloseEx()V
    .locals 2

    .prologue
    const/4 v1, 0x3

    .line 209
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    if-ne v0, v1, :cond_1

    .line 215
    :cond_0
    :goto_0
    return-void

    .line 212
    :cond_1
    iput v1, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    .line 214
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_0
.end method

.method public netHttpConnectEx(I)I
    .locals 2
    .param p1, "_fd"    # I

    .prologue
    const/4 v1, 0x1

    .line 60
    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    if-ne v0, v1, :cond_0

    .line 61
    const/4 v0, -0x7

    .line 145
    :goto_0
    return v0

    .line 63
    :cond_0
    iput v1, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    .line 64
    new-instance v0, Lcom/com2us/wrapper/WrapperHttp$1;

    invoke-direct {v0, p0, p1}, Lcom/com2us/wrapper/WrapperHttp$1;-><init>(Lcom/com2us/wrapper/WrapperHttp;I)V

    .line 142
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp$1;->start()V

    .line 145
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public netHttpGetEncodingEx()Ljava/lang/String;
    .locals 2

    .prologue
    .line 337
    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 338
    const/4 v0, 0x0

    .line 339
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public netHttpGetHeaderFieldEx(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "_key"    # Ljava/lang/String;

    .prologue
    .line 329
    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 330
    const/4 v0, 0x0

    .line 332
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public netHttpGetLengthEx()I
    .locals 2

    .prologue
    .line 351
    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 352
    const/4 v0, -0x1

    .line 354
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v0

    goto :goto_0
.end method

.method public netHttpGetRequestMethodEx()Ljava/lang/String;
    .locals 2

    .prologue
    .line 268
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperHttp;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 269
    :cond_0
    const/4 v0, 0x0

    .line 271
    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->eRequestMethod:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public netHttpGetRequestPropertyEx(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "_key"    # Ljava/lang/String;

    .prologue
    .line 290
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperHttp;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 291
    :cond_0
    const/4 v0, 0x0

    .line 292
    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->requestPropertyMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0
.end method

.method public netHttpGetResponseBody()Ljava/lang/String;
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 183
    iget v1, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    .line 188
    :cond_0
    :goto_0
    return-object v0

    .line 185
    :cond_1
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperHttp;->builderReceiveMessage:Ljava/lang/StringBuilder;

    if-eqz v1, :cond_0

    .line 188
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->builderReceiveMessage:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public netHttpGetResponseCodeEx()I
    .locals 4

    .prologue
    const/4 v1, -0x1

    .line 304
    iget v2, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    .line 311
    :goto_0
    return v1

    .line 308
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    goto :goto_0

    .line 309
    :catch_0
    move-exception v0

    .line 310
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public netHttpGetResponseMessageEx()Ljava/lang/String;
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 317
    iget v2, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    .line 323
    :goto_0
    return-object v1

    .line 320
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    goto :goto_0

    .line 321
    :catch_0
    move-exception v0

    .line 322
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public netHttpGetTypeEx()Ljava/lang/String;
    .locals 2

    .prologue
    .line 344
    iget v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 345
    const/4 v0, 0x0

    .line 346
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->conn:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public netHttpOpenEx(Ljava/lang/String;)Z
    .locals 2
    .param p1, "_url"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1}, Lcom/com2us/wrapper/WrapperHttp;->setURL(Ljava/lang/String;)V

    .line 48
    iget-object v1, p0, Lcom/com2us/wrapper/WrapperHttp;->targetURL:Ljava/net/URL;

    if-nez v1, :cond_0

    .line 50
    const/4 v1, -0x1

    iput v1, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    .line 54
    :goto_0
    return v0

    .line 53
    :cond_0
    iput v0, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    .line 54
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public netHttpSetRequestMethodEx(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2
    .param p1, "_method"    # Ljava/lang/String;
    .param p2, "_msg"    # Ljava/lang/String;

    .prologue
    const/4 v0, -0x1

    .line 238
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperHttp;->isConnected()Z

    move-result v1

    if-nez v1, :cond_0

    iget v1, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    if-ne v1, v0, :cond_1

    .line 257
    :cond_0
    :goto_0
    return v0

    .line 241
    :cond_1
    sget-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->GET:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 243
    sget-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->GET:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->eRequestMethod:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    .line 257
    :goto_1
    const/4 v0, 0x0

    goto :goto_0

    .line 245
    :cond_2
    sget-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->HEAD:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 247
    sget-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->HEAD:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->eRequestMethod:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    goto :goto_1

    .line 249
    :cond_3
    sget-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->POST:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 251
    sget-object v0, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->POST:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    iput-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->eRequestMethod:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    .line 252
    iput-object p2, p0, Lcom/com2us/wrapper/WrapperHttp;->strPostMessage:Ljava/lang/String;

    goto :goto_1

    .line 255
    :cond_4
    const/16 v0, -0x9

    goto :goto_0
.end method

.method public netHttpSetRequestPropertyEx(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2
    .param p1, "_key"    # Ljava/lang/String;
    .param p2, "_value"    # Ljava/lang/String;

    .prologue
    const/4 v0, -0x1

    .line 276
    invoke-virtual {p0}, Lcom/com2us/wrapper/WrapperHttp;->isConnected()Z

    move-result v1

    if-nez v1, :cond_0

    iget v1, p0, Lcom/com2us/wrapper/WrapperHttp;->iHttpStatus:I

    if-ne v1, v0, :cond_1

    .line 284
    :cond_0
    :goto_0
    return v0

    .line 278
    :cond_1
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->requestPropertyMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 280
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->requestPropertyMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    :cond_2
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperHttp;->requestPropertyMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    const/4 v0, 0x0

    goto :goto_0
.end method
