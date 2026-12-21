Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838902;
	b=1MDbvX91YhUyjEs2w5eZGB0QFHCSST3y+df/Dwz4L1kih58IRhSUa2vHlmsCnI5spvdM
	 J/Fe4cGdcxydthUUuXyjWxcpIw1AE4IbDlizyT6PGmafVi9uLm/WebhQsLOkXXBhXV74l
	 8Hx3lXQ9wcqLUX+GE0hq7wAGwHY/vpdy5S1JskacY32ZMHuVGn2S7NEWb7aErQblZhK02
	 Fy8pxGzUnny3FAvupVyL5sbiLMuwG/JWk39HWNPBwtkO4zH9RYljezSNbQsVLy/3Qp1rw
	 KrYbvOxRlZV9C2X+vO5PleyKspqekQVyrb/8n9I0qshyNfvnNbgTW5F67SAKkKu0qwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838902;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wIfXhSfIhkdemFf+/EFNS/gGnnvRUj3JExZega0iHz0=;
	b=IBbXygEtCWDhn3zartKlwxm1bOghvamoENAOGaa6AKCdw+kfHMYsSlT4t1osdLqJoqIW
	 tHDQmtUo681pzhNUJryM+UjsvQz5qU3fTGWdY02MwfYlltnEbmceBPENKq6XB486c4pWY
	 4AOfi4HeSKx/LK/0Qh0SVDGwsnPHyaSrVG41cLz3nGseeoWfgx2bSBK02PV1Y9ze+TF9T
	 3UM5p9Q54JqlCRZRlpW9PkFELFhyiHAzGd7gNliAnEQpYw+24KjwVBuguPzKaGZz9tkZW
	 KqINMx0gkISLPwL6wiO8m6FFAb/YGd/xdhcNaMeu+wby+HlingwvUv7gEHk7/hVKYcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1GKj7ma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA0E606A31A;
	Mon, 21 Dec 2026 07:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1GKj7ma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 982EA1F000D9;
	Mon, 21 Dec 2026 07:41:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838902;
	bh=wIfXhSfIhkdemFf+/EFNS/gGnnvRUj3JExZega0iHz0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g1GKj7maONuQTUUChglXp8MaCMzcjBDB8lAkVZu4rL17UozSZ8vWHRdU8GdIfn1xe
	 r+4DtK7j+g6gQ0PCIcTtcwrzExo6vMViBQytBD02dmllqkvdHD3BjY3D3Xw/g7/3RU
	 ofGxOn6ssp2qWm/XELIE0ltZXJ2JCaUGawmwjGNN1DBDihKECJ/Pc0b6cgxd7gArfG
	 ponHs+0b9BlfFeLmVJmCWo3S+pz/iguhjlXJ7bPVD3U6bfX7V1a4sV7GmNwvIOmQ6Z
	 Bt3+VHB3ywfhSLje8m8xu/Ai+L0vIYBVw9B8zmJQh62/Qe0mOBJPcoVOIbZbl4C5zx
	 +hpYlus5mt8gA==
Date: Mon, 21 Dec 2026 08:41:39 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin@pqrs.dk>, Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Message-ID: <ayjVtBhhDXiFiv4e@monoceros>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261220115059.b3ca24f37e62f09c@analog.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="mvvhuatodbaedpe6"
Content-Disposition: inline
In-Reply-To: <20261220115059.b3ca24f37e62f09c@analog.com>


--mvvhuatodbaedpe6
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
MIME-Version: 1.0

Hello,

