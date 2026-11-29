Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980800;
	b=gDfLScB1Yoz7/beO2WtpK83QRmBzyT224Zt3QfAL3oUXIvA6J8PHXgXAKfIMLlEEocSc
	 JsXG9+s9dJsic4qZUxGorJof1dqZm4oxIO4Lx9T9SN0zopY6nUaEFvq05hY6ePjMtlT8y
	 sfjqnCn4r8tmIuT2DC47MyUZhWEHjGzmPLyR2oFD1xwpMMK89ry1bIs1nDuUB8lCKpXCx
	 68ekjbc4joFrxoFWcIYw3EsiWuE7nkixTYZzZJyCwM90k5tHRNAalnezMIu48Tm0X+ZsE
	 cafRmmj9m0JQxIZ1O/xG4E75RtFuLNkUCQDa4iPCSJELZbycLGb61u2imtY3Vz2HaTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=IMBQY4CMtmpkMRCxZMSNwMgBPgP1JsaoquYIgK7GGJ8=;
	b=Gh0f4KIkK8eUvDhM8lfJuqEJlsf1bqVSSDqVfU1jSZRyMSAqjTUSMaUGornQ2qnvl0dk
	 hF1h9LsBu+jIMSVp6d2/pD+07EN6Xk61QMaQqQsmwVHzn8tdkxGs3MHLi9XiDENuSPYue
	 Q1qjQUQQereSJoU5mslbjHGlxLE5plaN4FBLFd/hNdPBHFxz0YMQrOpNBWErQXqlYhr98
	 Dk+8gNhts9JSAPK1VCS0cGZm9mcdVhT1lgdSt/17C6vtBa8ITrnySsJqpMO6ZCsNlC3xs
	 x2WvpqJdpvPx6fOPSEy2wJb+SoUEyp/V4V9FKpRmwzzXiq9lBd8YcGovX3Ri93j/9rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6aOl7AJ;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC9D606A31C
	for <linux-pwm@vger.kernel.org>; Sun, 29 Nov 2026 19:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC9D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6aOl7AJ
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c31cdbeec9so3860333e87.2
        for <linux-pwm@vger.kernel.org>; Sun, 29 Nov 2026 11:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980798; x=1796585598; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMBQY4CMtmpkMRCxZMSNwMgBPgP1JsaoquYIgK7GGJ8=;
        b=u6aOl7AJrtBnluAIhGgcHWskKZ8yEoX679htZcWHD7ObtY30QE6CmRaOqFnLqqwz5C
         +p/Bc6dlxgODgqMbda8fRZPxz/1UpLnHJVucw8QH+rZZ9z41PRCVyGYdQy6/lehUinhr
         KEt5yP/7BGsWoqBegT+xKaEEPjCebxetKyyZvfR3V73LyiAjpsmOV1jd8nhI3XVIYPAP
         AcN3IiIPV1cyM8YKcgLTztJsMz6Kpre9HSG54A4AFgUk02wuTwF9fXNXX3tjIKN8VmAw
         T4RsbPm8uIutqt4us/ZX1IR5VI+4TRS954G+7a1z3mQPi6Fw4j6ECu88aR+Kv8mD31dI
         mL0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980798; x=1796585598;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMBQY4CMtmpkMRCxZMSNwMgBPgP1JsaoquYIgK7GGJ8=;
        b=M5QpitDNH3rssN25HDY+6L/cPa5HUSFdmbzcvcug8Liu6cRV72mEdfJkE50B/aevZS
         CF6KfIZnu6G6mgtr3gWtLpGJNF4b5hkmDBXOkwjq6i8WE+7BB7JvtZ67Aj3ADC8+W8dI
         waKHg4ZPUpJVshIXCPuonspamBLQ6WJVB5lTk629deT7VX0EwTm2HCsJs2b+Nw3ZeuNz
         iZNr6Bbiqm7hfzBlbO7QNvikp7oNYsNtHd+0h3BdGCB0Ba4qBEkQ/S9c82qL0puNyg2Y
         STmz1ssnhfZTqhRjXLnE7PE+rCU30sD+LFusPIRadDzozpOaRZamfBSdSUwo7qQWoBNM
         JHug==
X-Gm-Message-State: APuU4Z9K5VOO+XZ9beHHF+1feOu/doYBr4+kmPzYvKhjeubXjFHtTvGr
	+fMtkzKcQYWSZr+SEj1Sue2ED1LDxbKQNflQwpda14JJUIJXxf9ImtajEz5Rw22n
