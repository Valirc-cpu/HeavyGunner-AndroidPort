.class Lcom/com2us/hub/activity/MoreGamesGallery$a;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/MoreGamesGallery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/MoreGamesGallery;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/MoreGamesGallery;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/MoreGamesGallery$a;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public a(J)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->removeMessages(I)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery$a;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    iget-object v0, v0, Lcom/com2us/hub/activity/MoreGamesGallery;->rollingHandler:Lcom/com2us/hub/activity/MoreGamesGallery$a;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/activity/MoreGamesGallery$a;->a(J)V

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery$a;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesGallery;->alignGallery()V

    iget-object v0, p0, Lcom/com2us/hub/activity/MoreGamesGallery$a;->a:Lcom/com2us/hub/activity/MoreGamesGallery;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/MoreGamesGallery;->slideRight()V

    return-void
.end method
