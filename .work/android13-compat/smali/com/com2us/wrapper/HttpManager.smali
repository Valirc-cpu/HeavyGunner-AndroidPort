.class public Lcom/com2us/wrapper/HttpManager;
.super Ljava/lang/Object;
.source "HttpManager.java"


# static fields
.field public static final M_E_BADFD:I = -0x2

.field public static final M_E_ERROR:I = -0x1

.field public static final M_E_INPROGRESS:I = -0x7

.field public static final M_E_INVALID:I = -0x9

.field public static final M_E_NOTCONN:I = -0xe

.field public static final M_E_SHORTBUF:I = -0x12

.field public static final M_E_SUCCESS:I = 0x0

.field public static final M_E_WOULDBLOCK:I = -0x13


# instance fields
.field private httpMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/com2us/wrapper/WrapperHttp;",
            ">;"
        }
    .end annotation
.end field

.field private iHttpID:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 406
    iput v2, p0, Lcom/com2us/wrapper/HttpManager;->iHttpID:I

    .line 21
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    .line 22
    iput v2, p0, Lcom/com2us/wrapper/HttpManager;->iHttpID:I

    .line 23
    return-void
.end method


# virtual methods
.method public netHttpCloseEx(I)I
    .locals 3
    .param p1, "_fd"    # I

    .prologue
    .line 341
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 342
    const/4 v1, -0x2

    .line 348
    :goto_0
    return v1

    .line 344
    :cond_0
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 345
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->netHttpCloseEx()V

    .line 346
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public netHttpConnectEx(I)I
    .locals 4
    .param p1, "_fd"    # I

    .prologue
    const/4 v1, -0x2

    .line 62
    iget-object v2, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 64
    invoke-static {p1, v1}, Lcom/com2us/wrapper/WrapperHttp;->nativeConnectCB(II)V

    .line 73
    :goto_0
    return v1

    .line 69
    :cond_0
    iget-object v2, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 71
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0, p1}, Lcom/com2us/wrapper/WrapperHttp;->netHttpConnectEx(I)I

    move-result v1

    .line 73
    .local v1, "ret":I
    goto :goto_0
.end method