X-Gm-Gg: AZFdTZfqgLIleiuEl8SJo0X8conHVKy0SSJ/JIr1ipJo0qdlcMRFU5u+JUg7CW/5cPl
	fmmn7ljg2Q8n1ZIT4oCwR3Dlc0bZcJYQ6DaOW5KTxFgdSfpWG+PwUTTHAsXRFpFuXUIlg7cz7np
	2befccAMe8PT3cqcUh40+FK6f0dZVA6XZ4fT9zsLzum1vQE0Nqth4MguZ+n0eSdyWMGaS1fGRKf
	6lrhYpQaRVPknkqu71pc6oItmq5naPM9oIcCu2gRDfKaF4GlPfkeJLqmXtN4ViA9ow68j+x1R+R
	QqfrbfnkQDJgiwe1ycd6gt7oxE6xl2zukrHbiVssifCFFvO8oRp4Io6KgiqbcO9rvIQwX7LghJg
	hJHqZOmY7zP+6GeJobmT8WahDUNr6epp1LHp1Pxj5CYLZHjbkE4PSviGvCtQOtl0UwkNob8b8bl
	R6u3imceoHx15mueqBntd0hiUt+wwgPH/5XjT9OB/fspo62fTU4yEpE/RiVjvwtkYwjUQegDjUX
	O7A1/8OSTr77uOCUdvqSRBnGH+Q12HcKJozxBK+xvU2aH6k+bHo/sK2SOWfseehz8QocdUYoBMz
	7wwHPd16WEhJsSsKfTPwGJDX1YDf8A==
X-Received: by 2002:a05:6512:3f03:b0:5bf:b8f1:816c with SMTP id 2adb3069b0e04-5c1bc7bd19amr9193162e87.19.1795980798380;
        Sun, 29 Nov 2026 11:33:18 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:33:17 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-pwm@vger.kernel.org
Subject: 
 [PATCH] pwm: tiecap: Handle runtime resume errors before register access
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033893.2.5216737719766013303.pattern-ext-092.13@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

A disabled eCAP PWM can runtime-suspend after configuration drops its
temporary PM reference. On AM625 BeaglePlay, the TI SCI power domain can
fail to power back on when the driver enables the PWM. The enable helper
ignores the resume error and attempts to access ECCTL2. If these accesses
complete, the PWM core caches the requested enabled state despite the
failed resume.

Validate the period for enabled requests before touching hardware.
Acquire a runtime PM reference in ecap_pwm_apply() before the first
register access when starting from a disabled state. Propagate a resume
error with the usage count unchanged. Reuse the running reference across
polarity changes and release the reference after the last register access
if the PWM ends up disabled.

Verification
covered static call-path review, git diff --check, checkpatch, and ARM64
driver object builds with CONFIG_PM=y and CONFIG_PM=n. Runtime and
hardware reproduction was not performed.

Fixes: 8e0cb05b3b75 ("pwm: pwm-tiecap: PWM driver support for ECAP APWM")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/pwm/pwm-tiecap.c | 71 ++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 43 deletions(-)

diff --git a/drivers/pwm/pwm-tiecap.c b/drivers/pwm/pwm-tiecap.c
index 3751737ead43d..9e215d743290e 100644
--- a/drivers/pwm/pwm-tiecap.c
+++ b/drivers/pwm/pwm-tiecap.c
@@ -50,8 +50,8 @@ static inline struct ecap_pwm_chip *to_ecap_pwm_chip(struct pwm_chip *chip)
  * period_ns = 10^9 * period_cycles / PWM_CLK_RATE
  * duty_ns   = 10^9 * duty_cycles / PWM_CLK_RATE
  */
-static int ecap_pwm_config(struct pwm_chip *chip, struct pwm_device *pwm,
-			   int duty_ns, int period_ns, int enabled)
+static void ecap_pwm_config(struct pwm_chip *chip, struct pwm_device *pwm,
+			    int duty_ns, int period_ns, bool enabled)
 {
 	struct ecap_pwm_chip *pc = to_ecap_pwm_chip(chip);
 	u32 period_cycles, duty_cycles;
@@ -73,8 +73,6 @@ static int ecap_pwm_config(struct pwm_chip *chip, struct pwm_device *pwm,
 		duty_cycles = (u32)c;
 	}
 
-	pm_runtime_get_sync(pwmchip_parent(chip));
-
 	value = readw(pc->mmio_base + ECCTL2);
 
 	/* Configure APWM mode & disable sync option */
@@ -102,20 +100,14 @@ static int ecap_pwm_config(struct pwm_chip *chip, struct pwm_device *pwm,
 		value &= ~ECCTL2_APWM_MODE;
 		writew(value, pc->mmio_base + ECCTL2);
 	}
-
-	pm_runtime_put_sync(pwmchip_parent(chip));
-
-	return 0;
 }
 
