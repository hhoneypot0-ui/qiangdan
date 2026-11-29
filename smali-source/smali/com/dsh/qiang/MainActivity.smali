.class public Lcom/dsh/qiang/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field private static final DEV_EMAIL:Ljava/lang/String; = "hhoneypot0@gmail.com"

.field private static final REQ_CAP:I = 0x3e9


# instance fields
.field private BG:I

.field private CARD:I

.field private FIELD:I

.field private GREEN:I

.field private LOGC:I

.field private PRIMARY:I

.field private PRIMARY_LT:I

.field private RED:I

.field private SUB:I

.field private TEXT:I

.field private capMs:Landroid/widget/EditText;

.field private final h:Landroid/os/Handler;

.field private limit:Landroid/widget/EditText;

.field private logView:Landroid/widget/TextView;

.field private mail:Landroid/widget/EditText;

.field private rvField:Landroid/widget/EditText;

.field private sp:Landroid/content/SharedPreferences;

.field private statusBadge1:Landroid/widget/TextView;

.field private statusBadge2:Landroid/widget/TextView;

.field private statusBadge3:Landroid/widget/TextView;

.field private statusStat:Landroid/widget/TextView;

.field private final tick:Ljava/lang/Runnable;

.field private timeFrom:Landroid/widget/EditText;

.field private timeTo:Landroid/widget/EditText;

.field private toggle:Landroid/widget/Button;


# direct methods

.field advBox:Landroid/widget/LinearLayout;

.field advBtn:Landroid/widget/Button;
.method public constructor <init>()V
    .locals 2

    .line 36
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/dsh/qiang/MainActivity;->h:Landroid/os/Handler;

    .line 50
    new-instance v0, Lcom/dsh/qiang/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/dsh/qiang/MainActivity$1;-><init>(Lcom/dsh/qiang/MainActivity;)V

    iput-object v0, p0, Lcom/dsh/qiang/MainActivity;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/dsh/qiang/MainActivity;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->refresh()V

    return-void
.end method

.method static synthetic access$100(Lcom/dsh/qiang/MainActivity;)Landroid/os/Handler;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/dsh/qiang/MainActivity;->h:Landroid/os/Handler;

    return-object p0
.end method

.method private applyPalette()V
    .locals 3

    .line 59
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v1, "theme_pink"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 60
    if-eqz v0, :cond_0

    .line 61
    const/16 v0, -0xa07

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->BG:I

    const v0, -0xa362

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY:I

    const/16 v0, -0x170f

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY_LT:I

    .line 62
    const v0, -0xc5d5cf

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->TEXT:I

    const v0, -0x4a7665

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->SUB:I

    const/16 v0, -0xc08

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->FIELD:I

    const v0, -0x94b1a6

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->LOGC:I

    goto :goto_0

    .line 64
    :cond_0
    const v0, -0xb0a09

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->BG:I

    const v0, -0xd09401

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY:I

    const v0, -0x150f01

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY_LT:I

    .line 65
    const v0, -0xe4e0da

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->TEXT:I

    const v0, -0x756f67

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->SUB:I

    const v0, -0x80706

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->FIELD:I

    const v0, -0xb1a697

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->LOGC:I

    .line 67
    :goto_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->CARD:I

    const v0, -0xff5790

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->GREEN:I

    const v0, -0x1ab7b3

    iput v0, p0, Lcom/dsh/qiang/MainActivity;->RED:I

    .line 68
    return-void
.end method

.method private askDisclaimerOnce()V
    .locals 3

    .line 302
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v1, "accepted"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 303
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 304
    const-string v1, "\u4f7f\u7528\u524d\u8bf7\u9605\u8bfb"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 305
    const-string v1, "\u672c\u8f6f\u4ef6\u4ec5\u4f9b\u5b66\u4e60\u4ea4\u6d41\u4f7f\u7528\u3002\n\n1. \u4f7f\u7528\u672c\u5de5\u5177\u53ef\u80fd\u8fdd\u53cd\u5b66\u6821\u5173\u4e8e\u4e92\u52a9\u63a5\u5355\u7684\u76f8\u5173\u89c4\u5b9a\uff0c\u7531\u6b64\u4ea7\u751f\u7684\u4e00\u5207\u540e\u679c\u7531\u4f7f\u7528\u8005\u81ea\u884c\u627f\u62c5\u3002\n\n2. \u672c\u8f6f\u4ef6\u53ca\u5f00\u53d1\u8005\u4e0d\u5bf9\u4f7f\u7528\u672c\u8f6f\u4ef6\u9020\u6210\u7684\u4efb\u4f55\u76f4\u63a5\u6216\u95f4\u63a5\u635f\u5931\u627f\u62c5\u8d23\u4efb\u3002\n\n3. \u8bf7\u5728\u4f7f\u7528\u524d\u786e\u8ba4\u4e0d\u8fdd\u53cd\u4f60\u6240\u5728\u5b66\u6821\u7684\u89c4\u5b9a\u3002\n\n\u70b9\u51fb\u300c\u6211\u5df2\u9605\u8bfb\u5e76\u540c\u610f\u300d\u8868\u793a\u4f60\u5df2\u7406\u89e3\u5e76\u63a5\u53d7\u4e0a\u8ff0\u6761\u6b3e\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 310
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/dsh/qiang/MainActivity;)V

    .line 311
    const-string v2, "\u6211\u5df2\u9605\u8bfb\u5e76\u540c\u610f"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/dsh/qiang/MainActivity;)V

    .line 313
    const-string v2, "\u4e0d\u540c\u610f\u5e76\u9000\u51fa"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 314
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 315
    return-void
.end method

