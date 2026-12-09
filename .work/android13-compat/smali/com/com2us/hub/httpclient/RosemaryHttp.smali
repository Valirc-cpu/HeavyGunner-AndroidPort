.class public Lcom/com2us/hub/httpclient/RosemaryHttp;
.super Ljava/lang/Object;


# static fields
.field public static final OFFLINE:Ljava/lang/String; = "offline"

.field public static final TIMEOUT:Ljava/lang/String; = "timeout"

.field public static final UNKNOWN:Ljava/lang/String; = "unknown"

.field public static final UNKNOWNHOST:Ljava/lang/String; = "unknownhost"

.field private static a:Ljava/lang/String; = null

.field static final a:Ljavax/net/ssl/HostnameVerifier;

.field private static a:Z = false

.field private static final b:Ljava/lang/String; = "RosemaryHttp"

.field public static final mTIMEOUT:I = 0x4e20


# instance fields
.field a:Ljava/io/BufferedReader;

.field a:Ljava/io/InputStream;

.field a:Ljava/io/InputStreamReader;

.field a:Ljava/io/OutputStream;

.field a:Ljava/io/OutputStreamWriter;

.field a:Ljava/io/PrintWriter;

.field a:Ljava/net/HttpURLConnection;

.field a:Ljava/net/URL;

.field a:Ljava/util/zip/GZIPInputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, ""

    sput-object v0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Z

    new-instance v0, Lcom/com2us/hub/httpclient/a;

    invoke-direct {v0}, Lcom/com2us/hub/httpclient/a;-><init>()V

    sput-object v0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/URL;

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    invoke-direct {p0}, Lcom/com2us/hub/httpclient/RosemaryHttp;->a()V

    return-void
.end method

.method private a()V
    .locals 2

    sget-object v0, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    const-string v0, "http.keepAlive"

    const-string v1, "false"

    invoke-static {v0, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private b()V
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/net/ssl/TrustManager;

    const/4 v1, 0x0

    new-instance v2, Lcom/com2us/hub/httpclient/b;

    invoke-direct {v2, p0}, Lcom/com2us/hub/httpclient/b;-><init>(Lcom/com2us/hub/httpclient/RosemaryHttp;)V

    aput-object v2, v0, v1

    :try_start_0
    const-string v1, "TLS"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    const/4 v2, 0x0

    new-instance v3, Ljava/security/SecureRandom;

    invoke-direct {v3}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1, v2, v0, v3}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0

    invoke-static {v0}, Ljavax/net/ssl/HttpsURLConnection;->setDefaultSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static enableHubDockuDebug(Ljava/lang/String;)V
    .locals 1

    sput-object p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Z

    return-void
.end method


