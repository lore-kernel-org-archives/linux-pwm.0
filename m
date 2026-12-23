Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064555;
	b=MJvktsWcNHAnNU3zUC6ZPBX4ESzyfircdLiW9ZbzGz+xXZ1gQ2uEwXyRHryxyzFp1ui5
	 O7W8CWgZJIbkQapCk4gGjm2Qr8nKM2403+ceFvPD8vLpbCgWqKT8xghw9GGX5H+MXO0+U
	 jDQvOKcRUBoNIakQfdnEZQXEPjda8DccDA/zTGcLX5dKcm9l//AfGRvRRkXHqK6tPEwZY
	 DLEtK1yRXjZQ8sSJcErVRpFt6Xq+8vGrkH8+OQkzICK4Z+sjTVOW+3Skn0rQ7VHZXJcpa
	 ywZII6+UFJ4/W5b3x4UeZfhIObuSH9BVMsX78/jDxozqChp8afQcWM5ksDIEBI/O00Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064555;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d2YU7DGAUA3pwFiqIIKno1ikFBv0Qmt+p3juqqPLyh4=;
	b=BLFrG2bOpQVlXWgJVs9rRqdOnIkNETDH/7u+/DtqnvD2iGJmGA6Nx2dMeNW2/fR26Uep
	 EyV3QYfEWzqI0dOAW43dtkhWTcoBGc81dXGcEtcrON4gpwY/faYqmLUcYTH5ZxgY9X7m+
	 9NF2G86e+Sk/KsTPhDEN7BYg9wz3zG09O17OF0IW1SugWmqYPIal44DoJUfUJJombHhss
	 cHjeNhtIjrCtJJoLFHX9tEWIqgwuwkl7d52eHNDTpYjUk7/Zasm3K0h6OTJbvkpZHaFmw
	 KywueNaca7AuHgp3K2VCtHEzcZ3xWGADqMPs3XV4zYfWrDu7NIkKtJAQFBXEQ9xjR1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmcUG3AX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28ED606A333;
	Wed, 23 Dec 2026 22:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmcUG3AX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798064555;
	b=X07Zin05gl6M+tOa2JIsNX+RwF2Xw2cqavDKUKyev8I/lI4ZIcmYEjcMeSdOdHE2j/1x
	 DZ17aavaoXDlkfCUHGTx4eTw9eInJbx+YJ1u6jPfC+IT4qv5N+McFVTj7qT33RXRNdLpU
	 BlP+OjnUFxFkLc1cmhq3DVx2Y2YT75O5T9Nykp7ARuCmbxW4K2fSpBQ/Ya06tu2RJlsSx
	 YJAj47aYFBgaMkoucGqO+KCrgeTYkhYv8lPSTusAEf0IOrjjczXaIGs4Y3FXjf7eqLr+F
	 DapEHWZUIPYApsHwYSHvsC97CTTQj7y+Wl0xsz7xx0WEnKmA0fuQZZPsk35PvbFjePg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798064555;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d2YU7DGAUA3pwFiqIIKno1ikFBv0Qmt+p3juqqPLyh4=;
	b=F7yscoaEMfjRwgJnxxJ6/j8SSBgXJu4QG8A0QIKSvqgy+fZ8M7eFsEORs2HkhFf+SZ7G
	 g3vzpVpc0vgzV+cQB8Z7xGwLQ9qGkf7E7F/RJefeaQeyEtJnViFAP5SDaRw5Et7px5fhx
	 VzACMgKOIi5z6bsmervdzUi+qlgrRAIgZx2J8CSVls2i5TtOv+sGngngdo706CQ68rHLK
	 RGmioVQiK30NL4IIVBybgKhHnlkEfTUASWedk451lBbsRlS5VzALbIfNqzcVp2IEvuXud
	 xSuPhCOMrHXO8zYDOLkVjn7Ka1BR53+L4U8JpLBdXVbqSxB4YdTj1vCc9Zs2E4/227A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA27A1F000D9;
	Wed, 23 Dec 2026 22:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064555;
	bh=d2YU7DGAUA3pwFiqIIKno1ikFBv0Qmt+p3juqqPLyh4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nmcUG3AX3yKrrFDBa/F9ZMBEH91UbXtZpOBtXwPdLgCOptPOGPcq5nqNiPkozpp3N
	 rRLqoY2t/nHIzcQoKK1Kgd9IswYH3LL7X1bku3M+CcoAHRTPn8MFdxE/OWRGohzSgG
	 T8auucQFq3DwDWHOqliA9cUX/5Ysfwr5k0xiL8IXR3LNK4hVUXrBJnoLCbvqSDaAjV
	 cvsoI+3TkhaX0p7jsgQ7vBKEoDZQYTKJCxzALgDxELRViYb86eqioRjPsLQjO8MuKA
	 89PHZoOTpOAIj8fO5/P46aIh6l507pN+tu3TNd+RxX1z2jFG9lQafh80K8SSfoXeQ0
	 Q2rTfWjYpitBg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45DAB571AD;
	Wed, 23 Dec 2026 22:22:34 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 23 Dec 2026 22:21:17 +0000
