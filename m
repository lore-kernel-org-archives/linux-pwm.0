Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067307;
	b=1YFvdF1CRc5i9mMiq1tOHkfEVDnymmSjqDn4DDEYb5DKFCTj4jfPhw8tNhU4zkwOdvVI
	 qkkec9chWfcierovtgtYNdkGRVcRLaEWBzRZVRuicOhmM0vLntnQFpveWr2EHbK/F7dXI
	 q/XatyGaFkt0LalI2YiFz7WJgxvowLsZ5Hsus5J0EPP+ylTJ6LoDdCNu6f8epFtYGizn9
	 XbJRrDAbZPfGByqoG+jS8GCgbal9FqtKCrkQ/fveMW/3/cjcCeZRY/K+RPa9lOisEKhoD
	 haidH5sEkvBq8wvvp3jCH2RpwnTJmXrUxQboBGUSadUTvi6gw4bdqQ7zdkr/D/zLrfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NmwGvl6slOhM7VRioQb0ikxx/7vqTeDsStvXmVyOPf4=;
	b=ZpzEaU12kReTqldnBGfnW5J5+feRfY3YQvKfpPvTMdtnMO8e6feOmu7SA7gEentOmu/g
	 UcnF5j2PUYvlLAbdJFT8Ad+75UVPqBmSVgBxX6b+/iR9KioToz8hSPX63n+Wvu/VhRhrI
	 j3c3VAHhSwmoQ3854c64Go7ANpe4g6Jr2ksgQxY89A9v8QGVYetXPDMkLbUfHTU8fpPbf
	 W1zyEt6DzKipwECKtdjlg6TTZ5rI1VDMXIEm8+ctsHGn+WXU/C9+mxC342/CZPqhZcvLV
	 rlFTjaLbQFzc4KvHMFfIPXj5YAOTa4niG631KQN8QDVCl384wuHDl9UgsGXna48dreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3FzupRU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380FE606A31A;
	Sat, 12 Dec 2026 09:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3FzupRU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E8A1F00936;
	Sat, 12 Dec 2026 09:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067306;
	bh=NmwGvl6slOhM7VRioQb0ikxx/7vqTeDsStvXmVyOPf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O3FzupRUu4TrpgHsOtSU3ui7hc7Gr0BnSvgGKgJivna6xWCqZruiAmULjvaPP38V1
	 TvZPvg5VmMDkil3T6Cd0VL/foCYzmTXYaaAF+ZVDRGs1PJQ/WX6Fgzq8Jq3JCffwei
	 TCjszARO2BYDtIwIlpboCZz91qVanScdgnR9aYrXrOJPB1W3TS8ohefYzyK5g/qJjC
	 HkeCqRGu7SYE4HCyQuW+/NtDk3gR5FCgizICCWI8NZWyR7LccBH8ltyfmRa8SV7Edv
	 Y/H9X8HAsPAKWBBVwnZvI+MNbNv5soa2thEZl6IlJSsSpA/eCGNek+cgzgEHIh2zaK
	 DDw692mS4dmcQ==
Message-ID: <sashiko-outbox-265270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261212091332.2885891-2-damon.ding@rock-chips.com>
References: <20261212091332.2885891-1-damon.ding@rock-chips.com>
 <20261212091332.2885891-2-damon.ding@rock-chips.com>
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
Date: Sat, 12 Dec 2026 09:21:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: pwm: #pwm-cells description contradicts schema in
  rk3576-pwm
--

commit db8b82f2ad100569974f83abf50bf2e4b20303d7
Author: Damon Ding <damon.ding@rock-chips.com>

dt-bindings: pwm: Add Rockchip RK3576 PWMv4 controller

This commit adds the Device Tree binding schema for the Rockchip RK3576
PWMv4 multi-function controller and a MAINTAINERS entry for Rockchip PWM.

> diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.ya=
ml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> new file mode 100644
> index 0000000000000..879dd860d4e67
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
> @@ -0,0 +1,121 @@

[ ... ]

> +  "#pwm-cells":
> +    const: 3
> +    description:
> +      Makes the channel a PWM provider for consumers to reference. It is
> +      required when the channel generates PWM output and must not be
> +      present for any other function.

[Severity: Low]
Does this description contradict the allOf schema below?

The allOf block only requires #pwm-cells when rockchip,pwm-mode is absent
or "pwm", and permits it for other modes so board device trees can override
rockchip,pwm-mode without deleting #pwm-cells.  Dropping the prohibition
keeps the description aligned with the schema.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212091332.2885=
891-1-damon.ding@rock-chips.com?part=3D1
