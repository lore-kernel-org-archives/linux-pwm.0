Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064556;
	b=RpS/8ewlggN+CgCgaQs9wmfTeDO2dFcMunrNfRSuEa/AkjSycUPJTUoX9cV4j91XbqY1
	 BooAcmhZJqQde8wLyGWUonoKsSZAcQSaMLHyh+e+Qp1iiXOXd1maDUZIik30UF8J2oGuV
	 OQZpk8QVwFBhonw+L92W0H/ktqP+MsAb15pLjLOXAnvjU/JCtTSkRyfMTkTz3cZdJHp6Q
	 4btz8OZmDQ9r4QF1mrOx7hlbomFINTOJnUVwa11t2itJNWsler21feArjLpAqfCLGNMIx
	 BsHoiXBsIXHCKdPe7IId80sEwvKij1LhiHuMXzF3smFGon08BL4gHHJZeaszdl+ZwiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064556;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ff6K7TXJmJvYv30l7OQ68hW6ktrzMtLMq7dEGBp+G8s=;
	b=PE212vCUbw5P+5u2CqkQ+p6xm1jvodMmz0NNPOh5UVgwYPXHXruUfNwcYnRNZB8H2IpP
	 HhmaW2fUMgrqoAQWlU3zBjkT+6Gio1LuzpMsF67Y8t2U2o7OVkf/ngOHbpMsP5Cafm9+E
	 ptN2niMV2lWSz3yINArP/f5Be/SxgK8cHKzabQ5QYONHmF2vr3CguyH6grYaetX7hJ/GC
	 QpTWcvwNcLE5Sfx3AfAOY/5mDkKrvjxY0H1A9v8yo5Z30Tr5myU8HglO3H42aVQsgFJLx
	 rj8PtjjXgziT48pZuaJuaop1gIwRQeZzOLw2y2fmxYUaYSlySaUgow/HyPplrEQ1lmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnSsF5BW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF51606A339;
	Wed, 23 Dec 2026 22:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnSsF5BW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798064556;
	b=hHxZ92+jZjPGk6v02CJvfYn+MJ6hevgv+huDOu1x7g9PLgmZW54YAhwrVxx1mEUViyY+
	 zAs8tGtKt/o5+i1ZCDRsXYfg0zXBLR6g+2Mj1etU+saKqbZIQKBG9m79rIhPZ52C9CkYK
	 q9fvM1gPwtpxgrNzj+CDPBN+1JJ71t5ReK9fule/9feCt7qZ2B8Y2GOYgiueQFql0m2CN
	 DhVYcUtyn6c9WJTDou6OKJCOalPeEbNPu/o/cQG90UCz+iJ+/NifIDKK/PViI5oh+GhzX
	 ONWOZRZ+1N+U7iLYPEofoC639Tp+mDs1tiguenNs4M779zirSub0Utay1HsaQyx/kYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798064556;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ff6K7TXJmJvYv30l7OQ68hW6ktrzMtLMq7dEGBp+G8s=;
	b=kX5YIpYNxiGzU1lTpe05t9dCWxNGCNVi6XYwyDYi8x8FRquTqXgCGNv1IqHvWM8uX184
	 e35PLTWXM3EZXf6GwHt3Q5ppN57Gl34+4hFDKpAxmcokphRyD1Xo6JE0n0auHJoH02VND
	 pBxEoECQhOxBzdmL8x4Xs7WP3Lfi0NwlPqKBsXrjsLAAAYkNMkA27oVDy7HG6BmeAzaTY
	 3EMBQi/Is7qHuj7MxTZ0ZTWBLJdtiasXF5HeBGASjXxt3A3V5PvI2eiTwon99ZS2v1yTq
	 1I0pvoEwUXigmgU5LreKJcQ73R4YPlZ1GSLLT7cZsdhEZyXDgr6gwjfK5Kv5n4lVHnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04CE11F000DB;
	Wed, 23 Dec 2026 22:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064556;
	bh=ff6K7TXJmJvYv30l7OQ68hW6ktrzMtLMq7dEGBp+G8s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cnSsF5BWYqAituMv5SADpmCJVYB1AZH4Yyj8HW2vHoPNlCAl9sZcybtnt6kLPjQHJ
	 MlZ2+KY9yA/Np+0KKUZHQzby1bZpLCLR6dYNriNGs5ycH0FYlaMIzZN0LCLFzhB85H
	 baP6NoUflLoGgG4557lbPVL+NQtkzzps+G/ha7uCUEivD1GD5Pt1s9IoepKIPELsF9
	 bzeq6/erM3CVD7hmMwooq63Z5Hf33/jfrcYm9lhgbkdnLNpRAfRZMYZvJNj3yeRlTA
	 Cmd3Fn1b1Y+G0x7ydC8cUJxNa04UfYcTLkv5n2O9NzDlkEsqLqFPXHmVqC119Qcabb
	 ALCWyytKlTPUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8505B571BA;
	Wed, 23 Dec 2026 22:22:34 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 23 Dec 2026 22:21:18 +0000
