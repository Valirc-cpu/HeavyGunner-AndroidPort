.class public Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;
.super Ljava/lang/Object;
.source "DownloadCheck.java"

# interfaces
.implements Lcom/com2us/module/activeuser/ActiveUserModule;


# instance fields
.field private logger:Lcom/com2us/module/util/Logger;


# direct methods
.method public constructor <init>(Lcom/com2us/module/util/Logger;)V
    .locals 0
    .param p1, "logger"    # Lcom/com2us/module/util/Logger;

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;->logger:Lcom/com2us/module/util/Logger;

    .line 18
    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .prologue
    .line 72
    return-void
.end method

.method public isExecutable()Z
    .locals 7

    .prologue
    .line 23
    const-string v4, "downloadcheck_app_ver"

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 24
    .local v3, "propVersion":Ljava/lang/String;
    const/4 v4, 0x2

    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v0

    .line 25
    .local v0, "curVersion":Ljava/lang/String;
    if-eqz v3, :cond_1

    .line 39
    const/4 v2, 0x0

    .line 41
    .local v2, "isUpdatedVersion":Z
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 45
    :goto_0
    if-eqz v2, :cond_0

    .line 46
    iget-object v4, p0, Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;->logger:Lcom/com2us/module/util/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "[DownloadCheck][isExecutable] false : current version is "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 47
    const/4 v4, 0x0

    .line 57
    .end local v2    # "isUpdatedVersion":Z
    :goto_1
    return v4

    .line 42
    .restart local v2    # "isUpdatedVersion":Z
    :catch_0
    move-exception v1

    .line 43
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 50
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_0
    iget-object v4, p0, Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[DownloadCheck][isExecutable] true : updated app had been installed"

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    .line 57
    .end local v2    # "isUpdatedVersion":Z
    :goto_2
    const/4 v4, 0x1

    goto :goto_1

    .line 55
    :cond_1
    iget-object v4, p0, Lcom/com2us/module/activeuser/downloadcheck/DownloadCheck;->logger:Lcom/com2us/module/util/Logger;

    const-string v5, "[DownloadCheck][isExecutable] true : new app had been installed"

    invoke-virtual {v4, v5}, Lcom/com2us/module/util/Logger;->d(Ljava/lang/String;)V

    goto :goto_2
.end method

.method public responseNetwork(Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;)V
    .locals 2
    .param p1, "data"    # Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;

    .prologue
    .line 63
    iget-boolean v0, p1, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->isSuccessedDownload:Z

    if-eqz v0, :cond_0

    .line 64
    const-string v0, "downloadcheck_app_ver"

    const/4 v1, 0x2

    invoke-static {v1}, Lcom/com2us/module/activeuser/ActiveUserData;->getProperty(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/module/activeuser/ActiveUserProperties;->setProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    :cond_0
    return-void
.end method
