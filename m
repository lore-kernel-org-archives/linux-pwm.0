Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701474;
	b=O/hViUp46ATCK/muK8FPb4foji3IvEbPDgDi5j+3vkBcaYhXXYrvVHCGCP3PVGeUFMnQ
	 x+6B0a7c6a313ZGApQDSTEOb13+vOfjh1VxkHOd9oTmqQ2QsEBUq+S7/DTu+vJFGfXGJ6
	 k9itU3UIocylu0vW1XJgoR/xyjhrlp0+crIpUy82LyNOaovdjtISIf3SIZq9M6ZaeJ+/F
	 IrMAtM4+nQoE9eVB3LVTVOovZch5hIAk41JdT4qOLOItumX8MOPsU66Tt0ZLRlbSaCOhL
	 9T4wgUgz+VVSUHX8EFfbW2NUTE3sjUxSG6xp94LNudFqbPyWMn66+aD/B+a2NTHQM6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701474;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=Cpq4Ti0dwn2O/Irz3qnBjeT3JZt4zT4C8t2QS/nrL/8=;
	b=R6bxhK7DrgpcwaWMzHC7AAZHieOLj2u9ZgZhaRpYpfH2uBoI0Yt06+4vduyGTSFbQ8fd
	 e6+FclaqF22L/LpuNfNt57K6pWsATzVQ/jGzNnf/MbLn1iaVFiDNnws1MH/YSLC7TtmHd
	 d3fSPTBhhQvb3fJEXP6go8z4O2DkewszuelGDARA5rSaI9gQOTfErcqqdLFH1zzwXzC1A
	 xyr8s2rYKjDZODxoh06Ctv7XIj96szEryuqV2p709KPIchbZxSTxGk3qMwMxIGMyPXOkg
	 znm43klxyFHITQSbrezoCGn40F/86p+wJ7wAzVuyh6Fu9+lfnmKOSEl5kVa02yoz3Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=fail reason="signature verification failed" header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=FbOhM4+Z;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BEED606A31F;
	Thu, 31 Dec 2026 07:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=FbOhM4+Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:Date:From:To:Cc:Subject:
	In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID; bh=7Us5iKImQl+kOEYcncm6Mph0ePwcc5mu1yW/
	DQ0J9AM=; b=FbOhM4+ZkmUgZC+cmVd4sXwKS7bIfFgfjsPLVpEp/h6eHlejYFiQ
	3O6fSJAiDU9V20GCwsTQLQcYsAGte0sXaS5jHAmzzNo0VV6bCXFdLKeg9EwRAvmJ
	KrMMu1Os5oRVicj1eJjE2SbLclx3WnjAnT2087NqqeTMhkwMgy2aVUk=
Received: from dongxuyang$eswincomputing.com ( [10.12.112.113] ) by
 ajax-webmail-app2 (Coremail) ; Thu, 31 Dec 2026 15:17:29 +0800 (GMT+08:00)
Date: Thu, 31 Dec 2026 15:17:29 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xuyang Dong" <dongxuyang@eswincomputing.com>
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	ben-linux@fluff.org, p.zabel@pengutronix.de,
	linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, ben.dooks@codethink.co.uk,
	ningyu@eswincomputing.com, linmin@eswincomputing.com,
	xuxiang@eswincomputing.com, wangguosheng@eswincomputing.com,
	pinkesh.vaghela@einfochips.com
Subject: Re: Re: [PATCH v15 8/8] pwm: dwc: Add of/platform support
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2024.2-cmXT6 build
 20241203(6b039d88) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-72143050-eaf5-4703-89e0-86624513b4ce-eswincomputing.com
In-Reply-To: <azIo0EsAe6b4MRYQ@monoceros>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
 <20261225094419.420-1-dongxuyang@eswincomputing.com>
 <azIo0EsAe6b4MRYQ@monoceros>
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
Message-ID: <4de3bd72.d3d.1a2caf5ff8e.Coremail.dongxuyang@eswincomputing.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:TQJkCgDXkhyJATZro+wGAA--.3329W
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/1tbiAgESAms1MrUfw
	wABsX
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

