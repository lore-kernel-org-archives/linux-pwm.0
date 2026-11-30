Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059344;
	b=1k4sW7qWGuVwt2Jl8yoaaMcUcr2UPzGTDNSpw3FqxCkR9D0khtCAcijogdjhhpgpXZkG
	 WyjSRZaHPistIWrAqPpIHBeGFX0xj7Ne+tWnmuGN8Wz+fpQpVou9wQhF3J09OYZIJ1TT5
	 pmlAgFgpInrJkr6vKXyyqfNE4qvayMbNZe9wj8ye2zBV58zNM6WRXTg7BTseIPG4cxaaU
	 UUIKM9yfpd4xWfFX0mLeJUcNbWOGvZ6UhBD9FpRIVcttb9Cz47rqlegt4o2fZPreDEQ5X
	 LLtQtZsau6YR4IT3xMMsdUnMgyUAZgzNVOk+o7q9u4M25ZDqGC2t4fMKSlrC3wpA9Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059344;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5XRGVocZGhAfYdWnGMiBq7WJplf36CCxLVaghZbLYAo=;
	b=4Uq/bN/df7gorS44CLkgevh+JqifFtUZYa+ZplXtCdWWng0Pop9EnO42lWor/0RbC++S
	 U8QFGmOGA1L2SYC5BDWmVRT1oymmo9tm91pXfL4aWJR4N3sNNXWf9/cuLgvas5xqa2v9J
	 DWWfIk5eOqff4Pj58Zpa8lolOfAeEjQpoCTBEj8HLGtWvBmhy3NbtSedMiSjOAI/l7f2m
	 dpeJw5KiZpCF2WPKJsn6Cb7C/ZhSVuq/qzevlAC5adkgQ3TNaokNdtmAXSfnMErAwonLm
	 vMLvuW6OSr+LNKI2l/sWbcnGaxSz0O3nKmjHY8iLFS6HUlVmFW+T51/A86H3muVPCdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=st51IX6t;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B99E606A687
	for <linux-pwm@vger.kernel.org>; Mon, 30 Nov 2026 17:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B99E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=st51IX6t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796059339; bh=5XRGVocZGhAfYdWnGMiBq7WJplf36CCxLVaghZbLYAo=;
	h=From:To:Cc:Subject:Date;
	b=st51IX6tvQojmW6sUrwok2oYRnpZiPGUqheu9jWgDtEN1QHxayGrDgxv46J+PNQ4S
	 Iv59T00siQB8l8hEf2XEywuxPwfi1ZUAF1l57rtNKffD+rDe6sdjUH4yCFOcAlbrao
	 6O+r9zGaCF2bGUw7ZJ3trmbrntz5xF62JO0hlt8s=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 5918D418; Tue, 01 Dec 2026 01:22:17 +0800
X-QQ-mid: xmsmtpt1796059337tc9ws1j9v
Message-ID: <tencent_D0442326FDC51A1492E1D5828602AE2DD305@qq.com>
X-QQ-XMAILINFO: Md0EpfRTqfgWr257UrQ95EQWbNGJeAS8wu5rysa2K/AyBG5loIyI9JCqTFY6mi
	 go4+wtN8KZakINbyWd99Ai/KKlMLUecqCwCpksYqI8rWrhLRQvcrVpY2EVK9QOgivtfu53DrLt0B
	 hdfiMfilUapxFufMs7RxUJlK0GMgmKuWmovSy7hYz6GaN9nUc3hO+xwRO/NnI3HMoYplyavppHbo
	 z2Bromv+jorQPhpDWdIf4/7371nZkdQt/hfNC3D8v0Mb3aCwxP/5pC0kIgio+mjxyqA5Xrd/q/Fe
	 VVknDrr2NJ1vTJzAHLAThx9JrJ8XD2vnqiyoKQ6eaobF3NQIvknMF7Zx04GLnO42aLqR2khE5rLt
	 sfpalJaH9VzsvPwToMe+bCj9+i1/h5NJ6d6OL9RO/hF+ptWHIfBqjCuEYrrWQZ9BVLZL7fBhcZoo
	 v8ElXCKwKXmwf7qAm9I0horra8v2mLNDqxxVVrzH+wugf7JmmKR+ijJBdxm+GU8go1ga/OBtE4J/
	 Ay1wSsce4mRgfXPtpdcL7edNXtTeL5377OG05+9fStBNT3AfY1rncemEXx8fOIDuHB+0cTLlz4sR
	 4YeaxUXEWJE9GGIAV2qu7kHUJp2XgHZaG5phRHzUwP6zLT314DxWj6Oi5HXTxg76twxGLhW8QTx0
	 a+1wO9H2M12+094HU3LbXSNXf1CXX7r5rvRj2hccYc657gwW0H8zLBdwpzV1n0BCJZxAgpbRkJqF
	 5MrJiSB8BlnR9TE67e7hYAfWQ1UQaNTx7JjDOJIYNe7HeuwAU/pByHz6k9BFwOZ5qw21l+CqG3Vr
	 rgiSNpZQh71W6Aa6yROiQjrT70Y2a9DnY9wFFF0SZR2YMWiWCfA9OvO5/YXR/vzKktH+VN49OnvA
	 3JwXbavGHWG2OlrYUEYR/1r8dL7yXSUb6e//U8zw4U+z24TvNCy+w2P+BJ/uvCeoyo2nKbkgWg6N
	 qiUpb0gaMZHJeQmCLICeLOvPC4Yr1KdY505LnUZ8Hydex8+kpBcSpQW92rGcSXomRHcgq0+2NoMA
	 GzkFrVUdodegM0wmIvLW8ciOy4SPt5xsHky07LrcHZ4xVtB4PQZcRKusmLgAmOa24JDA2SG1hIjf
	 13JvakTIqleIJNWWW35FCyOc6ONXzOk5rVpgWJ
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Lin Huiyi <xinghui79@qq.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: linux-pwm@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] pwm: dwc: Fix runtime PM reference leak in .apply()
Date: Tue,  1 Dec 2026 01:22:14 +0800
X-OQ-MSGID: <20261130172214.769958-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Both dwc_pwm_apply() and dwc_pwm_get_state() wake up the device with
pm_runtime_get_sync() and ignore the return value, so a failed resume is
silently followed by register accesses.

