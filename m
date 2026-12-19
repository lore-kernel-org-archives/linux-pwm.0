Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698277;
	b=WPWooJk4/Xgj1UT0iO2g+UzysXG4meR5LZQzHekOIzoQEIio7lIrL9Poq4Dxdf8Ql9wF
	 ffdi1JWAKuUf0odH6U38CBFjxqPGSwWkO2IflcMqOU23tqV+ogndnWZYF7ucLk+eSq5rb
	 fD5b1YzBOZ9fu2i7MTRKI/CvbwWVx6kpSakoVj/QFoX5XBqwbsTBo61/frSVy9TitI7Cv
	 9LxC/GOjHdvijIV2g2XlvfuYk5HxID0oqeqKS+ZNRLNerLuNETc2+EqFnI9XtHQFep3k+
	 2Qarp71se2Wh/EVUUqMmiTSGP/n7CoeXfZ3qluWWPRj19yfJxLTPAR1RyvHjallZDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=IlpDaE6kLsarW3YHFNq6rmMtj52r8f4HdPn9jVA89X0=;
	b=RaZvBoZgCvTj9dfeaFtZfGZP79JTxRbIiXLLoUjYsIcV6m9MO9W1JaaNdpy54rCVv6oE
	 fgAw0ULyFD+I88Dsvm4duKfYtZj4xVAPuRvQRY3Iz5pAmt3IDAQcFqyCIVhNqLKVALt6s
	 FRNbOyRgnTmZA8zTp4v6pnvDfCrVAvoDJmKDMfJuN6C5x6GO/OtdrNgZ8PtTbmrcLsGGb
	 w4fQFCA5OXIlFNgAvzf7/bnRWcr95tOrALmgW62vENJyPvMiGW5gVj7y7f+5rrfXQyXvb
	 uv5W1Q/ukx9uJd93igXpe7q35yTMg/DuGWk6yErtM4DUqQrX3sLlqAkCM3Kug3mAhtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMQmFktb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D3F606A32F;
	Sat, 19 Dec 2026 16:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMQmFktb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 034AF1F000D9;
	Sat, 19 Dec 2026 16:37:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698277;
	bh=IlpDaE6kLsarW3YHFNq6rmMtj52r8f4HdPn9jVA89X0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XMQmFktbiHLdoy4qDhxfEe4V0SSZXQt3EBcMMcMtzWQtglsvbvJ2jeJcunwRZIOLp
	 7ERbi3YblRcqZBzmPANXUeSyKhmtCZIK0+ZZsF3el8JnD5O4KHCamv3NtgXUZlYqWo
	 VaaIAw1eSfc9g/dnz4OMqyMiHwOpTRlYXYSvQ8KdcVslDh/xxrBAdpf+xC/aB9yUt0
	 +NK2qI0NTDjLIs/cbJd9dgS8s97+3jMANKDvL8tR5JH3eZksPGG0OjuSitMygxq7Dg
	 5sNUFDgbhRwgjVugrGuimxtPDW1XOyDFCQ1PwS187UbreQ1rcnc4QA9P35DSlujRjQ
	 Z9mHFmbzYN9Ow==
Date: Sat, 19 Dec 2026 17:37:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Charan Pedumuru <charan.pedumuru@gmail.com>
Cc: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, linux-pwm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6] dt-bindings: pwm: st,sti-pwm: convert to DT schema
Message-ID: <20261219-humble-colorful-boar-e9bb1d@quoll>
References: <20261218-st-pwm-v6-1-59852fded6cf@gmail.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261218-st-pwm-v6-1-59852fded6cf@gmail.com>

On Fri, Dec 18, 2026 at 02:41:07PM +0000, Charan Pedumuru wrote:
> Convert STMicroelectronics STiH41x PWM/Capture controller binding
> to DT schema.
> Changes during conversion:
> - Fix compatible string from "st,pwm" to "st,sti-pwm" to match the
>   actual hardware variant naming convention used across STi bindings.

"to match existing in-tree DTS and driver."

