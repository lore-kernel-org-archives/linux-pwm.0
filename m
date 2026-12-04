Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406676;
	b=XaTxL0s+9CRiwFIPd8vOnRuK01jT+IPQ9zDixOfF15bmIgAj2PrN6MmlTmHsutza9yJx
	 bQUgWN15ijgWj1mHPHStDeNLAVgNa01VwXK528JyPGvlQWwACShPRf3jsihFAsp5WO8dJ
	 cwOkUUMlWAoATGG1R736XjKrlKxP4Hmeosgx1dyrcD/KBXMqOIqrYyuCOCFrLWTUr8gzD
	 WEP4wpv9i51UWXzFrOfvUEZMX89jG0wiKGkTD7XT4v3KOOkIm6ioUknwm8JNDCOIDFpPy
	 9e3QA/bJ/laj7vdcONF3frIhDjB8hqe6TmR5lZ1KGNmK6dpj+0bknhC1h5AXOjNMIQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=OdCjBlKnEjQDRxc9nC8EDnVz9cOAbegzt986MbInMFs=;
	b=2qC0q8JO6p3AF3k0PzkcqeTCCpK/vK6Uu28Pv1QVZBgGB1x3sPOSxvmRQoENjTDd9vY8
	 y7gk3DfLVEFDM3xoEcKo6G+IOMInywKxx6JcOju84DGAs7JDpDN1m6KFMNht5Xzd18ybR
	 CMv9K7KmiyopSROEDkd0IyzyiTofwZRKr0mdCV6TFA4BHhVrrDNIIMaSfdalGICEXhTka
	 4WSz3t+26vDcGEP22FgEtPMAzkuhiCqxYxJhHqotDzRpaGCinOljt8Z7EvpMr2gUlEgs1
	 c4yOTwNCJEXktEX6FDnxykUihFAMnaDreHcySi0kEGjrmA71vhzY1t8XRjI2QMxs8cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HUSOzCqL;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605DD606A322
	for <linux-pwm@vger.kernel.org>; Fri,  4 Dec 2026 17:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HUSOzCqL
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so10489595e9.1
        for <linux-pwm@vger.kernel.org>; Fri, 04 Dec 2026 09:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796406675; x=1797011475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OdCjBlKnEjQDRxc9nC8EDnVz9cOAbegzt986MbInMFs=;
        b=HUSOzCqL1+xZ2/xABrN+6BBqe5Y0fJOYmcT6DC+jjzd/rJXu6PTbQE//rLKmev8Ug5
         XmL/Lip7ptVR5BuJfqf9zr4ukPrGHLksSExKcKA8T7En0SHY+YGEJ30h4ojqyGocJQHL
         hdWEb/bCMIz55Jkx/X3ZVT3deimEUV564sPI3xng3xrDvUp7mgMmDjxXyEdSV1i6KnVv
         kOFZnAbq9mICT214kwMdolY0lSJBusaUxZo6dgonnZkJfIYCpRW/cfDO00eFf16TD4f+
         B8XSlezWFqRONMPLtrYtN98oiYKouUwz2s+w+ZmsImGeC4wXq9aMT4G3ghUldR1rZlnZ
         5C1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406675; x=1797011475;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OdCjBlKnEjQDRxc9nC8EDnVz9cOAbegzt986MbInMFs=;
        b=O2rSZMeGAF1SYDXqSS+PZJSKDtNAPp9lQwRHmfDbUeIilQnXqmBDeVLZ9QkHLEwvE3
         tj0ZuJ1vezKvz4q0YdcZMkGL+QrfPwQC7gTxnVbuSfWkSwmPLz39mGrSpbE2oVXrDkXh
         QF/gACSyvodp1jZfD10zsYIZI6nRbQEYLzZNaU9/O2yRIN/KFsdgE+FD+U88jdXdKtFu
         B67ULY8sJJLGOBX6MfwmFDMXkjLuJuokxuHNJeLG/81QseCrrFPiPrm3GcZiVgfZGPpz
         oIxwD8h/Cp/aDbWnu+z/I9l9NPNsvwWgAM0oj4wvCBLHrQZfuT+qke8Ycoua8OmvnJo7
         m0NA==
X-Forwarded-Encrypted: i=1; AL+hErEa2XQ/m8mEl3sit7P5TfgAGAh8d2cg0TV6lmqvkCXT6MqK2A0xUeUIfKDBgiBv1uxQCEMGSla36dk=@vger.kernel.org
X-Gm-Message-State: APuU4Z88OKiFseFx3XsVh3ARJ+/6ntfvPM0sf9qo1Eua/6h/x1shIMcw
	1TWKUd0pCzwx63EjDwTXivgz0nTKqhum6856DuQcWlIyJ4yNnwnirWB1ZNueD57Z5/4=