Subject: [PATCH 1/2] gpio: mvebu: move the blink counter state into its own
 structure
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mvebu-two-pwm-per-bank-v1-1-27da9b9166b0@iav.lv>
References: <20261223-mvebu-two-pwm-per-bank-v1-0-27da9b9166b0@iav.lv>
In-Reply-To: <20261223-mvebu-two-pwm-per-bank-v1-0-27da9b9166b0@iav.lv>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, 
 Rosen Penev <rosenp@gmail.com>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7185; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=gxn3Vqjn2+YKZt68nVBYqyx37X7E9G1Ei+Ajr51oYls=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6niukDn6dIT/n4DsWlqv7FrX9/2aldZA9JfX89GubD
 DkXin+M7ChlYRDjYpAVU2SZcEjjVsaSq3/9PcwfwMxhZQIZwsDFKQATSUxi+GfxgLnES5gn62bW
 rvYfv+Zxfn67t9DphvN6nxd7BDokL7EwMszVuOFxUnalJg9roVbhbNuNE2WOLXRJDlSzDjljUaQ
 gxg0A
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

struct mvebu_pwm mixes the state of a bank's PWM chip with the
description of the blink counter that the bank uses: the counter's
regmap, its register offset and the durations saved across suspend.

Move the counter fields into struct mvebu_pwm_counter, embed one in
struct mvebu_pwm and make the register offset helpers take the counter.
This prepares for a bank that can use more than one counter.

No functional change. Built for arm, the object code matches that of
the old source with the fields of struct mvebu_pwm put in the new order,
except for the line number that one WARN_ON_ONCE() passes.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/gpio/gpio-mvebu.c | 72 +++++++++++++++++++++++++++++------------------
 1 file changed, 44 insertions(+), 28 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index cda84338e1ee..b5eeb362dfe6 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -96,18 +96,24 @@
 
 #define MVEBU_MAX_GPIO_PER_BANK		32
 
