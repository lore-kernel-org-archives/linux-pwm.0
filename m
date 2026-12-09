Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811872;
	b=2lUunj/y3LZh4u5U+D1FvcuarcM5GY4yKKAV/F/bUDntmNKzuOy9/avHPe5Mkd4PZmp6
	 T77eQpvq7HrWhL0Cp0fsoKIA1AK5vIo470pQEhE5RP6iHli1LnS/ZsdWCpAgsdPye5w+O
	 SJ11ubFN2w8re19kN9dd+m5yfKJmcns5Hsz71Rf28E60c548gIOiVkMHCLjyGGp0zQkdx
	 27zGUtJOWH5uayry5/VqLRwMS2ZbpNNTgOSdkau26/JIfE8yftnvxehyhWN5EKPYabet/
	 vTQiOyXguij16iN2yZGl35VF1kin39GLj7DjQJSnueSci9BH8vEOGV0JAm4qzMCQrHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CSKqnVox6bL3GHhKiBgtgK993fnOKeiyRfDIe60LF2g=;
	b=rEWMvzYmX3xBhs2Vc/OR2z0sGyXO+dY4kiZxEj2HvW5jUhtrXKzDpebcVVlzRphXzLEc
	 gzFWXCGfPo9eFLKRdcQ1LYUX8HUIktOmEiDGlc9/+Qyg9UW3fmSc8PRNhgPyYQPGrCYyA
	 MA41bx6eWO3tFAcecob5jJeafzXXPSdJbD0WCnEPygt4CYWAGUefPz8FzwiTLmZ91LGty
	 QCFATVf8kDHry87yUov77nWhXMulzhvf9GLnFSpztPaDdQxaGEhKw+hWweHC1Ix0RwEPd
	 mG43CmkhJ4kVdq32l2aRCfuasUrOFFyNCX23GTociXTosVNr77EKoBdt30NY3GxmgqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApVxP6wJ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FD460A2607
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 10:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FD460A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ApVxP6wJ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so587599f8f.3
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 02:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811870; x=1797416670; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CSKqnVox6bL3GHhKiBgtgK993fnOKeiyRfDIe60LF2g=;
        b=ApVxP6wJUQhKgQ5VjNJs+WJRwuHOH0zCCIrEv2r8HFveQbGOREtCC8AcnO5ixXWASU
         i0SnWqLT3+opF2laYK4d5Q4z2cbqdgisO1jBvgr6Rn99KXPl6FfELFm0qqWRv1Ky+SFz
         eFQ8jPxoEPPYgtbBfAKAJBMXpwyDgCM44JF2F/K9x9l2rUQ2qxPezZfBOMvhhCYX/Cak
         3uYs74mLhgnVR75ioAogrviorFxmVH0DZn3T9TU910AzzvARuYXFpm2s2RTpEY+fO1jV
         /Qcx7as143MbEHr88dv271gArXPThrzCp1IV1Bh8OQPDa3B16FZKjBMaeB06zMfRmIIP
         lZZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811870; x=1797416670;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSKqnVox6bL3GHhKiBgtgK993fnOKeiyRfDIe60LF2g=;
        b=SvLEEAonXx5j7ivO9oW4NzF8Y5dHr1b+inRrpGc/zAl0R6TOwhMRPurhmrkbLl35pw
         XOZPhDO3O1bR+GL9eQT4tdk2TLAeH0stzZtLkfVUcKvw6CsCZ1FeO5spcLhBGDbHtUq8
         rJGeEoHTqzRXLSDXtJyWnXz3Xwu7ebHZFjCw8Iu+LpJK8mx7u8HRP1xkYsQWKBBQdbOS
         AvbOv2iswq/wfzNfX7M1qheN03bworIchfjAXTbOGfQYYvtMxgVEdwSjzMpKvg1es34i
         jhAcKVE5p8hHRAYMqqs5yB08lYbXstHTV2665c5G+sln6XnYUndamoXslFUjkF+6gpuy
         VJ6w==
X-Forwarded-Encrypted: i=1; AL+hErGgSZAhfeHstuV0EU35DYL54C6vcTQZAHu9UL4bfz32QNxUutHreF6XvIDzBiloh5AyFkqFYy3hyhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS4pgQgZQBLFlsrKjPDbJ0zDOcVQF3lbDtfI/Q87b7WguCaYHI
	ufnII0Q48im+prTBI40whcrQpZf1Y/MXRc+8Ktb3u2g4lkh40NigPBwg
