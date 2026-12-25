Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=123.124.195.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191816;
	b=w44RG1JlB7jqB3cnndBWPVY+4k0xgKbcP+wlI5nKjaVu3oJqggmjGJcFt2vjP/wxZdbP
	 qYu0QDyCoQthlq2SgXqSptHGktk1msK7+m9ULHhxX8RGHEoFNu1qRPE9C63z8bU6zEWRU
	 nYV9paviYwcHsziHDFUALKp23mwaEY9WVhwUz1IZF9ld+cJZEClcUpjkwoGDcnxEGbE1+
	 PanXkCVKvaXh0zEkzmm04iBA/mkN4ReAUSZZtcyBMM8G4fpN+kMqp6pIzXLubHmOKHgOj
	 Joi1QET6ZEz8mZyYnRhUVMYMQFrkglWKX0xF+USu963FhYbWNLy5CnAiIk9yaSuIfhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191816;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7Zk7UYndmndsKXd7iz+8ejOzBcaZdLQ3zgVoHo0YRkQ=;
	b=xkW7WKm4qw1nq+5WWg9sqMNZZN6fadsTMTEGtabSwS1cIQQahewRk7qiUuhmrvn6GUSv
	 CZW0HQs5g/zJLUzRblGBRl/Yq3mEqSxuQ/8ukSLiOYErR1ICjjB6acvabmJBCMzoszpJC
	 d0BANd0GuYigUtALqV369bstVIWI55lW4NkHDSzTR82MvZaHx3jZttZitjoTKfT3Lw85b
	 m+u4+962VHrtQQLSSkI/BYTj3CDQ5KjrAcF0/VuEmzHgqk8uNfhlgU2v9B9PZva2+C+bD
	 o6OmBuy31oaIanDKh+UpTP5c7SRCAXla9sOEgv+aieeMYt3+m0oPvTzmHvTIo5kkP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eswincomputing.com;
	spf=pass smtp.mailfrom=eswincomputing.com;
	dkim=pass header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=WhH9M0VL;
	arc=none smtp.remote-ip=123.124.195.78
Received: from mail.eswincomputing.com (mail.eswincomputing.com [123.124.195.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CF9606A33D;
	Fri, 25 Dec 2026 09:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6CF9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eswincomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=eswincomputing.com header.i=@eswincomputing.com header.a=rsa-sha256 header.s=dkim header.b=WhH9M0VL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=eswincomputing.com; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=7Zk7UYndmndsKXd7iz+8ejOzBcaZdLQ3zg
	VoHo0YRkQ=; b=WhH9M0VLq9ywGZSx5/h66R7m6F5Ec3FYROzUgcuy2xmOfEBknv
	5BeF3V4S7MaXrTvg0f3KF6rJof8AMV6mDIGU+hzcjkClETUsZuIiZ7tkM7jg69jQ
	Uy8C036vTIj7V/G69NLTr96UJWIfPqo6KdA5J0FG/ERRofJs9Sj26SfQo=
Received: from E0005152LT.eswin.cn (unknown [10.12.112.113])
	by app1 (Coremail) with SMTP id TAJkCgAXBeSxOi5ryiQGAA--.22547S2;
	Fri, 25 Dec 2026 17:43:14 +0800 (CST)
From: dongxuyang@eswincomputing.com
To: ukleinek@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	ben-linux@fluff.org,
	p.zabel@pengutronix.de,
	linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ben.dooks@codethink.co.uk
Cc: ningyu@eswincomputing.com,
	linmin@eswincomputing.com,
	xuxiang@eswincomputing.com,
	wangguosheng@eswincomputing.com,
	pinkesh.vaghela@einfochips.com,
	dongxuyang@eswincomputing.com
Subject: [PATCH v15 3/8] dt-bindings: pwm: dwc: Rename snps,pwm-number to npwm
Date: Fri, 25 Dec 2026 17:43:10 +0800
Message-ID: <20261225094310.335-1-dongxuyang@eswincomputing.com>
X-Mailer: git-send-email 2.55.0.windows.4
In-Reply-To: <20261225094204.281-1-dongxuyang@eswincomputing.com>
References: <20261225094204.281-1-dongxuyang@eswincomputing.com>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:TAJkCgAXBeSxOi5ryiQGAA--.22547S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww4DXr1ftryUur1xWFWfXwb_yoW8JFWkpF
	WfuF92qrn5WF13X3ykXr1Ikr13Xa1kAF4xKr1DJw1UKwsrXa1jq39I9ws8ZFWUCrWI9FW7
	WFZ5ur4Yyryjvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBl14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4U
	JVW0owA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwAKzVCY07xG64k0F24lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK6svPMxAIw2
	8IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWrXwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8Jr0_Cr1U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7VUbQJ57UUUUU==
X-CM-SenderInfo: pgrqw5xx1d0w46hv4xpqfrz1xxwl0woofrz/

From: Xuyang Dong <dongxuyang@eswincomputing.com>

The number of PWM channels provided by a controller is a generic
property, so use the generic name npwm (which also matches the name
of the sysfs attribute the PWM core exports for each chip) instead of
a vendor specific one.

The snps,pwm-number property has neither users in the kernel tree nor
a driver evaluating it, so renaming it doesn't break anything.

Suggested-by: Uwe Kleine-König <ukleinek@kernel.org>
Signed-off-by: Xuyang Dong <dongxuyang@eswincomputing.com>
---
 .../devicetree/bindings/pwm/snps,dw-apb-timers-pwm2.yaml        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pwm/snps,dw-apb-timers-pwm2.yaml b/Documentation/devicetree/bindings/pwm/snps,dw-apb-timers-pwm2.yaml
index 87a56ffed09d9..8b64f345f70bf 100644
--- a/Documentation/devicetree/bindings/pwm/snps,dw-apb-timers-pwm2.yaml
+++ b/Documentation/devicetree/bindings/pwm/snps,dw-apb-timers-pwm2.yaml
@@ -53,7 +53,7 @@ properties:
       - const: bus
       - const: timer
 
-  snps,pwm-number:
+  npwm:
     $ref: /schemas/types.yaml#/definitions/uint32
     description: The number of PWM channels configured for this instance
     enum: [1, 2, 3, 4, 5, 6, 7, 8]
-- 
2.34.1

