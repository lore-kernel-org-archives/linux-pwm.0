Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989863;
	b=q+39UZ9gevyHAUq33Jeu3TJmG1qIV7OP9Ea8J7n/9DmyLF8Q2HNxEB5yu9l0vEHnjl1B
	 33AN73F/kDOO15rhWUXnqE813hs78JLjKCiUEzirqsn8QCXTyCZAsY03ptblQRO+03ho+
	 FX13O1ftTUpo95sGWZilzCJA6ZUeo316Xg835YJb2aFt59rn0TqzHGPjkd6XPk7q0IEWN
	 +MHAllwFPRn5RqXR0K5yz4smTlayG6sYn+KooBeGVunnXQKiJVX38telXg32RWvS0rD2L
	 kSrjb4jYaI4UNBAJjo0MZN+mW7O9HuOAZLDNjVtTYEAFowucHon6KI2UpAXsIGO8ZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
	b=pM0vv5jLJ31Q/beiT/b0ufQvTIBzZFdmUWYOtuUyJzQsb/UBV5lOUdBB2tqQe1ujpICv
	 MsHxWxvOe4jcW8zNyxMUWZwqgtEsXhg7oKoSywxXo+pObtWt1O+TflbGt91HTohzV+fbl
	 5eJ3kA7z7fXPFed0CQB0lT3hyHSfknQqPcby8o+7YZOH7jVMxI6L3yJWgNYk/ljs6KkA+
	 slbXT0bZam8OAd4GFCBwiHWSKgKcSRZF5ZtqqyGPwh2rL/GE8BncjZVQk6WqiGCISj/Rj
	 IyG6Nn8c46mZ1N1+qUtKvtc1WasxWkJmtKQgaIAbRv2nC220K1LlNpRT9cbexRVZjtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFD2eXZQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSXay+p1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A11B606A325
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A11B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aFD2eXZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSXay+p1
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8polT904612
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:51:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=; b=aFD2eXZQmd2dqmot
	9uFnQYOcFCkWdTijGmTRA0yrQB7o1fDrpi2q6WGTGRgrVQFuJ4XuqDUD7DTriP3D
	LpPNADUvw136L3EGfm2StVuDi/qMNpv7Iylbwec347hqNabDU2Ms3C1Js7oHLmxH
	CEpiKfm+3SGGwkTR54CZIZiba5hwooUAHFEnoGsuGiQTc5fIbYzHdz/qEoKLYfa8
	zboN/H5gc/CRe4NY251aVFreMn2VFo3EekZnWj02OOoco3zFXtV0rRtGXHqThIcj
	6O4bTyuFlREvbTxZkV/5U1hVm6p5MuB6Vj/G9fXjISaWR2tO7qKsHoGubgB280m3
	y3HDbQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpa9ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 11:51:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so3163481cf.3
        for <linux-pwm@vger.kernel.org>; Fri, 11 Dec 2026 03:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989861; x=1797594661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
        b=CSXay+p1bMm4dBt8ErhEuIWFLAcqIVSXd+zZ/9ul3ZV6odEiYGIks/vyBfC2oMgeE8
         KoTmyXcMt0MuoVbXViP4ed5wPBsYQyVSM5lgnhp3nsii0k3G9Sq3w5A3yExScq9/nGbV
         cJQMMmyxOLs3z67OOH6cXu1rMu12PmCIhT/+ImH7WGcgZoPV+sHkuEEqcYmtBw0o+45I
         k4ztFItHv7bs5QFKev+HQzIAMD2XI4PvxVirgvTln6FFhf1LDYGC2poHyEiAB7MMyWVn
         RQl7qfXtGwsanZcQ5MsuOaFwIUtTOzMNgvB3a9r0/q9xn1Rn4teJEfjvp+FAEgDqeI7+
         JGkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989861; x=1797594661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Y9cT1UquawuybBi155I1rDeKIAU+xRekS0NqmGP+rk=;
        b=T2/TZvuoDB/Hmc2wZ7pzlkDiFHfen8eoyZQ01RcPuQr8dRzqOg38ym+OWNdFIMrZ9W
         4O1iOlyCQm82QqmOltJYXLvY+CQxgl7WDXviNZ8mi53K2uIG5ZkAaf2FgxBq20/+LFLR
         uxVk6ruFStOfX5a1ZfjqVhUv8Y5AT+6brXy0SVqlhBvMVWOZAQoHVwA7XuU14oUblbdz
         S+xUDmBTiGApvtfgyOWWZxBuzCxRzkU3/2fuJie60wQkUdHAFvowZ5o9x12h6TkPgJag
         QszKHXPuzc+pK/BzT2Vc6iqwsjP9ZjpzcPUSADLBv+RlNb152e8bAwRFndD9eI6p+nyw
         B4+g==
