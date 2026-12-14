Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278366;
	b=oRamRs1JIMiTaJ8NLqR70IJIAfoLns+oUThege03gUfvlY3byLTUc49S5R4uzTWDP4Hx
	 STsB4RuIW0d/hyJD6TtB9Ifa0BcCN2gYFd0vlpdWmSa4nC/3L1SvSpgLpX9aq3dg+tL13
	 /G3N56RNTIxQx2NdKM2xt1+2FUMi4jtTv03WqeBhyB5cAcHogEK+a/fv2CpwAT3aAYlui
	 jJN+3rQ6aW9A9kfTKAbdBGKlT7k4V9CS0iyaW2LEo/+Hg0L2tN/UQD5Ey6CmxjYTGTF9J
	 TfMDx0I4VdhryilN/XZamx5raSifPV77UsoiSNlC4ScPMdttBlWcxhezi+19Kj+73nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278366;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zT0RZKvmx7zn10JFVXVeCDh8eS4pzhbeAhvRUd3uwQI=;
	b=3VG5bQOPQvh/noZpOfemhsda2MU+l+eSEngTxtMQU22DsCwmzCtflY/Ps3AVzh39qFEq
	 Wq1T6CRvWOZtBjdIu8Qi1HjFHBAMZJu+z3lUYwwJm9oNm+8leQjNHT53Jtlhvgy9fXCOk
	 scMwa6TBtwCIAWIefHe8oI5a8CBePJ2Ie3MxyjbxJ4ivZx1EYo8ZOvSzkxmB6CxdAFWy2
	 hsX0Gti1cg2qqkdpkraM1OvGQiieEQzhBTZqHiTduJBWONi+ZR0rGGm6y7bnCPhOu9pUx
	 reQBfF4PirdCT9xQmaIyQclza9X/L9Uz4R+BOQMP31YCb8MwFpfvPcpzt1Ka7/oGP1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNY6bM2+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39024606A31F;
	Mon, 14 Dec 2026 19:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNY6bM2+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797278366;
	b=CX0jZoGVpPzKbmcIPEshTlzRjVbPlW8gwd9BmDQwWPE8xR8FaZ4vfOTPpS9zhhRpxNg9
	 1meIgX2L5T1a17hz9z83SOdzGY0oH3O6/NOgFGyMDMo35MLCdckXX9MEaauOJ1Akrf6Fx
	 hj0+d6PlrgLvdzpNzCTGMFFq3cMgw+7n63CaisgdV9aiya58hyBpKMCV19ZHzLttqr9LT
	 if9p/tnzmJ5pkgJrycDTL5rSkJGEQCqo1xwn/DY8E86yGKmsV12SMR6M1g+pjj7dRYOqa
	 vDSrLZb8r5l8sjqzxCSkv/MXxrP8VOLrC3TNoPrG38FEQ0+lDYn2emkMlWd88cOUaZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797278366;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zT0RZKvmx7zn10JFVXVeCDh8eS4pzhbeAhvRUd3uwQI=;
	b=sP0scZ+iKAesALKYMXyW00UXxAzjRnN4XvfKKm/n8k00OvDkhyk0jG5/PdadJlYdpnKp
	 ICP5XU5g21BPrHcPW6oEgWcn3SM6no476mt5Wg3jJM3/qk7dRazY+Wm2NsDJbimmTStDW
	 SooAibCbGNGV1yEOeB4UClhLaN7iiQc+0SCWJsSYM50MG/fGU2LRwiHcRqo0pvQ5PRNd8
	 6zn/uPpfPAOuRGs+KwGUuxbSyW2KiTwAOWO/0iIZ4PZzjPIOhrZc1VhVwoZnPWgbPi9bD
	 nzs5elKxKnykDKYaNUKnOoQdjut4m4P9xqWbF1pbdeadrFdKb/o53MyokR+ZwkOGIsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A2F31F01564;
	Mon, 14 Dec 2026 19:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278366;
	bh=zT0RZKvmx7zn10JFVXVeCDh8eS4pzhbeAhvRUd3uwQI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SNY6bM2+UXINBB2tcQthC+MEdOZcs3TJhygxLnvNoG59l8lbOZ1cGhKPVmDQpSc56
	 wjOV76EvpFN61k4ELUGoRSOuddy7eLFmv7c/aqYyf4d0lT3mUxLIRTvYIUpzDC2yYD
	 T5DUK2spBlOq9o24D686fILfvkS6d4umPuIgOpiJgHDILYqPxIY9ChmAdlntF+XzWQ
	 XBmd0LsWjB33+9UD/VL0iog58ZlPxt5Te12dwnTRQoGSVOOUTA1YOXCtPgDVs/B1hv
	 sj2ktswJfb+ofKMnGVtEzm0bjlSBOdHvSPsehAPCg7x22hiKJzHtSeQn6xq2cjfd1i
	 UQitHM+zfH64g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1767553CED;
	Mon, 14 Dec 2026 19:59:25 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 14 Dec 2026 20:59:14 +0100
Subject: [PATCH v5 1/3] dt-bindings: pwm: amlogic: Add bus clock for S4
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
Message-Id: <20261214-add-t7-sys-pwm-clk-v5-1-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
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
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aC14x5rnt+V2S9vKpY+ePwCd3avV7pH+3SL7vvfJl2x
 zTgqJVURykLgxgXg6yYIkv/XMsT7y4fPfN1j3oKzBxWJpAhDFycAjCRdU8Y/ud58Jv4vDjKo2U2
 hb+07dTxIg2P/3ZGWzdXRxfO4PQx9Gb4X/Mtxf5I6U6uE+52vdEh4pfCXthmqhrNWuh9vcOyWfQ
 +JwA=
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