.method public netHttpGetEncodingEx(I[BI)I
    .locals 6
    .param p1, "_fd"    # I
    .param p2, "_buf"    # [B
    .param p3, "_len"    # I

    .prologue
    const/4 v5, 0x0

    .line 314
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 315
    const/4 v2, -0x2

    .line 330
    :goto_0
    return v2

    .line 317
    :cond_0
    if-nez p2, :cond_1

    .line 318
    const/16 v2, -0x9

    goto :goto_0

    .line 320
    :cond_1
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 321
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->netHttpGetEncodingEx()Ljava/lang/String;

    move-result-object v1

    .line 322
    .local v1, "temp":Ljava/lang/String;
    if-nez v1, :cond_2

    .line 323
    const/4 v2, -0x1

    goto :goto_0

    .line 324
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v2, v3

    .line 325
    .local v2, "tempLen":I
    if-lt v2, p3, :cond_3

    .line 326
    const/16 v2, -0x12

    goto :goto_0

    .line 328
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-static {v3, v5, p2, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method

.method public netHttpGetHeaderFieldEx(ILjava/lang/String;[BI)I
    .locals 6
    .param p1, "_fd"    # I
    .param p2, "_key"    # Ljava/lang/String;
    .param p3, "_buf"    # [B
    .param p4, "_len"    # I

    .prologue
    const/4 v5, 0x0

    .line 241
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 242
    const/4 v2, -0x2

    .line 256
    :goto_0
    return v2

    .line 243
    :cond_0
    if-eqz p2, :cond_1

    if-nez p3, :cond_2

    .line 244
    :cond_1
    const/16 v2, -0x9

    goto :goto_0

    .line 246
    :cond_2
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 247
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0, p2}, Lcom/com2us/wrapper/WrapperHttp;->netHttpGetHeaderFieldEx(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 248
    .local v1, "temp":Ljava/lang/String;
    if-nez v1, :cond_3

    .line 249
    const/4 v2, -0x1

    goto :goto_0

    .line 250
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v2, v3

    .line 251
    .local v2, "tempLen":I
    if-lt v2, p4, :cond_4

    .line 252
    const/16 v2, -0x12

    goto :goto_0

    .line 254
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-static {v3, v5, p3, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method

.method public netHttpGetLengthEx(I)I
    .locals 3
    .param p1, "_fd"    # I

    .prologue
    .line 267
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 268
    const/4 v1, -0x2

    .line 272
    :goto_0
    return v1

    .line 270
    :cond_0
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 272
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->netHttpGetLengthEx()I

    move-result v1

    goto :goto_0
.end method

.method public netHttpGetRequestMethodEx(I[BI)I
    .locals 6
    .param p1, "_fd"    # I
    .param p2, "_buf"    # [B
    .param p3, "_len"    # I

    .prologue
    const/4 v5, 0x0

    .line 114
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 115
    const/4 v2, -0x2

    .line 132
    :goto_0
    return v2

    .line 117
    :cond_0
    if-nez p2, :cond_1

    .line 118
    const/16 v2, -0x9

    goto :goto_0

    .line 120
    :cond_1
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 122
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->netHttpGetRequestMethodEx()Ljava/lang/String;

    move-result-object v1

    .line 123
    .local v1, "temp":Ljava/lang/String;
    if-nez v1, :cond_2

    .line 124
    const/4 v2, -0x1

    goto :goto_0

    .line 125
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v2, v3

    .line 127
    .local v2, "tempLen":I
    if-lt v2, p3, :cond_3

    .line 128
    const/16 v2, -0x12

    goto :goto_0

    .line 130
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-static {v3, v5, p2, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method

.method public netHttpGetRequestPropertyEx(ILjava/lang/String;[BI)I
    .locals 6
    .param p1, "_fd"    # I
    .param p2, "_key"    # Ljava/lang/String;
    .param p3, "_value"    # [B
    .param p4, "_len"    # I

    .prologue
    const/4 v5, 0x0

    .line 164
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 165
    const/4 v2, -0x2

    .line 179
    :goto_0
    return v2

    .line 166
    :cond_0
    if-eqz p2, :cond_1

    if-nez p3, :cond_2

    .line 167
    :cond_1
    const/16 v2, -0x9

    goto :goto_0

    .line 168
    :cond_2
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 169
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0, p2}, Lcom/com2us/wrapper/WrapperHttp;->netHttpGetRequestPropertyEx(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 170
    .local v1, "temp":Ljava/lang/String;
    if-nez v1, :cond_3

    .line 172
    const/4 v2, -0x1

    goto :goto_0

    .line 175
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v2, v3

    .line 176
    .local v2, "tempLen":I
    if-lt v2, p4, :cond_4

    .line 177
    const/16 v2, -0x12

    goto :goto_0

    .line 178
    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-static {v3, v5, p3, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method

.method public netHttpGetResponseBody(I[BI)I
    .locals 7
    .param p1, "_fd"    # I
    .param p2, "_buf"    # [B
    .param p3, "_len"    # I

    .prologue
    const/4 v6, 0x0

    const/4 v3, -0x1

    .line 354
    iget-object v4, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 356
    const/4 v3, -0x2

    .line 380
    :cond_0
    :goto_0
    return v3

    .line 358
    :cond_1
    if-nez p2, :cond_2

    .line 359
    const/16 v3, -0x9

    goto :goto_0

    .line 361
    :cond_2
    iget-object v4, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 363
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->getHttpStatus()I

    move-result v1

    .line 364
    .local v1, "ret":I
    const/4 v4, 0x2

    if-ne v1, v4, :cond_0

    .line 366
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->netHttpGetResponseBody()Ljava/lang/String;

    move-result-object v2

    .line 367
    .local v2, "temp":Ljava/lang/String;
    if-eqz v2, :cond_0

    .line 373
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    array-length v3, v4

    .line 374
    .local v3, "tempLen":I
    if-lt v3, p3, :cond_3

    .line 375
    const/16 v3, -0x12

    goto :goto_0

    .line 376
    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-static {v4, v6, p2, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method

.method public netHttpGetResponseBodyLength(I)I
    .locals 6
    .param p1, "_fd"    # I

    .prologue
    const/4 v3, -0x1

    .line 386
    iget-object v4, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 388
    const/4 v3, -0x2

    .line 400
    :cond_0
    :goto_0
    return v3

    .line 390
    :cond_1
    iget-object v4, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 391
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->getHttpStatus()I

    move-result v1

    .line 392
    .local v1, "ret":I
    const/4 v4, 0x2

    if-ne v1, v4, :cond_0

    .line 394
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->netHttpGetResponseBody()Ljava/lang/String;

    move-result-object v2

    .line 395
    .local v2, "temp":Ljava/lang/String;
    if-eqz v2, :cond_0

    .line 397
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v3, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public netHttpGetResponseCodeEx(I)I
    .locals 3
    .param p1, "_fd"    # I

    .prologue
    .line 190
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 191
    const/4 v1, -0x2

    .line 195
    :goto_0
    return v1

    .line 193
    :cond_0
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 195
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->netHttpGetResponseCodeEx()I

    move-result v1

    goto :goto_0
.end method

.method public netHttpGetResponseMessageEx(I[BI)I
    .locals 6
    .param p1, "_fd"    # I
    .param p2, "_buf"    # [B
    .param p3, "_len"    # I

    .prologue
    const/4 v5, 0x0

    .line 209
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 210
    const/4 v2, -0x2

    .line 227
    :goto_0
    return v2

    .line 212
    :cond_0
    if-nez p2, :cond_1

    .line 213
    const/16 v2, -0x9

    goto :goto_0

    .line 215
    :cond_1
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 217
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->netHttpGetResponseMessageEx()Ljava/lang/String;

    move-result-object v1

    .line 218
    .local v1, "temp":Ljava/lang/String;
    if-nez v1, :cond_2

    .line 219
    const/4 v2, -0x1

    goto :goto_0

    .line 220
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v2, v3

    .line 222
    .local v2, "tempLen":I
    if-lt v2, p3, :cond_3

    .line 223
    const/16 v2, -0x12

    goto :goto_0

    .line 225
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-static {v3, v5, p2, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method

.method public netHttpGetTypeEx(I[BI)I
    .locals 6
    .param p1, "_fd"    # I
    .param p2, "_buf"    # [B
    .param p3, "_len"    # I

    .prologue
    const/4 v5, 0x0

    .line 285
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 286
    const/4 v2, -0x2

    .line 301
    :goto_0
    return v2

    .line 288
    :cond_0
    if-nez p2, :cond_1

    .line 289
    const/16 v2, -0x9

    goto :goto_0

    .line 291
    :cond_1
    iget-object v3, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 292
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperHttp;->netHttpGetTypeEx()Ljava/lang/String;

    move-result-object v1

    .line 293
    .local v1, "temp":Ljava/lang/String;
    if-nez v1, :cond_2

    .line 294
    const/4 v2, -0x1

    goto :goto_0

    .line 295
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v2, v3

    .line 296
    .local v2, "tempLen":I
    if-lt v2, p3, :cond_3

    .line 297
    const/16 v2, -0x12

    goto :goto_0

    .line 299
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-static {v3, v5, p2, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method

.method public netHttpIsContains(I)I
    .locals 2
    .param p1, "_fd"    # I

    .prologue
    .line 77
    iget-object v0, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 79
    const/4 v0, -0x2

    .line 81
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public netHttpOpenEx(Ljava/lang/String;)I
    .locals 3
    .param p1, "_url"    # Ljava/lang/String;

    .prologue
    .line 33
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->GetActiveNetwork()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 35
    const/16 v1, -0xe

    .line 50
    :goto_0
    return v1

    .line 37
    :cond_0
    new-instance v0, Lcom/com2us/wrapper/WrapperHttp;

    invoke-direct {v0}, Lcom/com2us/wrapper/WrapperHttp;-><init>()V

    .line 38
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0, p1}, Lcom/com2us/wrapper/WrapperHttp;->netHttpOpenEx(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 40
    const/16 v1, -0x9

    goto :goto_0

    .line 43
    :cond_1
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    iget v2, p0, Lcom/com2us/wrapper/HttpManager;->iHttpID:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 45
    iget v1, p0, Lcom/com2us/wrapper/HttpManager;->iHttpID:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/com2us/wrapper/HttpManager;->iHttpID:I

    .line 47
    :cond_2
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    iget v2, p0, Lcom/com2us/wrapper/HttpManager;->iHttpID:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    iget v1, p0, Lcom/com2us/wrapper/HttpManager;->iHttpID:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/com2us/wrapper/HttpManager;->iHttpID:I

    goto :goto_0
.end method

.method public netHttpSetRequestMethodEx(ILjava/lang/String;Ljava/lang/String;)I
    .locals 3
    .param p1, "_fd"    # I
    .param p2, "_method"    # Ljava/lang/String;
    .param p3, "_msg"    # Ljava/lang/String;

    .prologue
    .line 95
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 96
    const/4 v1, -0x2

    .line 100
    :goto_0
    return v1

    .line 97
    :cond_0
    if-nez p2, :cond_1

    .line 98
    const/16 v1, -0x9

    goto :goto_0

    .line 99
    :cond_1
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 100
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0, p2, p3}, Lcom/com2us/wrapper/WrapperHttp;->netHttpSetRequestMethodEx(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    goto :goto_0
.end method

.method public netHttpSetRequestPropertyEx(ILjava/lang/String;Ljava/lang/String;)I
    .locals 3
    .param p1, "_fd"    # I
    .param p2, "_key"    # Ljava/lang/String;
    .param p3, "_value"    # Ljava/lang/String;

    .prologue
    .line 145
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 146
    const/4 v1, -0x2

    .line 150
    :goto_0
    return v1

    .line 147
    :cond_0
    if-nez p2, :cond_1

    .line 148
    const/16 v1, -0x9

    goto :goto_0

    .line 149
    :cond_1
    iget-object v1, p0, Lcom/com2us/wrapper/HttpManager;->httpMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/wrapper/WrapperHttp;

    .line 150
    .local v0, "http":Lcom/com2us/wrapper/WrapperHttp;
    invoke-virtual {v0, p2, p3}, Lcom/com2us/wrapper/WrapperHttp;->netHttpSetRequestPropertyEx(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    goto :goto_0
.end method
