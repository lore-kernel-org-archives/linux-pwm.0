Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406673;
	b=u22aijnlFoOurTCgGjosWTzMEfivVV0EzMl5x1JDAUAsq12FH56Wpo5Il97iExBqbzzd
	 +VHITtOEOsdNTTGRwuatZFBUqx9XbUoGasYdJX9G3nJXJXZahXqAk19iKFaURY/JHp2nt
	 0umDH3I8i9B/9BrHRH/h5WWbD+9UuLXTg0n40r/A56disw4IVRKnt7/kHc6lt9N03pkN+
	 3bUlcJvaE0+jEYxC/1Ncl5IFoSOkpQOfLb2g3ckXljQCMjD+yTMM8vrBKBArsRKTPOJ1+
	 soIitCYfS7zbQPpzdxtsjvGLPNMpEXeaXabb7qRSDmzrN1JquzKQv5Dkw9XM8LHtxaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=dOEiB9dspLfvtkPwzN2jYNkg0ffhSSa9tg6gafYOZdg=;
	b=sp49gIhFrfnlSrgZb7xM+7VPji9HYcMamvx003iMwBCeEp71Xlik5DPHuWMHo1+EiihE
	 ZF/R5ZSGWrK+oOoqOpQX9KuHt42LCdJxMKVQ0wP3t8B5Bed4N/0V0vcHzVWXNV1ndnFhG
	 YEHe3Sf8JNJDpUZ5giCFOh+Hpt0Ceb0dcJssyPcRl1pFk2h/3x8tmj0aHV2FQomg5fHWk
	 NZcIkvEODWK4xj30JL752De8z14C/DX9diBmFXROlAmaL73VcaKvK0xUy8/ytlslyLt4Z
	 Ifl/69hIc7yBJ30j6Zgt/HqCBP/ngGdqb3yz5E6iQ2X7E0Gaw2wMTAomTmcrXHzEzhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aG6nGVSx;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08F7606A322
	for <linux-pwm@vger.kernel.org>; Fri,  4 Dec 2026 17:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aG6nGVSx
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso470787f8f.1
        for <linux-pwm@vger.kernel.org>; Fri, 04 Dec 2026 09:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796406671; x=1797011471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dOEiB9dspLfvtkPwzN2jYNkg0ffhSSa9tg6gafYOZdg=;
        b=aG6nGVSx20X9UAWTcw6Eb6x7x5V/FSbJYleYwxUNgJM8KLQr4rwhXqgIKqtNzQnbYV
         6/wIV6UZYyBmqANesQtcsJ6W/FCaRh0hAXWzQb3FzHhbWndeqCeybnTccisK+i/OOhWZ
         mPVR858TRLZS9tyt3zv6IQ5RvkGuJ61bC/LnkwKJvJ5qm1aJr4NdhxZgMKQAz/lVV4Ue
         DKNIpSuMb6bh27JQYltNjxFolkbLwbwJUHd6KCkUHo9Nzj7Bz3fNiLQ+qPt+PesJ5uCW
         bPcnykgsHKzYMMNrBdWVBXtXp5kqqgVG9mcC6d0zGtOgO5mmbEIcgF9L/3ua8jH2rIds
         ZO3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406671; x=1797011471;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOEiB9dspLfvtkPwzN2jYNkg0ffhSSa9tg6gafYOZdg=;
        b=JKx70pQuBwalMq4k/vhaK6BxRfCeosDQVrtI0P+yIr11IVD6Qq9wXkg5CtpVjNc9TT
         K73aCvDIni+a8ofRMgfnzqwUTOGl0xv7++mlGK/evnQU9VkKLSPQ3oRRZa8Nl40qY1kq
         U3y4etEVNYn2OL0FDkZbtmZPkLrD677PAyn4lEuu6CiKvGPkUwYXyxf1jDaiepKaMKsY
         OYIGsiR1fFaLQTrl3SqhrgiG4FjTevdMUcjEb8vC+mFrAT8cT6cc482c12gPUQxSxIhf
         VymYaII709/0ZRGnAmUqD4W1pv15Gpi5LX6OrTQD85+Hpw1BLlrX11nGMwsRc0jRw2qL
         +ecw==
X-Forwarded-Encrypted: i=1; AL+hErFRLZluHDPyfBGZ/POlsKag3C6bLIXwMPp/m5UzHJLdSGgRqVYMdr01HMScTO4Azvg+hoF6o52/rvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkAg0nA09pVyTKs8/REDnHDIB85Un++rUjpcSMB4mFnBt8H7Zb
	ukNgqJllOVfHA/xnQHpe8gtP7AcPqonGe2dgcE8xYIjDSBEv5DvlJNHizJm2I6OBG8g=
