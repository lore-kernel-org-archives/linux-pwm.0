Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605005;
	b=fL5mheVs+RO4eFb/S70d+uPFSq61cKtcY/SRllYTYTlWyXYgwY8ialEKM/bsASe9QJXF
	 EtgKbIVUojdlekR/gsFk+rZAsKTQ6MjtPIjzNqghtjeO8dhuyXkn4xHGl5s0QriIu4oL4
	 ZPcoEEGbww97A+p1xVzPaNLqw9+OQNZ225rKJ8jwRmpiuWEwINw+vjj9idPkHCFlkr+SF
	 JlyvJfjK+Sa3zQjpiQMIKt5+j1EK8mE3seo9/CK/XzERg2hMgaqMkYk9eV+r1M9VcPrLh
	 egmpXsIWNWXf9L0i3pcbxZT4nBXC9R1i0iHM2AhRQeluYzKX6RoK8m3FfpDrLQGSWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=icxR9oL2i1orLFoeGKWApTRLs7CfAUASbbSX9VN17Hk=;
	b=nenPbRThc81dQIUZWH82zE/T3XGmwHwKFgY8BAa2oooWrlOxBJ/OvMYO29GTa5GLEkSX
	 R21rVWAK37Jj6FzbGVE2/OFwf5J+vQPGjqpjSAewj7/LSV2p16cRsvkmr4MS6/2vs90l7
	 xvCvdATCj/9ZvRRojjqVM4WnoIQiejyNhuGxhOfwj8jRrSIPZbp6InDPzqPcEBCOjtkKr
	 RJvPS8yoDNBcvUjhrLhbXOdJj3EPZpq6njcBvO46qy/hc6aenqDggaoePBcYaeZAboozS
	 6qIU/HIMOSkmZhluWIKYQa9ukxWxv1LHQD6wJ8cVkdv4VrTofbEgIzd964q0nYAO2sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nf/pm5TA";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D249606A32F
	for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 14:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D249606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nf/pm5TA
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so4993095eec.0
        for <linux-pwm@vger.kernel.org>; Fri, 18 Dec 2026 06:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605004; x=1798209804; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=icxR9oL2i1orLFoeGKWApTRLs7CfAUASbbSX9VN17Hk=;
        b=Nf/pm5TA9qOjzbYvBuj1z2YXMRMPUOTBb2pld9diUMUWfvB8NDZ87hhekO8PqWvy/m
         SrVJKvxmYZABCoHi5SCSMLpG5mB+SINUlUbAVki/++TRZqYgnGIeUApouA6LWodLeaH0
         aeK/CqYtdNSm605MA7IpffWW8UC58LYUcAxODT8Jhkst7jIRonUwiPRAaNDhUDvEER45
         HsxVFlKCBfGeNONkueu0pc9y0GlT5thGbfqE1bm1SabxhSs8Qrm8xnDmeo0kiLXy+IdY
         YX4xqq5QvcBhR+Y1FDIBw/6KQzL7ej4dbsjaHmmPbMsr3kKHn48MrWRusWBITMLGQ4ef
         Vu+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605004; x=1798209804;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=icxR9oL2i1orLFoeGKWApTRLs7CfAUASbbSX9VN17Hk=;
        b=1L7czV55fArK/GpF9yclife6YTAINJE+nw+GYTHxiiUdlIjAnxatnn2vtkWooIfHT2
         6A8Tre1Xa8V7wftuKlQHOalavgHJm4TpTB01RVmf6cdffuqOWEAuCczHrYQIAU55z2nS
         44Os/Lfh9ew3B1B8s4YDOkhOxet2t+cr4RsijTSpE6i1jcjuPOgmaVLnjlIJFVV8ld+8
         7PTIyoq/fkPrr1OVFVU67zUNBN2oYqHmmJzy1qh1DffpOTUeAGWPDWzyWimdO32AU1Rc
         ontpvnyjzpcdMr1tQxtv79991TvNJx8tDPWgBDos8WP9myIbirywZCx4G0ausihk0dLR
         qeqQ==
X-Gm-Message-State: AB4q+uH9XYchXXBj1S3VKv0rtIJpx21mBWoA+F5vlnm/hCI8ybZmOyMH
	Xf7EEZ4CaYa8NKahyUeZWqr83/jBuQ+U4lQcHcA2IkkVo8G1GliMrmo3
