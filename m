Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989932;
	b=IDHiIeHQHdqSUo7PEK+JHZu2RaxAqQu6f7o24naSYt1IHyQwnXY//lQfEOaczRT6Xml9
	 VnUEigZFcZZmBcASnLQmYkB3RRpNNOE3l6l/VyEThj+yeN6KDbfk80gOzyQFjn3xSbdCY
	 qb3eS1Nd/+76S12y6v/AbCAoOfJAh8LfCvrOTFMUSp0IyC9U6NMao5uBeFy8OMn1MgOyD
	 pONaCZMh9ahjbuJgVTrO1nBLzzMcuBmUZddhi7lgeGzcCkPmQz5JlpNOoHLS9qK6FVlEE
	 DXmEht89cHTYwpHt7b24VbSldeWjYfT43zZJDzuAEBcdGvc9xZs+vAP7zk+ko/Pi9Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
	b=ibeO3J3gzgALsbKHS5u11WKyx/1H2xoYZX6aRvUk6lNjBBUigkPAaA4U/xkYu7TWggmc
	 Xp7ascuIPxKo92il9AAZ/n16CNqU7lgPAgKUylWpxVFHghWsSXzi+ikpln52a5NwB6+Fo
	 DHTzuCB0Es5OYySGncS3Tkqb5QjLYIPNTQOWkJrJgefEDY8tBL2nzj90mgVKDkhYoTUoz
	 bo26bDa1monmerjBmGEMzpQjU7mjYMKL/4I39O1WtW1ULxFiEO1Yur7tpgDlQ/G6oW3cD
	 pvdfrwMYh7PwpLdFgmSbzsiscpjEsmvSQh3TAN0l8PZGCr0skHuc7YUmPG4GVt8fHLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lb9vOPRT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUsEadOk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D57606A325
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D57606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lb9vOPRT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUsEadOk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4Yc1473653
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:52:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=; b=lb9vOPRTCFjNJG6w
	yBj4xEYHpiPyOHfVf352dPjF+Y+KqlP8F4DjBZzjMLxsZBF6FnyPQt/OwY+YD4Sv
	QuLXM9ezJKBvJ8/+ab3GlY4NLAjytCWOjGXrnpAIh4lmT60Ue+bV7+XpnnacwZMr
	pD8XnpFDuyElRYOfiSz+z1SzZgU0meBbPvZ+qXhtmbtKYSrfECO6OUC8gYNRkfFV
	SF1mW3bkfSNKoR9hqm2+MAor6XJ7gZIZ/plpqAmdcgdfjNijN27pPDzUbzFmNiwH
	QxD9qfjXB/Ucy/bjFxFybFNxgMHELn/Hc4QDXSdKI+T/05k10e1OpvQeh1TLUqU/
	24E+Aw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf14h2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:52:11 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cbd8c22b1so2129431cf.1
        for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 03:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989930; x=1797594730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
        b=YUsEadOk55C5s4p2m7f082r/v1ISRRAK/5tu03McsksxDRNXfDllhaMjM6y6dNYN+x
         uQrGT4vfkJoVAAgChOJMpPp8wn+8NRSadS7zFmJ8Eg+2kwo41p+HxdE9epU2Wc4nI9Vr
         tIVsN+mBN1eNOvWWTLzqibWcqV1avgJBKC96KCgUkgyG6q4F3BsaaYRItFSnlYnjcGdy
         GHVjgzQWxudsD20+b+WPTSj6ZVBTQme2BstkGx7LUrvRWJD4YmEjYu4GcQwRWBAsTw9O
         H9RpyIivnR1QYwDKBFhKg/599g/foQeU8gd/Vw/9PWuKZv3lDGGgDY0QptyVGFX4WxcK
         vccg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989930; x=1797594730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
        b=CZ/r4J/lqg+u8KLQeB7rVDujL0MEFYnAqfhwF8diTU1YjUNq57sH3MHUPByJVU8lP2
         yR6oUSdtJHUcUSLv0MFhbr/gHKtJ6/YqhKOP2p+ZcJewYNGSRxSkAXV7lGbuSpm0u60O
         DxktIgAOM3jFzjTubo8Csccqa0MD7ABnPEI5GOekfa0QzDnpzFd2cWbXgPJngOyUIoqN
         mNQM+vDP24tRQ7UZUZHsOQC59rOGP/jVVRsLYP80UeoIj9z6rBDUmWbjgmxoa3bMV/eN
         t9zWvdX429sVtRmKezYOllp6P1m/a/wjwQoDJaEV3Wivp1QGi4/TO3/PJ8FkmNwFGCZR
         L+cA==
