Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865110;
	b=RsSCzyCipGDTuA8cHiumOMbM4pIKLHJwwQ3BPHsqZ9GMLiaw6S//nCvIozbjT4OQeaZU
	 s7CfJOvPvvUSTJfaUs7latPHd6QUlg9vLn5K195LzvMRT9EzhDdVl5jWbLxvP61m8+bA/
	 e+dc9WLvVlzs5lHdGmmjJFG+bhnVheNVHj7GepQyh58XyKtsialxT5DK9Rg/dxjVelvsh
	 vUR0ixNfP4wIpcxVD1Dc58xF4bO//X8BUihORlccOnTf5nJU9wdkQeFBV8u8EqXU9k8M/
	 1v6+q7ZLSgxL3LEbis5B9WgEguo8bBjzGcJpG06mc83lIiaOkdt1kXA7tcGYbX6bLlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865110;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c67Xby7hN2vSDKFx50OpzhOWtuQDPhGEtTPfV/OLKlM=;
	b=5jql1JTrN3ByI/sNXxPX2vEUIQY63Mfx7ajbEj7BzE8SmC6BZfO+/xoHVEAZwNVnGnnv
	 tvfCr1Tf9r49eYusanosUo8vPLg9NNfExbMw/oA7/x2CcmJDrt0Y/nokANH+ex76JWsET
	 YD1ze2XtfqHDZkx0U4Cjmeea87gL4mHCMEW6GhxFlzwBFomQo+vbMMwVkalH9+pZOU5ha
	 mXe8GMmcWernhf1K4jjrnBUxNxDOv0FRnLI9K80IA64yKm+TmePohIrDM9VNzV9RiiL8y
	 qdC7hyc4K5Ug5HYwpaeDSB2dgIjoH/6AogXw+NT9IzjhAUOmT98DG+c7qR2VW8Wp9BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8cmL2Kk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB30B606A31A;
	Mon, 21 Dec 2026 14:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8cmL2Kk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 629C21F000D9;
	Mon, 21 Dec 2026 14:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865110;
	bh=c67Xby7hN2vSDKFx50OpzhOWtuQDPhGEtTPfV/OLKlM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e8cmL2KkZYm8HZl3M8HZAHfcdVz3SdBtv0oB2UJOFIohxsGBQA8TIDR/RbTLG+G3G
	 x73DW3hnD5pnb3xMrxgDQzc0sBBOkDXWSUt6ZCtmuF4+Ck17ycVt+yIWjva0ZRxmiO
	 KJZCcX7UU4TPM1ysmWoXI00UGFizmGjHaYeCyeZc1sL6fAasSu6IOWSvE1M0NuIOMf
	 twq1+tr9qOTwvC90yhsSDlSPUu1Dc26QJTADNvq2PgZ0BVKpbaluA3NT8gsQcrlFI3
	 GOaeqyBJU19qaTb3GnVvk+ad144z2wNFU1Z5/KauKf0GzGYiQIUFpiwvUlsgfE0tRg
	 EuW71EW+myeyw==
Date: Mon, 21 Dec 2026 15:58:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin@pqrs.dk>, Sean Young <sean@mess.org>, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
Message-ID: <ayk8_HSykGRE4dbd@monoceros>
References: <20261218-pwm-atomic-irqsave-v1-1-d154b40cfec6@analog.com>
 <20261221104157.h6xlZXrT@linutronix.de>
 <aykVh8J11xxxQ1zX@analog.com>
 <20261221132144.SvCD0Gyu@linutronix.de>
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
	protocol="application/pgp-signature"; boundary="w4rosfa64gacujsj"
Content-Disposition: inline
In-Reply-To: <20261221132144.SvCD0Gyu@linutronix.de>


--w4rosfa64gacujsj
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: core: disable interrupts when acquiring the atomic
 chip lock
MIME-Version: 1.0

