Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011760;
	b=QbJ0C7MK8qE9hGJJ5G8wNqrembz51dc81k06J9HOHLA2D5XDPTSrc05eWlQJ1bjyBFt4
	 LHMdvIRrkSa7f+BKlwBHpr4WfvWekxZHk1NlmneRQjEHPiHEW84JxfnCOUsqmmHyj3eTR
	 1F+/nBXlsNGx729uaEkhmHDgiQnfVPtQpKcui3pyYnAtWmFu4Skwx/r55XbldL8GEB8FY
	 uvUD40IKVZH30jCFV1gVi23ZpwGlR8Shhpuf1s3JVst4dLkSYXts4duJV9TBS+y3V+dQQ
	 fh2KrP+8iLsgKtkb41rchJjuRM3mlYpKcP9x0HyO31yTzlBGm9Y4lI8Fz1RUaqn+BCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011760;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3TjBS6FPgkCSQx5aqDxNscOK56oDxnxpv79DEntJdVs=;
	b=aF8/1dqS74QXJ3KA9d1guFhl1r6+gbzYpM7sbkzRa0xScaICNED9PLwzDC0GeCjdLgaC
	 Lht2BRa2UUIAKsyZE6jE7+JK50QGZhd6jFDG5Rv/QUkd8Q5IhuTVoRM3OxL+LK4U/hAxV
	 13LfGAcNExjrBmaM/r5RGerZOGo5uZUXYfefLeb59C8inpv11azgLDTxkhprKzIJO2rJ3
	 QgmV0GdB5kE51/7QnJ4GS5HzPe+sOa6ABKErL4hmqy/0JMLcaqb05V8cjnt9Y9y7DPzb+
	 dHyRttOVn0cioDfO851gUyQFU6ar72R77YIEygXxw6o06Ec9iQcBqRXvTp5TV/lCxJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V09leNJU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28039606A31A;
	Fri, 11 Dec 2026 17:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V09leNJU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392EE1F01562;
	Fri, 11 Dec 2026 17:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011759;
	bh=3TjBS6FPgkCSQx5aqDxNscOK56oDxnxpv79DEntJdVs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V09leNJUH4B/EPYOjwUN8k3kkE3B3L1bhfWDKcTzojNkTEgcaNttSTXoRQ3JAvaR5
	 eFdIna/VwhMegYcp85Qw1hWAii75xNj1QlFVEGU+wiKq1hBVWAjjYGBhGXv5vECwVm
	 bLigYs6hYDMm4YX8vZEBx29iYcku+VzVncBHZrr8PD6WYusQcbBttegxG4KQR6Gm99
	 pCKQCI78eHQRTVktUstoKzmqTkIw8Nhn8Aia26hHRiNLm2WBEIceqW31nzU9J4nEor
	 a+htiXJg6cqVBjFTt5Df1f5RugbshPGpp067zPidGky+CbGKG96NJclmiUaXd7o9aI
	 RD9Fjr4Lw0TMw==
Date: Fri, 11 Dec 2026 18:55:57 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: shyckless@gmail.com
Cc: m.wilczynski@samsung.com, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] pwm: Drop the module reference before the chip in
 __pwm_put()
Message-ID: <axw4N9dR4CE2KnI7@monoceros>
References: <20261119-pwm-v2-1-fe761df4f272@gmail.com>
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
	protocol="application/pgp-signature"; boundary="j5oo5w3cptszvc3j"
Content-Disposition: inline
In-Reply-To: <20261119-pwm-v2-1-fe761df4f272@gmail.com>


--j5oo5w3cptszvc3j
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2] pwm: Drop the module reference before the chip in
 __pwm_put()
MIME-Version: 1.0

Hello,

