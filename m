Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500544;
	b=kk7bZErv1Rk2JorUq5bNTrwTL1qx0jT6PDQPwyyQuTazMJWLIbReVkCE1JOz7JhygK4u
	 PQsjoqwdtJxzA5XMIrkIO/xJliopOx7+fOlsSo7AXboOzBiaFi2fUjeXnOo3WTQxiu3n3
	 KPJqqDD9viMp4RgpFZ/lLXvmKpCxsppaJ16As6tR5EaoObNIT/PHVC3bTLrvwIlU7DFv0
	 JQXgW00qUbD4Lu/lf3XXvLAz39gW9D51LbYcgWPAxlJdcaJLBUrZcQux9h4nxWOSszKCT
	 0sfJZGFFOsEuj08hYm3M4U+BA7eZm9+3JiPv/c5yPsuSEj7VyfMGV4NJMguF6DpFMiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e0KxFATY9m2ssZBhre6bqX6K8+HUn0hqSaIZX7CT+nM=;
	b=TGLZNIwFuF28g5mLQQqXKmXoZy/E95uAd0bCZ3zZz5+PNyZ5xwlQp4X7jkSTDAI0ObqH
	 jJdcubYOX55+32ozjNvX3F4mb0suMBBbUowHWOffvoxZrfys8l5Gsv4MJNfVeLZzT3rMw
	 BaLCbQMMvhKi89Fdn8OPp6t8voHUcauY4a7TsY/NtBc36oPUwG3yyXf5pRMr+BXl2USiQ
	 DP6yyvQphusvdNLsvtbYy3QgxMzTkLE7N0R4FlYdj0YluTk9h6zkE+pLVEtWoKZmJ3vDD
	 Y87FLw/sTkb0DfDM4KjfsNmODKxzyBI/StM8+lB3IsvWmz/L4TppyNSOlXoyR0mptEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEp0gdDZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B56606A329
	for <linux-pwm@vger.kernel.org>; Thu, 17 Dec 2026 09:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEp0gdDZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D25E81F00936;
	Thu, 17 Dec 2026 09:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797500544;
	bh=e0KxFATY9m2ssZBhre6bqX6K8+HUn0hqSaIZX7CT+nM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEp0gdDZxbLFBh1LV+1ei0MrANGaBCMviBwPa1V1S9hwtKBJW3Vh3l7shyDNUHa9P
	 aZP68URIl3Z89e/eAe5XEhwTkz0q/f2DRlJ2UCvwMFxwN+uIFTx/0oVohN9I2zqWA+
	 UZVxp4DcofgOhyH8bHOVVFYMvynaVQ7dJrkoe2ReB12wisXohSh1t2PPo/bFcXxE46
	 ECB0WuHGzZiFOjgdHxFCWTH1LwYsFdosBqRlDfPGqq+yeTp8GqPXl3ohefMGuKl1m+
	 Rnjdz96fc57BNHnxC4SXZuvMbdJ2oOhGtUrBEDGrGv4jNpF43mGdfsCrO2wV2mMQnO
	 kII/cA4PNv9OA==
Message-ID: <sashiko-outbox-274911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] pwm: th1520: choose polarity from rounded cycle
 counts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shengqiang Zeng" <poilandgginchi@gmail.com>
Cc: linux-pwm@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261217-batch4-work-v2-2-41a94471a302@gmail.com>
References: <20261217-batch4-work-v2-0-41a94471a302@gmail.com>
 <20261217-batch4-work-v2-2-41a94471a302@gmail.com>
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
Date: Thu, 17 Dec 2026 09:42:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pwm: th1520: commit message misstates round_waveform_tohw()
  status
--

commit 2f49b12809e57c7ed2793855af0dd7c345d64c31
Author: Shengqiang Zeng <poilandgginchi@gmail.com>

pwm: th1520: choose polarity from rounded cycle counts

This commit updates round_waveform_tohw() to select the initial polarity of
an unstarted channel using rounded cycle counts instead of requested
nanosecond values, requiring the rounded duty cycles to be strictly less
than the period cycles.

> For a 3000 ns period, 1500 ns duty and 1500 ns offset at 1 MHz, selecting
> inverted polarity from requested nanoseconds produces a 2000 ns offset
> after rounding. The callback reports success even though the offset grew.

[Severity: Low]
Does round_waveform_tohw() actually report success for this case on top of
commit "pwm: th1520: preserve latched polarity when rounding waveforms"?

That earlier patch already sets status =3D 1 when the inverted offset excee=
ds
wf.duty_offset_ns (2000 ns > 1500 ns here), so the callback returns 1
(rounded up) rather than 0 (success).  Relative to its parent, this patch
avoids unnecessary inversion when normal polarity succeeds with status 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-wor=
k-v2-0-41a94471a302@gmail.com?part=3D2
