.class Lcom/com2us/hub/activity/dv;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityJoinAdditional;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityJoinAdditional;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/dv;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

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

    iget-object v1, p0, Lcom/com2us/hub/activity/dv;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/CountryFlag;->getArrayCountry2code_SortedByFlagIndex()[Ljava/lang/String;

    move-result-object v2

    aget-object v0, v2, v0

    invoke-static {v1, v0}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/com2us/hub/api/resource/CountryFlag;->getRegionFlag(I)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v1

    iget-object v0, p0, Lcom/com2us/hub/activity/dv;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/dv;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v3}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/api/resource/CountryFlag;->getCountryNameWithCountry2Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b(Lcom/com2us/hub/activity/ActivityJoinAdditional;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dv;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    const-string v2, "R.id.imageView_nationImage"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dv;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    const-string v1, "R.id.editText_Region"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/dv;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v1}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->b(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/dv;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    const-string v1, "R.id.editText_phonenumber"

    invoke-static {v1}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/dv;->a:Lcom/com2us/hub/activity/ActivityJoinAdditional;

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityJoinAdditional;->a(Lcom/com2us/hub/activity/ActivityJoinAdditional;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/CountryFlag;->getCountryCallingCodeWithCountry2Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