On Thu, Nov 19, 2026 at 07:28:02PM +0000, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
>=20
> __pwm_put() drops the chip reference the consumer took and then reads the
> chip to drop the module reference:
>=20
> 	put_device(&chip->dev);
> 	module_put(chip->owner);
>=20
> A consumer takes both references in pwm_device_request()
> (try_module_get(chip->owner) and get_device(&chip->dev)). The chip's base
> reference is released by pwmchip_put(), not by pwmchip_remove(), so a
> consumer can still hold a pwm after the provider has removed and put the
> chip. When that consumer finally calls pwm_put(), the put_device() here
> drops the last reference, pwmchip_release() frees the chip, and
> module_put(chip->owner) then reads the freed chip.
>=20
> Call module_put() before put_device(). This is safe because the chip is
> released by pwmchip_release() in the PWM core, not by code in the
> provider module.
>=20
> Found with a static analysis tool and checked by hand.
>=20
> Fixes: 4c56b1434b81 ("pwm: Add a struct device to struct pwm_chip")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Changes in v2:
> - Call module_put() before put_device() instead of reading chip->owner
>   into a local first (Uwe).
>=20
> Compile tested on x86_64 (W=3D1 and sparse, no new warnings). I don't have
> the hardware.

Heads up: I tried to trigger the issue and failed up to now. I added
printks to the relevant functions (i.e.:

diff --git a/drivers/pwm/core.c b/drivers/pwm/core.c
index 4c6d716e5fde..abebc5196fc5 100644
--- a/drivers/pwm/core.c
+++ b/drivers/pwm/core.c
@@ -1612,6 +1612,8 @@ void pwmchip_release(struct device *pwmchip_dev)
 {
 	struct pwm_chip *chip =3D pwmchip_from_dev(pwmchip_dev);
=20
+	printk("%s: dev=3D%px\n", __func__, pwmchip_dev);
+
 	kfree(chip);
 }
 EXPORT_SYMBOL_GPL(pwmchip_release);
@@ -2036,8 +2038,12 @@ static void __pwm_put(struct pwm_device *pwm)
=20
 	pwm->label =3D NULL;
=20
+	pr_warn("%s: call put_device(%px)\n", __func__, &chip->dev);
+
 	put_device(&chip->dev);
=20
+	pr_warn("%s: call module_put\n", __func__);
+
 	module_put(chip->owner);
 }
=20
) and when I run

pwmset -s 5000000000 & sleep 1; echo 40001000.timer:pwm > /sys/bus/platform=
/drivers/stm32-pwm/unbind

I get:

	[ 1404.953584] pwm pwmchip0: Freeing requested PWM #0
	[ 1408.959739] __pwm_put: call put_device(c2878000)
	[ 1408.963200] __pwm_put: call module_put
	[ 1408.968766] pwmchip_release: dev=3Dc2878000

I suspect that using /dev/pwmchipX takes another reference. Will test
using an ordinary kernel driver, but given the time that has to wait
till Monday.

Best regards
Uwe

--j5oo5w3cptszvc3j
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmscOSoACgkQj4D7WH0S
/k5Nnwf9Hi6fh9cEDtkWfVs2byyXEQgTgfWKhGcgq+5sWn588h9SsGwh5BCjDHGw
YnvaQybxndjUjC9oYeCJwECVJ8nnN2PSb40AvluLZt0k9cjrfPJx2aQIE+nHnaAq
4k3F6gTcgPjDoRlFiN9/eeTvMhz8AE6n22BiT5/+08gzZGzpgb87H47AP+l4eskC
ZQsZyhwTATj/RU4pbd+vtSiysJqBAcT9Wc9p4Ok7ScbRFpkBxQOWe2ut5aoCl/vY
pyBb5/r8UVz2/sN3vJVsrq906ZM0qlxh5tZv0UhiMJlsNDkhkZrSw2T2kNHqYmf1
r9RRyfxxfQcODTu0OM5MfmFFiYWF2w==
=i3SY
-----END PGP SIGNATURE-----

--j5oo5w3cptszvc3j--
