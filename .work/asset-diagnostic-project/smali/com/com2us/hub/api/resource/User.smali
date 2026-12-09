.class public Lcom/com2us/hub/api/resource/User;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public auth:Ljava/lang/String;

.field public birthday:Ljava/lang/String;

.field public bloodtype:Ljava/lang/String;

.field public bmp_flag:Landroid/graphics/Bitmap;

.field public bmp_privavatar:Landroid/graphics/Bitmap;

.field public bmp_pubavatar:Landroid/graphics/Bitmap;

.field public cash:Ljava/lang/String;

.field public comment:Ljava/lang/String;

.field public countryCode:Ljava/lang/String;

.field public countryName:Ljava/lang/String;

.field public email:Ljava/lang/String;

.field public friendtype:Ljava/lang/String;

.field public gender:Ljava/lang/String;

.field public market:Ljava/lang/String;

.field public nickname:Ljava/lang/String;

.field public phonenumber:Ljava/lang/String;

.field public privavatar:Ljava/lang/String;

.field public pubavatar:Ljava/lang/String;

.field public requestfrom:Ljava/lang/String;

.field public status:Ljava/lang/String;

.field public uid:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/com2us/hub/api/resource/b;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/b;-><init>()V

    sput-object v0, Lcom/com2us/hub/api/resource/User;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0}, Lcom/com2us/hub/api/resource/User;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p1}, Lcom/com2us/hub/api/resource/User;->a(Landroid/os/Parcel;)V

    return-void
.end method

.method private a()V
    .locals 2

    const/4 v1, 0x0

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->phonenumber:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    iput-object v1, p0, Lcom/com2us/hub/api/resource/User;->bmp_flag:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/com2us/hub/api/resource/User;->bmp_pubavatar:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/com2us/hub/api/resource/User;->bmp_privavatar:Landroid/graphics/Bitmap;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->auth:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->cash:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->birthday:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->market:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->requestfrom:Ljava/lang/String;

    return-void
.end method

.method private a(Landroid/os/Parcel;)V
    .locals 1

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->phonenumber:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    const-class v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->bmp_flag:Landroid/graphics/Bitmap;

    const-class v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->bmp_pubavatar:Landroid/graphics/Bitmap;

    const-class v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->bmp_privavatar:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->auth:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->cash:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->birthday:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->market:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/com2us/hub/api/resource/User;->requestfrom:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getClone()Lcom/com2us/hub/api/resource/User;
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Lcom/com2us/hub/api/resource/User;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getURLPubAvatar50PX()Ljava/lang/String;
    .locals 5

    const/4 v4, 0x0

    const-string v0, "."

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v1, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    iget-object v3, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "_t50"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getURLPubAvatarOrigin()Ljava/lang/String;
    .locals 5

    const-string v0, "."

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    iget-object v3, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x2

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->email:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->phonenumber:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->bmp_flag:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->bmp_pubavatar:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->bmp_privavatar:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->auth:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->cash:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->birthday:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->market:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/resource/User;->requestfrom:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
