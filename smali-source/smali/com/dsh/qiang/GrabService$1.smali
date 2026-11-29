.class Lcom/dsh/qiang/GrabService$1;
.super Ljava/lang/Object;
.source "GrabService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dsh/qiang/GrabService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dsh/qiang/GrabService;


# direct methods
.method constructor <init>(Lcom/dsh/qiang/GrabService;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 281
    const-string v0, "\u622a\u5c4f\u70b9\u51fb #"

    .line 283
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-virtual {v3}, Lcom/dsh/qiang/GrabService;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    .line 284
    if-nez v3, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v3

    .line 285
    :goto_0
    if-eqz v3, :cond_1

    const-string v4, "com.tencent.mm"

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    .line 287
    :goto_1
    goto :goto_2

    .line 286
    :catchall_0
    move-exception v3

    move v3, v2

    .line 289
    :goto_2
    if-eqz v3, :cond_2

    :try_start_1
    iget-object v3, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v3}, Lcom/dsh/qiang/GrabService;->access$000(Lcom/dsh/qiang/GrabService;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v1

    goto :goto_3

    .line 313
    :catchall_1
    move-exception v0

    goto/16 :goto_5

    .line 289
    :cond_2
    move v3, v2

    .line 290
    :goto_3
    iget-object v4, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v4}, Lcom/dsh/qiang/GrabService;->access$100(Lcom/dsh/qiang/GrabService;)Z

    move-result v4

    if-eq v3, v4, :cond_4

    .line 291
    iget-object v4, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v4, v3}, Lcom/dsh/qiang/GrabService;->access$102(Lcom/dsh/qiang/GrabService;Z)Z

    .line 292
    if-eqz v3, :cond_3

    const-string v4, "\u5f00\u59cb\u8bc6\u522b"

    goto :goto_4

    .line 293
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u505c\u6b62\u8bc6\u522b\uff08\u7701 CPU\uff09  \u5f53\u524d\u9875\u9762\u7c7b\u540d="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v5}, Lcom/dsh/qiang/GrabService;->access$200(Lcom/dsh/qiang/GrabService;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 292
    :goto_4
    invoke-static {v4}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 296
    :cond_4
    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    .line 297
    invoke-static {v3}, Lcom/dsh/qiang/GrabService;->access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "on"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    .line 298
    invoke-static {v3}, Lcom/dsh/qiang/GrabService;->access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "cap_on"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    .line 299
    invoke-static {v3}, Lcom/dsh/qiang/GrabService;->access$400(Lcom/dsh/qiang/GrabService;)Z

    move-result v3

    if-eqz v3, :cond_5

    sget v3, Lcom/dsh/qiang/GrabService;->count:I

    iget-object v4, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    .line 300
    invoke-static {v4}, Lcom/dsh/qiang/GrabService;->access$500(Lcom/dsh/qiang/GrabService;)I

    move-result v4

    if-ge v3, v4, :cond_5

    iget-object v3, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    .line 301
    invoke-static {v3}, Lcom/dsh/qiang/GrabService;->access$600(Lcom/dsh/qiang/GrabService;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 302
    iget-object v3, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v3}, Lcom/dsh/qiang/GrabService;->access$700(Lcom/dsh/qiang/GrabService;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 303
    sget v3, Lcom/dsh/qiang/GrabService;->count:I

    add-int/2addr v3, v1

    sput v3, Lcom/dsh/qiang/GrabService;->count:I

    .line 304
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/dsh/qiang/GrabService;->lastAction:Ljava/lang/String;

    .line 305
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/dsh/qiang/GrabService;->count:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V

    .line 306
    iget-object v0, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->access$800(Lcom/dsh/qiang/GrabService;)V

    .line 307
    sget v0, Lcom/dsh/qiang/GrabService;->count:I

    iget-object v1, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v1}, Lcom/dsh/qiang/GrabService;->access$500(Lcom/dsh/qiang/GrabService;)I

    move-result v1

    if-lt v0, v1, :cond_5

    .line 308
    iget-object v0, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v0, v2}, Lcom/dsh/qiang/GrabService;->access$900(Lcom/dsh/qiang/GrabService;Z)V

    .line 309
    const-string v0, "\u5df2\u8fbe\u4e0a\u9650\uff0c\u81ea\u52a8\u505c\u6b62"

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->pushLog(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 314
    :cond_5
    nop

    .line 315
    :goto_5
    iget-object v0, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v0}, Lcom/dsh/qiang/GrabService;->access$1000(Lcom/dsh/qiang/GrabService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/dsh/qiang/GrabService$1;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-static {v1}, Lcom/dsh/qiang/GrabService;->access$300(Lcom/dsh/qiang/GrabService;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "cap_ms"

    const/16 v3, 0x384

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0x1f4

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 316
    return-void
.end method
