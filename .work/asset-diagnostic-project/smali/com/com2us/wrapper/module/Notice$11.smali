.class Lcom/com2us/wrapper/module/Notice$11;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->useTestServerEx(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$11;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 1120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1124
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$11;->this$0:Lcom/com2us/wrapper/module/Notice;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/com2us/wrapper/module/Notice;->access$9(Lcom/com2us/wrapper/module/Notice;I)I

    .line 1125
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$11;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$32(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1126
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$11;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$26(Lcom/com2us/wrapper/module/Notice;)V

    .line 1128
    :cond_0
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$11;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$27(Lcom/com2us/wrapper/module/Notice;)V

    .line 1129
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$11;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$8(Lcom/com2us/wrapper/module/Notice;)V

    .line 1130
    return-void
.end method
