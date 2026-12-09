.class Lcom/com2us/hub/activity/F;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityDirectMessageWrite;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityDirectMessageWrite;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/F;->a:Lcom/com2us/hub/activity/ActivityDirectMessageWrite;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/F;->a:Lcom/com2us/hub/activity/ActivityDirectMessageWrite;

    const-string v1, "\ud3f4\uc2a4\ud2b8 \ub85c\uadf8\uc778"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
