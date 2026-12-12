Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062952;
	b=xJehxaqRvMQDhdge79vcFFlMcLRQ/4G0seoafgnonHjPrZrCzSTXhz2AcMbaTUc22pIh
	 Pxj8UqdDQAw1STKwwjiw4ZZ2z3rnWyfvVgnv0w+jQfxxEAgd7WvBNTqP9el++F/qQI83b
	 x9a01PeV9uXo6dxuzUBFmEyxDgcrtu02+1UP0bsFa/Lmk8J1vKgXqW7vGYx7JUtqwAPvy
	 oJP9LshuOgYp9K2rq3gc0uP5V8jtYID8BDcBnVgGSnLLVciODzcC4KCe3PRspyTF+G+P/
	 9m2BMTRh/dRzwj4ns8fJUrn7q9jd+5LfrjwehERvNZW8pdaTzI7XzQqkaOesg2gpMWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062952;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=w+nPC/yKew+3EZJ9mbyXzKP6CIR2mbut+0YWbsEwORI=;
	b=W7H+SPxMKcc47skqqNdhAo0xxpsuvs/lfG6HYFOk9auxJqXFwlmZJcNBZKzztz28PXK3
	 69Hm7QUKZViEp2W0z0B+BDSL1e4CeAtOE5kzutX5s8YiS+G+TkOIgYeUyl5W7HQ0nj9Vq
	 7nuaflD2mXpMewAODBE8xZR3+MaiQrB434mSYWIHPDQ/iFg7tDPOLChwpW7CFqOQO7qCP
	 I7Gt315wZTQEKZvDInXanFUqjnQa8Xu29xdPaxCdRfSxu0FflJqYKqHmN40v0UD+3nY+/
	 nbU1wilD69KzqGuPGsJ3sPNG9Sm35D0PoGVNpz8k5wOwP64FRSW8cK5FLEyjR9y4gMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=y7WVCLA0;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A19606A31A;
	Sat, 12 Dec 2026 08:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=y7WVCLA0
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jmfGs6mFBz8XrrM;
	Sat, 12 Dec 2026 16:09:09 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797062949;
	bh=w+nPC/yKew+3EZJ9mbyXzKP6CIR2mbut+0YWbsEwORI=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=y7WVCLA0zy7e+OBw8kKeIVR67YX/WqEAuubeCZLNKc4WCVSal11Frffnsfw17tGuW
	 CLrdHvUMOsADo5sKFyIncF7/FPN9wQL92mtl4tXoM+LOpAo7NWO+YQCwVT6j6WJDuQ
	 O/GEvGBO4Ex0o3btcbLc53oaZUsfUwYh6WFwaKqWQ6wDCcdksGtxajVEDklNK+wO6m
	 Ea5uxH6sLdCC3Vnh21blaFboqeeIIDC3/xLPDvz9PKxgWX8gIm+kisuAdUo7RYU+c+
	 jV0xTrWnw4szf32OOHwcRPukGXMbN/mjYXWVqRAMPbiHnmTaVV5HR6g5cDbiMR6Y9K
	 M0FzxzAD1gFVg==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BC893ns061292;
	Sat, 12 Dec 2026 16:09:03 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 12 Dec 2026 16:09:05 +0800 (CST)
X-Zmail-TransId: 2afa6b1d01213db-6949e
X-Mailer: Zmail v1.0
Message-ID: <20261212160905588WQ84MXOcTsKuUoDHZMLxc@zte.com.cn>
In-Reply-To: <axk3z1eOcATkoNHq@monoceros>
References: 20261107000724697MsR-XmE4V-ADPPMr3wGom@zte.com.cn,20261107000731690Wr3rd4QI5xuQo32vYb4OV@zte.com.cn,axk3z1eOcATkoNHq@monoceros
Date: Sat, 12 Dec 2026 16:09:05 +0800 (CST)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <ukleinek@kernel.org>
Cc: <linux-pwm@vger.kernel.org>, <laurent.pinchart@ideasonboard.com>,
        <heiko@sntech.de>, <ben.dooks@codethink.co.uk>,
        <benjamin.larsson@genexis.eu>, <nuno.sa@analog.com>,
        <xiaoning.wang@nxp.com>, <linux-kernel@vger.kernel.org>,
        <linux-gpio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
        <linux-rockchip@lists.infradead.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAyLzVdIHB3bTogYWlyb2hhOiBGaXggMzIgYml0IG92ZXJmbG93IHdoZW4gY29udmVydGluZyBkdXR5IHRpY2tzIHRvIG5z?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BC893ns061292
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Sat, 12 Dec 2026 16:09:10 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1D0125.001/4jmfGs6mFBz8XrrM

Hi Uwe,

> that has an overflow issue, too, doesn't it? Also a similar issue in
> airoha_pwm_get_period_ns_from_ticks(). Can you please address them all?

The period-only multiplication fits in u32 for both paths today.
Readback gets the period count from an 8-bit field, so 255 ticks at
4 ms per tick gives 1,020,000,000 ns. The apply path caps the period
at 1 s, or 250 ticks. The duty calculation can still overflow when
it multiplies that period by the duty count.

In v2, I'll use the same period conversion helper for both paths and
widen the multiplication to u64 there. The duty calculation will also
multiply in u64 and round up as before.

I'll send this as part of [PATCH v2 0/3] with the ADP5585 and Rockchip
fixes from the original series.

Thanks,
Shao
