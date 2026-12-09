.class Lcom/com2us/module/newsbanner2/NewsBanner$3;
.super Ljava/lang/Object;
.source "NewsBanner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBanner;->newsBannerInit(IIILcom/com2us/module/newsbanner2/NewsBannerCallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

.field private final synthetic val$cb:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

.field private final synthetic val$offsetVal:I

.field private final synthetic val$orientation:I

.field private final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBanner;IIILcom/com2us/module/newsbanner2/NewsBannerCallBack;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

    iput p2, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->val$orientation:I

    iput p3, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->val$position:I

    iput p4, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->val$offsetVal:I

    iput-object p5, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->val$cb:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 193
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBanner;->access$4(Lcom/com2us/module/newsbanner2/NewsBanner;)Lcom/com2us/module/newsbanner2/NewsBannerUI;

    move-result-object v0

    iget v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->val$orientation:I

    iget v2, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->val$position:I

    iget v3, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->val$offsetVal:I

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->val$cb:Lcom/com2us/module/newsbanner2/NewsBannerCallBack;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->createUI(IIILcom/com2us/module/newsbanner2/NewsBannerCallBack;)V

    .line 195
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

    invoke-virtual {v0, v5, v5}, Lcom/com2us/module/newsbanner2/NewsBanner;->requestToServer(II)V

    .line 197
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner$3;->this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

    invoke-static {v0}, Lcom/com2us/module/newsbanner2/NewsBanner;->access$5(Lcom/com2us/module/newsbanner2/NewsBanner;)Z

    .line 198
    return-void
.end method