X-Gm-Gg: AZFdTZepBm7h2n+WydVOiQuqWBBMf7ilYtVdmkySifGI8IOGDzwaBGMXgXsgWafN7SJ
	F1jahALbDMFeSNYzaQnQ4v1LTar1xBEHdpW4fbbl0DsLb6p7Y9gpkdY3FOYDWQMXt5/4B+Eaq9v
	vaRNtkL7YZckMb2QA7GTFzIRpek4P8jEtZCppr3wsMgS/psB3CdpJaxEV6PmpgfOuNhcaYWva0b
	1xapSKAOeMfX9wFjrimiM2C7poYDlWBngTlSQuSm1wG+xS5OKJKlFo5tVD0b7GhSp3U5b7s5mcW
	dKxei3YVyOCm1f8MfRrOemBZye1RHjY7AslVf9Le2XYNf0UiUnLDD82D76M0wPOSFUNWDGvOV7L
	kmxkCVnGCNJtaCM0ZmI2BXSiYe13Ly5Puzt0rxJKUN2cbkHfXahmfjd+p9GInu0UoBEURwJpa3g
	ZmvO/yiNgpIV26r1A5YgDhHbpyPNi6v60vu1x1qo5f38rVZvxGDuZUhLl8VF8NGrR2+op3gXV2v
	6RVDvn/3G8EIA4W37Q/ZGmLG6BBzYZHFdcC73rcS8nvGJ7yOA7AqH8w+QX6vzHaWAXflSOljphB
	FckGt8afCmsDp7jDVTcBsRvD8cZVEug7N1/me1hqVN3IViw7Xhe4hQ3/6DIwPIn+ThbRVTej4O8
	+ZxQK4lve5iWuHFSbw+sqaOyna4QZ
X-Received: by 2002:a05:6000:25c4:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4e047fedd24mr4616725f8f.27.1796811870350;
        Wed, 09 Dec 2026 02:24:30 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:30 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:23 +0100
Subject: [PATCH v4 8/8] of: unittest: Test fw_devlink with clock nexus maps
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-8-f3b591e01f1e@toradex.com>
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

Extend the fw_devlink OF unit tests with clock references routed through
a nexus map. Verify that the mapped consumer has exactly one link to the
final clock provider rather than to the nexus.

Also cover a direct clock reference to ensure that it continues to
resolve to the original provider when no map is present.

Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v3: Route clock-map entries to two providers, use a middle entry (Herve)
    No clock-map-mask: only clock-map applies to clocks (aacc54c67869)
v2: https://lore.kernel.org/r/20260910-fw-devlink-nexus-ready-v2-7-17ac82dbe226@toradex.com
---
 drivers/of/unittest-data/tests-phandle.dtsi | 20 ++++++++++++++++++++
 drivers/of/unittest.c                       |  2 ++
 2 files changed, 22 insertions(+)

diff --git a/drivers/of/unittest-data/tests-phandle.dtsi b/drivers/of/unittest-data/tests-phandle.dtsi
index 1fd465bb8f79..8f86fcee4093 100644
--- a/drivers/of/unittest-data/tests-phandle.dtsi
+++ b/drivers/of/unittest-data/tests-phandle.dtsi
@@ -81,6 +81,14 @@ consumer-b {
 			};
 
 			fw-devlink-tests {
+				clock_provider_a: clock-controller-a {
+					#clock-cells = <1>;
+				};
+
+				clock_provider_b: clock-controller-b {
+					#clock-cells = <1>;
+				};
+
 				gpio_provider_a: gpio-controller-a {
 					#gpio-cells = <2>;
 				};
@@ -98,8 +106,12 @@ pwm_provider_b: pwm-controller-b {
 				};
 
 				fwdevlink_nexus: nexus {
+					#clock-cells = <1>;
 					#gpio-cells = <2>;
 					#pwm-cells = <2>;
+					clock-map = <1 &clock_provider_a 3>,
+						    <2 &clock_provider_b 5>,
+						    <3 &clock_provider_a 7>;
 					gpio-map = <1 0 &gpio_provider_a 3 0>,
 						   <2 0 &gpio_provider_b 5 0>,
 						   <3 0 &gpio_provider_a 7 0>;
@@ -112,6 +124,14 @@ fwdevlink_nexus: nexus {
 					pwm-map-pass-thru = <0 0xffffffff>;
 				};
 
+				clock-consumer {
+					clocks = <&fwdevlink_nexus 2>;
+				};
+
+				clock-direct-consumer {
+					clocks = <&clock_provider_a 1>;
+				};
+
 				gpio-compat-consumer {
 					gpios = <&fwdevlink_nexus 2 1>;
 				};
diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
index dd41205e2981..e99a57638ef1 100644
--- a/drivers/of/unittest.c
+++ b/drivers/of/unittest.c
@@ -764,6 +764,8 @@ static void __init of_unittest_fw_devlink(void)
 		const char *consumer;
 		const char *supplier;
 	} cases[] = {
+		{ "clock-consumer", "clock-controller-b" },
+		{ "clock-direct-consumer", "clock-controller-a" },
 		{ "gpio-compat-consumer", "gpio-controller-b" },
 		{ "gpio-compat-singular-consumer", "gpio-controller-b" },
 		{ "gpio-consumer", "gpio-controller-b" },

-- 
2.43.0

