Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837412;
	b=VF8AsRI6PEElDHMoI7wemP5ymSzLSWKRYH4/ZWkrxBdCD7LobUfRuVjqKtC57+ZW+Dzh
	 kF6mGRwCNyX3pbiRyDZpCCdqglD5B+hNAdKfgjWWFg/173z8bUdW1xVVp+ri/nK240iFr
	 ysTGRf3WCIQAVgrsqXE5gO2uiPBpzWV5nCCKVCXWXPjQmjRFV7lhecVaNGYJN/BXkNJWX
	 yqMWSXbowaOwbH4ALv3ng2Q7N9PmVWASlbYaZP5ghMkXq6RQW0AH3GBAvFgdSUhNrQXoV
	 7eqD1dBxmly9W9nmVfPiNhXV/JaWRe0zTFV1PaBFKcpeyMkD2c+CM2E6TqYvoX7Lt8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837412;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ecL3zYdasXMZgmdQo5GcPfaajGNMoaL29DYkiaM2Z+I=;
	b=Gm/jHn5U9L7X0Wy7pm4hKyKO5GxBS2qxAVj/SOpGXnbM/wRrUjWFGnKUWxpZ7uwTj0ae
	 auwdl4st8y/tTGRhWBj4xB0wIZjO6SILBpEZZPQgFOdUxSJtdkyKnWH1jc5WEp/n6hUj1
	 /YMWlDHTCPHd/+SwBpoJj6kQzq84tpy4bMgOVx0VbgDqy3adkfEKaVw0Ya0e0JAs62rD4
	 9mLDvvKwNLUvjXMcTkaxQHPtqthieCjrISbt60dz6iz4Vvq/d0F9BzHQe7v/f4CVa13Jh
	 H7xYPFsgjKHB09Jvr29XVmAOlhxo4fsUONlDj2sMIB5zblCRmhylJ6qnxnYBf+px5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc8TYK6D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17F2606A32F;
	Wed,  9 Dec 2026 17:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc8TYK6D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82D4E1F00A04;
	Wed,  9 Dec 2026 17:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837411;
	bh=ecL3zYdasXMZgmdQo5GcPfaajGNMoaL29DYkiaM2Z+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nc8TYK6DxfXBLfUD0ynB63LbV15G/O4NnjORfJtqcn1hEMwu6dNCHew1iENASddIL
	 F4PWH9ACmySc6a7p9Eb9HPORNkMpsxwQ6sHP9qlyuRAcNoufFIV9kzjmWMvLfeutlC
	 Zz1A5H9k7fWWsGr+VlRy/4BkbUNe9spciusS8UDWpYp0dEUTFzn5zMbeJiE4vgkkWp
	 GdBI9FJEh6JhhuGS0ka6UVD5XQy0OdZMMC/OiCQ4qgZK4Ro3GvapWZyP1buBmKfYyg
	 TJuNnY0ObBzQ9Hzrcad8ngimpuNC4P1OXr9SKj0BkoTf3Bej8Q67h95SlaFHDy5Tut
	 qglsM0btA9noQ==
Date: Wed, 9 Dec 2026 11:30:09 -0600
From: Rob Herring <robh@kernel.org>
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
	linux-pwm@vger.kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v4 2/8] of: property: fw_devlink: Follow GPIO nexus maps
Message-ID: <20261209173009.GD2241606-robh@kernel.org>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
 <sashiko-outbox-258526@kernel.org>
 <bgmx7yfxjcgcpxakgjjjfl2pqzwwltgquprxvaunfqb6r6ubxu@weqxkwmbhicc>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bgmx7yfxjcgcpxakgjjjfl2pqzwwltgquprxvaunfqb6r6ubxu@weqxkwmbhicc>

On Wed, Dec 09, 2026 at 05:14:24PM +0100, Ernest Van Hoecke wrote:
> On Wed, Dec 09, 2026 at 10:38:46AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] of: property: parse_map_prop() NULL return aborts
> >   of_link_property() early
> > --
> > 
> > commit 62c2a68c52f4746073c3461094b098c6741b3a49
> > Author: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> > 
> > of: property: fw_devlink: Follow GPIO nexus maps
> > 
> > This commit switches fw_devlink GPIO property parsing to
> > of_parse_phandle_with_args_map() so that GPIO nexus nodes are resolved to
> > the actual mapped GPIO providers.
> > 
> > Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
> > 
> > > diff --git a/drivers/of/property.c b/drivers/of/property.c
> > > index 51db25cbcd4e8..3237361704d6d 100644
> > > --- a/drivers/of/property.c
> > > +++ b/drivers/of/property.c
> > > @@ -1311,6 +1311,19 @@ static struct device_node *parse_prop_cells(struct device_node *np,
> > >  	return sup_args.np;
> > >  }
> > >  
> > > +static struct device_node *parse_map_prop(struct device_node *np,
> > > +					  const char *prop_name, int index,
> > > +					  const char *stem_name)
> > > +{
> > > +	struct of_phandle_args sup_args;
> > > +
> > > +	if (of_parse_phandle_with_args_map(np, prop_name, stem_name, index,
> > > +					   &sup_args))
> > > +		return NULL;
> > > +
> > > +	return sup_args.np;
> > > +}
> > 
> > [Severity: Medium]
> > Can returning NULL on any error from of_parse_phandle_with_args_map() abort
> > of_link_property() before it links later entries in a multi-entry GPIO
> > property?
> 
> Yes, for an entry that its map routes to a disabled provider, and also
> for one that matches no map entry. The same applies to the PWM and clock
> patches (5/8 and 7/8).
> 
> >
> > of_link_property() stops iterating on the first NULL from s->parse_prop().
> > Previously, of_parse_phandle_with_args() returned a disabled or nexus node,
> > allowing of_link_to_phandle() to skip it while iteration continued.
> > 
> > With this change, if an earlier entry maps through gpio-map to a disabled
> > provider, of_parse_phandle_with_args_map() rejects it via
> > !of_device_is_available(new) and returns -ENOENT.  parse_map_prop() turns
> > that into NULL and terminates the loop early.
> > 
> > All subsequent valid GPIO suppliers in the same property then never receive
> > fw_devlink links, breaking probe and suspend/resume ordering as well as
> > sync_state() dependency tracking.
> > 
> > -- 
> > Sashiko AI review · https://sashiko.dev/#/patchset/20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com?part=2
> 
> This seems like a real problem, since the of_link_property() kernel-doc
> says that a failed attempt to create a link must not result in an
> immediate return.
> 
> The impact is probably low, though: the consumer itself still probes,
> and no in-tree DT uses gpio-map, pwm-map or clock-map yet.
> 
> One way to fix it would be for parse_map_prop() to return an error
> pointer for an entry that exists but does not resolve, and for
> of_link_property() to skip it.
> 
> I'm not sure if this is something we should fix now in a v5, or to fix
> in a follow-up.

IMO, a disabled node should be equivalent to a non-existent node. With 
that reasoning, you simply can't have disabled targets in a map.

Of course with overlays that all could change at any point in time which 
brings up its own possible issues.

So I think a follow-up is fine.

Rob
