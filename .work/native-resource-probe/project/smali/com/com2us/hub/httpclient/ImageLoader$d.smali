.class Lcom/com2us/hub/httpclient/ImageLoader$d;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/httpclient/ImageLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "d"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/httpclient/ImageLoader;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/httpclient/ImageLoader;)V
    .locals 1

    iput-object p1, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/com2us/hub/httpclient/ImageLoader$d;->setPriority(I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    monitor-enter v0

    monitor-exit v0

    :cond_1
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    monitor-exit v1

    :cond_2
    :goto_0
    return-void

    :cond_3
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/httpclient/ImageLoader$c;

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    const-string v1, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Loader Draw : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " size : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v3}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Stack;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    iget-object v2, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v1}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v3, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v3, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    new-instance v1, Lcom/com2us/hub/httpclient/ImageLoader$a;

    iget-object v3, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    iget-object v4, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Landroid/widget/ImageView;

    invoke-direct {v1, v3, v2, v4}, Lcom/com2us/hub/httpclient/ImageLoader$a;-><init>(Lcom/com2us/hub/httpclient/ImageLoader;Landroid/graphics/Bitmap;Landroid/widget/ImageView;)V

    iget-object v0, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_4
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v1

    monitor-enter v1
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_5
    :try_start_4
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-virtual {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->stopThread()V
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    const-string v0, "mj"

    const-string v1, "PhotosLoader NullPointerException"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v1

    monitor-enter v1

    :try_start_5
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    monitor-exit v1

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw v0
    :try_end_7
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7} :catch_0

    :catchall_2
    move-exception v0

    :try_start_8
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :try_start_9
    throw v0
    :try_end_9
    .catch Ljava/lang/NullPointerException; {:try_start_9 .. :try_end_9} :catch_0

    :cond_6
    :try_start_a
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Lcom/com2us/hub/httpclient/ImageLoader$e;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/httpclient/ImageLoader$e;->a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/httpclient/ImageLoader$c;

    monitor-exit v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    iget-object v2, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v1, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-static {v1}, Lcom/com2us/hub/httpclient/ImageLoader;->a(Lcom/com2us/hub/httpclient/ImageLoader;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v3, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Ljava/lang/String;

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v3, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Lcom/com2us/hub/httpclient/ImageLoader$a;

    iget-object v3, p0, Lcom/com2us/hub/httpclient/ImageLoader$d;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    iget-object v4, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Landroid/widget/ImageView;

    invoke-direct {v1, v3, v2, v4}, Lcom/com2us/hub/httpclient/ImageLoader$a;-><init>(Lcom/com2us/hub/httpclient/ImageLoader;Landroid/graphics/Bitmap;Landroid/widget/ImageView;)V

    iget-object v0, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_0
.end method
