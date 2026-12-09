.class Lcom/com2us/module/newsbanner2/NewsBanner$1;
.super Ljava/lang/Object;
.source "NewsBanner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

.field private final synthetic val$reward:I

.field private final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBanner;II)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBanner$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

    iput p2, p0, Lcom/com2us/module/newsbanner2/NewsBanner$1;->val$type:I

    iput p3, p0, Lcom/com2us/module/newsbanner2/NewsBanner$1;->val$reward:I

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 111
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

    iget v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner$1;->val$type:I

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBanner$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

    invoke-static {v2}, Lcom/com2us/module/newsbanner2/NewsBanner;->access$0(Lcom/com2us/module/newsbanner2/NewsBanner;)I

    move-result v2

    iget v3, p0, Lcom/com2us/module/newsbanner2/NewsBanner$1;->val$reward:I

    invoke-static {v0, v1, v2, v3}, Lcom/com2us/module/newsbanner2/NewsBanner;->access$1(Lcom/com2us/module/newsbanner2/NewsBanner;III)V

    .line 112
    return-void
.end method
