.class Lcom/com2us/game/MainActivity$31;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/game/MainActivity;->UicSetTextInputProperty_KEYBOARD_TYPE(II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/game/MainActivity;

.field private final synthetic val$handle:I


# direct methods
.method constructor <init>(Lcom/com2us/game/MainActivity;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    iput p2, p0, Lcom/com2us/game/MainActivity$31;->val$handle:I

    .line 2102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized run()V
    .locals 4

    .prologue
    const/4 v1, 0x1

    .line 2104
    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$31;->val$handle:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/widget/EditText;->getInputType()I

    move-result v0

    .line 2105
    .local v0, "beforeType":I
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$30(Lcom/com2us/game/MainActivity;)[I

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$31;->val$handle:I

    aget v2, v2, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    packed-switch v2, :pswitch_data_0

    .line 2173
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 2107
    :pswitch_0
    and-int/lit8 v2, v0, 0xf

    if-ne v2, v1, :cond_1

    .line 2108
    and-int/lit16 v2, v0, 0xff0

    if-eqz v2, :cond_0

    .line 2109
    :cond_1
    and-int/lit8 v2, v0, 0xf

    if-eq v2, v1, :cond_2

    .line 2110
    :try_start_1
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/com2us/game/MainActivity;->access$18(Lcom/com2us/game/MainActivity;Z)V

    .line 2111
    and-int/lit8 v0, v0, -0x10

    .line 2112
    or-int/lit8 v0, v0, 0x1

    .line 2114
    :cond_2
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    iget v3, p0, Lcom/com2us/game/MainActivity$31;->val$handle:I

    invoke-virtual {v2, v3}, Lcom/com2us/game/MainActivity;->UicGetTextInputProperty_SECURE(I)I

    move-result v2

    if-ne v2, v1, :cond_4

    .line 2116
    .local v1, "secureflag":Z
    :goto_1
    and-int/lit16 v0, v0, -0xff1

    .line 2117
    if-eqz v1, :cond_3

    .line 2118
    or-int/lit16 v0, v0, 0x80

    .line 2119
    :cond_3
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$31;->val$handle:I

    aget-object v2, v2, v3

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setInputType(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2104
    .end local v0    # "beforeType":I
    .end local v1    # "secureflag":Z
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2

    .line 2115
    .restart local v0    # "beforeType":I
    :cond_4
    const/4 v1, 0x0

    goto :goto_1

    .line 2123
    :pswitch_1
    and-int/lit8 v2, v0, 0xf

    if-ne v2, v1, :cond_5

    .line 2124
    and-int/lit16 v2, v0, 0xff0

    const/16 v3, 0x10

    if-eq v2, v3, :cond_0

    .line 2125
    :cond_5
    and-int/lit8 v2, v0, 0xf

    if-eq v2, v1, :cond_6

    .line 2126
    :try_start_2
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/com2us/game/MainActivity;->access$18(Lcom/com2us/game/MainActivity;Z)V

    .line 2127
    and-int/lit8 v0, v0, -0x10

    .line 2128
    or-int/lit8 v0, v0, 0x1

    .line 2133
    :cond_6
    and-int/lit16 v0, v0, -0xff1

    .line 2136
    or-int/lit8 v0, v0, 0x10

    .line 2137
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$31;->val$handle:I

    aget-object v2, v2, v3

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setInputType(I)V

    goto :goto_0

    .line 2141
    :pswitch_2
    and-int/lit8 v2, v0, 0xf

    if-ne v2, v1, :cond_7

    .line 2142
    and-int/lit16 v2, v0, 0xff0

    const/16 v3, 0x20

    if-eq v2, v3, :cond_0

    .line 2143
    :cond_7
    and-int/lit8 v2, v0, 0xf

    if-eq v2, v1, :cond_8

    .line 2144
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/com2us/game/MainActivity;->access$18(Lcom/com2us/game/MainActivity;Z)V

    .line 2145
    and-int/lit8 v0, v0, -0x10

    .line 2146
    or-int/lit8 v0, v0, 0x1

    .line 2151
    :cond_8
    and-int/lit16 v0, v0, -0xff1

    .line 2154
    or-int/lit8 v0, v0, 0x20

    .line 2155
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$31;->val$handle:I

    aget-object v2, v2, v3

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setInputType(I)V

    goto/16 :goto_0

    .line 2159
    :pswitch_3
    and-int/lit8 v2, v0, 0xf

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    .line 2160
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/com2us/game/MainActivity;->access$18(Lcom/com2us/game/MainActivity;Z)V

    .line 2161
    and-int/lit8 v0, v0, -0x10

    .line 2162
    or-int/lit8 v0, v0, 0x2

    .line 2166
    and-int/lit16 v0, v0, -0xff1

    .line 2169
    iget-object v2, p0, Lcom/com2us/game/MainActivity$31;->this$0:Lcom/com2us/game/MainActivity;

    invoke-static {v2}, Lcom/com2us/game/MainActivity;->access$16(Lcom/com2us/game/MainActivity;)[Landroid/widget/EditText;

    move-result-object v2

    iget v3, p0, Lcom/com2us/game/MainActivity$31;->val$handle:I

    aget-object v2, v2, v3

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setInputType(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_0

    .line 2105
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method
