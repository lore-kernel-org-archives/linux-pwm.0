Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811924;
	b=y1Xk9/aV7mvXVDXRL+FcMtQvzOGwhCAJmkccD9rWQlLCgCKwW2qAZxhUcWyeZPRqZNPU
	 tB9rPVOpcBB/rrLWgzAtFgRh+S361SgxgN9qKVqipQp1zFzHEpw7ZOf9m2LbQrkN+F6nx
	 b53h+rWEPcyt8CtpIB7njTLvnwB3v5/IdJ1Y1Xi1J6Gs+gO/sfvr5fVxSd7v2OIR31qSg
	 66FXEcKLVDtBDkNVLLVGKh3dXgKDmAO/QuMJyvnglsdvk+wukBcv7FIIVwxV+c31g8XFM
	 o6wnfhcObSdsTXifwbDFWFuy4+BB9+2bIdZhRuWtUo+Z0gffjmm4y8xA8WlFy590d9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811924;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Fxq+XChAFrmWAAOYIePPHlFGeQJVR2aIM4sbp/Kfp0s=;
	b=NGjDYhW2NtgLjtdYckz9QHS14bY2wHzwNh4k5Mx1swUGrf00Hw+oY9UNCY0S+RCtqS4o
	 bOmCPoT+S9w5AEbCsixCTV8+h4bTO7YonzR2GgntBjJCIhhaP5Rfy0rYzbhLNdnEhrHOR
	 1uEHCiVRDvejAT/jxWrBzIUsgYsz33rWKl/hAbfUCoDQHPMGcsPYZog+rmbEf1kzP6aZQ
	 PWJG5Q/Ot3zBMg/cDitYTiX301R9qsEkJ1uaK4kTNysR/uSgY+17CzCRoh1/P12kTlvsu
	 9UWetN+hZp9WaoH9K3GJ/h0ruD3OBeZhHQBj+ru+uN4PsC9BX0wbhzNVeR7iXU/PBLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvqqRRyD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 438D6606A31D;
	Wed,  9 Dec 2026 10:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvqqRRyD
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7E2981F00936;
	Wed,  9 Dec 2026 10:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811924;
	bh=Fxq+XChAFrmWAAOYIePPHlFGeQJVR2aIM4sbp/Kfp0s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NvqqRRyDzsN4t0TX0tTxKJ4suMSVwgdWUIGub7GH9tGZwmMPov7p/aEGDLwhgSUst
	 IU1kCJGpSaTOwgp8HGsLls3TDSZq3+43XGfvPIch01rhgvvvhfzhuSyXbHFREMtz+J
	 vouYHZYmUAW6qpd+jXXZQDbOdutqUCoAAqhdnd/7v9elZDHqP23cDvV6dK2ClrmyjT
	 1ipeCSA/pS2Ij7xDTmxAr20pggFuaDKlkaLdv+NcJKP5/3QChriDB5nswsDtA/T+o1
	 o5R1dRhss55HBlZXBlIIkDzz0RXpLV0ofRIvvKCTm8VG2SFRtUesQPzFIP3UOlX1aa
	 JRPVTvAuu4MNQ==
Date: Wed, 9 Dec 2026 11:25:21 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Priya Bala Govindasamy <pgovind2@uci.edu>
Cc: m.wilczynski@samsung.com, fustini@kernel.org, guoren@kernel.org, 
	wefu@redhat.com, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
	acourbot@nvidia.com, work@onurozkan.dev, elle@weathered-steel.dev, 
	linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	ardalan@uci.edu, zhiyunq@cs.ucr.edu, dzueck@uci.edu
Subject: Re: [PATCH 1/1] rust: pwm: track the owner module when registering
 `Chip`
Message-ID: <axksG7KySasz9PFB@monoceros>
References: <cover.1793150685.git.pgovind2@uci.edu>
 <f9cf8f0d897f22888134b2b17f1b0f86bcda311a.1793150685.git.pgovind2@uci.edu>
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
	protocol="application/pgp-signature"; boundary="uywe5a5omj2r56kg"
Content-Disposition: inline
In-Reply-To: <f9cf8f0d897f22888134b2b17f1b0f86bcda311a.1793150685.git.pgovind2@uci.edu>


--uywe5a5omj2r56kg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/1] rust: pwm: track the owner module when registering
 `Chip`
MIME-Version: 1.0

Hello,

On Wed, Oct 28, 2026 at 10:28:40PM +0000, Priya Bala Govindasamy wrote:
> `UnregisteredChip::register` calls the C function `__pwmchip_add`
> to register a PWM chip with the PWM core.
> `__pwmchip_add` documents that its `owner` argument is supposed to
> be `THIS_MODULE`, but `UnregisteredChip::register` passes
> `core::ptr::null_mut()`. This is acceptable for built-in drivers.
>=20
> However, for loadable drivers, registering the chip with a null owner
> prevents the PWM core from taking a reference to the owner module when
> a PWM is requested or its character device is opened.
> This means that the owner module can be unloaded while references to the
> chip remain. This can lead to use-after-free and
> kernel panic.
>=20
> Fix this by marking PwmOps as a `#[vtable]` trait so each implementation
> exposes its actual OwnerModule, then pass that to `__pwmchip_add()`.
>=20
> Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
> Reported-by: Dylan Zueck <dzueck@uci.edu>
> Assisted-by: LLM
> Signed-off-by: Priya Bala Govindasamy <pgovind2@uci.edu>

I dropped the Assisted-by tag, added the review tags by Michal and Gary
and applied this patch to

https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for-=
next

Thanks
Uwe

--uywe5a5omj2r56kg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZLI0ACgkQj4D7WH0S
/k4nKgf/R58gckG8ealOamjFqLeuZYyQbMbKoee03qi9U+Tj8ZAxrFSluPlqQ8gG
NC9HmQ3Xqs/iJLXsKd4l8RpBEHxdHmJmdPeyWsfbkSiwpeHvLHs/vlCbaRP4DGek
FL0hmd/TfVVX4u4BLemXlAsniocpSonukl8b5tyAWHSkj/mYVzt8Q8vvGUQVyT+7
QLOOkjHhQ9dRvYdJUwd5fzU16jcDGgmCBgg/xJtO2YfU2n089EFxNnuE6B3LHKHM
NXoeyOjBN4Fq2NHlthrKKSLh2sYSr6azdVfXLWCQLwfnZtwJUDDimIEbKN+lKSuO
+7HMXUSYj/NNGzqa05jraYUmLKXplQ==
=+Bq/
-----END PGP SIGNATURE-----

--uywe5a5omj2r56kg--
