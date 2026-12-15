Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355947;
	b=VicVC6ap0uQvz089Wdhe/LW4M2Un7uf+4v1U5LX5zJccBwJozD0y03GUdG0RUBcFlsEv
	 mxeJjZm37U6Fewhtsycm8OoXh6L5frNBlyAXDsomZPaMlqTPJ1rQIAIKbPhwHkHBYTZrb
	 z+Z/kfqrQieFk1ZanfPrXgjPpKm2dmno23Z/08evWUz8SbBgwyVHc3tFfEI95l81d0GzX
	 omUJ7h6iwQwyagGBe5JBE1jMBmlgz2aeh0UO9Klu0lmA0B95r8alZG0YDvvjqGqmMIogb
	 XasOM31fGgu1r6yLxqMPRxvqSZ70c07iYicIKY45ew8V/Zv4gtYYXuiK52h6WQcegMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355947;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HG6O9oo5a0vUc1BXxPKHQKJuMkFBNEKFZDrpP93Xf9E=;
	b=XnaNNFoR6g0wwUyP7NHyWK2vuDYo48JA7NO/qLRQhrUSsu+Q0g1qr1airE3OsSI4FqD+
	 axDjRXz4XLiYKXiev9QzntS3pFxidSrdu5u/lsTC+W1sOEbgpt+qvu97fPfG7YhIIz/zm
	 9E9qE7PiRhH+TH5Z9yh2ER76sOzcWOuQaGB2yrS8n2KAxiIX0Nqctrp9WmSBhOGgTz/OC
	 1LG+1GAQRihAPzl+sdA8q7ePLREek+L27+IEXRvOUzq0reG3mgUQRhi5Swp9KKqF01Pll
	 GDFhZqf+QGF5fU4I5qXuAxM27IpZLtPTSLTcGz+riuoYW0F4VdoffNvYm4JgdNwrtlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=NsSC5NYP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6081C606A31F;
	Tue, 15 Dec 2026 17:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6081C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=NsSC5NYP
ARC-Seal: i=1; a=rsa-sha256; t=1797355921; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=N541/C3wjC6hG3oy3Bk8fyPysXsyWUzO0YQlJD0mA2BEMZp3CHkCQr9AXH57S4l8GmcDGwoZa3UIMYAU/MLW7KoE+oPM0JB8GvbHLVt6+hEUHxr7ww54Ks4lwPoX4yA2vl79/RpZIr2QfjELeqwPevWzvLDIsL79DdmzmsyRnC8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797355921; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=HG6O9oo5a0vUc1BXxPKHQKJuMkFBNEKFZDrpP93Xf9E=; 
	b=iLMGBYUxbpgu8yUdWKGIKbcgSrQXi07/j9DOvk1F41eJ/bN2deYkAegCewqZBgZ8VZoewP409p32cB42+xPyswzt9iyfWq/XnbCdTkNdGLT1wZ+kn/wlP0tDWJfiljOjRJGt/sr4+ZnK78K4IqK/8oEbwM7Q77afsd+gqae1Omo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=NsSC5NYPJGyjK/zLBHPj+JxDu/vv7GxEEqqn+jpNM3d1q8/4eo/QI0fnBrfvkhxqkeQKZ+SE8nEGNkoXLIUg+EeYykJt+lXnEFl4O47ByOud4ZkMu+ddxpaSyq4/wfEgkUofYM5Mg2MWrTy2mVmB54nFfWLUdj/cMelzRqXF3Mk=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=HG6O9oo5a0vUc1BXxPKHQKJuMkFBNEKFZDrpP93Xf9E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797355918987347.60517450265036;
	Tue, 15 Dec 2026 18:31:58 +0100 (CET)
Date: Tue, 15 Dec 2026 19:31:57 +0200
From: Igor Velkov <iav@iav.lv>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: iav@iav.lv, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
Message-ID: <20261215-192809-re-730f2d8b@iav.lv>
In-Reply-To: <ayEqawwE_zKpjMEK@monoceros>
References: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv> <ayEqawwE_zKpjMEK@monoceros>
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
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 13:01 +0100, Uwe Kleine-König wrote:
> My expectation is that the consumer disables the PWM on suspend and
> reconfigures it at resume.

pwm-fan does that: pwm_fan_suspend() applies enabled = false,
pwm_fan_resume() calls set_pwm() with the saved value.

> To come back to your issue: What is the pwm consumer in your case?

pwm-fan on pwm_cd channel B. The fan still stays stopped after the
restore, because the lost bits are the channel clock: gate (bit 23) and
mux (bits 7:6) of REG_MISC_AB. meson_pwm_request() enables that clock
once, and only .free() disables it, so the gate is never enabled again;
.write_waveform() skips clk_set_rate() because the cached rate is
unchanged, so the mux is not written either. After the restore REG_MISC_AB reads 0x00000002
(PWM_B_EN only); writing 0x008000c2 back starts the fan.

The other consumer on this board is pwm-regulator for VDDCPU on
pwm_AO_cd; it has no suspend/resume callbacks.

Igor
