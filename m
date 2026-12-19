Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685935;
	b=oTLKhUljZR1N1wHI8Lj1zvJqphHORN/yuGHI+H2/NRKtrrVKZBHwNEkO6Yjh/szrPHJN
	 fboGr0ikneEtGdH1Plvu0Wkgv7YOjIid0Gtj9qQ6CGZWswlKGMDWOwgNnedxOZbf5Af4C
	 st9TMuM5gkR/gZU6jCSh+9c9Ir8HdHeK89wCfZXUdhfZidO7wyWH/ZYga05VQp5IoTW/A
	 0AU3Wr8yrxabxuuAwzT4Jxa8qSZmiqq+cMIP0vVhKIopavD88v7bQ4BAOv1mOOOXkwLaI
	 U8UQzdXhz7LX2+tLsMPQzDADmIV/CfPXkR9nGryaKxTyU155tHKGpHvaAZXM1lPpwmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685935;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nQufmuP1thM8nE60sUz4DqeaDcR2bcEploHvGNhvRM4=;
	b=RnE3Rrk/sztPadpfgUGAvUlaejo1y1bE+XnQUFl1ztib24gJaf2GLoRlkRisWOni7tTj
	 gVaZGRTtfQv/v7Ctv+2ht2el9pc7T047t5m01qTukmF0NG1apio/CbxJO4OsuuUEmYr/o
	 dtEhgpwBFH1ZYzNNUQu1iPjWoybk1p+CmyxDaU41W4UVDwJRjOaF3IAFpNNHJpj+A4MIN
	 WPh7bdBINPVrr2/BOB/Bl8WWcNTN3Trvb70HyqEo4Na3gvt3OA2sTABpevi2qxPD4+Zlf
	 zmy1MDqhzBOVo/j59qNl9liQZ7AKoJ2zQE0b1PuA+CH6KhDkneu4d4y8MCstXH+8Oxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2mt4fP6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7621F606A332;
	Sat, 19 Dec 2026 13:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2mt4fP6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728AE1F000D9;
	Sat, 19 Dec 2026 13:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685935;
	bh=nQufmuP1thM8nE60sUz4DqeaDcR2bcEploHvGNhvRM4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k2mt4fP6N/shprU/v5khBH8PygahGqgBBKGRCkZTVK4LwvIVPbYKu+0LxFu7i8kn3
	 BP5k6yer1fBnF5gtug7TBtooPPLga0OCSXXOjHnU5naiMvBMyJvhICf2titnVa48pl
	 wts/nynWR+ZD6z7m7kQo3THO31v+TQ/fSboT6tS++CF1nRVWpQGxxQB5nwBHUmEboK
	 LMAbAsHQ5DG7Z6LEbWxZ1GEinfYXnOaE0HULp8XwNkS/ZBh/5s/Hi4UVVpic74NlRZ
	 FiDuK8YI0soQkGEeMhKvKikvjiTfiq+LNF+DAnfFxJ6WFDlHk36IZgiWXcy8kPo6+t
	 PzOSRCyYIq0fw==
Date: Sat, 19 Dec 2026 14:12:11 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: shyckless@gmail.com
Cc: m.wilczynski@samsung.com, linux-kernel@vger.kernel.org, 
	linux-pwm@vger.kernel.org
Subject: Re: [PATCH v4] pwm: Don't read the chip after dropping the reference
 in __pwm_put()
Message-ID: <ayaAF_3CTmYdnZCX@monoceros>
References: <20261219-pwm-v4-1-b4b691da5f67@gmail.com>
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
	protocol="application/pgp-signature"; boundary="iphjzzer4jera2n5"
Content-Disposition: inline
In-Reply-To: <20261219-pwm-v4-1-b4b691da5f67@gmail.com>


