Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798186911;
	b=ROLBMBD0UvGKZzGDZ0WVGSU/JgFR7hrTx+WTwXCozqG8P/uuNLuhf3WLLJW3ZedbriU0
	 k1M63h7XdcIxAReFECrEeLW5JvLaUGCbb2dQf8k9IvylW7JiEAJXHokETHK7S5ra9/7Wr
	 4tU1sIGfim5dDxEj95Z38zsEyn1jpDbtnDp6OBiv617uDagxSf7vHrcVnXCTFzR/eS+NG
	 Lpkd63H+/nmOu2tSkVtdEwGcC8YN+Qrk3BzduayXYwTfiJ5dVsQjdZ5nyUZj7m1BEYMFr
	 UFXkKalD5Lmn0l/Ewpt+YyMs3YuTwH3xn5wlGsQukhJtjjVALNYIB7KM3fWSIh8lgsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186911;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VOjuWBnZ+50RohWA6K5Ni0kPTd88QPJmgcAPuqbKuCY=;
	b=feryWJHpzjMtnwuwoLuYnMDdP+rsUqsf1tBmm6+i15knoPRqpToqTxWMywHxH86nVR8W
	 Fsg6mYrmooqsSyfOssUr80r15Hi2Az5nmFpooQDb07mXbqSPWjjhnNCd2xzOqMibsW6HU
	 5NcGg+cEY+aXv4bbi+0KVQAShS8iFvBlYTZ9341z4LDRJ7UQcAkC0X2zbi2GK5NKPjxL1
	 b4OUbwP/61IBNL7L1iSfjKaYXqv0DIeajePHgjfRqidZQWLov8D5GAgE3SGgzsviFtRuo
	 q4Y5IssRsT0toEn3gsHWbiQG66w2lxT3vljYRd2WozwtLGI25fIAqi5DYftCdT++z3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PHGt/UVT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C520606A31A;
	Fri, 25 Dec 2026 08:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHGt/UVT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798186911;
	b=sVwCN/m0k+uysobXY/0gymqZeoT7T4mS+pW8LcvIG8dQpBHQW5WvOMO1iE4cpTt+oOIJ
	 EtJ6M5eXK5CM4Ae/fNwwLgLHOO1xfuRqdZZ0Mmo+0geILJs72TpgP2tNVmclpZA8XmWQ8
	 39zWtuX4bIxw9QNZzBjav8FGV2t1JEtHWP+GvdwRy6lOirSiTce7oUM+AkMiHS5L4jwRh
	 IBbiEUIaJbLkC89iYQLrFBX1p9dUkXSamy1QjvayM5O1FIUCWREYCAz2x6lcs2d/+urKR
	 1/oXJ348/up3sW2+2v3XZqHj5kHWpuw+cq8prbsSfG7wrXT+/xITLR0Hvunv3qoxi0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798186911;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=VOjuWBnZ+50RohWA6K5Ni0kPTd88QPJmgcAPuqbKuCY=;
	b=DJAt3SyMpavFXeSUFUnBVTkXxNpPaCBR78cZSP+YSMjB8tQTMGuQJ4oAUBy6o8y5ne1b
	 yv6vr8HmLJzGwdWHg4dyQDAmLRTp3GOe3tabKkT+GrXNOF3p5pnkHjTF/GXBh2IWBcgbo
	 NU+gfYxZLDzzKwykUr81wH7Ct/iQXM8dxGsXJSH+ZUPCrocBJJPrZ8rBzieun90SmULX+
	 feZCH8njfQI7QyopiXOV0GKAXibOaqvMCmiJW2rM+gp0KUfXH0ZJZDYFgOUO21F/EXJrE
	 2OH5aDf6URO/mFjxoHPWqAeYyZ9y4riZRX2IcxF452lge8kfZyY80N8odCSOTAJLIAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4F901F000DA;
	Fri, 25 Dec 2026 08:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186911;
	bh=VOjuWBnZ+50RohWA6K5Ni0kPTd88QPJmgcAPuqbKuCY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PHGt/UVTRk9mU0670RFmM/aPYWIHiH3t3SoIGjMHjovLIWHAVwjiDurAiIh2voBvV
	 m+qTLjNp5t+CNfPqUya16am61thNWPpa1BGiuXnZXCFXmwguCB5PjZRPAkNCXrURUd
	 d3M1q6sCnMthgoxlSqu0MpkypUc4ZF6iCzxZmCjBcCL4C76Ikv7Mr7bXtFkqC2Hcxa
	 bX9ZC2SnIAXgo4wAeI1wk73v4il8aBIsukReGvyoVlEeSTOHYNDiV07ytWDZLEtk2r
	 O55poRxgeGgi34uv98ur50AJ0sTIcna/5xICqnL8hnja6Ym9u/tQSRqUeazGqJBlK5
	 EblsIkJRLGB/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05F8C578DC;
	Fri, 25 Dec 2026 08:21:50 +0000 (UTC)
