Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318894;
	b=o8sEXiMnWWDqf+NOqdH5iGH+hTWqy8VG1/e1f0NCI94s2ZZwEvkKqKum7azZWpqYcCR/
	 ZbBDqDmvII3ec89fb+qp9x0EgT5KvJ7tYeHsORODB+cFf4Kw7Dw6AquzsvqCEbBzcv4d/
	 EgbJtmtVRf8SThYdbyNnlYdSOH3znZ0CEAtYERZU1ffV8IphXiY5eo7/dIkgH0/5D6qhi
	 XC5orZLXOwIg2v5A6Z4CcaM3NwnPqs2oTR6Dc42Ph7K3WoVyLRKE8iYjS3mwLDD8FyGns
	 kuiw67TxL0ulM48/JWYhB97hOhLLE10YSuZi/NKobIoeWB7gtIjNyco7RNBaZwg1z/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318894;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=qZuCoFWniPBJevpMolnr2yM8/kDNhHCnggXhOx9Ns0o=;
	b=M0pdUWtI+/zvW4Lb1fRXwtSyP2Q8dgZS32JqNIDcb1OhITakoRCAZR0n4z35IzhhbnpQ
	 XOmirzGhe8KjGwCWJ0IB3BW62OYyvGMMHzyijROM1GwWq2105JTyePsCDFV7+b4RltLdP
	 cH1Hxm5SMZzr7+u0SM2gl59sY2qyW5+M77ChwRHBe9AzPZxuKXerucJ47b/eKmMhh/dba
	 mPewzZPMMwyWoUVNFxZ9+72YTHAyvO4mKgraj7GviGD8VLCUcymtjUzjlf0NVKVIG6HlT
	 wSgx/zp9uSC2q6ZxubYRr4eGkPcsdY7spxP9Scme5J307ybaZ5ZA72Tvdu2YWkqs55A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9988A606A31D;
	Tue, 15 Dec 2026 07:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9988A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs54.andestech.com [10.0.1.154])
	by Atcsqr.andestech.com with ESMTPS id 6BF7EdFe033531
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 15:14:39 +0800 (+08)
	(envelope-from cl634@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs54.andestech.com
 (10.0.1.154) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Tue, 15 Dec
 2026 15:14:39 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Tue, 15 Dec
 2026 15:14:39 +0800
From: CL Wang <cl634@andestech.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
CC: Ben Zong-You Xie <ben717@andestech.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, <linux-pwm@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <tim609@andestech.com>, <cl634@andestech.com>
Subject: Re: [PATCH v7 2/3] pwm: add Andes PWM driver support
Date: Tue, 15 Dec 2026 15:14:32 +0800
Message-ID: <20261215071432.1543771-1-cl634@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <avBbSsojNV9UIZGT@monoceros>
References: <avBbSsojNV9UIZGT@monoceros>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs54.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BF7EdFe033531

Hi Uwe,

Thank you for reviewing v7. I have taken over the upstream PWM driver
series from Ben.

On Sun, Nov 08, 2026 at 12:36:48PM +0100, Uwe Kleine-König wrote:
[...]
> > +	if (period_cycles < 2 * ANDES_PWM_CYCLE_MIN && ap->pclk_rate) {
> > +		use_pclk = true;
> > +		clk_rate = ap->pclk_rate;
> > +		period_cycles = mul_u64_u64_div_u64(clk_rate, state->period,
> > +						    NSEC_PER_SEC);
>
> This only helps if ap->pclk_rate > clk_rate. So maybe check that instead
> of ap->pclk_rate != 0?
>
> There is still room for improvement: Consider
>
> 	ap->extclk_rate = 10000
> 	ap->pclk_rate = 20000
>
> 	state->period = 3100000
> 	state->duty_cycle = 1550000
>
> Then your algo picks extclk as period_cycles = 31 with it and then
> result in duty_cyles = 1500000 while with pclk you could achieve an
> exact match. But I think the way the parameters are picked is consistent
> and so it's fine to keep it as is.

In v8 the proper setting is calculated for both clocks (when available) and
the better match is chosen.

[...]
> > +	ctrl |= (state->polarity == PWM_POLARITY_INVERSED) ?
> > +		ANDES_PWM_CH_CTRL_PARK : 0;
>
> So with the PARK bit set the ANDES_PWM_CH_RELOAD_HIGH bitmap actually
> configures the time (in ticks) the signal is low? If that isn't the
> case, don't claim to support inversed polarity.

You are right. According to the datasheet, ANDES_PWM_CH_RELOAD_HIGH
configures the high time (in cycles) of the signal, so I removed
inversed polarity support in v8.

For details on the changes in v8, please refer to the following link:
https://lore.kernel.org/all/20261214130146.1575633-1-cl634@andestech.com/

Thanks for the review.

Best regards,
CL Wang