PiAKPiB0aGlzIHBhdGNoIGhpdHMgYW4gaW50ZXJzZWN0aW9uIG9mIGFyZWFzIHRoYXQgSSBjYXJl
IGZvci4gT25lIGlzIFBXTSwKPiB0aGUgb3RoZXIgaXMgbW9kX2RldmljZXRhYmxlLmguCj4gCj4g
QXMgSSdtIHN1cmUgdGhhdCBJIG1pc3MgdGhlIG1vZF9kZXZpY2V0YWJsZS5oIG9uZSB3aGVuIEkg
ZG8gdGhlIFBXTQo+IHJldmlldyBJIHRha2UgdGhlIGVhc3kgcm91dGUgYW5kIGZvciBub3cgb25s
eSByZXBseSBhYm91dCB0aGF0IG9uZQo+IHRvcGljLiBPcnRob2dvbmFsIHRvIHRoYXQgSSBrZWVw
IHlvdXIgc2VyaWVzIG9uIG15IHJhZGFyIGZvciBQV00sIHNvIG5vCj4gbmVlZCB0byByZXNlbmQg
eWV0IGp1c3QgdG8gYWRkcmVzcyB0aGUgY29tbWVudCBpbiB0aGlzIG1haWwuCj4gCj4gT24gRnJp
LCBEZWMgMjUsIDIwMjYgYXQgMDU6NDQ6MTlQTSArMDgwMCwgZG9uZ3h1eWFuZ0Blc3dpbmNvbXB1
dGluZy5jb20gd3JvdGU6Cj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9wd20vcHdtLWR3Yy1vZi5j
IGIvZHJpdmVycy9wd20vcHdtLWR3Yy1vZi5jCj4gPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+ID4g
aW5kZXggMDAwMDAwMDAwMDAwMC4uZWI2NzNkYTc1MDNhNwo+ID4gLS0tIC9kZXYvbnVsbAo+ID4g
KysrIGIvZHJpdmVycy9wd20vcHdtLWR3Yy1vZi5jCj4gPiBAQCAtMCwwICsxLDI3NCBAQAo+ID4g
Wy4uLl0KPiA+ICsjaW5jbHVkZSA8bGludXgvY2xrLmg+Cj4gPiArI2luY2x1ZGUgPGxpbnV4L2Vy
ci5oPgo+ID4gKyNpbmNsdWRlIDxsaW51eC9tb2RfZGV2aWNldGFibGUuaD4KPiA+ICsjaW5jbHVk
ZSA8bGludXgvbW9kdWxlLmg+Cj4gPiArI2luY2x1ZGUgPGxpbnV4L3BsYXRmb3JtX2RldmljZS5o
Pgo+IAo+IDxsaW51eC9wbGF0Zm9ybV9kZXZpY2UuaD4gYWxyZWFkeSBwcm92aWRlcyBvZl9kZXZp
Y2VfaWQsIHNvIHBsZWFzZSBkb24ndAo+IGluY2x1ZGUgPGxpbnV4L21vZF9kZXZpY2V0YWJsZS5o
PiB3aGljaCBnaXZlcyB5b3UgbW9yZSBzdHVmZiB0aGF0IHlvdQo+IGRvbid0IG5lZWQgKGFuZCB0
aHVzIGludHJvZHVjZXMgdW5uZWVkZWQgYnVpbGQgZGVwZW5kZW5jaWVzKS4gQWxzbyBJJ20KPiB3
b3JraW5nIG9uIHJlbW92aW5nIHRoYXQgaGVhZGVyLCBzbyBJIGFwcHJlY2lhdGUgaWYgbm8gbmV3
IGluY2x1ZGVzIGFyZQo+IGFkZGVkLgo+IAoKSGkgVXdlLAoKQWdyZWVkLCB3aWxsIGRyb3AgPGxp
bnV4L21vZF9kZXZpY2V0YWJsZS5oPiBpbiB0aGUgbmV4dCB2ZXJzaW9uLgoKPiBbLi4uXQo+ID4g
K3N0YXRpYyBjb25zdCBzdHJ1Y3QgZGV2X3BtX29wcyBkd2NfcHdtX3BtX29wcyA9IHsKPiA+ICsJ
UlVOVElNRV9QTV9PUFMoZHdjX3B3bV9ydW50aW1lX3N1c3BlbmQsIGR3Y19wd21fcnVudGltZV9y
ZXN1bWUsIE5VTEwpCj4gPiArCVNZU1RFTV9TTEVFUF9QTV9PUFMocG1fcnVudGltZV9mb3JjZV9z
dXNwZW5kLCBwbV9ydW50aW1lX2ZvcmNlX3Jlc3VtZSkKPiA+ICt9Owo+IAo+IFRoaXMgaXMgZXF1
aXZhbGVudCB0bwo+IAo+IAlzdGF0aWMgREVGSU5FX1JVTlRJTUVfREVWX1BNX09QUyhkd2NfcHdt
X3BtX29wcywgZHdjX3B3bV9ydW50aW1lX3N1c3BlbmQsIGR3Y19wd21fcnVudGltZV9yZXN1bWUs
IE5VTEwpOwo+IAo+IHdoaWNoIEFGQUlLIHNob3VsZCBiZSB1c2VkIGluc3RlYWQuCj4gCgpBZ3Jl
ZWQsIHdpbGwgdXNlIERFRklORV9SVU5USU1FX0RFVl9QTV9PUFMoKSBpbiB0aGUgbmV4dCB2ZXJz
aW9uLgoKQmVzdCByZWdhcmRzLApYdXlhbmcgRG9uZwo=
