Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345968;
	b=yebgaR6qFOy9MnhjF76I+mmbuMF1GtQH1T5u5G2JWMDNRwRWtr3i2kNdxToUYA2xCYyx
	 SlFyvIys1V3PLSKlfsEIQpice/+MRh6n5CpE55YRF2QKYXhZcR45G2B0FbtZ7pw3njrFJ
	 54M6BLuPdGZL+BRfmLG5BJPf/tZOjfo6/P0FfMbWIjgCMPPLC6TFSGmhYX8YH65NSAVuC
	 FYWnp1Xz/bQbCmHnA4bWigx40fAr7u+hk7Y6kvOZ2pG6mKsPJhHXOX26pNYFlaO8ajl8r
	 5HQCAqfyTwEOv8gLIRsn3ZEDPCBsFcKIJMCn6skcM3VRTbCHciaFc940aJ9Rpqu9ihw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zT0RZKvmx7zn10JFVXVeCDh8eS4pzhbeAhvRUd3uwQI=;
	b=sUXZ6mRBJpXf67ln88l6pbkCQ07pM6o/SwlCs3qdF64xQp7C386xwt1Zfv2vG1SwFgR9
	 6lWo+FDOgdcd3w7kavEVlDRsjha1VgmRkR6rU2qLYfJJU+j5vIju4a0cENpsApXJpaC9l
	 2ZABmbVilTLhjgoC8K0UYI86SrwLNipX0hx3FLHdJ0879Akd+Esdk2SYgZTHFNKFA5OBC
	 MJIKww6ikRgKOLWdhEea7JT6Vf4g7olawsGddITUeN3U1KyBAv3Rb3VF+KMm93ed8XvSV
	 yaC2gUqc6yXifJU81utKBHaZr6n4X3Az4EO1TEay6OW9rLY6PdWH63csYp/tfpPw3OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZsbjEpQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A45606A322;
	Tue, 15 Dec 2026 14:46:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZsbjEpQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797345968;
	b=nfoj2lUYDvatOXcuYEePUtgpcQetMNbwnJw89DmG+0QzT46WtdYPY6cz5Lc95RO1qAzO
	 mbxAobqom7NJbWqsOpc4aYoTwvxCWtAJtWWBqOROPOUOpt4aVNMore8pBjssE2RdJttwf
	 FKeUMhPKqcrQlN8DhAAFjYLzTyw3L1tFqyrYxKmoFtUtGjBmJm+1QeS+4ufv0BRRi8L2J
	 GHw+Iauea9h+R1iwuo+UXmWYPhQ6XWqYi+7afBT6hB363Mhjr4mFkhvT6zCfh2FVShccY
	 4ljWLnlMQoT3i8hLZ3hr6faRu1d4aTS8UY3pyhdvfIIofR0l17R/s5j+awhRVVU1r3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797345968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zT0RZKvmx7zn10JFVXVeCDh8eS4pzhbeAhvRUd3uwQI=;
	b=JRHxzx/BbLhxhE2WLBqE2vcuHMYqNdCHgXDgvt+qeXeSdlDr2ylMxLmjZzQqreVR2Co5
	 i18vS+Yw4xiI03whVQ58BrKG+BWxBnfR66ujVKdFsfRufFVTYEBpNtcRzTTCjyL048oiP
	 bLpf8X9Pr825YU8mggDClYW/1F3fFYOZdyb6cgN1e0KNjUXVgjAwtgm4/HW1k59+VPejU
	 GHKhzseWQ5kS4tSreAGno+6qAPzGtQoP8aj67r58DOSzKeH+3PwaJUE3Q57sqDxr+UDal
	 WQmHKeT3c+dymA25smudjxvE6V4pq70B4KFh+ZfCA2uH26hVGyPznjnvbmXZpfmDw3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA0721F01566;
	Tue, 15 Dec 2026 14:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345968;
	bh=zT0RZKvmx7zn10JFVXVeCDh8eS4pzhbeAhvRUd3uwQI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EZsbjEpQpMwWrANZ8i1DLwf2c3t94tfpmbccrtNvZe4cSvpHQOo35R354cSyc8BvC
	 RPZBhvFYg1Q3TV9erGbmFPDRz1xgukyrVI/95Ac6fAF1KSG4P/BnKNnmH1novOa+d1
	 CAfrzPfXwt+eD9KWK/UP97d6vxG0+mBWKj/YveTieqjb1vSmTphFe+PrAkvWjlwZ99
	 tz1VPqh+RLONpb7TSkAO/eS/nZy70vmaWjNlDqj3wWYvM4GHU3gthSdM42qRr8sM0+
	 pSspSQIrbC+SXJeApeoEp5S45QuBekfHYZyq9xGQwkXb2vpdeEp847pB/p+fHdw7aL
	 U8SYDsm2PlbRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 475DF541C8;
	Tue, 15 Dec 2026 14:46:06 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 15 Dec 2026 15:45:45 +0100
Subject: [PATCH v6 1/3] dt-bindings: pwm: amlogic: Add bus clock for S4
 like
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
Message-Id: <20261215-add-t7-sys-pwm-clk-v6-1-1424cd414ba5@aliel.fr>
References: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
In-Reply-To: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2017;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=OL3lsH7L/m1k6xcf3Kd7fX7r8iN8tX6ARFE9/irrWd4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7Zi0Kqn303mBJxeskNeMe/2rYce3tP1EsKF5Gt1mnlLZ
 1h+7P7XUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEykaRUjw+EfZotilwfulTd0
 vLdZzyUm9lm+kFCm5pNOveu8nJ4SkxgZNvFwLZhbn2TfFry8bw6/2xnjbT4u7tpXeDfV5Ow8piP
 ICAA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

The T7, A1, C3, and S4 PWM controllers have a bus system clock in
addition to the two input clocks of channels A and B.

The channel clocks are acquired by index in the pwm driver,
where the bus clock is fetched by name, with optional get
which is silent when not provided.

Require clock-names and minimum 3 items for S4, and devices
which fallback to S4, where the PWM devices do not work
without all 3 clocks.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
index c337d85da40f..6d01adcfe897 100644
--- a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
+++ b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
@@ -62,7 +62,7 @@ properties:
 
   clock-names:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   power-domains:
     maxItems: 1
@@ -143,9 +143,15 @@ allOf:
           items:
             - description: input clock of PWM channel A
             - description: input clock of PWM channel B
-        clock-names: false
+            - description: Bus clock, gates register access to the PWM controller
+        clock-names:
+          items:
+            - const: channel-a
+            - const: channel-b
+            - const: bus
       required:
         - clocks
+        - clock-names
 
   - if:
       properties:
@@ -179,6 +185,7 @@ examples:
     pwm@1000 {
       compatible = "amlogic,meson-s4-pwm";
       reg = <0x1000 0x10>;
-      clocks = <&pwm_src_a>, <&pwm_src_b>;
+      clocks = <&pwm_src_a>, <&pwm_src_b>, <&pwm_src_bus>;
+      clock-names = "channel-a", "channel-b", "bus";
       #pwm-cells = <3>;
     };

-- 
2.56.1


