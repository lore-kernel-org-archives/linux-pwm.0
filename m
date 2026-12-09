Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832868;
	b=LQHjtkXXITmnouNRwhkMd0oFw410V/mih2bF0Ud5zr4dr7e+lPqHRR3KZi4rpWU8+GYR
	 ROgZBLApLrkfYXNabn11lo2s+6R8Fy5OofJV9bLp3/3AnjaYB3KPs+Haj0nbwf47I3H6k
	 sdRqkUCxIGf1dKsVFE7MxzJbxDnzSb/m3o80BQV+mdBEg2bsl3/QMJObvSEx+s0jt1TT5
	 UYz8rCf/Yrc/TvJc9CdLWlXG7zEWrI9NwQKSBDHzpo1EjjJmUvSBNNTwKHyAdpd18+dpe
	 9OtaFVAZOue5Pd9CumeQKx9uCAOsLWkAaaFFQzk5BQE18H8nuzHL+DBtX2jnhFAHgcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
	b=mzsADDb9kAQbzy+PasoP9fnuXWb0BdN72YfnxZtsM6tt8zrxcKoMQStdILVW/efyW1dq
	 /X6CTcLuBEUffjKwhndL+kqhOnAuY+QWqibN2bii/WDIRBnL1R0FwQH1sas2W4yv1BSAV
	 ci8iSRHhRyVVktBDzGzZTfhIuROPLsEne8P6t/CRIpAxBFN4cTgliC9ikPwgxRnGnAny+
	 WxS8OX3RqoyhDmPLc1e94qv0MTOgGYZkYvBvqPZ2Hk9wV8V7yEGljVCojriLO0X4Klfc7
	 bhMnGLND6u6WQNUHD9RTvC/d1WpG2ne1C+U4MrGYnCwNdZmPhT4jo9yRXmzjpMimv2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvEy01ao;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD2E606A33E
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 16:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD2E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvEy01ao
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso11273355e9.0
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 08:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832865; x=1797437665; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
        b=KvEy01aoSdk9bGcb2MCO8n0xoKvZ0txc7TJNZUq6aqgcM34geVMfR4EQ11QqNsnJcb
         1fmZ1RjIIakkxXxtAk+j6CbzPBCec9Yw5eV8kZA1nflGOOfZp2aiE1CfLq1ibskUeV+H
         Qx1sl5JyQkp7Di8hO6lc2YRZTszdVzV5z+YWyz/2/4J2prYF5Wtx9DaTEtwU2V3LEzSD
         KMmOLYEdRUcJ60HNqxAuT61UjYn5zQmN+cpS1N6aIAdY0k6DfZZ4r4LJ6Qx4PeErWJxK
         S/mNZzDwOX/8u6+jq0/j10xYXnw2TsacxNMyQIb180HG9OQf7haVSmtBiocsWm9iFfqO
         el0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832865; x=1797437665;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cik8fphiM5dB5uywGL1IHz3TFXyzIS9kcl+fGmxE/C8=;
        b=ykBfrO91tkrqdPRSircHa/PGvccaneji6AbKn02Si7Cpmas5FoI1B5hi7dxsGhMDHH
         hmCoiCtn6E0kVZ0hCQ2+em8fROollsuYn7pNx6ArbyC/qi/LVzlOKXLLeizcrNLYKo/X
         EqpDmPGcHF74l5duLnk98xM8eRoRL6hiT/FkOhf/dr08UnO1CAjAKUiuo9o58REodrRt
         nEObDnOvUTJ/l7uKw2E8eeMB+634UeZ7+PyUCsR+wsDFlrViuB9NTgmYEUulejFCsGbH
         VpIsyo09NA/WxiaU7izMso9wwdplRp+/ubepOwIP9oUFXp1T3t1pITwpiYETV8k4WCFh
         5Gyw==
X-Forwarded-Encrypted: i=1; AL+hErEvYLlFq89Q/SecWSoiC73mwOhv5LBdHWnXowtHNHxPbUGYwTquSJXcynSxdpZsqAY4CP2+sJdins4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fjOP9wF0YgDxxs9wknfaYDr5aiRP908c8eiYSTczpoWuX5WFj
	RIWeiZfUCdCMEIj5OeBkUOZNY3arVWPRg19LIT93rnhlSBF/AuftRY7r2n7b4mw8
