.class public Lcom/com2us/hub/activity/CountryFlagAdapter;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/activity/CountryFlagAdapter$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final a:I

.field private a:Landroid/content/Context;

.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private a:[Landroid/graphics/drawable/BitmapDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object p1, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:Ljava/util/List;

    iput p2, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:I

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CountryFlag;->getArrayCountryCallingCode_SortedByCountryname()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [Landroid/graphics/drawable/BitmapDrawable;

    iput-object v0, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:[Landroid/graphics/drawable/BitmapDrawable;

    return-void
.end method

.method private a(I)Landroid/graphics/drawable/BitmapDrawable;
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:[Landroid/graphics/drawable/BitmapDrawable;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:[Landroid/graphics/drawable/BitmapDrawable;

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/com2us/hub/api/resource/CountryFlag;->getRegionFlag(I)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    aput-object v1, v0, p1

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:[Landroid/graphics/drawable/BitmapDrawable;

    aget-object v0, v0, p1

    return-object v0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    invoke-super {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public getFilter()Landroid/widget/Filter;
    .locals 1

    invoke-super {p0}, Landroid/widget/ArrayAdapter;->getFilter()Landroid/widget/Filter;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getPosition(Ljava/lang/Object;)I
    .locals 1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/com2us/hub/activity/CountryFlagAdapter;->getPosition(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getPosition(Ljava/lang/String;)I
    .locals 1

    invoke-super {p0, p1}, Landroid/widget/ArrayAdapter;->getPosition(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    const/4 v4, 0x1

    if-nez p2, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iget v1, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    new-instance v1, Lcom/com2us/hub/activity/CountryFlagAdapter$a;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/CountryFlagAdapter$a;-><init>(Lcom/com2us/hub/activity/CountryFlagAdapter;)V

    const-string v0, "R.id.iv_image"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v1, Lcom/com2us/hub/activity/CountryFlagAdapter$a;->a:Landroid/widget/ImageView;

    iget-object v0, v1, Lcom/com2us/hub/activity/CountryFlagAdapter$a;->a:Landroid/widget/ImageView;

    invoke-virtual {v0, v4, v4, v4, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    iget-object v0, v1, Lcom/com2us/hub/activity/CountryFlagAdapter$a;->a:Landroid/widget/ImageView;

    const-string v2, "R.color.HubDarkGray"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    const-string v0, "R.id.tv_item"

    invoke-static {v0}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v1, Lcom/com2us/hub/activity/CountryFlagAdapter$a;->a:Landroid/widget/TextView;

    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :goto_0
    iget-object v0, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v2, v1, Lcom/com2us/hub/activity/CountryFlagAdapter$a;->a:Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Lcom/com2us/hub/activity/CountryFlagAdapter;->a(I)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, v1, Lcom/com2us/hub/activity/CountryFlagAdapter$a;->a:Landroid/widget/ImageView;

    invoke-virtual {v2, v4, v4, v4, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    iget-object v2, v1, Lcom/com2us/hub/activity/CountryFlagAdapter$a;->a:Landroid/widget/ImageView;

    const-string v3, "R.color.HubBlack"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    iget-object v1, v1, Lcom/com2us/hub/activity/CountryFlagAdapter$a;->a:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-object p2

    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/activity/CountryFlagAdapter$a;

    move-object v1, v0

    goto :goto_0
.end method

.method public recycle()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:[Landroid/graphics/drawable/BitmapDrawable;

    array-length v1, v1

    if-lt v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:[Landroid/graphics/drawable/BitmapDrawable;

    aget-object v1, v1, v0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:[Landroid/graphics/drawable/BitmapDrawable;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    iget-object v1, p0, Lcom/com2us/hub/activity/CountryFlagAdapter;->a:[Landroid/graphics/drawable/BitmapDrawable;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
