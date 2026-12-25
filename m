Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192301;
	b=PNX+ul9eHPFWWYK1REi7kXIO84wqA6JObMsn7O1C+zwOf1O+rZncslYnEQeQpLoc8n4i
	 ZH9K/SDlF9yK000v6eEBAumwyVt1dtqvi1CQgpvQ6HWcooWovI/AUwdZNftgY9Dodxkkj
	 J2FkCqumV/Ms5U4Tpm9IlRDDpopSzzJww+ktOjkSNNg2Rf9RNFpmmz11N1JzJDCsPhM6q
	 cTXX35GBI5/yevn+1K3TAbkT7vyLGue9P2zso8dx17E4uaYn52eQsI7WUpfWKVVgdcdgX
	 9dttELUq/bACdAGRzV5x9afI4dSZr6HwcAkhAGIkHgqUdrv36eqOk1GgIoTeVC/MdPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BZiqLB0N8PJaYiRmUIL26azYHZOQFAEGe6zltZedhV4=;
	b=wqXNpsERK5BRP8q7NhWsemfUwJEClj7Prp76/UAURR233ShPzKnrecGChuPv9GVl8lHA
	 l+GoAB/nK35NgkCOU/sOHP/O/eD/rk5MHbPWahlXTMq8ZHl2oq7brU5rM5CwUIp+rLLH/
	 aCShzVWu7aghhtJfkOKq5DATIc8vHUEI0j1SLbZ6gF4epCorKyYwxHU2MJj1XA28N0Fhq
	 56WcFMW0Hnb3TiEN3z9hyMvmsxiggLsfx+VTLvR1tHFo6RWyp8AeJkx0ee6mhYiUgTfoJ
	 vOcIM7s8YG+KHtm8asHFYyner5PWl13ClsguKV1gd2eD8JD5Y3PQ4sa9Fk5tF1bwzbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7Kzn1wR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A60606A32A;
	Fri, 25 Dec 2026 09:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7Kzn1wR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566FD1F000DC;
	Fri, 25 Dec 2026 09:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192301;
	bh=BZiqLB0N8PJaYiRmUIL26azYHZOQFAEGe6zltZedhV4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U7Kzn1wRzj6BBYSk0lpBWgI6NXp0pXusStQqdeycXIm1vbIvkS4eJinOkYKtNZLhX
	 o2C0fdedcQHygR8sdTiXrq3h1oFZiuc/0p1UjigqrQaBuREQsfRqVtUHFYmip/PEbB
	 rhkgE8xSNuQ0Y6YIpWFEVamyLBJ2DzDD1dvfFjYRRZXhRsMMLCuRXQSLwUp1A+SGhH
	 rqFis8wGpMy7HQcRE5RQ1P3qMGk/ndnpHMdoBHaT/7J0JuZH0aJJCALMR/UA2HCK5k
	 Q5BH6oGqCeLYQeXVGrJl7qUudQ0j6a0P1FDhIrrloJS6wbPg81mqzPgLhtdPlxwqWR
	 1HUwsybCK4Akw==
Message-ID: <sashiko-outbox-288138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 3/8] dt-bindings: pwm: dwc: Rename snps,pwm-number
 to npwm
Reply-To: sashiko-reviews@lists.linux.dev
To: dongxuyang@eswincomputing.com, linux-pwm@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225094310.335-1-dongxuyang@eswincomputing.com>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
 <20261225094310.335-1-dongxuyang@eswincomputing.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 09:51:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: pwm: removing snps,pwm-number without
  deprecation breaks DT ABI
- [Low] dt-bindings: pwm: unprefixed npwm defined locally instead of
  pwm.yaml
--

commit 2dff73a915702a1e868e1c1b7a35e9ac25cab488
Author: Xuyang Dong <dongxuyang@eswincomputing.com>

dt-bindings: pwm: dwc: Rename snps,pwm-number to npwm

This patch renames the snps,pwm-number property to npwm in the Synopsys
DW-APB timers PWM controller devicetree binding.

> diff --git a/Documentation/devicetree/bindings/pwm/snps,dw-apb-timers-pwm=
2.yaml b/Documentation/devicetree/bindings/pwm/snps,dw-apb-timers-pwm2.yaml
> index 87a56ffed09d9..8b64f345f70bf 100644
> --- a/Documentation/devicetree/bindings/pwm/snps,dw-apb-timers-pwm2.yaml
> +++ b/Documentation/devicetree/bindings/pwm/snps,dw-apb-timers-pwm2.yaml
> @@ -53,7 +53,7 @@ properties:
>        - const: bus
>        - const: timer
> =20
> -  snps,pwm-number:

[Severity: Medium]
Does removing snps,pwm-number break DT ABI for existing out-of-tree
devicetrees?

This property has been part of the binding since commit 0f03bf300833
("dt-bindings: pwm: Document Synopsys DesignWare
snps,pwm-dw-apb-timers-pwm2").  With additionalProperties: false, deleting
it causes existing devicetrees using snps,pwm-number to fail validation.

DT ABI compatibility covers consumers outside the Linux kernel tree.
Should snps,pwm-number be kept with deprecated: true instead, like
snps,nr-gpios in snps,dw-apb-gpio.yaml?

> +  npwm:
>      $ref: /schemas/types.yaml#/definitions/uint32
>      description: The number of PWM channels configured for this instance
>      enum: [1, 2, 3, 4, 5, 6, 7, 8]

[Severity: Low]
Should the generic npwm property be defined in
Documentation/devicetree/bindings/pwm/pwm.yaml instead of this device
binding?

pwm.yaml does not define npwm, so defining an unprefixed property with its
type and description locally here leaves no shared definition for other
PWM bindings to reuse.

Per writing-bindings.rst and writing-schema.rst, common properties belong
in the common schema with device bindings only adding constraints like
enum: [1, 2, 3, 4, 5, 6, 7, 8], while device-local properties should keep
a vendor prefix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225094204.281-=
1-dongxuyang@eswincomputing.com?part=3D3
