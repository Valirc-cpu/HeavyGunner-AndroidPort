.class Lcom/com2us/hub/activity/ActivitySearchFriends$a;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivitySearchFriends;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;",
        ">;"
    }
.end annotation


# instance fields
.field private a:I

.field private a:Landroid/view/LayoutInflater;

.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriends;

.field private a:[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriends;Landroid/content/Context;I[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;)V
    .locals 1

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivitySearchFriends$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriends;

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iput-object p4, p0, Lcom/com2us/hub/activity/ActivitySearchFriends$a;->a:[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;

    iput p3, p0, Lcom/com2us/hub/activity/ActivitySearchFriends$a;->a:I

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriends$a;->a:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-nez p2, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriends$a;->a:Landroid/view/LayoutInflater;

    iget v1, p0, Lcom/com2us/hub/activity/ActivitySearchFriends$a;->a:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriends$a;->a:[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;

    aget-object v2, v0, p1

    if-eqz v2, :cond_2

    const-string v0, "R.id.name"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "R.id.icon"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    invoke-interface {v2}, Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;->getNameWithString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    if-eqz v1, :cond_2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriends$a;->a:Lcom/com2us/hub/activity/ActivitySearchFriends;

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivitySearchFriends;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-interface {v2}, Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;->getIconWithDrawableResourceId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    const-string v0, "R.id.realCell"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    const-string v1, "R.drawable.xml_list_selector_even"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    return-object p2
.end method
