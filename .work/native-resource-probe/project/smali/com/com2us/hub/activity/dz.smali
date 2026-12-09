.class Lcom/com2us/hub/activity/dz;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic b:Ljava/lang/String;

.field private final synthetic c:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dz;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    iput-object p2, p0, Lcom/com2us/hub/activity/dz;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/activity/dz;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/com2us/hub/activity/dz;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/dz;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->setJoinTempPassword(Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/com2us/hub/activity/dz;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->setJoinTempEmail(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dz;->c:Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->setJoinTempUsername(Ljava/lang/String;)V

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ActivityJoinAdditional username : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/hub/activity/dz;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " email : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/dz;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginRegisterDone:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->postHandlerForEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    return-void
.end method
