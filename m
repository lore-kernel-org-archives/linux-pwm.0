Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064822;
	b=sXSB0PjxLHUXwxv27DXS+GrlHsKJxFvQXOlQZMjy8ZSyu+lc/VXfwx5+lstureQZfjn7
	 qe2g6F0UO493VwLPa5A9LZ3SST3dZ5oSHAQQllrApakCJi9YzLErtZctwWA2fnBAWnEgn
	 WiTbUs7x7Gc0QNFw7wiNaX2LUi3ewOjJ8JZHUPN+fNSRQrPfYzCrRIBzA3tK9dsFXbjE2
	 kXs78/lXX/x7DD8a/aTLdiyhleROr9CMc7gjsAs6u/lTeRSSKCZhALpJPJZttXUGxgFf+
	 qhNfy33MkGkurS5QjLKHmCJFmJeCclzWw6pNzFLyj+Um44wr6ENJKKMlDOdxyP4Zc8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=KwtZK3pEqpNHr0dmIy1k7eJTuVYOZY+1aQD3ORM09qU=;
	b=iPrYX2DsC4ngNL0tDP5hKeUfVRwP0P+U9H+kPfwzzUcMOP3YbjwMRM+8Sc9goDM6xS/k
	 NHUfJQuizylp/edplZHNInIjD92+qPwfGkr7HyXBRr3WAiTnN6r49bJ4EztAFPdfjPlzz
	 vXmleTbAtOgUV+LJ+MzRLcYi5XLW1FuaNkqVQt4ad5ZF4PZkOup1xl/Ax0qOWsqXai68o
	 EheypHCA6O72bu80hKff6jQPCAFnkGGkdTMDIufuduOVb+enz/DvxsscQJy5n8UHEs8HU
	 r6XHIiBKAkQVMJoIhYUB1kmLW+J9uA/kRn0iGUNLBhOoV/FmGdJ2TYOGiaoIUk3wNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="oLA9+nR/";
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8AE606A31A
	for <linux-pwm@vger.kernel.org>; Sat, 12 Dec 2026 08:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F8AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=oLA9+nR/
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jmfyq0J8Tz5BNRf;
	Sat, 12 Dec 2026 16:40:19 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797064819;
	bh=+FLdNmEa/dKo6rxNmTrpkpJZpWxN2RQ6fwk7Kla5qC8=;
	h=Date:From:To:Cc:Subject;
	b=oLA9+nR/4IfABXlmT6WdkMURhdAwt62L3lh5SJ4R2QRYr2QDVaDJH7uF0oODkPwqg
	 8Y2bdi8db55Le8HxlU0Vrl2wmRsbbpCGmaWIvy8HzleeOT8uKRyT76Iyh5X8sQp66H
	 UL2VBufZvXiX3ZT3N9HYbA4NPe7T6qcEex0bGOsju4M0Eg77EUUM/4J4Pc9CWH2PzZ
	 VsrXNsI8hcWP1UUuIp3twOqrs+oZeHrZv/xoVLKZ6/NEZ6W5FjDXuL+5w3RiKrBxGA
	 PiG0ebp3YpbDobrzB3ehb1OkP04JZMqc3VSAbNRk2cEMJKS4nHc15k00YcuU3DfGKi
	 NAhBvQyXwx5mw==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BC8eCNo035292;
	Sat, 12 Dec 2026 16:40:12 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 12 Dec 2026 16:40:14 +0800 (CST)
X-Zmail-TransId: 2afa6b1d086eaf0-90b8c
X-Mailer: Zmail v1.0
Message-ID: <20261212164014553B619uMfzl7oahWgKI09rk@zte.com.cn>
Date: Sat, 12 Dec 2026 16:40:14 +0800 (CST)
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
To: <xinghui79@qq.com>, <ukleinek@kernel.org>
Cc: <linux-pwm@vger.kernel.org>, <ben.dooks@codethink.co.uk>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gcHdtOiBkd2M6IEZpeCBydW50aW1lIFBNIHJlZmVyZW5jZSBsZWFrIGluIC5hcHBseSgp?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BC8eCNo035292
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Sat, 12 Dec 2026 16:40:19 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1D0873.000/4jmfyq0J8Tz5BNRf

Hi Lin and Uwe,

Lin's patch (the list copy did not reach my mailbox, so this is a new
thread):
https://lore.kernel.org/all/tencent_D0442326FDC51A1492E1D5828602AE2DD305@qq.com/

> Resume with pm_runtime_resume_and_get() in both functions and propagate
> a failed resume.  In .apply() drop the reference again when configuring
> the timer fails after a successful resume.

My earlier v2 also drops the runtime PM reference when timer
configuration fails while enabling a previously disabled PWM:

https://lore.kernel.org/r/20261108151129320DvZcvmWq81VyEepd79a-f@zte.com.cn/

Lin's patch covers that path and also propagates resume failures in
both .apply() and .get_state(). I'll leave my v2 out of the next PWM
series while we decide which patch to take.

Uwe, would you prefer to carry on with Lin's patch in this thread, or
keep the reference fix and the resume error handling as separate
patches?

Thanks,
Shao
