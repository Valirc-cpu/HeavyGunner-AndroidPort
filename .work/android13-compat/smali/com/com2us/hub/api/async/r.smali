.class Lcom/com2us/hub/api/async/r;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/async/q;

.field private final synthetic a:Lcom/com2us/hub/api/resource/CurrentUser;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/q;Lcom/com2us/hub/api/resource/CurrentUser;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/r;->a:Lcom/com2us/hub/api/async/q;

    iput-object p2, p0, Lcom/com2us/hub/api/async/r;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/async/r;->a:Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->setFriendsFromServer()V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubCommandType;->HubCommandType_FriendList:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V

    return-void
.end method
