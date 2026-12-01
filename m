Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154291;
	b=aFd+l6pxN7amdppDH24GbWhpmd1qpBT+UsnhHtsnPjPP2T5M7P7tPFbjDFojM6N3hFlR
	 lHfjuyi4owkkQjQLR6ftAHBsMV9IYBrGl6Gt0e5aANfPiA1QJYMpgKDAYXbeU887akqJX
	 UkGgZ3NTfflc5JTgC9rvKCMPuz5lmg/NikiX8KDGN0mPCEO/rMGmflxP0npCjM1vV+mI6
	 YL21TvqFctjI/ARvMIg2fu5a5w2909suSJIVdwxG/S8w2KJu2q+SliAu/9co5zb3eogl6
	 FUXSs8kCQRlPVykTNef1RF8PcdsRPKsLKmZwxAl0XkEpKge7tqsh8YiSGu5ulzBWYNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154291;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8HnEc18OAmtkcEdGfI03s5lAApttNtzabpvTovHElZ8=;
	b=cDnn11g4iFyPLYtT/jYaoDuXPeq2bVmv0VQ7VNUGtWlZ+VJTbEnZSPIECsiBBiWLDBhX
	 pObA6GLl2aM04EsGPOIVrw3YnYISO/tDv83kvuGgNqOnsvehj8um+P22IdtHioSTO1DtN
	 6+znWiLc0EFaEEhv310an9ZU8WrAhtTF0LZenhwx7A8+r+ybvyd4ToiP8KZHVZWHX6fLB
	 4Ec/7dOAizLbX5nUZYuLwUELkA59a37Ts9L8iHO+/yYUKdQtOCdotG/I//vUBQbuIU2ix
	 Ek6ga1hWIeN9mbinaEwk1lwcyWyzJ1/xex5wzP/V4yKIFuNDSFCAwvItv3VDwv7/1yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A28606A69E;
	Tue,  1 Dec 2026 19:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A28606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1405:15fc:bd72:1c73:6cc3:2cda] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xYTmN-00AtKQ-1p;
	Tue, 01 Dec 2026 20:44:43 +0100
From: John Crispin <john@phrozen.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	mfd@lists.linux.dev,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: [PATCH 1/3] dt-bindings: mfd: airoha: add #pwm-cells to AN7589 gpio-sysctl
Date: Tue,  1 Dec 2026 20:44:32 +0100
Message-Id: <20261201194434.3132187-2-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201194434.3132187-1-john@phrozen.org>
References: <20261201194434.3132187-1-john@phrozen.org>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The AN7589 PWM controller sits in the GPIO system controller. It has
no resources of its own, so it gets no child node. The system
controller node is the PWM provider.

Signed-off-by: John Crispin <john@phrozen.org>
---
 .../devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml  | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml b/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
index 0785b61bdda3..476f7241bb1b 100644
--- a/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
+++ b/Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
@@ -11,7 +11,7 @@ maintainers:
 
 description:
   Airoha AN7589 SoC GPIO system controller which provides a register map
-  for controlling the GPIO and pins of the SoC.
+  for controlling the GPIO, pins and PWM of the SoC.
 
 properties:
   compatible:
@@ -29,6 +29,9 @@ properties:
     description:
       Child node definition for AN7589 Pin controller
 
+  "#pwm-cells":
+    const: 3
+
 required:
   - compatible
   - reg
@@ -42,6 +45,7 @@ examples:
     system-controller@1fbf0200 {
       compatible = "airoha,an7589-gpio-sysctl", "syscon", "simple-mfd";
       reg = <0x1fbf0200 0x100>;
+      #pwm-cells = <3>;
 
       pinctrl {
         compatible = "airoha,an7589-pinctrl";
-- 
2.34.1