X-Gm-Gg: AZFdTZcUIIBMXUgfkwceGv6ivgSyXrC+A25Krrfig8+C7wRxwk4uIwj32Bd0cLjU1F/
	PQ9WAJiU8G9jM6LzNmxq6Gt0TDkBcLVLbYR4ClJvyC0RcOpGEfmnPfcc8Fs0K/wdzoN7Bva5b11
	Kp0otwqDTTyFORWOaYsaz+Wo8yyn8cU9dvpx43n4btODjttT9JEKHKSTV/hXX1ik8hxCVz8Pz1K
	4zRnt2RsztPUgW6lo77ydgnd53AgBGcfAVP/wctRB4/lHPlFPxN1SpCGxluz7jG6TNAc78DuyHP
	Bf0B7zqkLBViwfYdpdKyK0tk+FbH4I3vdOhGWiQ7bYpyh3jXoFz+qMOMxhVlsPsoZ3VpwVLVQ/j
	d+mQeCYt3lwUQFAerrSQ+9XD47tQp2jshdFRLhek3zFRvFKNZMkaWouU707w75JX+108jorTfAz
	Q2IO2ksk/k5RYpXkTV3ySmpdGDzTOkscbJQ0f74ablyKjqHYDIew3VQer3/GXJfhs7hczKyweQY
	uhAaNX+1EA4qT3Z4sSkRCbt3xISxMRA3o2+HLtoSd6d65Ib8QqDEWp0EeMkgB+nJ81sVZHAQ/l+
	FhZ4DFrzkD9TQUSnbY4qtHD5ipopH4dd+kubSLVTWJCdDiU5sASEIx0xaI4ypUFFF+SrA4/HvIH
	bsp0x58pKwSgakegy
X-Received: by 2002:a05:600c:1384:b0:4bb:ddc1:b729 with SMTP id 5b1f17b1804b1-4bbeb8cfb40mr59132125e9.16.1796406674804;
        Fri, 04 Dec 2026 09:51:14 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe00792c9sm179589695e9.3.2026.12.04.09.51.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:51:13 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Sean Young <sean@mess.org>,
	linux-pwm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v1 2/2] pwm: bcm2835: Convert to waveform
