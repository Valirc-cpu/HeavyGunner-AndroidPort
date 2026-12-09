.class Lcom/com2us/hub/activity/cA;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/cw;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/cw;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/cA;)Lcom/com2us/hub/activity/cw;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v1}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v1}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v1}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v1, "U"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v1, "R.drawable.hub_bloodtype_u"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    const-string v1, "U"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v1, "R.drawable.hub_gender_u"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_3
    :goto_1
    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v1}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/resource/CountryFlag;->getDrawableWithCountry2Code(Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v1}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->d(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->e(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v1, "R.drawable.hub_status_off"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/cB;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/cB;-><init>(Lcom/com2us/hub/activity/cA;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_2
    return-void

    :cond_4
    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v1, "A"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v1, "R.drawable.hub_bloodtype_a"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->finish()V

    goto :goto_2

    :cond_5
    :try_start_1
    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v1, "B"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v1, "R.drawable.hub_bloodtype_b"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_0

    :cond_6
    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v1, "AB"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v1, "R.drawable.hub_bloodtype_ab"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_0

    :cond_7
    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v1, "O"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v1, "R.drawable.hub_bloodtype_o"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_0

    :cond_8
    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    const-string v1, "M"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v1, "R.drawable.hub_gender_man"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_1

    :cond_9
    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    const-string v1, "F"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/cA;->a:Lcom/com2us/hub/activity/cw;

    invoke-static {v0}, Lcom/com2us/hub/activity/cw;->a(Lcom/com2us/hub/activity/cw;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfileEx;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v1, "R.drawable.hub_gender_woman"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_1
.end method