# virtual methods
.method public getCachedBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/com2us/hub/api/resource/LocalStorage;->IMAGE_CACHE_DIR:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/com2us/hub/util/Util;->decodeFile(Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URLConnection;->connect()V

    invoke-virtual {v1}, Ljava/net/URLConnection;->getContentLength()I

    move-result v2

    if-lez v2, :cond_0

    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v3, v0, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/BufferedInputStream;->close()V

    goto :goto_0
.end method

.method public getConnectionObj()Ljava/net/HttpURLConnection;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method public post(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const/16 v9, 0x64

    const/4 v1, 0x0

    const/4 v8, 0x0

    sget-boolean v0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "http://seira.phonegame.kr:7760/?target="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "&id="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/lang/String;

    invoke-static {v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/URL;

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v4, "https"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-direct {p0}, Lcom/com2us/hub/httpclient/RosemaryHttp;->b()V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-static {}, Lcom/com2us/hub/rosemary/RosemarySharedData;->isUseTestServer()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    sget-object v4, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {v0, v4}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    const-string v4, "POST"

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    const-string v4, "Content-Type"

    const-string v5, "text/xml"

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    const-string v4, "Accept-Encoding"

    const-string v5, "gzip, deflate"

    invoke-virtual {v0, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "sun.net.client.defaultConnectTimeout"

    const/16 v4, 0x4e20

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "sun.net.client.defaultReadTimeout"

    const/16 v4, 0x4e20

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    const/16 v4, 0x4e20

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    const/16 v4, 0x4e20

    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v4, 0x64

    div-int v5, v0, v4

    add-int/lit8 v5, v5, 0x1

    rem-int v4, v0, v4

    const-string v0, "RosemaryHttp"

    const-string v6, "START REQUEST XML---------------------------------"

    invoke-static {v0, v6}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, v9, :cond_14

    const-string v0, "RosemaryHttp"

    invoke-static {v0, p2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    const-string v0, "RosemaryHttp"

    const-string v1, "END REQUEST XML---------------------------------"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    new-instance v0, Ljava/io/OutputStreamWriter;

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    const-string v4, "UTF-8"

    invoke-direct {v0, v1, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    new-instance v0, Ljava/io/PrintWriter;

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    invoke-direct {v0, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "getContentType : "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "getContentEncoding : "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "getContentLength : "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v0

    const-string v1, "gzip"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    new-instance v0, Ljava/util/zip/GZIPInputStream;

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    invoke-direct {v0, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    new-instance v0, Ljava/io/InputStreamReader;

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    const-string v4, "UTF-8"

    invoke-direct {v0, v1, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    :goto_2
    new-instance v0, Ljava/io/BufferedReader;

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RosemaryHttp"

    const-string v4, "START RESPONSE XML---------------------------------"

    invoke-static {v1, v4}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_27

    const-string v1, "RosemaryHttp"

    const-string v4, "END RESPONSE XML---------------------------------"

    invoke-static {v1, v4}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-string v1, "RosemaryHttp"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "URL : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " / Request : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    array-length v7, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " bytes /"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "Response : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v7

    array-length v7, v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " bytes /"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "Time : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sub-long v2, v4, v2

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    :try_start_1
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    :cond_3
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/io/InputStreamReader;->close()V

    :cond_4
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    invoke-virtual {v1}, Ljava/util/zip/GZIPInputStream;->close()V

    :cond_5
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_6
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    :cond_7
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    invoke-virtual {v1}, Ljava/io/OutputStreamWriter;->close()V

    :cond_8
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    :cond_9
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_5

    :cond_a
    :goto_4
    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/URL;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    :goto_5
    return-object v0

    :cond_b
    :try_start_2
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;
    :try_end_2
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    :try_start_3
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    const-string v0, "mj"

    const-string v1, "MalformedURLException"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    :cond_c
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/io/InputStreamReader;->close()V

    :cond_d
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    invoke-virtual {v0}, Ljava/util/zip/GZIPInputStream;->close()V

    :cond_e
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_f
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V

    :cond_10
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    invoke-virtual {v0}, Ljava/io/OutputStreamWriter;->close()V

    :cond_11
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    :cond_12
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    :cond_13
    :goto_6
    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/URL;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    :goto_7
    const-string v0, "offline"

    goto :goto_5

    :cond_14
    move v0, v1

    :goto_8
    if-ge v0, v5, :cond_2

    add-int/lit8 v1, v5, -0x1

    if-ne v0, v1, :cond_1d

    :try_start_5
    const-string v1, "RosemaryHttp"

    mul-int v5, v0, v9

    mul-int/2addr v0, v9

    add-int/2addr v0, v4

    invoke-virtual {p2, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/net/MalformedURLException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_1

    :catch_1
    move-exception v0

    :try_start_6
    const-string v1, "mj"

    const-string v2, "IOException"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    :cond_15
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/io/InputStreamReader;->close()V

    :cond_16
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    invoke-virtual {v0}, Ljava/util/zip/GZIPInputStream;->close()V

    :cond_17
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    :cond_18
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    invoke-virtual {v0}, Ljava/io/PrintWriter;->close()V

    :cond_19
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    invoke-virtual {v0}, Ljava/io/OutputStreamWriter;->close()V

    :cond_1a
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    :cond_1b
    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    :cond_1c
    :goto_9
    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/URL;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    goto :goto_7

    :cond_1d
    :try_start_8
    const-string v1, "RosemaryHttp"

    mul-int v6, v0, v9

    add-int/lit8 v7, v0, 0x1

    mul-int/2addr v7, v9

    invoke-virtual {p2, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_8

    :cond_1e
    new-instance v0, Ljava/io/InputStreamReader;

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    const-string v4, "UTF-8"

    invoke-direct {v0, v1, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;
    :try_end_8
    .catch Ljava/net/MalformedURLException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto/16 :goto_2

    :catchall_0
    move-exception v0

    :try_start_9
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    :cond_1f
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/io/InputStreamReader;->close()V

    :cond_20
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    if-eqz v1, :cond_21

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    invoke-virtual {v1}, Ljava/util/zip/GZIPInputStream;->close()V

    :cond_21
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    if-eqz v1, :cond_22

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_22
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    if-eqz v1, :cond_23

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    :cond_23
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    if-eqz v1, :cond_24

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    invoke-virtual {v1}, Ljava/io/OutputStreamWriter;->close()V

    :cond_24
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    if-eqz v1, :cond_25

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    :cond_25
    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    if-eqz v1, :cond_26

    iget-object v1, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_2

    :cond_26
    :goto_a
    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/BufferedReader;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStreamReader;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/util/zip/GZIPInputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/InputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/PrintWriter;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStreamWriter;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/io/OutputStream;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/URL;

    iput-object v8, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    throw v0

    :cond_27
    :try_start_a
    const-string v4, "RosemaryHttp"

    invoke-static {v4, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\n"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a
    .catch Ljava/net/MalformedURLException; {:try_start_a .. :try_end_a} :catch_0
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto/16 :goto_3

    :catch_2
    move-exception v1

    goto :goto_a

    :catch_3
    move-exception v0

    goto/16 :goto_9

    :catch_4
    move-exception v0

    goto/16 :goto_6

    :catch_5
    move-exception v1

    goto/16 :goto_4
.end method

.method public validate()Z
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/RosemaryHttp;->a:Ljava/net/HttpURLConnection;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method
