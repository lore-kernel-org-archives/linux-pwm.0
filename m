Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135422;
	b=y33eocXAh4uQAZXarUZ1WG2WaQ8TRxRaeHzC1zs+MIHr3zRj5otXOZOwgs6iUnkY1lAk
	 fxsLXAUExxnSxC8nPUmNc8KXUzWiGwJgKJr0AXWQZszTgO3JirsdnG2NC9Ni22mRjdtFU
	 A0yRNUnszfkMpAnyby8LLZZnbOUjmP4hwWdUtGWhSbiK3KI0dvszjTht394oZhz2D8952
	 GVChFk1asoiiL+7josPRLQBqCRn9qkVY1Wq1kMhLfH+jPXRmDl6GaoIoaQENtRyamoPJt
	 wJMgQbHAZl0nK+s7xHAsCZipqAQlHD2WT2u7aZnsEH9ebWg+u+/1KWHqw+inrzfQ+qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OYvcbH0CfhShnA3DUpIduuFs5IBZvv49er82b99tSss=;
	b=47VXeIUMknlhWE+9XNYzJrJWGtMe3cAhKap3Kf6Pt/g6TXAilC6t2iGrgEKvhF0QzJJo
	 sXm7BJQra20PlZeTv0t1PHuXFuAi5m3jqLUIA9wKIhG3wGU8lns3brIPu3GKRwVpM5BrL
	 RlfqFj4s1uXAd5z8UqqYHhF/RGL+0LV7BGljD0J06UfXkhkcQwp6LE1rVQjRpiuT6zuvH
	 pKhuQmwj3TGZBJTeLlDkve0VQS2kDI6CLP9OUrzKRllhHUfMJnyNPBEX7KQnzZpWDfw+N
	 vksCg9VtLj4dsxaJxC/qI/E2Tt6EdOt6rJgqtaorqhibzfGmVqlHfLClAQ8CmPCcVEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=du6TaXWj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B9A606A31D
	for <linux-pwm@vger.kernel.org>; Sun, 13 Dec 2026 04:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=du6TaXWj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37F81F00936;
	Sun, 13 Dec 2026 04:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135421;
	bh=OYvcbH0CfhShnA3DUpIduuFs5IBZvv49er82b99tSss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=du6TaXWjIVcI6sdn/fAhMOhDCXwULVZ9kH44jxDo3bog1E9RTlySPhc50FUpNTxED
	 ZMkKPD+60RtxJlKD3safqU6yAK3TCbzDJMrRDrm42ixJd6jd9Nk4Pwvs4O6weHbgW3
	 6hH7LgsUIEiorfcmBgpWAfQxWWWlWA7y9lvc4w26VV1HITkdn0z17kBRoEC+OI+P7z
	 kR5wTLqfdBxzZPhj6zcu7y3DNZyWJ7kkNeHfgpEk5eBUBx6lKSWDUPvN5oWfSq8nry
	 9JJnScsMErNDYk3kCNin7VW2+EcQ8uv6/wHw02w+YA5A2gGMLNSh0G0CSnuwzHx7cg
	 dMmE5v6NHf+0w==
Message-ID: <sashiko-outbox-266268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] pwm: bcm-iproc: avoid 32-bit overflow when computing
 prescale factor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingyi Sun" <1045704958@qq.com>
Cc: linux-pwm@vger.kernel.org
In-Reply-To: <tencent_A72D97A733EE3ABA0715EB4214F007681B08@qq.com>
References: <tencent_A72D97A733EE3ABA0715EB4214F007681B08@qq.com>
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
Date: Sun, 13 Dec 2026 04:17:01 +0000

> In iproc_pwmc_get_state() and iproc_pwmc_apply(), prescale is an
> unsigned long bounded by IPROC_PWM_PRESCALE_MAX (0x3f =3D 63), and
> NSEC_PER_SEC is 1000000000L.  On 32-bit ARM SoCs, multiplying
> NSEC_PER_SEC by (prescale + 1) is evaluated in 32-bit arithmetic before
> being stored in the u64 variables multi and div.
>=20
> For any prescale >=3D 4 (60 out of 64 valid hardware prescaler settings),
> the product exceeds UINT_MAX and wraps modulo 2^32 (e.g. prescale =3D 5
> computes 1,705,032,704 instead of 6,000,000,000), producing wrong period
> and duty cycle values in both get_state() and apply().
>=20
> Cast NSEC_PER_SEC to u64 before multiplying by (prescale + 1).
>=20
> Fixes: daa5abc41c80 ("pwm: Add support for Broadcom iProc PWM controller")
> Cc: stable@vger.kernel.org
>=20
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_A72D97A733E=
E3ABA0715EB4214F007681B08@qq.com?part=3D1
