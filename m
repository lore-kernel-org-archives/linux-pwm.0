Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039988;
	b=jR9KrmSXcMaNT5b2rUkiOh9IfdGFOgdeLsh3mZuvNnOpe2zGvFziZi3VH4PWS52eH3i+
	 nPIgFXqA36C6uzscWjv1OqnlHrjBkv3MVrc50zUVpU9JPsGRHqb5uLfXQJsI0E0IgqbWG
	 LHtXhEXEmXlrhUc1ZZsJgVNVTQgytlfdPXT6ooRnCSVLbeZXontUgkNfdvukkD+X3Uq7J
	 9v9qGDqpdCteqW2OWGF9wIBxFajw4/UBDMjQGfMf4JDUfAvwidioQE3FRftxQK5+5w0Oc
	 C9ppMCmR93yjKGXZ0/CLoLKhRxaE+mcfkShwP8MPUWCp8I6XFoq1SPWBd5kYrJKl5GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039988;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=;
	b=cuHV0f1SVfR29sp2SM8x95pcrcha/12glg1j/fJX0369FQ1V4GQrUbJJiqdVhanohbVV
	 ZaAboz3/Aq8wFAtX6xQ5iQHD3Kdd8bDJCatjDUjGcjn4YlIQK3pLCpi0KSvDKJHnrykWZ
	 Zj82aZowJi94J4hgRlhuBhew3/Cp3lgem97rLV0jJRXK72LtUWmKVfLSOtZQsL02V2Lf+
	 q/ZQW56M2DvY5I8m8Jyhr+8Xzx5M2ZGCvsChe9eVpAXswuOLZP1OZxIsh5JFBbIy2fQUg
	 6u6yVoN/zcOVjREhAWUQa/ijDds7rCAJdQQzKiu+TFI+8vhGrhh0ULFQICEu5l4Zkrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5WXsGYZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A71606A325;
	Mon, 30 Nov 2026 11:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5WXsGYZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796039987;
	b=yZbtM7Ey+N1p3b+89x56/ZZp9/WEbM20omR5D0w4oOrDXm3QRTIxWs1rwn4tZAGkANrm
	 9haLsMvmMFpw3c+bDmaKx2+HECONUj8Vpotn05y6B87c3DPQucg+RoEAIUN0YOusOK7fj
	 VUYlv485XKl4ktZIktCMfvKE100MZNA9ZK1yvqoxc0akDCMapksz98kz7lY/+5iGIMiwN
	 /p3Cd8tWju1wKlw1TnZL+HubEF4wMJLVWKoxavHwWdSZeScy0R/ZhxSZntUYps1LtVAW0
	 efrr9K8Fdu3LsgaGNymHQXh+4EUdbNm235Dz/Lph1qp03ViGIJp2kgu91G4i0wjmfcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039987;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=;
	b=Tr7wAYH40lkDiMwNyvytJUExLuy8ury50xB3i5Fwy9cMlkOuYMaNlYkQ6fiMxVF+9Fjo
	 ymucQAi1Vpqw+Jq77MReyy/FGej7uBniXtIk9CylHJ6szjm9eVgP4SJlFAGGSMGuEg/0l
	 qNR0tfFz2WDg2y02P98qeTN4/tWXAYVXNGrD6kVuRJJWqKADWsMWc6JT1vr5Xvgt9X8/J
	 2Fd00kIOK9+whLkwxqHNz+E4UAfPFtbiWpUsyoiA6/fHLVrFPQmr6FpZaR9EbKMO3n6PH
	 tpbLxyHc6HxuqdegAVp4YUe9lxQXacL0oFlY0hmlpuvSkeNodGJ2q6ETZIggS0M51PQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B6491F00898;
	Mon, 30 Nov 2026 11:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796039987;
	bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F5WXsGYZQN1dBilvMpsCgN3S0JDVEHPZ6XHw627So5+Sx20SUy/B6RAymok5S4HAq
	 Hw8yCWZPcznLEDvfz9kdrz13s23JWs0FoyIXHzQUKSso+TMukyBSGgbePfzxpGMwLT
	 eA2BHGjGcFGj+KH9PN7tmo0C8huvYeORgehfx8DrorB0v9tcDEqOSz2sDxQw1kbPe0
	 Hpd2+/wqKwLq7VVv+SHpXc+/p5LuTjYTvLHRvmp9Blz8rOPIOJn4bOD0OLtmewaQAj
	 zrbQW40eIl8W7LPlR2PrpOjQR6Po3MiH9H2NvdJiym78R1lQyd6nUyaJLVxwzugGRQ
	 rvQqVcINz5Bpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B572B4E818;
	Mon, 30 Nov 2026 11:59:40 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 30 Nov 2026 11:59:21 +0000
Subject: [PATCH v5 1/3] dt-bindings: pwm: amlogic: Add new bindings for S6
 S7 S7D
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
Message-Id: <20261130-s6-s7-pwm-v5-1-396935d2987d@amlogic.com>
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
In-Reply-To: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Junyi Zhao <junyi.zhao@amlogic.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796039978; l=1867;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=EyhN/nBz1aGm3bA756eZeqYpc8GpJGOBSwKy4zTbe6s=;
 b=5f4weGhZY+t6DVk3v/goIVs/w/9aDy3XvKKnZLgDda9Pb0scL0WjGv64l/oH24SCDkIIxlTGQ
 HZSTEkm0utYAm3Ccwap2VMNwn39Ix6zwAfx8SGPuT3IGVvxHcsW4/M7
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com

From: Junyi Zhao <junyi.zhao@amlogic.com>

Amlogic S7/S7D/S6 different from the previous SoCs, a controller
includes one pwm, at the same time, the controller has only one
input clock source.

Signed-off-by: Junyi Zhao <junyi.zhao@amlogic.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 .../devicetree/bindings/pwm/pwm-amlogic.yaml          | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
index c337d85da40f..93fa97f4011b 100644
--- a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
+++ b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
@@ -37,6 +37,7 @@ properties:
       - enum:
           - amlogic,meson8-pwm-v2
           - amlogic,meson-s4-pwm
+          - amlogic,s7-pwm
       - items:
           - enum:
               - amlogic,a4-pwm
@@ -45,6 +46,11 @@ properties:
               - amlogic,t7-pwm
               - amlogic,meson-a1-pwm
           - const: amlogic,meson-s4-pwm
+      - items:
+          - enum:
+              - amlogic,s6-pwm
+              - amlogic,s7d-pwm
+          - const: amlogic,s7-pwm
       - items:
           - enum:
               - amlogic,meson8b-pwm-v2
@@ -146,6 +152,19 @@ allOf:
         clock-names: false
       required:
         - clocks
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - amlogic,s7-pwm
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names: false
+      required:
+        - clocks
 
   - if:
       properties:

-- 
2.52.0