X-Forwarded-Encrypted: i=1; AL+hErF+0uoV19BXkxKM2dh6cRueYi/55X8qjg5VfGSnq9G+N8M1LVT7oNfm5NWR/NDS5qiLBD6or7FY9XQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z98L+vCaKF8vjDacQclRbQsMLoZVfHLNSIoaLrvKmowbPvfNVin
	Xr7nU1nnpcaw98C+8LpNEQEH/TFRDFY/TSHLt+AWPh6s/38lpu9wjgdB49pCFDN6rJIBjzbMX8N
	ifxV6o62xtYIMwtdM0dtO9tITF5nnUj9GmNorplKIoofodN22aTjPfQXqbSEbQ1Y=
X-Gm-Gg: AZFdTZfGKvKW+Rdthh2xjevuxS2zWNv+w6uYjKbixIxEkPT0Oqv434p+GQ7XOuvH7Ku
	monRFVN1NjvzvvditUDwGWfikGXka79UZft7zSJO5C30Ntp68pk+kpwavTq1JXH+TZiLcQZPZnP
	9ZiS5AIi0GuBvaHdDtm5VqAqMbFYxdQXmoWKyXXVAGe34G/DgU5ZFrV3+ZxPA/j5cD5o80SzC5w
	FlFrVaJ4DeoRIlCtVRhNkMifuLFCQfVD7T18fntsSEm0ltq3uaQLV5MpATNbcSNPNu3bxKNl70R
	QL4KMGc7PSVLZBtE72+aDad0yd85dyspi8+nkPE8iwbsvNGwlHyvJRytzkmQJNRIUpEHAAbEvm3
	e2k1+66qIkElOFioczqF8ziVTREHXClYLCMvuURMr90qPfqaYW0eFc3u7WQwNNO5YCjVh3lI=
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr164522085a.3.1796989860700;
        Fri, 11 Dec 2026 03:51:00 -0800 (PST)
X-Received: by 2002:a05:620a:44cd:b0:949:a1be:c22a with SMTP id af79cd13be357-94aef31e3b8mr164516485a.3.1796989860198;
        Fri, 11 Dec 2026 03:51:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a80sm72073566b.8.2026.12.11.03.50.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:50:59 -0800 (PST)
Message-ID: <0bf45919-d96f-4142-aac5-d202f69ebc71@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:50:55 +0100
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
Subject: Re: [PATCH v4 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT
 leak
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
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-1-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX9rn2I5PonOGh
 J76RMnOzHpqvC/T1lQb30+ggPYn0pe5G4BG9Q5Db7piyyqQTlgwhftl3p/j0ZpUT1gNGYR9ZvtP
 NuePjwCnaC4pmxCCLe1IxhEKnHDfhdk=
X-Proofpoint-GUID: H-kbtOt3B57b_6Ab-UcQaXsGx4lnGk47
X-Proofpoint-ORIG-GUID: H-kbtOt3B57b_6Ab-UcQaXsGx4lnGk47
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1be3a5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TNBR2Ax_Vb6X5Hj9ytUA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXwfbOBAGSJ0Oj
 XQRCPCQnDRb+goH04DPksTYOrToDaGANZrEzjgDWR23fAui7rfdZJ2qFCJJiI81AlzTrmecmK0/
 e8gLXnmXq9sO+atlIzxdh7MClfrTPGox92iAddRcfEMn0CUfIp9H4u+kxJCsOHp6IZ+CAeRkKLM
 IWFLzEFc4IiZXZ+3I2SyFzSOfMlMAumxfsYH3bWGGYklLrarnzDXV7M1FT0CzIRoRATVnh8WY4N
 /fmZ0xPO2DGHIdDPOZQAO3tWkSYye0n9zAsoJzvb71+ORS9qWq80teV8HTLN6+kW1LsJnEgJEo5
 STYjcLApMmxo/CNrbp54aEYHDR+K9SKy/juOsr7vsmjreYgx1aAhtZtvqODyE+zabK27iK6GhpD
 djq87U1JzD+lEI4+VdqCoH8Y3uUQoXHrhJMIR+uWnV73Pzxaz5HWg9ZwYjSOgao+WltVir30iS9
 f+sYAqc4aLpLnqHKDdg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> A 2-step palindrome pattern is compressed by the "ping pong" detection
> to a single LUT entry, so the high and low indices of its allocation
> are identical. lpg_lut_free() treats identical indices as an
> unallocated range and skips clearing the bitmap, so the LUT entry is
> leaked. A single-entry LUT range is also something the hardware must
> not be programmed with, which is why patterns of length 1 are
> rejected up front.
> 
> Avoid ping-pong compression for 2-step patterns, so a LUT allocation
> never ends up as a single entry.
> 
> Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
> Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
