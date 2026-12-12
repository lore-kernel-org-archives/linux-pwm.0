Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063551;
	b=0plOhvjpWL5MnkT/zUzWU0Cj+Z84uGbjGO7B7LMPvJ+ykKX6vENoZTzN/9ZrF6H1aje0
	 j0rAbp9fqrYDzZ7Lg3oK+mMOZCh8FF5xgmJ8YW4psB0tcCZUBPJqNe2L5T7WTYutO1+/j
	 c4VFxY7HOCmQnN0RKtZwHXENITMYIHp3JPbqv+e2+Jwo16WnMpin1l6QPHy5HwD3rRfYN
	 txHB88se2d4s+Ojbov9TPvFedwvlYRM+HinicR+N1F6mjqVpYsW6cUY1fRcdx2+/wYXCJ
	 I2pCT5eaTJgBttfGOiHFHmAAkfqkKw9JN17Zqe+3hmZejconavAsPABFJKmKOw4qpQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=k59envlEVTOiO4xv2v1LN6dasYCxOZQ+3qbG6xuYZIA=;
	b=JVfrMSOHDb96xI3jDQkkR6NXsRIgMY/D7qX0/6ZCLsWlzH22oosbrGBNqkR6eDYK3Z0a
	 DKh6ZmLeVGn03/GDmm6roXtu7rSI9cTG8M+ltkRqDV1dagz0m/gx8RJs7kD4auK7x54Dy
	 kM+WYGuODgab+lCEwn5NCGv7FxQAquuvvb1aeP0URr2FTrzCfIWAOtpyEOywqCew25KuT
	 MqCiW08c8SEVduW1e4ckuQhC53+nm0BmKX91nWsIbq8NvPSaQWN06fWXqBZqpDHy9O9LG
	 PW7W8BitlVY3nmf1QnoJmwCzMroLL+6bkQ0gMu+9zpmSX1vZeLeOSKytHwvsD0BfUBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Z+XKaPfS;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840B5606A31A;
	Sat, 12 Dec 2026 08:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Z+XKaPfS
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jmfVH3Jbsz5BNRf;
	Sat, 12 Dec 2026 16:19:03 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797063543;
	bh=erbB5tFUV2VjuPqVy/A9vsIfFdtX9H3ZE9kfssoYx6A=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=Z+XKaPfSigZQDCG3iAW8SeRoUj/H9wWZZLA+NTB++jVCnvRpoTG5jEJt9QDq0XYCS
	 9qg83ne+Mo+LwuhMNh6TYy70ocDVQqKih7wFATKZ1KR7nF0DhDb5F3s0DuMjdqOvou
	 m4M6FpEeVfqndi8DO/5gyJGdxPNaWwOxYNHTnklh8izjcjFqIMZ9Lc7WrLFHhszA1Q
	 f7G8HTN8Z97uICJLw1iTMk/YVIwUnutDb4+4DM9HdT0L56N647v08wl8uMNzoh5s1U
	 6dDnIV8J0dJGSsyGMCi1euqHkiHjEGK5kjkWOk3+q8WZMZ8EM1FB2J7yqhJW+CnIMm
	 g3H57dri1UL+g==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6BC8Iv4K066300;
	Sat, 12 Dec 2026 16:18:57 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 12 Dec 2026 16:18:59 +0800 (CST)
X-Zmail-TransId: 2afa6b1d0373249-762ff
X-Mailer: Zmail v1.0
Message-ID: <202612121618596494VYFLrJyVihfrsUj-XOZy@zte.com.cn>
In-Reply-To: <202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn>
References: 202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn
Date: Sat, 12 Dec 2026 16:18:59 +0800 (CST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <ukleinek@kernel.org>, <linux-pwm@vger.kernel.org>
Cc: <laurent.pinchart@ideasonboard.com>, <heiko@sntech.de>,
        <benjamin.larsson@genexis.eu>, <nuno.sa@analog.com>,
        <linux-kernel@vger.kernel.org>, <linux-gpio@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>,
        <linux-rockchip@lists.infradead.org>
Subject: =?UTF-8?B?W1BBVENIIHYyIDEvM10gcHdtOiBhaXJvaGE6IEZpeCAzMiBiaXQgb3ZlcmZsb3cgd2hlbiBjb252ZXJ0aW5nIGR1dHkgdGlja3MgdG8gbnM=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BC8Iv4K066300
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Sat, 12 Dec 2026 16:19:03 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1D0377.000/4jmfVH3Jbsz5BNRf

From: Shao Mingyin <shao.mingyin@zte.com.cn>

airoha_pwm_get_duty_ns_from_ticks() multiplies two u32 operands before
passing the product to DIV_U64_ROUND_UP(). A 1 s period and a duty count
of 5 give a product of 5,000,000,000 before division. The 32-bit product
wraps, yielding a duty time of 2,764,835 ns instead of 19,607,844 ns.
The helper is also used to compare duty times when choosing a generator
to reuse.

Promote the duty count to u64 before multiplying and keep rounding up.
Use one helper for the period conversion in both calculations and
promote the period count before multiplying there. Register readback
provides at most 255 period ticks, and the apply path caps the period
at 250 ticks. At 4 ms per tick the largest period conversion is
1,020,000,000 ns, which fits in u32.

Fixes: b55bbc2872eb ("pwm: airoha: Add support for EN7581 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
 drivers/pwm/pwm-airoha.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/pwm/pwm-airoha.c b/drivers/pwm/pwm-airoha.c
index 0cf6b011520a..03c2e7a3821e 100644
--- a/drivers/pwm/pwm-airoha.c
+++ b/drivers/pwm/pwm-airoha.c
@@ -142,19 +142,18 @@ static u32 airoha_pwm_get_duty_ticks_from_ns(u32 period_ns, u32 duty_ns)
 
 static u32 airoha_pwm_get_period_ns_from_ticks(u32 period_tick)
 {
-	return period_tick * AIROHA_PWM_PERIOD_TICK_NS;
+	/*
+	 * Register readback supplies at most 255 ticks, and .apply() caps
+	 * the period at 250 ticks. At 4 ms per tick the result fits in u32.
+	 */
+	return (u64)period_tick * AIROHA_PWM_PERIOD_TICK_NS;
 }
 
 static u32 airoha_pwm_get_duty_ns_from_ticks(u32 period_tick, u32 duty_tick)
 {
-	u32 period_ns = period_tick * AIROHA_PWM_PERIOD_TICK_NS;
+	u32 period_ns = airoha_pwm_get_period_ns_from_ticks(period_tick);
 
-	/*
-	 * Overflow can't occur in multiplication as duty_tick is just 8 bit
-	 * and period_ns is clamped to AIROHA_PWM_PERIOD_MAX_NS and fit in a
-	 * u64.
-	 */
-	return DIV_U64_ROUND_UP(duty_tick * period_ns, AIROHA_PWM_DUTY_FULL);
+	return DIV_U64_ROUND_UP((u64)duty_tick * period_ns, AIROHA_PWM_DUTY_FULL);
 }
 
 static int airoha_pwm_get_bucket(struct airoha_pwm *pc, int bucket,
-- 
2.43.0