Subject: [PATCH 2/2] gpio: mvebu: allow two PWM lines on one GPIO bank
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
Message-Id: <20261223-mvebu-two-pwm-per-bank-v1-2-27da9b9166b0@iav.lv>
References: <20261223-mvebu-two-pwm-per-bank-v1-0-27da9b9166b0@iav.lv>
In-Reply-To: <20261223-mvebu-two-pwm-per-bank-v1-0-27da9b9166b0@iav.lv>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, 
 Rosen Penev <rosenp@gmail.com>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=17388; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=9nvyEiuFWtMjRpkIjrJcYiaruL2xfGRYD4YTLFku4D0=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6nitmfRVxf+YTKzn5C6djB7vCskeJa77cZnj561YGk
 /Rp5zkzOkpZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBE7t5nZLhVXp9z7loz2wSu
 8H+KFpLnN7nqvzaYarwr8ezeZROMRVYw/BWZeeHqHbN38pt/caXGVb4LnGQ4UeKFQemfxOu3SzU
 uanICAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

Armada 370, XP and 38x have two blink counters, A and B, for all their
GPIO lines, and a line picks its counter with its bit in the bank's
GPIO_BLINK_CNT_SELECT register. The driver points all lines of bank 0
at counter A and all lines of bank 1 at counter B, and allows one PWM
per bank. A second PWM on the same bank fails with -EBUSY even while
the other counter is idle.

On the Kobol Helios4 both fans are on gpio1, lines 9 and 23, so the
second one does not probe:

  pwm-fan j17-pwm: error -EBUSY: Could not get PWM

A bank reaches only one counter through its own node: counter A is the
"pwm" resource of gpio0 and counter B that of gpio1. Let each of the
two banks also map the other counter, from the "pwm" resource of the
node behind the other gpio alias. A PWM request takes the bank's own
counter if it is free and the other one otherwise, and sets the line's
select bit to match. Two lines of one bank then run with independent
period and duty cycle. A request that finds both counters taken fails
with -EBUSY.

The two banks share a pool that holds the mask of the counters in use
and the lock around the counter registers. The lock moves there from
the bank because .get_state() of one bank can read a counter while
.apply() of the other bank writes it.

Taking the own counter first leaves a bank with a single PWM on the
counter and select value it has now. A bank whose peer node is missing,
disabled or has no "pwm" resource keeps one counter and one PWM. With
more PWM consumers than counters the first two requests now get them,
whichever bank their lines are on; so far each bank served its first
request.

A PWM that is released while enabled goes on blinking, and its
counter is free for the next request. That request can now come for a
line of the other bank, too.

