Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811867;
	b=IyNRY7Gxnf5IW+qM5zTGJN8kkBacb3DuREMZp549CdP6aE2LO6M4/gyr9gQpM2zsBp46
	 oZxTUAehJ5GGLZGm4M0d2zE0WHxQ9UzuLtaXJmdHYa7z3+5E6C6/hNbLaW+jqI2O4goM8
	 V6UDtymgHgmjmMbKJw9PU6/GoQyGAYClg6cpEdCBfJmpmILdOe1Q2ycS0VIl6TfFGIFnJ
	 lsp8MU21Unn7ylk3ULLjU56cugLMHsJD9CwtRBpYPa0i9IV3zeJf+ZZFtW7PZtjfLk/jI
	 bxVx7Yeuu8J4D9PPzyeG39TSb+krDn4ZCsvIkS5zoIphGtLT+2ATQealJMW6lgfCf9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
	b=ZYi5qWeMH9tEW/A6EAjKwfc3OgLQTRqJLDhs0Y459grtD/IM55xwODrSsvyIfOaTIvaw
	 jYBIaRGQoJZYm6P801XHybDohwBn7OgTx5HPHTdl44GtNLfL6DPGQf3bPKusZiSUFHUw9
	 eOxZ76oNfr3TNi0YT7u1slqPmAGaW1iFAS0tmTpghUJmYRALqsHj9Cs+of8469a4fvBBc
	 /PNJgx+efhbMK8Zm6srNcfYik3RKwN0jYsA2bTiSZAKdPeMxEm1lZDmXyxy5BbN4iv/tp
	 ctgVeTCOucQHUGegCXdgziTnHIoCKK4kRFwGadz1fmjAg9mC4QT3p8WOVkDVfGXFuww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj0Tiew2;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEB9606A6AB
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 10:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDEB9606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj0Tiew2
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492690dd5daso596266f8f.1
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 02:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811865; x=1797416665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
        b=nj0Tiew2FpTHwOEBfcbCFaxuQiSFToOLBHSBcrHMBiH8AyHFX6lDk6UILUCJ6uWQ3V
         pEiTqeX6r1CgpcGxWKq6MQtcYBZ4nPNHdhfyP+yM3kb1TMCxUqE2ZB33BIQP63JCJJaE
         fdjIj8sT6wF4ubjSsuVnt9RlzpN6Sbk/QUWRSKEB3HKho2h3Hp5ECvg/hQfSkrio+GtF
         AvRN/I5wB6lqQMu62LJq2SFeGaZh5M/eMmy3QzrzTEiKLmm8J2pAnnsXnPHOWIQy6Ilf
         W1pZZsr9FHkRAI1ONvRxbTOE4POH7a+igbICXU7mAD9y2fIY3OLHKpGosngC1ylbA/2i
         Fy6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811865; x=1797416665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
        b=jGX5Co2RW27F11a4RtWJqLuD99bf7HszttIvXqpGafToAPNX2IRe5oYozSgBxYh25y
         jg5YeSZyTzJBDdrP8vpuIUcITFvNN8uf5Qu8rjpWupLhovmOdogX0Co7rcYQT5Z7wAp3
         d1ANZwiPVIYelAsDVLrdAP8XLJIXnxj4yK9XxqoBzfnIR0UqL2/oUe7bY7rG9ektypm5
         554I3r6IWDCsuML4weo2lYh/kRpXjlCEDdYAAtTSccH+JN6jEeCiSJvr48W5S8iQRljH
         SONiIHxJ7SBOUDWxYdtMzuei3fCjFkZ4DxdN3IuJJwsmHb2bUZ0F8xD/ouHeGak6ydv7
         0caQ==
X-Forwarded-Encrypted: i=1; AL+hErGV74y3kBmp1fhxv4oV3Lzjl2kvJj4nQ3uHix2fbSKC+kOsBaFTaH2kNYtHLBVfkqEiLvkUtLHSPrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYbcfQlSlLbSQjjKwuBEl3x7sfOBUw/z1FF0PEu7ak5IttCyDC
	hUHyDq+xNXRjy6WiRJaaXdaySnC1BCfc+g+3axzAEIe/P8SBksE8sxdG
X-Gm-Gg: AZFdTZcyi1kMlJhXJAWaI5HMWCPuCZzG1zT58lLzhME+Ae39RdZgPc6R8vJCOwco4rQ
	9G91KRU/A4VwxhJO2JeCE3+u8VXltCuW+POPXIigqKJg2EklmL2gmJSYLUnZNjz9E4WjZRUUfGi
	JweP+0z0/1TjSxvPnoRpw4yaBoeihGr5tQsBPpTAz3bN1JVKqA3L99AunKm7CUlMtrcKPlFSyyg
	u0qRCY+h/H0Q5QzqqyFCdG3ofYDG4pNRQtjsEclcdDB5k3x5aT5kVcpi27HNkloIRHGKev7okzY
	iCYJbs/5CU4hHNVnNhNoabJCze+bP+cqKQMwcsK+nkQ+grJquz8P0+rwkXjbjjoWrTZSRDXgAuw
	MOTBVz9bPUsRLJR3G/Bocmf+DpGUhlnVhaRBGm6Fij4x+kNpuhbzWGkf5bMOrkYjvWagVTsCiWB
	/7+QJ7EjzjHbpYz7stnkGn9Jv76d29FbjmMJSAhheRWklu+92HpxPNuXTxFSautPdSmIou11g80
	9XzpJG3JaxQ78u0UZD1yyDaI4V9z7Kt5TnHpGlcIn+2sB2tDQladihoi3SXN8adeZ1KQXArN3Ik
	Yy6c01MhGpPEJcVTDKyG8iTyUUIJ8Lcz1IIb2v+E4r1lWbxekrZNky8fratMOEwlLB/59owKRvh
	L5RU780f19QSvjFEOJ7pQYL/42KdhSA==
X-Received: by 2002:adf:ed4a:0:b0:48c:67d6:a87a with SMTP id ffacd0b85a97d-4e04940bc45mr3559407f8f.32.1796811864978;
        Wed, 09 Dec 2026 02:24:24 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:24 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:18 +0100
Subject: [PATCH v4 3/8] of: property: fw_devlink: Report unsupported
 supplier linking
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-3-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

OF supplier linking is deliberately disabled on OLPC and Intel CE4100
systems. The add_links operation currently returns zero on these systems,
so callers cannot distinguish unsupported linking from success.

Return -EOPNOTSUPP when supplier linking is unsupported. This allows OF
unit tests to skip link assertions on these systems without exposing the
private platform-support predicate.

The driver core ignores the add_links return value and marks the fwnode
as processed regardless, so its link creation and retry behavior remain
unchanged.

Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 drivers/of/property.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 3237361704d6..34609b8339a4 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1714,7 +1714,7 @@ static int of_fwnode_add_links(struct fwnode_handle *fwnode)
 	struct device_node *con_np = to_of_node(fwnode);
 
 	if (!of_is_fwnode_add_links_supported())
-		return 0;
+		return -EOPNOTSUPP;
 
 	if (!con_np)
 		return -EINVAL;

-- 
2.43.0