-static int ecap_pwm_set_polarity(struct pwm_chip *chip, struct pwm_device *pwm,
-				 enum pwm_polarity polarity)
+static void ecap_pwm_set_polarity(struct pwm_chip *chip, struct pwm_device *pwm,
+				  enum pwm_polarity polarity)
 {
 	struct ecap_pwm_chip *pc = to_ecap_pwm_chip(chip);
 	u16 value;
 
-	pm_runtime_get_sync(pwmchip_parent(chip));
-
 	value = readw(pc->mmio_base + ECCTL2);
 
 	if (polarity == PWM_POLARITY_INVERSED)
@@ -126,20 +118,13 @@ static int ecap_pwm_set_polarity(struct pwm_chip *chip, struct pwm_device *pwm,
 		value &= ~ECCTL2_APWM_POL_LOW;
 
 	writew(value, pc->mmio_base + ECCTL2);
-
-	pm_runtime_put_sync(pwmchip_parent(chip));
-
-	return 0;
 }
 
-static int ecap_pwm_enable(struct pwm_chip *chip, struct pwm_device *pwm)
+static void ecap_pwm_enable(struct pwm_chip *chip, struct pwm_device *pwm)
 {
 	struct ecap_pwm_chip *pc = to_ecap_pwm_chip(chip);
 	u16 value;
 
-	/* Leave clock enabled on enabling PWM */
-	pm_runtime_get_sync(pwmchip_parent(chip));
-
 	/*
 	 * Enable 'Free run Time stamp counter mode' to start counter
 	 * and  'APWM mode' to enable APWM output
@@ -147,8 +132,6 @@ static int ecap_pwm_enable(struct pwm_chip *chip, struct pwm_device *pwm)
 	value = readw(pc->mmio_base + ECCTL2);
 	value |= ECCTL2_TSCTR_FREERUN | ECCTL2_APWM_MODE;
 	writew(value, pc->mmio_base + ECCTL2);
-
-	return 0;
 }
 
 static void ecap_pwm_disable(struct pwm_chip *chip, struct pwm_device *pwm)
@@ -163,46 +146,48 @@ static void ecap_pwm_disable(struct pwm_chip *chip, struct pwm_device *pwm)
 	value = readw(pc->mmio_base + ECCTL2);
 	value &= ~(ECCTL2_TSCTR_FREERUN | ECCTL2_APWM_MODE);
 	writew(value, pc->mmio_base + ECCTL2);
-
-	/* Disable clock on PWM disable */
-	pm_runtime_put_sync(pwmchip_parent(chip));
 }
 
 static int ecap_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 			  const struct pwm_state *state)
 {
+	struct device *dev = pwmchip_parent(chip);
+	bool enabled = pwm->state.enabled;
+	bool polarity_changed = state->polarity != pwm->state.polarity;
 	int err;
-	int enabled = pwm->state.enabled;
 
-	if (state->polarity != pwm->state.polarity) {
+	if (state->enabled && state->period > NSEC_PER_SEC)
+		return -ERANGE;
+
+	if (!enabled) {
+		if (!state->enabled && !polarity_changed)
+			return 0;
+
+		err = pm_runtime_resume_and_get(dev);
+		if (err)
+			return err;
+	}
 
+	if (polarity_changed) {
 		if (enabled) {
 			ecap_pwm_disable(chip, pwm);
 			enabled = false;
 		}
 
-		err = ecap_pwm_set_polarity(chip, pwm, state->polarity);
-		if (err)
-			return err;
+		ecap_pwm_set_polarity(chip, pwm, state->polarity);
 	}
 
-	if (!state->enabled) {
+	if (state->enabled) {
+		ecap_pwm_config(chip, pwm, state->duty_cycle, state->period,
+				enabled);
+		if (!enabled)
+			ecap_pwm_enable(chip, pwm);
+	} else {
 		if (enabled)
 			ecap_pwm_disable(chip, pwm);
-		return 0;
+		pm_runtime_put_sync(dev);
 	}
 
-	if (state->period > NSEC_PER_SEC)
-		return -ERANGE;
-
-	err = ecap_pwm_config(chip, pwm, state->duty_cycle,
-			      state->period, enabled);
-	if (err)
-		return err;
-
-	if (!enabled)
-		return ecap_pwm_enable(chip, pwm);
-
 	return 0;
 }
 
-- 
2.34.1
