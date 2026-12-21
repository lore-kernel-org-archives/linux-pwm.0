Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874555;
	b=aFPjHL/5zdqsFpdadc3QoJtqAMVOZZkbCGk4Wux2dPlqelXPOP7a2ef/ooXaJYE9v0C0
	 W3TAsttKx7iURCQRnKHpl/Ie++PomwmgeRyzyA8ID9WFY2qzTd2r6WIL5Nf3fEqP8CQ9P
	 ivkD/vX5lwYOkV+CcVKD7K2rG+EEAi+ssbiZsyWVAoBY1plsVtrjnbPGvtoLn6WSmWo7O
	 oAR1hMIdRuBj2vfJhOo24HdfbobIVFcLgo06Huo/o07Kg7KUqSl8gpnpo59vpAQD37uTg
	 ew5DNGCi3Ts6U0rnVlDZEyZVIHHFFibHlsZc/kaC+74V3DH0KK2GVbCEjlZ8kwCHpHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L0kZGs/tDf3LL0kuUOptdJ/dgx3l2NddsE4IxjsrTCI=;
	b=W2OLayWKhF9HfN3VqeJUbtNKAEpFYvRoyLb5UaFXTZ0xXwRXgWN5fbN1MqQ2ZrFZNDXz
	 v53pjwYJ3wF+wT4BoUHBIzO1sJx6KZyir1aelhhmryUae5+GV4z2UWzvrJRuwK8JYhJLB
	 pnd4oB+3Sk2CVEEIB0s4/FTiBq2M/PuOTdQyLt+Er9AgB0dzyFqhk6cOSGayzxaL8c4zT
	 v27QUVeksCSR8ZdmxpYLe36Q8eyBF66aFxB5MGaT9oyrXTJVuCy+C/hPV2rkLNsLSJ5KE
	 GTaRoklPKVQQDsAeW9cerJi4JdcXsF1e3H9Cfew5J1e/LRT1bIUAfu8M+2Tr0Q1nKww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BEKniP/U";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EV0B8DkL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF396606A620
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 17:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF396606A620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEKniP/U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EV0B8DkL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQPS4623918
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 17:35:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L0kZGs/tDf3LL0kuUOptdJ/dgx3l2NddsE4IxjsrTCI=; b=BEKniP/Uaf0yutfK
	qW78ub4cdmI9kEjzoBaLbqVj6ESxU2Q3bW2fRTjLPSmLI/SNevLaBfnBTC0PO9CS
	myAEcl9ot/YMl20IHKibrFS67sbbomadn3IwmO9OeMHu4gbYYr+wE+RsXtHV/DZ2
	34JqCAHNVMdlu9SULFC+fnV+u7w2QRBjop5MrSulMuHFlcVmy+x8RaLIvopdnCPN
	fzf9XzdMVl/WkA1qE3B52evdLnHJ+TydVFFmui8HScvV571+DoiLmYMB8B2gCNFq
	dlD0Q5aXGaIi/rZ0lzKCZ3jsujirFJ8TJ0dtmOmb7Iw0E5PlyEx4llxsPiYjy1LA
	6hX2mg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ajaj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 17:35:53 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71d93650aso116965ad.0
        for <linux-pwm@vger.kernel.org>; Mon, 21 Dec 2026 09:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797874553; x=1798479353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L0kZGs/tDf3LL0kuUOptdJ/dgx3l2NddsE4IxjsrTCI=;
        b=EV0B8DkLi2Lnx37KkHJMjOGuRrO3FV7XuTOqtjo1gzewEFfoRSCMpoEy5T/9Lmm9Q+
         S+935rF7w4Gg8V3nk/H120rv/nfP/R9Czcof9g6jHTeZAD8iy8OpXykdnRm02AYNcXtL
         wsEfEuMsmsd5rJsA+w0I6/5iep5q61wgtkJUz9OD3eWP4QDUfg+4tvvFue1STZUvKTrx
         wysDiYEO+ZVVHUzDB6OfG17t031QO+R3eE+u0FMyK7teQZltnDdDmk2dcTJOXksLork1
         1erv3PXKFqRngfQAMXSzhMDPvDNrwbeB2OOo7xvLa8wPooysMsO/09QKdacemgdDnseU
         wxsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874553; x=1798479353;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L0kZGs/tDf3LL0kuUOptdJ/dgx3l2NddsE4IxjsrTCI=;
        b=O+J2/bg7c2cKQZwJ6VV8NESBXruzf2Jo39tCr/c0QawtPaIjL421XPId0KpuSEETcf
         swWO810TbAtgnP8buadgJEZwZ1/kMB/RrGuKV1D6ukUDbrO6G6MT21XrGLiCjjlLVuy4
         FgBkMyxLo9QmCAZTu39RG5cCAj06ALWli2+gdfAHuQv+6tQc0gIwQgJhdPm/AXFpFhWJ
         IPLfQkEDKi0/EevI8tLqb5E5tTSlKvtF3lJzHWpTrSM4ceqtIHAr+/QdclBnIqOlXd3I
         f5rJ3r3xeo7boJCg2Gumq6yW5EWnJTlmnOUGyT9QW+khSlohU6H8AnVKcrpGA4CFUfht
         n3Gw==
