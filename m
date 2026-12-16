Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415073;
	b=5FEO3OSIF9u0gDRGaDYj9PWvdQ+Ga8jMirQkkKz9je6pv41coGG2hKfaTFVNREOjFofu
	 GtmsD9j/ODCUXWEvZksqac4n/VB6SXzv+HVEz47wAXl3lw2YVLxib4wS14zgzkjyzOOG+
	 KnamJpRgkx6wlJy0ptovOn1Dh7faJFIJ/At7Tw7TcR8ysh61CflUzRZHkY7nwZo2tdD25
	 K0puuAhTRt7XGEjB1kroYR/Lk1lR12NQj16he+9r9RdwibctbaktTaTs4CQSyNn/glhyY
	 lJj0fulXInzw2iPxqSFgg767zlxpfPpuz5qvWLI8aY5FAqTtKKLpkSKII/XRWYoZoYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415073;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=qrEkMTW/IOJuTRlqF9TlCIjin+ihwZDN8qPwwJWZAd0=;
	b=o4DDHN1/LvfRecqCJP5T6Bk2uCuucrJ2FoJIhYjk4wVcxARCaH2P7IZ+zwKF9x6B91sQ
	 4m3HFx36z/qL+3EjAeKnspR6HUm7QBg/8XAOHtOOd8rIS6xEB45jWGQXZV+ybwbaul4hI
	 QPBMEuyhPWobs+SUgC5kiFxW3cwJpZUhuA0VVCBvwCuwMQB6mhduKmdhgpkugFfmTzBz/
	 YQp4QceilvT6M7n6SgpTBH9Nu60kf4la0Y2zPWgmkItClfKMnrh1O07LupIKAoF4l2xlP
	 CwiKGB10d9yJeCrZZo0i1cMFi+dalbtRtSq+RZSp3EIRpyIYxfZIdwj+VcK7xya5Z3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=fail reason="signature verification failed" header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=Zo3OSNgG;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C28A606A333;
	Wed, 16 Dec 2026 09:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C28A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=Zo3OSNgG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:Date:From:To:Cc:Subject:
	In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID; bh=31pBZobyjrdxK8HKgmY9NPkirmdWpiM6x0vd
	O0tzC0A=; b=Zo3OSNgGLT8EnSW/zEecbMK+5snI7uV2+BxgtlttLT9V+2sIg47l
	Wbqw65HouzUFneSX9N8R8sEiKQVWJYn1qBS7IjZTRAiJBUda/m20QnrS0w7U2Ugp
	877zoezC1p6993xDXPujVeN4UiWlvLlUDHDq0ew9DzZ25LlYzuq/Htc=
Received: from dongxuyang$eswincomputing.com ( [10.12.96.14] ) by
 ajax-webmail-app2 (Coremail) ; Wed, 16 Dec 2026 17:57:27 +0800 (GMT+08:00)
Date: Wed, 16 Dec 2026 17:57:27 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xuyang Dong" <dongxuyang@eswincomputing.com>
To: krzk+dt@kernel.org,
	=?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: robh@kernel.org, conor+dt@kernel.org, ben-linux@fluff.org,
	ben.dooks@codethink.co.uk, linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	p.zabel@pengutronix.de, daniel.lezcano@kernel.org, tglx@kernel.org,
	ningyu@eswincomputing.com, linmin@eswincomputing.com,
	xuxiang@eswincomputing.com, wangguosheng@eswincomputing.com,
	pinkesh.vaghela@einfochips.com,
	"Xuyang Dong" <dongxuyang@eswincomputing.com>
Subject: Re: Re: Re: [PATCH v14 3/5] pwm: dwc: add of/platform support
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2024.2-cmXT6 build
 20241203(6b039d88) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-72143050-eaf5-4703-89e0-86624513b4ce-eswincomputing.com
In-Reply-To: <38e1c29.13f8.1a24fcf4cdd.Coremail.dongxuyang@eswincomputing.com>
References: <20260730111425.1680-1-dongxuyang@eswincomputing.com>
 <20260730111553.1886-1-dongxuyang@eswincomputing.com>
 <axGhs14H2rqx5Xed@monoceros>
 <38e1c29.13f8.1a24fcf4cdd.Coremail.dongxuyang@eswincomputing.com>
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
Message-ID: <42ff16e2.481.1a27e490f7f.Coremail.dongxuyang@eswincomputing.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:TQJkCgDXkhyHYCJrIxQFAA--.2199W
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/1tbiAQEDAmsha70Yu
	gABs+
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

