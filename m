Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884888;
	b=W9sClVkwEL0vCekFMxfX/14K/93ZEd2oSWSTgSjErjmC++Z6VXBAqBacVTOuZGQb0dQ5
	 cYymoLHjb5Xd198a4eSTMLeWa9QkeGHhKsInN7krFN0IoSQ2i7YT5xInu5n3bHeCUcvia
	 EWVCxFQKbnfwyoBo8q/xBbmQWrynKvJ/X0mrbDjV21LIHmW4V56FOqPRi0SQ6fmVc/a9T
	 89QrRIlBEhpNd2PPmZhDPU/wWS02PLoJBtdENomuzLGiRCm1vLrzToNCw4goXhnuH/oT6
	 hgGm3wVWTDZ5bHJgWRUppR+HzGD8CtsRialWDC53Ldl1tXGLaK+oRgShTCslVRCgjcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
	b=NQKv1bteRai9QEdHOSWyhTYK0lUDKvZseouG6RTvrJXueR3w+Al8ppUwWCBlx/XnEyan
	 nsgsCpVuq542VH6GZBlSiq5PSBsW3LPUytKJygRVSx3zc6WXk7CpDPOFH6XOGnm/AeDWc
	 c1s81H7KaBXTe6k/Yg3dC9a58Gt7IIN80j2iqyucVgSezRiTJlJQpx26a7FhsYddwTHPd
	 h4M0YVsCnNwCquMt8z4cOpZyPKVWdH5Qztv8s8Gsqom6nr6s8IK6f+AthpR9081htNb48
	 xoxgvxkzB8SfDCUKz0wd6f3fX6I9fUyZtDC65WWCEnwHExqmLKiqC/4KUz0zuI8uhNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2EaxpSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBvWjiKJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E3C606A31A
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 06:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2EaxpSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBvWjiKJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4RIMe2397330
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 06:41:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=; b=T2EaxpSb2iDWrAdr
	922cXE7iqdP3hMwf3tQqHaHCeo3EW3MYebrUnnZW20pCXtp/sonKjuK6SS4wWi3E
	UqOi9WLTFj2XztA/ZBt2fr8s7473EfZF9Xnvl2+jv5Ytzv1a+lze9ZPxVkPvmnMp
	lC7xVg2VmiUuhZTMZGK4yNKyDDtjP6xFnETJHy3BFdHglszo27SkidWtnSUzxamX
	VRRGijXymn1TtnKJRUb/SriVvoRs6IVbLG5Ebf58vrnBujqjNst4Iy2JNPASmmKO
	iNVpDhqBOrYt6fk1ZpbJ4L5Edx+r4qvFJ7gUuYYqk39SsuvFZ/dWYbfLW3K2j1uo
	84l7hQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n8dbj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 06:41:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1853661a91.1
        for <linux-pwm@vger.kernel.org>; Wed, 09 Dec 2026 22:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796884887; x=1797489687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
        b=jBvWjiKJ5rSh1i4vUleKk0zt22Tcnb4Z4ruhUaTOW9YuEhe2yvJ+UaNL1EEhfuNGZz
         bjFTzC6LmpJoVX71YXcyadE8oGacd5bS/2NScjtwvjSJcLa4MzcIPrbwR6J893qxHvkH
         Bap5YZcMnfNFi8Tsyu9+1CO2PRPibDaVYbRuhPJRYGI9OifeWli/Z/gPt/Txp7PTsal6
         6Kve5U6PmYdcEpZHd0h962DF6iG+ws7005j5vDqSAfahoaUPDm3OysCnphbWdLHulgNi
         Ztz+1jXrb3LuQ4irwH1t88hidKWpJOELHyYu5KO/myUscffBhxH7w1H81glbsk7oqFKr
         lwKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884887; x=1797489687;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
        b=jLN1BvONlh8XGdJTuTRb41+IOu4DvW2/y4zbPMgBocM6Mhxu4LaRCr/EDuHmR1GC+w
         ST+fus52TI+QKUmfUJBCkjne3ye1qYtMEnQlCI9PT6MdjAsq1AnbId6OXQc4K2NKYPRk
         M2KH43e0llibsGgKeXqXiQwYS+Lcme6QsIlVRMw4BpBiVebcvivj7pKFLOdHRfcEHl7l
         Tj45R6AS2j7qrHk6h+CffGBcCyc5J+QEJAGPRDhRkYoo0UljbiAAFyA4Tr0XknQ+fjgr
         44B3PmT1Pxaugkp9LK7dK0PoGy+TyQJ53eLkiJTbsElq3dOdJkWKjRaQiveNFkI7Mxrb
         w9rg==