Because variant naming conventions are not really reason to change
existing ABI.

> - Drop pinctrl-names from the required list as pinctrl properties are
>   inherited and validated by the pinctrl schema.
>=20
> Signed-off-by: Charan Pedumuru <charan.pedumuru@gmail.com>
> ---
> Changes in v6:
> - Change maintainer to "Uwe Kleine-K=C3=B6nig <ukleinek@kernel.org>"
> - Update "clock-names" binding to support both single and dual clock conf=
igurations.
> - Add "maxItems: 2" and use enum-based validation for "pwm" and "capture"=
 clock names.
> - Link to v5: https://patch.msgid.link/20260629-st-pwm-v5-1-a93f2bfec38c@=
gmail.com
>=20
> Changes in v5:
> - Enforce stricter validation of the clock-names property.
> - Link to v4: https://patch.msgid.link/20260625-st-pwm-v4-1-958d7d6bdf39@=
gmail.com
>=20
> Changes in v4:
> - Fix compatible to "st,sti-pwm" in examples.
> - Modify subject line to point to the correct YAML file.
> - Link to v3: https://patch.msgid.link/20260625-st-pwm-v3-1-ace9bff88529@=
gmail.com
>=20
> Changes in v3:
> - Fix compatible to "st,sti-pwm".
> - Drop pinctrl-names from required.
> - Modify the commit message to explain the changes made.
> - Change maintainer to "Lee Jones <lee.jones@linaro.org>".
> - Link to v2: https://patch.msgid.link/20260618-st-pwm-v2-1-c792d5795ce2@=
gmail.com
>=20
> Changes in v2:
> - Add the missing interrupts to the required following the old binding.
> - Modify the commit message to explain the changes made.
> - Link to v1: https://patch.msgid.link/20260613-st-pwm-v1-1-458c2c89709a@=
gmail.com
> ---
>  Documentation/devicetree/bindings/pwm/pwm-st.txt   | 43 ----------
>  .../devicetree/bindings/pwm/st,sti-pwm.yaml        | 92 ++++++++++++++++=
++++++
>  2 files changed, 92 insertions(+), 43 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/pwm/pwm-st.txt b/Documenta=
tion/devicetree/bindings/pwm/pwm-st.txt
> deleted file mode 100644
> index 19fce774cafa..000000000000
> --- a/Documentation/devicetree/bindings/pwm/pwm-st.txt
> +++ /dev/null
> @@ -1,43 +0,0 @@
> -STMicroelectronics PWM driver bindings
> ---------------------------------------
> -
> -Required parameters:
> -- compatible :		"st,pwm"
> -- #pwm-cells : 		Number of cells used to specify a PWM. First cell
> -			specifies the per-chip index of the PWM to use and the
> -			second cell is the period in nanoseconds - fixed to 2
> -			for STiH41x.
> -- reg :			Physical base address and length of the controller's
> -			registers.
> -- pinctrl-names: 	Set to "default".
> -- pinctrl-0: 		List of phandles pointing to pin configuration nodes
> -			for PWM module.
> -			For Pinctrl properties, please refer to [1].
> -- clock-names: 		Valid entries are "pwm" and/or "capture".
> -- clocks: 		phandle of the clock used by the PWM module.
> -			For Clk properties, please refer to [2].
> -- interrupts:		IRQ for the Capture device
> -
> -Optional properties:
> -- st,pwm-num-chan:	Number of available PWM channels.  Default is 0.
> -- st,capture-num-chan:	Number of available Capture channels.  Default is=
 0.

=2E..

> +  pinctrl-names:
> +    const: default

Drop this too, in such case.

> +
> +  clock-names:
> +    items:
> +      enum: [pwm, capture]
> +    minItems: 1
> +    maxItems: 2

You did not implement my comment. Above allows any order, which might
have been implied by old wording, but not really looks like implemented
in DTS.

You got my comment, you implemented it and you got review. Then you
invalidate it because slop machine told you so? Honestly?

Best regards,
Krzysztof