Date: Fri,  4 Dec 2026 18:50:59 +0100
Message-ID:  <f8e270ca208eb356b2a1143016c6bb6e90fe1068.1796406346.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796406346.git.u.kleine-koenig@baylibre.com>
References: <cover.1796406346.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=10373; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=YeGMVVvSJgLOSu9LkiM3K39Vtjt8C57gTXvtJYdB4PM=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEv2GypP125ikBJE4qTYAx/vkTOmOX9fP/m3dr sptFwyZuUWJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxL9hgAKCRCPgPtYfRL+ TpfQB/9NKhI8IoxQdC2cNPzmxqOsCYlteE7rhchUuuH5z4apBTKiLOToh+0BY43dCP5wr6ewKUR SQEK38NyF5hF0SMFJpoQyVdsadOyb7OEzDXdE4YHuMVEnMJsyjd8H1UYxciitVMa0pWsRJcHGir htwW421ZZLeY3qINXdT5joN/q9/iBO9hLZTKqB63joIIFYpewMSxLjnHlQlr3px+65HFbfFYXzW 5iiIDbLwJcs3a/3Urg36e4f4rnPQx4Ngx13T7yZCoH3akJH6HTldrjEJnPSdxGBfU2iNhKUbqhT uXVBKhzlPqbXgsVx+NHlHffpwhPGpSQgmVimc2KyaQ1bbcwm
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Some notable points:

 - On disable the polarity bit is cleared so the output is flat low.
   This differs from before where with the legacy pwm_state a disabled
   hardware kept the inversion bit with
   .polarity = PWM_POLARITY_INVERSED. That is ok though as a consumer
   that depends on the output level must not disable the PWM and a
   disabled waveform representation doesn't have a polarity.

 - With the calculation of .max_period_ns at probe time the conversion
   in the tohw callback doesn't need to rely on rate ≤ NSEC_PER_SEC
   which is the usual way other drivers ensure no overflow. The
   calculation also works for higher rates (which is a theoretical
   exercise though as it doesn't happen.) The remaining limitation to
   rate ≤ U32_MAX could be easily lifted by using a division function
   supporting a bigger divisor in the calculation of .max_period_ns.

 - The rounding of period and duty_cycle changed from round-nearest to
   round-down which matches the API contract for waveform callbacks.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/pwm/pwm-bcm2835.c | 206 +++++++++++++++++++++++++++++---------
 1 file changed, 161 insertions(+), 45 deletions(-)

diff --git a/drivers/pwm/pwm-bcm2835.c b/drivers/pwm/pwm-bcm2835.c
index 2d1b7cf3e16b..db92d9f0554d 100644
--- a/drivers/pwm/pwm-bcm2835.c
+++ b/drivers/pwm/pwm-bcm2835.c
@@ -41,75 +41,167 @@ struct bcm2835_pwm {
 	void __iomem *base;
 	struct clk *clk;
 	unsigned long rate;
+	u64 max_period_ns;
 };
 
-static inline struct bcm2835_pwm *to_bcm2835_pwm(struct pwm_chip *chip)
+static inline struct bcm2835_pwm *bcm2835_pwm_from_chip(struct pwm_chip *chip)
 {
 	return pwmchip_get_drvdata(chip);
 }
 
-static int bcm2835_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
-			     const struct pwm_state *state)
+struct bcm2835_pwm_waveform {
+	u32 ctl;
+	u32 rng;
+	u32 dat;
+};
+
+static int bcm2835_pwm_round_waveform_tohw(struct pwm_chip *chip,
+					   struct pwm_device *pwm,
+					   const struct pwm_waveform *wf,
+					   void *_wfhw)
 {
+	struct bcm2835_pwm *pc = bcm2835_pwm_from_chip(chip);
+	struct bcm2835_pwm_waveform *wfhw = _wfhw;
+	int ret = 0;
+	u32 duty_ticks, offset_ticks;
 
-	struct bcm2835_pwm *pc = to_bcm2835_pwm(chip);
-	unsigned long long period_cycles;
-	u64 max_period;
+	if (wf->period_length_ns == 0) {
+		*wfhw = (struct bcm2835_pwm_waveform){
+			.ctl = 0,
+		};
 
-	u32 val;
+		return 0;
+	}
+
+	if (wf->period_length_ns >= pc->max_period_ns) {
+		wfhw->rng = U32_MAX;
+	} else {
+		/*
+		 * pc->max_period_ns is chosen such that the calculated .rng is
+		 * at most U32_MAX - 1 and so this doesn't overflow.
+		 */
+		wfhw->rng = mul_u64_u64_div_u64(wf->period_length_ns, pc->rate, NSEC_PER_SEC);
+		if (wfhw->rng < BCM2835_PWM_REG_RNG_MIN) {
+			wfhw->rng = BCM2835_PWM_REG_RNG_MIN;
+			ret = 1;
+		}
+	}
+
+	if (wf->duty_length_ns >= pc->max_period_ns)
+		duty_ticks = U32_MAX;
+	else
+		duty_ticks = mul_u64_u64_div_u64(wf->duty_length_ns, pc->rate, NSEC_PER_SEC);
+
+	if (wf->duty_offset_ns >= pc->max_period_ns)
+		offset_ticks = U32_MAX;
+	else
+		offset_ticks = mul_u64_u64_div_u64(wf->duty_offset_ns, pc->rate, NSEC_PER_SEC);
+
+	wfhw->ctl = BCM2835_PWM_REG_CTL_PWEN(pwm->hwpwm + 1) |
+		BCM2835_PWM_REG_CTL_MSEN(pwm->hwpwm + 1);
 
 	/*
-	 * period_cycles must be a 32 bit value, so period * rate / NSEC_PER_SEC
-	 * must be <= U32_MAX. As U32_MAX * NSEC_PER_SEC < U64_MAX the
-	 * multiplication period * rate doesn't overflow.
-	 * To calculate the maximal possible period that guarantees the
-	 * above inequality:
-	 *
-	 *     round(period * rate / NSEC_PER_SEC) <= U32_MAX
-	 * <=> period * rate / NSEC_PER_SEC < U32_MAX + 0.5
-	 * <=> period * rate < (U32_MAX + 0.5) * NSEC_PER_SEC
-	 * <=> period < ((U32_MAX + 0.5) * NSEC_PER_SEC) / rate
-	 * <=> period < ((U32_MAX * NSEC_PER_SEC + NSEC_PER_SEC/2) / rate
-	 * <=> period <= ceil((U32_MAX * NSEC_PER_SEC + NSEC_PER_SEC/2) / rate) - 1
+	 * With wf->duty_length_ns ≤ wf->period_length_ns we have
+	 * duty_ticks ≤ wfhw->rng and so there is no underflow in the last
+	 * comparison.
 	 */
-	max_period = DIV_ROUND_UP_ULL((u64)U32_MAX * NSEC_PER_SEC + NSEC_PER_SEC / 2, pc->rate) - 1;
+	if (duty_ticks && offset_ticks && offset_ticks >= wfhw->rng - duty_ticks) {
+		wfhw->ctl |= BCM2835_PWM_REG_CTL_POLA(pwm->hwpwm + 1);
+		wfhw->dat = wfhw->rng - duty_ticks;
+	} else {
+		wfhw->dat = duty_ticks;
+	}
 
-	if (state->period > max_period)
-		return -EINVAL;
+	dev_dbg(&chip->dev, "pwm#%u: %lld/%lld [+%lld] @%lu -> CTL: %08x, RNG: %08x, DAT: %08x\n",
+		pwm->hwpwm, wf->duty_length_ns, wf->period_length_ns, wf->duty_offset_ns, pc->rate,
+		wfhw->ctl, wfhw->rng, wfhw->dat);
 
-	/* set period */
-	period_cycles = DIV_ROUND_CLOSEST_ULL(state->period * pc->rate, NSEC_PER_SEC);
+	return ret;
+}
 