X-Gm-Gg: AZFdTZcKbr9eSI/s3QC+CTO1xQkTmOAHxA5i44sr8E5D49eGCzdEkjwC+GcIVUDlzdP
	u3PGgjTWyQvsrFfITgP+aS0UK464Z1SDd3OinZ2iXR0T5ao8GtWowjA/h9LBkHTlt6LyzshxrLl
	NxokQXmKynl48YwdjLBhkaKqgl2GoL5bhELVolPANO+cOMOsIHw41okfCBe0k1LX5Seu741r0fn
	bkXuRcqi4nmH80LKjafkmA0jsnMuSt9kwRQ54lpEp8112Ez3TYRpghWulV6XkeT20f0M4pm7rh7
	LMpMIHkqvZ/GSc45aYefcPIOHAdWFC0iZ+/ypFI51DiThTxdhmT2OSddHFd+N1GpApa2ijBQ3ag
	LvyGwx6Ea26BeDAOSHf1KMFih3n7NLC4HQIhu8ic2Z6ZxaSfzdzkvlcxBT5/1ASa9aHOLznolAR
	h+g3ROJlSd26J4K5xayrn1yo6YuGYEmkhAbU9yhKDXjVmwka7gnyG/DSU+8yeNuDmKbXXl6QV5k
	s/IChehYsLBABHZj1hDp2ncjoX8NddSGgmFWf2ConZqzVMRICFKNG/5hX3/xErGEcj0ecOAC4gF
	MqqjAko96tSj6UefE4SS+HaD/MS3CHAtcxJcAQcyo5boZ96cBBnpDEmbGnMNJor9uAe+Va1kBA=
	=
X-Received: by 2002:a05:7300:6ca8:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-38a725efdd7mr6720996eec.18.1797605004122;
        Fri, 18 Dec 2026 06:43:24 -0800 (PST)
Received: from Black-Pearl.localdomain ([106.200.31.113])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm36788756eec.24.2026.12.18.06.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:43:23 -0800 (PST)
From: Charan Pedumuru <charan.pedumuru@gmail.com>
Date: Fri, 18 Dec 2026 14:41:07 +0000
Subject: [PATCH v6] dt-bindings: pwm: st,sti-pwm: convert to DT schema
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
Message-Id: <20261218-st-pwm-v6-1-59852fded6cf@gmail.com>
X-B4-Tracking: v=1; b=H4sIAANGJWsC/23NQW7CMBAF0Ksgr+sqHseOzYp7IBbOeAyuGoLik
 Bah3B2bSlEEXY2+9N+fO0s0REpsu7mzgaaYYn/OQX9sGJ7c+Ug8+pwZVKArLSRPI7/8dFwEcp4
 05iNZLl8GCvH3ObQ//OV0bb8Ix6JL4xTT2A+356dJlN7b6CS44LUyCGhsU1m3O3Yufn9i37EyO
 sGamYVBZthY8KqxCglemVwxUAuTmTkk24ZgjAL7yur/WZ2ZVcY3Xrc+yDem1swuTJVvVgZoA6E
 0uGbzPD8Ag0bsD4oBAAA=
X-Change-ID: 20260613-st-pwm-1feade6cfea3
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Charan Pedumuru <charan.pedumuru@gmail.com>
X-Mailer: b4 0.16.0

Convert STMicroelectronics STiH41x PWM/Capture controller binding
to DT schema.
Changes during conversion:
- Fix compatible string from "st,pwm" to "st,sti-pwm" to match the
  actual hardware variant naming convention used across STi bindings.
- Drop pinctrl-names from the required list as pinctrl properties are
  inherited and validated by the pinctrl schema.

Signed-off-by: Charan Pedumuru <charan.pedumuru@gmail.com>
---
Changes in v6:
- Change maintainer to "Uwe Kleine-König <ukleinek@kernel.org>"
- Update "clock-names" binding to support both single and dual clock configurations.
- Add "maxItems: 2" and use enum-based validation for "pwm" and "capture" clock names.
- Link to v5: https://patch.msgid.link/20260629-st-pwm-v5-1-a93f2bfec38c@gmail.com

Changes in v5:
- Enforce stricter validation of the clock-names property.
- Link to v4: https://patch.msgid.link/20260625-st-pwm-v4-1-958d7d6bdf39@gmail.com

Changes in v4:
- Fix compatible to "st,sti-pwm" in examples.
- Modify subject line to point to the correct YAML file.
- Link to v3: https://patch.msgid.link/20260625-st-pwm-v3-1-ace9bff88529@gmail.com

Changes in v3:
- Fix compatible to "st,sti-pwm".
- Drop pinctrl-names from required.
- Modify the commit message to explain the changes made.
- Change maintainer to "Lee Jones <lee.jones@linaro.org>".
- Link to v2: https://patch.msgid.link/20260618-st-pwm-v2-1-c792d5795ce2@gmail.com

Changes in v2:
- Add the missing interrupts to the required following the old binding.
- Modify the commit message to explain the changes made.
- Link to v1: https://patch.msgid.link/20260613-st-pwm-v1-1-458c2c89709a@gmail.com
---
 Documentation/devicetree/bindings/pwm/pwm-st.txt   | 43 ----------
 .../devicetree/bindings/pwm/st,sti-pwm.yaml        | 92 ++++++++++++++++++++++
 2 files changed, 92 insertions(+), 43 deletions(-)

