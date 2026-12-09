.class Lcom/com2us/hub/facebook/b;
.super Ljava/lang/Thread;


# instance fields
.field private final synthetic a:Landroid/os/Bundle;

.field private final synthetic a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

.field final synthetic a:Lcom/com2us/hub/facebook/AsyncFacebookRunner;

.field private final synthetic a:Ljava/lang/Object;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic b:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/facebook/AsyncFacebookRunner;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/facebook/b;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner;

    iput-object p2, p0, Lcom/com2us/hub/facebook/b;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/facebook/b;->a:Landroid/os/Bundle;

    iput-object p4, p0, Lcom/com2us/hub/facebook/b;->b:Ljava/lang/String;

    iput-object p5, p0, Lcom/com2us/hub/facebook/b;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    iput-object p6, p0, Lcom/com2us/hub/facebook/b;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/facebook/b;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner;

    iget-object v0, v0, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->a:Lcom/com2us/hub/facebook/Facebook;

    iget-object v1, p0, Lcom/com2us/hub/facebook/b;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/hub/facebook/b;->a:Landroid/os/Bundle;

    iget-object v3, p0, Lcom/com2us/hub/facebook/b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/facebook/Facebook;->request(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/facebook/b;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    iget-object v2, p0, Lcom/com2us/hub/facebook/b;->a:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;->onComplete(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    :goto_0
    return-void

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/com2us/hub/facebook/b;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    iget-object v2, p0, Lcom/com2us/hub/facebook/b;->a:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;->onFileNotFoundException(Ljava/io/FileNotFoundException;Ljava/lang/Object;)V

    goto :goto_0

    :catch_1
    move-exception v0

    iget-object v1, p0, Lcom/com2us/hub/facebook/b;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    iget-object v2, p0, Lcom/com2us/hub/facebook/b;->a:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;->onMalformedURLException(Ljava/net/MalformedURLException;Ljava/lang/Object;)V

    goto :goto_0

    :catch_2
    move-exception v0

    iget-object v1, p0, Lcom/com2us/hub/facebook/b;->a:Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;

    iget-object v2, p0, Lcom/com2us/hub/facebook/b;->a:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;->onIOException(Ljava/io/IOException;Ljava/lang/Object;)V

    goto :goto_0
.end method
