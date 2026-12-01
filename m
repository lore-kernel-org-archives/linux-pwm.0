Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796096059;
	b=By+XsH3n80UGK5dUfK301bCh5nNvAl8mNJVdo8s75ai0ceYxM75dcyqwrl/4ubW5S2pa
	 2ZJffMfu94g27gNoS8poFx1VfCj6dSyJWMP2ykiNujmotwrMFJWtdXM0fb1LOPKBKByPP
	 P93qTCdn3jk+SGmH24RLDy/65TYAkbMNL45GRe4Q72vzgcR6LJ+egqsFKlFtNDcNoFGjx
	 Nml7Qcq13sWH+d3ez95hKqEsZvk/zGXxTw5gnVfer/AGwXwlTpThAx/qQFHrNjvZ/ph34
	 +BLxg703ftpJgf0qziM2ri+zXbgtCp6lCszMU9IYEsrVV5xiw5hsAuJVtWv2IVLibGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096059;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=;
	b=O7rsUdQupQsuiuzhiCdmU3PJGplswIY0I876NSN4nfaxwdm8n0BNfETxfITEFSgTVlA0
	 6eqgkrDMzvIkPIOFm9lIpYy5aIargx5qqHX4UNoWjsGDoeqQbvf7WRnWk4cYdUKWWp0h8
	 WffW126AineoCnS6ZUsKtftWmo1Wav4EvjknmLP0bOynZfhVv/bNU1a4yoRJ53l+J4fiE
	 nSCCp8L+VJ3w4XmCb6K/zw+REuJY9mVyXfVy999VjxIM4LgLUjTNaDXep5TTGLHIC9Mdg
	 bl0WtfutHdIkCO/9Nh34VbnUciJzQxNdord2EViZpfZzepMYHY5/C7NkMaanYgbuhxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xsl6AEvx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313B7606A31A;
	Tue,  1 Dec 2026 03:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xsl6AEvx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796096058;
	b=YulfTTUSR46OyKb7EHP1hAa/Ypu6csM18a1ibpRnhY/x7P5T4n7rSNpWzvAwPiQ7Qd8v
	 NAKb7uB45VUOJfjfRqTorD7UWumzo5vLvFJQyVkZzvfKOhet6vO5PTFtJDoveQ3+VaXXQ
	 vB7X/KxpxJd9VPMa4DseP0v+cqRGXuoeLkeufvFIizX25+meTorxFqRxEXzC44XiXRA4U
	 ea2NRYEct3JMpyoGWgF/XBDBF6eoos2q3NZGwg13f+++i8ywC5AAMkaanBLEFhAUGv7WE
	 fk3aIVYzIsyDy7WP2BJoz30rJhq9rTYBX4ZHDLI6S5M6edi726yJuhmL5QgCE4rUH8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796096058;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=;
	b=X6YycNfCrYGHm6TxCl9oq6qzwF3zr7V20EXZGLxDdYPpWq2n1pqMZupF3eE/KeEBJL1X
	 nGDilIOhqEt6YPtphAqNudcFam3egU8VlRtLFtYhWrJXLbdU2Ui6FGckQKqjUUulb7spE
	 ZsjYyEnSog8XrnG5/xCly7t+u0joeppubTX2Bw8bjHq3oZvcUQIMkX+MIgn9vOWde8KQH
	 lfgrOmFH2D8DhPNPQJ3UrBnMTQwYBRsoE4O6e+TzleF6BA1T9uln/3PfOX0jZmb7V670b
	 XfUsg9RI7/P15qvfItobp0S0K4pveo6W2d7CHUqj1G+g1GbzEw+ACcZompQVFSfORUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D58B1F00893;
	Tue,  1 Dec 2026 03:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096058;
	bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xsl6AEvx8B4KQHNUSvFT2CprkWLT6OjLJ1Tv9P1637YtyXV0PW0KE9jNRe3eJmd3a
	 uEZ4ZsYisCTsldFRB9FguB+3IR4IebPQX+nb8e3GesSGcTTb3QIwmygQo3XeHrlibq
	 ydyu5ICtb+MfuJg+gEPnTGMLMp6FrgyOFhIDg2AduD5WPhhP8PBC0zvc/+S+T1+6FL
	 QD0ugl0zxiZMVw1alNdLfZ6bMF1CONPEcOorq1qlS8dWRDksnOpOGBUvq6EhR1ryzk
	 H3fwCYqWyp4E/4uH+anzFMZWNohWICDOkK4WqyX0u3rYm+ru3Abjx5ShBwSIAlxetG
	 QJP5lPuu0UiEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B70F24EB80;
	Tue,  1 Dec 2026 03:34:17 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 03:34:12 +0000
Subject: [PATCH v6 1/3] dt-bindings: pwm: amlogic: Add S6, S7 and S7D PWM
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
Message-Id: <20261201-s6-s7-pwm-v6-1-703cc13d4da5@amlogic.com>
References: <20261201-s6-s7-pwm-v6-0-703cc13d4da5@amlogic.com>
In-Reply-To: <20261201-s6-s7-pwm-v6-0-703cc13d4da5@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796096055; l=1867;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=EyhN/nBz1aGm3bA756eZeqYpc8GpJGOBSwKy4zTbe6s=;
 b=VWP6A0j5zB8K1EBi825553Z+ZNWCquU8xV/0E8ypZCIe8R514tGDF5Htu88+lvlVyf1ZfrqZU
 xljCoUNYbJgABmUhUOryCWwatwK1hZIeGkoL837hWVZKINZSF6L3MAI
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


