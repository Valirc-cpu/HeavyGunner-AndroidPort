.class Lcom/com2us/hub/activity/bY;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field final synthetic a:Lcom/com2us/hub/activity/bU;

.field private final synthetic a:Ljava/util/ArrayList;

.field private final synthetic b:I

.field private final synthetic b:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bU;Ljava/util/ArrayList;Ljava/util/ArrayList;II)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    iput-object p2, p0, Lcom/com2us/hub/activity/bY;->a:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/com2us/hub/activity/bY;->b:Ljava/util/ArrayList;

    iput p4, p0, Lcom/com2us/hub/activity/bY;->a:I

    iput p5, p0, Lcom/com2us/hub/activity/bY;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v7, 0x3

    const/4 v1, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v2}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v2}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v2

    const-string v3, "R.string.HUB_MYINFO_STATUS_BAR_3"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v6}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v6

    invoke-static {v6}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v6

    iget-object v6, v6, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v2}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->d(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v2}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v2, "U"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v2, "R.drawable.hub_bloodtype_u"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    const-string v2, "U"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_2
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v2, "R.drawable.hub_gender_u"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_3
    :goto_1
    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v2}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v2

    iget-object v2, v2, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/com2us/hub/api/resource/CountryFlag;->getDrawableWithCountry2Code(Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    iget-object v2, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v2}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->d(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->e(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v2, "R.drawable.hub_status_off"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    move v2, v1

    :goto_2
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_a

    :goto_3
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_b

    iget v0, p0, Lcom/com2us/hub/activity/bY;->a:I

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_4
    iget v0, p0, Lcom/com2us/hub/activity/bY;->b:I

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    :goto_5
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v1}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ListView;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v1}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    :goto_6
    return-void

    :cond_4
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v2, "A"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v2, "R.drawable.hub_bloodtype_a"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->finish()V

    goto :goto_6

    :cond_5
    :try_start_1
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v2, "B"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v2, "R.drawable.hub_bloodtype_b"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_0

    :cond_6
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v2, "AB"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v2, "R.drawable.hub_bloodtype_ab"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_0

    :cond_7
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v2, "O"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v2, "R.drawable.hub_bloodtype_o"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_0

    :cond_8
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    const-string v2, "M"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v2, "R.drawable.hub_gender_man"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_1

    :cond_9
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/resource/User;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    const-string v2, "F"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ImageView;

    move-result-object v0

    const-string v2, "R.drawable.hub_gender_woman"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_1

    :cond_a
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    iget-object v3, v0, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/GameItem;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v4, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v4}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v4

    invoke-static {v4}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)I

    move-result v4

    add-int/2addr v3, v4

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_2

    :cond_b
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v0

    iget-object v2, v0, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v3, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v3}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v3

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->a(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_3

    :cond_c
    iget v0, p0, Lcom/com2us/hub/activity/bY;->a:I

    if-gt v0, v7, :cond_d

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto/16 :goto_4

    :cond_d
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->b(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto/16 :goto_4

    :cond_e
    iget v0, p0, Lcom/com2us/hub/activity/bY;->b:I

    if-gt v0, v7, :cond_f

    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    goto/16 :goto_5

    :cond_f
    iget-object v0, p0, Lcom/com2us/hub/activity/bY;->a:Lcom/com2us/hub/activity/bU;

    invoke-static {v0}, Lcom/com2us/hub/activity/bU;->a(Lcom/com2us/hub/activity/bU;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->c(Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_5
.end method
