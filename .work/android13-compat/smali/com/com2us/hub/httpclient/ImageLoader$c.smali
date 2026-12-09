.class Lcom/com2us/hub/httpclient/ImageLoader$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/httpclient/ImageLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field public a:Landroid/widget/ImageView;

.field final synthetic a:Lcom/com2us/hub/httpclient/ImageLoader;

.field public a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/httpclient/ImageLoader;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 3

    iput-object p1, p0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Lcom/com2us/hub/httpclient/ImageLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "mj"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Loader Crea: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/httpclient/ImageLoader$c;->a:Landroid/widget/ImageView;

    return-void
.end method