X-Forwarded-Encrypted: i=1; AL+hErH76IvPitD6G1FDZIjL+eJ8/xTqc6JtH1JjPbmMCfr2FdVdIvtjIeYy8l6yvsw230e1bExX2/mJ3Pk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqKUTeUV72ZQqr7EVZx3J4ZhNgPDoZ93NL6AENQS5d0sIjiycF
	uYdAeSefbWyxngbjJJD3bXH9Py0lcozlyAu5XPhtJu7FhHVlBMcrJwz1GIyaBLm+Xse2Lb9Xd6X
	zMLp71xVP9i/I+EDwFtG84KdPwUGdygQ5cBbR7haITr3vHjQDYQ94nX3po61i0kg=
X-Gm-Gg: AZFdTZfyY4AsqRJRIDnnsexiz+65aGDYgFOnzgnKezcMvZD7su9hx2fvN0UI/r4mZS9
	23/zQYRfCqAyehVoB+RjaacwvDE5+v56Z0L6/j++ktAqhzVcFyPewvhuenU5oQcoktrYxPz5Pif
	fq12knDu7q3+eJ0B6pOJRpiajh/nk0BcCiHkuLfrdABnRKAfyL7kuXFxBayXYzKblor8xNGAV2F
	Ib8UZrrKdz9CeswStuoIg7WJznDni3yd7IbZ87NXU3IuVVjMFY83+LZQTnm34qjNsqkNzT4JOyf
	oZGY9fRUnuRdGY0ebYlx0lmUa/iMazcyA6UC4pJkMjhc4j/88ASph+a4MdGPNubBEfqlOSTwsV8
	mvGpbAAIXMeeItDvm2tUPbKYrdNUW1lzXhUXL3Cs7i33tpu/vAbUXZ8C1OnLuigJxzwf1TeQ97R
	JNEPwiirYTnGZm8Q==
X-Received: by 2002:a17:902:f689:b0:2dd:ad73:5b68 with SMTP id d9443c01a7336-2f58cfdade6mr62235215ad.24.1797874552356;
        Mon, 21 Dec 2026 09:35:52 -0800 (PST)
X-Received: by 2002:a17:902:f689:b0:2dd:ad73:5b68 with SMTP id d9443c01a7336-2f58cfdade6mr62234915ad.24.1797874551701;
        Mon, 21 Dec 2026 09:35:51 -0800 (PST)
Received: from [192.168.0.195] ([124.123.199.249])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51b5f8sm50448485ad.65.2026.12.21.09.35.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:35:51 -0800 (PST)
Message-ID: <356eec44-77b0-474f-ab70-56ac01c3ecec@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:05:44 +0530
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] pwm: qcom: add Shikra PWM controller support
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261116-pwm_qcom_shikra-v1-0-67ee4553adc5@oss.qualcomm.com>
 <20261116-pwm_qcom_shikra-v1-2-67ee4553adc5@oss.qualcomm.com>
 <avxh7fQliDF_wCms@monoceros>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <avxh7fQliDF_wCms@monoceros>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX9FfIy0b+C3sz
 rt8skuAswXyxtdy7zoe/HtRhOhH/iD23UfLjLJvrj0AtailzuhlvJbCf911Ca4Ex4exwwUhwsxK
 53M42u+uO2/8uldewPrXsEXsLnuQBjI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX5GGEQ02LXefg
 pcQpSnOh9DBIXbnP3Bc2CoBUIZcL4fp6rhyenzoyS0t35SHN+Fi2j0AHWPsFldjawZ2FNGmy/09
 7w7gtJT+ombmUPyYGNEQcwswH2RZmS5i99RDOdWFGOxAHpohBSjIchpLFUx+sk77tlC2MSTuIIg
 szmYbrBPAXfzDM2vvPRCDowyY5AVkVMHa5LshnnLmDHUGDxwabkWQj4gddSt6dfV773upjhceZe
 sdPnYGJJsGnsquEsZOh1atvfchQ3pYAdolIM5sALSUsYOCuf/zW8Jo+y2yd0/Uvl9Ez5JT+uqOP
 UPh3K2SpPe1EogXlBcHldRTTk/2i4iFB3FpfyRl5qQ8FFlU0KiPvkQkmVsWt8+sJMu7B99tcZyA
 UrEzaTWaJ8fXVAwdp5AgG8ggDksew6/ynRvewL/G/ExmFNTiVbjDo9zsfTCgsR5tn1sqRCxHAFm
 VEpNsZ55G0lqYb38dgQ==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b296379 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=/P2AzGli5I2Ihnb2EUehgg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=y9X9Ilh9IBI5kIyrxWEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: urTTNetOeMZADm_kmhY8ojwoIJo3fEeT
X-Proofpoint-ORIG-GUID: urTTNetOeMZADm_kmhY8ojwoIJo3fEeT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041



