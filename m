Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058421;
	b=Tkeg0updYpMD9U2duoBe3akrcTkNgKSU1a2nOuoM8W9mRUvv9hy6crCDvZ30x1VY/3ag
	 uuY2JkVLvaJwm2EViisV/HTA2rI3sQx4dsmEyB+gT+1P/yggHx7hIXgrMJHA1NkaF7W/7
	 75+b+hkjkSTsVVCGQRwxqcSeziHJL3e79sNJc6EOIkM73whccMHxIBgVJaW3+0p8RNWy/
	 wqXVxb4Snq7MH5j+5iUjhufB4o8sukd/+OhlRVUPwFVGIfCwbmbUwyNHjuDgyPLKpeNyG
	 QJboVgtj7tRx8WZBBGcTQsLUY6hLrRtcGEI3K5eR/yTm5B30MbhGznTzoRQuBzsI3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058421;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d85AnZlAJZvEF0gf1F3mbd/DECTAd7ApbNWiriNknik=;
	b=YPj7sFj9a2h1xrxbHwCg5u+3hYZY25Nj0jgVA3xDX9depp+877STpsDVq4jf98IgvaVW
	 oPe2PmpWAJTfa4+p8TiQmmRy//Y4YEWhyDqJp3ye9ZOU7lCNXT/o2GZ2+FmOxWzLHpY+u
	 mIJ52AYKrr/ftrZ0AlicDMdc7n5ZE0dbwDsMZ6bmiorNbyIbAaO+Ru6nUoeo+M6Sv+Yp+
	 0nevxVdMRaYamh/wCVjTgcwRQanKMjX3xmt2FGvAcLW5cFcVpY0JTve36m/ZkDFe4YN4Y
	 kdRr+YZsB0YTA535JFqP+ehnQLzOonOiwy5QJ0E1kVVMGkujFcCMY//yp1m9S+ce/pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLNVfS7L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 383DB606A32F;
	Mon, 30 Nov 2026 17:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLNVfS7L
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 253C81F00896;
	Mon, 30 Nov 2026 17:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796058420;
	bh=d85AnZlAJZvEF0gf1F3mbd/DECTAd7ApbNWiriNknik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OLNVfS7LB8qLgN2jp/mhSYRcMdOK2WdAQ86g8WVXd/HRZbnczj0cAlxeo8jWPK5vj
	 xCXpEp0KnKjPrah9nUtxfVnAI4lTjAoPSqQwRnk5kFzCbHitBgyPU8tgv1F4wqYJFi
	 FvEnxW8JTT1c1t4sVvTfE8MVyVJXXYIKpVGs2RLZU8VzRz2RbD6AltWm3AjEa9OlC/
	 5xkm1GfJ9BJLdGpMjWXpCIzW5U/W/2nSC3j5an7osnkYdHVerhSzN7Gcf26TmqbWCq
	 RZGsG8pX1Vz/dUwPftqIkUYei/AhoNfYT0mAqMj4Aatb5QQWoWrjbmtEWKZefjNWNR
	 KYnqd2pZU1JLA==
Date: Mon, 30 Nov 2026 18:06:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: sti: select REGMAP_MMIO
Message-ID: <aw2sF_cHQxC2SRhK@monoceros>
References: <20261130133553.85948-1-hppiscas@163.com>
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
	protocol="application/pgp-signature"; boundary="nakvihmfwojo33qe"
Content-Disposition: inline
In-Reply-To: <20261130133553.85948-1-hppiscas@163.com>


--nakvihmfwojo33qe
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] pwm: sti: select REGMAP_MMIO
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 09:35:53PM +0800, Pengpeng Hou wrote:
> pwm-sti.c initializes an MMIO regmap using devm_regmap_init_mmio(),
> but PWM_STI does not select REGMAP_MMIO. The driver can therefore be
> enabled without the required register-transport implementation and
> fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 378fe115d19d ("pwm: sti: Add new driver for ST's PWM IP")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).

I assume in combination with "manually reviewed" from the commit log
this means both a human and GPT-5 reviewed the patch and not "was
reviewed by manually prompting GPT-5" or "GPT-5 found an MCP endpoint to
my brain" :-D

Anyhow, to be sure, I created a .config with PWM_STI=3Dy and REGMAP_MMIO=3Dn
and it failed to build indeed. I'm surprised this wasn't reported
earlier already.

Applied to

	https://git.kernel.org/pub/scm/linux/kernel/git/ukleinek/linux.git pwm/for=
-next

Thanks
Uwe

--nakvihmfwojo33qe
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNrTAACgkQj4D7WH0S
/k6EOAgAlengd+BzmALQ4KyohXyOnBAqnxxVjsHEE09yXJFeYTjdb2VGwRxfEYsJ
snbvPpF3czi8paWvRlibUsJ+T4nOiP6r/7Rh/vyq2l/7KhKE6F/zeDlpIcT0NFD/
JKhaNo/rGbSgwoPK01zzF3xLkkVZnZqzOWbWZw8BrW/achnRUFyCMtT1XJaFeARA
K9LT2QM/8jfpHryl8uTOsSabf/P6niKs8VZLVTsDjrHzJBqTJtrg6KGcRUJYQ1uI
JdW/pjHsh3DVpm8YrP9ZwagtPTKu+d4gh+1bB4sWByrUV6nJZ1P8+MmjOR4Gh07U
/1uz5sqELkMbBeMJGrXPwOpcdHAbNw==
=F50i
-----END PGP SIGNATURE-----

--nakvihmfwojo33qe--
