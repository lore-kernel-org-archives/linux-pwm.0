Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812728;
	b=0XYULXNYw3T7nADh6TWJOIwGBG8356z4PYJkUoSj9yEHLlvnl0683WVsHCXH55OwF6V0
	 zd3sm7BWeMOAA/cIJwU0n+iGgdgrUqI6JcKaDF4ewN8GbiySdIRlFQHtmTtPbLWtWZZ7x
	 KVAzrShr4nXikVsVDizT/jBO8p0ol7Q8RjaOP4cxIsTNpKnJv4rY/F+auGzfnf7lTu9jk
	 quKPYYFYJiWYq1DQgvsQUU02PyS7v1NDY8SHtWthX65St1XOsnX/8jOWL0Vh7gyfJrkrp
	 XO0o1Y7kgNwCPP1hFkxn6PhJJtUANtqfP3AJTOTcRndGXwQghkQjqUcVphHBfRUMJwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/LK/+8jqso09EdcOGbSs6n2htFkDWsOU+MBSAyPlWB8=;
	b=QGLbzfpryt7fvc1LOb7pZ/hGLf7Y5nnM4H1nx5eg+FB1E+xYJFSbrBW6hR+yXalamy8D
	 IY40YuH68bHZSTN39z3D3DX4/MggmYrDgTrI8rcNn7dlr/12rf56iRsE7cSLsoEHzItc1
	 uUaePa7MpZncnvYhSmbx/+lclaHPrXtfeAWBgrwO5XcGJSn8n45kReEhMJmGJBpFTWQm0
	 Fpz2EpA+3gkLaMKPr0dKkU+oeXHubV6A+i1w7JlM8KkAZq8a8XB8/BdKfR3eKh5e0nos6
	 KoGER/q4qfqlYe9snKm4RRowfHrzEPFuBqp5feWSvCCMRjaTo+TqHXePAA+0mnG1GeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipXuIFEd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7050606A32F;
	Wed,  9 Dec 2026 10:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipXuIFEd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203091F0092B;
	Wed,  9 Dec 2026 10:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812728;
	bh=/LK/+8jqso09EdcOGbSs6n2htFkDWsOU+MBSAyPlWB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ipXuIFEdasy+CiXyrLaH8kOEzmgwtVvRK5xpkKJhejSVieROu1EwHCBmGcteU1iZ0
	 kSNVFmy1mvqUNt2UILdT72inu6NauiEqMQ/Qg6sq+537PM80E7yC0FBkZw1H2fXNry
	 SkY7xKd5dl68lxNsDg5wYyKPi5DfdzypyZ/RGApA1N3knjuMT+8J+UE+nsm5I+wj0k
	 UCe1KDzZNTuaP05B/Ra3HERH1Dkj9yxaIJrzsJBhvMU6ucYFlzfdMlEg/N7ncin4eN
	 kwZNF0VGHJ5bHIjSQbCYEKyzUJQc2lUH6RtAD4W/f63DEGYVIhyKpYfB/Rrc/oGKEV
	 TQn/cROMPKPJA==
Message-ID: <sashiko-outbox-258527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/8] of: property: fw_devlink: Follow clock nexus
 maps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Van Hoecke" <ernestvanhoecke@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-7-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-7-f3b591e01f1e@toradex.com>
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
Date: Wed, 09 Dec 2026 10:38:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] of: parse_clocks() stops of_link_property() on disabled
  clock-map target
--

commit af71d351d0c20f771664463bca1fab440995d917
Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

of: property: fw_devlink: Follow clock nexus maps

This commit switches the fw_devlink clocks property parser from
DEFINE_SIMPLE_PROP() to DEFINE_SIMPLE_MAP_PROP() so clock references
resolve through clock-map nexus nodes.

Link: https://lore.kernel.org/all/20260807-schneider-v7-2-rc1-eip201-upstre=
am-v5-0-8785f9531cf0@bootlin.com/

> diff --git a/drivers/of/property.c b/drivers/of/property.c
> index 7b1bbc04ec1c4..ce7c914a83440 100644
> --- a/drivers/of/property.c
> +++ b/drivers/of/property.c
> @@ -1422,7 +1422,7 @@ struct supplier_bindings {
>  	u8 fwlink_flags;
>  };
> =20
> -DEFINE_SIMPLE_PROP(clocks, "clocks", "#clock-cells")
> +DEFINE_SIMPLE_MAP_PROP(clocks, "clocks", "clock")

[Severity: Medium]
Can parse_clocks() now cause of_link_property() to stop early and drop
remaining clock supplier links?

When a consumer lists multiple clocks and an earlier entry resolves through
a clock-map to a disabled clock provider, of_parse_phandle_with_args_map()
rejects the disabled target and returns -ENOENT instead of returning the
node for of_link_to_phandle() to skip:

drivers/of/base.c:of_parse_phandle_with_args_map() {
    ...
			if (!of_device_is_available(new))
				match =3D 0;
    ...
}

parse_map_prop() converts that -ENOENT to NULL, which terminates the loop
in of_link_property() as if the clocks property had ended.  Enabled clock
suppliers at later indices are then silently skipped, breaking fw_devlink
probe ordering and sync_state tracking for those providers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-fw-devlink=
-nexus-ready-v4-0-f3b591e01f1e@toradex.com?part=3D7
