Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811870;
	b=DrSW2If5YnI1vjcEEcUMBxmXNLRaRF3RMMVoDDDo+NF71BYUReuNtb5EHI+aLFXkT2cw
	 nwEfrNKQ8PLjqOg7aPdEwF2e2Ajyfowvf1XvCFq7jTf2ooeBMDMJpEnTY6DfEvs3fmhk0
	 lLuiqJ9iSw/ZI3uCzMSVbHo6mw8fqQU8RR6arCPiTw23CFPScQIeOAHdfTcaaleLlUDgl
	 eMzKGdrqzIL7E1yIZj3qqD052EIMsB4yNxpUahHeCnJW5qHIqCrQfCkzYU9SX4yfXq8Y1
	 4z7nh2F9rAL16pIVAVfjzg+KAiDr928SU+oufgN/nt0ElpZnfaRSg1jrhw65/OHng+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ozf54inZbjM/lYIXwnXpLHnphyitSl8wkS8A9Q1oiRE=;
	b=rUbf462hXKX3K9alwcvHqj00Lu91YaL3bg/DQzYcMDmyooiJ4Bee6keX+f9cWyaBaxhp
	 MUaXNLxxn3ZNlQirXZAsf7RRC02l2PlqBZCULiJafO2ISIWftlJIg+ZvKSOz4xVMBijIc
	 C+JHX4bDbCqeesRfQ6mmJ3NO0YVJs1nCg2GKc5oDuPAg9P7CuG5ZTQIwYjjc74cYBqYX3
	 mI4olrN0cdRD9nFIhnb+nnbzWDZBrjbHNXbiA5h3mVYIIeJH/LKNj2hhkSfJeShPbcFqG
	 oMJt+t/NTOXrzYSybrP0CGA4KmTrx6l9iBFjDqTswEt8Adn3+4q8jSSfXRUUrnxUmdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RR9hH7oF;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB7360A2617
	for <linux-pwm@vger.kernel.org>; Wed,  9 Dec 2026 10:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB7360A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RR9hH7oF
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso455750f8f.1
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 02:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811868; x=1797416668; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ozf54inZbjM/lYIXwnXpLHnphyitSl8wkS8A9Q1oiRE=;
        b=RR9hH7oFoxaUzib1pRr+1j/iYdke9XH6wSWOztfHcqvfn/Ttxyln2ssKvSoTGO0vjx
         veqzOd8FIf3kf0KSj9BvcHkyA5wKAn8g1HbRIHdYVRsYNTbF4juNvaqBkaiWQ/kj4miV
         RNclIB7xdknrqaUTs1GmI25HyZkNGzIhnTYz6oDfvMq666qLY8RlLMBji/mxRmEG8/wl
         tEz3XOFoWj34dhSDc8AzX88hstOjbCGZRtgigInCPenJp5jQJ083bjEnryt6sX8hk6Ry
         0nqaA1FvRHSCefQndJt2WBsWIyMDMMZu2YrkenUMbf00GIQ4Fb12weqjNsYNpj2du6F/
         szEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811868; x=1797416668;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ozf54inZbjM/lYIXwnXpLHnphyitSl8wkS8A9Q1oiRE=;
        b=HFw6kO/cZ94jGheb2oiUOEdRLDkFIaBt+iKfEEVMXW4LUWfeeqDmWoYsspf9eV8cOR
         Gf0OZXWJ1dVRO29v65kpATErwvsFt4q5Mvywq+4sZ2fNDOUGVnhzwDsjKERzKmh2UPX2
         QBnbZH9HcEFzES4sXqt9KYYYf2041u3sOsb3o99ByQI1zMYiQownKutAjby7kKN1/tUU
         Dl46PMnnML2Suegl4BPjozrl228X4DfTGF22TxStpdbQ18ny/csnQ3WpBfRCCrqlqX55
         058x2tdRnAmBNkRCdIo0ARAraseTxa4fnm/DyNclyi9+1HzbtO9ZtubzJ+zV2QQjLkFW
         LBUw==
X-Forwarded-Encrypted: i=1; AL+hErH5SXbrgCxXw1r2f6k+D6m/lnSM3RalqiXLS2pNNfZe4sGP48cBsk1wAqPnDjEZSYKEdmRuyMPOLoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFb62rzgcs5Gpc0w+l9+CJ+VV7bJkPDGSZUXifLMjN215adKTK
	etJqvjKw4Hh8hgXbUKjKyC08fdwzuNB6toQeqlLrv9t4CkPSi5NgnPxY
