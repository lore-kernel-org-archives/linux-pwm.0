Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136174;
	b=yz7mniHHmC/keakVhnlBq6u0iK8w0L84aZh72hmiztwLCldHyG1UrgXRUWBh+L8fDAt7
	 7a/RvrnhECtJ+tzHL5hoehfyxVwu9opT1t4EGncElh0hhL/jiAlabuegTW1LDYiiJqrtd
	 Q/PagseRClJWBG05BeUNlc2NWEm4jxYkAmxAwsiCP5qhYiPf9OA3YCMHn+BDZZ7ZopEUt
	 sqH9oAmqeCqt4qtLpnUjs7axxB/VZTSsLJvO6UhJBnheq+nj+hml7snlrrl6RnIQIEhkt
	 YAwT8q6CRZ0Dh6afyia++wjDv8u6Q+0ADFs0H9pf3zWvbGUma89dvcUnVKdt3lKCY6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
	b=nx01RQAtJv731hc0+7+Tck6jX/9RJiOmawdGDIn/XAWWfK5shydfR/fqURBjCBnsQlLN
	 6NKmRUI/Haa56BMN32XEDfC/xovkC0FC/GYBHHZBNuFDXq7pqzP0baJ3hwR1/cYqvV3li
	 IsY0hmLGPpdPwIMHBdFFhQePUEdZPtdz+AOq5dGOPASWaV4bpi8Bz1HrcAV0kWfKl8r4I
	 FqWIeHvJGK+yW42YmGB4DpWpFMlpxZPQMVz2NB1r3jd51wANbwrNAC7Hk6xYMO2XIQeCX
	 /Qj7lrgcb+Kubbd68H9iYgC7oxQyLJNi5JyV+fU7FdLwEOpg1rJLa8lFNnEMFhsF76Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JKWCwITD;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1821A606A325
	for <linux-pwm@vger.kernel.org>; Tue,  1 Dec 2026 14:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1821A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JKWCwITD
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso6493249137.2
        for <linux-pwm@vger.kernel.org>; Tue, 01 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136172; x=1796740972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
        b=JKWCwITD4gCMuaNSe4ndlePvPGpIiFVnIT7UDXC72Vv0SvGlPLY39SPDA1VAbZCGJr
         afgjdTpFYxunlt0D8ZQTLtqGhRYD6dRGPuVdE1NIDerTQcSQfQbzR++NUsFnVh8PSE/J
         M3LEbGQvS44cviGc1mtTNTqn0+Jn8e7gwe5sRRioZC8goLwC22qgU4OOAJ+qGAs0ZmwR
         O7JJuHeqaMvcthblLeIdNYD7jbtmKTeO/VnuAWqbPb27me6Rsu1bTlCPodzLz3Lqas6L
         /wKSm3Rxsm01kPeOOhstjxq2CSzUdks2q96b4oNyPaHd9BwS2wznqmwtwGK1RggrsRBf
         HXPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136172; x=1796740972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5Oiy95hyiGhYRBVTHhMqFeOvd8To9SM3yapoNwitsw=;
        b=fDRcVUjsNiJ+FvaZwHunNxgtSU9U5EWiSW8dmS0ZI1CA9wOBcs7bbRgIUph4PQoA35
         p/2OJPeB81wbuZxPeQiuYYoNVLcu5wjA8yOxK8WSWXDujFB3B+jzmnGSabFXbJBMglsF
         S2RiewQitTGFUD5tzUNZr9OxvJqZjAxZTSrqKGvq2uyKPRbgIt0BBLY6xpuLZfbynpEp
         iy9kT7M1MjMD5RQ6dzS6Qz7IzaAnDF7kSf286f2U85ld1q1RUo/5eHVz9kduZQWKuUDu
         fmYyM+ASFglBfdfXJwIO6jR9fw8+5BlPIBndnQbEQXqN0ok/yiC5ZrvbAe5NOV/gTbe8
         UJIA==
X-Forwarded-Encrypted: i=1; AL+hErGYnu6zNut99FvjiXrz/NqCn5HdUjQiy//RjXatIpCGfFXB+WVwkURKf5KPBrsCO0eYJs9+zz8p3JA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UgKJUsMHD+PD1N03WG7kgf0s2+Df3YBMQ/2Zg5Z5olZVWpKvk
	n/L1ZuUgybvDJ2BDhIvTueDqEetxTDAX1lr1xsRsE9L58SA7zcCF1OVtqRvsR2tNocY=