From: Chuan Liu via B4 Relay <devnull+chuan.liu.amlogic.com@kernel.org>
Date: Fri, 25 Dec 2026 16:21:24 +0800
Subject: [PATCH] pwm: amlogic: Avoid changing clock rate of enabled PWM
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
Message-Id: <20261225-pwm_avoid_changing_clk_rate-v1-1-d762b8e29abb@amlogic.com>
X-B4-Tracking: v=1; b=H4sIAIMnLmsC/x3M0QqDMAxA0V+RPFtoMlbBXxEpQaMGtUo73KD47
 ys+Hi7cDEmiSoK2yhDl0qRHKMC6gmHhMIvRsRjIkkOitzm/u+fr0NE/XcPsh231kT9iGsvI8iK
 0DqEcziiT/p5719/3H1WV0A9tAAAA
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Junyi Zhao <junyi.zhao@amlogic.com>, Chuan Liu <chuan.liu@amlogic.com>
X-Mailer: b4 0.14.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798186906; l=5180;
 i=chuan.liu@amlogic.com; s=20240902; h=from:subject:message-id;
 bh=e+x9RM20afgS5RoorQ43JatLZT8uSh6fukRPnGoT9wg=;
 b=5kEITyFnI5z2xigmyVLV4m3dbPblMIvaa5+P7iQzrx43vGByi7zj3zEVmYERAUr+ncXBMazcJ
 23XwFfXYWaLDybzT29DBzMxX737FyyVGHrsX+EcxjQvonqQW2M919l/
X-Developer-Key: i=chuan.liu@amlogic.com; a=ed25519;
 pk=fnKDB+81SoWGKW2GJNFkKy/ULvsDmJZRGBE7pR5Xcpo=
X-Endpoint-Received: by B4 Relay for chuan.liu@amlogic.com/20240902 with
 auth_id=203
X-Original-From: Chuan Liu <chuan.liu@amlogic.com>
Reply-To: chuan.liu@amlogic.com
Content-Transfer-Encoding: 7bit

From: Chuan Liu <chuan.liu@amlogic.com>

The Amlogic PWM driver may change the input clock rate when configuring a
channel that is already enabled.

This can disturb a PWM output that was configured by the bootloader and
is still driving a consumer, such as a pwm-regulator.

Use the current input clock rate when calculating the parameters for an
enabled channel, and avoid changing its clock rate when applying an
enabled state. Preserve the clock-rate setup needed for the special
inverted-disabled state.

Signed-off-by: Junyi Zhao <junyi.zhao@amlogic.com>
Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
---
The Amlogic PWM driver unconditionally calls clk_set_rate() when
configuring a PWM channel, even if the channel is already enabled.

This can cause unexpected changes to the PWM output waveform when Linux
takes over a PWM channel that was configured and enabled by the
bootloader.

A typical example is pwm-regulator with regulator-boot-on and
regulator-always-on. During initialization, pwm-regulator may apply a
new PWM state while the PWM is already driving the regulator output.

Changing the input clock rate in this situation can cause voltage
fluctuations. This is particularly critical when the regulator supplies
the CPU, as it may lead to system instability or even a system crash.

This patch checks the hardware enable state before changing the input
clock rate. For an already enabled PWM channel, the current input clock
rate is used to calculate the PWM parameters, and the clock rate is left
unchanged.

The existing clock configuration behavior is retained for disabled
channels, including the special inverted-disabled state.
---
 drivers/pwm/pwm-meson.c | 47 ++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/drivers/pwm/pwm-meson.c b/drivers/pwm/pwm-meson.c
