.class public Lcom/com2us/hub/api/resource/dm/DirectMessage;
.super Ljava/lang/Object;


# instance fields
.field private a:Lcom/com2us/hub/api/resource/dm/Attachment;

.field private a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

.field private a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

.field private a:Lcom/com2us/hub/api/resource/dm/MessageViaInfo;

.field private a:Ljava/lang/String;

.field private a:Z

.field private b:Ljava/lang/String;

.field private b:Z

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/MessageViaInfo;

    iput-object v1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    iput-object v1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    iput-object v1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/Attachment;

    return-void
.end method


# virtual methods
.method public getAttachedImageThumbURL()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getAttachedImageURL()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getAttachment()Lcom/com2us/hub/api/resource/dm/Attachment;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/Attachment;

    return-object v0
.end method

.method public getFrom()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->j:Ljava/lang/String;

    return-object v0
.end method

.method public getHubgameinvite()Lcom/com2us/hub/api/resource/dm/GameInviteDM;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    return-object v0
.end method

.method public getHubgameitem()Lcom/com2us/hub/api/resource/dm/GameItemDM;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    return-object v0
.end method

.method public getMessageViaInfo()Lcom/com2us/hub/api/resource/dm/MessageViaInfo;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/MessageViaInfo;

    return-object v0
.end method

.method public getMsgContext()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getMsgId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getOpponentUserUid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getRecipientuid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getSenderuid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->g:Ljava/lang/String;

    return-object v0
.end method

.method public getViaid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getWriteDate()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->d:Ljava/lang/String;

    return-object v0
.end method

.method public isNew()Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->b:Z

    return v0
.end method

.method public isSendMessage()Z
    .locals 1

    iget-boolean v0, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Z

    return v0
.end method

.method public setAttachedImageThumbURL(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->e:Ljava/lang/String;

    return-void
.end method

.method public setAttachedImageURL(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->f:Ljava/lang/String;

    return-void
.end method

.method public setAttachment(Lcom/com2us/hub/api/resource/dm/Attachment;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/Attachment;

    return-void
.end method

.method public setFrom(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->j:Ljava/lang/String;

    return-void
.end method

.method public setHubgameinvite(Lcom/com2us/hub/api/resource/dm/GameInviteDM;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    return-void
.end method

.method public setHubgameitem(Lcom/com2us/hub/api/resource/dm/GameItemDM;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    return-void
.end method

.method public setMessageViaInfo(Lcom/com2us/hub/api/resource/dm/MessageViaInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Lcom/com2us/hub/api/resource/dm/MessageViaInfo;

    return-void
.end method

.method public setMsgContext(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->c:Ljava/lang/String;

    return-void
.end method

.method public setMsgId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Ljava/lang/String;

    return-void
.end method

.method public setNew(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->b:Z

    return-void
.end method

.method public setOpponentUserUid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->b:Ljava/lang/String;

    return-void
.end method

.method public setRecipientuid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->h:Ljava/lang/String;

    return-void
.end method

.method public setSendMessage(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->a:Z

    return-void
.end method

.method public setSenderuid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->g:Ljava/lang/String;

    return-void
.end method

.method public setViaid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->i:Ljava/lang/String;

    return-void
.end method

.method public setWriteDate(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/DirectMessage;->d:Ljava/lang/String;

    return-void
.end method
