.class Lcom/com2us/hub/facebook/a;
.super Ljava/lang/Thread;


# instance fields
.field private final synthetic a:Landroid/content/Context;

.field private final synthetic a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

.field final synthetic a:Lcom/com2us/hub/facebook/AsyncFacebookRunner;

.field private final synthetic a:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/com2us/hub/facebook/AsyncFacebookRunner;Landroid/content/Context;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/facebook/a;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner;

    iput-object p2, p0, Lcom/com2us/hub/facebook/a;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/com2us/hub/facebook/a;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    iput-object p4, p0, Lcom/com2us/hub/facebook/a;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/facebook/a;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner;

    iget-object v0, v0, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->a:Lcom/com2us/hub/facebook/Facebook;

    iget-object v1, p0, Lcom/com2us/hub/facebook/a;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/facebook/Facebook;->logout(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "false"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/facebook/a;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    new-instance v1, Lcom/com2us/hub/facebook/FacebookError;

    const-string v2, "auth.expireSession failed"

    invoke-direct {v1, v2}, Lcom/com2us/hub/facebook/FacebookError;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/com2us/hub/facebook/a;->a:Ljava/lang/Object;

    invoke-interface {v0, v1, v2}, Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;->onFacebookError(Lcom/com2us/hub/facebook/FacebookError;Ljava/lang/Object;)V

    :goto_0
    return-void

    :cond_1
    iget-object v1, p0, Lcom/com2us/hub/facebook/a;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    iget-object v2, p0, Lcom/com2us/hub/facebook/a;->a:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;->onComplete(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/com2us/hub/facebook/a;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    iget-object v2, p0, Lcom/com2us/hub/facebook/a;->a:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;->onFileNotFoundException(Ljava/io/FileNotFoundException;Ljava/lang/Object;)V

    goto :goto_0

    :catch_1
    move-exception v0

    iget-object v1, p0, Lcom/com2us/hub/facebook/a;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    iget-object v2, p0, Lcom/com2us/hub/facebook/a;->a:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;->onMalformedURLException(Ljava/net/MalformedURLException;Ljava/lang/Object;)V

    goto :goto_0

    :catch_2
    move-exception v0

    iget-object v1, p0, Lcom/com2us/hub/facebook/a;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    iget-object v2, p0, Lcom/com2us/hub/facebook/a;->a:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;->onIOException(Ljava/io/IOException;Ljava/lang/Object;)V

    goto :goto_0
.end method
