.class Lcom/com2us/hub/api/ui/dynimicloading/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/ui/dynimicloading/a;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/ui/dynimicloading/a;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/dynimicloading/b;->a:Lcom/com2us/hub/api/ui/dynimicloading/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/api/ui/dynimicloading/b;->a:Lcom/com2us/hub/api/ui/dynimicloading/a;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/dynimicloading/a;->a(Lcom/com2us/hub/api/ui/dynimicloading/a;)Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;->a(Lcom/com2us/hub/api/ui/dynimicloading/OnScrollListenerForListView;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
