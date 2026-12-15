Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345967;
	b=Vfwq3gzrTHFAw2HhvC1ErlfT4NXRX9mHkeprzEAauAPO2unVbb//EYlPGsKKQkn3dWF9
	 g0h2LSgzgUPmrHjKFIRczdz9lkcpsitrYlQmjKY0kltIE62R0RBcYdfO+3qkCEsumJbgc
	 +KerhIIoVjuF/bvOp/+33w19o4t1WMCn5sCaIZzqCKpzGO52WnaPXwapwMX5BTPsaePd1
	 bIPIC+IiCDFxPoRPl1EATtWaXBdq7KooJZNNDNvdEYtCNVeEYJPn/EiLVhbB++ZXXnc07
	 QEw+YWO/WQHRakaftmN0+ezo/DLVTIxT/Kh4CK834OhD/2DNN7mDydh9vI/WOtkl76Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345967;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=h6xPHk2bm3v6UR23YwHfQr2b8WrchnPRmjRnElAfJa4=;
	b=uANB8qo3oz2ASMlJsZw854KJmKZGINpmc8offGtcHLJH/HCIBWbkovrekK+2DRgWrXmU
	 WuPusyqhh+z9IDt3fM8R/AiWRuv6kQOjESNbL3T+FAVY5KeTyEGrZ5inHfWBD13GF8mhL
	 rYWzW8FtjkPyDEEMbVLaJVS6mFUCJl1Q8z+hn6UXhug7QoJjn+V00Z6uCRm6tuBNahvj3
	 nT0xSR9bq9/m9VfQAHtJyhUXKz+rJeMY3qqq4xnL3FiLSXcMRZtMciFLUMN9/2cODsosb
	 /73XlLJHKZow3QEKn2SVdnWkgiLaRpWLIOzp6VrYTnPVr6QhOVWrTD3h/Ux0mWQ0hng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkT53gxx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FCE606A681;
	Tue, 15 Dec 2026 14:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkT53gxx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797345966;
	b=3PWDyuYN0/r7B9MLFJF2d4Wa4nWIM1cDXXr4XY+1SOyhgnnLQPXTN3R9SvX+3f+m6LQ8
	 f/gNPE9vClKzLDNWlMIGuHoH/DOmlFkSvk2JG3ELBjfWvQ4g3u+/R/2bzx5h8WD6ZlJiA
	 VswKHYBUFEVEaDUi45Qi+oakfY3/S6Y3ydkEZC7LwXUBqoMgPgfaQH9+J6Y2nfa2l/Dvo
	 kmpF2+zDfsAo+/F8qMC9O0nEW2VDbyMUni7RYCM1L7U5CImLwPjpih0ZTZREPssR75hak
	 dsuXzCaG0lqsVwAAWOlEJ13VPaQfW2it2JcJrsfRuYu1QeyyVnHg3wofNgKnhtJRJDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797345966;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=h6xPHk2bm3v6UR23YwHfQr2b8WrchnPRmjRnElAfJa4=;
	b=tuqLBrrefSKwYdrREx6MhfhPoARL47953JfZhM6VgywNZSaV8gp3TXSaGr1pCMrJNiND
	 8czzyaggcDlOthAFs7Bwj1a1LFiZLk/7vUtnSuxv1uMHmS/Scxl7k/T+I8G4SlrRFEycI
	 y/ei1kGjmLb2gEcooiihLGHtzqnXgXuTAY7Q18nZspwQaFwbseJ7DGHUyac8pREVLGVmX
	 qeaxKrOz57zvR6oxuy+OS0Tqjm6QRtjM/O3noYM1OnKq5vNWNOOHEk6tXGKdrhlefu7OT
	 MKlfKB44GZY4ZbsbNrGyx7+9chZtivXGY2r/vXOdM3BVhaqqvXKEVB5HtHDJRfJjKCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 47BB01F01565;
	Tue, 15 Dec 2026 14:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345966;
	bh=h6xPHk2bm3v6UR23YwHfQr2b8WrchnPRmjRnElAfJa4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NkT53gxxxeW2VeyG0bkVuBFCsaAy/Csuz0aun2BO+L27078p4sLr5wBumvlJ5aubv
	 5RT7ksLqjMlPJ61Po93abtUMgyz1Ffnp90u2haOnKyzFwV8cVJTjXkMRySL2aJYz2N
	 xweI6KfK79Rkm/CD00GC9t9tX3SmhcAxaOmMsnhSerOCg9Tt1M2LRxFKGYI0fE6vNa
	 xNXufgpKeINxUiZqfihNbFwVO+oH/EUbrKW6HvSzKLSVCJdQah9A4G98BfjtIJIcjg
	 HxCZq/H0z68XGb5hWK1WignrAUtzL1yAuq174qG9C/hJLYJ3rLpdxLanON4w4TidFs
	 PjJONJ8txyJyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D2B4541D6;
	Tue, 15 Dec 2026 14:46:05 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Subject: [PATCH v6 0/3] Add T7 PWM bus clock support