In .apply() that additionally leaks a runtime PM reference: once the
device has been resumed for a PWM that was disabled, a failure of
__dwc_pwm_configure_timer() makes the function return without dropping
the usage counter.  The child returns -ERANGE for a duty cycle shorter
than one timer clock, which a disabled PWM can be asked to enable with:

	$ echo 1000000 > /sys/class/pwm/pwmchip0/pwm0/period
	$ echo 0 > /sys/class/pwm/pwmchip0/pwm0/duty_cycle
	$ echo 1 > /sys/class/pwm/pwmchip0/pwm0/enable

The failed apply leaves the PWM disabled, so every repetition leaks one
reference and the device eventually stops suspending.

Resume with pm_runtime_resume_and_get() in both functions and propagate
a failed resume.  In .apply() drop the reference again when configuring
the timer fails after a successful resume.

Fixes: 1ed2b3fca645 ("pwm: Add DesignWare PWM Controller Driver")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/pwm/pwm-dwc-core.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/pwm/pwm-dwc-core.c b/drivers/pwm/pwm-dwc-core.c
index 6dabec93a3..889059e155 100644
--- a/drivers/pwm/pwm-dwc-core.c
+++ b/drivers/pwm/pwm-dwc-core.c
@@ -99,14 +99,26 @@ static int dwc_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 			 const struct pwm_state *state)
 {
 	struct dwc_pwm *dwc = to_dwc_pwm(chip);
+	bool resumed = false;
+	int ret;
 
 	if (state->polarity != PWM_POLARITY_INVERSED)
 		return -EINVAL;
 
 	if (state->enabled) {
-		if (!pwm->state.enabled)
-			pm_runtime_get_sync(pwmchip_parent(chip));
-		return __dwc_pwm_configure_timer(dwc, pwm, state);
+		if (!pwm->state.enabled) {
+			ret = pm_runtime_resume_and_get(pwmchip_parent(chip));
+			if (ret)
+				return ret;
+
+			resumed = true;
+		}
+
+		ret = __dwc_pwm_configure_timer(dwc, pwm, state);
+		if (ret && resumed)
+			pm_runtime_put_sync(pwmchip_parent(chip));
+
+		return ret;
 	} else {
 		if (pwm->state.enabled) {
 			__dwc_pwm_set_enable(dwc, pwm->hwpwm, false);
@@ -123,8 +135,11 @@ static int dwc_pwm_get_state(struct pwm_chip *chip, struct pwm_device *pwm,
 	struct dwc_pwm *dwc = to_dwc_pwm(chip);
 	u64 duty, period;
 	u32 ctrl, ld, ld2;
+	int ret;
 
-	pm_runtime_get_sync(pwmchip_parent(chip));
+	ret = pm_runtime_resume_and_get(pwmchip_parent(chip));
+	if (ret)
+		return ret;
 
 	ctrl = dwc_pwm_readl(dwc, DWC_TIM_CTRL(pwm->hwpwm));
 	ld = dwc_pwm_readl(dwc, DWC_TIM_LD_CNT(pwm->hwpwm));
-- 
2.56.1