On 11/17/2026 8:14 PM, Uwe Kleine-König wrote:
> On Mon, Nov 16, 2026 at 12:29:49PM +0530, Taniya Das wrote:
>> Add support for the Pulse Width Modulation (PWM) controller on Qualcomm
>> Shikra SoCs.
>>
>> The controller has a shared output-enable register and up to ten frame
>> blocks with independent configuration registers. Model each available
>> frame from its DT child node, and retain the shared AHB and PWM core
>> clocks while an output is active.
>>
>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> ---
>>  drivers/pwm/Kconfig    |  13 +
>>  drivers/pwm/Makefile   |   1 +
>>  drivers/pwm/pwm-qcom.c | 685 +++++++++++++++++++++++++++++++++++++++++++++++++
>>  3 files changed, 699 insertions(+)
>>
>> diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
>> index aacd800687e7c98b2272ddb01447356349425032..ae229e922521e97d88610887da5ccb0f7433fbd3 100644
>> --- a/drivers/pwm/Kconfig
>> +++ b/drivers/pwm/Kconfig
>> @@ -566,6 +566,19 @@ config PWM_PXA
>>  	  To compile this driver as a module, choose M here: the module
>>  	  will be called pwm-pxa.
>>  
>> +config PWM_QCOM
>> +	tristate "Qualcomm PWM support"
>> +	depends on ARCH_QCOM || COMPILE_TEST
>> +	depends on COMMON_CLK && HAS_IOMEM && OF
>> +	select REGMAP_MMIO
>> +	help
>> +	  PWM framework driver for the PWM block found on Qualcomm SoCs,
>> +	  which supports multiple PWM frames. Each frame can be
>> +	  configured independently of the others.
>> +
>> +	  To compile this driver as a module, choose M here: the module will
>> +	  be called pwm-qcom.
>> +
>>  config PWM_RASPBERRYPI_POE
>>  	tristate "Raspberry Pi Firmware PoE Hat PWM support"
>>  	# Make sure not 'y' when RASPBERRYPI_FIRMWARE is 'm'. This can only
>> diff --git a/drivers/pwm/Makefile b/drivers/pwm/Makefile
>> index 7e2c34cc4f6a955b04edcdd08721264d0d477f2e..a7e0095b573448cb643b19f4da2e6f02ada4bc39 100644
>> --- a/drivers/pwm/Makefile
>> +++ b/drivers/pwm/Makefile
>> @@ -50,6 +50,7 @@ obj-$(CONFIG_PWM_NTXEC)		+= pwm-ntxec.o
>>  obj-$(CONFIG_PWM_OMAP_DMTIMER)	+= pwm-omap-dmtimer.o
>>  obj-$(CONFIG_PWM_PCA9685)	+= pwm-pca9685.o
>>  obj-$(CONFIG_PWM_PXA)		+= pwm-pxa.o
>> +obj-$(CONFIG_PWM_QCOM)		+= pwm-qcom.o
>>  obj-$(CONFIG_PWM_RASPBERRYPI_POE)	+= pwm-raspberrypi-poe.o
>>  obj-$(CONFIG_PWM_RENESAS_RCAR)	+= pwm-rcar.o
>>  obj-$(CONFIG_PWM_RENESAS_RZG2L_GPT)	+= pwm-rzg2l-gpt.o
>> diff --git a/drivers/pwm/pwm-qcom.c b/drivers/pwm/pwm-qcom.c
>> new file mode 100644
>> index 0000000000000000000000000000000000000000..9b15cdcaa5c76a3f2a9d7871b4e12d52cf89610a
>> --- /dev/null
>> +++ b/drivers/pwm/pwm-qcom.c
>> @@ -0,0 +1,685 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/*
>> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> + *
>> + */
> 
> Please describe the general hardware properties in a "Limitations"
> paragraph. Look at other drivers for the format and what to mention
> there.
> 

Sure, will update in the next patch.

>> +
>> +#include <linux/bitops.h>
>> +#include <linux/clk.h>
>> +#include <linux/math64.h>
>> +#include <linux/mod_devicetable.h>
> 
> Don't include <linux/mod_devicetable.h>. <linux/platform_device.h>
> already gives you of_device_id, so just drop it.
> 

Sure, will drop it.

>> +#include <linux/module.h>
>> +#include <linux/mutex.h>
>> +#include <linux/of.h>
>> +#include <linux/of_address.h>
>> +#include <linux/platform_device.h>
>> +#include <linux/pwm.h>
>> +#include <linux/regmap.h>
>> +
>> +/* Offsets */
>> +#define PWM_TOPCTL0			0x0
>> +
>> +/* offsets per frame */
>> +#define PWM_CTL0			0x0
>> +#define PWM_CTL1			0x4
>> +#define PWM_CTL2			0x8
>> +#define PWM_CYC_CFG			0xc
>> +#define PWM_UPDATE			0x10
>> +#define PWM_RESET			0x18
>> +
>> +#define PWM_FRAME_POLARITY_BIT		BIT(0)
>> +#define PWM_FRAME_ROLLOVER_CNT_BIT	BIT(4)
>> +#define PWM_FRAME_RESET_BIT		BIT(0)
> 
> Please add a proper prefix to these defintions. "PWM_UPDATE" sounds much
> more generic than it is.
> 
> Also ideally the bit defintions start with the register name.
> 

Will update the next patch.

