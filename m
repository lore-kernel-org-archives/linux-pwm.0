Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287363;
	b=DCcLfKof1fGpGaXH1dzpEwVlRG9exIigoNuTyzi479tCkJn54K7B8yUGF8iKcClbc+hX
	 d3toPX0XbnLHApA4OSPZGJhdLuRSEd3j16bOuM2P0c5t4221rjDPXcgiO9elryepqPUnB
	 Xz2sjuy1iOlfL5M6TzDmLLMKjO5BzLRFKztHUWiNh8COT+pVHAxYyx4dAN6Ly4FRen1pg
	 WaUNfoalImPbyhjdTqxJ9VsjrqsT7JBz5daluhlD6YVqJWA1wFiaTRgLZ0a4VM10/SUuT
	 8ltr00Kvh7paupzoS5dYBsZJuw5U+CbmklVZmOa3b1nZT+1mES5rBZ6HxD5QTTD4aZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287363;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H80eyxRUWeDTeVUZgKtyyC7ZdTSuZHvkkoeO95mx6aI=;
	b=axNogqaPwmnebsFr8uE2yBU7KrUVi1Wld98UNNUKBVhkAhHC4H89QixlD9i94pK1GHA3
	 yKrvqxq4Ws1k9zhZF/E+heyPE8AEQsoriBUyV3XqTyULwVDbfKD/B1yBM8DbJWh6z+RWB
	 c/h0e8y50ZcD2S7eDJ9RU1H9nGe9uqLGrW79jnsIAHlLTKSvsBBdstf/iRQzYraEiZ44z
	 DscQPIHpRbUi0sb+U05qnbWmDSVck5I8wxArQ8RQQScyNJDPdjxzNzC/07yIqp3hC5r8s
	 UwTRSvyjnzJGzOuEyeUK1cdsaqoK13oCj+hI3m52VqvdFyoiAb3V2A0OmCq8gV0AQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIYPNmxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CC1D1606A322;
	Thu,  3 Dec 2026 08:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIYPNmxc
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E31261F00896;
	Thu,  3 Dec 2026 08:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287363;
	bh=H80eyxRUWeDTeVUZgKtyyC7ZdTSuZHvkkoeO95mx6aI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dIYPNmxcC3gxBaqoqVWmfp2jGbZTTMB0yRppC3SHjdJIRN37E1SlHBT8b4z2JBMHg
	 +8rEs/8zKkat8T2lC48A8h+e+yGMCPHKYXNd8Het/dc3ncZLnJeODfgJtFcS+hIt5v
	 eO+o8A6qlHZf5mrhl0yZxppjuoqO4h25YRB2x3okuVGWR991vNN0MJaRTtCzh5gEm8
	 sXypmhz/krLzg4bRU0ewGqfWMqXVFt1x6buLiTQ/1BzDh2tiBwRacJ/AHSXPP4zsIx
	 A4rkiHX7kIqskglRsgqjNY6ew2Z3lFm5GD6RtWkusRDZPtvzJNi/fsnuM4HMFRvt7j
	 RKelUuj3qx+Rw==
Date: Thu, 3 Dec 2026 09:42:40 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Christian Marangi <ansuelsmth@gmail.com>, 
	devicetree@vger.kernel.org, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-pwm@vger.kernel.org, 
	mfd@lists.linux.dev, Rajeev.kumar@airoha.com, upstream@airoha.com, 
	Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Subject: Re: [PATCH 2/3] mfd: add Airoha GPIO system controller driver
Message-ID: <axErH3IMK3iNrQt9@monoceros>
References: <20261201194434.3132187-1-john@phrozen.org>
 <20261201194434.3132187-3-john@phrozen.org>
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
	protocol="application/pgp-signature"; boundary="k425x4kfgfweoac2"
Content-Disposition: inline
In-Reply-To: <20261201194434.3132187-3-john@phrozen.org>


--k425x4kfgfweoac2
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/3] mfd: add Airoha GPIO system controller driver
MIME-Version: 1.0

Hello,

On Tue, Dec 01, 2026 at 08:44:33PM +0100, John Crispin wrote:
> +#include <linux/array_size.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. I work on removing that
header and <linux/platform_device.h> already gives you of_devcie_id, so
you can just drop it without the need for a replacement.

Best regards
Uwe

--k425x4kfgfweoac2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsRK30ACgkQj4D7WH0S
/k4XLwgAtyrAnkbnnc00BrJvoHIFvuW14IASwxlIBM47VN7La269KlGVtd9/lBCQ
pc4EmoSxVEcD24xmfyZ57AEKsa7RpG1yq+ZNOt9oEkg3J3fjShOBnWBlZbzW2TGz
4BGlTHcIqzlscK9rFppMnxlRnZHU5K8OH+Wq7zuc7j2ajxS3/ewry/e/1+qtepP+
xwS+fHT6asIqsyRD+HEJ9Hl4/OK/GA0bzPkq3tINbLJBh19jStfp2i9rxQRc9Cpb
KOWNHRPK1gvq1GKc5zbqkY5cKHOQ9vHIsDh9cCOqeXkliI2b7LrLaVJ//pJGUFHp
pBt2hFoRLxHRZx51DzZfM/5vv3MdBA==
=GI+1
-----END PGP SIGNATURE-----

--k425x4kfgfweoac2--