X-Gm-Gg: AZFdTZcG3fCH6mxrhIQ7qA66g3C3zJD63+gmGIXju8JTAwLpkaHjur7TY9KIfeRKhkh
	Sp5jpEpm4EvEDJc8AbevCKitSmtE0KNAVpqYGP173raZVkvh2rIVVoPP6jBTcplDmxjpynig21f
	SkXXiLH32l3btDOl11FT6WP1CKhwM03x8Cnd4YCij67Xn0FoOkB18RoqYcXcGs+t92xW+8rS90q
	tLQwlUQJ0w+AVr9rFZLZZFDh1UCwAZUbuCzB6rznJtVkWv2jahoyS5E1z6fGdXgB4sU/RSzo9sV
	NABaiNXL9fhRJoQx9YoIvEpmwrJh97ihqOIeVTiIZklcMXMbEe8uxlZhaMAVn8H1eT2kKaaGr5y
	CwSbQNgD5uQN6HG1Z25Tl6H6S8/9KPEF2KtMNMcPer8vmNob4DeFkkPVvIlxtQvW+KswGih+MlL
	Y9FqpZmi0OtYDcmTzJsueVdgBB8XaOhAPtuVGx11zVriatK8EydY7TxcKQ59EpM62Z9/lvW0ahm
	/ss/Y1FjXcSE7tPeR1PZ+QndbUUioO5rF3VI5PGq4SPWghny1X9bYf3OvkCB2SBM/LIE5Wl2JAY
	W6xRKvRiDfd0wZ2QockZxxSxMb5CBx+LGEzaNxr3gxKijA9kpzVpKLRpN7+eD0aEvAc87JK0tZx
	+8C2JQMuyQX+n2lrtT3ZIu8hkPXWc
X-Received: by 2002:a05:6000:299c:10b0:4b7:6a63:89b2 with SMTP id ffacd0b85a97d-4e045b74f05mr3219482f8f.20.1796811868147;
        Wed, 09 Dec 2026 02:24:28 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:27 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:21 +0100
Subject: [PATCH v4 6/8] of: unittest: Test fw_devlink with PWM nexus maps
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-6-f3b591e01f1e@toradex.com>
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

Extend the fw_devlink OF unit tests with PWM references routed through a
nexus map. Verify that the mapped consumer has exactly one link to the
final PWM provider rather than to the nexus.

Also cover a direct PWM reference to ensure that it continues to resolve
to the original provider when no map is present.

Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Acked-by: Uwe Kleine-König <ukleinek@kernel.org>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v3: Route pwm-map entries to two providers, use a middle entry (Herve)
v2: https://lore.kernel.org/r/20260910-fw-devlink-nexus-ready-v2-5-17ac82dbe226@toradex.com
---
 drivers/of/unittest-data/tests-phandle.dtsi | 22 ++++++++++++++++++++++
 drivers/of/unittest.c                       |  2 ++
 2 files changed, 24 insertions(+)

diff --git a/drivers/of/unittest-data/tests-phandle.dtsi b/drivers/of/unittest-data/tests-phandle.dtsi
index f5d7ee072c90..1fd465bb8f79 100644
--- a/drivers/of/unittest-data/tests-phandle.dtsi
+++ b/drivers/of/unittest-data/tests-phandle.dtsi
@@ -89,13 +89,27 @@ gpio_provider_b: gpio-controller-b {
 					#gpio-cells = <2>;
 				};
 
+				pwm_provider_a: pwm-controller-a {
+					#pwm-cells = <2>;
+				};
+
+				pwm_provider_b: pwm-controller-b {
+					#pwm-cells = <2>;
+				};
+
 				fwdevlink_nexus: nexus {
 					#gpio-cells = <2>;
+					#pwm-cells = <2>;
 					gpio-map = <1 0 &gpio_provider_a 3 0>,
 						   <2 0 &gpio_provider_b 5 0>,
 						   <3 0 &gpio_provider_a 7 0>;
 					gpio-map-mask = <0xffffffff 0>;
 					gpio-map-pass-thru = <0 0xffffffff>;
+					pwm-map = <1 0 &pwm_provider_a 3 0>,
+						  <2 0 &pwm_provider_b 5 0>,
+						  <3 0 &pwm_provider_a 7 0>;
+					pwm-map-mask = <0xffffffff 0>;
+					pwm-map-pass-thru = <0 0xffffffff>;
 				};
 
 				gpio-compat-consumer {
@@ -117,6 +131,14 @@ gpio-direct-consumer {
 				gpio-singular-consumer {
 					test-gpio = <&fwdevlink_nexus 2 1>;
 				};
+
+				pwm-consumer {
+					pwms = <&fwdevlink_nexus 2 1000>;
+				};
+
+				pwm-direct-consumer {
+					pwms = <&pwm_provider_a 1 0>;
+				};
 			};
 		};
 	};
diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
index efabf7e2baca..dd41205e2981 100644
--- a/drivers/of/unittest.c
+++ b/drivers/of/unittest.c
@@ -769,6 +769,8 @@ static void __init of_unittest_fw_devlink(void)
 		{ "gpio-consumer", "gpio-controller-b" },
 		{ "gpio-direct-consumer", "gpio-controller-a" },
 		{ "gpio-singular-consumer", "gpio-controller-b" },
+		{ "pwm-consumer", "pwm-controller-b" },
+		{ "pwm-direct-consumer", "pwm-controller-a" },
 	};
 	struct device_node *tests;
 	int i;

-- 
2.43.0

