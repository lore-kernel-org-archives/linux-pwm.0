Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510927;
	b=4Ds/qQgGVGngF96FQQ4IwDqIERvRtYKhJWZsTx7jK50hAGQE3Zl5TP+eEsyKrwCyhbG5
	 8t3d8HJWzbUv2t6zNygbiASXHjScVGkV9N56L0DaBw33qeEIj25PQL3dYBhME0Qtwy5UF
	 gqIMaLIEG9lJ2jr2VYs99S5unUxCHAHX7crHw9X+q0SXI+Fl6LkNxiP5H24t8u4nqG4w0
	 UJskOLb6ciyGFIJ1da3/TDnFUpHh/lTQ6ZJfJehEvJrTr+hVlL0ucQy6Ud/DBw83hQv0i
	 juGWPxLLQK5U7SxQ4gPRT3amCsSCGbPEYe7HEIyYP67z1/pEqXLxaPbeLK0oj2R94ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510927;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=V/kBi++WAVKyyBVDPhmjIi33e4hAMHV/CmqCL+yDJqU=;
	b=Gj/+jkiraTwcHfLCpLdslrdUKuObfSJnTtoEgEIxwg9V9zL1sRUpCjSwF65UtjlehvKW
	 FShvXxUBHkliaw0J5n64KvfN3fjCWKPtSRFJp+Py4eDRDOAHlQiq16gOVP0w7Bx8iA/r/
	 /czYgcMM5ESjtC1lS8iKJUbtBNthHtzZQ5oVBQzd0uYQIo1WyDhMugOrl/YR3LHf120EW
	 3InywFxAxsTMTtkVrkTaFQ+xdIubySaQlKaGGKPBaWBOaCe7Scf2FlJCI1D1UFbMszGnQ
	 cblyw91+aedRKrVKw6Mqq1VZ7WvdzTmT3GHl6TeUJxwrS7QnIK0YtRpCtS2dVaM+piQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=TqFCuer8;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3963E606A31F;
	Tue, 29 Dec 2026 02:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3963E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=TqFCuer8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:Date:From:To:Cc:Subject:
	In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID; bh=V/kBi++WAVKyyBVDPhmjIi33e4hAMHV/CmqC
	L+yDJqU=; b=TqFCuer8uxLuOnRcG4ioAb4BEdXWjKRcP8h0lfr2AhoiOiM4TtiJ
	bT5ChIaOlhwKle6HbZxxCEPGxBd/hizbG3doeDNqbgZT9yDRORid8Jms6rAa634b
	COLiucTLV60jt+jEOFIv+EKTDT8Ikh3Jy0tCzcDMKnYTgx8YmqKNm3A=
Received: from dongxuyang$eswincomputing.com ( [10.12.112.113] ) by
 ajax-webmail-app2 (Coremail) ; Tue, 29 Dec 2026 10:21:46 +0800 (GMT+08:00)
Date: Tue, 29 Dec 2026 10:21:46 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xuyang Dong" <dongxuyang@eswincomputing.com>
To: "Krzysztof Kozlowski" <krzk@kernel.org>, ukleinek@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	ben-linux@fluff.org, p.zabel@pengutronix.de,
	linux-pwm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, ben.dooks@codethink.co.uk,
	ningyu@eswincomputing.com, linmin@eswincomputing.com,
	xuxiang@eswincomputing.com, wangguosheng@eswincomputing.com,
	pinkesh.vaghela@einfochips.com
Subject: Re: Re: [PATCH v15 3/8] dt-bindings: pwm: dwc: Rename
 snps,pwm-number to npwm
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2024.2-cmXT6 build
 20241203(6b039d88) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-72143050-eaf5-4703-89e0-86624513b4ce-eswincomputing.com
In-Reply-To: <20261225-smart-shaggy-otter-611cea@quoll>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
 <20261225094310.335-1-dongxuyang@eswincomputing.com>
 <20261225-smart-shaggy-otter-611cea@quoll>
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
Message-ID: <43365f1d.bb8.1a2bf9a8b33.Coremail.dongxuyang@eswincomputing.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:TQJkCgA38xw6GTNrK5EGAA--.3077W
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/1tbiAQEQAmsyjz8M7
	AABsa
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

PiA+IAo+ID4gVGhlIG51bWJlciBvZiBQV00gY2hhbm5lbHMgcHJvdmlkZWQgYnkgYSBjb250cm9s
bGVyIGlzIGEgZ2VuZXJpYwo+ID4gcHJvcGVydHksIHNvIHVzZSB0aGUgZ2VuZXJpYyBuYW1lIG5w
d20gKHdoaWNoIGFsc28gbWF0Y2hlcyB0aGUgbmFtZQo+IAo+IFRoYXQncyBwb29yIGV4cGxhbmF0
aW9uLiBJZiBpdCBpcyBnZW5lcmljLCBwcm92aWRlIGEgcHJvb2YsIHNvIHRoaXMgaGFzCj4gdG8g
YmUgY29tbW9uIHNjaGVtYSBhbmQgeW91IG5lZWQgbXVsdGlwbGUgdXNlcnMuCj4gCj4gT1RPSCwg
dGhpcyBpcyBub3QgZXZlbiBuZWVkZWQgYXMgc2hvdWxkIGJlIGV4cHJlc3NlZCBieSBjb21wYXRp
YmxlLgo+IAoKSGkgS3J6eXN6dG9mLAoKVGhhbmtzLiBJIHdpbGwgZHJvcCB0aGlzIHBhdGNoLiBG
b3IgZXN3aW4sZWljNzcwMC1wd20gdGhlIG51bWJlciBvZgpjaGFubmVscyB3aWxsIGJlIGltcGxp
ZWQgYnkgdGhlIGNvbXBhdGlibGUuCgpJIHBsYW4gdG8gbGVhdmUgc25wcyxwd20tbnVtYmVyIHVu
Y2hhbmdlZC4gSXMgdGhhdCBmaW5lLCBhbmQgc2hvdWxkIEkKYWRkICJzbnBzLHB3bS1udW1iZXI6
IGZhbHNlIiBmb3IgZXN3aW4sZWljNzcwMC1wd20gaW4gcGF0Y2ggMj8gSWYgc28sCm1heSBJIGtl
ZXAgeW91ciBSZXZpZXdlZC1ieSBvbiBpdD8KClV3ZSwgdGhlIHJlbmFtZSB0byBucHdtIHlvdSBz
dWdnZXN0ZWQgaW4gdjE0IFsxXSBpcyBkcm9wcGVkIGZvciB0aGUKYWJvdmUgcmVhc29uLiBZb3Vy
IG90aGVyIHBvaW50IGZyb20gdjE0IGlzIGtlcHQ6IHRoZSBjaGFubmVsIGNvdW50IGlzCmRldGVy
bWluZWQgYmVmb3JlIGRldm1fcHdtY2hpcF9hbGxvYygpIGFuZCB0aGUgZHJpdmVyIG5vIGxvbmdl
cgptb2RpZmllcyBjaGlwLT5ucHdtLgoKWzFdwqBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwv
YXhHaHMxNEgycnF4NVhlZEBtb25vY2Vyb3MvwqAKCkJlc3QgcmVnYXJkcywKWHV5YW5nIERvbmcK

