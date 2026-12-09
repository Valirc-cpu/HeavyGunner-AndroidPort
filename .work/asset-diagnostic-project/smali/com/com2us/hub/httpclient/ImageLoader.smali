.class public Lcom/com2us/hub/httpclient/ImageLoader;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/httpclient/ImageLoader$a;,
        Lcom/com2us/hub/httpclient/ImageLoader$b;,
        Lcom/com2us/hub/httpclient/ImageLoader$c;,
        Lcom/com2us/hub/httpclient/ImageLoader$d;,
        Lcom/com2us/hub/httpclient/ImageLoader$e;
    }
.end annotation


# instance fields
.field private a:I

.field private a:Landroid/content/Context;

.field private a:Landroid/graphics/Bitmap;

.field private a:Lcom/com2us/hub/httpclient/ImageLoader$d;

.field private a:Lcom/com2us/hub/httpclient/ImageLoader$e;

.field private a:Lcom/com2us/hub/httpclient/ImageLoaderDelegate;

.field private a:Ljava/io/File;

.field private a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;Lcom/com2us/hub/httpclient/ImageLoaderDelegate;)V
    .locals 3

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    iput-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/io/File;

    iput-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/content/Context;

    iput-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoaderDelegate;

    iput-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    iput-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$d;

    iput-object p1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/content/Context;

    iput p2, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:I

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/graphics/Bitmap;

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/io/File;

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    iput-object p4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoaderDelegate;

    new-instance v0, Lcom/com2us/hub/httpclient/ImageLoader$e;

    invoke-direct {v0, p0}, Lcom/com2us/hub/httpclient/ImageLoader$e;-><init>(Lcom/com2us/hub/httpclient/ImageLoader;)V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    new-instance v0, Lcom/com2us/hub/httpclient/ImageLoader$d;

    invoke-direct {v0, p0}, Lcom/com2us/hub/httpclient/ImageLoader$d;-><init>(Lcom/com2us/hub/httpclient/ImageLoader;)V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$d;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/httpclient/ImageLoader;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/httpclient/ImageLoader;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    invoke-direct {p0, p1}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private a(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 9

    const/4 v2, 0x0

    if-nez p1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/graphics/Bitmap;

    :cond_0
    :goto_0
    return-object v1

    :cond_1
    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/io/File;

    invoke-direct {v6, v7, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz v6, :cond_5

    invoke-static {v6}, Lcom/com2us/hub/util/Util;->decodeFile(Ljava/io/File;)Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    if-eqz v1, :cond_5

    if-eqz v2, :cond_2

    :try_start_1
    invoke-virtual {v4}, Lcom/com2us/hub/httpclient/ImageLoader$b;->close()V

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_4
    if-eqz v2, :cond_0

    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_5
    :try_start_2
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v1, 0x1

    :try_start_3
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->connect()V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_b
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_7
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-result-object v5

    :try_start_4
    new-instance v4, Lcom/com2us/hub/httpclient/ImageLoader$b;

    invoke-direct {v4, p0, v5}, Lcom/com2us/hub/httpclient/ImageLoader$b;-><init>(Lcom/com2us/hub/httpclient/ImageLoader;Ljava/io/InputStream;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_c
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_8
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v3, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoaderDelegate;

    invoke-interface {v3, v1}, Lcom/com2us/hub/httpclient/ImageLoaderDelegate;->onReadyHardCacheImage(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_d
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_9
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :try_start_6
    invoke-static {v1}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/graphics/Bitmap;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_e
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_a
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :cond_6
    if-eqz v4, :cond_7

    :try_start_7
    invoke-virtual {v4}, Lcom/com2us/hub/httpclient/ImageLoader$b;->close()V

    :cond_7
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_8
    if-eqz v5, :cond_9

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    :cond_9
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    goto/16 :goto_0

    :catch_1
    move-exception v0

    goto/16 :goto_0

    :catch_2
    move-exception v0

    move-object v0, v2

    move-object v3, v2

    move-object v4, v2

    :goto_1
    :try_start_8
    const-string v1, "mj"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "12-07 18:33:52.195: WARN/System.err(16279): java.io.IOException: BufferedInputStream is closed with"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/graphics/Bitmap;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-eqz v2, :cond_a

    :try_start_9
    invoke-virtual {v2}, Lcom/com2us/hub/httpclient/ImageLoader$b;->close()V

    :cond_a
    if-eqz v4, :cond_b

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_b
    if-eqz v3, :cond_c

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_c
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3

    goto/16 :goto_0

    :catch_3
    move-exception v0

    goto/16 :goto_0

    :catch_4
    move-exception v0

    move-object v4, v2

    move-object v5, v2

    move-object v0, v2

    :goto_2
    :try_start_a
    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/graphics/Bitmap;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    if-eqz v4, :cond_d

    :try_start_b
    invoke-virtual {v4}, Lcom/com2us/hub/httpclient/ImageLoader$b;->close()V

    :cond_d
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_e
    if-eqz v5, :cond_f

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    :cond_f
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_5

    goto/16 :goto_0

    :catch_5
    move-exception v0

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    move-object v4, v2

    move-object v5, v2

    move-object v1, v2

    :goto_3
    if-eqz v4, :cond_10

    :try_start_c
    invoke-virtual {v4}, Lcom/com2us/hub/httpclient/ImageLoader$b;->close()V

    :cond_10
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_11
    if-eqz v5, :cond_12

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    :cond_12
    if-eqz v2, :cond_13

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_6

    :cond_13
    :goto_4
    throw v0

    :catch_6
    move-exception v1

    goto :goto_4

    :catchall_1
    move-exception v1

    move-object v4, v2

    move-object v5, v2

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    goto :goto_3

    :catchall_2
    move-exception v1

    move-object v4, v2

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    goto :goto_3

    :catchall_3
    move-exception v1

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    goto :goto_3

    :catchall_4
    move-exception v1

    move-object v2, v3

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    goto :goto_3

    :catchall_5
    move-exception v1

    move-object v5, v3

    move-object v8, v0

    move-object v0, v1

    move-object v1, v4

    move-object v4, v2

    move-object v2, v8

    goto :goto_3

    :catch_7
    move-exception v1

    move-object v4, v2

    move-object v5, v2

    goto :goto_2

    :catch_8
    move-exception v1

    move-object v4, v2

    goto :goto_2

    :catch_9
    move-exception v1

    goto :goto_2

    :catch_a
    move-exception v1

    move-object v2, v3

    goto :goto_2

    :catch_b
    move-exception v1

    move-object v3, v2

    move-object v4, v0

    move-object v0, v2

    goto/16 :goto_1

    :catch_c
    move-exception v1

    move-object v3, v5

    move-object v4, v0

    move-object v0, v2

    goto/16 :goto_1

    :catch_d
    move-exception v1

    move-object v3, v5

    move-object v8, v4

    move-object v4, v0

    move-object v0, v2

    move-object v2, v8

    goto/16 :goto_1

    :catch_e
    move-exception v1

    move-object v2, v4

    move-object v4, v0

    move-object v0, v3

    move-object v3, v5

    goto/16 :goto_1
.end method

.method static synthetic a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/httpclient/ImageLoader;)Ljava/util/HashMap;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    return-object v0
.end method

.method private a(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/ImageView;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    invoke-virtual {v0, p3}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Landroid/widget/ImageView;)V

    new-instance v0, Lcom/com2us/hub/httpclient/ImageLoader$c;

    invoke-direct {v0, p0, p1, p3}, Lcom/com2us/hub/httpclient/ImageLoader$c;-><init>(Lcom/com2us/hub/httpclient/ImageLoader;Ljava/lang/String;Landroid/widget/ImageView;)V

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    invoke-static {v1}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v1

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    invoke-static {v2}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$d;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader$d;->getState()Ljava/lang/Thread$State;

    move-result-object v0

    sget-object v1, Ljava/lang/Thread$State;->NEW:Ljava/lang/Thread$State;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$d;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader$d;->start()V
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_0
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public bindImage(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/ImageView;)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/ImageView;)V

    iget v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:I

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0
.end method

.method public clearCache()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    array-length v2, v1

    const/4 v0, 0x0

    :goto_0
    if-lt v0, v2, :cond_0

    return-void

    :cond_0
    aget-object v3, v1, v0

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public destroy()V
    .locals 5

    const/4 v4, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->clear()V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;Ljava/util/Stack;)V

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$d;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$d;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader$d;->interrupt()V
    :try_end_0
    .catch Ljava/util/ConcurrentModificationException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/io/File;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/content/Context;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoaderDelegate;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$d;

    :goto_1
    return-void

    :cond_3
    :try_start_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1
    .catch Ljava/util/ConcurrentModificationException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/util/ConcurrentModificationException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/io/File;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/content/Context;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoaderDelegate;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$d;

    goto :goto_1

    :catchall_0
    move-exception v0

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/io/File;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Landroid/content/Context;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoaderDelegate;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/util/HashMap;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$e;

    iput-object v4, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$d;

    throw v0
.end method

.method public getCachePath()Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Ljava/io/File;

    return-object v0
.end method

.method public getStudID()I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:I

    return v0
.end method

.method public stopThread()V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader;->a:Lcom/com2us/hub/httpclient/ImageLoader$d;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader$d;->interrupt()V

    return-void
.end method
