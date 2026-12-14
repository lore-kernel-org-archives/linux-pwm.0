Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274550;
	b=CLt3evhhAhyL8Lmz/SMJsHFSazq8Pugw3IMTa8ghYbnI6NiwfNhJDIoCFxzQxg5MYuNI
	 7B/NlQzCQJX1d5kX8XyGCVCVeaQ/CnQNYawSeUa2VKed9b3ei4t5ZxTMl+MQnCNzjXcJ+
	 XqCs+DYU+nkXATBljsz3eH6cc1X3H6aefpapmxRNC0PNS7+QWnHARtox3fGxzhhqExIUg
	 AA4dsRhYitZRovKRXGEWvVRTW5pQyD8T4pLTdHzlPNvlYXhRpyUPVf+5u+6lgYdtynYad
	 xQugSC9dSoLb2KhTa8d2vAzN/Wf3v2UZqN7t+Ucl2rbiJQ34kOmrwVu1qQH9PUARZ9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274550;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=+FxoQY8qSjtXUhvvEnppAjYG29ints4G1ddqArW2cEA=;
	b=IOi8rN4nfejwTs0byV1lho+yszLMeMet6CWDCzxavKK7YH4EajEFj7M8/6z8VxTC/J0c
	 RDF2fmU1GLFMJ13UooDAK5JHXwBc/olkdjC5KuMaSZDTMeb6O9+48td0hqB8aPa9BNMr3
	 rQQuyeTwJW96weNwGcHfleJlWNy0MAQ1Mqa6Jw/bw7yinpoXKODoPGTA5sAAXSlzEpu6g
	 7UOlNHSqItPVtZQZXbrTNTYJ+l3J4yPENU8I8XZNA2WkdNMRE4/5vhdjf6VChdMWFzjzI
	 il7CulW7CJKiYVhUQr+wbHugNy6b3rHhoxMBEDgKzHi8/6LH4wJq6ZMYbHuPvrEJWwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gHXkxFam;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.57
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011057.outbound.protection.outlook.com [52.101.65.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E169606A31D;
	Mon, 14 Dec 2026 18:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E169606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gHXkxFam
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L7bXw33q+zJMf65JtOTftggwJkv4k++u+ogZj6T9DY2ccezkIxQlAFDyyiPhzfK9u+SnBZYdbjPylBBBodi9qBi6YG4h9VSheNBvX1o6pALKB4WVUnoScp9I6DVZ0N8XD7cZot+WcAUbP2jYZFzdeu9PwhoWFMiJnLw2+yveY65uTKHHgXHyF/rKYESzV/X20hczwOBbpwyoXeuW8Tfb8OJEi5Z4gedr0sgfwxmZdKfKdcpIYYQS/hBdB41Mm+4JuEIqfuicO3aPL0jYobml4vuT46GjXnPvNy2x5EHb04YSOvNLo8oLya/h2sk5Q6enWFUHM35UnGeJWk3UytSR1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+FxoQY8qSjtXUhvvEnppAjYG29ints4G1ddqArW2cEA=;
 b=hbk2R+LoT1r/cMyb6GxWaV+KaKQRRp0yFphnEVVZgfQfUaZguCRqV2uZXqigZNJoBjFlL6nILbfamf3nA2r2MxmpwajWabbAwtfIV/Vqi58l0l5X1aHkJBRr8ZgzhH+Ixzj2lbFa+h90wg1L49Yua5M7RM67Td/86VpgIfNiqtEh3j1Z2ydEJiFgGGgXhJmkLcHwdZHId/qYU7Xw9woDd3AwQnZs5AHqmBUVOuwpD50hHb3qSw/m3HCyV+/QyiOmpJchqm3TlUf0pBIa0ympfYuZVx0mBDoYRwWENM99Mf9CdYFITGSKiMxJ9q0K5kvAul7CUpgcAFPdIbdK5fKL/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+FxoQY8qSjtXUhvvEnppAjYG29ints4G1ddqArW2cEA=;
 b=gHXkxFamV2jqIG6+/Od4rth1i7tzyBcfr5tbEomsUXVQU4umrD5PWSmoVm9IkDEFlL3NW8ldWuO9MVW27jZaL/yX7z+6x8o3X1FsfXfwEbMYWZ9EQHZ5sfomd1bi0fue8ozimir/uQleOSDPDJuiQJnoO6X8V9A+qVHJyCvPnMxvWwrSIHhgXG+qIlIbpEwTw16ThvC9I9atyawbScKr+Kv7B7YW52pkL2/D5hkWYN0La9NrfRp09kqDiIRsTs378au2zpkw3rebUZSj5Z6+nW6tpwiCHFLKNw/t4YMajF55wdMxIM4K9tx59aMbzr6aH2hmFKkpLyFjCmHVvbeBgg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB12153.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 18:55:47 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 18:55:46 +0000
Date: Mon, 14 Dec 2026 12:55:39 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yi Lu <cod2643377464@163.com>
Cc: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-pwm@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: mxs: Disable clock on invalid period divider
Message-ID: <ayA7q2U2QdtEeEBR@SMW015318>
References: <20261213074652.408-1-cod2643377464@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213074652.408-1-cod2643377464@163.com>
X-ClientProxiedBy: CPH1EPF00000547.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::645) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB12153:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7798885d-0107-4d00-b3f3-5624911f4f0d
request-id: 63a86aa7-36c9-490a-56fd-08df5a13dcdb
X-MS-Office365-Filtering-Correlation-Id: 63a86aa7-36c9-490a-56fd-08df5a13dcdb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|1800799024|23010399003|366016|11063799006|56012099006|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|261022075727099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|261022105027099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HYzbjjh4ryB1zd3IuxpOGIbd8TDH6HOoOorkRrbJgVmJZ1ZV9MhUj+7lVi3bZbPCvy0/YHf9HRl/iexU4Fg6pkw+4iN9RymZDOuKN/8rpMiLkPMQIFly1CwN9YqHTebDy9JoeLlTXmug56c5LBbJmKci7MI2qDpBC6BMTonXZm864o9o/GfnjwVK0OYUjOhIWImwquOnT87q+p+j9yorB7P1HtlcvtFoVK4X0tPTlaDkblogxWVMmqUfu+kziNn/QAwka5PwvtYHcp0eShaaL2F5lp7RDeuqqFgUS3/l/nl5ERv8td5MeE6JW6R2H03ZdZw3kNTp1/rGr4pz9iEw9PHhZ7+JX8aAmpKLbFF0gwd1HEGEGzalkGMZSW2dB6zBfaWw5UUVSoIIAImhviDF4UWMowgi/Gm8VCp54ee9z8glWFBlCaBxUkZNAKnf2deYZvPDPIrjg22gHVF31JEKPYAldBXMuPxTxwcMK5ySvUeBsutOt0rtXXy2znWPm8T1NfYAkLSoBD9LMTMFTJqII43OlkklPPL+HGt4UAQcSx2UKwJXdShqd4E5/ie1QT/S4Nvr0HK/FRUl/JzYR81ZflaBSNpTouGlIMjT7K12gZScttrVMNLCPmf9ShUXk1TaofxzMD6am5aOij7G4N/vAOtXq1EkQModXYA2fVBYIH4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022075727099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+wIv78T/Fi7TDKauDXVGcbVMY3I/Hs3rMKf9yc40P/pxygPYYCBdUyWS8hAi?=
 =?us-ascii?Q?weTsbaogclvBW7cex655hvSWB3G7imOC46r9ROx8rphxvroCYt1nB4JnCUJB?=
 =?us-ascii?Q?kvKu0gO4WXiWp7u7/zpvqv3VNmayR0swwXzERNJtyR3wJinwJsd5BJq/vDMs?=
 =?us-ascii?Q?qjPvB6fCB9GrRX9Wx693qcsypC4HiaJKjiAn1xgAgLRVywaA28Sf+Jgwtg/6?=
 =?us-ascii?Q?Bym1bMK3Z2iW0fiiFqbErC9HRroQLi9OkaremDquvLwugrNPmx1OP2Or8JnA?=
 =?us-ascii?Q?iPmgbx2aRc2okP4CmqatFjjRqf6ga6N3WqJxMMHRC7yK+eTI4mukUy4YyKuO?=
 =?us-ascii?Q?ZFlwurBxzloMBdtCXyCVkteCMXzKzAWvCIrLftlNviKyCSI9b9P2w2b1Lpvq?=
 =?us-ascii?Q?XaGB5qt5826lwE+2Dph4Asp/AVfcHsp8gtHZBV3b0cxdp2Wxo+3Nxqq3ybGT?=
 =?us-ascii?Q?aSI/7aNj5Rs7knZRUqeIfqJSzjRBgwxwAhzWuuNtg5Diad+nYZ4lRSUHf9CY?=
 =?us-ascii?Q?r5C26F95TBabrwhVp0G7/2ymz2jTFyU9V1N8aOzV1FycnyCZV6vrbePawxrG?=
 =?us-ascii?Q?FxyPWmxO7P8LcSQMUbvY2ouK8WO+ZQR8AbbTLfqaLYxG6+B7JYjj0z4ylgen?=
 =?us-ascii?Q?BxxzW7phAOuY0ZM+5okqmttDRECmhgZKnkOthlr7yVi+BVIdlUlY+SPuHP8+?=
 =?us-ascii?Q?1R124x6b7praHXWU43M4PJlU7MLzrKlXkFMmww2DVOy7euUZ9JlGuTSPnZhr?=
 =?us-ascii?Q?FJB4rmuOTxWyRR9BHJnZ9NV4yMu9qcQPq27J+GwtEnp4bFoJVqfK8HMfliBk?=
 =?us-ascii?Q?8d3UXVhYcKzKzCwLni0NRzBupg40HzKYlmYoQW8jD0syD34SPxJCb2jcM/1Z?=
 =?us-ascii?Q?QdNRfZwkRuRNL+JF98NcOTMCzVqdg7dJfyGjlMB402GOhLLMsx8JMEugwGJl?=
 =?us-ascii?Q?FfXeInA6pcVxxxxIdWJBQ/FEkyMnV7v8jLwokxXUFBDLKyzPQF8sOK+r9rvN?=
 =?us-ascii?Q?VbdY6XGoh2Aw2CcJHRlvKuH0gE2r4EwJpiTZ01FNKyX0g68bi5wzS9qDg0yL?=
 =?us-ascii?Q?PVdyE1j15vxh5PAPFyy5PEB4JlaZwxRfRp8FNyGHA5H4ATm8t3P/oY5GOEIv?=
 =?us-ascii?Q?F4SOHN8KQb4eDu0E9OmeZp5M9tsXTew0w6pHbycAkPD9NE0myoFHedeHradK?=
 =?us-ascii?Q?gbFu7LQUBf1VbOYsAGO8++hX0S/q4rsWefhLn7jMaemfNQvgexcUcdDpAxH5?=
 =?us-ascii?Q?pxCgrzqqEgOtiIeuyO3bHkD884txgDnS4n74wzSmtYHcieAcvdY8tN2rlgUz?=
 =?us-ascii?Q?NS4lDOCp/+DyPG/g1mV4QrjA927gW1bo5gExCY6jyMa1Ptdv4tS8Ar5MWZDp?=
 =?us-ascii?Q?7lSCSLz61B07fLll+smTBfRo5yfkKu6WpDPFDfPfm4waWXScU58tyMacdJ1c?=
 =?us-ascii?Q?nv1NcyOvQSFe7HnZ/jhkQPbk1e1CeoceYhvdfamNlPOBDrG08Zs2zJeecVSg?=
 =?us-ascii?Q?mArpYGuJwdRn7XghEj+J7zEaJrJcGV4e0TKa8HBhDeyH7xJOjzlAf7MI+b5D?=
 =?us-ascii?Q?0Kfu/7j0CtmyyIggkNgzVxPmT7wpUy0xXThjFD5jUmh83NIPYpONGOVWSuLF?=
 =?us-ascii?Q?Lv1n4TfU7lxqAa6JeYn7mfa8TYrhSFTf0ADZwfMGM/x8haBgcJbANQd/8epM?=
 =?us-ascii?Q?uW5vJO0gRMXzgNWjOfo2Jl5SUjeeipeNUz7eMUIuEa1lvaU2+zxv61JK4blk?=
 =?us-ascii?Q?i+jMoitsVtH9LApNIcieiNGnpaC2LBMAtvzDy+Z0Vw8OAQOq4NRE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63a86aa7-36c9-490a-56fd-08df5a13dcdb
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:55:46.8496
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qBuircJYQ7B+XxE0I13PVfn0S75sbO4zfLuiAO7yPFZrvPHUmZB00+i0ss4YQV9osRk3OIjZGfBExc3GUL798u/kvOk3DscAA6LJQtJnlqx7wtxdwN1E9wU+5dXIznf4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12153

