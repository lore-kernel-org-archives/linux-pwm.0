Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314720;
	b=zVysJNFSPv92h7PI3Y1hCG/yqaN2SHueunM/CEq9iqeZn44gfWa8MJRa9VXZEYGccABD
	 4N8Os6BjWfrWKT4o/vPjx5K1zicY7gUVDzUWqVrCgb9+B0C5HpwsfNnNzETChjq+dTqdH
	 Ay72FZ9ylc7BeK0IPbhUenKT+Tu+LYWt67m3W5VQjxvP+vbb0sAvjsKDl8bDCvKElCyb8
	 aoz2Cd2obOAddIhwf4aD3ckM2PRyMomYfBpqufTNQHDkd9VrPllIN4y3e55HD4BVVhuDw
	 LjMHQhNkvVw0HShFZM3+2nwazeBOvhS+rvpGFBgf7BfWQ/rmloo1P9+UphhK86jpMiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314720;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=D/WtjsgDUb/pSpNPjKVfG5xP7ofmU0JHGEQet6wF26w=;
	b=SS8uPLJbK7R36x16sx8vtcIy39OmruNZMi24yZfhzONxbtdrh3nK4Y2yq7K4aGH9iOGR
	 Fc41GPrFnMk2i+jxHE/49Q6hUIqDh1s9ZByEFN7BGi/lXuTSb/8OPTl6dO+XHwvC95ANo
	 UyRcNLCS0idtRyek/y6ieTLHGFvc5RlcxvEOM+N24w0z8iMq5UU6RHBAZhYRg0yrnnt6F
	 +UK8T/klRldvmHjok0JTvFfOLfHojgYNZaR2r0jLZDjlblBCPXm4xUvW1ac65Assa6K4W
	 M54JBD6ssqbUU9Mk1OD5auV2DE6ottpDHyByGkt5lOHiYrDjn6+0T2ScGTZQnW8I4bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5FH1MMT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B15606A32C;
	Thu,  3 Dec 2026 16:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5FH1MMT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DA831F00898;
	Thu,  3 Dec 2026 16:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314720;
	bh=D/WtjsgDUb/pSpNPjKVfG5xP7ofmU0JHGEQet6wF26w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c5FH1MMTDMyEaIqufetZmBpGJPt6wO2nYQWqrOa9/BsU+9XAjLdUs5QkFG+hoqIl2
	 DHGHM/r9r/Fz1Au0d1ejvZHcmZVosSRf0mdcVEWLqmHZ5oSSjUoo2qJjrb7XIzd+6S
	 zUWeh1fAORkX6/k+UV64/KbD6w+po2bRPFhu8+uM4D4Cj49K+Vkxxtwo+cZaGkIwDP
	 cz2jGCUApMh2wGpU+1p1wyDOTx4fVBEWcsybKN8dHdyuEsu3c/qdwnsWOdC1yBPQ5G
	 +pYQxwQVTcxfFHmlku76oDd58J3L8yS6NlM6ggjJKoSZ7Sja0hAWMqFpqtBSUQVagD
	 5vQ//Lecul/4A==
Date: Thu, 3 Dec 2026 16:18:33 +0000
From: Lee Jones <lee@kernel.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>
Cc: John Crispin <john@phrozen.org>, Lorenzo Bianconi <lorenzo@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, linux-pwm@vger.kernel.org,
	mfd@lists.linux.dev, Rajeev.kumar@airoha.com, upstream@airoha.com,
	Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Subject: Re: [PATCH 2/3] mfd: add Airoha GPIO system controller driver
Message-ID: <20261203161833.GL98551@kernel.org>
References: <20261201194434.3132187-1-john@phrozen.org>
 <20261201194434.3132187-3-john@phrozen.org>
 <axErH3IMK3iNrQt9@monoceros>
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
In-Reply-To: <axErH3IMK3iNrQt9@monoceros>

On Thu, 03 Dec 2026, Uwe Kleine-König wrote:

> Hello,
> 
> On Tue, Dec 01, 2026 at 08:44:33PM +0100, John Crispin wrote:
> > +#include <linux/array_size.h>
> > +#include <linux/mfd/core.h>
> > +#include <linux/mod_devicetable.h>
> > +#include <linux/module.h>
> > +#include <linux/platform_device.h>
> 
> Please don't include <linux/mod_devicetable.h>. I work on removing that
> header and <linux/platform_device.h> already gives you of_devcie_id, so
> you can just drop it without the need for a replacement.

Note that, for one reason or another, the original patch is not in my inbox.

-- 
Lee Jones