index 20e6cd07127c..8b673caea8c1 100644
--- a/drivers/pwm/pwm-meson.c
+++ b/drivers/pwm/pwm-meson.c
@@ -156,6 +156,22 @@ static void meson_pwm_free(struct pwm_chip *chip, struct pwm_device *pwm)
 	clk_disable_unprepare(channel->clk);
 }
 
+static bool meson_pwm_is_enabled(struct pwm_chip *chip, struct pwm_device *pwm)
+{
+	struct meson_pwm *meson = to_meson_pwm(chip);
+	struct meson_pwm_channel_data *channel_data;
+	unsigned long flags;
+	u32 value;
+
+	channel_data = &meson_pwm_per_channel_data[pwm->hwpwm];
+
+	spin_lock_irqsave(&meson->lock, flags);
+	value = readl(meson->base + REG_MISC_AB);
+	spin_unlock_irqrestore(&meson->lock, flags);
+
+	return value & channel_data->pwm_en_mask;
+}
+
 static int meson_pwm_calc(struct pwm_chip *chip, struct pwm_device *pwm,
 			  const struct pwm_state *state)
 {
@@ -177,14 +193,19 @@ static int meson_pwm_calc(struct pwm_chip *chip, struct pwm_device *pwm,
 	if (state->polarity == PWM_POLARITY_INVERSED && !meson->data->has_polarity)
 		duty = period - duty;
 
-	freq = div64_u64(NSEC_PER_SEC * 0xffffULL, period);
-	if (freq > ULONG_MAX)
-		freq = ULONG_MAX;
+	if (meson_pwm_is_enabled(chip, pwm)) {
+		fin_freq = clk_get_rate(channel->clk);
+	} else {
+		freq = div64_u64(NSEC_PER_SEC * 0xffffULL, period);
+		if (freq > ULONG_MAX)
+			freq = ULONG_MAX;
+
+		fin_freq = clk_round_rate(channel->clk, freq);
+	}
 
-	fin_freq = clk_round_rate(channel->clk, freq);
 	if (fin_freq <= 0) {
 		dev_err(pwmchip_parent(chip),
-			"invalid source clock frequency %llu\n", freq);
+			"invalid source clock frequency %lu\n", fin_freq);
 		return fin_freq ? fin_freq : -EINVAL;
 	}
 
@@ -221,7 +242,8 @@ static int meson_pwm_calc(struct pwm_chip *chip, struct pwm_device *pwm,
 	return 0;
 }
 
-static void meson_pwm_enable(struct pwm_chip *chip, struct pwm_device *pwm)
+static void meson_pwm_enable(struct pwm_chip *chip, struct pwm_device *pwm,
+			     bool force_rate)
 {
 	struct meson_pwm *meson = to_meson_pwm(chip);
 	struct meson_pwm_channel *channel = &meson->channels[pwm->hwpwm];
@@ -232,9 +254,12 @@ static void meson_pwm_enable(struct pwm_chip *chip, struct pwm_device *pwm)
 
 	channel_data = &meson_pwm_per_channel_data[pwm->hwpwm];
 
-	err = clk_set_rate(channel->clk, channel->rate);
-	if (err)
-		dev_err(pwmchip_parent(chip), "setting clock rate failed\n");
+	if (force_rate || !meson_pwm_is_enabled(chip, pwm)) {
+		err = clk_set_rate(channel->clk, channel->rate);
+		if (err)
+			dev_err(pwmchip_parent(chip),
+				"setting clock rate failed\n");
+	}
 
 	spin_lock_irqsave(&meson->lock, flags);
 
@@ -316,7 +341,7 @@ static int meson_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 			channel->lo = 0;
 			channel->constant = true;
 
-			meson_pwm_enable(chip, pwm);
+			meson_pwm_enable(chip, pwm, true);
 		} else {
 			meson_pwm_disable(chip, pwm);
 		}
@@ -325,7 +350,7 @@ static int meson_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 		if (err < 0)
 			return err;
 
-		meson_pwm_enable(chip, pwm);
+		meson_pwm_enable(chip, pwm, false);
 	}
 
 	return 0;

---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20261225-pwm_avoid_changing_clk_rate-70a1ae321061

Best regards,
-- 
Chuan Liu <chuan.liu@amlogic.com>


