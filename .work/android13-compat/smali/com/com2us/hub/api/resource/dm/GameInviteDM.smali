.class public Lcom/com2us/hub/api/resource/dm/GameInviteDM;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljava/lang/String;

.field private a:Lorg/json/JSONObject;

.field private a:Z

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->a:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->b:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->c:Ljava/lang/String;

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, ""

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->a:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->d:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->e:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->a:Z

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public getAppurl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getDownloadurl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getGameappid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getInviteiconurl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getInvitemsg()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getInvitevar()Lorg/json/JSONObject;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->a:Lorg/json/JSONObject;

    return-object v0
.end method

.method public isWasAccepted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->a:Z

    return v0
.end method

.method public setAppurl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->e:Ljava/lang/String;

    return-void
.end method

.method public setDownloadurl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->d:Ljava/lang/String;

    return-void
.end method

.method public setGameappid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->a:Ljava/lang/String;

    return-void
.end method

.method public setInviteiconurl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->b:Ljava/lang/String;

    return-void
.end method

.method public setInvitemsg(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->c:Ljava/lang/String;

    return-void
.end method

.method public setInvitevar(Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->a:Lorg/json/JSONObject;

    return-void
.end method

.method public setWasAccepted(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->a:Z

    return-void
.end method

.method public wasAccepted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->a:Z

    return v0
.end method