-struct mvebu_pwm {
+struct mvebu_pwm_counter {
 	struct regmap		*regs;
 	u32			 offset;
+
+	/* Used to preserve PWM registers across suspend/resume */
+	u32			 blink_on_duration;
+	u32			 blink_off_duration;
+};
+
+struct mvebu_pwm {
+	struct mvebu_pwm_counter counter;
 	unsigned long		 clk_rate;
 	struct gpio_desc	*gpiod;
 	spinlock_t		 lock;
 	struct mvebu_gpio_chip	*mvchip;
 
-	/* Used to preserve GPIO/PWM registers across suspend/resume */
+	/* Used to preserve GPIO registers across suspend/resume */
 	u32			 blink_select;
-	u32			 blink_on_duration;
-	u32			 blink_off_duration;
 };
 
 struct mvebu_gpio_chip {
@@ -284,16 +290,18 @@ mvebu_gpio_write_level_mask(struct mvebu_gpio_chip *mvchip, u32 val)
 
 /*
  * Functions returning offsets of individual registers for a given
- * PWM controller.
+ * blink counter.
  */
-static unsigned int mvebu_pwmreg_blink_on_duration(struct mvebu_pwm *mvpwm)
+static unsigned int
+mvebu_pwmreg_blink_on_duration(struct mvebu_pwm_counter *counter)
 {
-	return mvpwm->offset + PWM_BLINK_ON_DURATION_OFF;
+	return counter->offset + PWM_BLINK_ON_DURATION_OFF;
 }
 
-static unsigned int mvebu_pwmreg_blink_off_duration(struct mvebu_pwm *mvpwm)
+static unsigned int
+mvebu_pwmreg_blink_off_duration(struct mvebu_pwm_counter *counter)
 {
-	return mvpwm->offset + PWM_BLINK_OFF_DURATION_OFF;
+	return counter->offset + PWM_BLINK_OFF_DURATION_OFF;
 }
 
 /*
@@ -696,13 +704,14 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
 	struct mvebu_gpio_chip *mvchip = mvpwm->mvchip;
+	struct mvebu_pwm_counter *counter = &mvpwm->counter;
 	unsigned long long val;
 	unsigned long flags;
 	u32 u;
 
 	spin_lock_irqsave(&mvpwm->lock, flags);
 
-	regmap_read(mvpwm->regs, mvebu_pwmreg_blink_on_duration(mvpwm), &u);
+	regmap_read(counter->regs, mvebu_pwmreg_blink_on_duration(counter), &u);
 	/* Hardware treats zero as 2^32. See mvebu_pwm_apply(). */
 	if (u > 0)
 		val = u;
@@ -711,7 +720,8 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 	state->duty_cycle = DIV_ROUND_UP_ULL(val * NSEC_PER_SEC,
 			mvpwm->clk_rate);
 
-	regmap_read(mvpwm->regs, mvebu_pwmreg_blink_off_duration(mvpwm), &u);
+	regmap_read(counter->regs, mvebu_pwmreg_blink_off_duration(counter),
+		    &u);
 	/* period = on + off duration */
 	if (u > 0)
 		val += u;
@@ -733,6 +743,7 @@ static int mvebu_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 {
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
 	struct mvebu_gpio_chip *mvchip = mvpwm->mvchip;
+	struct mvebu_pwm_counter *counter = &mvpwm->counter;
 	unsigned long long val;
 	unsigned long flags;
 	unsigned int on, off;
@@ -769,8 +780,10 @@ static int mvebu_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 
 	spin_lock_irqsave(&mvpwm->lock, flags);
 
-	regmap_write(mvpwm->regs, mvebu_pwmreg_blink_on_duration(mvpwm), on);
-	regmap_write(mvpwm->regs, mvebu_pwmreg_blink_off_duration(mvpwm), off);
+	regmap_write(counter->regs, mvebu_pwmreg_blink_on_duration(counter),
+		     on);
+	regmap_write(counter->regs, mvebu_pwmreg_blink_off_duration(counter),
+		     off);
 	if (state->enabled)
 		mvebu_gpio_blink(&mvchip->chip, pwm->hwpwm, 1);
 	else
@@ -791,25 +804,27 @@ static const struct pwm_ops mvebu_pwm_ops = {
 static void __maybe_unused mvebu_pwm_suspend(struct mvebu_gpio_chip *mvchip)
 {
 	struct mvebu_pwm *mvpwm = mvchip->mvpwm;
+	struct mvebu_pwm_counter *counter = &mvpwm->counter;
 
 	regmap_read(mvchip->regs, GPIO_BLINK_CNT_SELECT_OFF + mvchip->offset,
 		    &mvpwm->blink_select);
-	regmap_read(mvpwm->regs, mvebu_pwmreg_blink_on_duration(mvpwm),
-		    &mvpwm->blink_on_duration);
-	regmap_read(mvpwm->regs, mvebu_pwmreg_blink_off_duration(mvpwm),
-		    &mvpwm->blink_off_duration);
+	regmap_read(counter->regs, mvebu_pwmreg_blink_on_duration(counter),
+		    &counter->blink_on_duration);
+	regmap_read(counter->regs, mvebu_pwmreg_blink_off_duration(counter),
+		    &counter->blink_off_duration);
 }
 
 static void __maybe_unused mvebu_pwm_resume(struct mvebu_gpio_chip *mvchip)
 {
 	struct mvebu_pwm *mvpwm = mvchip->mvpwm;
+	struct mvebu_pwm_counter *counter = &mvpwm->counter;
 
 	regmap_write(mvchip->regs, GPIO_BLINK_CNT_SELECT_OFF + mvchip->offset,
 		     mvpwm->blink_select);
-	regmap_write(mvpwm->regs, mvebu_pwmreg_blink_on_duration(mvpwm),
-		     mvpwm->blink_on_duration);
-	regmap_write(mvpwm->regs, mvebu_pwmreg_blink_off_duration(mvpwm),
-		     mvpwm->blink_off_duration);
+	regmap_write(counter->regs, mvebu_pwmreg_blink_on_duration(counter),
+		     counter->blink_on_duration);
+	regmap_write(counter->regs, mvebu_pwmreg_blink_off_duration(counter),
+		     counter->blink_off_duration);
 }
 
 static int mvebu_pwm_probe(struct platform_device *pdev,
@@ -850,10 +865,10 @@ static int mvebu_pwm_probe(struct platform_device *pdev,
 
 	mvchip->mvpwm = mvpwm;
 	mvpwm->mvchip = mvchip;
-	mvpwm->offset = offset;
+	mvpwm->counter.offset = offset;
 
 	if (mvchip->soc_variant == MVEBU_GPIO_SOC_VARIANT_A8K) {
-		mvpwm->regs = mvchip->regs;
+		mvpwm->counter.regs = mvchip->regs;
 
 		switch (mvchip->offset) {
 		case AP80X_GPIO0_OFF_A8K:
@@ -864,7 +879,7 @@ static int mvebu_pwm_probe(struct platform_device *pdev,
 		case CP11X_GPIO1_OFF_A8K:
 			/* Blink counter B */
 			set = U32_MAX;
-			mvpwm->offset += PWM_BLINK_COUNTER_B_OFF;
+			mvpwm->counter.offset += PWM_BLINK_COUNTER_B_OFF;
 			break;
 		default:
 			return -EINVAL;
@@ -874,10 +889,11 @@ static int mvebu_pwm_probe(struct platform_device *pdev,
 		if (IS_ERR(base))
 			return PTR_ERR(base);
 
-		mvpwm->regs = devm_regmap_init_mmio(&pdev->dev, base,
-						    &mvebu_pwm_regmap_config);
-		if (IS_ERR(mvpwm->regs))
-			return PTR_ERR(mvpwm->regs);
+		mvpwm->counter.regs =
+			devm_regmap_init_mmio(&pdev->dev, base,
+					      &mvebu_pwm_regmap_config);
+		if (IS_ERR(mvpwm->counter.regs))
+			return PTR_ERR(mvpwm->counter.regs);
 
 		/*
 		 * Use set A for lines of GPIO chip with id 0, B for GPIO chip

-- 
2.53.0


