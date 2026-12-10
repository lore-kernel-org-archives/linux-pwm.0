Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892770;
	b=cuXlFO/BAyyI3ZYQihEjF4dXvmwGyKNx8y73/Crh6J4eVTcfE/8hmem8CaXEwAqof6a3
	 Ak5RnVhf2ZrvtmayQO2kWjRqBev1rqPAmShQzkFNw7usoxTpkt7buSdQlE0N1gYcjv4oe
	 zkIjZHxD8fEGRiiiKd2d5o0vyFBaYELTh027LDl7goFazXGNJFhJvEXRkYJ+gg6lXTRuV
	 CSOTRZFaZ+aICvbHX7MDleKGlcPnenNkC6Cg/rKRte/ft3iXmgM9u7VsrYnSRXYLZG3Ru
	 zsy/77cXoFiNBDOpj3uAyPsOSweiTCWBNGndF6n/Wk6xP+r44fz+k9z6is9kfp0iXPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=;
	b=qJNJifQr4ZuirQew/aAFRukkyHERLkh73XzCfjdldkT33FrE/OlWb2lAOip9ornePoMH
	 5FBGD6TO62epRAHi3L3UqOg7UF3hq9aaU/Jhv9Qkm+UIvvIxzm/d+sTvdvhZIjw70ui0t
	 fhLEIPwOPNSXlwhTiFjhgelOfrdOx9LCsP5I1fK7BIFBrstmYZ3B+VXuc0hlRehFjd+7y
	 sY61fafUfTHY1ySzGF5d9pWYQHEZSuXDbNcnKTG7N1xSuUwEoveBWRZoB1Praep9A0aIq
	 ax2UYNvgu4tzeYekr2fI0ridbpLSagyni/auYYVL7SmqcCYoyWeOqwIMqUwNKwiRnHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThyKWZ3j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eI6hLJbS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7181606A325
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 08:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7181606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThyKWZ3j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eI6hLJbS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4S1bk2398154
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 08:52:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=; b=ThyKWZ3jEqs1WTvn
	eRI4T+zq5qV13pYCFUjqi1HOkrirXZVYCHkta6QSRFmIRNv0KUzvSXuCFUwfrI7X
	a7JoPX6PpUjV2kPN/LyzRUvy8E7EkA4aYnzmhoeRbydbeN27N+uno8/LHM210mLp
	GIP0DNf6lgzrtrGMHPdKLp1lMnQB7SpdygGka/5AZx/+Qupf9CVKxem04YZQahmJ
	u84/fHIus1seWpB5HuYd3YAwnhDMvgq+Hu90xoHtHq+eDigaXi3FeHDUzndzmcl4
	e5WgVtWLuD/LXiNWCAY/UI7lxLDU6c3XNhnxUg4V5Ms5WYQenHO1cqh42FkInyjw
	W0Tasw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n8ve8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 08:52:48 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94964828890so42234785a.3
        for <linux-pwm@vger.kernel.org>; Thu, 10 Dec 2026 00:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796892768; x=1797497568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=;
        b=eI6hLJbSvJLInGdHsv8BD5iEgKKNFnezDkpZkp+sxJQ1ZydCuthzDYO4n8A3DsMBX/
         MK5X7HtsaX3XlB+CwcGkQlWbuax65SvKY1eZmJCDmthyTxaJBEM4BjVYRt879qqocpaM
         ltwfpW5qK8UXxNqAoj3zYUObNHDYmX9nxMiidwe7G4oM7J0Q1/tOqAGhhDMWLXZjdWKD
         fiy58odxd/C3Zp7s6EEA8DxPetvmNui3kspSPTnDxBQgB/eCx6VpDDkHkw7rcWn6OvwT
         YH5Mkg1K/9pCSBJ5CAGc002cBLK7jMysMfThi3/BUP5WC/bPkGGcqKdadbNAi514s2m2
         Fy1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892768; x=1797497568;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BqJRJVs1seoFl1afuEJB1e8PgRDaIUUBpZwuZEMmnXM=;
        b=yEGMNGvkdY6QoK9YWOAcoNka6LcQtBRJndYvzSxU+vHI1AfIhXEV6ERUWhOI9hCz/Q
         EeBLX7p76mJmjbAB1xgUMj9DNQnGYNFBt/lMppQ3LiwPRCSM70Kodb/hD0bmfzf36YBv
         Bn6DMRPYKwdD6Fzfc843b5n2m+WJuykNYflD8eRekLgMnTPnVJPeZmjELaGW7d0rK1EA
         l5XPukAxhJpcS81+od35+AmZvP4OqcgeQQCUuS05tVBd9JQZ8p/opamy5fJq4JvkIHPH
         FWik19mw+EoARF5dMyZzObPCcHQFATipxMk51JobMGRxR0dMqVxpq7Aqc8kebRxLDjYH
         KK+Q==
