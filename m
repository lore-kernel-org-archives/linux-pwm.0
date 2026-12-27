Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414989;
	b=IwwePskxFr7wjd4gTkMPY+XmJGOjhl5A8g/wpzG+GKGg/q+RB45FiPN6jE4bKdA6wkK2
	 VXTFQL5qjrKW2wp6Rpm9Nufk5w8T92avt3abEiCNBATQSUjiIEBRUOJiZ6h96yXUb11ml
	 27cUIBqdrHbGh1RjSXeufwBtnSB7COnDlgF/7Xy8xx5oeESGrGXGj0pSpnc6g+0em/v5l
	 kVKd3UE/Kh7++SlWNa3FQ6qc9aF09cwDTsiu+kDHhmg4zzHFZk2vb2j1/PuP0k3VBQisC
	 S2nve7pvacyPgwZ3RsyX92hUaHyjzXK0qaMQNUEpoC5ccgQkDLpfvODPTx2rRAx4Zsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414989;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0V3KcbwN4YWqZhj8K1JwdNsQN0sZ4pxlACw8yb18gHc=;
	b=Fd5DwBQCe3nK+6tCagDVJTxiO5YxJ+wxd0wzUJuPjHodTQvsj7ZgE51RpqLuoXPA+uvd
	 lMUB+ktDJ2i5bbHbhDHnsgCGYiYJhq88qo5miTg1sCOEDZPqGkhFqpaiINoZTJH6SpDus
	 8W4mdPXFDI0kE+ExI5Rg0ErGP9PcQs4poCxGmwhhi+3BxyTckGn9Ykb0CcY+0lLtH3qYj
	 I38Mn6Xsfd63X2jcs5mk1wH8ufniOph7pzObkAKD8TC5Q/l+jJ/tUiejGIvWtR6qIX4ck
	 bxeoT4vuVWRxOtPsazxDWwFrLhpTKXHeK3GESZvafbUG7EHsm2NGfljn4sLjG+/YyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChJJyIcv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AAD606A31F;
	Sun, 27 Dec 2026 23:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChJJyIcv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9A31F000D9;
	Sun, 27 Dec 2026 23:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798414988;
	bh=0V3KcbwN4YWqZhj8K1JwdNsQN0sZ4pxlACw8yb18gHc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ChJJyIcvGVR/XwrGU5OwgpO/lWhz/ve7d6i/b25IjbxQFrIgknaKFResFGTI+Kbrn
	 90RuKa6a4AXtFoFAhoJNYJhrHza0IT6Qr2ADYXXyy/1tqNbCZyrUZ8iRU7QJ2Hx2Pq
	 YORhQ3Nwj/c3WEF96i5p7vIee5LxX1is/dNYG7oxtugX3wIGIJNXZopiv+RUEXulVW
	 +p3x2XSB+rPoNrif222FMkN9EV/6MxtOmd9nh8m0s6GwZ9DqqzIE5bAnd6TKsy0D+l
	 PDMHoq4ttBEFUbmBgq8ymYVMAvDoWsQDFWyxK8A3jX+4TvE1MItrmAD5skeoYZziHn
	 sC4Ab1hICowQw==
Date: Mon, 28 Dec 2026 00:43:05 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: m.wilczynski@samsung.com, shyckless@gmail.com
Cc: linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Miguel Ojeda <ojeda@kernel.org>, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v5] pwm: Don't read the chip after dropping the reference
 in __pwm_put()
Message-ID: <azGhf8TPpW4fqlHb@monoceros>
References: <20261225-pwm-v5-1-6d77a02b349e@gmail.com>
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
	protocol="application/pgp-signature"; boundary="zcnsekw7xwunsb6b"
Content-Disposition: inline
In-Reply-To: <20261225-pwm-v5-1-6d77a02b349e@gmail.com>


--zcnsekw7xwunsb6b
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5] pwm: Don't read the chip after dropping the reference
 in __pwm_put()
MIME-Version: 1.0

Hello,

