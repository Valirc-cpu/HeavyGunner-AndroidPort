.class public Lcom/com2us/module/push/PushConfig$PropertyUtil;
.super Ljava/lang/Object;
.source "PushConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/module/push/PushConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "PropertyUtil"
.end annotation


# static fields
.field private static context:Landroid/content/Context;

.field private static m_profile:Ljava/io/File;

.field private static m_propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

.field private static m_pros:Ljava/util/Properties;


# instance fields
.field private final PROPERTIY_FILE:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 341
    sput-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    .line 343
    sput-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_profile:Ljava/io/File;

    .line 344
    sput-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_pros:Ljava/util/Properties;

    .line 345
    sput-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->context:Landroid/content/Context;

    .line 339
    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .prologue
    .line 347
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 342
    const-string v1, "/PushConfig.properties"

    iput-object v1, p0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->PROPERTIY_FILE:Ljava/lang/String;

    .line 348
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v3, Lcom/com2us/module/push/PushConfig$PropertyUtil;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/PushConfig.properties"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_profile:Ljava/io/File;

    .line 349
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "m_profile Path : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/com2us/module/push/PushConfig$PropertyUtil;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/PushConfig.properties"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 350
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    sput-object v1, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_pros:Ljava/util/Properties;

    .line 352
    :try_start_0
    sget-object v1, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 353
    sget-object v1, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z

    .line 354
    :cond_0
    sget-object v1, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 355
    sget-object v1, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 360
    :cond_1
    :goto_0
    return-void

    .line 356
    :catch_0
    move-exception v0

    .line 357
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 358
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Property File Load Failed -> "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/com2us/module/push/PushConfig$PropertyUtil;
    .locals 2
    .param p0, "_context"    # Landroid/content/Context;

    .prologue
    .line 363
    const-class v1, Lcom/com2us/module/push/PushConfig$PropertyUtil;

    monitor-enter v1

    :try_start_0
    sput-object p0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->context:Landroid/content/Context;

    .line 364
    sget-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    if-nez v0, :cond_0

    .line 365
    new-instance v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;

    invoke-direct {v0}, Lcom/com2us/module/push/PushConfig$PropertyUtil;-><init>()V

    sput-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;

    .line 367
    :cond_0
    sget-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_propertyUtil:Lcom/com2us/module/push/PushConfig$PropertyUtil;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    .line 363
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public clearProperty()V
    .locals 1

    .prologue
    .line 398
    sget-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_pros:Ljava/util/Properties;

    invoke-virtual {v0}, Ljava/util/Properties;->clear()V

    .line 399
    return-void
.end method