>> +/* All per-frame 16-bit value fields (CYC_CFG, CTL1, CTL2). */
>> +#define PWM_FRAME_VAL_MASK		GENMASK(15, 0)
>> +
>> +/*
>> + * struct qcom_pwm_priv_data - per-compatible hardware description
>> + * @max_channels: number of frames supported by this hardware variant.
>> + * @pwm_reset_support: whether PWM_RESET is implemented, allowing the period
>> + *	to be changed after it has already been set once.
>> + * @pwm_cnt_rollover: whether PWM_FRAME_ROLLOVER_CNT_BIT is implemented,
>> + *	needed so period changes don't get stuck waiting on the counter.
>> + */
>> +struct qcom_pwm_priv_data {
>> +	unsigned int max_channels;
>> +	bool pwm_reset_support;
>> +	bool pwm_cnt_rollover;
>> +};
>> +
>> +/*
>> + * struct qcom_pwm_frames - Information regarding per PWM frame
>> + * @frame_id: Id number associated with each frame.
>> + * @polarity: Current polarity of the particular frame.
>> + * @regmap: regmap covering this frame's own register block. Each frame now
>> + *	owns its own "reg" range in DT, so registers are accessed at their
>> + *	plain offsets within this regmap instead of as an offset into a
>> + *	shared parent regmap.
>> + * @current_period_ns: Current period of the particular frame.
>> + * @current_duty_ns: Current duty cycle of the particular frame.
>> + * @current_freq: Current frequency of frame.
>> + * @freq_set: This bool flag is responsible for setting period once per frame.
>> + * @frame_lock: mutex lock per frame.
>> + * @cnt_rollover_en: This bool flag is used to set rollover bit per frame.
>> + */
>> +struct qcom_pwm_frames {
>> +	u32	frame_id;
>> +	u32	polarity;
>> +	struct regmap *regmap;
>> +	u64	current_period_ns;
>> +	u64	current_duty_ns;
>> +	unsigned long current_freq;
>> +	bool	is_enabled;
>> +	bool	freq_set;
>> +	struct mutex frame_lock; /* PWM per frame lock */
>> +	bool cnt_rollover_en;
> 
> Only a single space between type name and member name.
> 

Sure, will take care in the next patch.

>> +};
>> +
>> +/*
>> + * struct qcom_pwm_chip - Information regarding per PWM block
>> + * @regmap: regmap of the shared PWM_TOPCTL0 enable register.
>> + * @frames: structure for all frames of each PWM block.
>> + * @priv_data: per-compatible hardware description.
>> + * @ahb: AHB clock providing access to the PWM block.
>> + * @core: shared clock providing the PWM frame rate.
>> + * @lock: mutex lock per chip (enable/disable path).
>> + * @num_frames: number of frames in each PWM block.
>> + */
>> +struct qcom_pwm_chip {
>> +	struct regmap		*regmap;
>> +	struct qcom_pwm_frames	*frames;
>> +	const struct qcom_pwm_priv_data	*priv_data;
>> +	struct clk		*ahb;
>> +	struct clk		*core;
>> +	/* This lock to be used for Enable/Disable as it is per PWM channel */
>> +	struct mutex		lock;
>> +	u32			num_frames;
>> +};
>> +
>> +static inline struct qcom_pwm_chip *to_qcom_pwm_chip(struct pwm_chip *chip)
> 
> If you rename that to qcome_pwm_from_chip it also has the common
> function prefix.
> 

Will take care in the next patch.

