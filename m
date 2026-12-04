Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413150;
	b=ODAhJSM+RaMd2g26xhwhK2SbjHRXAQRVaDbc6M42MAtGVGHlr56x1FoUgQaSz3Afj5dJ
	 nBA50k4bI4Yjygmvy9vm+egyWmyGF2gqXs9aa0TpY1cm71B7UjWL+vA/3Bv2BQVcG3bcO
	 ZlJmfXNCzwdj3JAhYicsUb02dFMD8ZmIxrXsNnVPzeIM/lQ3WLRr3bqHZNvUTnE/AjT0q
	 7g54CCMFHiirGBTmjGhrPXx1uRyqhtL6dDD4hDruxiie2ckQpNsK96sYXhPA48VkTeAdu
	 DoXLTOwvFxrVdTTYaCDIepWtOTwoIfDt4UVNu97Vz4EFRE984P7+CJ7pwzGybL9t/bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413150;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5PsxgDPBDnJcsE5g0Rae6RoCPjSOQuIcJ+v1LzngbIg=;
	b=uYO7rrjDH+4WaV+YIqjgKE4F8xCetk2Il1rHKLwaMCiDTyA8zwlBV6OkIdMjuBB04nqD
	 5yQbl1qGlxSIk8eFy/NGyjd3XFTgYbTackXPZqFs1JjEqlzSTAl70JCm2TQvjQrDQxACX
	 zBvxCujUNoPhkjNd6Wh8LE1/hCJjNXkjFPPFXboQUN2Cv1KxAisnMv5WH5rG/pUVJXUzD
	 8ee28Jap6WC7uhlMQdd825FBRQDqDn3UCzZnCj6hFfW0OYAxCajo6tqWNcntKShgtCMc0
	 sDNu6x4LVGsa4DHQe1qaFTwqbHdU5Fyc3eW0iKAS2jriwt0k91Zp/rQDl11hkS5QlYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phrozen.org;
	spf=pass smtp.mailfrom=phrozen.org;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99596606A322;
	Fri,  4 Dec 2026 19:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99596606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phrozen.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phrozen.org
Received: from [2a04:4540:1400:b6fc:7b90:6b35:724f:c910] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xZZ7Y-00Cjpq-2i;
	Fri, 04 Dec 2026 20:39:04 +0100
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
Subject: [PATCH v2 2/3] mfd: add Airoha GPIO system controller driver
Date: Fri,  4 Dec 2026 20:38:56 +0100
Message-Id: <20261204193857.3801624-3-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204193857.3801624-1-john@phrozen.org>
References: <20261204193857.3801624-1-john@phrozen.org>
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

The GPIO system controller of the AN7589 holds the pin controller and
the PWM controller. The pin controller is a child node. The PWM
controller has no node, so register it as an MFD cell.

Signed-off-by: John Crispin <john@phrozen.org>
---
Changes in v2:
- Drop <linux/mod_devicetable.h> (Uwe).

 MAINTAINERS                      |  1 +
 drivers/mfd/Kconfig              | 11 +++++++++
 drivers/mfd/Makefile             |  1 +
 drivers/mfd/airoha-gpio-sysctl.c | 42 ++++++++++++++++++++++++++++++++
 4 files changed, 55 insertions(+)
 create mode 100644 drivers/mfd/airoha-gpio-sysctl.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 857ad039c997..196b0be1ab8b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22334,6 +22334,7 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
 F:	Documentation/devicetree/bindings/pinctrl/airoha,an7589-pinctrl.yaml
 F:	Documentation/devicetree/bindings/pinctrl/airoha,en7581-pinctrl.yaml
+F:	drivers/mfd/airoha-gpio-sysctl.c
 F:	drivers/pinctrl/airoha/pinctrl-airoha.c
 F:	drivers/pinctrl/airoha/pinctrl-an7589.c
 
diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 81b5cb566996..65afbb32ad16 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -32,6 +32,17 @@ config MFD_ADP5585
 	  the core APIs _only_, you have to select individual components like
 	  the GPIO and PWM functions under the corresponding menus.
 
+config MFD_AIROHA_GPIO_SYSCTL
+	tristate "Airoha GPIO system controller"
+	select MFD_CORE
+	depends on ARCH_AIROHA || COMPILE_TEST
+	depends on OF
+	help
+	  Say yes here to add support for the GPIO system controller of the
+	  Airoha AN7589 SoC. The block holds the pin controller and the PWM
+	  controller. This driver registers the PWM controller, you have to
+	  select the PWM driver under the corresponding menu.
+
 config MFD_ALTERA_A10SR
 	bool "Altera Arria10 DevKit System Resource chip"
 	depends on ARCH_INTEL_SOCFPGA && SPI_MASTER=y && OF
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index 0697f8bbb65f..02e01adbc261 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -200,6 +200,7 @@ obj-$(CONFIG_AB8500_CORE)	+= ab8500-core.o ab8500-sysctrl.o
 obj-$(CONFIG_MFD_TIMBERDALE)    += timberdale.o
 obj-$(CONFIG_PMIC_ADP5520)	+= adp5520.o
 obj-$(CONFIG_MFD_ADP5585)	+= adp5585.o
+obj-$(CONFIG_MFD_AIROHA_GPIO_SYSCTL)	+= airoha-gpio-sysctl.o
 obj-$(CONFIG_MFD_KEMPLD)	+= kempld-core.o
 obj-$(CONFIG_MFD_INTEL_QUARK_I2C_GPIO)	+= intel_quark_i2c_gpio.o
 obj-$(CONFIG_LPC_SCH)		+= lpc_sch.o
diff --git a/drivers/mfd/airoha-gpio-sysctl.c b/drivers/mfd/airoha-gpio-sysctl.c
new file mode 100644
index 000000000000..40b3251200f3
--- /dev/null
+++ b/drivers/mfd/airoha-gpio-sysctl.c
@@ -0,0 +1,42 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha GPIO system controller
+ *
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <linux/array_size.h>
+#include <linux/mfd/core.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+static const struct mfd_cell an7589_gpio_sysctl_cells[] = {
+	MFD_CELL_NAME("airoha-an7589-pwm"),
+};
+
+static int airoha_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	return devm_mfd_add_devices(&pdev->dev, PLATFORM_DEVID_NONE,
+				    an7589_gpio_sysctl_cells,
+				    ARRAY_SIZE(an7589_gpio_sysctl_cells),
+				    NULL, 0, NULL);
+}
+
+static const struct of_device_id airoha_gpio_sysctl_of_match[] = {
+	{ .compatible = "airoha,an7589-gpio-sysctl" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, airoha_gpio_sysctl_of_match);
+
+static struct platform_driver airoha_gpio_sysctl_driver = {
+	.probe = airoha_gpio_sysctl_probe,
+	.driver = {
+		.name = "airoha-gpio-sysctl",
+		.of_match_table = airoha_gpio_sysctl_of_match,
+	},
+};
+module_platform_driver(airoha_gpio_sysctl_driver);
+
+MODULE_AUTHOR("John Crispin <john@phrozen.org>");
+MODULE_DESCRIPTION("Airoha GPIO system controller driver");
+MODULE_LICENSE("GPL");
-- 
2.34.1

