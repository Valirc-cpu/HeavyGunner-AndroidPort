.class public Lcom/com2us/hub/api/resource/TempUser;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;,
        Lcom/com2us/hub/api/resource/TempUser$a;
    }
.end annotation


# static fields
.field private static a:Lcom/com2us/hub/api/resource/TempUser;


# instance fields
.field private a:Lcom/com2us/hub/api/resource/TempUser$a;

.field private a:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser$a;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/api/resource/TempUser;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/resource/TempUser;)Lcom/com2us/hub/api/resource/TempUser$a;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser$a;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/api/resource/TempUser;Lcom/com2us/hub/api/resource/TempUser$a;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser$a;

    return-void
.end method

.method private a(Lcom/com2us/hub/api/resource/TempUser$a;)Z
    .locals 6

    const/4 v0, 0x1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    invoke-static {p1}, Lcom/com2us/hub/api/resource/TempUser$a;->b(Lcom/com2us/hub/api/resource/TempUser$a;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lcom/com2us/hub/api/resource/TempUser$a;->c(Lcom/com2us/hub/api/resource/TempUser$a;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1}, Lcom/com2us/hub/api/resource/TempUser$a;->a(Lcom/com2us/hub/api/resource/TempUser$a;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "&"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "&"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/com2us/hub/api/resource/LocalStorage;->setEncrytion(Z)V

    sget-object v3, Lcom/com2us/hub/api/resource/LocalStorage;->KEY_TEMP_USER:Ljava/lang/String;

    invoke-static {v1, v3, v2}, Lcom/com2us/hub/api/resource/LocalStorage;->setDataValueWithKey(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0
.end method

.method static synthetic a(Lcom/com2us/hub/api/resource/TempUser;Lcom/com2us/hub/api/resource/TempUser$a;)Z
    .locals 1

    invoke-direct {p0, p1}, Lcom/com2us/hub/api/resource/TempUser;->a(Lcom/com2us/hub/api/resource/TempUser$a;)Z

    move-result v0

    return v0
.end method

.method public static getInstance()Lcom/com2us/hub/api/resource/TempUser;
    .locals 2

    sget-object v0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser;

    if-nez v0, :cond_0

    new-instance v0, Lcom/com2us/hub/api/resource/TempUser;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/TempUser;-><init>()V

    sput-object v0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser;

    sget-object v0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser;

    sget-object v1, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser;

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/TempUser;->load()Lcom/com2us/hub/api/resource/TempUser$a;

    move-result-object v1

    iput-object v1, v0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser$a;

    :cond_0
    sget-object v0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser;

    return-object v0
.end method


# virtual methods
.method public getUniqueUserId()Ljava/lang/String;
    .locals 1

    :try_start_0
    sget-object v0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser$a;

    invoke-static {v0}, Lcom/com2us/hub/api/resource/TempUser$a;->a(Lcom/com2us/hub/api/resource/TempUser$a;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isExist()Z
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser$a;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isLock()Z
    .locals 1

    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    iget-boolean v0, v0, Lcom/com2us/hub/api/resource/TempUser;->a:Z

    return v0
.end method

.method public join(Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;)Z
    .locals 4

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/com2us/hub/api/resource/TempUser;->isLock()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    return v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getUDID()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getMD5Hash([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "0000"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :cond_1
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/hub/api/resource/a;

    invoke-direct {v2, p0, v0, p1}, Lcom/com2us/hub/api/resource/a;-><init>(Lcom/com2us/hub/api/resource/TempUser;Ljava/lang/String;Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_0
.end method

.method public load()Lcom/com2us/hub/api/resource/TempUser$a;
    .locals 5

    const/4 v4, 0x0

    :try_start_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-object v4

    :cond_1
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    sget-object v3, Lcom/com2us/hub/api/resource/LocalStorage;->KEY_TEMP_USER:Ljava/lang/String;

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lcom/com2us/hub/api/resource/LocalStorage;->isKeysExist(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/com2us/hub/api/resource/LocalStorage;->setEncrytion(Z)V

    sget-object v1, Lcom/com2us/hub/api/resource/LocalStorage;->KEY_TEMP_USER:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/com2us/hub/api/resource/LocalStorage;->getDataValueWithKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "&"

    invoke-static {v0, v1}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Lcom/com2us/hub/api/resource/TempUser$a;

    invoke-direct {v3, p0, v2, v0, v1}, Lcom/com2us/hub/api/resource/TempUser$a;-><init>(Lcom/com2us/hub/api/resource/TempUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v3

    :goto_1
    move-object v4, v0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v0, v4

    goto :goto_1
.end method

.method public login(Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;)Z
    .locals 4

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/com2us/hub/api/resource/TempUser;->isLock()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {p0}, Lcom/com2us/hub/api/resource/TempUser;->load()Lcom/com2us/hub/api/resource/TempUser$a;

    move-result-object v3

    if-eqz v3, :cond_0

    new-instance v0, Lcom/com2us/hub/api/async/AsyncLogin;

    invoke-direct {v0, v2, p1}, Lcom/com2us/hub/api/async/AsyncLogin;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;)V

    invoke-static {v3}, Lcom/com2us/hub/api/resource/TempUser$a;->b(Lcom/com2us/hub/api/resource/TempUser$a;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Lcom/com2us/hub/api/resource/TempUser$a;->c(Lcom/com2us/hub/api/resource/TempUser$a;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/com2us/hub/api/async/AsyncLogin;->request(Ljava/lang/String;Ljava/lang/String;Z)V

    move v0, v1

    goto :goto_0
.end method

.method public remove()Z
    .locals 5

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/com2us/hub/api/resource/TempUser;->isLock()Z

    move-result v2

    if-eqz v2, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getMainActivity()Landroid/app/Activity;

    move-result-object v2

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/com2us/hub/api/resource/TempUser;->a:Lcom/com2us/hub/api/resource/TempUser$a;

    new-array v3, v1, [Ljava/lang/String;

    sget-object v4, Lcom/com2us/hub/api/resource/LocalStorage;->KEY_TEMP_USER:Ljava/lang/String;

    aput-object v4, v3, v0

    invoke-static {v2, v3}, Lcom/com2us/hub/api/resource/LocalStorage;->removeDataValueWithKey(Landroid/content/Context;[Ljava/lang/String;)Z

    move v0, v1

    goto :goto_0
.end method

.method public setLock(Z)V
    .locals 1

    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    iput-boolean p1, v0, Lcom/com2us/hub/api/resource/TempUser;->a:Z

    return-void
.end method
