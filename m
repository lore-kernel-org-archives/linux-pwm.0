Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427809;
	b=voVbXDq+sWyXzbzYlJeNKiHOtTKe5kMOBK4FxRzLO+5DTiXtL80uMeNnTHxYQnxW18Xi
	 1ab3CgKvgGqxtm8wcQePbHYWLqOPEy7nV74yuj4wAuG6lTA/3DxycDSAHFe6tXb9YLNPo
	 0BGvsYljdnzb4vlNEhGepBuGzwDKCXd90TPXS6k12Q8c/fkL5ufeyq3DWIYG+XwLc2zDZ
	 UpItSXQAiVu2sDJpMb5+HEM3BkSLwbOITebAThCfd40lnxaEKjIXLfItd3gj+VBLdNBGR
	 xRnPOs7KVYOw+TXNsCPG/i6UJjDuAApLMtfh+kJ4A2+0sOB/68SS++XTTyjkUu2KkAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427809;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W4cZ3fyDxU7nWFYVDYDNIMdw0f1t6+FwnwSv6ubbdEs=;
	b=V0+m2lSwjPRw7cDqJ3E5ZnI3pttwBHdaWjbAsHMVEfdYkVh8sxBF/QZwAiepWtgyZTEc
	 cHBIMBCYJRZZRTTdewLf30qexvN/b7dcXJjnLTlswovhBil5rcxoq9Eet4zUlwsylVly7
	 dxVjq68xkkJi9wsBXRGGy487GcVlQBT1mc4Hu8dvGYHjbCs5RxYbBJi4oNXInSiuGtCbe
	 ftmrKZa4BxC1vBtV4/lVQG/cAlQPB200WPe33I24ZeNCxBYdr2blg+kVjCpxXNHrYMBhI
	 KKyXLBrlEQRE5SIPnX1RY66pZJuSUMVNy1rzWLj12bo/7TDz0f3/1DbVewMjQbpLILw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oo7OajnF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461A6606A68A;
	Wed, 16 Dec 2026 13:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oo7OajnF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 451751F00936;
	Wed, 16 Dec 2026 13:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427808;
	bh=W4cZ3fyDxU7nWFYVDYDNIMdw0f1t6+FwnwSv6ubbdEs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Oo7OajnFL+09S4loR9UBdefxr3wqJkGw7QAnLF5qgOtA4QxAneq1qsCuqoq8+1334
	 LlBX49QY9GH8BT5ttKlflZ495slROogY02uKybf2nXmeH8DAjvnCwIwTUvoyPZiJ6Y
	 dJu0TyEPpLM5A+DdFS+MAkFqPts5sd5cbNxeJ8OG6K5AqcF3uS/UcEv2YZ7dHq7wAp
	 wSee6W6ikSWMkOnkH7z9pJSO9sdrkAXpES/HKTIUa5ZsTN5kLrwLDgrNmSfxUVqFYg
	 YPY3RkbMhCuiV/2w+Ko7pslmYZRYj0jGZmZBigcvdkDRm6F7QXqk2SW7wilgfrMuQP
	 nrFEbG3RBh73Q==
Date: Wed, 16 Dec 2026 13:30:02 +0000
From: Lee Jones <lee@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org, lei.dong@airoha.com,
	Linqi.zhang@airoha.com, linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, linux-pwm@vger.kernel.org,
	mfd@lists.linux.dev, Rajeev.kumar@airoha.com, upstream@airoha.com,
	Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Subject: Re: [PATCH v2 2/3] mfd: add Airoha GPIO system controller driver
Message-ID: <179689854064.50849.1196756313976947672@kernel.org>
References: <20261204193857.3801624-1-john@phrozen.org>
 <20261204193857.3801624-3-john@phrozen.org>
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204193857.3801624-3-john@phrozen.org>

--- checkpatch.pl (1 issue) ---
Line 96: WARNING: DT compatible string "airoha,an7589-gpio-sysctl" appears un-documented -- check ./Documentation/devicetree/bindings/
----------------------------------

On Fri, 04 Dec 2026, John Crispin wrote:

Please review, explain or fix the Sashiko review(s).
If this is a set, this request includes the other patches too.

> The GPIO system controller of the AN7589 holds the pin controller and
> the PWM controller. The pin controller is a child node. The PWM
> controller has no node, so register it as an MFD cell.

How is the pin controller registered if it's a child node in DT?
Presumably via "simple-mfd" in the DT binding?  If you only have a
single cell here and nothing else in this driver, why does this need to
be an MFD driver at all rather than registering the pinctrl device here
too, or handling this in the pinctrl driver?

