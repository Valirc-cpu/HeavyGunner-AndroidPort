.class Lcom/com2us/module/activeuser/ActiveUser$3;
.super Ljava/lang/Thread;
.source "ActiveUser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/activeuser/ActiveUser;->requestNetwork()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/activeuser/ActiveUser;

.field private final synthetic val$sendData:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/module/activeuser/ActiveUser;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/activeuser/ActiveUser$3;->this$0:Lcom/com2us/module/activeuser/ActiveUser;

    iput-object p2, p0, Lcom/com2us/module/activeuser/ActiveUser$3;->val$sendData:Ljava/lang/String;

    .line 197
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    .line 199
    iget-object v6, p0, Lcom/com2us/module/activeuser/ActiveUser$3;->val$sendData:Ljava/lang/String;

    invoke-static {v6}, Lcom/com2us/module/activeuser/ActiveUserNetwork;->processNetworkTask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 201
    .local v4, "responseMsg":Ljava/lang/String;
    if-eqz v4, :cond_4

    .line 203
    const/4 v0, 0x0

    .line 205
    .local v0, "data":Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;
    :try_start_0
    invoke-static {v4}, Lcom/com2us/module/activeuser/ActiveUserNetwork;->parseReceiveData(Ljava/lang/String;)Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;

    move-result-object v0

    .line 208
    iget-object v6, p0, Lcom/com2us/module/activeuser/ActiveUser$3;->this$0:Lcom/com2us/module/activeuser/ActiveUser;

    invoke-static {v6}, Lcom/com2us/module/activeuser/ActiveUser;->access$0(Lcom/com2us/module/activeuser/ActiveUser;)Lcom/com2us/module/util/Logger;

    move-result-object v6

    invoke-virtual {v6}, Lcom/com2us/module/util/Logger;->isLogged()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 210
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 211
    .local v5, "sb":Ljava/lang/StringBuilder;
    iget-boolean v6, v0, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->isSuccessedVerCheck:Z

    if-eqz v6, :cond_0

    .line 212
    const-string v6, "AppVersionCheck="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v6, v0, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckMsg:Ljava/lang/String;

    if-eqz v6, :cond_5

    const-string v6, "old version"

    :goto_0
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 213
    const-string v7, ", period="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 214
    iget v7, v0, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->verCheckPeriod:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "h"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    :cond_0
    iget-boolean v6, v0, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->isSuccessedUserAgree:Z

    if-eqz v6, :cond_1

    .line 217
    const-string v6, "userinfo_agree_privacy"

    invoke-static {v6}, Lcom/com2us/module/activeuser/ActiveUserProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "SMS"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 218
    .local v2, "isSms":Z
    const-string v6, "UserAgree="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    if-eqz v2, :cond_6

    const-string v6, "SMS"

    :goto_1
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    .end local v2    # "isSms":Z
    :cond_1
    iget-boolean v6, v0, Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;->isSuccessedDownload:Z

    if-eqz v6, :cond_2

    .line 221
    const-string v6, "DownloadCheck="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "referrer"

    invoke-static {v7}, Lcom/com2us/module/activeuser/ActiveUserProperties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    :cond_2
    iget-object v6, p0, Lcom/com2us/module/activeuser/ActiveUser$3;->this$0:Lcom/com2us/module/activeuser/ActiveUser;

    invoke-static {v6}, Lcom/com2us/module/activeuser/ActiveUser;->access$0(Lcom/com2us/module/activeuser/ActiveUser;)Lcom/com2us/module/util/Logger;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/com2us/module/util/Logger;->i(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 231
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    :cond_3
    :goto_2
    if-eqz v0, :cond_4

    .line 232
    iget-object v6, p0, Lcom/com2us/module/activeuser/ActiveUser$3;->this$0:Lcom/com2us/module/activeuser/ActiveUser;

    invoke-static {v6}, Lcom/com2us/module/activeuser/ActiveUser;->access$6(Lcom/com2us/module/activeuser/ActiveUser;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_7

    .line 234
    iget-object v6, p0, Lcom/com2us/module/activeuser/ActiveUser$3;->this$0:Lcom/com2us/module/activeuser/ActiveUser;

    invoke-static {v6}, Lcom/com2us/module/activeuser/ActiveUser;->access$7(Lcom/com2us/module/activeuser/ActiveUser;)Landroid/app/Activity;

    move-result-object v6

    invoke-static {v6}, Lcom/com2us/module/activeuser/ActiveUserProperties;->storeProperties(Landroid/content/Context;)V

    .line 238
    .end local v0    # "data":Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;
    :cond_4
    return-void

    .line 212
    .restart local v0    # "data":Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;
    .restart local v5    # "sb":Ljava/lang/StringBuilder;
    :cond_5
    :try_start_1
    const-string v6, "updated version"

    goto/16 :goto_0

    .line 218
    .restart local v2    # "isSms":Z
    :cond_6
    const-string v6, "No SMS"
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 227
    .end local v2    # "isSms":Z
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    :catch_0
    move-exception v1

    .line 229
    .local v1, "e":Ljava/lang/Exception;
    iget-object v6, p0, Lcom/com2us/module/activeuser/ActiveUser$3;->this$0:Lcom/com2us/module/activeuser/ActiveUser;

    invoke-static {v6}, Lcom/com2us/module/activeuser/ActiveUser;->access$0(Lcom/com2us/module/activeuser/ActiveUser;)Lcom/com2us/module/util/Logger;

    move-result-object v6

    const-string v7, "[ActiveUser][requestNetwork]"

    invoke-virtual {v6, v7, v1}, Lcom/com2us/module/util/Logger;->w(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_2

    .line 232
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_7
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/com2us/module/activeuser/ActiveUserModule;

    .line 233
    .local v3, "module":Lcom/com2us/module/activeuser/ActiveUserModule;
    invoke-interface {v3, v0}, Lcom/com2us/module/activeuser/ActiveUserModule;->responseNetwork(Lcom/com2us/module/activeuser/ActiveUserNetwork$ReceivedData;)V

    goto :goto_3
.end method