X-Gm-Gg: AZFdTZcR16FbzN0CuNqVKkauk3+qpKDS7qFZeB1qFUr/jurTMSMZnzhpBLXsRZKbhaE
	9SOP7xwmAYJP1Rk9onqcdcEiUgKNInIbFTZymrzqwxI3YjHH7GAvBLwJCYYFasxm+yEsHpDhhDv
	LNNObuKQlpSxop2PAg8QjAnhSMnyc2Yr6ShUkRvnp47nScuvbzdAjbR82SZFZvNVJTrvrUfqJzt
	w1R/f+cTMgUGqicJ1EMRqvkVL0SOobZ1DwQWwFgzkQUU4mPnQeyuRvz5c1+jXW2D8m1Va9bnEB2
	6ri1oxcso4H/5CKexzP/NgLXGUA4y3Vtk8n/ifp5bOL1cCxCuba9EyWiaKVNHkh1qR07t7eTStk
	1QNYHf8L/SQRlxvZrLvx4YOSj1ezdFUT6mQ7oEVlLmoa2vfkpR8f14QwICLj0Zms6mBFzGyc1eP
	CKLTeJ3EzQ9+wtVgoUFfbQaHvTkWIBoTtSpn0MhvCPUY7n9VvfJPQRSILGpO754fKqo60VE6JQ6
	FD913I4LdjMsSJHL+0dUYyND/D9fQoUmNMEXrq2J8M3dGm7yd+WmdwE03ZK8I0BoO3VPDn+i145
	YMlie+iwsCeysc5jdGa4MqfzCzafia3aD+hSuDexPbkuqhTNZ9K719rRagTW086Qv8CryPo2UL7
	+oRzjBTZc5H9QuxQoGlRrA4Dh1mLfwqHIy5HZHA==
X-Received: by 2002:a05:6000:144d:b0:4d4:24e9:68de with SMTP id ffacd0b85a97d-4d424e96915mr663925f8f.57.1796406671180;
        Fri, 04 Dec 2026 09:51:11 -0800 (PST)
Received: from localhost (p200300f65f125a0859527fc260e5ded0.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:5952:7fc2:60e5:ded0])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1738cfa05sm6828377f8f.35.2026.12.04.09.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:51:10 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Sean Young <sean@mess.org>,
	linux-pwm@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v1 1/2] pwm: bcm2835: Adapt register naming to BCM2835 manual
Date: Fri,  4 Dec 2026 18:50:58 +0100
Message-ID:  <33eb5c9e51151f3c965e9702e613d859b7ab44f9.1796406346.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4177; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=2XHPyvsucfeW6r+gtzKNWriAWe4vaysSd+3aoNZuocU=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEv2E1G1LRA5EdpLqpeZMbpRcYmHxZhQXLfXFA rO7HBMEM8mJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxL9hAAKCRCPgPtYfRL+ TjeDB/9aOOiTHXT/rinr3uldvruHICjbuaBQyMn0cLCjPkIZ9CAUm43deKUfvy1ZvC1lvJDASGM 325z1cQTi+PqXSxusfzNUIedbUVnCLZDtjdD0UHuzNxhkvByB+Nr3ylev7JHkTgFcmaUrVkErfp zAqa07ZrnEKbV4qAxXGL1iSBarlo7XFZrzJ1DXUHFRSHblHs8bP+rbyyXranDOH0kUS6T06Wybq FcD+wzYLEZG9hfvCacuvLM47JTqMT5A1d8lfzeVdsYhpg5vNi46HsSba+LlE2AoxZLBNNmbSD3T /Xl2PBl2LIHyjzdcoh8to07QDgBu67FLN1cGRyoXnrlUFfWe
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Use a common prefix "BCM2835_PWM_REG_" for the registers and the full
register name for the fields of the respective registers. Note that the
registers are numbered starting at 1, so there is some explicit +1 and
-1 involved that cancels out however.

Also add some description for the registers and a link to the manual.

There is no change in behaviour intended apart from a minor optimisation
where BCM2835_PWM_REG_CTL_PWEN(n) and BCM2835_PWM_REG_CTL_POLA(n) are
not cleared again after the whole channel's control byte was already
cleared a few lines above.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/pwm/pwm-bcm2835.c | 56 +++++++++++++++++++++++----------------
 1 file changed, 33 insertions(+), 23 deletions(-)

diff --git a/drivers/pwm/pwm-bcm2835.c b/drivers/pwm/pwm-bcm2835.c
index a4fbf9cfc6f7..2d1b7cf3e16b 100644
--- a/drivers/pwm/pwm-bcm2835.c
+++ b/drivers/pwm/pwm-bcm2835.c
@@ -1,8 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
  * Copyright 2014 Bart Tanghe <bart.tanghe@thomasmore.be>