X-Forwarded-Encrypted: i=1; AL+hErHuIUxnE2xjmedJe+Gfdqpt95Tmz3rkqs1dtoxzN7vB7p2b8knp0PdGZ2ernsUgbNBrhikD2lvRSPE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LLilwbrsljFxSOovbD9JLijs5T75B7UrKQCaEAN3bq6EsdRMx
	aCNDuK256HhwNO6mxNh5vppqjv9LDwQ50WgcpBmxsdTIykvah1bCbgKtU0hOG/6PaeMONEzIsyK
	6U5s+I3bequXB2P3tEGUu9aq99+3DZdzh7Y5VZnxQEMEUBaQvmKikvj30AVlK2ak=
X-Gm-Gg: AZFdTZem8sQW/CAdZ5txgWi0icBX3TUZVBoeImMBp/ALb4kAICkmX3BbMLq2NcQz+bg
	TmaMNm3/PfNg8a4ul9FwFNYGPsXZdHU/hbNFT9pNDuKLq1JxxYvauDqLzeiH7LQAH6fLGi6jhZI
	qkOwCugXKIgZQ0/MctPf4/cGscHPSkRbQuebBZkHsIiuUNW019AOw3H3jha9hCmaAJqm0UnWoDh
	/RmqATJGA0nAvg4EaCOQYAY/gbyG6qYJiW8CrvCD3CaxesGI4YWj5P/G0QOUhRTCaDS1SWUB2cL
	8vtIL1hE1CZDV+b5DZS/oyGCYC1kRuuP4tjdA//r1jHdcJkzK79KT3Dd+mX3fcYrrPfzsGhgNjP
	ZQKYXzJrT4YkBwxIU6sTFo+/Q6vxP+H+dblp10HF+cFTkbMWWw0wrKECadGJjUZNEqRTKc4U=
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38329691cf.5.1796989930178;
        Fri, 11 Dec 2026 03:52:10 -0800 (PST)
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38328971cf.5.1796989929341;
        Fri, 11 Dec 2026 03:52:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm72353566b.43.2026.12.11.03.52.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:52:08 -0800 (PST)
Message-ID: <2dd48696-ad11-43a1-a873-5d06707c97ad@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:52:05 +0100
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
Subject: Re: [PATCH v4 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX7nJq7XZfuPqX
 fVf1eJHmk+hnmbhLDCCKuQ8OVl9L/MNTl8+3gtMxHdzluv3OsW8Z0PQP+8pyjLI4kFtxs6zmBzN
 IpHCYxst0G5BsdqD/StoV/N8vlT0EW0=
X-Proofpoint-ORIG-GUID: WSzUev9g2_qJifOl_qTCcKh1EcoZqeZF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXy7FVHXDendNb
 6tM0qg06z0dniFuk35IQDRTVCEvRLAT/Yxg4oNnZ5AGB82YQNLnFLWVvcZT/YwghkRqrBnk7VJf
 gzJSOTvTm6odA/JjE7HZYB6BU0Y80SZtZ5dRNgRsiXA7VQSLOcFuwHcCVyNLk44jMUlUGdNNOzv
 xy+W1BMPaiF5ghzn+qa7oqOXhz4g3F7oXSQA8SMpHfaoNCN6mz45w9TFAh5/tIgGiotYTc1+2+B
 6nLwktJLmAzA+6G7C5TvHGGgqYdRmVO0lLnxRGCEZ8KSMZ6Afpn3KAb/eIdPVxzrqulSQoUjdzJ
 WtIiLEm2bmLipm3MzmB9H9c87eHzGKGwkLpxzUwtPUMkGitxLC5TLdO69Lzd576DAAKB+8lLEIW
 aLHa2s2bIgXDrBVXlxOffCkXYqJn7g==
X-Proofpoint-GUID: WSzUev9g2_qJifOl_qTCcKh1EcoZqeZF
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1be3eb cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=TquoZpFQlUlflV0ayeAA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 adultscore=0 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> The multicolor hardware-pattern path has two related issues.
> 
> First, lpg_pattern_set() programs one unscaled LUT and assigns it to
> every LPG channel. RGB and multicolor LEDs therefore replay identical
> brightness values regardless of multi_intensity, making the output
> white-balanced rather than preserving the requested color.
> 
> Fix this by normalizing the requested pattern once, scaling its
> brightness values for each enabled sub-LED, and allocating and
> programming a separate LUT range for every active LPG channel. Stop the
> channels before replacing or releasing their LUTs, and roll back all
> per-channel allocations if an update fails.

Sashiko points out some lifetime issues

Konrad
