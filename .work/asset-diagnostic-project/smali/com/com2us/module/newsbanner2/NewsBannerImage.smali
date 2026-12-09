.class public Lcom/com2us/module/newsbanner2/NewsBannerImage;
.super Ljava/lang/Object;
.source "NewsBannerImage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/module/newsbanner2/NewsBannerImage$DateComparator;
    }
.end annotation


# static fields
.field private static final HORIZON_IMAGE_NAME:Ljava/lang/String; = "h.dat"

.field private static final VERTICAL_IMAGE_NAME:Ljava/lang/String; = "v.dat"

.field private static logger:Lcom/com2us/module/util/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 41
    const-string v0, "NewsBanner2"

    invoke-static {v0}, Lcom/com2us/module/util/LoggerGroup;->createLogger(Ljava/lang/String;)Lcom/com2us/module/util/Logger;

    move-result-object v0

    sput-object v0, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    .line 37
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static deleteDir(Landroid/content/Context;)V
    .locals 8
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 108
    invoke-static {p0}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->lists(Landroid/content/Context;)[Ljava/io/File;

    move-result-object v1

    .line 109
    .local v1, "dirs":[Ljava/io/File;
    sget-object v4, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v4}, Lcom/com2us/module/util/Logger;->isLogged()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 110
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v1

    if-lt v3, v4, :cond_2

    .line 113
    .end local v3    # "i":I
    :cond_0
    new-instance v4, Lcom/com2us/module/newsbanner2/NewsBannerImage$DateComparator;

    invoke-direct {v4}, Lcom/com2us/module/newsbanner2/NewsBannerImage$DateComparator;-><init>()V

    invoke-static {v1, v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 114
    sget-object v4, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    invoke-virtual {v4}, Lcom/com2us/module/util/Logger;->isLogged()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 115
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_1
    array-length v4, v1

    if-lt v3, v4, :cond_3

    .line 118
    .end local v3    # "i":I
    :cond_1
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_2
    array-length v4, v1

    add-int/lit8 v4, v4, -0x5

    if-lt v3, v4, :cond_4

    .line 133
    return-void

    .line 111
    :cond_2
    sget-object v4, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "[NewsBannerImage][deleteDir]BeforeSort:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v6, v1, v3

    invoke-virtual {v6}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",date="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v1, v3

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 110
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 116
    :cond_3
    sget-object v4, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "[NewsBannerImage][deleteDir]AfterSort:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v6, v1, v3

    invoke-virtual {v6}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", date="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v1, v3

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 115
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 119
    :cond_4
    aget-object v0, v1, v3

    .line 120
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 121
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    array-length v6, v5

    const/4 v4, 0x0

    :goto_3
    if-lt v4, v6, :cond_6

    .line 125
    :cond_5
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v4

    if-nez v4, :cond_7

    .line 126
    sget-object v4, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "[NewsBannerImage][deleteDir]Fail:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->w(Ljava/lang/String;)V

    .line 118
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    .line 121
    :cond_6
    aget-object v2, v5, v4

    .line 122
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 121
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 129
    .end local v2    # "file":Ljava/io/File;
    :cond_7
    sget-object v4, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "[NewsBannerImage][deleteDir]Success:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_4
.end method

.method public static get(Landroid/content/Context;IZLjava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pid"    # I
    .param p2, "horizon"    # Z
    .param p3, "url"    # Ljava/lang/String;
    .param p4, "hash"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/com2us/module/newsbanner2/ImageDataException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 145
    const/4 v0, 0x0

    .line 154
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    invoke-static {p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->makeFile(Landroid/content/Context;IZ)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 156
    :try_start_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->storeFile(Landroid/content/Context;IZLjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/com2us/module/newsbanner2/ImageDataException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 163
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->loadCachedBitmap(Landroid/content/Context;IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 166
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-gtz v2, :cond_1

    .line 167
    invoke-static {p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->makeFile(Landroid/content/Context;IZ)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 168
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 169
    const/4 v0, 0x0

    .line 171
    new-instance v2, Ljava/io/IOException;

    const-string v3, "BITMAP : Wrong Format"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 157
    :catch_0
    move-exception v1

    .line 158
    .local v1, "e":Lcom/com2us/module/newsbanner2/ImageDataException;
    throw v1

    .line 159
    .end local v1    # "e":Lcom/com2us/module/newsbanner2/ImageDataException;
    :catch_1
    move-exception v1

    .line 160
    .local v1, "e":Ljava/io/IOException;
    throw v1

    .line 173
    .end local v1    # "e":Ljava/io/IOException;
    :cond_1
    return-object v0
.end method

.method private static getDataFromUrl(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 10
    .param p0, "url"    # Ljava/lang/String;

    .prologue
    .line 317
    sget-object v7, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "[NewsBannerImage][getDataFromUrl]"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 319
    const/4 v1, 0x0

    .line 321
    .local v1, "bitmap":Landroid/graphics/Bitmap;
    const/4 v4, 0x0

    .line 322
    .local v4, "is":Ljava/io/InputStream;
    const/4 v2, 0x0

    .line 325
    .local v2, "connection":Ljava/net/HttpURLConnection;
    :try_start_0
    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 326
    .local v6, "targeturl":Ljava/net/URL;
    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v7

    move-object v0, v7

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v2, v0

    .line 327
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v4

    .line 329
    :try_start_1
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 330
    .local v5, "options":Landroid/graphics/BitmapFactory$Options;
    const/4 v7, 0x1

    iput v7, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 331
    const/4 v7, 0x0

    invoke-static {v4, v7, v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v1

    .line 341
    .end local v5    # "options":Landroid/graphics/BitmapFactory$Options;
    :goto_0
    if-eqz v4, :cond_0

    .line 343
    :try_start_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6

    .line 345
    :cond_0
    :goto_1
    if-eqz v2, :cond_1

    .line 346
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 348
    .end local v6    # "targeturl":Ljava/net/URL;
    :cond_1
    :goto_2
    return-object v1

    .line 332
    .restart local v6    # "targeturl":Ljava/net/URL;
    :catch_0
    move-exception v3

    .line 333
    .local v3, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    goto :goto_0

    .line 335
    .end local v3    # "e":Ljava/lang/Exception;
    .end local v6    # "targeturl":Ljava/net/URL;
    :catch_1
    move-exception v3

    .line 336
    .local v3, "e":Ljava/net/MalformedURLException;
    const/4 v1, 0x0

    .line 341
    if-eqz v4, :cond_2

    .line 343
    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 345
    :cond_2
    :goto_3
    if-eqz v2, :cond_1

    .line 346
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_2

    .line 337
    .end local v3    # "e":Ljava/net/MalformedURLException;
    :catch_2
    move-exception v3

    .line 338
    .local v3, "e":Ljava/io/IOException;
    const/4 v1, 0x0

    .line 341
    if-eqz v4, :cond_3

    .line 343
    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    .line 345
    :cond_3
    :goto_4
    if-eqz v2, :cond_1

    .line 346
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_2

    .line 340
    .end local v3    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v7

    .line 341
    if-eqz v4, :cond_4

    .line 343
    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    .line 345
    :cond_4
    :goto_5
    if-eqz v2, :cond_5

    .line 346
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 347
    :cond_5
    throw v7

    .line 344
    .local v3, "e":Ljava/net/MalformedURLException;
    :catch_3
    move-exception v7

    goto :goto_3

    .local v3, "e":Ljava/io/IOException;
    :catch_4
    move-exception v7

    goto :goto_4

    .end local v3    # "e":Ljava/io/IOException;
    :catch_5
    move-exception v8

    goto :goto_5

    .restart local v6    # "targeturl":Ljava/net/URL;
    :catch_6
    move-exception v7

    goto :goto_1
.end method

.method public static isExistPID(Landroid/content/Context;I)Z
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pid"    # I

    .prologue
    .line 75
    invoke-static {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->makeFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method public static list(Landroid/content/Context;)V
    .locals 0
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 54
    return-void
.end method

.method public static lists(Landroid/content/Context;)[Ljava/io/File;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 57
    invoke-static {p0}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->makeFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 58
    .local v0, "dirPath":Ljava/io/File;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 59
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 60
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private static loadCachedBitmap(Landroid/content/Context;IZ)Landroid/graphics/Bitmap;
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pid"    # I
    .param p2, "horizon"    # Z

    .prologue
    .line 82
    invoke-static {p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->makeFile(Landroid/content/Context;IZ)Ljava/io/File;

    move-result-object v2

    .line 84
    .local v2, "filePath":Ljava/io/File;
    sget-object v6, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "[NewsBannerImage][loadCachedBitma]pid="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", horizon="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ",file="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 86
    const/4 v3, 0x0

    .line 87
    .local v3, "fis":Ljava/io/FileInputStream;
    const/4 v0, 0x0

    .line 88
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 90
    :try_start_0
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 91
    .local v5, "options":Landroid/graphics/BitmapFactory$Options;
    const/4 v6, 0x1

    iput v6, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 92
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    .end local v3    # "fis":Ljava/io/FileInputStream;
    .local v4, "fis":Ljava/io/FileInputStream;
    const/4 v6, 0x0

    :try_start_1
    invoke-static {v4, v6, v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v0

    .line 99
    if-eqz v4, :cond_2

    :try_start_2
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    move-object v3, v4

    .line 103
    .end local v4    # "fis":Ljava/io/FileInputStream;
    .end local v5    # "options":Landroid/graphics/BitmapFactory$Options;
    .restart local v3    # "fis":Ljava/io/FileInputStream;
    :cond_0
    :goto_0
    return-object v0

    .line 95
    :catch_0
    move-exception v1

    .line 97
    .local v1, "e":Ljava/io/FileNotFoundException;
    :goto_1
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 99
    if-eqz v3, :cond_0

    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_0

    :catch_1
    move-exception v6

    goto :goto_0

    .line 98
    .end local v1    # "e":Ljava/io/FileNotFoundException;
    :catchall_0
    move-exception v6

    .line 99
    :goto_2
    if-eqz v3, :cond_1

    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    .line 100
    :cond_1
    :goto_3
    throw v6

    .line 99
    .end local v3    # "fis":Ljava/io/FileInputStream;
    .restart local v4    # "fis":Ljava/io/FileInputStream;
    .restart local v5    # "options":Landroid/graphics/BitmapFactory$Options;
    :catch_2
    move-exception v6

    move-object v3, v4

    .end local v4    # "fis":Ljava/io/FileInputStream;
    .restart local v3    # "fis":Ljava/io/FileInputStream;
    goto :goto_0

    .end local v5    # "options":Landroid/graphics/BitmapFactory$Options;
    :catch_3
    move-exception v7

    goto :goto_3

    .line 98
    .end local v3    # "fis":Ljava/io/FileInputStream;
    .restart local v4    # "fis":Ljava/io/FileInputStream;
    .restart local v5    # "options":Landroid/graphics/BitmapFactory$Options;
    :catchall_1
    move-exception v6

    move-object v3, v4

    .end local v4    # "fis":Ljava/io/FileInputStream;
    .restart local v3    # "fis":Ljava/io/FileInputStream;
    goto :goto_2

    .line 95
    .end local v3    # "fis":Ljava/io/FileInputStream;
    .restart local v4    # "fis":Ljava/io/FileInputStream;
    :catch_4
    move-exception v1

    move-object v3, v4

    .end local v4    # "fis":Ljava/io/FileInputStream;
    .restart local v3    # "fis":Ljava/io/FileInputStream;
    goto :goto_1

    .end local v3    # "fis":Ljava/io/FileInputStream;
    .restart local v4    # "fis":Ljava/io/FileInputStream;
    :cond_2
    move-object v3, v4

    .end local v4    # "fis":Ljava/io/FileInputStream;
    .restart local v3    # "fis":Ljava/io/FileInputStream;
    goto :goto_0
.end method

.method private static makeFile(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 65
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "newsbanner/image"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static makeFile(Landroid/content/Context;I)Ljava/io/File;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pid"    # I

    .prologue
    .line 68
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->makeFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static makeFile(Landroid/content/Context;IZ)Ljava/io/File;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pid"    # I
    .param p2, "horizon"    # Z

    .prologue
    .line 71
    new-instance v1, Ljava/io/File;

    invoke-static {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->makeFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v2

    if-eqz p2, :cond_0

    const-string v0, "h.dat"

    :goto_0
    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    :cond_0
    const-string v0, "v.dat"

    goto :goto_0
.end method

.method private static storeFile(Landroid/content/Context;IZLjava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pid"    # I
    .param p2, "horizon"    # Z
    .param p3, "url"    # Ljava/lang/String;
    .param p4, "hash"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/com2us/module/newsbanner2/ImageDataException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 197
    invoke-static {p0, p1}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->makeFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v0

    .line 198
    .local v0, "dirPath":Ljava/io/File;
    if-eqz p2, :cond_2

    const-string v2, "h.dat"

    .line 199
    .local v2, "fileName":Ljava/lang/String;
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 200
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 203
    invoke-static {p0}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->lists(Landroid/content/Context;)[Ljava/io/File;

    move-result-object v3

    array-length v3, v3

    const/4 v4, 0x5

    if-le v3, v4, :cond_0

    .line 204
    invoke-static {p0}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->deleteDir(Landroid/content/Context;)V

    .line 211
    :cond_0
    if-eqz p3, :cond_1

    .line 213
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->makeFile(Landroid/content/Context;IZ)Ljava/io/File;

    move-result-object v3

    invoke-static {v3, p3, p4}, Lcom/com2us/module/newsbanner2/NewsBannerImage;->storeFileFromUrl(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/com2us/module/newsbanner2/ImageDataException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 222
    :cond_1
    :goto_1
    return-void

    .line 198
    .end local v2    # "fileName":Ljava/lang/String;
    :cond_2
    const-string v2, "v.dat"

    goto :goto_0

    .line 207
    .restart local v2    # "fileName":Ljava/lang/String;
    :cond_3
    sget-object v3, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "[NewsBannerImage][save]Failed To create Directroy : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/com2us/module/util/Logger;->w(Ljava/lang/String;)V

    goto :goto_1

    .line 214
    :catch_0
    move-exception v1

    .line 215
    .local v1, "e":Lcom/com2us/module/newsbanner2/ImageDataException;
    throw v1

    .line 216
    .end local v1    # "e":Lcom/com2us/module/newsbanner2/ImageDataException;
    :catch_1
    move-exception v1

    .line 217
    .local v1, "e":Ljava/io/IOException;
    throw v1
.end method

.method public static storeFileFromUrl(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 21
    .param p0, "file"    # Ljava/io/File;
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "hash"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/com2us/module/newsbanner2/ImageDataException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 411
    sget-object v17, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    new-instance v18, Ljava/lang/StringBuilder;

    const-string v19, "[NewsBannerImage][storeFileFromUrl]file="

    invoke-direct/range {v18 .. v19}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, ",url="

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 412
    const/4 v6, 0x0

    .line 414
    .local v6, "fos":Ljava/io/FileOutputStream;
    const/4 v2, 0x0

    .line 416
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    const/4 v12, 0x0

    .line 417
    .local v12, "readLen":I
    const/16 v17, 0x1fa0

    move/from16 v0, v17

    new-array v3, v0, [B

    .line 419
    .local v3, "buffer":[B
    const/4 v10, 0x0

    .line 420
    .local v10, "is":Ljava/io/InputStream;
    const/4 v4, 0x0

    .line 422
    .local v4, "connection":Ljava/net/HttpURLConnection;
    const/4 v8, 0x0

    check-cast v8, [B

    .line 423
    .local v8, "hashByte":[B
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    .line 424
    .local v14, "sb":Ljava/lang/StringBuilder;
    const/4 v11, 0x0

    .line 426
    .local v11, "isError":Z
    const/16 v16, 0x0

    .line 429
    .local v16, "verify":Ljava/security/MessageDigest;
    :try_start_0
    const-string v17, "SHA1"

    invoke-static/range {v17 .. v17}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v16

    .line 431
    new-instance v15, Ljava/net/URL;

    move-object/from16 v0, p1

    invoke-direct {v15, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 432
    .local v15, "targeturl":Ljava/net/URL;
    invoke-virtual {v15}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v17

    move-object/from16 v0, v17

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v4, v0

    .line 433
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    .line 434
    new-instance v7, Ljava/io/FileOutputStream;

    move-object/from16 v0, p0

    invoke-direct {v7, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_a
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 436
    .end local v6    # "fos":Ljava/io/FileOutputStream;
    .local v7, "fos":Ljava/io/FileOutputStream;
    :goto_0
    :try_start_1
    invoke-virtual {v10, v3}, Ljava/io/InputStream;->read([B)I

    move-result v12

    if-gtz v12, :cond_6

    .line 440
    invoke-virtual/range {v16 .. v16}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v8

    .line 443
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_1
    array-length v0, v8

    move/from16 v17, v0

    move/from16 v0, v17

    if-lt v9, v0, :cond_7

    .line 446
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 447
    .local v13, "ret":Ljava/lang/String;
    sget-object v17, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    new-instance v18, Ljava/lang/StringBuilder;

    const-string v19, "hash="

    invoke-direct/range {v18 .. v19}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v18

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, " ret="

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 448
    if-eqz p2, :cond_8

    new-instance v17, Ljava/lang/String;

    move-object/from16 v0, v17

    invoke-direct {v0, v13}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_8

    .line 449
    const/4 v11, 0x1

    .line 450
    new-instance v17, Lcom/com2us/module/newsbanner2/ImageDataException;

    const-string v18, "different hashes"

    invoke-direct/range {v17 .. v18}, Lcom/com2us/module/newsbanner2/ImageDataException;-><init>(Ljava/lang/String;)V

    throw v17
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 453
    .end local v9    # "i":I
    .end local v13    # "ret":Ljava/lang/String;
    :catch_0
    move-exception v5

    move-object v6, v7

    .line 454
    .end local v7    # "fos":Ljava/io/FileOutputStream;
    .end local v15    # "targeturl":Ljava/net/URL;
    .local v5, "e":Ljava/io/IOException;
    .restart local v6    # "fos":Ljava/io/FileOutputStream;
    :goto_2
    const/4 v11, 0x1

    .line 455
    :try_start_2
    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 461
    .end local v5    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v17

    .line 462
    :goto_3
    if-eqz v11, :cond_2

    .line 463
    if-eqz v2, :cond_0

    .line 464
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 465
    :cond_0
    const/4 v2, 0x0

    .line 466
    if-eqz v6, :cond_1

    :try_start_3
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 467
    :cond_1
    :goto_4
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->delete()Z

    .line 469
    :cond_2
    if-eqz v10, :cond_3

    :try_start_4
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 470
    :cond_3
    :goto_5
    if-eqz v6, :cond_4

    :try_start_5
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    .line 471
    :cond_4
    :goto_6
    if-eqz v4, :cond_5

    :try_start_6
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    .line 472
    :cond_5
    :goto_7
    throw v17

    .line 437
    .end local v6    # "fos":Ljava/io/FileOutputStream;
    .restart local v7    # "fos":Ljava/io/FileOutputStream;
    .restart local v15    # "targeturl":Ljava/net/URL;
    :cond_6
    const/16 v17, 0x0

    :try_start_7
    move/from16 v0, v17

    invoke-virtual {v7, v3, v0, v12}, Ljava/io/FileOutputStream;->write([BII)V

    .line 438
    const/16 v17, 0x0

    move-object/from16 v0, v16

    move/from16 v1, v17

    invoke-virtual {v0, v3, v1, v12}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto/16 :goto_0

    .line 456
    :catch_1
    move-exception v5

    move-object v6, v7

    .line 458
    .end local v7    # "fos":Ljava/io/FileOutputStream;
    .end local v15    # "targeturl":Ljava/net/URL;
    .local v5, "e":Ljava/security/NoSuchAlgorithmException;
    .restart local v6    # "fos":Ljava/io/FileOutputStream;
    :goto_8
    const/4 v11, 0x1

    .line 459
    :try_start_8
    new-instance v17, Lcom/com2us/module/newsbanner2/ImageDataException;

    move-object/from16 v0, v17

    invoke-direct {v0, v5}, Lcom/com2us/module/newsbanner2/ImageDataException;-><init>(Ljava/lang/Throwable;)V

    throw v17
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 444
    .end local v5    # "e":Ljava/security/NoSuchAlgorithmException;
    .end local v6    # "fos":Ljava/io/FileOutputStream;
    .restart local v7    # "fos":Ljava/io/FileOutputStream;
    .restart local v9    # "i":I
    .restart local v15    # "targeturl":Ljava/net/URL;
    :cond_7
    :try_start_9
    const-string v17, "%02x"

    const/16 v18, 0x1

    move/from16 v0, v18

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    aget-byte v20, v8, v9

    invoke-static/range {v20 .. v20}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v20

    aput-object v20, v18, v19

    invoke-static/range {v17 .. v18}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    move-result-object v14

    .line 443
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1

    .line 462
    .restart local v13    # "ret":Ljava/lang/String;
    :cond_8
    if-eqz v11, :cond_b

    .line 463
    if-eqz v2, :cond_9

    .line 464
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 465
    :cond_9
    const/4 v2, 0x0

    .line 466
    if-eqz v7, :cond_a

    :try_start_a
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_6

    .line 467
    :cond_a
    :goto_9
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->delete()Z

    .line 469
    :cond_b
    if-eqz v10, :cond_c

    :try_start_b
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_7

    .line 470
    :cond_c
    :goto_a
    if-eqz v7, :cond_d

    :try_start_c
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_8

    .line 471
    :cond_d
    :goto_b
    if-eqz v4, :cond_e

    :try_start_d
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_9

    .line 473
    :cond_e
    :goto_c
    return-void

    .line 466
    .end local v7    # "fos":Ljava/io/FileOutputStream;
    .end local v9    # "i":I
    .end local v13    # "ret":Ljava/lang/String;
    .end local v15    # "targeturl":Ljava/net/URL;
    .restart local v6    # "fos":Ljava/io/FileOutputStream;
    :catch_2
    move-exception v18

    goto :goto_4

    .line 469
    :catch_3
    move-exception v18

    goto :goto_5

    .line 470
    :catch_4
    move-exception v18

    goto :goto_6

    .line 471
    :catch_5
    move-exception v18

    goto :goto_7

    .line 466
    .end local v6    # "fos":Ljava/io/FileOutputStream;
    .restart local v7    # "fos":Ljava/io/FileOutputStream;
    .restart local v9    # "i":I
    .restart local v13    # "ret":Ljava/lang/String;
    .restart local v15    # "targeturl":Ljava/net/URL;
    :catch_6
    move-exception v17

    goto :goto_9

    .line 469
    :catch_7
    move-exception v17

    goto :goto_a

    .line 470
    :catch_8
    move-exception v17

    goto :goto_b

    .line 471
    :catch_9
    move-exception v17

    goto :goto_c

    .line 461
    .end local v9    # "i":I
    .end local v13    # "ret":Ljava/lang/String;
    :catchall_1
    move-exception v17

    move-object v6, v7

    .end local v7    # "fos":Ljava/io/FileOutputStream;
    .restart local v6    # "fos":Ljava/io/FileOutputStream;
    goto/16 :goto_3

    .line 456
    .end local v15    # "targeturl":Ljava/net/URL;
    :catch_a
    move-exception v5

    goto :goto_8

    .line 453
    :catch_b
    move-exception v5

    goto/16 :goto_2
.end method

.method private static storeFileFromUrl(Ljava/lang/String;)V
    .locals 10
    .param p0, "url"    # Ljava/lang/String;

    .prologue
    .line 282
    sget-object v7, Lcom/com2us/module/newsbanner2/NewsBannerImage;->logger:Lcom/com2us/module/util/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "[NewsBannerImage][getDataFromUrl]"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/com2us/module/util/Logger;->v(Ljava/lang/String;)V

    .line 284
    const/4 v1, 0x0

    .line 286
    .local v1, "bitmap":Landroid/graphics/Bitmap;
    const/4 v4, 0x0

    .line 287
    .local v4, "is":Ljava/io/InputStream;
    const/4 v2, 0x0

    .line 290
    .local v2, "connection":Ljava/net/HttpURLConnection;
    :try_start_0
    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 291
    .local v6, "targeturl":Ljava/net/URL;
    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v7

    move-object v0, v7

    check-cast v0, Ljava/net/HttpURLConnection;

    move-object v2, v0

    .line 292
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v4

    .line 294
    :try_start_1
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 295
    .local v5, "options":Landroid/graphics/BitmapFactory$Options;
    const/4 v7, 0x1

    iput v7, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 296
    const/4 v7, 0x0

    invoke-static {v4, v7, v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v1

    .line 306
    .end local v5    # "options":Landroid/graphics/BitmapFactory$Options;
    :goto_0
    if-eqz v4, :cond_0

    .line 308
    :try_start_2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_6

    .line 310
    :cond_0
    :goto_1
    if-eqz v2, :cond_1

    .line 311
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 313
    .end local v6    # "targeturl":Ljava/net/URL;
    :cond_1
    :goto_2
    return-void

    .line 297
    .restart local v6    # "targeturl":Ljava/net/URL;
    :catch_0
    move-exception v3

    .line 298
    .local v3, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    goto :goto_0

    .line 300
    .end local v3    # "e":Ljava/lang/Exception;
    .end local v6    # "targeturl":Ljava/net/URL;
    :catch_1
    move-exception v3

    .line 301
    .local v3, "e":Ljava/net/MalformedURLException;
    const/4 v1, 0x0

    .line 306
    if-eqz v4, :cond_2

    .line 308
    :try_start_3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 310
    :cond_2
    :goto_3
    if-eqz v2, :cond_1

    .line 311
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_2

    .line 302
    .end local v3    # "e":Ljava/net/MalformedURLException;
    :catch_2
    move-exception v3

    .line 303
    .local v3, "e":Ljava/io/IOException;
    const/4 v1, 0x0

    .line 306
    if-eqz v4, :cond_3

    .line 308
    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    .line 310
    :cond_3
    :goto_4
    if-eqz v2, :cond_1

    .line 311
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_2

    .line 305
    .end local v3    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v7

    .line 306
    if-eqz v4, :cond_4

    .line 308
    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    .line 310
    :cond_4
    :goto_5
    if-eqz v2, :cond_5

    .line 311
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 312
    :cond_5
    throw v7

    .line 309
    .local v3, "e":Ljava/net/MalformedURLException;
    :catch_3
    move-exception v7

    goto :goto_3

    .local v3, "e":Ljava/io/IOException;
    :catch_4
    move-exception v7

    goto :goto_4

    .end local v3    # "e":Ljava/io/IOException;
    :catch_5
    move-exception v8

    goto :goto_5

    .restart local v6    # "targeturl":Ljava/net/URL;
    :catch_6
    move-exception v7

    goto :goto_1
.end method

.method private toByte(Landroid/graphics/Bitmap;)[B
    .locals 4
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 179
    if-nez p1, :cond_0

    .line 180
    const/4 v0, 0x0

    .line 187
    :goto_0
    return-object v0

    .line 183
    :cond_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 184
    .local v1, "byteArray":Ljava/io/ByteArrayOutputStream;
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p1, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 185
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 187
    .local v0, "b":[B
    goto :goto_0
.end method

.method private static writeFile(Ljava/io/File;[B)V
    .locals 4
    .param p0, "file"    # Ljava/io/File;
    .param p1, "bytes"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 135
    const/4 v0, 0x0

    .line 137
    .local v0, "fos":Ljava/io/FileOutputStream;
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 138
    .end local v0    # "fos":Ljava/io/FileOutputStream;
    .local v1, "fos":Ljava/io/FileOutputStream;
    :try_start_1
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 140
    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 142
    :cond_0
    :goto_0
    return-void

    .line 139
    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .restart local v0    # "fos":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v2

    .line 140
    :goto_1
    if-eqz v0, :cond_1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 141
    :cond_1
    :goto_2
    throw v2

    .line 140
    :catch_0
    move-exception v3

    goto :goto_2

    .end local v0    # "fos":Ljava/io/FileOutputStream;
    .restart local v1    # "fos":Ljava/io/FileOutputStream;
    :catch_1
    move-exception v2

    goto :goto_0

    .line 139
    :catchall_1
    move-exception v2

    move-object v0, v1

    .end local v1    # "fos":Ljava/io/FileOutputStream;
    .restart local v0    # "fos":Ljava/io/FileOutputStream;
    goto :goto_1
.end method
