Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539997;
	b=rYp7vZmhO78JRFoom3wpTTNFuteKumTcRMpXIfy1OQS0qb9xtmIXvL4+Py1kfK6HqSjn
	 i0jUz5nzEW0nmM5tg/36/MU9VD8VZ5NcwNNt7RlRC9czDFG32LyF/sKm3NwAaRifPpPU2
	 MbyV2iHa53FhjrRxTTlue7MC/lmtJQN9cwHlsXrB3tAqP16+j+XqDjNFaqHFGQUFo01R2
	 1yl+tGCngZ+nIX5Ftrl4dcd1FGixHzJazsAq2uh1eH2lkOuAwTVP2cFYCeSKykGd6hfK7
	 VC6VwEHhUOJUYorznGiQILPj9NXAGVfHytOH9CQr0VC1HJmFCwYIaDtq61WFfWu7olQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539997;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=Og5MRiF0f6qh5ljjZprbJScIIykbivzdwRBeOkcIu+U=;
	b=vAqCeyEwPioek2VWgeK2L3bgTLdq9S6WO8N2h+AwDUAFdg0Ibz6njS4oQdzcK6EX2Sxo
	 dUgEXJytt//Xqb17xFgLsy9mrQhXXhSXUKizl2J5eB3vxKs+F/drsI3HDKdraVmSuAfYU
	 1TUSr2QQp5iwr29kvdWJdElYWBiJ9vLWHr4itI5sM1dzUibQLNihMrkIcfm9ST1RlmWs9
	 BRFKYnm2DG9CZbpu9Bb65yUG93igwI282jpYlGZ+Z7LGYLeIAZaeFS3IJbJHbTYxKCKnW
	 KsaK+RITbyiZj4mByg8mep+uPd9Z2vM8pX0IVPpd5U+K4YlUFTeaTM/3VD30zxAXedw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=BB6Lw8JX;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=g+ihVibI;
	arc=none smtp.remote-ip=23.251.234.51
Received: from e234-51.smtp-out.ap-northeast-1.amazonses.com (e234-51.smtp-out.ap-northeast-1.amazonses.com [23.251.234.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A31606A686;
	Tue, 29 Dec 2026 10:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A31606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=BB6Lw8JX;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=g+ihVibI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798539996;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=utxG5ildrx97CQmPpSGDTQD/PrpDgkvZWHd0mPWjsjw=;
	b=BB6Lw8JX+Uja6oYekboUdCR673rnY+NPLMM8zjE3H2dxbAlSx8kodZ14HHRDmTei
	JYGhRGWAjbYMu2Xx5c3rp1nFwYxajPeU5WGHUZ9KK4loj6d3ekFWTLvHJDk3KvIjCPQ
	R2BX4xovaT+Pj1G1XcYN8As/E3vS9P/igwskHico=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798539996;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=utxG5ildrx97CQmPpSGDTQD/PrpDgkvZWHd0mPWjsjw=;
	b=g+ihVibIQ4ddMCwIIIN0QeCDRSyUdkjk+1vTG4HDrRYIA1IMracYvN41qIHzFau+
	7iVKJR5/PERq3qYZ2PwBkRit8snDnvCmF3L2NwJIwMzMoeuUrrC9P2Lfg/RMgWb5VO/
	VF9ZMJDfkK3fmC78Puj3fWcxI3KmW4G2341vzul0=
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org, andersson@kernel.org, 
	abelvesa@kernel.org, fenglin.wu@oss.qualcomm.com, 
	ukleinek@kernel.org, linux-pwm@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org
Subject: [RFC PATCH] leds: rgb: qcom-lpg: Keep glitch removal on for active
 high-res PWMs
Message-ID: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 29 Dec 2026 10:26:36 +0000
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.29-23.251.234.51

The backlight on a Surface Laptop 7 occasionally flashes brighter
when dimming. The duty values written to the PMK8550 decrease as
expected, but lpg_apply() clears LPG_ENABLE_GLITCH_REMOVAL after
each sync, even while the output is running.

Leave glitch removal enabled =
between updates on high-resolution
PWM channels. Clear it when disabling =
the output and retain the
existing sequence for LED channels and other PWM =
subtypes.

Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
Is it safe to leave this bit set while a high-resolution PWM is
running, including across changes of period? I would appreciate
confirmation of the PMK8550 semantics and the scope of this change.

On a 13.8-inch Surface Laptop 7, I saw a flash during a trace of 55
brightness updates. All SPMI writes succeeded. The driver started
clearing bit 5 about 9-18 us after the sync write completed. I do
not have a waveform capture tying a particular write to the flash.

Changing only this bit's lifetime appeared to help. I have since
tested with a corrected DT period and smoother brightness steps in
GNOME as well, so I cannot attribute the final result to this change
alone.

I built leds-qcom-lpg.o with W=3D1 and checked the register sequence
with a mock regmap, including disable and re-enable, conventional
PWM channels and LED-owned channels.

I used OpenAI Codex to analyse the =
trace, prepare this experiment
and commit message, and run the build and =
software tests.

 drivers/leds/rgb/leds-qcom-lpg.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git =
a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 24ffe079f2..88cc2ffa9a 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -796,7 +796,10 @@ static void =
lpg_apply(struct lpg_channel *chan)
 		lpg_sdam_apply_lut_control(chan);
 	else
 		lpg_apply_lut_control(chan);
-	lpg_enable_glitch(chan);
+
+	/* Keep glitch removal active between high-resolution PWM updates. */
+	if (!chan->enabled || chan->in_use || chan->subtype !=3D =
LPG_SUBTYPE_HI_RES_PWM)
+		lpg_enable_glitch(chan);
 }
=20
 static void lpg_brightness_set(struct lpg_led *led, struct led_classdev =
*cdev,

base-commit: 811324a0480318c72c662f66b2f895998ded4be7
