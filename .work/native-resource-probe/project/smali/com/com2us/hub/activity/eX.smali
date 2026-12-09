.class Lcom/com2us/hub/activity/eX;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/eV;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/eV;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eX;->a:Lcom/com2us/hub/activity/eV;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/com2us/hub/activity/eX;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/eX;->a:Lcom/com2us/hub/activity/eV;

    invoke-static {v0}, Lcom/com2us/hub/activity/eV;->a(Lcom/com2us/hub/activity/eV;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->b(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    return-void
.end method