X-Gm-Gg: AZFdTZeotLRsAHKe+K1HPP+av0SjPyCMvhe4KXFQ8HyurcmXd9hPhHBw1eTgyfr1ovp
	YiCqrTkQRKwu4543Dm/humuz3AF+zBuCiumJn1q0p9ByeW/rSXGRgZD9hXCrpH4aoCNBfdEXUUf
	7b09ez7ZaW9gPwWQv+kN5FXL0h7mwRytFgGFA75iaymiXNGMvIiTnXsHQ5Wam5yyqpVwlzan2zk
	kEEMdizU5pC+C7x1TOSVSzBa6BzP5tTOEKorOQSCSshpDpxWrZ5PK11EWWHpCjh9Ygfd6nHCcO2
	ivtMjjIv3j7My0diW9n3vHUPpEynrs/JtE0T7eVKipaMMslpBocptzFj83ePQCLF7pH/DEneI9I
	7bwLthqVMKhqbZmuvTHH4OA1W+02wqCHRVmFyH2es3YgBNN3zHWYSpFkHG+vw2h5HxsHAYcI+tl
	raQWcyt6UX50Zj6HnOXEfcB31Nkr3luk0ig8+rTz5Xei8AYXmtvQBQ5kGJTigkT9jDM+DWN6G7j
	oqsPPOGpcjZT37NwwSYcRoeGjRqIgObo2rVXR15BtnNe0JRL/6/89NcM4Mpg0AdINZokgU4pKuO
	Lvlzi7Sk5I1pD1f3sNyh0AxOz832S88Q3khla9eY1F+6fbZQ9tM5RuXfnQwv3g+4yyOQvDPP2jE
	QkPNeI43WWwSDrHGXtk9ldih6aNVLfEnEqov634TxftaMCwlc
X-Received: by 2002:a05:600c:6388:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc0ed27e1cmr63348365e9.11.1796832865386;
        Wed, 09 Dec 2026 08:14:25 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99d2dsm48309235e9.8.2026.12.09.08.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:14:25 -0800 (PST)
Date: Wed, 9 Dec 2026 17:14:24 +0100
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v4 2/8] of: property: fw_devlink: Follow GPIO nexus maps
Message-ID: <bgmx7yfxjcgcpxakgjjjfl2pqzwwltgquprxvaunfqb6r6ubxu@weqxkwmbhicc>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
 <sashiko-outbox-258526@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-258526@kernel.org>

On Wed, Dec 09, 2026 at 10:38:46AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] of: property: parse_map_prop() NULL return aborts
>   of_link_property() early
> --
> 
> commit 62c2a68c52f4746073c3461094b098c6741b3a49
> Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> 
> of: property: fw_devlink: Follow GPIO nexus maps
> 
> This commit switches fw_devlink GPIO property parsing to
> of_parse_phandle_with_args_map() so that GPIO nexus nodes are resolved to
> the actual mapped GPIO providers.
> 
> Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
> 
> > diff --git a/drivers/of/property.c b/drivers/of/property.c
> > index 51db25cbcd4e8..3237361704d6d 100644
> > --- a/drivers/of/property.c
> > +++ b/drivers/of/property.c
> > @@ -1311,6 +1311,19 @@ static struct device_node *parse_prop_cells(struct device_node *np,
> >  	return sup_args.np;
> >  }
> >  
> > +static struct device_node *parse_map_prop(struct device_node *np,
> > +					  const char *prop_name, int index,
> > +					  const char *stem_name)
> > +{
> > +	struct of_phandle_args sup_args;
> > +
> > +	if (of_parse_phandle_with_args_map(np, prop_name, stem_name, index,
> > +					   &sup_args))
> > +		return NULL;
> > +
> > +	return sup_args.np;
> > +}
> 
> [Severity: Medium]
> Can returning NULL on any error from of_parse_phandle_with_args_map() abort
> of_link_property() before it links later entries in a multi-entry GPIO
> property?

Yes, for an entry that its map routes to a disabled provider, and also
for one that matches no map entry. The same applies to the PWM and clock
patches (5/8 and 7/8).

>
> of_link_property() stops iterating on the first NULL from s->parse_prop().
> Previously, of_parse_phandle_with_args() returned a disabled or nexus node,
> allowing of_link_to_phandle() to skip it while iteration continued.
> 
> With this change, if an earlier entry maps through gpio-map to a disabled
> provider, of_parse_phandle_with_args_map() rejects it via
> !of_device_is_available(new) and returns -ENOENT.  parse_map_prop() turns
> that into NULL and terminates the loop early.
> 
> All subsequent valid GPIO suppliers in the same property then never receive
> fw_devlink links, breaking probe and suspend/resume ordering as well as
> sync_state() dependency tracking.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com?part=2

This seems like a real problem, since the of_link_property() kernel-doc
says that a failed attempt to create a link must not result in an
immediate return.

The impact is probably low, though: the consumer itself still probes,
and no in-tree DT uses gpio-map, pwm-map or clock-map yet.

One way to fix it would be for parse_map_prop() to return an error
pointer for an entry that exists but does not resolve, and for
of_link_property() to skip it.

I'm not sure if this is something we should fix now in a v5, or to fix
in a follow-up.

Kind regards,
Ernest