On Sun, Dec 13, 2026 at 03:46:52PM +0800, Yi Lu wrote:
> [You don't often get email from cod2643377464@163.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> From: Yi Lu <amatri@whu.edu.cn>
>
> When a PWM channel is currently disabled, mxs_pwm_apply() calls
> clk_prepare_enable(mxs->clk) so that it can query the clock rate and
> program the hardware registers.
>
> If the requested state->period is too large for the maximum divider
> (PERIOD_CDIV_MAX), reachable for example via the PWM sysfs interface,
> the divider search loop returns -EINVAL without disabling mxs->clk,
> leaking a clock enable reference on every failed call.
>
> Track whether mxs_pwm_apply() enabled the clock and call
> clk_disable_unprepare(mxs->clk) before returning -EINVAL, while leaving
> the clock running if the PWM channel was already enabled prior to the
> call.
>
> Found by static analysis and compile-tested with CONFIG_COMPILE_TEST=y,
> CONFIG_OF=y, CONFIG_PWM=y, and CONFIG_PWM_MXS=m.
>
> Fixes: bf29c2ff82fd ("pwm: mxs: Implement ->apply()")
> Cc: stable@vger.kernel.org
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>
> ---
>  drivers/pwm/pwm-mxs.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pwm/pwm-mxs.c b/drivers/pwm/pwm-mxs.c
> index e1a3df6..a84ce79 100644
> --- a/drivers/pwm/pwm-mxs.c
> +++ b/drivers/pwm/pwm-mxs.c
> @@ -50,6 +50,7 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
>                          const struct pwm_state *state)
>  {
>         struct mxs_pwm_chip *mxs = to_mxs_pwm_chip(chip);
> +       bool clk_enabled = false;
>         int ret, div = 0;
>         unsigned int period_cycles, duty_cycles;
>         unsigned long rate;
> @@ -65,6 +66,7 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
>                 ret = clk_prepare_enable(mxs->clk);
>                 if (ret)
>                         return ret;
> +               clk_enabled = true;
>         }
>
>         if (!state->enabled && pwm_is_enabled(pwm))
> @@ -78,8 +80,11 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
>                 if (c < PERIOD_PERIOD_MAX)
>                         break;
>                 div++;
> -               if (div >= PERIOD_CDIV_MAX)
> +               if (div >= PERIOD_CDIV_MAX) {
> +                       if (clk_enabled)
> +                               clk_disable_unprepare(mxs->clk);


suppose check stat->enabled should be enough

if (!state->enabled)
	clk_disable_unprepare(mxs->clk);

Frank

>                         return -EINVAL;
> +               }
>         }
>
>         period_cycles = c;
> --
> 2.43.0
>
>
