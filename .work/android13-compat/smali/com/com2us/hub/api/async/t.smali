.class Lcom/com2us/hub/api/async/t;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/async/AsyncRawXMLRequest;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic b:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncRawXMLRequest;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/t;->a:Lcom/com2us/hub/api/async/AsyncRawXMLRequest;

    iput-object p2, p0, Lcom/com2us/hub/api/async/t;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/api/async/t;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    invoke-static {}, Lcom/com2us/hub/httpclient/HttpClient;->getRosemaryHttp()Lcom/com2us/hub/httpclient/RosemaryHttp;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/api/async/t;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/hub/api/async/t;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/httpclient/RosemaryHttp;->post(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "offline"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "timeout"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "unknownhost"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/com2us/hub/api/async/t;->a:Lcom/com2us/hub/api/async/AsyncRawXMLRequest;

    iget-object v1, v1, Lcom/com2us/hub/api/async/AsyncRawXMLRequest;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateRawXMLRequest;

    invoke-interface {v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateRawXMLRequest;->onFail()V

    :cond_1
    iget-object v1, p0, Lcom/com2us/hub/api/async/t;->a:Lcom/com2us/hub/api/async/AsyncRawXMLRequest;

    iget-object v1, v1, Lcom/com2us/hub/api/async/AsyncRawXMLRequest;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateRawXMLRequest;

    invoke-interface {v1, v0}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateRawXMLRequest;->onSuccess(Ljava/lang/String;)V

    return-void
.end method