X-Forwarded-Encrypted: i=1; AL+hErHC9G9AAOK3aqnnRhpTWagxXBwsHYZBbYryc8HBqpVnJeWnb4XfpF5i2b8dLyb12yS3Zct0mqmo+oU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qbKMzS6HNdgXDDX4BN3xifVYDOYGrNF2yxYXHAveHoHhLrS/u
	pu3GxDO1c1LLi37OV5mz1hAvk7ZWir1H//8+JJFGbCe0dOKXt4uIlf6Htu25Lak+2plOiXrh+RX
	Tf6fIrY/vhdOhgEWWvY70ExbFpSLxPeEsa2L3iPUZZAhHDYaGq1uM1ETfsKqeNCM=
X-Gm-Gg: AZFdTZeCzXmc1Fe3cTYB6ZsKmP3OmDOqdaDs0AY5TEu4n9jYgfOx+V6grQ68J71EuDA
	oJwe+zUZJ7CWp3ffcvYthVWS9NDqqe+aO6UUGItK5mZOCtA9uM8X4W2aew48jlNm9h5KFxjB3Uh
	aE875a/yzW7/bxvtxkq1IX6f5SAuHhqOmVS6x2KXeekrgh8AxRsg6G2/9iORBJ0BtNDpO12cGef
	MAVdfewdCumBQacx16zgltlrEQOmDxfrJSMSaPafdsd8R3rTAx4Wvzz/IufAY30WghlhwgIQwts
	L63dWCmJWG+tbVt9q0zJXZRs3M4TWyi0+3UcnGGWcTW2JSFVM8a+iG7/VBzfO/OuQm2YGmI+yuF
	+MEUOcIxtLg3gugcFX6uIUX6/bAOA5AaMHnVPB5kzJpJ9P92hiozIX4/cDVEWm1PyCIrSrcg=
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr59199821cf.3.1796892767875;
        Thu, 10 Dec 2026 00:52:47 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr59199691cf.3.1796892767418;
        Thu, 10 Dec 2026 00:52:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55a8af8383sm78596766b.3.2026.12.10.00.52.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:52:46 -0800 (PST)
Message-ID: <0f6b71b6-1090-4cac-8884-461ac5e4756b@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:52:44 +0100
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
Subject: Re: [PATCH 2/2] pwm: ipq: Add support for IPQ9650
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
 <20261210-ipq9650_pwm-v1-2-0641124dc69b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-ipq9650_pwm-v1-2-0641124dc69b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX7PbIe1nOWIlK
 5dirLr9PB25TmGuPynCXMitj1EkSimcvW2RqY47UsYG9vueRFhp47FatIr/wFrQF8ZtmxnEea+5
 NdbhN4OiQbLn2/zUPk4zj1Pi+2y7JeGBQK287y6wVMLLxQJF0oE9easvWR3gDL6x0gQW0q8ukA7
 H1IKCNVFzcdzLO2LEWB2EspvB4YCiNxd7iaceKeD0SCrsxk0wk48BESkF5OGG3ccajSqhADSXMf
 vIXpgWXnynhKwPF4Ik6lpA/iP7njsAFt6XYYI2vPdYS0zsqGYzEdQSD4ZQSw7Xy9X7Yref5ixis
 L25dRffRpD1S29a0+CSYz0H86/n3HWyEBXmEZBn0jo/Bod8RuIaP/1Ruzcw6B1FhDkJlEGbB5Fw
 nE4cxR7ph6n/FUUY/EgiMDp4c5dIiRyYf6kmq1E49xYfGsZ56NGtU82SgouXM3ZxY0OTByzsZ9r
 sGdapgAEGydPOyZ2A8A==
X-Proofpoint-ORIG-GUID: OfosYa4HJHz-tUoMSroWsv6hWn_j-1HN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNSBTYWx0ZWRfX/KXRsG5QnYOT
 y0BBeGs7TdHb8F1kv9oeeDqjBo+Tw8rO2gw2A3rNFurqLX7ru1kvUdHskHwPu05UBt45ANE/wa/
 8TQkHNY+u11wBvHYs8TNqHpDLzHHWlQ=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a6860 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=OP-ERvgGeWBjVY_k52QA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: OfosYa4HJHz-tUoMSroWsv6hWn_j-1HN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1011 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100035

On 12/10/26 5:43 AM, Kathiravan Thirumoorthy wrote:
> IPQ9650 has six PWM channels instead of four. Introduce the device
> data and identify the number of channels based on that.
> 
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