On Fri, Dec 25, 2026 at 03:25:00PM +0000, Suyuan Wang via B4 Relay wrote:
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
> Reported-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Changes in v5:
> - Add the two comments Uwe suggested. No other change.
>=20
> Changes in v4:
> - Go back to the v1 code: read chip->owner into a local before
>   put_device() and call module_put() after it. v2 and v3 called
>   module_put() first, assuming that the chip is always released by
>   pwmchip_release() in the PWM core. That is not true for Rust drivers:
>   rust/kernel/pwm.rs sets chip->dev.release to a callback in the
>   provider module, so the module could go away before the release
>   callback runs (pointed out by the Sashiko review of v3).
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
> I don't see a way to exploit this. A consumer has to get the PWM while
> the provider is still probing, and the provider's probe then has to
> fail after devm_pwmchip_add(). In-tree that is only possible on errors
> like a failed hwmon registration, during boot or module load. I don't
> see how an unprivileged user could make that happen, so 7.6 is fine.
>=20
> v3: https://lore.kernel.org/linux-pwm/20261217-pwm-v3-1-7b0fd5aed642@gmai=
l.com/
> v2: https://lore.kernel.org/linux-pwm/20261119-pwm-v2-1-fe761df4f272@gmai=
l.com/
> v1: https://lore.kernel.org/linux-pwm/20261119-pwm-v1-1-adeff0cc366a@gmai=
l.com/
> ---
>  drivers/pwm/core.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
> index 4c6d716e5fde..6d3d1a2d88cb 100644
> --- a/drivers/pwm/core.c
> +++ b/drivers/pwm/core.c
> @@ -2020,6 +2020,11 @@ EXPORT_SYMBOL_GPL(pwm_get);
>  static void __pwm_put(struct pwm_device *pwm)
>  {
>  	struct pwm_chip *chip =3D pwm->chip;
> +	/*
> +	 * This is used only once, but it must be read before chip->dev is
> +	 * passed to put_device() as that might free chip.
> +	 */
> +	struct module *owner =3D chip->owner;
> =20
>  	/*
>  	 * Trigger a warning if a consumer called pwm_put() twice.
> @@ -2038,7 +2043,13 @@ static void __pwm_put(struct pwm_device *pwm)
> =20
>  	put_device(&chip->dev);
> =20
> -	module_put(chip->owner);
> +	/*
> +	 * module_put() must be done after put_device() because
> +	 * rust/kernel/pwm.rs sets chip->dev.release to a callback in the
> +	 * provider module, so the module could go away before the release
> +	 * callback runs.
> +	 */

@Michal: Is this accurate? I wonder: If put_device() drops a reference
that isn't the last (and thus the release callback is supposed to run
later), can it happen that module_put() drops the last reference and
thus the registered release callback points to potentially freed memory?

This concern is orthogonal to the fix in the patch under discussion, so
I'm applying it to pwm/fixes anyhow.

Best regards
Uwe

> +	module_put(owner);
>  }

--zcnsekw7xwunsb6b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxooYACgkQj4D7WH0S
/k6J9Af+Pws1H21JpOciQekQWTTU6HuaUGqiqMXqlM4WPa028xtre8vSnKUYx5Lb
suRFkrOJLHmoRGeMM7r5kuvHlm++EwXqZb60GgCUNyxg8vmEaVEO7cnRyclBE/NP
6AzqxMVncoVundF4xOtfhOGsek37nujkPLzsWI5RQoqLhuxHdSPxDaHptYoX7UGO
pkQnjvT0mDi16nyKqPbUkX1YJk2ClRWUPFV3mQbwlAUGbNNC8tMHlkXkUY4MNbHU
RFTQpzL2MGrFlQ+xwUCzTv8pgTsXqA6k+Gqm13SoGhjq6OUU09Omb2CzW50JY12B
NpW/Mt3F/pIWFurny+O8UG3N3lfFZg==
=MZYq
-----END PGP SIGNATURE-----

--zcnsekw7xwunsb6b--