PiAKPiA+ID4gKwlkd2MgPSB0b19kd2NfcHdtKGNoaXApOwo+ID4gPiArCj4gPiA+ICsJZHdjLT5i
YXNlID0gZGV2bV9wbGF0Zm9ybV9pb3JlbWFwX3Jlc291cmNlKHBkZXYsIDApOwo+ID4gPiArCWlm
IChJU19FUlIoZHdjLT5iYXNlKSkKPiA+ID4gKwkJcmV0dXJuIFBUUl9FUlIoZHdjLT5iYXNlKTsK
PiA+ID4gKwo+ID4gPiArCWlmICghZGV2aWNlX3Byb3BlcnR5X3JlYWRfdTMyKGRldiwgInNucHMs
cHdtLW51bWJlciIsICZucl9wd20pKSB7Cj4gPiAKPiA+IHMvInNucHMscHdtLW51bWJlciIvIm5w
d20iLwo+ID4gCj4gCj4gQWdyZWVkLiBJdCB3aWxsIGJlIHJlbmFtZWQgaW4gdGhlIGJpbmRpbmcg
YW5kIHRoZSBkcml2ZXIuIFNpbmNlIHRoZXJlwqAKPiBhcmUgbm8gaW4tdHJlZSB1c2VycyBhbmQg
bm8gZHJpdmVyIGNvZGUgcGFyc2VzICJzbnBzLHB3bS1udW1iZXIiLMKgCj4gYSBwbGFpbiByZW5h
bWUgaXMgc2FmZSBhbmQgYXZvaWRzIGNhcnJ5aW5nIGRlYWQgY29tcGF0aWJpbGl0eSBjb2RlLgo+
IAoKSGkgS3J6eXN6dG9mIGFuZCBVd2UsCgpJbiBteSBuZXcgZHJpdmVyIHBhdGNoLCBVd2Ugc3Vn
Z2VzdGVkIHJlbmFtaW5nIHRoZSBEVCBwcm9wZXJ0eSB0aGF0IGlzCmFscmVhZHkgZGVmaW5lZCBp
biB0aGUgcmVsZWFzZWQgYmluZGluZzoKICBzLyJzbnBzLHB3bS1udW1iZXIiLyJucHdtIi8KClRo
ZSBwcm9wZXJ0eSBjb21lcyBmcm9tOgowZjAzYmYzMDA4MzMgKCJkdC1iaW5kaW5nczogcHdtOiBE
b2N1bWVudCBTeW5vcHN5cyBEZXNpZ25XYXJlIHNucHMscHdtLWR3LWFwYi10aW1lcnMtcHdtMiIp
CgpJIGluaXRpYWxseSByZXBsaWVkIHRvIFV3ZSB0aGF0IGEgcGxhaW4gcmVuYW1lIHdvdWxkIGJl
IGZpbmUgc2luY2UgdGhlcmUKYXJlIG5vIGluLXRyZWUgdXNlcnMgYW5kIG5vIGRyaXZlciBwYXJz
ZXMgaXQgeWV0LiBCdXQgc2luY2UgdGhlIGJpbmRpbmcKaXMgQUJJIG9uY2UgcmVsZWFzZWQsIEkg
ZG9uJ3QgdGhpbmsgYSBwbGFpbiByZW5hbWUgaXMgYXBwcm9wcmlhdGUgLS0gaXQKY291bGQgYnJl
YWsgZXhpc3RpbmcvdmVuZG9yIERUUyB1c2luZyAic25wcyxwd20tbnVtYmVyIi4gU28gSSdkIHBy
ZWZlcgp0byBhdm9pZCBhIHBsYWluIHJlbmFtZSBhZnRlciBhbGwuCgpDb3VsZCB5b3UgYWR2aXNl
IHdoaWNoIHlvdSBwcmVmZXI6CsKgIChhKSBrZWVwICJzbnBzLHB3bS1udW1iZXIiIGFzLWlzIChp
dCBhbHJlYWR5IGNhcnJpZXMgeW91ciBSZXZpZXdlZC1ieSk7Cm9yCsKgIChiKSByZW5hbWUgaXQg
dG8gIm5wd20iIGluIGJvdGggdGhlIGJpbmRpbmcgYW5kIHRoZSBkcml2ZXIgLS0gSSB3b3VsZApz
cGxpdCB0aGlzIGJpbmRpbmcgY2hhbmdlIG91dCBpbnRvIGEgc2VwYXJhdGUgcGF0Y2ggaW4gdGhp
cyBzZXJpZXMuCgpVd2UsIHNvcnJ5IGZvciB0aGUgbm9pc2UgLS0gaGFwcHkgdG8gZ28gd2l0aCAo
YSkgb3IgKGIpIG9uY2UgS3J6eXN6dG9mIHdlaWdocyBpbi4KCkJlc3QgcmVnYXJkcywKWHV5YW5n
IERvbmcKCg==
