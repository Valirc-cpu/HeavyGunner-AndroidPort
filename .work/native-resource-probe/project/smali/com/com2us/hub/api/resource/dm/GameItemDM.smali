.class public Lcom/com2us/hub/api/resource/dm/GameItemDM;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljava/lang/String;

.field private a:Lorg/json/JSONObject;

.field private a:Z

.field private b:Ljava/lang/String;

.field private b:Z

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->a:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->b:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->c:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->a:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->d:Ljava/lang/String;

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, ""

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->a:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->e:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->f:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->b:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->g:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->h:Ljava/lang/String;

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public getAppurl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadurl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getExpiredate()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getItemactionurl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->g:Ljava/lang/String;

    return-object v0
.end method

.method public getItemappid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getItemdesc()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getItemimgurl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getItemname()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getItemvar()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->a:Lorg/json/JSONObject;

    return-object v0
.end method

.method public isPaidItem()Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->a:Z

    return v0
.end method

.method public isWasReceived()Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->b:Z

    return v0
.end method

.method public setAppurl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->f:Ljava/lang/String;

    return-void
.end method

.method public setDownloadurl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->e:Ljava/lang/String;

    return-void
.end method

.method public setExpiredate(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->h:Ljava/lang/String;

    return-void
.end method

.method public setItemactionurl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->g:Ljava/lang/String;

    return-void
.end method

.method public setItemappid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->a:Ljava/lang/String;

    return-void
.end method

.method public setItemdesc(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->c:Ljava/lang/String;

    return-void
.end method

.method public setItemimgurl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->d:Ljava/lang/String;

    return-void
.end method

.method public setItemname(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->b:Ljava/lang/String;

    return-void
.end method

.method public setItemvar(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->a:Lorg/json/JSONObject;

    return-void
.end method

.method public setPaidItem(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->a:Z

    return-void
.end method

.method public setWasReceived(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->b:Z

    return-void
.end method

.method public wasReceived()Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/api/resource/dm/GameItemDM;->b:Z

    return v0
.end method
