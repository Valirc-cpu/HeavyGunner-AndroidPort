.class Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;
.super Ljava/lang/Thread;
.source "NewsBannerNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->request(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

.field private final synthetic val$pid:I

.field private final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;II)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    iput p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->val$type:I

    iput p3, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->val$pid:I

    .line 147
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 150
    :try_start_0
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    iget v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->val$type:I

    iget v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->val$pid:I

    invoke-static {v3, v4, v5}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->access$0(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;II)[Ljava/lang/String;

    move-result-object v2

    .line 151
    .local v2, "sendData":[Ljava/lang/String;
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    const/4 v4, 0x0

    aget-object v4, v2, v4

    const/4 v5, 0x1

    aget-object v5, v2, v5

    invoke-static {v3, v4, v5}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->access$1(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v1

    .line 152
    .local v1, "responseData":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 154
    :try_start_1
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    iget v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->val$type:I

    iget v5, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->val$pid:I

    invoke-static {v3, v4, v1, v5}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->access$2(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;ILjava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 163
    .end local v1    # "responseData":Ljava/lang/String;
    .end local v2    # "sendData":[Ljava/lang/String;
    :cond_0
    :goto_0
    return-void

    .line 155
    .restart local v1    # "responseData":Ljava/lang/String;
    .restart local v2    # "sendData":[Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 156
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerNetwork$1;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerNetwork;

    invoke-static {v3}, Lcom/com2us/module/newsbanner2/NewsBannerNetwork;->access$3(Lcom/com2us/module/newsbanner2/NewsBannerNetwork;)Lcom/com2us/module/newsbanner2/NewsBanner;

    move-result-object v3

    const/4 v4, -0x3

    invoke-virtual {v3, v4}, Lcom/com2us/module/newsbanner2/NewsBanner;->runNewsBannerCallback(I)V

    .line 157
    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 159
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v1    # "responseData":Ljava/lang/String;
    .end local v2    # "sendData":[Ljava/lang/String;
    :catch_1
    move-exception v0

    .line 161
    .restart local v0    # "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method