X-Forwarded-Encrypted: i=1; AL+hErGjj1WG4BWRyoaej3D5Tur/G/ez6PAZeXG8ekGwwXj32ZJaBlvKjdcG4a0jRb3vAGN4wo/E1gXgeFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uElEaoDafkl9Ld1GGaLXMLNiafYtuBRNc2MyDkL7hPpr4ZgT3hm
	ttn+WTCCN84hZU3pmBtme39dfsXVdbqrZ/KKMKC2CGhi9Js9cQOVl/lX9yAbtQ9iLJSrKOII9u7
	7Ys4Vv7fwmuwEC6fnmlS71c45P637QBmQLwBTvIxs/LshSb0C0d2hFtBl7Rcn904=
X-Gm-Gg: AZFdTZf6ycXQpbF+oxQVJmC4dmD1mpoZb4TeYcL27TWZm8KRG1Rr0I4JamuzYi10qne
	isrydvPydQqhSvTzBvRnnq3obasBK/oJLe09JkcOpZI8iFfDZp7wTmWMZEaqnrulMs2JBDrdQN+
	J/8AuWtTpGpyoPnvB2Nq6mASoTX7jLYAqLG3fruXwkAVKKif0ruF9ugYgp6u5d7b1+jyui30G6j
	RtdHoZ+On+f/QWitM0ZFsVBvbioKeUPTEWrjjN/IlfO6JgvuwvrR0aGJjeQOcXz3LzAofwTbue3
	Kda2A3BxmwuL3MzwNtVd/YCTBNnhBuyUuktC0ANxVT1Rrdbfgr7mc73hvUDFcx0BqJ9vT0zSRMd
	YchoRh+CdAqjWV4U5lHoGEL6UUjm/N15WicZcWAAJ3TAPIghM9ifeZ7npqXwyV/Sw/IJLtP+Kvc
	Hz
X-Received: by 2002:a17:90b:4c0a:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b86f35a6bcmr5716000a91.15.1796884886718;
        Wed, 09 Dec 2026 22:41:26 -0800 (PST)
X-Received: by 2002:a17:90b:4c0a:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b86f35a6bcmr5715975a91.15.1796884886233;
        Wed, 09 Dec 2026 22:41:26 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7aed95sm3214811b3a.25.2026.12.09.22.41.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:41:25 -0800 (PST)
Message-ID: <262e632f-dfe8-4504-b6da-3183d3a9c9b7@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:41:18 +0800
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
Subject: Re: [PATCH v3 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
To: Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-0-f911edd40a31@oss.qualcomm.com>
 <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-2-f911edd40a31@oss.qualcomm.com>
 <179568561811.32537.12779758747288611716@kernel.org>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <179568561811.32537.12779758747288611716@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX/9BzZuGE30bV
 Xp/KouJnR1aq7BJA3a5E+zO4kEqu9mmsFgPi4sqF+BhkE6I8qb1sAxpfWblqfGVEax2s7L5y4k4
 AuXtK7sbP7LLB5iACXB5YOtR+KyGKNad+gjJ9aYY1KWWa5kMorvjLvnQ9LvzUQW3xDvDepmRNsx
 x7mzWaqrj6KsaFQMep3cnbAWLDIHQ76GXID8IfRc6MqYA62m/3YvTVzgq8tuhdcdVvcxO3ylhio
 fqUnKDDPs7rYpG5uL2DCc3vOG1zKVfD2p9B1YWE6eZ4Qss0oskJVtKzYwsJhjFHTffXRfIl5rSg
 sZhaVIbl4UKSTj+d5KKzYl8a+FnpaqfuM8MYy06kAYNThEhIZ9FQoXQd+xvlRW2gVZP7LvIgWxp
 n8OLOz4OkQQqs/ZcptQ+3RbQch1Q3ZQTZYl5xgqqALJHXAaiXUMTrMpXViGcU01mWMO80fjqQ5x
 RDXU4ONyrDvgiLwKNZg==
X-Proofpoint-ORIG-GUID: eC1BdYRlFgLVadn8pbGTzQbHhNixxYUU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX63BAMBBpo4Wt
 rys+9ZaeChoYarwfroOu5o4vQVrDlNbXe1ALQUQHveXer+8NEQ+DRwSngY7RTkskO6gQaz1YYyw
 Dw6+XOgqo+9G22fE9oibbisVEZtDoOA=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a4997 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=oKQXMmSqJLTsqkdCn-IA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: eC1BdYRlFgLVadn8pbGTzQbHhNixxYUU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100026



On 12/1/2026 10:24 PM, Lee Jones wrote:
>> +	for (i = 0; i < led->num_channels; i++) {
>> +		chan = led->channels[i];
>> +		ret = lpg_sdam_configure_triggers(chan, 0);
>> +		if (ret < 0)
> 
> As above, etc.
> 
> Below too:

I will change the rest except this one, lpg_sdam_configure_triggers(...)
function returns the result from nvmem_device_write() which returns the
number of bytes being written on success.

