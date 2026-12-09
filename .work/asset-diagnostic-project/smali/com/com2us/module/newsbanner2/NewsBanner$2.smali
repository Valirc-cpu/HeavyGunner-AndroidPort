.class Lcom/com2us/module/newsbanner2/NewsBanner$2;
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

.field private final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBanner;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBanner$2;->this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

    iput p2, p0, Lcom/com2us/module/newsbanner2/NewsBanner$2;->val$type:I

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 123
    iget-object v0, p0, Lcom/com2us/module/newsbanner2/NewsBanner$2;->this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

    iget v1, p0, Lcom/com2us/module/newsbanner2/NewsBanner$2;->val$type:I

    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBanner$2;->this$0:Lcom/com2us/module/newsbanner2/NewsBanner;

    invoke-static {v2}, Lcom/com2us/module/newsbanner2/NewsBanner;->access$2(Lcom/com2us/module/newsbanner2/NewsBanner;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/com2us/module/newsbanner2/NewsBanner;->access$3(Lcom/com2us/module/newsbanner2/NewsBanner;II)V

    .line 124
    return-void
.end method
