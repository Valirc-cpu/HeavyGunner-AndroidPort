.class Lcom/com2us/hub/activity/hT;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubCommandType;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hT;->a:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    iput p2, p0, Lcom/com2us/hub/activity/hT;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/hT;->a:Lcom/com2us/hub/api/CSHubType$HubCommandType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->ordinal()I

    move-result v0

    iget v1, p0, Lcom/com2us/hub/activity/hT;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/com2us/hub/activity/HubConstant;->a(II[Ljava/lang/String;I)V

    return-void
.end method