On Sun, Dec 20, 2026 at 11:50:59AM +0000, Nuno S=C3=A1 wrote:
> On Fri, 18 Dec 2026 16:00:21 +0100, Alvin =C5=A0ipraga wrote:
> > PWM chips' .ops calls are serialized through a per-chip lock in the
> > core. If the chip advertises pwm_chip::atomic =3D true, an atomic_lock =
of
> > type spinlock_t is used. These locks were introduced in the blamed
> > commit below.
> >
> > pwm_apply_atomic() may be called from any context, including hardirq.
> > Indeed, of the few users of this API, pwm-ir-tx does exactly that: it
> > calls pwm_apply_atomic() from a hrtimer callback which - on
> > non-PREEMPT_RT kernels - runs in hardirq context.
> >
> > pwm_apply_might_sleep() is basically the same function, except that it's
> > not allowed to be called in atomic context and contains a might_sleep().
> > Internally, both can call ops->apply(), wrapped with the equivalent of a
> > spin_lock(&chip->atomic_lock).
> >
> > This situation can lead to a deadlock. Consider an atomic PWM chip with
> > two channels, one consumed by a user (P) in process context, and the
> > other by a user (Q) in hardirq context (like pwm-ir-tx):
> >
> >   (P) pwm_apply_might_sleep()
> >   (P)   spin_lock(&chip->atomic_lock);
> >         // IRQ fires for (Q) on the same CPU
> >   (Q)     pwm_apply_atomic()
> >   (Q)       spin_lock(&chip->atomic_lock); // deadlock
> >
> > The problem is that (P)'s spin_lock() didn't disable interrupts, so it
> > got interrupted by (Q).
> >
> > There are other APIs besides pwm_apply_*() which lock in the same way,
> > and for which the above scenario can be rephrased.
> >
> > With a synthetic reproducer in QEMU, lockdep rightly complains with:
> >
> >   inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
> >   pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
> >   ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_atom=
ic+0x35/0xb0
> >   ...
> >   locks held by pwm-dl/0/64: 1, on CPU#0:
> >    #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply=
_might_sleep+0x46/0xb0

When you write about a synthetic reproducer, does that mean that you
found the problem using some static checker or AI, or did that hit you
"in real life"?

> > Fix this by using the spin_lock_irqsave() variant instead. While it can
> > arguably lead to longer irqsoff periods triggered from process context,
> > the underlying PWM chip is atomic anyway, so it should be relatively
> > brisk in its ->apply() op and the impact should be quite minimal.
> >
> > On PREEMPT_RT this change has no effect, since spin_lock_irqsave()
> > doesn't disable interrupts there (it's exactly the same as spin_lock()).

So on PREEMPT_RT there is no issue, or on PREEMPT_RT this patch doesn't
help? I think it's the former, right?

> > Fixes: 1cc2e1faafb3 ("pwm: Add more locking")
> > Signed-off-by: Alvin =C5=A0ipraga <alvin.sipraga@analog.com>
> > ---
>=20
> IIRC, we should have ways to see if we're already in IRQ (or user) contex=
t so we
> could, in theory, decide what API to use based on that. But likely not
> worth the trouble. So...

I think you cannot. (P) above runs in user context and so would choose
the non-irqsave variant yielding exactly the deadlock this patch should
fix.

Best regards
Uwe

--mvvhuatodbaedpe6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso2CgACgkQj4D7WH0S
/k6vLQf/a7fYdq51fzGQLRTyaLKohH00xpg6D+w8YvGtFBJPSx661Kj53gWMahzl
tcYweb63NNKcKc+FFMrT/fPCpiaUk6qGfmiEHp7kBgeomXRjbnHSGkpq7r4vNZn0
OzcC8arB1ppLE7760iVSgmrmrj3fDplkmgeyLOwYao1OAefRgG92ROvERsP3xiUk
s/n13uncft7y/ZwiqxcShdzz5NsuKHtF6GZV3S81FsEuwS20H9oVRGy9KTYxwTQX
ZJWuKtw4MYdFQVV521zvMhHN3zVIr9qm+/flDEkz3v/YHBFyBZIUWHHHH1o3wSTM
xDHBPsPO7rYyOYYcuNMS0HlF6D5ITA==
=PfEJ
-----END PGP SIGNATURE-----

--mvvhuatodbaedpe6--