>> +{
>> +	return pwmchip_get_drvdata(chip);
>> +}
>> +
>> +static int qcom_pwm_clks_enable(struct qcom_pwm_chip *chip)
>> +{
>> +	int ret;
>> +
>> +	ret = clk_prepare_enable(chip->ahb);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = clk_prepare_enable(chip->core);
>> +	if (ret)
>> +		clk_disable_unprepare(chip->ahb);
>> +
>> +	return ret;
>> +}
>> +
>> +static void qcom_pwm_clks_disable(struct qcom_pwm_chip *chip)
>> +{
>> +	clk_disable_unprepare(chip->core);
>> +	clk_disable_unprepare(chip->ahb);
>> +}
>> +
>> +static int qcom_pwm_calc_frequency(struct qcom_pwm_chip *chip,
>> +				   u64 period_ns, unsigned long rate, u32 hw_idx)
>> +{
>> +	struct regmap *frame_regmap = chip->frames[hw_idx].regmap;
>> +	u64 cycles;
>> +	int ret;
>> +
>> +	/*
>> +	 * PWM client can set the period only once if the HW version does
>> +	 * not support reset functionality.
>> +	 */
>> +	if (chip->frames[hw_idx].freq_set && !chip->priv_data->pwm_reset_support)
>> +		return 0;
>> +
>> +	/*
>> +	 * Number of core-clock cycles in one PWM period. Round down so the
>> +	 * implemented period never exceeds the requested one, as the PWM API
>> +	 * requires. PWM_CYC_CFG holds (cycles - 1) in its low 16 bits, so
>> +	 * cycles is bounded to [2, 65536], i.e. an output frequency from
>> +	 * rate / 2 down to rate / 65536.
>> +	 */
>> +	cycles = mul_u64_u64_div_u64(period_ns, rate, NSEC_PER_SEC);
>> +	if (cycles < 2 || cycles > 65536) {
>> +		dev_dbg(regmap_get_device(frame_regmap),
>> +			"period %llu ns out of range for rate %lu Hz\n",
>> +			period_ns, rate);
>> +		return -ERANGE;
>> +	}
>> +
>> +	ret = regmap_update_bits(frame_regmap, PWM_CYC_CFG,
>> +				 PWM_FRAME_VAL_MASK, cycles - 1);
>> +	if (ret)
>> +		return ret;
>> +
>> +	chip->frames[hw_idx].current_freq = div64_ul(rate, cycles);
>> +	chip->frames[hw_idx].freq_set = true;
>> +	chip->frames[hw_idx].current_period_ns = period_ns;
>> +
>> +	return 0;
>> +}
>> +
>> +static int qcom_pwm_get_state(struct pwm_chip *pwm_chip, struct pwm_device *pwm,
>> +			      struct pwm_state *state)
>> +{
>> +	struct qcom_pwm_chip *chip = to_qcom_pwm_chip(pwm_chip);
>> +	struct qcom_pwm_frames *frame = &chip->frames[pwm->hwpwm];
>> +	unsigned long rate;
>> +	u32 topctl, ctl0, ctl1, cyc_cfg, cycles;
>> +	int ret;
>> +
>> +	if (!frame->regmap)
>> +		return -ENODEV;
>> +
>> +	/* Both clocks are needed for register access. */
>> +	ret = qcom_pwm_clks_enable(chip);
>> +	if (ret)
>> +		return ret;
>> +
>> +	rate = clk_get_rate(chip->core);
>> +	if (!rate) {
>> +		ret = -EINVAL;
>> +		goto err_clks;
>> +	}
>> +
>> +	mutex_lock(&frame->frame_lock);
>> +
>> +	ret = regmap_read(chip->regmap, PWM_TOPCTL0, &topctl);
>> +	if (ret)
>> +		goto out;
>> +
>> +	ret = regmap_read(frame->regmap, PWM_CTL0, &ctl0);
>> +	if (ret)
>> +		goto out;
>> +
>> +	ret = regmap_read(frame->regmap, PWM_CTL1, &ctl1);
>> +	if (ret)
>> +		goto out;
>> +
>> +	ret = regmap_read(frame->regmap, PWM_CYC_CFG, &cyc_cfg);
>> +	if (ret)
>> +		goto out;
>> +
>> +	cycles = (cyc_cfg & PWM_FRAME_VAL_MASK) + 1;
>> +	state->enabled = !!(topctl & BIT(frame->frame_id));
>> +	state->polarity = (ctl0 & PWM_FRAME_POLARITY_BIT) ?
>> +			  PWM_POLARITY_INVERSED : PWM_POLARITY_NORMAL;
>> +	/*
>> +	 * Round up so re-applying the returned state reproduces the same
>> +	 * register values, since qcom_pwm_config() rounds the period and duty
>> +	 * cycle down.
>> +	 */
>> +	state->period = DIV_ROUND_UP_ULL((u64)cycles * NSEC_PER_SEC, rate);
>> +	state->duty_cycle = DIV_ROUND_UP_ULL((u64)(ctl1 & PWM_FRAME_VAL_MASK) *
>> +					     NSEC_PER_SEC, rate);
>> +out:
>> +	mutex_unlock(&frame->frame_lock);
>> +err_clks:
>> +	qcom_pwm_clks_disable(chip);
>> +
>> +	return ret;
>> +}
>> +
>> +static int qcom_pwm_config(struct qcom_pwm_chip *chip,
>> +			   u32 hw_idx, u64 duty_ns, u64 period_ns, int polarity)
>> +{
>> +	struct regmap *frame_regmap = chip->frames[hw_idx].regmap;
>> +	u64 ctl1, duty_percent;
>> +	unsigned long rate;
>> +	u64 current_period = period_ns;
>> +	bool clks_enabled = false;
>> +	int ret;
>> +	u32 cyc_cfg;
>> +
>> +	mutex_lock(&chip->frames[hw_idx].frame_lock);
>> +
>> +	if (!chip->frames[hw_idx].is_enabled) {
>> +		ret = qcom_pwm_clks_enable(chip);
>> +		if (ret)
>> +			goto err_unlock;
>> +		clks_enabled = true;
>> +	}
>> +
>> +	rate = clk_get_rate(chip->core);
>> +	if (!rate) {
>> +		ret = -EINVAL;
>> +		goto out;
>> +	}
>> +
>> +	/*
>> +	 * Set the counter rollover enable bit, so that counter doesn't get stuck
>> +	 * in period change configuration.
>> +	 */
>> +	if (chip->priv_data->pwm_cnt_rollover && !chip->frames[hw_idx].cnt_rollover_en) {
>> +		ret = regmap_update_bits(frame_regmap, PWM_CTL0,
>> +					 PWM_FRAME_ROLLOVER_CNT_BIT,
>> +					 PWM_FRAME_ROLLOVER_CNT_BIT);
>> +		if (ret)
>> +			goto out;
>> +
>> +		chip->frames[hw_idx].cnt_rollover_en = true;
>> +	}
>> +
>> +	if (chip->frames[hw_idx].freq_set &&
>> +	    chip->frames[hw_idx].current_period_ns != period_ns) {
>> +		if (chip->priv_data->pwm_reset_support) {
>> +			ret = regmap_update_bits(frame_regmap, PWM_RESET,
>> +						 PWM_FRAME_RESET_BIT,
>> +						 PWM_FRAME_RESET_BIT);
>> +			if (ret)
>> +				goto out;
>> +		} else {
>> +			ret = -EINVAL;
>> +			goto out;
>> +		}
>> +	}
>> +
>> +	ret = qcom_pwm_calc_frequency(chip, current_period, rate, hw_idx);
>> +	if (ret)
>> +		goto out;
>> +
>> +	if (chip->frames[hw_idx].polarity != polarity) {
>> +		ret = regmap_update_bits(frame_regmap, PWM_CTL0,
>> +					 PWM_FRAME_POLARITY_BIT, polarity);
>> +		if (ret)
>> +			goto out;
>> +
>> +		chip->frames[hw_idx].polarity = polarity;
>> +	}
>> +
>> +	ctl1 = DIV_ROUND_CLOSEST(rate, chip->frames[hw_idx].current_freq);
>> +	duty_percent = mul_u64_add_u64_div_u64(duty_ns, 100, current_period / 2, current_period);
>> +	ctl1 = mul_u64_add_u64_div_u64(ctl1, duty_percent, 50, 100);
>> +
>> +	ret = regmap_read(frame_regmap, PWM_CYC_CFG, &cyc_cfg);
>> +	if (ret)
>> +		goto out;
>> +
>> +	if ((ctl1 > cyc_cfg || ctl1 == 0) && duty_ns != 0) {
>> +		dev_err(regmap_get_device(frame_regmap),
>> +			"duty cycle out of valid range\n");
>> +		ret = -ERANGE;
>> +		goto out;
>> +	}
>> +
>> +	ret = regmap_update_bits(frame_regmap, PWM_CTL2, PWM_FRAME_VAL_MASK, 0);
>> +	if (ret)
>> +		goto out;
>> +
>> +	ret = regmap_update_bits(frame_regmap, PWM_CTL1, PWM_FRAME_VAL_MASK, ctl1);
>> +	if (ret)
>> +		goto out;
>> +
>> +	ret = regmap_update_bits(frame_regmap, PWM_UPDATE, BIT(0), 1);
>> +	if (ret)
>> +		goto out;
>> +
>> +	chip->frames[hw_idx].current_duty_ns = duty_ns;
>> +out:
>> +	if (clks_enabled)
>> +		qcom_pwm_clks_disable(chip);
>> +err_unlock:
>> +	mutex_unlock(&chip->frames[hw_idx].frame_lock);
>> +
>> +	return ret;
>> +}
>> +
>> +static int qcom_pwm_enable(struct qcom_pwm_chip *chip,
>> +			   struct pwm_device *pwm)
>> +{
>> +	struct device *dev = regmap_get_device(chip->regmap);
>> +	int ret;
>> +	u32 val, hw_idx = pwm->hwpwm;
>> +
>> +	ret = qcom_pwm_clks_enable(chip);
>> +	if (ret)
>> +		return ret;
>> +
>> +	mutex_lock(&chip->lock);
>> +
>> +	dev_dbg(dev, "enable: hw_idx=%u frame_id=%u\n",
>> +		hw_idx, chip->frames[hw_idx].frame_id);
>> +
>> +	val = BIT(chip->frames[hw_idx].frame_id);
>> +	ret = regmap_update_bits(chip->regmap, PWM_TOPCTL0, val, val);
>> +	if (!ret)
>> +		chip->frames[hw_idx].is_enabled = true;
>> +
>> +	mutex_unlock(&chip->lock);
>> +
>> +	if (ret)
>> +		goto err_clks;
>> +
>> +	return 0;
>> +
>> +err_clks:
>> +	qcom_pwm_clks_disable(chip);
>> +	return ret;
>> +}
>> +
>> +static int qcom_pwm_disable(struct qcom_pwm_chip *chip,
>> +			    struct pwm_device *pwm)
>> +{
>> +	struct device *dev = regmap_get_device(chip->regmap);
>> +	u32 val, hw_idx = pwm->hwpwm;
>> +	int ret;
>> +
>> +	mutex_lock(&chip->lock);
>> +
>> +	dev_dbg(dev, "disable: hw_idx=%u\n", hw_idx);
>> +
>> +	val = BIT(chip->frames[hw_idx].frame_id);
>> +	ret = regmap_update_bits(chip->regmap, PWM_TOPCTL0, val, 0);
>> +	if (!ret)
>> +		chip->frames[hw_idx].is_enabled = false;
>> +
>> +	mutex_unlock(&chip->lock);
>> +
>> +	if (ret)
>> +		return ret;
>> +
>> +	qcom_pwm_clks_disable(chip);
>> +
>> +	return 0;
>> +}
>> +
>> +static int qcom_pwm_apply(struct pwm_chip *pwm_chip, struct pwm_device *pwm,
>> +			  const struct pwm_state *state)
>> +{
>> +	struct qcom_pwm_chip *chip = to_qcom_pwm_chip(pwm_chip);
>> +	struct pwm_state curr_state;
>> +	u32 hw_idx = pwm->hwpwm;
>> +	int ret;
>> +
>> +	pwm_get_state(pwm, &curr_state);
> 
> Don't call PWM functions from callbacks. pwm_get_state() doesn't take
> the chip lock, but that's an implementation detail that you shouldn't
> rely on.
> 

Sure will remove this code.

>> +
>> +	if (state->period &&
>> +	    (state->period != curr_state.period ||
>> +	     state->duty_cycle != curr_state.duty_cycle ||
>> +	     state->polarity != curr_state.polarity)) {
> 
> Don't do these checks, the PWM core already handles stuff like that.
> 

Sure, will take care.

>> +		ret = qcom_pwm_config(chip, hw_idx, state->duty_cycle,
>> +				      state->period, state->polarity);
>> +		if (ret) {
>> +			dev_err(pwmchip_parent(pwm_chip),
>> +				"failed to update PWM configuration\n");
>> +			return ret;
>> +		}
>> +	}
>> +
>> +	if (state->enabled != curr_state.enabled) {
>> +		if (state->enabled)
>> +			return qcom_pwm_enable(chip, pwm);
>> +
>> +		ret = qcom_pwm_disable(chip, pwm);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +static int qcom_pwm_request(struct pwm_chip *pwm_chip, struct pwm_device *pwm)
>> +{
>> +	struct qcom_pwm_chip *chip = to_qcom_pwm_chip(pwm_chip);
>> +
>> +	if (!chip->frames[pwm->hwpwm].regmap)
>> +		return -ENODEV;
>> +
>> +	return 0;
>> +}
>> +
>> +/*
>> + * Reset the software state and the frame's own registers (the same
>> + * PWM_CTL0/PWM_CTL1/PWM_CYC_CFG registers qcom_pwm_get_state() reads back)
>> + * to their power-on defaults, and disable an active PWM frame.
>> + */
>> +static void qcom_pwm_free(struct pwm_chip *pwm_chip, struct pwm_device *pwm)
>> +{
>> +	struct qcom_pwm_chip *chip = to_qcom_pwm_chip(pwm_chip);
> 
> The variable name "chip" is reserved for variables of type pwm_chip. So
> please use "chip" instead of "pwm_chip" and something else for the
> struct qcom_pwm_chip variables.
> 

Will update the variable name.

>> +	struct qcom_pwm_frames *frame = &chip->frames[pwm->hwpwm];
>> +	bool enabled;
>> +	int ret;
>> +
>> +	mutex_lock(&chip->lock);
>> +	enabled = frame->is_enabled;
>> +	mutex_unlock(&chip->lock);
>> +
>> +	if (enabled) {
>> +		ret = qcom_pwm_disable(chip, pwm);
>> +		if (ret) {
>> +			dev_err(pwmchip_parent(pwm_chip),
>> +				"failed to disable PWM on free\n");
>> +			return;
>> +		}
>> +	}
>> +
>> +	ret = qcom_pwm_clks_enable(chip);
>> +	if (ret) {
>> +		dev_err(pwmchip_parent(pwm_chip),
>> +			"failed to enable clocks on free\n");
>> +		return;
>> +	}
>> +
>> +	mutex_lock(&frame->frame_lock);
>> +
>> +	ret = regmap_update_bits(frame->regmap, PWM_CTL0,
>> +				 PWM_FRAME_POLARITY_BIT | PWM_FRAME_ROLLOVER_CNT_BIT, 0);
>> +	if (ret)
>> +		goto out;
>> +
>> +	ret = regmap_update_bits(frame->regmap, PWM_CTL1, PWM_FRAME_VAL_MASK, 0);
>> +	if (ret)
>> +		goto out;
>> +
>> +	ret = regmap_update_bits(frame->regmap, PWM_CTL2, PWM_FRAME_VAL_MASK, 0);
>> +	if (ret)
>> +		goto out;
>> +
>> +	ret = regmap_update_bits(frame->regmap, PWM_CYC_CFG, PWM_FRAME_VAL_MASK, 0);
>> +	if (ret)
>> +		goto out;
>> +
>> +	ret = regmap_update_bits(frame->regmap, PWM_UPDATE, BIT(0), 1);
>> +	if (ret)
>> +		goto out;
>> +
>> +	if (chip->priv_data->pwm_reset_support) {
>> +		ret = regmap_update_bits(frame->regmap, PWM_RESET,
>> +					 PWM_FRAME_RESET_BIT, PWM_FRAME_RESET_BIT);
>> +		if (ret)
>> +			goto out;
>> +	}
>> +
>> +	frame->freq_set = false;
>> +	frame->current_period_ns = 0;
>> +	frame->current_duty_ns = 0;
>> +	frame->current_freq = 0;
>> +	frame->polarity = 0;
>> +	frame->cnt_rollover_en = false;
>> +out:
>> +	mutex_unlock(&frame->frame_lock);
>> +	qcom_pwm_clks_disable(chip);
>> +
>> +	if (ret)
>> +		dev_err(pwmchip_parent(pwm_chip),
>> +			"failed to reset PWM registers on free\n");
>> +}
>> +
>> +static const struct pwm_ops qcom_pwm_ops = {
>> +	.request = qcom_pwm_request,
>> +	.apply = qcom_pwm_apply,
>> +	.free = qcom_pwm_free,
>> +	.get_state = qcom_pwm_get_state,
> 
> I don't accept new drivers with .apply() and .get_state(). Please use
> the waveform callbacks instead.

Will move to use the waveform callbacks in the next patch.

>> +};
>> +
>> +static const struct regmap_config pwm_regmap_config = {
>> +	.reg_bits   = 32,
>> +	.reg_stride = 4,
>> +	.val_bits   = 32,
>> +	.fast_io    = true,
>> +};
>> +
>> +static int qcom_pwm_parse_dt(struct platform_device *pdev,
>> +			     struct pwm_chip *pwm_chip,
>> +			     struct qcom_pwm_chip *chip)
>> +{
>> +	struct device *dev = pwmchip_parent(pwm_chip);
>> +	struct device_node *np = pdev->dev.of_node;
>> +	struct device_node *frame_node;
>> +	void __iomem *base;
>> +	unsigned long frame_ids = 0;
>> +	int ret;
>> +
>> +	base = devm_platform_ioremap_resource(pdev, 0);
>> +	if (IS_ERR(base))
>> +		return PTR_ERR(base);
>> +
>> +	chip->regmap = devm_regmap_init_mmio(dev, base, &pwm_regmap_config);
>> +	if (IS_ERR(chip->regmap))
>> +		return dev_err_probe(dev, PTR_ERR(chip->regmap),
>> +				"failed to initialise regmap\n");
>> +
>> +	chip->ahb = devm_clk_get(dev, "ahb");
>> +	if (IS_ERR(chip->ahb))
>> +		return dev_err_probe(dev, PTR_ERR(chip->ahb),
>> +				"failed to get ahb clock\n");
>> +
>> +	chip->core = devm_clk_get(dev, "core");
>> +	if (IS_ERR(chip->core))
>> +		return dev_err_probe(dev, PTR_ERR(chip->core),
>> +				"failed to get core clock\n");
>> +
>> +	chip->frames = devm_kcalloc(dev, chip->num_frames,
>> +				    sizeof(*chip->frames), GFP_KERNEL);
> 
> I think devm_kzalloc_objs is the right function to use here.
> 

Okay, will update in the next patch.

>> +	if (!chip->frames)
>> +		return -ENOMEM;
>> +
>> +	for_each_available_child_of_node(np, frame_node) {
>> +		u32 n;
>> +		struct resource res;
>> +
>> +		if (of_property_read_u32(frame_node, "qcom,frame-index", &n)) {
>> +			of_node_put(frame_node);
> 
> If you use for_each_available_child_of_node_scoped you don't need to
> care about the of_node_put() calls for earch error path.
> 

Will remove this implementation.

>> +			return dev_err_probe(dev, -EINVAL,
>> +					"missing qcom,frame-index property in DT node\n");
>> +		}
>> +
>> +		if (n >= chip->priv_data->max_channels) {
>> +			of_node_put(frame_node);
>> +			return dev_err_probe(dev, -EINVAL,
>> +					"invalid qcom,frame-index %u\n", n);
>> +		}
>> +
>> +		if (test_and_set_bit(n, &frame_ids)) {
>> +			of_node_put(frame_node);
>> +			return dev_err_probe(dev, -EINVAL,
>> +					"duplicate qcom,frame-index %u\n", n);
>> +		}
>> +
>> +		chip->frames[n].frame_id = n;
>> +
>> +		ret = of_address_to_resource(frame_node, 0, &res);
>> +		if (ret) {
>> +			of_node_put(frame_node);
>> +			return dev_err_probe(dev, ret,
>> +					"failed to get frame-%u resource\n", n);
>> +		}
>> +
>> +		base = devm_ioremap_resource(dev, &res);
>> +		if (IS_ERR(base)) {
>> +			of_node_put(frame_node);
>> +			return PTR_ERR(base);
>> +		}
>> +
>> +		chip->frames[n].regmap =
>> +			devm_regmap_init_mmio(dev, base, &pwm_regmap_config);
>> +		if (IS_ERR(chip->frames[n].regmap)) {
>> +			of_node_put(frame_node);
>> +			return dev_err_probe(dev, PTR_ERR(chip->frames[n].regmap),
>> +						 "failed to initialise frame regmap\n");
>> +		}
>> +
>> +		mutex_init(&chip->frames[n].frame_lock);
>> +	}
>> +
>> +	/* The hardware requires all PWM outputs to be disabled at probe. */
>> +	ret = qcom_pwm_clks_enable(chip);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = regmap_update_bits(chip->regmap, PWM_TOPCTL0,
>> +				 GENMASK(chip->priv_data->max_channels - 1, 0), 0);
>> +
>> +	qcom_pwm_clks_disable(chip);
>> +
>> +	return ret;
>> +}
>> +
>> +static const struct qcom_pwm_priv_data shikra_pwm_data = {
>> +	.max_channels = 10,
>> +};
> 
> As long as there is only a single variant, just hardcode the info here.
> 

Sure, will hardcode it.

>> +static const struct of_device_id qcom_pwm_of_match[] = {
>> +	{ .compatible = "qcom,shikra-pwm", .data = &shikra_pwm_data },
>> +	{ },
> 
> Drop the trailing comma after the list terminator.
> 

Will take care.

>> +};
>> +MODULE_DEVICE_TABLE(of, qcom_pwm_of_match);
>> +
>> +static int qcom_pwm_probe(struct platform_device *pdev)
>> +{
>> +	struct pwm_chip *pwm_chip;
>> +	struct qcom_pwm_chip *chip;
>> +	const struct qcom_pwm_priv_data *priv;
>> +	struct device_node *np = pdev->dev.of_node;
>> +	u32 child_count;
>> +	int rc;
>> +
>> +	priv = of_device_get_match_data(&pdev->dev);
>> +	if (!priv)
>> +		return -EINVAL;
>> +
>> +	/* At least one available frame resource must be described. */
>> +	child_count = of_get_available_child_count(np);
>> +	if (!child_count)
>> +		return dev_err_probe(&pdev->dev, -EINVAL,
>> +				"at least one PWM frame must be described\n");
> 
> Error messages start with a capital letter.
> 

will take care.

>> +	pwm_chip = devm_pwmchip_alloc(&pdev->dev, priv->max_channels, sizeof(*chip));
>> +	if (IS_ERR(pwm_chip))
>> +		return PTR_ERR(pwm_chip);
>> +
>> +	chip = to_qcom_pwm_chip(pwm_chip);
>> +	chip->priv_data  = priv;
> 
> Single space before = please
> 

Will take care.

>> +	chip->num_frames = priv->max_channels;
>> +	mutex_init(&chip->lock);
>> +
>> +	pwm_chip->ops = &qcom_pwm_ops;
>> +
>> +	rc = qcom_pwm_parse_dt(pdev, pwm_chip, chip);
>> +	if (rc)
>> +		return rc;
>> +
>> +	rc = devm_pwmchip_add(&pdev->dev, pwm_chip);
>> +	if (rc)
>> +		return rc;
>> +
>> +	return 0;
>> +}
>> +
>> +static struct platform_driver qcom_pwm_driver = {
>> +	.driver		= {
>> +		.name		= "qcom-pwm",
>> +		.of_match_table	= qcom_pwm_of_match,
>> +	},
>> +	.probe		= qcom_pwm_probe,
> 
> Please use a single space before =.
> 

will take care.


-- 
Thanks,
Taniya Das

