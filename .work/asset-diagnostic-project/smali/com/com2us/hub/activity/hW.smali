.class Lcom/com2us/hub/activity/hW;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubEventType;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/CSHubType$HubEventType;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hW;->a:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/hW;->a:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubEventType;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/HubConstant;->a(I[Ljava/lang/String;I)V

    return-void
.end method
