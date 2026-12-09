.class Lcom/com2us/wrapper/module/Notice$PropertyUtil;
.super Ljava/lang/Object;
.source "Notice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/wrapper/module/Notice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PropertyUtil"
.end annotation


# static fields
.field private static is:Ljava/io/InputStream;

.field private static m_fis:Ljava/io/FileInputStream;

.field private static m_fos:Ljava/io/FileOutputStream;

.field private static m_profile:Ljava/io/File;

.field private static m_propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

.field private static m_pros:Ljava/util/Properties;


# instance fields
.field private final PROPERTIY_FILE:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 1369
    sput-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->is:Ljava/io/InputStream;

    .line 1370
    sput-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_profile:Ljava/io/File;

    .line 1371
    sput-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_fis:Ljava/io/FileInputStream;

    .line 1372
    sput-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_fos:Ljava/io/FileOutputStream;

    .line 1373
    sput-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_pros:Ljava/util/Properties;

    .line 1365
    return-void
.end method

.method private constructor <init>()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 1375
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1368
    const-string v1, "/config.properties"

    iput-object v1, p0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->PROPERTIY_FILE:Ljava/lang/String;

    .line 1376
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/config.properties"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_profile:Ljava/io/File;

    .line 1377
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "m_profile Path : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/config.properties"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1378
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    sput-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_pros:Ljava/util/Properties;

    .line 1380
    :try_start_0
    sget-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1381
    sget-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z

    .line 1382
    :cond_0
    sget-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1383
    sget-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    .line 1384
    :cond_1
    new-instance v1, Ljava/io/FileInputStream;

    sget-object v2, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sput-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_fis:Ljava/io/FileInputStream;

    .line 1385
    new-instance v1, Ljava/io/FileOutputStream;

    sget-object v2, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_profile:Ljava/io/File;

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    sput-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_fos:Ljava/io/FileOutputStream;

    .line 1386
    sget-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_pros:Ljava/util/Properties;

    sget-object v2, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_fis:Ljava/io/FileInputStream;

    invoke-virtual {v1, v2}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1391
    sget-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->is:Ljava/io/InputStream;

    if-eqz v1, :cond_2

    .line 1393
    :try_start_1
    sget-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->is:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    .line 1397
    :goto_0
    sput-object v4, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->is:Ljava/io/InputStream;

    .line 1400
    :cond_2
    :goto_1
    return-void

    .line 1387
    :catch_0
    move-exception v0

    .line 1388
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1389
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Property File Load Failed -> "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1391
    sget-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->is:Ljava/io/InputStream;

    if-eqz v1, :cond_2

    .line 1393
    :try_start_3
    sget-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->is:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 1397
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    sput-object v4, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->is:Ljava/io/InputStream;

    goto :goto_1

    .line 1394
    .restart local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 1395
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 1390
    .end local v0    # "e":Ljava/io/IOException;
    :catchall_0
    move-exception v1

    .line 1391
    sget-object v2, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->is:Ljava/io/InputStream;

    if-eqz v2, :cond_3

    .line 1393
    :try_start_4
    sget-object v2, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->is:Ljava/io/InputStream;

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 1397
    :goto_3
    sput-object v4, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->is:Ljava/io/InputStream;

    .line 1399
    :cond_3
    throw v1

    .line 1394
    :catch_2
    move-exception v0

    .line 1395
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 1394
    .end local v0    # "e":Ljava/io/IOException;
    :catch_3
    move-exception v0

    .line 1395
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method synthetic constructor <init>(Lcom/com2us/wrapper/module/Notice$PropertyUtil;)V
    .locals 0

    .prologue
    .line 1375
    invoke-direct {p0}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;-><init>()V

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/com2us/wrapper/module/Notice$PropertyUtil;
    .locals 2

    .prologue
    .line 1403
    const-class v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    if-nez v0, :cond_0

    .line 1404
    new-instance v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    invoke-direct {v0}, Lcom/com2us/wrapper/module/Notice$PropertyUtil;-><init>()V

    sput-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;

    .line 1406
    :cond_0
    sget-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_propertyUtil:Lcom/com2us/wrapper/module/Notice$PropertyUtil;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    .line 1403
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public clearProperty()V
    .locals 1

    .prologue
    .line 1418
    sget-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_pros:Ljava/util/Properties;

    invoke-virtual {v0}, Ljava/util/Properties;->clear()V

    .line 1419
    return-void
.end method

.method public deleteFile()V
    .locals 1

    .prologue
    .line 1431
    sget-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_profile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1432
    return-void
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 1410
    sget-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_pros:Ljava/util/Properties;

    invoke-virtual {v0, p1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    .line 1414
    sget-object v0, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_pros:Ljava/util/Properties;

    invoke-virtual {v0, p1, p2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 1415
    return-void
.end method

.method public storeProperty(Ljava/lang/String;)V
    .locals 3
    .param p1, "comment"    # Ljava/lang/String;

    .prologue
    .line 1423
    :try_start_0
    sget-object v1, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_pros:Ljava/util/Properties;

    sget-object v2, Lcom/com2us/wrapper/module/Notice$PropertyUtil;->m_fos:Ljava/io/FileOutputStream;

    invoke-virtual {v1, v2, p1}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1428
    :goto_0
    return-void

    .line 1424
    :catch_0
    move-exception v0

    .line 1425
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1426
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Property File Save Failed -> "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    goto :goto_0
.end method