On Mon, Dec 21, 2026 at 02:21:44PM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-12-21 13:16:17 [+0100], Alvin =C5=A0ipraga wrote:
> > On Mon, Dec 21, 2026 at 11:41:57AM +0100, Sebastian Andrzej Siewior wro=
te:
> > > On 2026-12-18 16:00:21 [+0100], Alvin =C5=A0ipraga wrote:
> > > > With a synthetic reproducer in QEMU, lockdep rightly complains with:
> > > >=20
> > > >   inconsistent {HARDIRQ-ON-W} -> {IN-HARDIRQ-W} usage.
> > > >   pwm-dl/0/64 [HC1[1]:SC0[0]:HE0:SE1] takes:
> > > >   ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_apply_=
atomic+0x35/0xb0
> > > >   ...
> > > >   locks held by pwm-dl/0/64: 1, on CPU#0:
> > > >    #0: ffff892601dc1e30 (&chip->atomic_lock){?.+.}-{3:3}, at: pwm_a=
pply_might_sleep+0x46/0xb0
> > >=20
> > > So the intention is to have an atomic user without any sleeping locks.
> > > Why is there non_block_start()? It has been clearly demonstrated that
> > > lockdep would catch any of those.
> >=20
> > Ah, indeed there is, but it's only toggled with CONFIG_PWM_DEBUG:
> >=20
> > int pwm_apply_might_sleep(struct pwm_device *pwm, const struct pwm_stat=
e *state)
> > {
> > 	...
> >=20
> > 	if (IS_ENABLED(CONFIG_PWM_DEBUG) && chip->atomic) {
> > 		/*
> > 		 * Catch any drivers that have been marked as atomic but
> > 		 * that will sleep anyway.
> > 		 */
> > 		non_block_start();
> > 		err =3D __pwm_apply(pwm, state);
> > 		non_block_end();
> > 	} else {
> > 		err =3D __pwm_apply(pwm, state);
> > 	}
> >=20
> > 	return err;
> > }
> >=20
> > And this patch is about the _might_sleep() path not disabling IRQs at
> > the PWM core level, and getting preempted by the _atomic() path. The
> > non_block start/end section is for the PWM drivers' ops, which AFAICT
> > are well behaved and don't block. Or have I misunderstood your comment?
>=20
> Yes. This patch looks fine.
> I question the purpose of non_block_start().
>=20
> non_block_start()/end() is probably to catch drivers which use a
> mutex_lock() (or something similar) while having chip->atomic set. This
> will only work if that lock is contended forcing a schedule.  lockdep on
> the other needs only to observe the lock chain in hardirq and will yell.

lockdep only catches sleeping in atomic sections. The purpose of this
code is to catch a driver claiming to be atomic that actually isn't even
if the current context allows sleeping. I didn't test however if that
code (reliably) fulfills that.

I'm open for better alternatives.

Best regards
Uwe

--w4rosfa64gacujsj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmspPpEACgkQj4D7WH0S
/k6Xdwf+MrfMWvA2Nm6CL6MudRy1dQJlYDPGiFZG2yDJ72vgxOyjb70l36v/K1qa
hkC10mLbUOHBh/SoEhTx0biX6pN5rC6CVVHy2vyaxa/Z9w1/VMUV7uA9Pb5fO6yG
52JHaBN5kWqC08jO1mqvwuEfcNE2tf2RrLPBXdB+tlmf5zoo0kXkrEc67QjhyZ1D
q4UtzjAb46mdDtk1tHuNImNLc/eDaT2WonJCRJHSQlp1xHAa/pPx1c7KWjgycFZ7
jV7jYQAZK9b8EPA/7O9AK4HblIkojpbKusenOEqTau2SdRva7jknfPtqry5aNF1A
Vo8SbK25ZOTrswfIrL9JTsnQysaT2Q==
=oPU2
-----END PGP SIGNATURE-----

--w4rosfa64gacujsj--