+ *
+ * The hardware is (a bit sparsely) described in the document
+ * "BCM2835 ARM Peripherals". Currently it's available at
+ * https://pip.raspberrypi.com/documents/RP-008249-DS
  */
 
+#include <linux/bits.h>
 #include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/io.h>
@@ -11,17 +16,26 @@
 #include <linux/platform_device.h>
 #include <linux/pwm.h>
 
-#define PWM_CONTROL		0x000
-#define PWM_CONTROL_SHIFT(x)	((x) * 8)
-#define PWM_CONTROL_MASK	0xff
-#define PWM_MODE		0x80		/* set timer in PWM mode */
-#define PWM_ENABLE		(1 << 0)
-#define PWM_POLARITY		(1 << 4)
+/*
+ * CTL Register has 32 bits, each byte holds bits for one channel
+ */
+#define BCM2835_PWM_REG_CTL	0x000
+#define BCM2835_PWM_REG_CTL_MASK(n)	GENMASK(((n) - 1) * 8 + 7, ((n) - 1) * 8)
+#define BCM2835_PWM_REG_CTL_PWEN(n)	BIT(((n) - 1) * 8)
+#define BCM2835_PWM_REG_CTL_POLA(n)	BIT(((n) - 1) * 8 + 4)
+#define BCM2835_PWM_REG_CTL_MSEN(n)	BIT(((n) - 1) * 8 + 7)
 
-#define PERIOD(x)		(((x) * 0x10) + 0x10)
-#define DUTY(x)			(((x) * 0x10) + 0x14)
+/*
+ * RNG Register has 32 bits and holds the period length in clk ticks
+ */
+#define BCM2835_PWM_REG_RNG(n)	(0x010 + 0x10 * ((n) - 1))
+#define BCM2835_PWM_REG_RNG_MIN		0x2
+
+/*
+ * DAT Register has 32 bits and holds the duty length in clk ticks
+ */
+#define BCM2835_PWM_REG_DAT(n)	(0x014 + 0x10 * ((n) - 1))
 
-#define PERIOD_MIN		0x2
 
 struct bcm2835_pwm {
 	void __iomem *base;
@@ -67,33 +81,29 @@ static int bcm2835_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	period_cycles = DIV_ROUND_CLOSEST_ULL(state->period * pc->rate, NSEC_PER_SEC);
 
 	/* don't accept a period that is too small */
-	if (period_cycles < PERIOD_MIN)
+	if (period_cycles < BCM2835_PWM_REG_RNG_MIN)
 		return -EINVAL;
 
-	writel(period_cycles, pc->base + PERIOD(pwm->hwpwm));
+	writel(period_cycles, pc->base + BCM2835_PWM_REG_RNG(pwm->hwpwm + 1));
 
 	/* set duty cycle */
 	val = DIV_ROUND_CLOSEST_ULL(state->duty_cycle * pc->rate, NSEC_PER_SEC);
-	writel(val, pc->base + DUTY(pwm->hwpwm));
+	writel(val, pc->base + BCM2835_PWM_REG_DAT(pwm->hwpwm + 1));
 
 	/* set polarity */
-	val = readl(pc->base + PWM_CONTROL);
+	val = readl(pc->base + BCM2835_PWM_REG_CTL);
 
-	val &= ~(PWM_CONTROL_MASK << PWM_CONTROL_SHIFT(pwm->hwpwm));
-	val |= PWM_MODE << PWM_CONTROL_SHIFT(pwm->hwpwm);
+	val &= ~BCM2835_PWM_REG_CTL_MASK(pwm->hwpwm + 1);
+	val |= BCM2835_PWM_REG_CTL_MSEN(pwm->hwpwm + 1);
 
-	if (state->polarity == PWM_POLARITY_NORMAL)
-		val &= ~(PWM_POLARITY << PWM_CONTROL_SHIFT(pwm->hwpwm));
-	else
-		val |= PWM_POLARITY << PWM_CONTROL_SHIFT(pwm->hwpwm);
+	if (state->polarity != PWM_POLARITY_NORMAL)
+		val |= BCM2835_PWM_REG_CTL_POLA(pwm->hwpwm + 1);
 
 	/* enable/disable */
 	if (state->enabled)
-		val |= PWM_ENABLE << PWM_CONTROL_SHIFT(pwm->hwpwm);
-	else
-		val &= ~(PWM_ENABLE << PWM_CONTROL_SHIFT(pwm->hwpwm));
+		val |= BCM2835_PWM_REG_CTL_PWEN(pwm->hwpwm + 1);
 
-	writel(val, pc->base + PWM_CONTROL);
+	writel(val, pc->base + BCM2835_PWM_REG_CTL);
 
 	return 0;
 }
-- 
2.47.3

