Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540857;
	b=bcDHuN3C6Pavw6dImjxVrne+UdTRHLWXSKi/LCQak++WCWGad5IeMofdogrIVAou5O2s
	 rnuCtJnKQetkuYqoiP9CZ/NnBUVj4d8jaAWxSwCiRMM8bDkZHmY8X4jhQ2TWACMf3HGE0
	 rTbgkuz2aP7HgBpsfqm59WMt8tY6sicZJ0OFLSV2lluod1O+oQF3rRspTFzTLnr6Cta10
	 a7+hC3ukXDCC10REBcRliPFbe4dl3wzLMgvI60r/fc/Jb4JJfp30A7t6hYbRlqaw0/M2U
	 N09jn3GUyi64RXYuaUVWAwZTxXosd9VHAmDOhE4ITlrQs/RGit6X+e3Kia1vQ5lD8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9mGFMuZAqIsUc2b1fCQEEBZ/38ynxXVUmjb0P8lp+TY=;
	b=Sjzoj64lhTiSJtXHjML12VZRxSUIC9S8XFsFzTl2fmJDCDxRKasi+cZ5l4CNyeaPzxY/
	 a9vIHAGd2211aBkRJbcZ8YQNn8dNy6N9JDlTY+2FUpY77Fsz48hJKUt9QONEMcOToHthp
	 wv1ZRboJZ8Qjtm5pao79UpReD+57C+dYnpisVXW4YfW3WWoll/voo8BHv4t7hmmZCtHEG
	 6TOII+n3E5kpFmxB6DGbz7roBxYC1b4EQKXPtbPrcKPdcVMPWUfvpnQ+lEh6q1tCwb+kM
	 gwzBeXztQqXdZ/jVjySvLJYwmlupyTuBkEirwjkwC1X/eEPQ6k9SmUq9thZKJFyeQZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpbSK2Wi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B02606A31F;
	Tue, 29 Dec 2026 10:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpbSK2Wi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC4F91F000D9;
	Tue, 29 Dec 2026 10:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540857;
	bh=9mGFMuZAqIsUc2b1fCQEEBZ/38ynxXVUmjb0P8lp+TY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZpbSK2Wi0zU/gbhtfekWTKsyfxGQoMg5To36UIA//bE1Psv4EiyySAdNbacu2kIwf
	 z2r48u4nm0QHI+Mq2l9YaKdOMyzXKFdD5kOOnKIQ4Cb+lh3PWoWIBTLFz8w/0wInrl
	 7XnFbZpBrWEvHSFsdO/qhuls1qrbGZmossaVTURLcEY87uO/E76OVUeFNTk+pTXIh9
	 aUgp1mISLQaabTsT6H3FG3AqEb763plMdQmYDLzdQfQgZeukdvUOKNe2ZcvY6lwdxe
	 k9J4QPqla/OKbqxusyrL4kofvfG2L4pbYTcVZlU/WJFQraZ2M/W6gyV9MYQ4fkctn1
	 B2FExI1UcPEwA==
Message-ID: <sashiko-outbox-291374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] leds: rgb: qcom-lpg: Keep glitch removal on for
 active high-res PWMs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jizhou Tong" <fqwqf@fqwqf.xyz>
Cc: linux-leds@vger.kernel.org, linux-pwm@vger.kernel.org, linux-arm-msm@vger.kernel.org, lee@kernel.org
In-Reply-To: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
References: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:40:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] leds: qcom-lpg: missing Fixes trailer on high-res PWM bug-fix
  commit
--

commit 47aab2c0dba2b71a63bb4be4a62f4d0636bd4f98
Author: Jizhou Tong <fqwqf@fqwqf.xyz>

> leds: rgb: qcom-lpg: Keep glitch removal on for active high-res PWMs
>
> The backlight on a Surface Laptop 7 occasionally flashes brighter
> when dimming. The duty values written to the PMK8550 decrease as
> expected, but lpg_apply() clears LPG_ENABLE_GLITCH_REMOVAL after
> each sync, even while the output is running.
>
> Leave glitch removal enabled between updates on high-resolution
> PWM channels. Clear it when disabling the output and retain the
> existing sequence for LED channels and other PWM subtypes.
>
> Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>

[Severity: Low]
This looks like a bug fix for high-resolution PWM channels.  Should this
include:

  Fixes: b00d2ed37617 ("leds: rgb: leds-qcom-lpg: Add support for high reso=
lution PWM")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010601a2c1566d76-b2=
2f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com?part=
=3D1