.method private badge(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    .line 583
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 584
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 585
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 586
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 587
    const/16 p1, 0xa

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p2

    const/4 v1, 0x5

    invoke-direct {p0, v1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, p2, v2, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 588
    iget p1, p0, Lcom/dsh/qiang/MainActivity;->FIELD:I

    const/high16 p2, 0x22000000

    const/4 v1, 0x1

    const/16 v2, 0x14

    invoke-direct {p0, p1, v2, p2, v1}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 589
    return-object v0
.end method

.method private buildReport()Ljava/lang/String;
    .locals 6

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 361
    const-string v1, "=== \u62a2\u5355\u52a9\u624b \u95ee\u9898\u62a5\u544a ===\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    const-string v1, "\u65f6\u95f4: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 363
    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 362
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 363
    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 364
    const-string v1, "\u7248\u672c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->versionName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 365
    const-string v1, "\u5305\u540d: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/dsh/qiang/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 366
    const-string v1, "--- \u8bbe\u5907 ---\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    const-string v1, "\u5382\u5546: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 368
    const-string v1, "\u578b\u53f7: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 369
    const-string v1, "\u5b89\u5353: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " (API "

    .line 370
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ")\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    invoke-virtual {p0}, Lcom/dsh/qiang/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 372
    const-string v3, "\u5c4f\u5e55: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x78

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 373
    const-string v1, "--- \u72b6\u6001 ---\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 374
    const-string v1, "\u65e0\u969c\u788d: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    if-eqz v3, :cond_0

    const-string v3, "\u5df2\u8fde\u63a5"

    goto :goto_0

    :cond_0
    const-string v3, "\u672a\u8fde\u63a5"

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 375
    const-string v1, "\u5f55\u5c4f\u6388\u6743: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v4, "cap_granted"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "\u662f"

    goto :goto_1

    :cond_1
    const-string v3, "\u5426"

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 376
    const-string v1, "\u622a\u5c4f\u8bc6\u522b: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v4, "cap_on"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "\u5f00"

    goto :goto_2

    :cond_2
    const-string v3, "\u5173"

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 377
    const-string v1, "\u8fd0\u884c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v4, "on"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "\u662f"

    goto :goto_3

    :cond_3
    const-string v3, "\u5426"

    :goto_3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 378
    const-string v1, "\u5df2\u62a2: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " / "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v4, "limit"

    const/4 v5, 0x5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 379
    const-string v1, "\u6700\u8fd1\u52a8\u4f5c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lcom/dsh/qiang/GrabService;->lastAction:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    const-string v1, "--- \u65e5\u5fd7 ---\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    sget-object v1, Lcom/dsh/qiang/GrabService;->LOGS:Ljava/util/List;

    monitor-enter v1

    .line 382
    :try_start_0
    sget-object v3, Lcom/dsh/qiang/GrabService;->LOGS:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "\uff08\u65e0\uff09\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 383
    :cond_4
    sget-object v3, Lcom/dsh/qiang/GrabService;->LOGS:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 384
    :cond_5
    :goto_5
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 385
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->readCrashLog()Ljava/lang/String;

    move-result-object v1

    .line 386
    const-string v3, "\n--- \u5d29\u6e83 ---\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v1, :cond_6

    const-string v1, "\uff08\u65e0\uff09\n"

    :cond_6
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    iget-object v1, p0, Lcom/dsh/qiang/MainActivity;->mail:Landroid/widget/EditText;

    if-eqz v1, :mail_null

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :mail_done

    :mail_null
    const-string v1, ""

    :mail_done

    .line 388
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_7

    const-string v3, "\n--- \u8054\u7cfb\u90ae\u7bb1 ---\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 389
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 384
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 6

    .line 514
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 515
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 516
    iget v2, p0, Lcom/dsh/qiang/MainActivity;->CARD:I

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-direct {p0, v2, v3, v4, v4}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 517
    const/16 v2, 0x10

    invoke-direct {p0, v2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 518
    invoke-direct {p0, v1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 519
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 521
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 522
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 523
    return-object v0
.end method

.method private clampHour(I)I
    .locals 1

    .line 442
    if-gez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 443
    :cond_0
    const/16 v0, 0x18

    if-le p1, v0, :cond_1

    return v0

    .line 444
    :cond_1
    return p1
.end method

.method private dp(I)I
    .locals 1

    .line 659
    invoke-virtual {p0}, Lcom/dsh/qiang/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private ghostBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 3

    .line 632
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 633
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 634
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 635
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setGravity(I)V

    .line 636
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 637
    iget v1, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 638
    iget v1, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY_LT:I

    const/16 v2, 0xc

    invoke-direct {p0, v1, v2, p1, p1}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 639
    const/16 p1, 0x2c

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 640
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 641
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 642
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 644
    const/16 p2, 0x8

    invoke-direct {p0, p2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 645
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 646
    return-object v0
.end method

.method private label(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 3

    .line 573
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 574
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 575
    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 576
    iget p2, p0, Lcom/dsh/qiang/MainActivity;->TEXT:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 577
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 578
    const/16 p2, 0xe

    invoke-direct {p0, p2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p2

    const/4 v1, 0x2

    invoke-direct {p0, v1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p2, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 579
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 580
    return-void
.end method

.method private matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 650
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private numEdit(I)Landroid/widget/EditText;
    .locals 5

    .line 593
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 594
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 595
    const/4 p1, 0x2

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    .line 596
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 597
    iget p1, p0, Lcom/dsh/qiang/MainActivity;->TEXT:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 598
    const/16 p1, 0xc

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v3, p1, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 599
    iget p1, p0, Lcom/dsh/qiang/MainActivity;->FIELD:I

    const/4 v1, 0x0

    invoke-direct {p0, p1, v2, v1, v1}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 600
    return-object v0
.end method

.method private numField(Landroid/widget/LinearLayout;I)Landroid/widget/EditText;
    .locals 3

    .line 604
    invoke-direct {p0, p2}, Lcom/dsh/qiang/MainActivity;->numEdit(I)Landroid/widget/EditText;

    move-result-object p2

    .line 605
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 607
    const/4 v1, 0x6

    invoke-direct {p0, v1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 608
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 609
    return-object p2
.end method

.method private parse(Landroid/widget/EditText;I)I
    .locals 0

    .line 449
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    .line 450
    :catchall_0
    move-exception p1

    .line 451
    return p2
.end method

.method private primaryBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 4

    .line 613
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 614
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 615
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 616
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setGravity(I)V

    .line 617
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 618
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 619
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 620
    iget v2, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY:I

    const/16 v3, 0xc

    invoke-direct {p0, v2, v3, p1, p1}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 621
    const/16 p1, 0x2e

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 622
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 623
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 624
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 626
    const/16 p2, 0xa

    invoke-direct {p0, p2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 627
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    return-object v0
.end method

.method private readCrashLog()Ljava/lang/String;
    .locals 7

    .line 408
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0, v0}, Lcom/dsh/qiang/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v3, "crash.log"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 409
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    goto :goto_1

    .line 410
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0xea60

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    new-array v2, v2, [B

    .line 411
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 412
    :try_start_1
    invoke-virtual {v3, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 413
    if-gtz v1, :cond_1

    .line 415
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 413
    return-object v0

    .line 414
    :cond_1
    :try_start_3
    new-instance v4, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v6, 0x0

    invoke-direct {v4, v2, v6, v1, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 415
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 414
    return-object v4

    .line 411
    :catchall_0
    move-exception v1

    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 409
    :cond_2
    :goto_1
    return-object v0

    .line 416
    :catchall_2
    move-exception v1

    .line 417
    return-object v0
.end method

.method private refresh()V
    .locals 13

    .line 457
    sget-object v0, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 458
    :goto_0
    iget-object v3, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v4, "cap_granted"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 459
    iget-object v4, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v5, "on"

    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 460
    iget-object v5, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v6, "cap_on"

    invoke-interface {v5, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    .line 462
    iget-object v6, p0, Lcom/dsh/qiang/MainActivity;->statusBadge1:Landroid/widget/TextView;

    const-string v7, "\u25cf \u65e0\u969c\u788d"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 463
    iget-object v6, p0, Lcom/dsh/qiang/MainActivity;->statusBadge1:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget v7, p0, Lcom/dsh/qiang/MainActivity;->GREEN:I

    goto :goto_1

    :cond_1
    iget v7, p0, Lcom/dsh/qiang/MainActivity;->RED:I

    :goto_1
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 464
    iget-object v6, p0, Lcom/dsh/qiang/MainActivity;->statusBadge1:Landroid/widget/TextView;

    const v7, -0x19060f

    const/16 v8, -0x1314

    if-eqz v0, :cond_2

    move v9, v7

    goto :goto_2

    :cond_2
    move v9, v8

    .line 465
    :goto_2
    const v10, 0x3322b07d

    const v11, 0x33e5484d

    if-eqz v0, :cond_3

    move v0, v10

    goto :goto_3

    :cond_3
    move v0, v11

    .line 464
    :goto_3
    const/16 v12, 0x14

    invoke-direct {p0, v9, v12, v0, v1}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 467
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->statusBadge2:Landroid/widget/TextView;

    const-string v6, "\u25cf \u5f55\u5c4f"

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 468
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->statusBadge2:Landroid/widget/TextView;

    if-eqz v3, :cond_4

    iget v6, p0, Lcom/dsh/qiang/MainActivity;->GREEN:I

    goto :goto_4

    :cond_4
    iget v6, p0, Lcom/dsh/qiang/MainActivity;->RED:I

    :goto_4
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 469
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->statusBadge2:Landroid/widget/TextView;

    if-eqz v3, :cond_5

    goto :goto_5

    :cond_5
    move v7, v8

    .line 470
    :goto_5
    if-eqz v3, :cond_6

    goto :goto_6

    :cond_6
    move v10, v11

    .line 469
    :goto_6
    invoke-direct {p0, v7, v12, v10, v1}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 472
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->statusBadge3:Landroid/widget/TextView;

    if-eqz v4, :cond_7

    const-string v3, "\u25cf \u8fd0\u884c\u4e2d"

    goto :goto_7

    :cond_7
    const-string v3, "\u25cf \u5df2\u505c\u6b62"

    :goto_7
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 473
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->statusBadge3:Landroid/widget/TextView;

    if-eqz v4, :cond_8

    iget v3, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY:I

    goto :goto_8

    :cond_8
    iget v3, p0, Lcom/dsh/qiang/MainActivity;->SUB:I

    :goto_8
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 474
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->statusBadge3:Landroid/widget/TextView;

    if-eqz v4, :cond_9

    iget v3, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY_LT:I

    goto :goto_9

    :cond_9
    iget v3, p0, Lcom/dsh/qiang/MainActivity;->FIELD:I

    .line 475
    :goto_9
    if-eqz v4, :cond_a

    const v6, 0x332f6bff

    goto :goto_a

    :cond_a
    const/high16 v6, 0x22000000

    .line 474
    :goto_a
    invoke-direct {p0, v3, v12, v6, v1}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 477
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v1, "limit"

    const/4 v3, 0x5

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 478
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v5, :cond_b

    const-string v3, "\u622a\u5c4f\u8bc6\u522b\uff1a\u5f00"

    goto :goto_b

    :cond_b
    const-string v3, "\u622a\u5c4f\u8bc6\u522b\uff1a\u5173"

    :goto_b
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "   \u00b7   \u6bcf "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v5, "cap_ms"

    .line 479
    const/16 v6, 0x2bc

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "ms \u622a\u4e00\u5e27\n\u5df2\u62a2 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " / "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 481
    iget-object v1, p0, Lcom/dsh/qiang/MainActivity;->statusStat:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 482
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->statusStat:Landroid/widget/TextView;

    iget v1, p0, Lcom/dsh/qiang/MainActivity;->TEXT:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 484
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->toggle:Landroid/widget/Button;

    if-eqz v4, :cond_c

    const-string v1, "\u505c\u6b62\u62a2\u5355"

    goto :goto_c

    :cond_c
    const-string v1, "\u5f00\u59cb\u62a2\u5355"

    :goto_c
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 485
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->toggle:Landroid/widget/Button;

    if-eqz v4, :cond_d

    iget v1, p0, Lcom/dsh/qiang/MainActivity;->RED:I

    goto :goto_d

    :cond_d
    iget v1, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY:I

    :goto_d
    const/16 v3, 0xc

    invoke-direct {p0, v1, v3, v2, v2}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 488
    sget-object v0, Lcom/dsh/qiang/GrabService;->LOGS:Ljava/util/List;

    monitor-enter v0

    .line 489
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    sget-object v3, Lcom/dsh/qiang/GrabService;->LOGS:Ljava/util/List;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 490
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 491
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 492
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    const-string v1, "\uff08\u8fd8\u6ca1\u6709\u8bb0\u5f55\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 493
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    iget v1, p0, Lcom/dsh/qiang/MainActivity;->SUB:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_f

    .line 495
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 496
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0xa

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 497
    nop

    :goto_e
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_f

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 498
    :cond_f
    iget-object v1, p0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 499
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    iget v1, p0, Lcom/dsh/qiang/MainActivity;->LOGC:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 501
    :goto_f
    return-void

    .line 490
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private save()V
    .locals 5

    .line 423
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->limit:Landroid/widget/EditText;

    const/4 v1, 0x5

    invoke-direct {p0, v0, v1}, Lcom/dsh/qiang/MainActivity;->parse(Landroid/widget/EditText;I)I

    move-result v0

    .line 424
    iget-object v2, p0, Lcom/dsh/qiang/MainActivity;->capMs:Landroid/widget/EditText;

    const/16 v3, 0x2bc

    invoke-direct {p0, v2, v3}, Lcom/dsh/qiang/MainActivity;->parse(Landroid/widget/EditText;I)I

    move-result v2

    .line 425
    iget-object v3, p0, Lcom/dsh/qiang/MainActivity;->rvField:Landroid/widget/EditText;

    const/16 v4, 0x5dc

    invoke-direct {p0, v3, v4}, Lcom/dsh/qiang/MainActivity;->parse(Landroid/widget/EditText;I)I

    move-result v3

    .line 426
    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    .line 427
    :goto_0
    const/16 v0, 0x12c

    if-ge v2, v0, :cond_1

    move v2, v0

    .line 428
    :cond_1
    const/16 v0, 0x258

    if-ge v3, v0, :cond_2

    move v3, v0

    .line 429
    :cond_2
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 430
    const-string v4, "limit"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 431
    const-string v1, "cap_ms"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 432
    const-string v1, "refresh_ms"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/dsh/qiang/MainActivity;->timeFrom:Landroid/widget/EditText;

    .line 433
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/dsh/qiang/MainActivity;->parse(Landroid/widget/EditText;I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/dsh/qiang/MainActivity;->clampHour(I)I

    move-result v1

    const-string v2, "time_from"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/dsh/qiang/MainActivity;->timeTo:Landroid/widget/EditText;

    .line 434
    const/16 v2, 0x18

    invoke-direct {p0, v1, v2}, Lcom/dsh/qiang/MainActivity;->parse(Landroid/widget/EditText;I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/dsh/qiang/MainActivity;->clampHour(I)I

    move-result v1

    const-string v2, "time_to"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/dsh/qiang/MainActivity;->mail:Landroid/widget/EditText;

    .line 435
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "report_email"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 436
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 437
    const-string v0, "\u5df2\u4fdd\u5b58"

    invoke-direct {p0, v0}, Lcom/dsh/qiang/MainActivity;->toast(Ljava/lang/String;)V

    .line 438
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->refresh()V

    .line 439
    return-void
.end method

.method private sendReport()V
    .locals 5

    .line 393
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->buildReport()Ljava/lang/String;

    move-result-object v0

    .line 395
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SENDTO"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mailto:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "hhoneypot0@gmail.com"

    invoke-static {v4}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 396
    const-string v2, "android.intent.extra.SUBJECT"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u62a2\u5355\u52a9\u624b \u95ee\u9898\u62a5\u544a v"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->versionName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 397
    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 398
    invoke-virtual {p0, v1}, Lcom/dsh/qiang/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 403
    goto :goto_0

    .line 399
    :catchall_0
    move-exception v1

    .line 400
    const-string v1, "clipboard"

    invoke-virtual {p0, v1}, Lcom/dsh/qiang/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 401
    const-string v2, "report"

    invoke-static {v2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 402
    const-string v0, "\u6ca1\u6709\u90ae\u4ef6\u5e94\u7528\uff0c\u62a5\u544a\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f"

    invoke-direct {p0, v0}, Lcom/dsh/qiang/MainActivity;->toast(Ljava/lang/String;)V

    .line 404
    :goto_0
    return-void
.end method

.method private shape(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 505
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 506
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 507
    invoke-direct {p0, p2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 508
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 509
    if-lez p4, :cond_0

    invoke-direct {p0, p4}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 510
    :cond_0
    return-object v0
.end method

.method private small(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 3

    .line 563
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 564
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 565
    const/high16 p2, 0x41380000    # 11.5f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 566
    iget p2, p0, Lcom/dsh/qiang/MainActivity;->SUB:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 567
    const/4 p2, 0x0

    const v1, 0x3faccccd    # 1.35f

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 568
    const/4 p2, 0x4

    invoke-direct {p0, p2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p2

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 569
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 570
    return-void
.end method

.method private step(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 527
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 528
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 529
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 530
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 531
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 532
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 533
    const/4 p2, -0x1

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 534
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 535
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 536
    iget v3, p0, Lcom/dsh/qiang/MainActivity;->PRIMARY:I

    const/16 v4, 0x14

    invoke-direct {p0, v3, v4, v1, v1}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 537
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x16

    invoke-direct {p0, v3}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 538
    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 539
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 540
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 541
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 542
    const/high16 p3, 0x41780000    # 15.5f

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 543
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 544
    iget p3, p0, Lcom/dsh/qiang/MainActivity;->TEXT:I

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 545
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 546
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p3, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 548
    const/4 p2, 0x6

    invoke-direct {p0, p2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p2

    iput p2, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 549
    invoke-virtual {p1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 550
    return-void
.end method

.method private testAlert()V
    .locals 5

    .line 319
    const-string v0, ""

    .line 321
    :try_start_0
    const-string v1, "vibrator"

    invoke-virtual {p0, v1}, Lcom/dsh/qiang/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Vibrator;

    .line 322
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 324
    :cond_0
    nop

    .line 325
    const-wide/16 v2, 0xfa

    const/4 v4, -0x1

    invoke-static {v2, v3, v4}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    .line 327
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u5df2\u9707\u52a8; "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 323
    :cond_1
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u4e0d\u652f\u6301\u9707\u52a8; "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 331
    :goto_1
    goto :goto_2

    .line 329
    :catchall_0
    move-exception v1

    .line 330
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u9707\u52a8\u5931\u8d25; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 333
    :goto_2
    nop

    .line 334
    const/4 v1, 0x2

    :try_start_1
    invoke-static {v1}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v1

    .line 333
    invoke-static {p0, v1}, Landroid/media/RingtoneManager;->getRingtone(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/Ringtone;

    move-result-object v1

    .line 336
    if-eqz v1, :cond_2

    .line 337
    invoke-virtual {v1}, Landroid/media/Ringtone;->play()V

    .line 338
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u5df2\u54cd\u94c3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 340
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u627e\u4e0d\u5230\u63d0\u793a\u97f3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 344
    :goto_3
    goto :goto_4

    .line 342
    :catchall_1
    move-exception v1

    .line 343
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u54cd\u94c3\u5931\u8d25"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 345
    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6d4b\u8bd5\u63d0\u9192\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 346
    invoke-direct {p0, v0}, Lcom/dsh/qiang/MainActivity;->toast(Ljava/lang/String;)V

    .line 347
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->refresh()V

    .line 348
    return-void
.end method

.method private title(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 2

    .line 553
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 554
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 555
    const/high16 p2, 0x41780000    # 15.5f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 556
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 557
    iget p2, p0, Lcom/dsh/qiang/MainActivity;->TEXT:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 558
    const/4 p2, 0x6

    invoke-direct {p0, p2}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 559
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 560
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 655
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 656
    return-void
.end method

.method private versionName()Ljava/lang/String;
    .locals 3

    .line 353
    :try_start_0
    invoke-virtual {p0}, Lcom/dsh/qiang/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/dsh/qiang/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 354
    :catchall_0
    move-exception v0

    .line 355
    const-string v0, "?"

    return-object v0
.end method


# virtual methods
.method synthetic lambda$askDisclaimerOnce$11$com-dsh-qiang-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 312
    iget-object p1, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "accepted"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$askDisclaimerOnce$12$com-dsh-qiang-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 313
    invoke-virtual {p0}, Lcom/dsh/qiang/MainActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$0$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 112
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/dsh/qiang/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    goto :goto_0

    .line 113
    :catchall_0
    move-exception p1

    .line 115
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$1$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 124
    :try_start_0
    const-string p1, "media_projection"

    .line 126
    invoke-virtual {p0, p1}, Lcom/dsh/qiang/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/projection/MediaProjectionManager;

    .line 127
    invoke-virtual {p1}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x3e9

    invoke-virtual {p0, p1, v0}, Lcom/dsh/qiang/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    goto :goto_0

    .line 128
    :catchall_0
    move-exception p1

    .line 129
    const-string p1, "\u8fd9\u53f0\u624b\u673a\u4e0d\u652f\u6301\u5f55\u5c4f\u6388\u6743"

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->toast(Ljava/lang/String;)V

    .line 131
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$10$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 3

    .line 258
    iget-object p1, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v1, "theme_pink"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v2

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 259
    invoke-virtual {p0}, Lcom/dsh/qiang/MainActivity;->recreate()V

    .line 260
    return-void
.end method

.method synthetic lambda$onCreate$2$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 133
    sget-object p1, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    if-nez p1, :cond_0

    .line 134
    const-string p1, "\u5148\u5f00\u542f\u65e0\u969c\u788d\u670d\u52a1"

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->toast(Ljava/lang/String;)V

    .line 135
    return-void

    .line 137
    :cond_0
    sget-object p1, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    invoke-virtual {p1}, Lcom/dsh/qiang/GrabService;->captureTest()Ljava/lang/String;

    move-result-object p1

    .line 138
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 139
    const-string v1, "\u622a\u5c4f\u81ea\u68c0"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 140
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 141
    const-string v0, "\u77e5\u9053\u4e86"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 142
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 143
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->refresh()V

    .line 144
    return-void
.end method

.method synthetic lambda$onCreate$3$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 3

    .line 153
    iget-object p1, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const/4 v0, 0x0

    const-string v1, "cap_on"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 154
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    xor-int/lit8 v2, p1, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 155
    if-nez p1, :cond_0

    const-string p1, "\u622a\u5c4f\u8bc6\u522b\uff1a\u5df2\u6253\u5f00"

    goto :goto_0

    :cond_0
    const-string p1, "\u622a\u5c4f\u8bc6\u522b\uff1a\u5df2\u5173\u95ed"

    :goto_0
    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->toast(Ljava/lang/String;)V

    .line 156
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->refresh()V

    .line 157
    return-void
.end method

.method synthetic lambda$onCreate$4$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 160
    iget-object p1, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v0, "on"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 161
    if-eqz p1, :cond_0

    .line 162
    iget-object p1, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 164
    :cond_0
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->save()V

    .line 165
    sput v1, Lcom/dsh/qiang/GrabService;->count:I

    .line 166
    sput v1, Lcom/dsh/qiang/GrabService;->skipped:I

    .line 167
    iget-object p1, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 168
    const-string p1, "\u5f00\u59cb\u62a2\u5355"

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 170
    :goto_0
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->refresh()V

    .line 171
    return-void
.end method

.method synthetic lambda$onCreate$5$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 176
    const/4 p1, 0x0

    sput p1, Lcom/dsh/qiang/GrabService;->count:I

    .line 177
    sput p1, Lcom/dsh/qiang/GrabService;->skipped:I

    .line 178
    const-string p1, "\u8ba1\u6570\u5df2\u6e05\u96f6"

    invoke-static {p1}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 179
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->refresh()V

    .line 180
    return-void
.end method

.method synthetic lambda$onCreate$6$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 214
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->save()V

    return-void
.end method

.method synthetic lambda$onCreate$7$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 219
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->testAlert()V

    return-void
.end method

.method synthetic lambda$onCreate$8$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 249
    iget-object p1, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->mail:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "report_email"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 250
    const-string p1, "\u5df2\u4fdd\u5b58"

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->toast(Ljava/lang/String;)V

    .line 251
    return-void
.end method

.method synthetic lambda$onCreate$9$com-dsh-qiang-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 252
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->sendReport()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 282
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 283
    const/16 v0, 0x3e9

    if-eq p1, v0, :cond_0

    return-void

    .line 284
    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    if-eqz p3, :cond_2

    .line 285
    iget-object p1, p0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "cap_granted"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 286
    sget-object p1, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    if-eqz p1, :cond_1

    .line 287
    sget-object p1, Lcom/dsh/qiang/GrabService;->INSTANCE:Lcom/dsh/qiang/GrabService;

    invoke-virtual {p1, p2, p3}, Lcom/dsh/qiang/GrabService;->startCapture(ILandroid/content/Intent;)V

    .line 288
    const-string p1, "\u5f55\u5c4f\u5df2\u6388\u6743"

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 290
    :cond_1
    sput p2, Lcom/dsh/qiang/GrabService;->pendingResultCode:I

    .line 291
    sput-object p3, Lcom/dsh/qiang/GrabService;->pendingData:Landroid/content/Intent;

    .line 292
    const-string p1, "\u5df2\u6388\u6743\uff0c\u4f46\u65e0\u969c\u788d\u8fd8\u6ca1\u8fde\u4e0a"

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->toast(Ljava/lang/String;)V

    .line 294
    :goto_0
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->refresh()V

    goto :goto_1

    .line 296
    :cond_2
    const-string p1, "\u4f60\u62d2\u7edd\u4e86\u5f55\u5c4f\u6388\u6743"

    invoke-direct {p0, p1}, Lcom/dsh/qiang/MainActivity;->toast(Ljava/lang/String;)V

    .line 298
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    .line 72
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 73
    const-string v1, "qiang"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/dsh/qiang/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, v0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    .line 74
    invoke-direct/range {p0 .. p0}, Lcom/dsh/qiang/MainActivity;->applyPalette()V

    .line 76
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 77
    iget v3, v0, Lcom/dsh/qiang/MainActivity;->BG:I

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 78
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 79
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 80
    const/16 v5, 0x10

    invoke-direct {v0, v5}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x12

    invoke-direct {v0, v7}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v5}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v5

    const/16 v8, 0x24

    invoke-direct {v0, v8}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v3, v6, v7, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 81
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    const-string v6, "\u65b0\u624b\u7167\u8fd9\u4e2a\u987a\u5e8f\u505a\uff1a\u5f00\u65e0\u969c\u788d \u2192 \u6388\u6743\u5f55\u5c4f\uff08\u622a\u5c4f\u8bc6\u522b\u81ea\u52a8\u5f00\uff09 \u2192 \u5f00\u59cb\u62a2\u5355 \u2192 \u5207\u5230\u4e92\u52a9\u9875\u653e\u7740"

    invoke-direct {v0, v3, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 84
    invoke-direct {v0, v3}, Lcom/dsh/qiang/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 85
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 86
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 87
    const-string v7, "\u25cf \u65e0\u969c\u788d"

    iget v8, v0, Lcom/dsh/qiang/MainActivity;->RED:I

    invoke-direct {v0, v7, v8}, Lcom/dsh/qiang/MainActivity;->badge(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/dsh/qiang/MainActivity;->statusBadge1:Landroid/widget/TextView;

    .line 88
    const-string v7, "\u25cf \u5f55\u5c4f"

    iget v8, v0, Lcom/dsh/qiang/MainActivity;->RED:I

    invoke-direct {v0, v7, v8}, Lcom/dsh/qiang/MainActivity;->badge(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/dsh/qiang/MainActivity;->statusBadge2:Landroid/widget/TextView;

    .line 89
    const-string v7, "\u25cf \u8fd0\u884c"

    iget v8, v0, Lcom/dsh/qiang/MainActivity;->SUB:I

    invoke-direct {v0, v7, v8}, Lcom/dsh/qiang/MainActivity;->badge(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/dsh/qiang/MainActivity;->statusBadge3:Landroid/widget/TextView;

    .line 90
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 92
    const/4 v9, 0x6

    invoke-direct {v0, v9}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 93
    iget-object v10, v0, Lcom/dsh/qiang/MainActivity;->statusBadge1:Landroid/widget/TextView;

    invoke-virtual {v6, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    iget-object v10, v0, Lcom/dsh/qiang/MainActivity;->statusBadge2:Landroid/widget/TextView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    iget-object v10, v0, Lcom/dsh/qiang/MainActivity;->statusBadge3:Landroid/widget/TextView;

    invoke-virtual {v6, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/dsh/qiang/MainActivity;->statusStat:Landroid/widget/TextView;

    .line 100
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 101
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->statusStat:Landroid/widget/TextView;

    iget v10, v0, Lcom/dsh/qiang/MainActivity;->TEXT:I

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->statusStat:Landroid/widget/TextView;

    const/16 v10, 0xa

    invoke-direct {v0, v10}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v6, v2, v11, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 103
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->statusStat:Landroid/widget/TextView;

    const/4 v11, 0x0

    const v12, 0x3fb33333    # 1.4f

    invoke-virtual {v6, v11, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 104
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->statusStat:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    invoke-direct {v0, v3}, Lcom/dsh/qiang/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 108
    const-string v6, "1"

    const-string v13, "\u5f00\u542f\u65e0\u969c\u788d\u6743\u9650"

    invoke-direct {v0, v5, v6, v13}, Lcom/dsh/qiang/MainActivity;->step(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    const-string v6, "\u70b9\u4e0b\u9762\u7684\u6309\u94ae\u8df3\u5230\u7cfb\u7edf\u8bbe\u7f6e\uff0c\u300c\u5df2\u4e0b\u8f7d\u7684\u670d\u52a1\u300d\u91cc\u627e\u5230\u300c\u62a2\u5355\u52a9\u624b\u300d\u6253\u5f00\u5f00\u5173\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 110
    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/dsh/qiang/MainActivity;)V

    const-string v13, "\u53bb\u5f00\u542f\u65e0\u969c\u788d\u6743\u9650"

    invoke-direct {v0, v13, v6}, Lcom/dsh/qiang/MainActivity;->primaryBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    const-string v6, "\u627e\u4e0d\u5230\u300c\u62a2\u5355\u52a9\u624b\u300d\u8bf4\u660e\u5305\u88ab\u7cfb\u7edf\u9650\u5236\u4e86\uff1a\u5e94\u7528\u4fe1\u606f \u2192 \u53f3\u4e0a\u89d2\u22ee \u2192 \u5141\u8bb8\u53d7\u9650\u5236\u7684\u8bbe\u7f6e\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 119
    invoke-direct {v0, v3}, Lcom/dsh/qiang/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 120
    const-string v6, "2"

    const-string v13, "\u6388\u6743\u5f55\u5c4f"

    invoke-direct {v0, v5, v6, v13}, Lcom/dsh/qiang/MainActivity;->step(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    const-string v6, "\u5fae\u4fe1\u4e0d\u8ba9\u8bfb\u5c4f\u5e55\u5185\u5bb9\uff0c\u6240\u4ee5\u6539\u6210\u5148\u622a\u56fe\u3001\u518d\u5728\u56fe\u91cc\u627e\u300c\u7acb\u5373\u62a2\u5355\u300d\u90a3\u4e2a\u6309\u94ae\u3002\u9700\u8981\u4f60\u5141\u8bb8\u4e00\u6b21\u5f55\u5c4f\uff0c\u4f1a\u5f39\u7cfb\u7edf\u6846\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 122
    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/dsh/qiang/MainActivity;)V

    const-string v13, "\u2460 \u6388\u6743\u5f55\u5c4f\uff08\u6bcf\u6b21\u91cd\u5f00 App \u90fd\u8981\u70b9\uff09"

    invoke-direct {v0, v13, v6}, Lcom/dsh/qiang/MainActivity;->primaryBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/dsh/qiang/MainActivity;)V

    const-string v13, "\u6d4b\u4e00\u4e0b\u80fd\u4e0d\u80fd\u622a\u5230\u753b\u9762"

    invoke-direct {v0, v13, v6}, Lcom/dsh/qiang/MainActivity;->ghostBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    const-string v6, "\u663e\u793a\u300c\u622a\u5230\u753b\u9762\u4e86\u300d\u5c31\u8bf4\u660e\u8fd9\u6761\u8def\u901a\u3002\u5168\u9ed1\u5219\u8bf4\u660e\u88ab\u5c4f\u853d\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 148
    invoke-direct {v0, v3}, Lcom/dsh/qiang/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 149
    const-string v6, "3"

    const-string v13, "\u5f00\u59cb\u62a2\u5355"

    invoke-direct {v0, v5, v6, v13}, Lcom/dsh/qiang/MainActivity;->step(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    const-string v6, "\u70b9\u300c\u2460 \u6388\u6743\u5f55\u5c4f\u300d\u4f1a\u81ea\u52a8\u6253\u5f00\u622a\u5c4f\u8bc6\u522b\u3002\u70b9\u300c\u5f00\u59cb\u62a2\u5355\u300d\uff0c\u5207\u5230\u5fae\u4fe1\u4e92\u52a9\u9875\u653e\u7740\u3002\u6ca1\u5355\u65f6\u5b83\u4ec0\u4e48\u90fd\u4e0d\u505a\uff0c\u4e0d\u4f1a\u8bef\u70b9\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 152
        .line 159
    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/dsh/qiang/MainActivity;)V

    invoke-direct {v0, v13, v6}, Lcom/dsh/qiang/MainActivity;->primaryBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    iput-object v6, v0, Lcom/dsh/qiang/MainActivity;->toggle:Landroid/widget/Button;

    .line 172
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    const-string v6, "\u5230\u4e0a\u9650\u4f1a\u81ea\u52a8\u505c\u3002\u4ea4\u5b8c\u5355\u70b9\u4e0b\u9762\u7684\u300c\u91cd\u65b0\u8ba1\u6570\u300d\u7ee7\u7eed\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 175
    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/dsh/qiang/MainActivity;)V

    const-string v13, "\u4ea4\u5b8c\u5355\u4e86\uff0c\u91cd\u65b0\u8ba1\u6570"

    invoke-direct {v0, v13, v6}, Lcom/dsh/qiang/MainActivity;->ghostBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 183
    invoke-direct {v0, v3}, Lcom/dsh/qiang/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v6

    iput-object v6, v0, Lcom/dsh/qiang/MainActivity;->advBox:Landroid/widget/LinearLayout;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/dsh/qiang/MainActivity;)V

    const-string v14, "\u9ad8\u7ea7\u8bbe\u7f6e"

    invoke-direct {v0, v14, v6}, Lcom/dsh/qiang/MainActivity;->ghostBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iput-object v6, v0, Lcom/dsh/qiang/MainActivity;->advBtn:Landroid/widget/Button;

    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/dsh/qiang/MainActivity;)V

    const-string v14, "\u6709\u95ee\u9898\u5230GitHub\u63d0"

    invoke-direct {v0, v14, v6}, Lcom/dsh/qiang/MainActivity;->ghostBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v3, v0, Lcom/dsh/qiang/MainActivity;->advBox:Landroid/widget/LinearLayout;
    invoke-direct {v0, v3}, Lcom/dsh/qiang/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 184
    const-string v6, "\u8bbe\u7f6e"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->title(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 186
    const-string v6, "\u4e00\u6b21\u6700\u591a\u63a5\u51e0\u5355"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 187
    const-string v6, "\u5e73\u53f0\u4e0a\u9650 5\uff0c\u63a5\u6ee1\u81ea\u52a8\u505c\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 188
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v13, "limit"

    const/4 v14, 0x5

    invoke-interface {v6, v13, v14}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->numField(Landroid/widget/LinearLayout;I)Landroid/widget/EditText;

    move-result-object v6

    iput-object v6, v0, Lcom/dsh/qiang/MainActivity;->limit:Landroid/widget/EditText;

    .line 190
    const-string v6, "\u622a\u5c4f\u95f4\u9694\uff08\u6beb\u79d2\uff09"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 191
    const-string v6, "\u591a\u4e45\u622a\u4e00\u5f20\u56fe\u627e\u6309\u94ae\u3002600 \u66f4\u5feb\uff0c900 \u66f4\u7701\u7535\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 192
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v13, "cap_ms"

    const/16 v14, 0x2bc

    invoke-interface {v6, v13, v14}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->numField(Landroid/widget/LinearLayout;I)Landroid/widget/EditText;

    move-result-object v6

    iput-object v6, v0, Lcom/dsh/qiang/MainActivity;->capMs:Landroid/widget/EditText;

    .line 194
    const-string v6, "\u53ea\u5728\u51e0\u70b9\u5230\u51e0\u70b9\u5de5\u4f5c\uff080-24\uff09"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 195
    const-string v6, "\u6bd4\u5982 11 \u5230 13\uff0c\u5c31\u53ea\u5728\u5348\u996d\u65f6\u6bb5\u76ef\u3002\u4e24\u7aef\u76f8\u540c=\u5168\u5929\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 196
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 197
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 198
    iget-object v13, v0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v14, "time_from"

    invoke-interface {v13, v14, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v13

    invoke-direct {v0, v13}, Lcom/dsh/qiang/MainActivity;->numEdit(I)Landroid/widget/EditText;

    move-result-object v13

    iput-object v13, v0, Lcom/dsh/qiang/MainActivity;->timeFrom:Landroid/widget/EditText;

    .line 199
    iget-object v13, v0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v14, "time_to"

    const/16 v15, 0x18

    invoke-interface {v13, v14, v15}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v13

    invoke-direct {v0, v13}, Lcom/dsh/qiang/MainActivity;->numEdit(I)Landroid/widget/EditText;

    move-result-object v13

    iput-object v13, v0, Lcom/dsh/qiang/MainActivity;->timeTo:Landroid/widget/EditText;

    .line 200
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v13, v2, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 202
    const/16 v15, 0x8

    invoke-direct {v0, v15}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v15

    iput v15, v13, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 203
    iget-object v15, v0, Lcom/dsh/qiang/MainActivity;->timeFrom:Landroid/widget/EditText;

    invoke-virtual {v6, v15, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    iget-object v13, v0, Lcom/dsh/qiang/MainActivity;->timeTo:Landroid/widget/EditText;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v2, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    const-string v6, "\u81ea\u52a8\u4e0b\u62c9\u5237\u65b0\u95f4\u9694\uff08\u6beb\u79d2\uff09"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 209
    const-string v6, "\u5217\u8868\u4e0d\u81ea\u5df1\u51fa\u65b0\u5355\u65f6\uff0c\u66ff\u4f60\u505a\u4e0b\u62c9\u5237\u65b0\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 210
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v8, "refresh_ms"

    const/16 v13, 0x5dc

    invoke-interface {v6, v8, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    invoke-direct {v0, v6}, Lcom/dsh/qiang/MainActivity;->numEdit(I)Landroid/widget/EditText;

    move-result-object v6

    .line 211
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 212
    iput-object v6, v0, Lcom/dsh/qiang/MainActivity;->rvField:Landroid/widget/EditText;

    .line 214
    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/dsh/qiang/MainActivity;)V

    const-string v8, "\u4fdd\u5b58\u8bbe\u7f6e"

    invoke-direct {v0, v8, v6}, Lcom/dsh/qiang/MainActivity;->ghostBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 217
    invoke-direct {v0, v3}, Lcom/dsh/qiang/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 218
    const-string v6, "\u62a2\u5230\u5355\u7684\u63d0\u9192"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->title(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 219
    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/dsh/qiang/MainActivity;)V

    const-string v8, "\u6d4b\u8bd5\u9707\u52a8 + \u54cd\u94c3"

    invoke-direct {v0, v8, v6}, Lcom/dsh/qiang/MainActivity;->ghostBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    const-string v6, "\u62a2\u5230\u5355\u4f1a\u9707\u4e00\u4e0b\u5e76\u54cd\u63d0\u793a\u97f3\uff0c\u5fd9\u522b\u7684\u4e5f\u4e0d\u4f1a\u9519\u8fc7\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 223
    invoke-direct {v0, v3}, Lcom/dsh/qiang/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 224
    const-string v6, "\u8fd0\u884c\u65e5\u5fd7"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->title(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 225
    const-string v6, "\u5b83\u4f1a\u8bb0\u5f55\u6bcf\u6b21\u622a\u56fe\u6709\u6ca1\u6709\u627e\u5230\u6309\u94ae\u3002"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 226
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    .line 227
    const/high16 v8, 0x41380000    # 11.5f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 228
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    sget-object v8, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 229
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    iget v8, v0, Lcom/dsh/qiang/MainActivity;->LOGC:I

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 230
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    const v8, 0x3fb9999a    # 1.45f

    invoke-virtual {v6, v11, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 231
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    const/16 v8, 0xc

    invoke-direct {v0, v8}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v10}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v8}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v10}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v6, v13, v14, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 232
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    iget v9, v0, Lcom/dsh/qiang/MainActivity;->FIELD:I

    invoke-direct {v0, v9, v10, v2, v2}, Lcom/dsh/qiang/MainActivity;->shape(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 233
    iget-object v6, v0, Lcom/dsh/qiang/MainActivity;->logView:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 236
    invoke-direct {v0, v3}, Lcom/dsh/qiang/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 256
    const-string v6, "\u914d\u8272"

    invoke-direct {v0, v5, v6}, Lcom/dsh/qiang/MainActivity;->title(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 257
    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/dsh/qiang/MainActivity;)V

    const-string v7, "\u5207\u6362\u4e3b\u9898\uff08\u7c89\u8272 / \u84dd\u8272\uff09"

    invoke-direct {v0, v7, v6}, Lcom/dsh/qiang/MainActivity;->ghostBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 261
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u5f53\u524d\uff1a"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v0, Lcom/dsh/qiang/MainActivity;->sp:Landroid/content/SharedPreferences;

    const-string v8, "theme_pink"

    invoke-interface {v7, v8, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "\u7c89\u8272"

    goto :goto_0

    :cond_0
    const-string v4, "\u84dd\u8272"

    :goto_0
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v5, v4}, Lcom/dsh/qiang/MainActivity;->small(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 264
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 265
    const-string v5, "\u514d\u8d23\u58f0\u660e\uff1a\u672c\u8f6f\u4ef6\u4ec5\u4f9b\u5b66\u4e60\u4ea4\u6d41\u3002\u4f7f\u7528\u672c\u5de5\u5177\u53ef\u80fd\u8fdd\u53cd\u5b66\u6821\u5173\u4e8e\u4e92\u52a9\u63a5\u5355\u7684\u76f8\u5173\u89c4\u5b9a\uff0c\u7531\u6b64\u4ea7\u751f\u7684\u4e00\u5207\u540e\u679c\u7531\u4f7f\u7528\u8005\u81ea\u884c\u627f\u62c5\uff1b\u672c\u8f6f\u4ef6\u53ca\u5f00\u53d1\u8005\u4e0d\u5bf9\u4f7f\u7528\u672c\u8f6f\u4ef6\u9020\u6210\u7684\u4efb\u4f55\u76f4\u63a5\u6216\u95f4\u63a5\u635f\u5931\u627f\u62c5\u8d23\u4efb\u3002"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 266
    const/high16 v5, 0x41280000    # 10.5f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 267
    iget v5, v0, Lcom/dsh/qiang/MainActivity;->SUB:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 268
    invoke-virtual {v4, v11, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 269
    const/4 v5, 0x6

    invoke-direct {v0, v5}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v10}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v5}, Lcom/dsh/qiang/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v4, v6, v7, v5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 270
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v6, v0}, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/dsh/qiang/MainActivity;)V

    const-string v7, "\u6536\u8d77\u9ad8\u7ea7\u8bbe\u7f6e"

    invoke-direct {v0, v7, v6}, Lcom/dsh/qiang/MainActivity;->ghostBtn(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    invoke-virtual {v0, v1}, Lcom/dsh/qiang/MainActivity;->setContentView(Landroid/view/View;)V

    .line 273
    iget-object v1, v0, Lcom/dsh/qiang/MainActivity;->h:Landroid/os/Handler;

    iget-object v2, v0, Lcom/dsh/qiang/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 274
    invoke-direct/range {p0 .. p0}, Lcom/dsh/qiang/MainActivity;->askDisclaimerOnce()V

    .line 275
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 670
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dsh/qiang/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 671
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 672
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 664
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 665
    invoke-direct {p0}, Lcom/dsh/qiang/MainActivity;->refresh()V

    .line 666
    return-void
.end method
