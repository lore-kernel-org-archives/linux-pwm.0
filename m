Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843787;
	b=OC7cyVsrIV4vALjTTng0sGYFtwHkSdaC34yOeRsJ6/vSy2U0ftS9yMSwpjN0sGcUhK8l
	 1y/WPSxd0C92cnIh0WLke+Kk+7PpnBPwAiG1cnWe8rQcKdwSodvrrHzSCxbF4PsfF+khi
	 t3Ybqfnm9ZmMBcqzBVVw8H/B8FKIFKsVGeDAPqWh+yzfSI8pqUKjW5qYhXckFOhUHqYWS
	 erJFdBWmvk7kZjLcFzvJ7LuWHm5zgyN3YAodfcCbuZT1PBAxj0H4Kf4OmANxOWZj/wm2l
	 z2/jIxbtJXKkrymmQ7PjidL4+2r48V7vnb95py5lfTjIh4zgPIrjschLG7PjTGnamVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YAnWFF5cuKG0lDScYws0IvSu0d9v13SU8HUZtPASSrE=;
	b=CqSNyzBsSbsMFvbzUxO24gJ8CuOqBQxHoLlcWJIX/SdMlNRYyx+YnwMbdeWxhoBW8T9i
	 5XPjpurNwym+smlO2ydSHfUqTuppjmVSeg3SCKlpTd5gx8y4tsK/0RmKw7quesSWA0Kyw
	 UfASC3K8Fc2amm4JUL54vufrqTiatCNckWyXwqAlpxAqGrwpMrEN0RxYlMMQS+REpcOv2
	 qUu6Nz2IxuIprEvkmsutg9y2ol5+3coi4RAngqWm5IPvSXixFgeVMxZBt9h5Kfsj8ynmj
	 WFTipVF/GZxVRW/AnrRJpkLPm9wgpL3fkVg+zhUG0c4UpZfhbbNh6NhPsDFRmEFtzFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQQBySyH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37984606A31A;
	Wed,  9 Dec 2026 19:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQQBySyH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6181F0092B;
	Wed,  9 Dec 2026 19:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843787;
	bh=YAnWFF5cuKG0lDScYws0IvSu0d9v13SU8HUZtPASSrE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fQQBySyHlxmw/R04QD3ZieCWjrX04hgf1jOjRv6Re17s83i2Glb4fgUKBTuUtfOw5
	 CMMv4WTRmZkQf6PTf2LwFnjIXDkFFHuKJvaMzmOa2jxK/UD/5rqi3yqLeS0D0KcKGw
	 +YOM+JeKCdsUyrxhQtaFeoK7JFD3+mqoXFGWlfbM4DaOu4o/GwS+QypKjK6Wly7E8f
	 /y9PG3nsqR0Gj/BnmAFKDVfrNpjwG+gg2ZNHvXPmStw4U8NT8SuN1Uahcui5vkUL8y
	 +aGe63dAeSgcb7N8RfL8WD8ecb9eeZ6DpPNcx9mOgcDO9J6TQYE1a9WanPfWgC/kC9
	 xoSw7VC6wm+6Q==
Message-ID: <sashiko-outbox-259433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/5] rust: clk: use the type-state pattern
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Almeida" <daniel.almeida@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-pwm@vger.kernel.org, linux-clk@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261209-clk-type-state-v7-3-98ad23e9dc4d@collabora.com>
References: <20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com>
 <20261209-clk-type-state-v7-3-98ad23e9dc4d@collabora.com>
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
Date: Wed, 09 Dec 2026 19:16:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rust: clk: Clk doc comment omits Unprepared from atomic-context
  drop rule
--

commit 6bee4a273bbe9a28bd95edb47378adf8691a97f1
Author: Daniel Almeida <daniel.almeida@collabora.com>

rust: clk: use the type-state pattern

This commit converts the Rust Clk abstraction to a type-state pattern
with Unprepared, Prepared, and Enabled states that automatically release
clock references on drop, and updates its in-tree users.

> diff --git a/rust/kernel/clk.rs b/rust/kernel/clk.rs
> index a16bca9c1bb51..5ea2f04f8e6e3 100644
> --- a/rust/kernel/clk.rs
> +++ b/rust/kernel/clk.rs

[ ... ]

> @@ -103,12 +106,116 @@ mod common_clk {

[ ... ]

>      /// A reference-counted clock.
>      ///
>      /// Rust abstraction for the C [`struct clk`].
>      ///
> +    /// A [`Clk`] instance represents a clock that can be in one of seve=
ral
> +    /// states: [`Unprepared`], [`Prepared`], or [`Enabled`].
> +    ///
> +    /// No action needs to be taken when a [`Clk`] is dropped. The calls=
 to
> +    /// `clk_disable()` and `clk_unprepare()` will be made as applicable.
> +    /// Since `clk_unprepare()` may sleep, a [`Clk<Prepared>`] or a
> +    /// [`Clk<Enabled>`] must not be dropped in atomic context.

[Severity: Low]
Can Clk<Unprepared> really be dropped in atomic context?

Drop for Clk<T> unconditionally calls clk_put(), which reaches
__clk_put() -> clk_prepare_lock() -> mutex_lock(&prepare_lock) under
CONFIG_COMMON_CLK and may sleep.  Relying on this doc comment to drop
Clk<Unprepared> under a spinlock or in an interrupt handler would trigger
a sleep-in-atomic bug.

Should this note state that Clk must not be dropped in atomic context in
any state?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-clk-type-s=
tate-v7-0-98ad23e9dc4d@collabora.com?part=3D3
