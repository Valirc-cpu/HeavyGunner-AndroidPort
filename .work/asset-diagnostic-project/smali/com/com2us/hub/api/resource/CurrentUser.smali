.class public Lcom/com2us/hub/api/resource/CurrentUser;
.super Lcom/com2us/hub/api/resource/User;


# instance fields
.field private a:Lcom/com2us/hub/api/resource/FriendsManager;

.field private final a:Ljava/util/concurrent/locks/Lock;

.field private final a:Ljava/util/concurrent/locks/ReadWriteLock;

.field private a:Z

.field private final b:Ljava/util/concurrent/locks/Lock;

.field public did:Ljava/lang/String;

.field public sessionkey:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/com2us/hub/api/resource/User;-><init>()V

    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v0, v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>(Z)V

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/ReadWriteLock;

    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/Lock;

    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->b:Ljava/util/concurrent/locks/Lock;

    iput-boolean v1, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Z

    invoke-direct {p0}, Lcom/com2us/hub/api/resource/CurrentUser;->a()V

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->sessionkey:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->did:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 2

    invoke-direct {p0}, Lcom/com2us/hub/api/resource/User;-><init>()V

    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>(Z)V

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/ReadWriteLock;

    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/Lock;

    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->b:Ljava/util/concurrent/locks/Lock;

    iput-boolean p1, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Z

    invoke-direct {p0}, Lcom/com2us/hub/api/resource/CurrentUser;->a()V

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->sessionkey:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->did:Ljava/lang/String;

    return-void
.end method

.method private a()V
    .locals 1

    new-instance v0, Lcom/com2us/hub/api/resource/FriendsManager;

    invoke-direct {v0, p0}, Lcom/com2us/hub/api/resource/FriendsManager;-><init>(Lcom/com2us/hub/api/resource/CurrentUser;)V

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Lcom/com2us/hub/api/resource/FriendsManager;

    return-void
.end method


# virtual methods
.method protected clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-super {p0}, Lcom/com2us/hub/api/resource/User;->clone()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getClone()Lcom/com2us/hub/api/resource/CurrentUser;
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Lcom/com2us/hub/api/resource/CurrentUser;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/CurrentUser;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public bridge synthetic getClone()Lcom/com2us/hub/api/resource/User;
    .locals 1

    invoke-virtual {p0}, Lcom/com2us/hub/api/resource/CurrentUser;->getClone()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    return-object v0
.end method

.method public getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Lcom/com2us/hub/api/resource/FriendsManager;

    return-object v0
.end method

.method public getPriavatarBitmap()Landroid/graphics/Bitmap;
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_privavatar:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method

.method public getPubavatarBitmap()Landroid/graphics/Bitmap;
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_pubavatar:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method

.method public isTemp()Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->a:Z

    return v0
.end method

.method public setAvatarBitmapFromServer()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->b:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    const-string v0, "mj"

    const-string v1, "setAvatarBitmapFromServer start"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/httpclient/HttpClient;->getRosemaryHttp()Lcom/com2us/hub/httpclient/RosemaryHttp;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/api/resource/CurrentUser;->pubavatar:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/httpclient/RosemaryHttp;->getCachedBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_pubavatar:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/com2us/hub/api/resource/CurrentUser;->privavatar:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/httpclient/RosemaryHttp;->getCachedBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_privavatar:Landroid/graphics/Bitmap;

    const-string v0, "mj"

    const-string v1, "setAvatarBitmapFromServer end"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->b:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    :goto_0
    return-void

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/com2us/hub/api/resource/CurrentUser;->b:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    goto :goto_0

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/com2us/hub/api/resource/CurrentUser;->b:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method
