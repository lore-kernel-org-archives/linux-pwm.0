Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063549;
	b=Y51BZwXtKW5U4k97ORqGR/OGIm1/qLZpge7Xe1kXhrZnvUt9HaYNg5+0HbhkDUu44GVu
	 XDKlu21161OW5R/zw0rnK05hACtvrfxfy026MmROxxkE+N347pSH5kk+uvACkmEH14+BA
	 N/UqzZYoa3/DYBds/wvQIG1KTcWGqVDPF4Fz6K8/61SL5qGelodcmbmRsQkuWI2Y/puDp
	 a+xrycKvQm9+oXBhjKFkclQD/4LU6+WWeAPG2HnBG+1J3o0eYCRHq8uT3zgDl33jAOSFH
	 eh6J8RwMHLxMj8ZnXgGBMGO7TUa6zC+FQBwaxmUzm9KSritAwxdWplVTPht4Ulzarew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=x47oyEBWmwwiWQyZxwmpzdB4q3hBJT7DFAzmKn4gbFU=;
	b=yGK8WdSi844zKID3BSPespUWYLUKqVP87d++U9fYHq6RN+OoAF2fTe/St2nix3XSLWMy
	 JGsw+Smr+RqFhfaJbTfz1SbuGL0Hjy7PeGYymMh4cfUkpqWJ7oFmJfATEUMYW0ci8sz1Q
	 28Wd22GZgb6pRCBQ3qdfG+aVGpUIQHHTlWkPgnugnFm3ZrK/DQ+mrMdDXoJ5wxE/Yj6MA
	 WcqDcYN2E3nyGK7FQCb3SGZ1kXELgPV31TVvhBZ7brlvs/HIVOvEAn0Ejda09Up1gbk94
	 BjFAsu6Z8b/bm5YpTNNJwK2A+ySunC/7/YmCP5k5OHiFirDZHPrN4J0xTl7eJdX0rKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Jm23vz6R;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A795606A325;
	Sat, 12 Dec 2026 08:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A795606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Jm23vz6R
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jmfVM4JlQz8RVJk;
	Sat, 12 Dec 2026 16:19:07 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797063547;
	bh=X/wCrHCQg8UbYexDxSijlZ+HckI2Jen2nmNaqNGcUQg=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=Jm23vz6ROMXZMhoUVBEMgFPnZFPQN3aExodjfGZECGdKcHjTGnSOscz/CYNcdwN+Q
	 QNwmoCflYrjg2d11x/1w+LJmPlP90Es/vkD+DRR3OVxKZN526OuNgZiBTuXi6KeFRL
	 v4QZQ74jiQ70SrJlYkH4sXaroUUw61kXEfWHe9SuwQFqUJLll+nyly0Z+DVHBxDkUQ
	 hsSeC7ycuzqCC85K8zxGgfvOcVmKGjpkYYwSrdb1yO0S0d2yxaqibRktlQCORWFzEs
	 p0u9QZY97jGD3I/NMrePYd/Esvy7lmcNz+vhmkrONkvRkickRDXor6bua15m9ORYFc
	 BC6mV0noPwkew==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BC8Ix6r066303;
	Sat, 12 Dec 2026 16:18:59 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 12 Dec 2026 16:19:02 +0800 (CST)
X-Zmail-TransId: 2af96b1d03761f7-822a1
X-Mailer: Zmail v1.0
Message-ID: <20261212161902018XXrcJyH1qdPnOABF3LXkb@zte.com.cn>
In-Reply-To: <202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn>
References: 202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn
Date: Sat, 12 Dec 2026 16:19:02 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIHYyIDIvM10gcHdtOiBhZHA1NTg1OiBDbGFtcCBvbi9vZmYgY291bnRlcnMgdG8gdGhlIDE2IGJpdCByZWdpc3RlciByYW5nZQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BC8Ix6r066303
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Sat, 12 Dec 2026 16:19:07 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1D037B.000/4jmfVM4JlQz8RVJk

From: Shao Mingyin <shao.mingyin@zte.com.cn>

pwm_adp5585_apply() computes the on and off counter values as u32 and
writes them through cpu_to_le16() into 16 bit registers.  The period is
only clamped to ADP5585_PWM_MAX_PERIOD_NS which is 2 * 0xffff oscillator
ticks, so for duty cycles close to a full period the on counter can
exceed 0xffff and is silently truncated by cpu_to_le16(), programming a
wrong duty cycle.

Clamp both counters to the representable range before writing them.
This is a saturation, not an exact mapping: when the on counter is
clamped the programmed period can be shorter than the requested one.

Fixes: e9b503879fd2 ("pwm: adp5585: Add Analog Devices ADP5585 support")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
 drivers/pwm/pwm-adp5585.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/pwm/pwm-adp5585.c b/drivers/pwm/pwm-adp5585.c
index 9a1dbba75bc1..da83fcd35e1d 100644
--- a/drivers/pwm/pwm-adp5585.c
+++ b/drivers/pwm/pwm-adp5585.c
@@ -96,6 +96,13 @@ static int pwm_adp5585_apply(struct pwm_chip *chip,
 	on = div_u64(duty_cycle, NSEC_PER_SEC / ADP5585_PWM_OSC_FREQ_HZ);
 	off = div_u64(period, NSEC_PER_SEC / ADP5585_PWM_OSC_FREQ_HZ) - on;
 
+	/*
+	 * The on/off registers are 16 bits wide, clamp the counter values so
+	 * that cpu_to_le16() below can't silently truncate them.
+	 */
+	on = min_t(u32, on, 0xffff);
+	off = min_t(u32, off, 0xffff);
+
 	val = cpu_to_le16(off);
 	ret = regmap_bulk_write(regmap, info->pwm_offt_low, &val, 2);
 	if (ret)
-- 
2.43.0