Date: Tue, 15 Dec 2026 15:45:44 +0100
Message-Id: <20261215-add-t7-sys-pwm-clk-v6-0-1424cd414ba5@aliel.fr>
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
X-B4-Tracking: v=1; b=H4sIAJhSIWsC/33QwWrDMAyA4VcpPs9DUuzE6WnvMXawI3k1y9pil
 2yl5N3n9rCFEHb8BfoEuqkiOUlR+91NZZlSSadjjfZpp4aDP76LTlxbEVALPRntmfWl0+Va9Pn
 rUw/jh44gMToMIoSqLp6zxPT9QF/fah9SuZzy9XFjwvv0X25CDRps6FFcF8H3L35MMj7HrO7aR
 EvBbgpUhUiNJwodejushGYpdJtCUwV03LY+iDeMK8H8CgiAm4KpghOmgAIDR1kJ9k8g3P6DrUJ
 HCI6lYTZLYZ7nH3e+OBu7AQAA
X-Change-ID: 20260924-add-t7-sys-pwm-clk-f0eff81bee21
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3618;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=/3mKik8d0MkBBitBcruQ4LGN+TSEwAwM21HbT/QF9DE=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7Zi0IqITVfYf7hbn9vrbpzuErrjiZNzSfr6X08FmHccX
 Ddrcf3xjlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAiPDUM/xN+5BdXiP1Wzpsj
 n+Q+44Ku9znfuX8865RvLQ9zOPrLPZjhD6cB2/ZJYvwNC5ue/nPqK3UNEHJ//fronze/dZ5oH9q
 Wxw0A
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr

The PWM controllers on the Amlogic S4 SoC have a system clock that
controls access to the controller, in addition to the two input
clocks of channels A and B. The A1,C3,T7 which fallback to S4 have
this third clock too.

It is currently not described in the device tree, so it is neither
referenced nor enabled by the driver.

This series adds support for it:

  - patch 1 extends the binding with a third "bus" clock for
    amlogic,meson-s4-pwm, and makes clock-names required for it;
  - patch 2 makes the driver get and enable the optional "bus"
    clock, leaving existing DTS' unaffected;
  - patch 3 describes the system clock in the A1-C3-S4-T7
    device tree for all the PWM controllers.

`dt_binding_check DT_SCHEMA_FILES=pwm-amlogic.yaml` test is ok

W=1 dt_binding_check DT_SCHEMA_FILES=pwm-amlogic.yaml
  SCHEMA  Documentation/devicetree/bindings/processed-schema.json
  CHKDT   /home/rony/CLionProjects/linux-khadas/Documentation/devicetree/bindings
  LINT    /home/rony/CLionProjects/linux-khadas/Documentation/devicetree/bindings
  STYLE   /home/rony/CLionProjects/linux-khadas/Documentation/devicetree/bindings
  DTEX    Documentation/devicetree/bindings/pwm/pwm-amlogic.example.dts
  DTC [C] Documentation/devicetree/bindings/pwm/pwm-amlogic.example.dtb

Process finished with exit code 0

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

---
Changes in v6:
- Patch 2: Handle "bus" clock at any position in clock-names, acquired
           once. (Sashiko)
- Link to v5: https://patch.msgid.link/20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr

Changes in v5:
- Rebase onto next-20261201
- Patch 2: Manage "bus" clk retrieval with recently added
  devm_clk_bulk_get_all(). Uwe's feedback.
- Link to v4: https://patch.msgid.link/20261001-add-t7-sys-pwm-clk-v4-0-8ed2b1e0cdfe@aliel.fr

Changes in v4:
- PATCH 1-2-3: Replace clock name "core" to "bus". Thanks to Chuan's feedback.
- PATCH 1: Remove unnecessary duplicated example. Thanks to Conor's feedback.
- Link to v3: https://lore.kernel.org/r/20260927-add-t7-sys-pwm-clk-v3-0-18d66abea4d1@aliel.fr

Changes in v3:
- PATCH 1: Require the third clock for S4 and all SoC which fallback to it.
- PATCH 3: Add the third clock to A1, C3 and S4.
- Link to v2: https://lore.kernel.org/r/20260925-add-t7-sys-pwm-clk-v2-0-f23a22b71a5c@aliel.fr

Changes in v2:
- PATCH 1: Permits to use "core" clock on S4 SoC and all the ones that fallback to it.
           Rename "clk_a" and "clk_b" to "channel-a" and "channel-b". Thx to Conor's feedback.
- PATCH 3: Rename channel clock-names as done on patch 1.
- Link to v1: https://lore.kernel.org/r/20260924-add-t7-sys-pwm-clk-v1-0-05b91e87f0a9@aliel.fr

---
Ronald Claveau (3):
      dt-bindings: pwm: amlogic: Add bus clock for S4 like
      pwm: meson: Add optional bus clock for S4 PWM
      arm64: dts: amlogic: a1-c3-s4-t7: Add bus clock to PWM controller nodes

 .../devicetree/bindings/pwm/pwm-amlogic.yaml       | 13 +++++--
 arch/arm64/boot/dts/amlogic/amlogic-c3.dtsi        | 28 +++++++++++----
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi        | 28 +++++++++++----
 arch/arm64/boot/dts/amlogic/meson-a1.dtsi          | 12 +++++--
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi          | 20 ++++++++---
 drivers/pwm/pwm-meson.c                            | 40 +++++++++++++++++-----
 6 files changed, 108 insertions(+), 33 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260924-add-t7-sys-pwm-clk-f0eff81bee21

Best regards,
--  
Ronald Claveau <linux-kernel-dev@aliel.fr>


