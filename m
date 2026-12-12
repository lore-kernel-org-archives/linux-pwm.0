Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063554;
	b=4huku2LP9ksiEkzf0rPwv0IL+E2uz+VtQVE5NMWIBZ6bpTNXUH/FHbCYkpkOCduwMRT0
	 RKXUk4SSyPqjD42lyljGFGAaPoJYDLB9ELPHBYUetGzsUBSIziU83Fx1ECl0v3RIRk0Gy
	 cf8QIusITGWrjFo87yDlcnatMhX+Gz4WscFSWVn0vkjkLZlYz2dKskvHlXDf2vDYLTmVu
	 aW8wrE5SlGRNF/LXLkanVQKrWOyFLU8G0zTIP46zZISJEKQzQ6BOlIcjYkW3ixPj4wCan
	 7xfLXar2KyeUN5SeK0glH++aa3Wr/pph6TKe32maZB7VGOhenOJyUkJ6BoWllNnE+7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063554;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=pMQ9TwqIlhjQHmdqjcPdX2EY8FGwieuk5crgTY1HyCU=;
	b=q4CZPf4lT8cyiVk+BIuu2V+yXvGLVTvlAZXJsUlNsYrrWzdKGX9XadL22F83nAESAjkT
	 /OjSBJTNlPOZD65CfJjz+8n1sF8ZN4olShSUDa5YzkW1MbakhRqvUCBGC5AMsYiVnpOl2
	 6lfMjgSp72z+wTYjEAdHsfG/ShbYdKxM9Ws60eKWVib6IOc8h9oH9cDoPaoDeUGEt9wZG
	 nb6qfUPs2yEoQlUDDcVcSCYCQ20r49XlmUAkQB58vDb88EIPFJ+wUUtCqudfvhxkizf3r
	 UNxUYmLXj2Em5QhptEBfJWXGt/Ir21LEKXiRGLA3QGwb4d2QqoG6nMsaJTUX+u0SbOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=38yREFrY;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76038606A330;
	Sat, 12 Dec 2026 08:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76038606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=38yREFrY
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jmfVS0yxhz8Xrnw;
	Sat, 12 Dec 2026 16:19:12 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797063552;
	bh=fa6KeL6y0IQyWwexFxSd05Q0kiqQgVnchiVvahNOALU=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=38yREFrY2eAFFSg4rpEUN/lM3/Y4tZ/yRY5FgZNi6V2CIB1kNI6Ech6grM2TRZkzl
	 AxSaeZ85V0lwlPQTwUfths6HqXgpSoJSEuQGkiI//Q6q1Vk1zuWizr6JSQ/H0AhGoe
	 sW76Cd3Ha7GQqfGI2KQmB6wMx6t44bNjW9iQ1M0f7Pq0S/AN51Ewm0//k2jluusYEw
	 /MyENHcek6EE2XUF/CSZG2YltMUxMn4WNZ+dJ1fGQPf2qeLOElxlSvw10IPvocNI9i
	 no81BwcVKDaMFPCXYpfduU8Erl1sWPsoBNngm0mSSKl3QnXzaRNE2dmzOxyg0aAkC1
	 umALE2prnK3dA==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BC8J2tp066351;
	Sat, 12 Dec 2026 16:19:02 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 12 Dec 2026 16:19:04 +0800 (CST)
X-Zmail-TransId: 2afb6b1d03789af-75a66
X-Mailer: Zmail v1.0
Message-ID: <20261212161904405zlO678RjixsseYR7X_RzB@zte.com.cn>
In-Reply-To: <202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn>
References: 202612121618573235BlUtLoTVRlI-1A9g_Rlx@zte.com.cn
Date: Sat, 12 Dec 2026 16:19:04 +0800 (CST)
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
To: <ukleinek@kernel.org>, <linux-pwm@vger.kernel.org>
Cc: <laurent.pinchart@ideasonboard.com>, <heiko@sntech.de>,
        <benjamin.larsson@genexis.eu>, <nuno.sa@analog.com>,
        <linux-kernel@vger.kernel.org>, <linux-gpio@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>,
        <linux-rockchip@lists.infradead.org>
Subject: =?UTF-8?B?W1BBVENIIHYyIDMvM10gcHdtOiByb2NrY2hpcDogRml4IHBjbGsgbGVhayBpbiBnZXRfc3RhdGUgZXJyb3IgcGF0aA==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BC8J2tp066351
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Sat, 12 Dec 2026 16:19:12 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1D0380.000/4jmfVS0yxhz8Xrnw

From: Shao Mingyin <shao.mingyin@zte.com.cn>

rockchip_pwm_get_state() enables pc->pclk and then pc->clk.  If
clk_enable(pc->clk) fails the function returns immediately, leaving
pc->pclk enabled.  The clock therefore stays on after a failed readback,
and its enable count grows with every retry; unbinding the driver then
hits "Unpreparing enabled" in the clock core.

Disable pc->pclk on the error path.

Fixes: 11be938ae003 ("pwm: rockchip: Enable clock before calling clk_get_rate()")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
 drivers/pwm/pwm-rockchip.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-rockchip.c b/drivers/pwm/pwm-rockchip.c
index 050ca8aad0ca..17cf1e28a3c8 100644
--- a/drivers/pwm/pwm-rockchip.c
+++ b/drivers/pwm/pwm-rockchip.c
@@ -76,7 +76,7 @@ static int rockchip_pwm_get_state(struct pwm_chip *chip,
 
 	ret = clk_enable(pc->clk);
 	if (ret)
-		return ret;
+		goto err_clk;
 
 	clk_rate = clk_get_rate(pc->clk);
 
@@ -100,6 +100,10 @@ static int rockchip_pwm_get_state(struct pwm_chip *chip,
 	clk_disable(pc->pclk);
 
 	return 0;
+
+err_clk:
+	clk_disable(pc->pclk);
+	return ret;
 }
 
 static void rockchip_pwm_config(struct pwm_chip *chip, struct pwm_device *pwm,
-- 
2.43.0
