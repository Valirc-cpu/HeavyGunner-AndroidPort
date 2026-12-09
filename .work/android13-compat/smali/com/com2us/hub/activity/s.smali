.class Lcom/com2us/hub/activity/s;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/s;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CountryFlag;->getArraySortedByCountrynameToFlagIndex()[I

    move-result-object v0

    aget v0, v0, p2

    iget-object v1, p0, Lcom/com2us/hub/activity/s;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/CountryFlag;->getArrayCountry2code_SortedByFlagIndex()[Ljava/lang/String;

    move-result-object v2

    aget-object v0, v2, v0

    invoke-static {v1, v0}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a(Lcom/com2us/hub/activity/ActivityAccountEditRegion;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/com2us/hub/api/resource/CountryFlag;->getRegionFlag(I)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/s;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/s;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/api/resource/CountryFlag;->getCountryNameWithCountry2Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->b(Lcom/com2us/hub/activity/ActivityAccountEditRegion;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/s;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/s;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;

    iget-object v0, v0, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/s;->a:Lcom/com2us/hub/activity/ActivityAccountEditRegion;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityAccountEditRegion;->b(Lcom/com2us/hub/activity/ActivityAccountEditRegion;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