>
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> Changes in v2:
> - Drop <linux/mod_devicetable.h> (Uwe).
>
>  MAINTAINERS                      |  1 +
>  drivers/mfd/Kconfig              | 11 +++++++++
>  drivers/mfd/Makefile             |  1 +
>  drivers/mfd/airoha-gpio-sysctl.c | 42 ++++++++++++++++++++++++++++++++
>  4 files changed, 55 insertions(+)
>  create mode 100644 drivers/mfd/airoha-gpio-sysctl.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 857ad039c997..196b0be1ab8b 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -22334,6 +22334,7 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
>  F:	Documentation/devicetree/bindings/pinctrl/airoha,an7589-pinctrl.yaml
>  F:	Documentation/devicetree/bindings/pinctrl/airoha,en7581-pinctrl.yaml
> +F:	drivers/mfd/airoha-gpio-sysctl.c
>  F:	drivers/pinctrl/airoha/pinctrl-airoha.c
>  F:	drivers/pinctrl/airoha/pinctrl-an7589.c
>
> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 81b5cb566996..65afbb32ad16 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -32,6 +32,17 @@ config MFD_ADP5585
>  	  the core APIs _only_, you have to select individual components like
>  	  the GPIO and PWM functions under the corresponding menus.
>
> +config MFD_AIROHA_GPIO_SYSCTL
> +	tristate "Airoha GPIO system controller"
> +	select MFD_CORE
> +	depends on ARCH_AIROHA || COMPILE_TEST
> +	depends on OF
> +	help
> +	  Say yes here to add support for the GPIO system controller of the
> +	  Airoha AN7589 SoC. The block holds the pin controller and the PWM
> +	  controller. This driver registers the PWM controller, you have to
> +	  select the PWM driver under the corresponding menu.
> +
>  config MFD_ALTERA_A10SR
>  	bool "Altera Arria10 DevKit System Resource chip"
>  	depends on ARCH_INTEL_SOCFPGA && SPI_MASTER=y && OF
> diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
> index 0697f8bbb65f..02e01adbc261 100644
> --- a/drivers/mfd/Makefile
> +++ b/drivers/mfd/Makefile
> @@ -200,6 +200,7 @@ obj-$(CONFIG_AB8500_CORE)	+= ab8500-core.o ab8500-sysctrl.o
>  obj-$(CONFIG_MFD_TIMBERDALE)    += timberdale.o
>  obj-$(CONFIG_PMIC_ADP5520)	+= adp5520.o
>  obj-$(CONFIG_MFD_ADP5585)	+= adp5585.o
> +obj-$(CONFIG_MFD_AIROHA_GPIO_SYSCTL)	+= airoha-gpio-sysctl.o
>  obj-$(CONFIG_MFD_KEMPLD)	+= kempld-core.o
>  obj-$(CONFIG_MFD_INTEL_QUARK_I2C_GPIO)	+= intel_quark_i2c_gpio.o
>  obj-$(CONFIG_LPC_SCH)		+= lpc_sch.o
> diff --git a/drivers/mfd/airoha-gpio-sysctl.c b/drivers/mfd/airoha-gpio-sysctl.c
> new file mode 100644
> index 000000000000..40b3251200f3
> --- /dev/null
> +++ b/drivers/mfd/airoha-gpio-sysctl.c
> @@ -0,0 +1,42 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Airoha GPIO system controller
> + *
> + * Copyright (C) 2026 John Crispin <john@phrozen.org>
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/mfd/core.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +
> +static const struct mfd_cell an7589_gpio_sysctl_cells[] = {
> +	MFD_CELL_NAME("airoha-an7589-pwm"),
> +};

Nope.

This is an abuse of the MFD subsystem, since the 'M' is for Multi.

> +
> +static int airoha_gpio_sysctl_probe(struct platform_device *pdev)
> +{
> +	return devm_mfd_add_devices(&pdev->dev, PLATFORM_DEVID_NONE,
> +				    an7589_gpio_sysctl_cells,
> +				    ARRAY_SIZE(an7589_gpio_sysctl_cells),
> +				    NULL, 0, NULL);

Bonkers!

Does 'simple-mfd' work for you instead?

> +}
> +
> +static const struct of_device_id airoha_gpio_sysctl_of_match[] = {
> +	{ .compatible = "airoha,an7589-gpio-sysctl" },
> +	{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, airoha_gpio_sysctl_of_match);
> +
> +static struct platform_driver airoha_gpio_sysctl_driver = {
> +	.probe = airoha_gpio_sysctl_probe,
> +	.driver = {
> +		.name = "airoha-gpio-sysctl",
> +		.of_match_table = airoha_gpio_sysctl_of_match,
> +	},
> +};
> +module_platform_driver(airoha_gpio_sysctl_driver);
> +
> +MODULE_AUTHOR("John Crispin <john@phrozen.org>");
> +MODULE_DESCRIPTION("Airoha GPIO system controller driver");
> +MODULE_LICENSE("GPL");
> -- 
> 2.34.1
>

-- 
Lee Jones
