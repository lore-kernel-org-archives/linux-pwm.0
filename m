Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812728;
	b=qtiM8/xvot+N7WSrGmmF7PzRvPq03fgxQxzTN02WoYp7faPdVDBhaLmPxZfoIqSy7JUv
	 AnGK9mWLO2jF/jaWWdPFIiQg9Ds6jEDoXGdPWM9BaFB1gRokYHFnyCwjohfXWakEXHeOR
	 JQZdWzlqQ7GA8olyifAL/f/9fwX4hz7O1k9uK882laQJvRXJB2zPkGlMj1fAG/+/5GSEs
	 xyUfrmGsqpU2ZhV09PN9YeBOrUnnltzZzrmEBHqhb0D+seDP5ZJE1dwMq6UkDLQzTCIQj
	 iKjTor0zxUmrQFj9HVOkV1Zggh+nZKYdQlA5687QZF+VxwkDITyLaksuBd+5Qx8sRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WCL91Yazd3+gfBPEN8LXfCD1ruHxGuRZVTNO18KgMPE=;
	b=SGkwd2k1K0TVx0Mvk043mgXQO6dSmWNwSRavD0nzDgo7pxsCcIAdQNuZRMqQW/PpG2JS
	 1wFPP9BIu5Yv28hPcxKoWE+cGFh1zKWRm79HaJH4flDT0qH+DFcGB58iNwhgl1FheO150
	 Mkr5J5EV50zIcWOOoIccAwdoY+J5EqWuQZo3omIpzm+gdtUDh0wRfz60NX4jNXXI+kuH2
	 I/Yy+u/2YEjlMY80i79NjpRTvaXwknsEvzk86cTTYTSTkKxGB5dla6IihAMANzuoiZE95
	 C8JqrQ1YrBSp+MAAxLlckUktTCtJpuLDRcJEf9l/y3ljTs1F9zPtkppe8lmotnOjJZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgYcUEmm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E77606A32F;
	Wed,  9 Dec 2026 10:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UgYcUEmm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6FE1F00936;
	Wed,  9 Dec 2026 10:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812727;
	bh=WCL91Yazd3+gfBPEN8LXfCD1ruHxGuRZVTNO18KgMPE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UgYcUEmmOTz2ftHkehKTe+WkI97N9BcZo0aBlGoglS2fzmHDd5qW/lsbA14G/zgbg
	 mYQEhV3lEsSVgcjG8QXLzuC13Yslxk29CG1Z796ZsSz9zCmtoyP883PI6RfYziZkFK
	 93U7WZkad4+DOlMg8vEUGD9egU+OmqQF7/6JhuN1ioD8QUzui4Q2ZotbFysj4CBOuU
	 ijsTsyUnCXsPUVxdq9S3cREb++CZWr0jJswypWP5CJOEdHAhNukSW6pnTjBqFQI+r8
	 omILFuE+6LSkNzsPTydCpN9tn/F9wFja6G36iUuT99Zzq3z/gA9OuVpfMvAGJtWw5j
	 DYOFxcruQ29xw==
Message-ID: <sashiko-outbox-258526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/8] of: property: fw_devlink: Follow GPIO nexus maps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Van Hoecke" <ernestvanhoecke@gmail.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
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
Date: Wed, 09 Dec 2026 10:38:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] of: property: parse_map_prop() NULL return aborts
  of_link_property() early
--

commit 62c2a68c52f4746073c3461094b098c6741b3a49
Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

of: property: fw_devlink: Follow GPIO nexus maps

This commit switches fw_devlink GPIO property parsing to
of_parse_phandle_with_args_map() so that GPIO nexus nodes are resolved to
the actual mapped GPIO providers.

Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jba=
uradujrre@gc5nbdhhixaf/

> diff --git a/drivers/of/property.c b/drivers/of/property.c
> index 51db25cbcd4e8..3237361704d6d 100644
> --- a/drivers/of/property.c
> +++ b/drivers/of/property.c
> @@ -1311,6 +1311,19 @@ static struct device_node *parse_prop_cells(struct=
 device_node *np,
>  	return sup_args.np;
>  }
> =20
> +static struct device_node *parse_map_prop(struct device_node *np,
> +					  const char *prop_name, int index,
> +					  const char *stem_name)
> +{
> +	struct of_phandle_args sup_args;
> +
> +	if (of_parse_phandle_with_args_map(np, prop_name, stem_name, index,
> +					   &sup_args))
> +		return NULL;
> +
> +	return sup_args.np;
> +}

[Severity: Medium]
Can returning NULL on any error from of_parse_phandle_with_args_map() abort
of_link_property() before it links later entries in a multi-entry GPIO
property?

of_link_property() stops iterating on the first NULL from s->parse_prop().
Previously, of_parse_phandle_with_args() returned a disabled or nexus node,
allowing of_link_to_phandle() to skip it while iteration continued.

With this change, if an earlier entry maps through gpio-map to a disabled
provider, of_parse_phandle_with_args_map() rejects it via
!of_device_is_available(new) and returns -ENOENT.  parse_map_prop() turns
that into NULL and terminates the loop early.

All subsequent valid GPIO suppliers in the same property then never receive
fw_devlink links, breaking probe and suspend/resume ordering as well as
sync_state() dependency tracking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-fw-devlink=
-nexus-ready-v4-0-f3b591e01f1e@toradex.com?part=3D2