--iphjzzer4jera2n5
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4] pwm: Don't read the chip after dropping the reference
 in __pwm_put()
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 11:08:08AM +0000, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
>=20
> __pwm_put() drops the chip reference the consumer took and then reads the
> chip to drop the module reference:
>=20
> 	put_device(&chip->dev);
> 	module_put(chip->owner);
>=20
> If that put_device() drops the last reference, the chip is freed and
> module_put() reads freed memory.
>=20
> Usually it is not the last reference. An open /dev/pwmchipX keeps the
> chip device alive, and a consumer that is linked to the provider with a
> managed device link is unbound before the provider puts the chip.
>=20
> It can be the last one when the provider's probe fails after
> devm_pwmchip_add(). A consumer can get the PWM while the provider is
> still probing, for example through a pwm_lookup table; the device link
> is then created in the consumer-probe state. When the provider's probe
> fails, devres removes the chip and drops the provider's reference, but
> the device link only becomes dormant and the consumer stays bound. When
> the consumer is unbound later, its pwm_put() drops the last reference.
>=20
> With a test driver that forces this order, KASAN reports:
>=20
>   BUG: KASAN: slab-use-after-free in __pwm_put+0x21c/0x260
>   Read of size 8 at addr ff11000004b85530 by task swapper/0/1
>    __pwm_put+0x21c/0x260
>    devm_pwm_release+0x23/0x40
>=20
> Read chip->owner before put_device() and drop the module reference
> afterwards. The module reference has to be dropped last: Rust PWM
> drivers set chip->dev.release to a callback in the provider module, so
> the module must stay loaded until put_device() has returned.
>=20
> Found with a static analysis tool and checked by hand.
>=20
> Fixes: 4c56b1434b81 ("pwm: Add a struct device to struct pwm_chip")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Changes in v4:
> - Go back to the v1 code: read chip->owner into a local before
>   put_device() and call module_put() after it. v2 and v3 called
>   module_put() first, assuming that the chip is always released by
>   pwmchip_release() in the PWM core. That is not true for Rust drivers:
>   rust/kernel/pwm.rs sets chip->dev.release to a callback in the
>   provider module, so the module could go away before the release
>   callback runs (pointed out by the Sashiko review of v3).

That is worth a code comment; see below.

> - On Uwe's question on v1 whether the compiler can move the read of
>   chip->owner after put_device(): it can't, as put_device() is an
>   out-of-line call that may free the chip.
> - Change the subject to match.
>=20
> Changes in v3:
> - Rewrite the commit message to describe the failed provider probe
>   case and add the KASAN report. No code change.
>=20
> Changes in v2:
> - Call module_put() before put_device() instead of reading chip->owner
>   into a local first (Uwe).
>=20
> Tested again in QEMU (x86_64, KASAN) with the same test driver that
> adds the chip, lets a consumer get the PWM through a pwm_lookup table,
> and then fails the provider probe. With v4 there is no report.
>=20
> v3: https://lore.kernel.org/linux-pwm/20261217-pwm-v3-1-7b0fd5aed642@gmai=
l.com/
> v2: https://lore.kernel.org/linux-pwm/20261119-pwm-v2-1-fe761df4f272@gmai=
l.com/
> v1: https://lore.kernel.org/linux-pwm/20261119-pwm-v1-1-adeff0cc366a@gmai=
l.com/
> ---
>  drivers/pwm/core.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
> index 4c6d716e5fde..8988a7dbe5b1 100644
> --- a/drivers/pwm/core.c
> +++ b/drivers/pwm/core.c
> @@ -2020,6 +2020,7 @@ EXPORT_SYMBOL_GPL(pwm_get);
>  static void __pwm_put(struct pwm_device *pwm)
>  {
>  	struct pwm_chip *chip =3D pwm->chip;

	/*
	 * This is used only once, still chip must be read before
	 * chip->dev is passed to put_device() as that might free chip.
	 */

> +	struct module *owner =3D chip->owner;
> =20
>  	/*
>  	 * Trigger a warning if a consumer called pwm_put() twice.
> @@ -2038,7 +2039,7 @@ static void __pwm_put(struct pwm_device *pwm)
> =20
>  	put_device(&chip->dev);
> =20
	/*
	 * module_put must be done after put_device because
	 * rust/kernel/pwm.rs sets chip->dev.release to a callback in the
	 * provider module, so the module could go away before the release
	 * callback runs.
	 */

> -	module_put(chip->owner);
> +	module_put(owner);
>  }

I don't think this patch is urgent, so I'd take the patch for the 7.6
merge window---the pull request for 7.5 is already sent. If you see a
way to actively exploit that, tell me, then I'll send it to Linus
earlier.

Best regards
Uwe

--iphjzzer4jera2n5
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsmgqkACgkQj4D7WH0S
/k5lBgf/SzULuJGWO4C7NU+t4lltGJLKj6rBVW5jHtROk30+P1v/TJCBCLiDfRuK
EjVz3R+emqwIPjSlKb2+xUeEk+GdeWmzHj7zS3zrbljjVZS6Ubnm+O/22xWwfiOY
6IjuicBGD+TLYPaFDlddLADkjFchyvHZz4+ZjxfaZUO1CiH0LfRiZv7l28G/C7Ju
1l09/rwic7J0Q5zG7unxj1+y6rRvcJG9Vt7b9EJsQdJwKAVFSrxVv93XUTe7YWHU
EGklGrGizF+9FL02NEMF1O0fNHPpbK2Szwua/Uh/DEzkzUnMRQnA/dS6ONa48sCb
k8flcog/lx5jUkTtzJKq1TarpIC7xQ==
=nNg6
-----END PGP SIGNATURE-----

--iphjzzer4jera2n5--
