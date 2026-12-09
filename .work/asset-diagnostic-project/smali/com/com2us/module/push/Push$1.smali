.class Lcom/com2us/module/push/Push$1;
.super Ljava/lang/Object;
.source "Push.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/push/Push;-><init>(Landroid/app/Activity;ZZLcom/com2us/module/view/SurfaceViewWrapper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/push/Push;


# direct methods
.method constructor <init>(Lcom/com2us/module/push/Push;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/push/Push$1;->this$0:Lcom/com2us/module/push/Push;

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 158
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/module/push/Push;->sendToServer(ILjava/lang/String;)I

    .line 161
    iget-object v0, p0, Lcom/com2us/module/push/Push$1;->this$0:Lcom/com2us/module/push/Push;

    invoke-static {}, Lcom/com2us/module/push/Push;->access$0()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/module/push/Push;->setPush(I)V

    .line 162
    return-void
.end method
