.class Lcom/com2us/hub/internal/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/internal/CSHubInternal;


# direct methods
.method constructor <init>(Lcom/com2us/hub/internal/CSHubInternal;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/internal/a;->a:Lcom/com2us/hub/internal/CSHubInternal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Landroid/os/Looper;->prepare()V

    iget-object v0, p0, Lcom/com2us/hub/internal/a;->a:Lcom/com2us/hub/internal/CSHubInternal;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->a(Lcom/com2us/hub/internal/CSHubInternal;Landroid/os/Handler;)V

    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method
