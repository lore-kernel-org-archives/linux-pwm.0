Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635329;
	b=1aAPnpL04Y0gEn9oVAA/3gA+Mc9H6D7He938wDTFi45/BbPNwgt5z5znY/ULqFF/DU3b
	 2TI57ADS5KM37PQ2rTDw7EUSc8eXSmzR3O+waKXN7iTmxObeMFEOsPnMtYOJ6EvtfCumo
	 s2jbzvRhXLlOgPKoz0XlQCu/xfacUxCNLFAT2sxJ0m2g9I1vsjBKnMmT/PQ62QMr1oqE3
	 rAJ3nY9LydQXKOLU00DiukiDeSfuVALMmqJDcWHrvlxUznZ4vkSVWoW95leLCEBZlbjY4
	 jwOUf1+g9nM1B0rRZ0+8iZKX7hTeynkHkO54Yix7rTu9pfYoWwvAZSwxn+1zTapWYLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635329;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=NmC8FfX6tYBXcn63LbFDkoeZcm//V5gYgXIvu25EifQ=;
	b=fWgcHJPL5UVTPDCsiu+QWUrk3Wt3zBq+KSIrxMs6+dKC9Bo9oXjwh6jHE8ayXP+SC82x
	 +y8W0SEhN4H5Bmd+RaYdXcf0+kEvGiGy8dcib6Lp7vQfEOIy36AVICfcvLIFgTFYH7Aas
	 o8lKZk034T0u6yVkZrSOMZicMywEft/TXTr69U0hbi2n/ya4aeFRPFgu90WdoXPv9mKUL
	 gac0FVBVmeQXw1d0Pl+L0x4Qs5gn3zCV7Nxnyri5Wuh+Sbsf4c8Lwp3YoSsxzPgmE/kSf
	 Qq/WgOyYqBuIAuCeSIKQP7+wPP1nfFFEM0KlipxWnrGSpVfcu/HphBIHevG66A0nkzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=fail reason="signature verification failed" header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=BY3u0xTb;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3087D606A31D;
	Mon,  7 Dec 2026 09:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3087D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=BY3u0xTb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:Date:From:To:Cc:Subject:
	In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID; bh=8WWhddPCVROqrPcnFnS3r7VoYtLYAu/YJQPr
	t0Gv8PM=; b=BY3u0xTbkqCDnrEpYV3J/Byk2H3PKs4cQORYvdwUrFWrIL3kmjaP
	GDFX3szYmiw/HakbK+JayTWjRClCi/u8QWaPMetzBJEA8JWBnTPsP32zAh1mUXdY
	ayqDn/89aKS038lriqz+1HwCSja+0EV2UVEp+aaj1iXWSxsQGTWyJsU=
Received: from dongxuyang$eswincomputing.com ( [10.12.96.14] ) by
 ajax-webmail-app2 (Coremail) ; Mon, 7 Dec 2026 17:21:36 +0800 (GMT+08:00)
Date: Mon, 7 Dec 2026 17:21:36 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xuyang Dong" <dongxuyang@eswincomputing.com>
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	ben-linux@fluff.org, ben.dooks@codethink.co.uk,
	linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, p.zabel@pengutronix.de,
	daniel.lezcano@kernel.org, tglx@kernel.org,
	ningyu@eswincomputing.com, linmin@eswincomputing.com,
	xuxiang@eswincomputing.com, wangguosheng@eswincomputing.com,
	pinkesh.vaghela@einfochips.com
Subject: Re: Re: [PATCH v14 0/5] Update designware pwm driver
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2024.2-cmXT6 build
 20241203(6b039d88) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-72143050-eaf5-4703-89e0-86624513b4ce-eswincomputing.com
In-Reply-To: <axGhJdm_G2F2m-7E@monoceros>
References: <20260730111425.1680-1-dongxuyang@eswincomputing.com>
 <axGhJdm_G2F2m-7E@monoceros>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <21b20c23.13f7.1a24fcf036a.Coremail.dongxuyang@eswincomputing.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:TQJkCgCnYhygehZroNEDAA--.1499W
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/1tbiAQEOAmsVjjssX
	wAAs0
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

PiAKPiBPbiBUaHUsIEp1bCAzMCwgMjAyNiBhdCAwNzoxNDoyNVBNICswODAwLCBkb25neHV5YW5n
QGVzd2luY29tcHV0aW5nLmNvbSB3cm90ZToKPiA+IFh1eWFuZyBEb25nICg1KToKPiA+ICAgZHQt
YmluZGluZ3M6IHB3bTogZHdjOiBEb2N1bWVudCBvcHRpb25hbCByZXNldHMgcHJvcGVydHkKPiA+
ICAgZHQtYmluZGluZ3M6IHB3bTogZHdjOiBBZGQgZXN3aW4gY29tcGF0aWJsZQo+ID4gICBwd206
IGR3YzogYWRkIG9mL3BsYXRmb3JtIHN1cHBvcnQKPiA+ICAgZHQtYmluZGluZ3M6IHRpbWVyOiBk
d2M6IFVwZGF0ZSByZXNldHMgcHJvcGVydHkgaXRlbXMKPiA+ICAgY2xvY2tzb3VyY2U6IGR3X2Fw
Yl90aW1lcjogVXNlIHJlc2V0IGFycmF5IEFQSSB0byBoYW5kbGUgYWxsIHJlc2V0cwo+IAo+IFBh
dGNoZXMgMS0zIGFyZSByZWxhdGVkIHRvIFBXTSBhbmQgcGF0Y2hlcyA0IGFuZCA1IGFib3V0IGNs
b2Nrc291cmNlLgo+IEFyZSB0aGVzZSBvcnRob2dvbmFsIHNldHMsIGkuZS4gY2FuIHBhdGNoZXMg
NCBhbmQgNSBnbyB2aWEgY2xvY2tzb3VyY2UKPiBpbmRlcGVuZGFudCBvZiB0aGUgZmlyc3QgdGhy
ZWUgcGF0Y2hlczsgb3IgaXMgdGhlcmUgYSBkZXBlbmRlbmN5Pwo+IAoKSGkgVXdlLAoKWWVzLCB0
aGV5IGFyZSBvcnRob2dvbmFsOiBubyBzaGFyZWQgZmlsZXMsIG5vIGNvZGUgb3IgYmluZGluZwpj
cm9zcy1yZWZlcmVuY2VzLCBzbyBwYXRjaGVzIDQtNSBjYW4gZ28gdmlhIHRoZSBjbG9ja3NvdXJj
ZSB0cmVlCmluZGVwZW5kZW50bHkgb2YgcGF0Y2hlcyAxLTMuCgpQbGVhc2Uga2VlcCA0IGFuZCA1
IHRvZ2V0aGVyIGFuZCBpbiBvcmRlciB0aG91Z2g6IHBhdGNoIDUgcmVsaWVzIG9uCnRoZSBiaW5k
aW5nIHVwZGF0ZSBpbiBwYXRjaCA0LgoKVGhleSB3ZXJlIGJ1bmRsZWQgaW50byBvbmUgc2VyaWVz
IG9ubHkgYmVjYXVzZSBib3RoIGhhbmRsZSB0aGUgdHdvCnJlc2V0IGlucHV0cyAocHJlc2V0biBh
bmQgdGltZXJfTiByZXNldG4pIG9mIHRoZSBzYW1lIERXIGFwYiB0aW1lcnMKSVAuCgpCZXN0IHJl
Z2FyZHMsClh1eWFuZyBEb25nCgo=