.method public deleteFile()V
    .locals 1

    .prologue
    .line 423
    sget-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 424
    return-void
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 390
    sget-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_pros:Ljava/util/Properties;

    invoke-virtual {v0, p1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public keysProperty()Ljava/util/Enumeration;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .prologue
    .line 402
    sget-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_pros:Ljava/util/Properties;

    invoke-virtual {v0}, Ljava/util/Properties;->keys()Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized loadProperty()V
    .locals 4

    .prologue
    .line 371
    monitor-enter p0

    const/4 v1, 0x0

    .line 373
    .local v1, "m_fis":Ljava/io/FileInputStream;
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    sget-object v3, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 374
    .end local v1    # "m_fis":Ljava/io/FileInputStream;
    .local v2, "m_fis":Ljava/io/FileInputStream;
    :try_start_1
    sget-object v3, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_pros:Ljava/util/Properties;

    invoke-virtual {v3, v2}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 378
    if-eqz v2, :cond_2

    .line 380
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 384
    :goto_0
    const/4 v1, 0x0

    .line 387
    .end local v2    # "m_fis":Ljava/io/FileInputStream;
    .restart local v1    # "m_fis":Ljava/io/FileInputStream;
    :cond_0
    :goto_1
    monitor-exit p0

    return-void

    .line 375
    :catch_0
    move-exception v0

    .line 376
    .local v0, "e":Ljava/io/IOException;
    :goto_2
    :try_start_3
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 378
    if-eqz v1, :cond_0

    .line 380
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 384
    :goto_3
    const/4 v1, 0x0

    goto :goto_1

    .line 381
    :catch_1
    move-exception v0

    .line 382
    :try_start_5
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_3

    .line 371
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v3

    :goto_4
    monitor-exit p0

    throw v3

    .line 377
    :catchall_1
    move-exception v3

    .line 378
    :goto_5
    if-eqz v1, :cond_1

    .line 380
    :try_start_6
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 384
    :goto_6
    const/4 v1, 0x0

    .line 386
    :cond_1
    :try_start_7
    throw v3

    .line 381
    :catch_2
    move-exception v0

    .line 382
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_6

    .line 381
    .end local v0    # "e":Ljava/io/IOException;
    .end local v1    # "m_fis":Ljava/io/FileInputStream;
    .restart local v2    # "m_fis":Ljava/io/FileInputStream;
    :catch_3
    move-exception v0

    .line 382
    .restart local v0    # "e":Ljava/io/IOException;
    :try_start_8
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_0

    .line 371
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_2
    move-exception v3

    move-object v1, v2

    .end local v2    # "m_fis":Ljava/io/FileInputStream;
    .restart local v1    # "m_fis":Ljava/io/FileInputStream;
    goto :goto_4

    .line 377
    .end local v1    # "m_fis":Ljava/io/FileInputStream;
    .restart local v2    # "m_fis":Ljava/io/FileInputStream;
    :catchall_3
    move-exception v3

    move-object v1, v2

    .end local v2    # "m_fis":Ljava/io/FileInputStream;
    .restart local v1    # "m_fis":Ljava/io/FileInputStream;
    goto :goto_5

    .line 375
    .end local v1    # "m_fis":Ljava/io/FileInputStream;
    .restart local v2    # "m_fis":Ljava/io/FileInputStream;
    :catch_4
    move-exception v0

    move-object v1, v2

    .end local v2    # "m_fis":Ljava/io/FileInputStream;
    .restart local v1    # "m_fis":Ljava/io/FileInputStream;
    goto :goto_2

    .end local v1    # "m_fis":Ljava/io/FileInputStream;
    .restart local v2    # "m_fis":Ljava/io/FileInputStream;
    :cond_2
    move-object v1, v2

    .end local v2    # "m_fis":Ljava/io/FileInputStream;
    .restart local v1    # "m_fis":Ljava/io/FileInputStream;
    goto :goto_1
.end method

.method public declared-synchronized setProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 394
    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_pros:Ljava/util/Properties;

    invoke-virtual {v0, p1, p2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 395
    monitor-exit p0

    return-void

    .line 394
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized storeProperty(Ljava/lang/String;)V
    .locals 4
    .param p1, "comment"    # Ljava/lang/String;

    .prologue
    .line 406
    monitor-enter p0

    const/4 v1, 0x0

    .line 408
    .local v1, "m_fos":Ljava/io/FileOutputStream;
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    sget-object v3, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 409
    .end local v1    # "m_fos":Ljava/io/FileOutputStream;
    .local v2, "m_fos":Ljava/io/FileOutputStream;
    :try_start_1
    sget-object v3, Lcom/com2us/module/push/PushConfig$PropertyUtil;->m_pros:Ljava/util/Properties;

    invoke-virtual {v3, v2, p1}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 413
    if-eqz v2, :cond_2

    .line 415
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-object v1, v2

    .line 420
    .end local v2    # "m_fos":Ljava/io/FileOutputStream;
    .restart local v1    # "m_fos":Ljava/io/FileOutputStream;
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 410
    :catch_0
    move-exception v0

    .line 411
    .local v0, "e":Ljava/lang/Exception;
    :goto_1
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 413
    if-eqz v1, :cond_0

    .line 415
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    .line 416
    :catch_1
    move-exception v0

    .line 417
    .local v0, "e":Ljava/io/IOException;
    :try_start_5
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_0

    .line 406
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v3

    :goto_2
    monitor-exit p0

    throw v3

    .line 412
    :catchall_1
    move-exception v3

    .line 413
    :goto_3
    if-eqz v1, :cond_1

    .line 415
    :try_start_6
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 419
    :cond_1
    :goto_4
    :try_start_7
    throw v3

    .line 416
    :catch_2
    move-exception v0

    .line 417
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_4

    .line 416
    .end local v0    # "e":Ljava/io/IOException;
    .end local v1    # "m_fos":Ljava/io/FileOutputStream;
    .restart local v2    # "m_fos":Ljava/io/FileOutputStream;
    :catch_3
    move-exception v0

    .line 417
    .restart local v0    # "e":Ljava/io/IOException;
    :try_start_8
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .end local v0    # "e":Ljava/io/IOException;
    :cond_2
    move-object v1, v2

    .end local v2    # "m_fos":Ljava/io/FileOutputStream;
    .restart local v1    # "m_fos":Ljava/io/FileOutputStream;
    goto :goto_0

    .line 412
    .end local v1    # "m_fos":Ljava/io/FileOutputStream;
    .restart local v2    # "m_fos":Ljava/io/FileOutputStream;
    :catchall_2
    move-exception v3

    move-object v1, v2

    .end local v2    # "m_fos":Ljava/io/FileOutputStream;
    .restart local v1    # "m_fos":Ljava/io/FileOutputStream;
    goto :goto_3

    .line 410
    .end local v1    # "m_fos":Ljava/io/FileOutputStream;
    .restart local v2    # "m_fos":Ljava/io/FileOutputStream;
    :catch_4
    move-exception v0

    move-object v1, v2

    .end local v2    # "m_fos":Ljava/io/FileOutputStream;
    .restart local v1    # "m_fos":Ljava/io/FileOutputStream;
    goto :goto_1

    .line 406
    .end local v1    # "m_fos":Ljava/io/FileOutputStream;
    .restart local v2    # "m_fos":Ljava/io/FileOutputStream;
    :catchall_3
    move-exception v3

    move-object v1, v2

    .end local v2    # "m_fos":Ljava/io/FileOutputStream;
    .restart local v1    # "m_fos":Ljava/io/FileOutputStream;
    goto :goto_2
.end method
