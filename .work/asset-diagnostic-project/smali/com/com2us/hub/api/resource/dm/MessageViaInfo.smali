.class public Lcom/com2us/hub/api/resource/dm/MessageViaInfo;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAppid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getDescriptionurl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getGameIndex()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getGamename()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;->a:Ljava/lang/String;

    return-object v0
.end method

.method public setAppid(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;->d:Ljava/lang/String;

    return-void
.end method

.method public setDescriptionurl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;->e:Ljava/lang/String;

    return-void
.end method

.method public setGameIndex(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;->c:Ljava/lang/String;

    return-void
.end method

.method public setGamename(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;->b:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/dm/MessageViaInfo;->a:Ljava/lang/String;

    return-void
.end method
