Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027670;
	b=XRa9OuUauFuWoYfLgLGDTL7dF2oYfgWyelNWhM1JKUKmnzNem4054qLB9ZlGDD3pt7UW
	 aSCf3TRsssNzpJtepiE5blGaUEk8RXfYuAqRtGLJFAO1L13aHsrLlN8yfCZJOMBxWZPXz
	 iNruM9ElKXyrPwwAGJPHLa2mHrTqlIDOLcdqd2uiFbQXuEQgJJ1iyfpgaxJO6E1SCIeqN
	 W9agDT7zeEOtTCkznMDp+DW2+OZ8BCeL1hR3063DZjCWDpIS9DGem9Q8xYY2P9tV6Y6vQ
	 Jr03TWYyu7jdO1+CBuBTekH+KFYn+bpMVDBqs7vRsjqtHwzfIyQU1ISTV6OG7T8Jwpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027670;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jSVUM50IIZFvouJ2zVUm3aywu+6w9ByZEZdUkyG+H8M=;
	b=iuNYolUxIqikVPmk/ng43PfjH+Z2wPdZMw25wwEbODaOBtz+EF8b1/K6+a0cdNVkmylZ
	 LxiOk7QNgblKgRTKNf3qFSVqLdoiC9o3hPVIAK7Zm/sktaikuB1TE/oK2mQ7LP+bdd6a/
	 q6aJ8p4OCI6sXH4kLkonT+Vb/nGaybMHIgZ/SBGtVpqslNJhjhS+RRLqqVfS5u+hZuNMU
	 UwxTYBZIjTvEfGNXnbxAUdOjmCrYICuSpo4fyQdCiRXF5v4TgTuangmNoYHMI73gmWSKc
	 S4pB/VtNQg4mvFvx6yOtnlAO8yCA5W/4QoulBv0gbGywJfSSETNqo9l6Oi3paC1KmsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghYHisx3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 2946A606A335;
	Mon, 30 Nov 2026 08:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghYHisx3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1040D1F00897;
	Mon, 30 Nov 2026 08:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027669;
	bh=jSVUM50IIZFvouJ2zVUm3aywu+6w9ByZEZdUkyG+H8M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ghYHisx3jA7hkSrKNqY0MfAIzpYe9F3E+esVwnG/AtnNobR91e9SJc1WcEBfTI1ix
	 nlEHqXAZ03zKnki6yTeyQ+RlZdcLsIoYKpSBw8p8f763nrVQZJ+PImO5N/GeDks3cy
	 QQjVjOFGMnhYSwuo8iv1xtYOMKVwqKL18ZwgVE9d8GfGmCl6z7qMZIQI/ykyZx3lnR
	 MQDApJHflsnGvBpo1VxY0ZE9WCkx7nFYd2FaOBrU3oxOygeDkLMRpMtkz4d1M70rxs
	 iGChiR/UqKBxAWpgW0PBcf0IF8aeiEukfyOXhBEX7T2yspzVAaeOTbCPd9p+OFedO9
	 NGm6h6bDIfAgw==
Date: Mon, 30 Nov 2026 09:34:27 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: xianwei.zhao@amlogic.com
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, Junyi Zhao <junyi.zhao@amlogic.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Alexandre Mergnat <amergnat@baylibre.com>
Subject: Re: [PATCH v4 1/4] dt-bindings: pwm: amlogic: Add new bindings for
 S6 S7 S7D
Message-ID: <aw00y9WBIB2ZnMcR@monoceros>
References: <20260827-s6-s7-pwm-v4-0-d28a2015177d@amlogic.com>
 <20260827-s6-s7-pwm-v4-1-d28a2015177d@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="ltxi6tac5qrjy357"
Content-Disposition: inline
In-Reply-To: <20260827-s6-s7-pwm-v4-1-d28a2015177d@amlogic.com>


--ltxi6tac5qrjy357
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 1/4] dt-bindings: pwm: amlogic: Add new bindings for
 S6 S7 S7D
MIME-Version: 1.0

On Thu, Aug 27, 2026 at 08:40:10AM +0000, Xianwei Zhao via B4 Relay wrote:
> From: Junyi Zhao <junyi.zhao@amlogic.com>
>=20
> Amlogic S7/S7D/S6 different from the previous SoCs, a controller
> includes one pwm, at the same time, the controller has only one
> input clock source.
>=20
> Signed-off-by: Junyi Zhao <junyi.zhao@amlogic.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---
>  .../devicetree/bindings/pwm/pwm-amlogic.yaml          | 19 +++++++++++++=
++++++
>  1 file changed, 19 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml b/Doc=
umentation/devicetree/bindings/pwm/pwm-amlogic.yaml
> index c337d85da40f..93fa97f4011b 100644
> --- a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
> +++ b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
> @@ -37,6 +37,7 @@ properties:
>        - enum:
>            - amlogic,meson8-pwm-v2
>            - amlogic,meson-s4-pwm
> +          - amlogic,s7-pwm
>        - items:
>            - enum:
>                - amlogic,a4-pwm
> @@ -45,6 +46,11 @@ properties:
>                - amlogic,t7-pwm
>                - amlogic,meson-a1-pwm
>            - const: amlogic,meson-s4-pwm
> +      - items:
> +          - enum:
> +              - amlogic,s6-pwm
> +              - amlogic,s7d-pwm
> +          - const: amlogic,s7-pwm
>        - items:
>            - enum:
>                - amlogic,meson8b-pwm-v2
> @@ -146,6 +152,19 @@ allOf:
>          clock-names: false
>        required:
>          - clocks
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - amlogic,s7-pwm
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 1
> +        clock-names: false

The clock doesn't have a name? It's fine for me to keep as suggested in
this patch, but maybe it would be cleaner to state a name just to make
it easier to match to the reference for a human?!

Best regards
Uwe

--ltxi6tac5qrjy357
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNNRAACgkQj4D7WH0S
/k6cPgf+IPU1Dh1CByuZ5tM6tH3lDv9h/WNAq34eEaDgxTz1HNKUSVcGKzJTa9gu
pzfD4VPwm0nYN5Diuavljnx7VEp/jOJeZtaQtwl6HjN+s7CnXSp4BEt8Y963vM+Y
QHndQzLGMt+Lmlxpedl3opG03Bq+B2iM2I22L/2fFt4R2ptlwK5KUyHo1x7YP65y
ld352Oq0upiSheO36nySDLsq8Gr6gVz/XEiwqp5gP6piFHtxS0nPjeSTSfq84/bo
mTyo0jpqW3gu/YKGnhDi+txaSHm33GyaH66ipV4ne6j2xt6V6Ht9A05BhUpTp+so
ocgFRmq4ATmuHgntJMetLcwuEad7SA==
=TqpB
-----END PGP SIGNATURE-----

--ltxi6tac5qrjy357--