The peer's range is mapped without requesting it, because the peer bank
requests it in its own probe. Each bank saves and restores every counter
it has mapped across suspend, so a line does not depend on the order in
which the banks resume. Both do so in the noirq phase, and they write
the same values unless a PWM changes between the two saves. Both
counters are timed with the rate of the bank's own clock: gpio0 and
gpio1 name the same clock in the SoC .dtsi files.

.get_state() finds the counter through the line's select bit, because
the PWM core also calls it for lines that are not requested and hold no
counter. If the bit selects a counter that the bank has not mapped, it
reads the bank's own.

Armada 7K/8K banks keep one counter and one PWM each.

Suggested-by: Rosen Penev <rosenp@gmail.com>
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/gpio/gpio-mvebu.c | 266 ++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 219 insertions(+), 47 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index b5eeb362dfe6..48bf260f3deb 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -44,6 +44,7 @@
 #include <linux/irqdomain.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
+#include <linux/overflow.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -96,6 +97,13 @@
 
 #define MVEBU_MAX_GPIO_PER_BANK		32
 
+/* A line's bit in GPIO_BLINK_CNT_SELECT holds the id of its counter */
+enum mvebu_pwm_counter_id {
+	MVEBU_PWM_COUNTER_A,
+	MVEBU_PWM_COUNTER_B,
+	MVEBU_PWM_NUM_COUNTERS,
+};
+
 struct mvebu_pwm_counter {
 	struct regmap		*regs;
 	u32			 offset;
@@ -105,15 +113,41 @@ struct mvebu_pwm_counter {
 	u32			 blink_off_duration;
 };
 
-struct mvebu_pwm {
-	struct mvebu_pwm_counter counter;
-	unsigned long		 clk_rate;
+struct mvebu_pwm_line {
 	struct gpio_desc	*gpiod;
+	struct mvebu_pwm_counter *counter;
+};
+
+/* State common to the banks that use the same blink counters */
+struct mvebu_pwm_pool {
+	/* Serialises .apply() and .get_state() of those banks */
 	spinlock_t		 lock;
+	/* One bit per counter in use */
+	unsigned long		 busy;
+};
+
+struct mvebu_pwm {
+	/* A counter that the bank can't use has no regmap */
+	struct mvebu_pwm_counter counter[MVEBU_PWM_NUM_COUNTERS];
+	enum mvebu_pwm_counter_id own;
+	struct mvebu_pwm_pool	*pool;
+	struct mvebu_pwm_pool	 bank_pool;
+	unsigned long		 clk_rate;
 	struct mvebu_gpio_chip	*mvchip;
 
 	/* Used to preserve GPIO registers across suspend/resume */
 	u32			 blink_select;
+
+	struct mvebu_pwm_line	 line[];
+};
+
+/*
+ * Armada 370, XP and 38x have one pair of blink counters for the GPIO lines
+ * of the whole SoC, so their banks share this pool. An Armada 7K/8K bank
+ * uses one counter that no other bank touches, and so its own bank_pool.
+ */
+static struct mvebu_pwm_pool mvebu_pwm_soc_pool = {
+	.lock = __SPIN_LOCK_UNLOCKED(mvebu_pwm_soc_pool.lock),
 };
 
 struct mvebu_gpio_chip {
@@ -629,6 +663,13 @@ static const struct regmap_config mvebu_pwm_regmap_config = {
 	.val_bits = 32,
 };
 
+static const struct regmap_config mvebu_pwm_peer_regmap_config = {
+	.name = "pwm-peer",
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+};
+
 /*
  * Forward wake-up configuration to the parent bank IRQ.
  * @d:		interrupt data
@@ -659,32 +700,74 @@ static int mvebu_gpio_set_wake_irq(struct irq_data *d, unsigned int enable)
 
 /*
  * Functions implementing the pwm_chip methods
+ *
+ * Limitations:
+ * - Armada 370, XP and 38x have two blink counters for all their GPIO lines,
+ *   and the lines of the first two GPIO chips share them: two lines can be
+ *   PWMs at a time, and a further request fails with -EBUSY.
+ * - On Armada 7K/8K a GPIO chip uses one counter, so one of its lines can be
+ *   a PWM at a time.
+ * - A PWM released while enabled goes on blinking, but its counter is free:
+ *   the next request can take and reprogram it.
+ * - Only normal polarity is supported.
  */
 static struct mvebu_pwm *to_mvebu_pwm(struct pwm_chip *chip)
 {
 	return pwmchip_get_drvdata(chip);
 }
 
+static struct mvebu_pwm_counter *mvebu_pwm_get_counter(struct mvebu_pwm *mvpwm)
+{
+	unsigned int i, id;
+
+	/* Prefer the bank's own counter; only a second line needs the other */
+	for (i = 0; i < MVEBU_PWM_NUM_COUNTERS; i++) {
+		id = mvpwm->own ^ i;
+		if (mvpwm->counter[id].regs &&
+		    !test_and_set_bit(id, &mvpwm->pool->busy))
+			return &mvpwm->counter[id];
+	}
+
+	return NULL;
+}
+
+static void mvebu_pwm_put_counter(struct mvebu_pwm *mvpwm,
+				  struct mvebu_pwm_counter *counter)
+{
+	clear_bit(counter - mvpwm->counter, &mvpwm->pool->busy);
+}
+
 static int mvebu_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm)
 {
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
 	struct mvebu_gpio_chip *mvchip = mvpwm->mvchip;
+	struct mvebu_pwm_line *line = &mvpwm->line[pwm->hwpwm];
+	struct mvebu_pwm_counter *counter;
+	u32 mask = BIT(pwm->hwpwm);
 	struct gpio_desc *desc;
 
 	/*
 	 * The PWM core calls .request and .free with pwm_lock held, which
 	 * serialises them; gpiochip_request_own_desc() may sleep, so it must
-	 * not run under mvpwm->lock.
+	 * not run under the pool lock.
 	 */
-	if (mvpwm->gpiod)
+	counter = mvebu_pwm_get_counter(mvpwm);
+	if (!counter)
 		return -EBUSY;
 
 	desc = gpiochip_request_own_desc(&mvchip->chip, pwm->hwpwm, "mvebu-pwm",
 					 GPIO_ACTIVE_HIGH, GPIOD_OUT_LOW);
-	if (IS_ERR(desc))
+	if (IS_ERR(desc)) {
+		mvebu_pwm_put_counter(mvpwm, counter);
 		return PTR_ERR(desc);
+	}
 
-	mvpwm->gpiod = desc;
+	regmap_update_bits(mvchip->regs,
+			   GPIO_BLINK_CNT_SELECT_OFF + mvchip->offset, mask,
+			   counter == &mvpwm->counter[MVEBU_PWM_COUNTER_B] ?
+			   mask : 0);
+	line->counter = counter;
+	line->gpiod = desc;
 
 	return 0;
 }
@@ -692,9 +775,12 @@ static int mvebu_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm)
 static void mvebu_pwm_free(struct pwm_chip *chip, struct pwm_device *pwm)
 {
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
+	struct mvebu_pwm_line *line = &mvpwm->line[pwm->hwpwm];
 
-	gpiochip_free_own_desc(mvpwm->gpiod);
-	mvpwm->gpiod = NULL;
+	gpiochip_free_own_desc(line->gpiod);
+	line->gpiod = NULL;
+	mvebu_pwm_put_counter(mvpwm, line->counter);
+	line->counter = NULL;
 }
 
 static int mvebu_pwm_get_state(struct pwm_chip *chip,
@@ -704,12 +790,20 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
 	struct mvebu_gpio_chip *mvchip = mvpwm->mvchip;
-	struct mvebu_pwm_counter *counter = &mvpwm->counter;
+	struct mvebu_pwm_counter *counter;
 	unsigned long long val;
 	unsigned long flags;
 	u32 u;
 
-	spin_lock_irqsave(&mvpwm->lock, flags);
+	spin_lock_irqsave(&mvpwm->pool->lock, flags);
+
+	/* The PWM core also asks about lines that hold no counter */
+	regmap_read(mvchip->regs, GPIO_BLINK_CNT_SELECT_OFF + mvchip->offset,
+		    &u);
+	counter = &mvpwm->counter[!!(u & BIT(pwm->hwpwm))];
+	/* Not every bank can reach both counters */
+	if (!counter->regs)
+		counter = &mvpwm->counter[mvpwm->own];
 
 	regmap_read(counter->regs, mvebu_pwmreg_blink_on_duration(counter), &u);
 	/* Hardware treats zero as 2^32. See mvebu_pwm_apply(). */
@@ -733,7 +827,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 	state->enabled = !!(u & BIT(pwm->hwpwm));
 	state->polarity = PWM_POLARITY_NORMAL;
 
-	spin_unlock_irqrestore(&mvpwm->lock, flags);
+	spin_unlock_irqrestore(&mvpwm->pool->lock, flags);
 
 	return 0;
 }
@@ -743,7 +837,7 @@ static int mvebu_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 {
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
 	struct mvebu_gpio_chip *mvchip = mvpwm->mvchip;
-	struct mvebu_pwm_counter *counter = &mvpwm->counter;
+	struct mvebu_pwm_counter *counter = mvpwm->line[pwm->hwpwm].counter;
 	unsigned long long val;
 	unsigned long flags;
 	unsigned int on, off;
@@ -778,7 +872,7 @@ static int mvebu_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	else
 		off = 1;
 
-	spin_lock_irqsave(&mvpwm->lock, flags);
+	spin_lock_irqsave(&mvpwm->pool->lock, flags);
 
 	regmap_write(counter->regs, mvebu_pwmreg_blink_on_duration(counter),
 		     on);
@@ -789,7 +883,7 @@ static int mvebu_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	else
 		mvebu_gpio_blink(&mvchip->chip, pwm->hwpwm, 0);
 
-	spin_unlock_irqrestore(&mvpwm->lock, flags);
+	spin_unlock_irqrestore(&mvpwm->pool->lock, flags);
 
 	return 0;
 }
@@ -804,27 +898,92 @@ static const struct pwm_ops mvebu_pwm_ops = {
 static void __maybe_unused mvebu_pwm_suspend(struct mvebu_gpio_chip *mvchip)
 {
 	struct mvebu_pwm *mvpwm = mvchip->mvpwm;
-	struct mvebu_pwm_counter *counter = &mvpwm->counter;
+	struct mvebu_pwm_counter *counter;
+	int i;
 
 	regmap_read(mvchip->regs, GPIO_BLINK_CNT_SELECT_OFF + mvchip->offset,
 		    &mvpwm->blink_select);
-	regmap_read(counter->regs, mvebu_pwmreg_blink_on_duration(counter),
-		    &counter->blink_on_duration);
-	regmap_read(counter->regs, mvebu_pwmreg_blink_off_duration(counter),
-		    &counter->blink_off_duration);
+
+	for (i = 0; i < MVEBU_PWM_NUM_COUNTERS; i++) {
+		counter = &mvpwm->counter[i];
+		if (!counter->regs)
+			continue;
+
+		regmap_read(counter->regs,
+			    mvebu_pwmreg_blink_on_duration(counter),
+			    &counter->blink_on_duration);
+		regmap_read(counter->regs,
+			    mvebu_pwmreg_blink_off_duration(counter),
+			    &counter->blink_off_duration);
+	}
 }
 
 static void __maybe_unused mvebu_pwm_resume(struct mvebu_gpio_chip *mvchip)
 {
 	struct mvebu_pwm *mvpwm = mvchip->mvpwm;
-	struct mvebu_pwm_counter *counter = &mvpwm->counter;
+	struct mvebu_pwm_counter *counter;
+	int i;
 
 	regmap_write(mvchip->regs, GPIO_BLINK_CNT_SELECT_OFF + mvchip->offset,
 		     mvpwm->blink_select);
-	regmap_write(counter->regs, mvebu_pwmreg_blink_on_duration(counter),
-		     counter->blink_on_duration);
-	regmap_write(counter->regs, mvebu_pwmreg_blink_off_duration(counter),
-		     counter->blink_off_duration);
+
+	/*
+	 * Restore every counter the bank can use, so that its lines don't
+	 * depend on the resume of the bank whose node describes the counter.
+	 */
+	for (i = 0; i < MVEBU_PWM_NUM_COUNTERS; i++) {
+		counter = &mvpwm->counter[i];
+		if (!counter->regs)
+			continue;
+
+		regmap_write(counter->regs,
+			     mvebu_pwmreg_blink_on_duration(counter),
+			     counter->blink_on_duration);
+		regmap_write(counter->regs,
+			     mvebu_pwmreg_blink_off_duration(counter),
+			     counter->blink_off_duration);
+	}
+}
+
+/*
+ * Map the counter that the DT describes in the node of the other bank with
+ * PWM support, so that a second line of this bank can use it.
+ */
+static int mvebu_pwm_map_peer_counter(struct device *dev,
+				      struct mvebu_pwm *mvpwm)
+{
+	bool peer_is_a = mvpwm->own == MVEBU_PWM_COUNTER_B;
+	struct device_node *np __free(device_node) =
+		of_find_node_by_path(peer_is_a ? "gpio0" : "gpio1");
+	struct resource res;
+	struct regmap *regs;
+	void __iomem *base;
+	int index, ret;
+
+	if (!np || !of_device_is_available(np))
+		return 0;
+
+	index = of_property_match_string(np, "reg-names", "pwm");
+	if (index < 0)
+		return 0;
+
+	ret = of_address_to_resource(np, index, &res);
+	if (ret)
+		return ret;
+
+	/* The peer bank requests this range, so only map it here */
+	base = devm_ioremap(dev, res.start, resource_size(&res));
+	if (!base)
+		return -ENOMEM;
+
+	regs = devm_regmap_init_mmio(dev, base, &mvebu_pwm_peer_regmap_config);
+	if (IS_ERR(regs))
+		return PTR_ERR(regs);
+
+	mvpwm->counter[peer_is_a ? MVEBU_PWM_COUNTER_A :
+				   MVEBU_PWM_COUNTER_B].regs = regs;
+
+	return 0;
 }
 
 static int mvebu_pwm_probe(struct platform_device *pdev,
@@ -832,15 +991,17 @@ static int mvebu_pwm_probe(struct platform_device *pdev,
 			   int id)
 {
 	struct device *dev = &pdev->dev;
+	struct mvebu_pwm_counter *counter;
 	struct mvebu_pwm *mvpwm;
 	struct pwm_chip *chip;
+	struct regmap *regs;
 	void __iomem *base;
 	u32 offset;
-	u32 set;
+	int ret;
 
 	if (mvchip->soc_variant == MVEBU_GPIO_SOC_VARIANT_A8K) {
-		int ret = device_property_read_u32(dev, "marvell,pwm-offset",
-						   &offset);
+		ret = device_property_read_u32(dev, "marvell,pwm-offset",
+					       &offset);
 		if (ret < 0)
 			return 0;
 	} else {
@@ -858,28 +1019,30 @@ static int mvebu_pwm_probe(struct platform_device *pdev,
 	if (IS_ERR(mvchip->clk))
 		return PTR_ERR(mvchip->clk);
 
-	chip = devm_pwmchip_alloc(dev, mvchip->chip.ngpio, sizeof(*mvpwm));
+	chip = devm_pwmchip_alloc(dev, mvchip->chip.ngpio,
+				  struct_size(mvpwm, line, mvchip->chip.ngpio));
 	if (IS_ERR(chip))
 		return PTR_ERR(chip);
 	mvpwm = to_mvebu_pwm(chip);
 
 	mvchip->mvpwm = mvpwm;
 	mvpwm->mvchip = mvchip;
-	mvpwm->counter.offset = offset;
 
 	if (mvchip->soc_variant == MVEBU_GPIO_SOC_VARIANT_A8K) {
-		mvpwm->counter.regs = mvchip->regs;
+		regs = mvchip->regs;
+		mvpwm->pool = &mvpwm->bank_pool;
+		spin_lock_init(&mvpwm->bank_pool.lock);
 
 		switch (mvchip->offset) {
 		case AP80X_GPIO0_OFF_A8K:
 		case CP11X_GPIO0_OFF_A8K:
 			/* Blink counter A */
-			set = 0;
+			mvpwm->own = MVEBU_PWM_COUNTER_A;
 			break;
 		case CP11X_GPIO1_OFF_A8K:
 			/* Blink counter B */
-			set = U32_MAX;
-			mvpwm->counter.offset += PWM_BLINK_COUNTER_B_OFF;
+			mvpwm->own = MVEBU_PWM_COUNTER_B;
+			offset += PWM_BLINK_COUNTER_B_OFF;
 			break;
 		default:
 			return -EINVAL;
@@ -889,26 +1052,37 @@ static int mvebu_pwm_probe(struct platform_device *pdev,
 		if (IS_ERR(base))
 			return PTR_ERR(base);
 
-		mvpwm->counter.regs =
-			devm_regmap_init_mmio(&pdev->dev, base,
-					      &mvebu_pwm_regmap_config);
-		if (IS_ERR(mvpwm->counter.regs))
-			return PTR_ERR(mvpwm->counter.regs);
+		regs = devm_regmap_init_mmio(&pdev->dev, base,
+					     &mvebu_pwm_regmap_config);
+		if (IS_ERR(regs))
+			return PTR_ERR(regs);
+
+		mvpwm->pool = &mvebu_pwm_soc_pool;
 
 		/*
-		 * Use set A for lines of GPIO chip with id 0, B for GPIO chip
-		 * with id 1. Don't allow further GPIO chips to be used for PWM.
+		 * The "pwm" resource of GPIO chip with id 0 is set A, that of
+		 * GPIO chip with id 1 is set B. Don't allow further GPIO chips
+		 * to be used for PWM.
 		 */
 		if (id == 0)
-			set = 0;
+			mvpwm->own = MVEBU_PWM_COUNTER_A;
 		else if (id == 1)
-			set = U32_MAX;
+			mvpwm->own = MVEBU_PWM_COUNTER_B;
 		else
 			return -EINVAL;
+
+		ret = mvebu_pwm_map_peer_counter(dev, mvpwm);
+		if (ret)
+			return ret;
 	}
 
-	regmap_write(mvchip->regs,
-		     GPIO_BLINK_CNT_SELECT_OFF + mvchip->offset, set);
+	counter = &mvpwm->counter[mvpwm->own];
+	counter->regs = regs;
+	counter->offset = offset;
+
+	/* A line uses the bank's own counter unless .request() moves it */
+	regmap_write(mvchip->regs, GPIO_BLINK_CNT_SELECT_OFF + mvchip->offset,
+		     mvpwm->own == MVEBU_PWM_COUNTER_B ? U32_MAX : 0);
 
 	mvpwm->clk_rate = clk_get_rate(mvchip->clk);
 	if (!mvpwm->clk_rate) {
@@ -918,8 +1092,6 @@ static int mvebu_pwm_probe(struct platform_device *pdev,
 
 	chip->ops = &mvebu_pwm_ops;
 
-	spin_lock_init(&mvpwm->lock);
-
 	return devm_pwmchip_add(dev, chip);
 }
 

-- 
2.53.0