-	/* don't accept a period that is too small */
-	if (period_cycles < BCM2835_PWM_REG_RNG_MIN)
-		return -EINVAL;
+static int bcm2835_pwm_round_waveform_fromhw(struct pwm_chip *chip,
+					     struct pwm_device *pwm,
+					     const void *_wfhw,
+					     struct pwm_waveform *wf)
+{
+	struct bcm2835_pwm *pc = bcm2835_pwm_from_chip(chip);
+	const struct bcm2835_pwm_waveform *wfhw = _wfhw;
 
-	writel(period_cycles, pc->base + BCM2835_PWM_REG_RNG(pwm->hwpwm + 1));
+	if (wfhw->ctl & BCM2835_PWM_REG_CTL_PWEN(pwm->hwpwm + 1)) {
+		/* clamp DAT to RNG to prevent over- and underflows */
+		u32 dat = min(wfhw->dat, wfhw->rng);
+		u64 dat_ns;
 
-	/* set duty cycle */
-	val = DIV_ROUND_CLOSEST_ULL(state->duty_cycle * pc->rate, NSEC_PER_SEC);
-	writel(val, pc->base + BCM2835_PWM_REG_DAT(pwm->hwpwm + 1));
+		wf->period_length_ns = mul_u64_u64_div_u64_roundup(wfhw->rng, NSEC_PER_SEC,
+								   pc->rate);
 
-	/* set polarity */
-	val = readl(pc->base + BCM2835_PWM_REG_CTL);
+		dat_ns = mul_u64_u64_div_u64_roundup(dat, NSEC_PER_SEC, pc->rate);
 
-	val &= ~BCM2835_PWM_REG_CTL_MASK(pwm->hwpwm + 1);
-	val |= BCM2835_PWM_REG_CTL_MSEN(pwm->hwpwm + 1);
+		if (wfhw->ctl & BCM2835_PWM_REG_CTL_POLA(pwm->hwpwm + 1)) {
+			wf->duty_length_ns = mul_u64_u64_div_u64_roundup(wfhw->rng - dat,
+									 NSEC_PER_SEC, pc->rate);
+			wf->duty_offset_ns = dat_ns;
+		} else {
+			wf->duty_length_ns = dat_ns;
+			wf->duty_offset_ns = 0;
+		}
+	} else {
+		*wf = (struct pwm_waveform){
+			.period_length_ns = 0,
+		};
+	}
 
-	if (state->polarity != PWM_POLARITY_NORMAL)
-		val |= BCM2835_PWM_REG_CTL_POLA(pwm->hwpwm + 1);
+	dev_dbg(&chip->dev, "pwm#%u: CTL: %08x, RNG: %08x, DAT: %08x @%lu -> %lld/%lld [+%lld]\n",
+		pwm->hwpwm, wfhw->ctl, wfhw->rng, wfhw->dat, pc->rate,
+		wf->duty_length_ns, wf->period_length_ns, wf->duty_offset_ns);
 
-	/* enable/disable */
-	if (state->enabled)
-		val |= BCM2835_PWM_REG_CTL_PWEN(pwm->hwpwm + 1);
+	return 0;
+}
 
