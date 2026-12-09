.class Lcom/com2us/hub/facebook/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/facebook/LoginButton$c;


# direct methods
.method constructor <init>(Lcom/com2us/hub/facebook/LoginButton$c;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/facebook/e;->a:Lcom/com2us/hub/facebook/LoginButton$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lcom/com2us/hub/facebook/SessionEvents;->onLogoutFinish()V

    return-void
.end method
