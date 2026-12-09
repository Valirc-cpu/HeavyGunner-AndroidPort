.class Lcom/com2us/module/newsbanner2/NewsBannerUI$10;
.super Ljava/lang/Object;
.source "NewsBannerUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/newsbanner2/NewsBannerUI;->setNewsBannerBitmap(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;


# direct methods
.method constructor <init>(Lcom/com2us/module/newsbanner2/NewsBannerUI;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    .line 476
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .prologue
    .line 480
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$18(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/ImageView;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v3}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$19(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 482
    const/4 v1, 0x0

    .line 484
    .local v1, "moveLength":I
    :try_start_0
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$15(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 503
    :goto_0
    return-void

    .line 487
    :pswitch_0
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v3}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$20(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I

    move-result v3

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v4}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$19(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v4}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$21(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I

    move-result v4

    mul-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x64

    invoke-static {v2, v3}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$22(Lcom/com2us/module/newsbanner2/NewsBannerUI;I)V

    .line 488
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$3(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v4}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$16(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 489
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v2, v2, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabViewParam:Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 499
    :catch_0
    move-exception v0

    .line 500
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 493
    .end local v0    # "e":Ljava/lang/Exception;
    :pswitch_1
    :try_start_1
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v3}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$21(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$22(Lcom/com2us/module/newsbanner2/NewsBannerUI;I)V

    .line 494
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v2}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$19(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v3}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$9(Lcom/com2us/module/newsbanner2/NewsBannerUI;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v4}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$23(Lcom/com2us/module/newsbanner2/NewsBannerUI;)F

    move-result v4

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    float-to-int v1, v2

    .line 495
    iget-object v2, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    iget-object v2, v2, Lcom/com2us/module/newsbanner2/NewsBannerUI;->tabViewParam:Landroid/widget/FrameLayout$LayoutParams;

    iget-object v3, p0, Lcom/com2us/module/newsbanner2/NewsBannerUI$10;->this$0:Lcom/com2us/module/newsbanner2/NewsBannerUI;

    invoke-static {v3}, Lcom/com2us/module/newsbanner2/NewsBannerUI;->access$16(Lcom/com2us/module/newsbanner2/NewsBannerUI;)I

    move-result v3

    mul-int/2addr v3, v1

    div-int/lit8 v3, v3, 0x64

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    .line 484
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
