.class Lcom/com2us/hub/httpclient/ImageLoader$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/httpclient/ImageLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "e"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/httpclient/ImageLoader;

.field private a:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack",
            "<",
            "Lcom/com2us/hub/httpclient/ImageLoader$c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/com2us/hub/httpclient/ImageLoader;)V
    .locals 1

    iput-object p1, p0, Lcom/com2us/hub/httpclient/ImageLoader$e;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$e;->a:Ljava/util/Stack;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/httpclient/ImageLoader$e;)Ljava/util/Stack;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$e;->a:Ljava/util/Stack;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/httpclient/ImageLoader$e;Ljava/util/Stack;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/httpclient/ImageLoader$e;->a:Ljava/util/Stack;

    return-void
.end method


# virtual methods
.method public a(Landroid/widget/ImageView;)V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$e;->a:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-lt v1, v0, :cond_0

    :goto_1
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$e;->a:Ljava/util/Stack;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/httpclient/ImageLoader$c;

    iget-object v0, v0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Landroid/widget/ImageView;

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/httpclient/ImageLoader$e;->a:Ljava/util/Stack;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method
