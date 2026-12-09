.class Lcom/com2us/hub/facebook/LoginButton$c;
.super Lcom/com2us/hub/facebook/BaseRequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/facebook/LoginButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/facebook/LoginButton;


# direct methods
.method private constructor <init>(Lcom/com2us/hub/facebook/LoginButton;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/facebook/LoginButton$c;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-direct {p0}, Lcom/com2us/hub/facebook/BaseRequestListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/facebook/LoginButton;Lcom/com2us/hub/facebook/LoginButton$c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/facebook/LoginButton$c;-><init>(Lcom/com2us/hub/facebook/LoginButton;)V

    return-void
.end method


# virtual methods
.method public onComplete(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton$c;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-static {v0}, Lcom/com2us/hub/facebook/LoginButton;->a(Lcom/com2us/hub/facebook/LoginButton;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/facebook/e;

    invoke-direct {v1, p0}, Lcom/com2us/hub/facebook/e;-><init>(Lcom/com2us/hub/facebook/LoginButton$c;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
