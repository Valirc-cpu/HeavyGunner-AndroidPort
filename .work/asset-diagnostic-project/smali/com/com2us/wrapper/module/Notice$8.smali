.class Lcom/com2us/wrapper/module/Notice$8;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->create()V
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
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 877
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .prologue
    const/4 v11, 0x5

    const/16 v10, 0x11

    const/4 v9, 0x1

    const/4 v8, 0x0

    const/4 v7, -0x2

    .line 882
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$32(Lcom/com2us/wrapper/module/Notice;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 884
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v2, v3}, Lcom/com2us/wrapper/module/Notice;->access$49(Lcom/com2us/wrapper/module/Notice;Landroid/widget/LinearLayout;)V

    .line 885
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v2, v3}, Lcom/com2us/wrapper/module/Notice;->access$50(Lcom/com2us/wrapper/module/Notice;Landroid/widget/FrameLayout;)V

    .line 886
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    new-instance v3, Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v2, v3}, Lcom/com2us/wrapper/module/Notice;->access$51(Lcom/com2us/wrapper/module/Notice;Landroid/widget/FrameLayout;)V

    .line 889
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$37()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 918
    :goto_0
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$33()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$34()I

    move-result v4

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$35()I

    move-result v5

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$36()I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 920
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    new-instance v3, Lcom/com2us/wrapper/module/Notice$NoticeView;

    iget-object v4, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v5

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$31()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lcom/com2us/wrapper/module/Notice$NoticeView;-><init>(Lcom/com2us/wrapper/module/Notice;Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/com2us/wrapper/module/Notice;->access$52(Lcom/com2us/wrapper/module/Notice;Lcom/com2us/wrapper/module/Notice$NoticeView;)V

    .line 921
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    new-instance v3, Lcom/com2us/wrapper/module/Notice$NoticeView;

    iget-object v4, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v5

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$53()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lcom/com2us/wrapper/module/Notice$NoticeView;-><init>(Lcom/com2us/wrapper/module/Notice;Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/com2us/wrapper/module/Notice;->access$54(Lcom/com2us/wrapper/module/Notice;Lcom/com2us/wrapper/module/Notice$NoticeView;)V

    .line 923
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    new-instance v3, Lcom/com2us/wrapper/module/Notice$NoticeView;

    iget-object v4, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v5

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$55()Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6}, Lcom/com2us/wrapper/module/Notice$NoticeView;-><init>(Lcom/com2us/wrapper/module/Notice;Landroid/content/Context;Landroid/graphics/Bitmap;)V

    invoke-static {v2, v3}, Lcom/com2us/wrapper/module/Notice;->access$56(Lcom/com2us/wrapper/module/Notice;Lcom/com2us/wrapper/module/Notice$NoticeView;)V

    .line 924
    const/4 v1, 0x0

    .line 925
    .local v1, "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/4 v0, 0x0

    .line 956
    .local v0, "flp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$17(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v2

    const/16 v3, 0xa

    const/16 v4, 0xa

    invoke-virtual {v2, v3, v8, v8, v4}, Lcom/com2us/wrapper/module/Notice$NoticeView;->setPadding(IIII)V

    .line 959
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$38()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$40()I

    move-result v3

    invoke-direct {v1, v2, v3, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 960
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$19(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 961
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v1, v7, v7, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 962
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$17(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 964
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$37()I

    move-result v2

    packed-switch v2, :pswitch_data_1

    .line 1038
    :goto_1
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$14()Landroid/app/Activity;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1040
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1042
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2, v9}, Lcom/com2us/wrapper/module/Notice;->access$63(Lcom/com2us/wrapper/module/Notice;Z)V

    .line 1043
    const-string v2, "Created"

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$7(Ljava/lang/String;)V

    .line 1045
    .end local v0    # "flp":Landroid/widget/FrameLayout$LayoutParams;
    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    :cond_0
    return-void

    .line 892
    :pswitch_0
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x50

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 893
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    goto/16 :goto_0

    .line 897
    :pswitch_1
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x30

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 898
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    goto/16 :goto_0

    .line 902
    :pswitch_2
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 903
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    goto/16 :goto_0

    .line 907
    :pswitch_3
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 908
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    goto/16 :goto_0

    .line 912
    :pswitch_4
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 913
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    goto/16 :goto_0

    .line 966
    .restart local v0    # "flp":Landroid/widget/FrameLayout$LayoutParams;
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    :pswitch_5
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 967
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 968
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x35

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 969
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    goto/16 :goto_1

    .line 971
    :pswitch_6
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 972
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 973
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x33

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 974
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    goto/16 :goto_1

    .line 976
    :pswitch_7
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 977
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 978
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x55

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 979
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    goto/16 :goto_1

    .line 981
    :pswitch_8
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 982
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 983
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x53

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 984
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    goto/16 :goto_1

    .line 986
    :pswitch_9
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v1, v7, v7, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 987
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 988
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 989
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x35

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 990
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    goto/16 :goto_1

    .line 992
    :pswitch_a
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v1, v7, v7, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 993
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 995
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .end local v0    # "flp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v0, v7, v7, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 996
    .restart local v0    # "flp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$58()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$59()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$60()I

    move-result v4

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$61()I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 997
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$62(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 999
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, -0x1

    invoke-direct {v1, v2, v7, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1000
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$62(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1002
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x31

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1003
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    goto/16 :goto_1

    .line 1005
    :pswitch_b
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, 0x3

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1006
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1007
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1008
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x33

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1009
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    goto/16 :goto_1

    .line 1011
    :pswitch_c
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v1, v7, v7, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1012
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1013
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1014
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x55

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1015
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    goto/16 :goto_1

    .line 1017
    :pswitch_d
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .end local v0    # "flp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v0, v7, v7, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1018
    .restart local v0    # "flp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$58()I

    move-result v2

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$59()I

    move-result v3

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$60()I

    move-result v4

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$61()I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1019
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$62(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1021
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, -0x1

    invoke-direct {v1, v2, v7, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1022
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$62(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1024
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct {v1, v7, v7, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1025
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1027
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x51

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1028
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    goto/16 :goto_1

    .line 1030
    :pswitch_e
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, 0x3

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1031
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$16(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v3

    invoke-virtual {v2, v3, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1032
    iget-object v2, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v2}, Lcom/com2us/wrapper/module/Notice;->access$30(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/wrapper/module/Notice$8;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v3}, Lcom/com2us/wrapper/module/Notice;->access$57(Lcom/com2us/wrapper/module/Notice;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v2, v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1033
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    const/16 v2, 0x53

    invoke-direct {v1, v7, v7, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1034
    .restart local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    goto/16 :goto_1

    .line 889
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch

    .line 964
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_5
        :pswitch_7
        :pswitch_6
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_e
    .end packed-switch
.end method