-	writel(val, pc->base + BCM2835_PWM_REG_CTL);
+static int bcm2835_pwm_read_waveform(struct pwm_chip *chip,
+				     struct pwm_device *pwm,
+				     void *_wfhw)
+{
+	struct bcm2835_pwm *pc = bcm2835_pwm_from_chip(chip);
+	struct bcm2835_pwm_waveform *wfhw = _wfhw;
+
+	wfhw->rng = readl(pc->base + BCM2835_PWM_REG_RNG(pwm->hwpwm + 1));
+	wfhw->dat = readl(pc->base + BCM2835_PWM_REG_DAT(pwm->hwpwm + 1));
+	wfhw->ctl = readl(pc->base + BCM2835_PWM_REG_CTL);
+
+	return 0;
+}
+
+static int bcm2835_pwm_write_waveform(struct pwm_chip *chip,
+				      struct pwm_device *pwm,
+				      const void *_wfhw)
+{
+	struct bcm2835_pwm *pc = bcm2835_pwm_from_chip(chip);
+	const struct bcm2835_pwm_waveform *wfhw = _wfhw;
+	u32 ctl;
+
+	ctl = readl(pc->base + BCM2835_PWM_REG_CTL);
+	ctl &= ~BCM2835_PWM_REG_CTL_MASK(pwm->hwpwm + 1);
+	ctl |= wfhw->ctl & BCM2835_PWM_REG_CTL_MASK(pwm->hwpwm + 1);
+
+	if (!(ctl & BCM2835_PWM_REG_CTL_PWEN(pwm->hwpwm + 1))) {
+		writel(ctl, pc->base + BCM2835_PWM_REG_CTL);
+		return 0;
+	}
+
+	writel(wfhw->rng, pc->base + BCM2835_PWM_REG_RNG(pwm->hwpwm + 1));
+	writel(wfhw->dat, pc->base + BCM2835_PWM_REG_DAT(pwm->hwpwm + 1));
+	writel(ctl, pc->base + BCM2835_PWM_REG_CTL);
 
 	return 0;
 }
 
 static const struct pwm_ops bcm2835_pwm_ops = {
-	.apply = bcm2835_pwm_apply,
+	.sizeof_wfhw = sizeof(struct bcm2835_pwm_waveform),
+	.round_waveform_tohw = bcm2835_pwm_round_waveform_tohw,
+	.round_waveform_fromhw = bcm2835_pwm_round_waveform_fromhw,
+	.read_waveform = bcm2835_pwm_read_waveform,
+	.write_waveform = bcm2835_pwm_write_waveform,
 };
 
 static int bcm2835_pwm_probe(struct platform_device *pdev)
@@ -122,7 +214,7 @@ static int bcm2835_pwm_probe(struct platform_device *pdev)
 	chip = devm_pwmchip_alloc(dev, 2, sizeof(*pc));
 	if (IS_ERR(chip))
 		return PTR_ERR(chip);
-	pc = to_bcm2835_pwm(chip);
+	pc = bcm2835_pwm_from_chip(chip);
 
 	pc->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(pc->base))
@@ -139,9 +231,33 @@ static int bcm2835_pwm_probe(struct platform_device *pdev)
 				     "fail to get exclusive rate\n");
 
 	pc->rate = clk_get_rate(pc->clk);
-	if (!pc->rate)
+	/* the division below assumes the divisor fits into an u32 */
+	if (!pc->rate || pc->rate > U32_MAX)
 		return dev_err_probe(dev, -EINVAL,
-				     "failed to get clock rate\n");
+				     "Invalid clock rate (%lu)\n", pc->rate);
+
+	/*
+	 * The ticks value is calculated as:
+	 *
+	 *          period_ns * rate
+	 * ticks = ------------------
+	 *            NSEC_PER_SEC
+	 *
+	 * To properly limit the calculations in the tohw callback determine the
+	 * smallest period_ns value that corresponds to at least U32_MAX ticks
+	 * which is the maximal value RNG and DAT can hold:
+	 *
+	 *   ⎣period_ns * rate / NSEC_PER_SEC⎦ ≥ U32_MAX
+	 * ⟺ period_ns * rate / NSEC_PER_SEC ≥ U32_MAX
+	 * ⟺ period_ns ≥ U32_MAX * NSEC_PER_SEC / rate
+	 * ⟺ period_ns ≥ ⎡U32_MAX * NSEC_PER_SEC / rate⎤
+	 *
+	 * So for period_ns < ⎡U32_MAX * NSEC_PER_SEC / rate⎤ the calculation
+	 * yields a value that fits into the 32 bit register (RNG or DAT) and
+	 * otherwise U32_MAX is the correctly rounded result.
+	 */
+	pc->max_period_ns = DIV_ROUND_UP_ULL((u64)U32_MAX * NSEC_PER_SEC,
+					     pc->rate);
 
 	chip->ops = &bcm2835_pwm_ops;
 	chip->atomic = true;
-- 
2.47.3