X-Gm-Gg: AZFdTZdhHFYDlKYkm6a5ALaesfmb6IeCuslIszrS1aKoQMm1ukNEzFsgJ++H6ZLIhrk
	uLxa/6qDITz/MXbN67JpdAyATjjI/ccL8fXoTMvKcKFeT6+AbvC9+kP0nFCK5OYUEK5nC5ETlaM
	7lAIjFbQJ5QsHvZBo+1u6idc+D19+Tueh2la/wfSeAIT5y/06Wl5H3HgEXofgNR+D3I0Va58abk
	BAvOoxGVZi4m64uNoY4km2NOY1kSLIles1DfE1R1sjr5ha4g9sRaJvlP47+sphOUP4Jf4bYjyW3
	MPhwOYWQmk6w4IirM1by2SIa/KAc/c0zT/QCAP5TQwOrl09AY611ZCK7I+sAGgwUHiMGmT6wwwV
	AaB+HpdoJTjPJ6dByZYkJQUIvhYzILhOOKm3lSukRBdIqyTxOd1SDTeBgPNMtKeY+0fuHnEomXa
	nJoX+V9rFoMnYYBLhRN++5Mrw2M4iuTOM2FhpF+VD4WtIDkHDEWfOQ5QVx3FjQCmL4RUtLR+L6z
	MHFWTPm3UeJUZLCAkUKmxwhExiKxrFRRQoevDu+BXZXuwlGvPy9s/BiClyUzwl9EbBOnQRgXj5D
	6x/5dcOjKvu5rK0Kv7VGbAS7nMefg7P4mB+iw+VdDMW5VBhJYBEY5lhKVyh7DhIoiaqCuiponOl
	rqPBO+L2uEw==
X-Received: by 2002:a05:6102:54aa:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7d72b340e02mr25484974137.2.1796136172084;
        Tue, 01 Dec 2026 06:42:52 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:51 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:41:42 -0300
Subject: [PATCH v2 3/3] riscv: dts: sophgo: cv180x: add PWM controller
 nodes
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
Message-Id: <20261201-milkv-duo-pwm-v2-3-8878b93f0db9@baylibre.com>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
In-Reply-To: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org
X-Mailer: b4 0.14.2

The CV180x/CV181x/SG200x SoCs provide four PWM controller instances at
0x03060000, 0x03061000, 0x03062000 and 0x03063000.

Add the corresponding nodes to the shared cv180x.dtsi, so that they are
available to every SoC including it, and keep them disabled by default
since the boards still need to describe how the outputs are wired.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Reviewed-by: Chen Wang <chen.wang@linux.dev>
---
 arch/riscv/boot/dts/sophgo/cv180x.dtsi | 40 ++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/cv180x.dtsi b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
index d2ec70fd515e4dde0bead6dea1a2e521613942e8..c478e7eb549f1f204b1fba7a85b80bd99fe55285 100644
--- a/arch/riscv/boot/dts/sophgo/cv180x.dtsi
+++ b/arch/riscv/boot/dts/sophgo/cv180x.dtsi
@@ -160,6 +160,46 @@ portd: gpio-controller@0 {
 			};
 		};
 
+		pwm0: pwm@3060000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3060000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM0>;
+			status = "disabled";
+		};
+
+		pwm1: pwm@3061000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3061000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM1>;
+			status = "disabled";
+		};
+
+		pwm2: pwm@3062000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3062000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM2>;
+			status = "disabled";
+		};
+
+		pwm3: pwm@3063000 {
+			compatible = "sophgo,cv1800b-pwm";
+			reg = <0x3063000 0x1000>;
+			#pwm-cells = <3>;
+			clocks = <&clk CLK_PWM>;
+			clock-names = "apb";
+			resets = <&rst RST_PWM3>;
+			status = "disabled";
+		};
+
 		saradc: adc@30f0000 {
 			compatible = "sophgo,cv1800b-saradc";
 			reg = <0x030f0000 0x1000>;

-- 
2.47.3

