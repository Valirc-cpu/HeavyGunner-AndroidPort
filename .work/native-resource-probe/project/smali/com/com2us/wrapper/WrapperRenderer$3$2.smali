.class Lcom/com2us/wrapper/WrapperRenderer$3$2;
.super Ljava/lang/Object;
.source "WrapperRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperRenderer$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/com2us/wrapper/WrapperRenderer$3;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/WrapperRenderer$3;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperRenderer$3$2;->this$1:Lcom/com2us/wrapper/WrapperRenderer$3;

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 206
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$3$2;->this$1:Lcom/com2us/wrapper/WrapperRenderer$3;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperRenderer$3;->access$0(Lcom/com2us/wrapper/WrapperRenderer$3;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperRenderer;->onNativeResume()V

    .line 207
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$3$2;->this$1:Lcom/com2us/wrapper/WrapperRenderer$3;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperRenderer$3;->access$0(Lcom/com2us/wrapper/WrapperRenderer$3;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v0

    const/4 v1, 0x4

    iput v1, v0, Lcom/com2us/wrapper/WrapperRenderer;->rendererState:I

    .line 208
    iget-object v0, p0, Lcom/com2us/wrapper/WrapperRenderer$3$2;->this$1:Lcom/com2us/wrapper/WrapperRenderer$3;

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperRenderer$3;->access$0(Lcom/com2us/wrapper/WrapperRenderer$3;)Lcom/com2us/wrapper/WrapperRenderer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/wrapper/WrapperRenderer;->processResumeClet()V

    .line 209
    return-void
.end method