diff --git a/Documentation/devicetree/bindings/pwm/pwm-st.txt b/Documentation/devicetree/bindings/pwm/pwm-st.txt
deleted file mode 100644
index 19fce774cafa..000000000000
--- a/Documentation/devicetree/bindings/pwm/pwm-st.txt
+++ /dev/null
@@ -1,43 +0,0 @@
-STMicroelectronics PWM driver bindings
---------------------------------------
-
-Required parameters:
-- compatible :		"st,pwm"
-- #pwm-cells : 		Number of cells used to specify a PWM. First cell
-			specifies the per-chip index of the PWM to use and the
-			second cell is the period in nanoseconds - fixed to 2
-			for STiH41x.
-- reg :			Physical base address and length of the controller's
-			registers.
-- pinctrl-names: 	Set to "default".
-- pinctrl-0: 		List of phandles pointing to pin configuration nodes
-			for PWM module.
-			For Pinctrl properties, please refer to [1].
-- clock-names: 		Valid entries are "pwm" and/or "capture".
-- clocks: 		phandle of the clock used by the PWM module.
-			For Clk properties, please refer to [2].
-- interrupts:		IRQ for the Capture device
-
-Optional properties:
-- st,pwm-num-chan:	Number of available PWM channels.  Default is 0.
-- st,capture-num-chan:	Number of available Capture channels.  Default is 0.
-
-[1] Documentation/devicetree/bindings/pinctrl/pinctrl-bindings.txt
-[2] Documentation/devicetree/bindings/clock/clock-bindings.txt
-
-Example:
-
-pwm1: pwm@fe510000 {
-	compatible = "st,pwm";
-	reg = <0xfe510000 0x68>;
-	#pwm-cells = <2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&pinctrl_pwm1_chan0_default
-		     &pinctrl_pwm1_chan1_default
-		     &pinctrl_pwm1_chan2_default
-		     &pinctrl_pwm1_chan3_default>;
-	clocks = <&clk_sysin>;
-	clock-names = "pwm";
-	st,pwm-num-chan = <4>;
-	st,capture-num-chan = <2>;
-};
diff --git a/Documentation/devicetree/bindings/pwm/st,sti-pwm.yaml b/Documentation/devicetree/bindings/pwm/st,sti-pwm.yaml
new file mode 100644
index 000000000000..3ca999f0d5d5
--- /dev/null
+++ b/Documentation/devicetree/bindings/pwm/st,sti-pwm.yaml
@@ -0,0 +1,92 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pwm/st,sti-pwm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: STMicroelectronics STiH41x PWM/Capture controller
+
+maintainers:
+  - Uwe Kleine-König <ukleinek@kernel.org>
+
+description:
+  The STiH41x PWM controller supports both PWM output and input capture
+  functionality. It provides multiple PWM output channels for generating
+  variable duty-cycle waveforms, and multiple input capture channels for
+  measuring external signal periods and pulse widths. PWM output channels
+  and input capture channels are configured independently via
+  st,pwm-num-chan and st,capture-num-chan respectively.
+
+allOf:
+  - $ref: pwm.yaml#
+
+properties:
+  compatible:
+    const: st,sti-pwm
+
+  reg:
+    maxItems: 1
+
+  "#pwm-cells":
+    const: 2
+
+  pinctrl-names:
+    const: default
+
+  clock-names:
+    items:
+      enum: [pwm, capture]
+    minItems: 1
+    maxItems: 2
+
+  clocks:
+    minItems: 1
+    maxItems: 2
+
+  interrupts:
+    description: IRQ line for the capture device.
+    maxItems: 1
+
+  st,pwm-num-chan:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Number of available PWM output channels.
+    minimum: 0
+    maximum: 4
+    default: 0
+
+  st,capture-num-chan:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Number of available input capture channels.
+    minimum: 0
+    maximum: 4
+    default: 0
+
+required:
+  - reg
+  - compatible
+  - "#pwm-cells"
+  - clock-names
+  - clocks
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    pwm@fe510000 {
+        compatible = "st,sti-pwm";
+        reg = <0xfe510000 0x68>;
+        interrupts = <GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>;
+        #pwm-cells = <2>;
+        pinctrl-names = "default";
+        pinctrl-0 = <&pinctrl_pwm1_chan0_default
+                     &pinctrl_pwm1_chan1_default
+                     &pinctrl_pwm1_chan2_default
+                     &pinctrl_pwm1_chan3_default>;
+        clocks = <&clk_sysin>;
+        clock-names = "pwm";
+        st,pwm-num-chan = <4>;
+        st,capture-num-chan = <2>;
+    };
+...

---
base-commit: c425609d6ac4012c8bbf01ec2e10e801b1923a7b
change-id: 20260613-st-pwm-1feade6cfea3

Best regards,
--  
Charan Pedumuru <charan.pedumuru@gmail.com>

