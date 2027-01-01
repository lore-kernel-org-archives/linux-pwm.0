Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798795595;
	b=k095Fzo+RPBS/wJgOGLQUkn347/8XNbv35nAY5lqpgH6/+EhDg1eVxLZIIqifqyodKDg
	 LiYvKcXw3dFUVL3dyVsZVKy5j/xaMJr0gDAKFoCKQhfBQWwfnkBCo+QXRzm2Khj7zkMOJ
	 V2VkUbPT+Ll2wKz7BhsHU9taML7zOZnJcgQryoBxAQos6p27XD2+VzmAYA3xW3kptfPad
	 B3FoQHIUsmxdy2G3930ZB520+GVplkuZ9J4adLM/mT60v5VgHSQMtRdSMOI6bxnk91veJ
	 dkx2AjYyTZx8m4dsiWyrDPprALUdP+yl3TcrcVK/kFSsSLMkfEs199zMpITZntCzemw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795595;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=f9Kom5TjeYUgo6Zq2p6oEXCv4+3pusvuYrwRr5KN/iQ=;
	b=eAIBnuiUEf7D6b+lRR+LpvDcXdt0CmBCxpJxwounVVStPEMIM0/UsdAkece6vSLdya4r
	 o7LC4yOG87bE4xX+0nIuHVZjELNljkwYKqeoYjLtLUkRHbmrEB0hiUco5+r7Ybef8cBvq
	 r5LyTo5aZdiDdtSdijbb1CWFUmzsvNcVa8M0I34RQ0A0VnEI3f31SmAKyMqXJ5AJEhX60
	 FQE9iZKvAPEHgnQIjs5jq0YVaRa81ND6UwNfMA/WMdm3RxqLlGpwoH45+D/yTgVbXGpmZ
	 qW4ojtHQ2GZ91YpTtPoXMJ+MfT4GgJORi4ml4Z7BfQxqJzRAzO70b6BT11eKUJ7pXsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vt.edu;
	spf=pass smtp.mailfrom=vt.edu;
	dkim=pass header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b="D0j/TchB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.130
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020130.outbound.protection.outlook.com [40.93.198.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4B4606A31F;
	Fri,  1 Jan 2027 09:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vt.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vt.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=VirginiaTech.onmicrosoft.com header.i=@VirginiaTech.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-VirginiaTech-onmicrosoft-com header.b=D0j/TchB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IY1NIXu1jFL6ny6yMA4zG9uGdNypvVHyZZpsya70qC5eW8qrgTfa+4xFyUZLPC4+z5uia8+KnvWgVKqDiwMXW7Xib4Ng9+Yiv+viL6GIwmyh1ORABY2ymJxR6o6H/l7n/jWN/if4tpDg5LOR/hUuHy1Guh0HcyhIsdHpQQcAYXSLXKA7nN/vJ6tIDiZkvi+F0T0L5FgyoXvwS+DSlyUOIrJiUpm3qopcABeBqbVNB07HRzTORnMZ1TAWUkckRP3rJ8UrvKlMA9ZpijkXspH3rV/VtigT2Ftyl5nsInh13+GkVxLApLp7Q9sMZBR3FJL5Yj+GT6QyAT4L4VC5EnTacg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=f9Kom5TjeYUgo6Zq2p6oEXCv4+3pusvuYrwRr5KN/iQ=;
 b=IhG4/aHx8W0HrMwT/IPGpm0Ne4eR82vBw+YuSV5EAvNgj6ZjG4Kn/jdjSSBZYhPa8tMfiS5DW/dNqLZ+gN5oQjFfNScjq589aq0jXNQnltQt8bD3CuRCD9+VrckuwoAkIw/wCkDvVpdvy8Tsw1OljnxMDnse/9glQwx3A7Cf7qsQOwYzjSpmIpN0VbGz0+NHstmSVFALyX+LW826Nrxj035Jx8XPOgxPPHycSDIgCAEEbLyrRYIxKMk0HNa2hkGuU228SlQlQ7dFaffLKEeyUROgpjjnQU3SZi45hDDzPD0oQKI/WpfQLmWQ+C458/hLgnB+rpa77GI9vjKqJ3x8nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vt.edu; dmarc=pass action=none header.from=vt.edu; dkim=pass
 header.d=vt.edu; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=VirginiaTech.onmicrosoft.com; s=selector1-VirginiaTech-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f9Kom5TjeYUgo6Zq2p6oEXCv4+3pusvuYrwRr5KN/iQ=;
 b=D0j/TchBtQ56VtQtBbrLANVsq/V1I62qpVEOXzcKMFXZG8IwiX1vMAW3RI5tNM+TySCDyGWNZIWhnC4DeokXPYQ0MhLSGlIS226Q3Ln7SH+Wucpx1YMfVP6eoWwIFDpYqRMD3e7Swx17SXFZESGpJ+sQB4bKEzjIcs4QtJEDUzo=
Received: from CO1PR05MB8380.namprd05.prod.outlook.com (2603:10b6:303:e3::20)
 by DS6PR05MB745892.namprd05.prod.outlook.com (2603:10b6:8:4b5::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Fri, 1 Jan 2027
 09:26:29 +0000
Received: from CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01]) by CO1PR05MB8380.namprd05.prod.outlook.com
 ([fe80::1792:e864:af63:e01%7]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 09:26:26 +0000
From: "Jeon, Juha" <jjuha@vt.edu>
To: "georgeandrout13@gmail.com" <georgeandrout13@gmail.com>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"rafael@kernel.org" <rafael@kernel.org>, "dakr@kernel.org" <dakr@kernel.org>,
	"johan@kernel.org" <johan@kernel.org>, "ojeda@kernel.org" <ojeda@kernel.org>,
	"dave.jiang@intel.com" <dave.jiang@intel.com>, "jgg@ziepe.ca" <jgg@ziepe.ca>,
	"saeedm@nvidia.com" <saeedm@nvidia.com>, "zhiw@nvidia.com" <zhiw@nvidia.com>,
	"m.wilczynski@samsung.com" <m.wilczynski@samsung.com>
CC: "david.m.ertman@intel.com" <david.m.ertman@intel.com>,
	"ira.weiny@kernel.org" <ira.weiny@kernel.org>, "leon@kernel.org"
	<leon@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo
	<gary@garyguo.net>, =?iso-8859-1?Q?Bj=F6rn_Roy_Baron?=
	<bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas
 Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor
 Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
	<acourbot@nvidia.com>, =?iso-8859-1?Q?Onur_=D6zkan?= <work@onurozkan.dev>,
	"jic23@kernel.org" <jic23@kernel.org>, "driver-core@lists.linux.dev"
	<driver-core@lists.linux.dev>, "rust-for-linux@vger.kernel.org"
	<rust-for-linux@vger.kernel.org>, "linux-pwm@vger.kernel.org"
	<linux-pwm@vger.kernel.org>
Subject: Re: [PATCH] rust: device: fix parent device lifetime assumption
Thread-Topic: [PATCH] rust: device: fix parent device lifetime assumption
Thread-Index: AQHdmdHGlEql7phyFkO5kHwabGvJsw==
Date: Fri, 1 Jan 2027 09:26:26 +0000
Message-ID:
 <CO1PR05MB8380EB1A28EF15021B3D530ADE2EA@CO1PR05MB8380.namprd05.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vt.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR05MB8380:EE_|DS6PR05MB745892:EE_
x-ms-office365-filtering-correlation-id: 171296b7-1126-403a-a754-08df67e94f21
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|786006|376014|261223233116899003|18002099003|38070700021|10067099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|921020|11063799006|56012099006;
x-microsoft-antispam-message-info:
 RFg1rZIqq+0IYgTJE88HL13Ls0WIBMdbPwMZaCFR4vtn/5jihBHRpF+YqCEL4Qlpx83MXFYEUsadGBajRFb91VW40pPcP0Ivub5db8u9q6NsNoW6qIL8I9hmbTLZJfbrS3NK++4m9tTbHVYd9YSZyckWuaFFaQB43T4MBXWD2k6fXlqRJNRROU+ov8FOH2Ti05xh0GqzG5vP9/TELU96H56tKeIn08kEeaC/aiKvGlkklzxoVQMzQwQWAdHdKB1bSsgtViWWDH/H43IQlBUw4Y641MIeB84KRyem4eLSrGmVeB5q47KHz8SYaCLNXlC0J2o21Oo1O46GdCBcYYQ/7+h0uyOgmQGrNgwamYpOQZ8jYhWzD7xEHCqZt2zRvBolkxeLkjgdXIUdb3BblkX2dCFjfqkX9YbAGpofqQGzfSP4lwTxh/iqoWnmRygs/GyeR70y6lh/yKkrijNM1FYO548foXDerp5Hjg+1KVRPAEdZzq6hydZsbZZtd++EQGCMkfYSXYpDVT9FCQepFfygpk/v4PqSyqJ93H/DoMhOfHGfX443TYHGuYqJBuoPApxnM/igeIKpnNTFRuJnBUYgpqBwmmSxV5EjKMO28TcaD1rdmYs+Yg5MCoH3bNrQOE8p20/pU1VItLAzQCSd9+1bjVt0CrlPMDbVbAjSJMELEE1d25hhwl6JuoVj7wQOhuojm0AlSffszvYKzpCKYmz+UZVSvNPIYx1VD2Btq1sjXlBUoVlMq2IG8gfCHgXZdFuH
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR05MB8380.namprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(786006)(376014)(261223233116899003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(921020)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?V6cuuGu292lGaxv3ZPRWZBfb+g4HQDmBr24P5YmwVPELqHiosq6NWclkGj?=
 =?iso-8859-1?Q?cDCTzLdIAb8omzH9+Nlgbbayht1KQeotxcT2CJVM4oQDDBw/Yi8cjFz0i4?=
 =?iso-8859-1?Q?Y25wnFjEbaSBqEetvulO5Z669sEWbiKnNAYgUFhN8vIWLY7p5surJqLIhv?=
 =?iso-8859-1?Q?ayyqEQQsRFTXpUYwuMFbaoRBT4AQKn+cNmtyZtGyYT7YG7NwYBqj8v6Iwh?=
 =?iso-8859-1?Q?vQRgiXRkP2WlvwDZkHBOAoPQHDSxr8Qq6Tlk2G603Tba2QPeDDIHQ9uFmO?=
 =?iso-8859-1?Q?Lh1nILmY+Xzz29a1zDL1xDLSlBBEJO4DikmufG5GO8HxBzSmqn+SYI4G4t?=
 =?iso-8859-1?Q?cUAP/P+BqexmaRXN1uwdRFBSmy9yBMtWZmR1RJg9wIO7IE/dPREhnEax8N?=
 =?iso-8859-1?Q?i7ZOXkEgzo7om6FM2Kei5E2HeVaA6mFnQ8CIppYveOOYTremN9dogxKklO?=
 =?iso-8859-1?Q?HUnePNLNdsj1UDlo6y0lyB5t18vNvjsqHwgD11x1TCDVZg1+OOmkDAR6n7?=
 =?iso-8859-1?Q?NS5iAVRG16umMSMt7somnq5gQkP3QwweBLoyOa5Pk2UiTS5GD52d7yDGc0?=
 =?iso-8859-1?Q?D7gkfTS9nDcKzca9vm6G8hNZ+e2yiXd9qeE7wEp1ykXiweQa6jN4r3Y2zk?=
 =?iso-8859-1?Q?N248MqAz4GmDuv2t8aVbe200gQVYAiQVV/iruaqkGQ8MgXJNRF3YTgR9Is?=
 =?iso-8859-1?Q?/23zl1/O5YSJKj0QdEWpBDho03T98Uu2gi998FkXrKAhTygLaXJpbsKrKc?=
 =?iso-8859-1?Q?VlmC+Y2U054B6mEMITkRfDw8yae/A/US5dEwZx3UBHgil5dozYWqssZ3wp?=
 =?iso-8859-1?Q?G1oMyyK/K0Cvx4a0p0tVpmqfJUvhpCCMzduARaviPSttpuYcC9h9DFC36T?=
 =?iso-8859-1?Q?ZR8McNI16fw0J+OS2C1ta7XErYbal4wQA8vCbhzBfjopqAbAEhoiWrDOUj?=
 =?iso-8859-1?Q?M55kDd0HZSSL7LBukn7m4rXTja83kMvBut+eXJ4WWGJJTMPB57FoqzvBwt?=
 =?iso-8859-1?Q?jc1yrkCJ8UEjRrj+E1X5GdhSSkj8lurN2l231vfKTVeynehiWU88hv/fZ7?=
 =?iso-8859-1?Q?0nSeKbiJAITJl0myZctYStER4qLxfoPYaYJ1AedLG1rAtEfGnZSiBYAGgS?=
 =?iso-8859-1?Q?ShJcaXk8rhsVIJHZPxGidksz549ZhVU25LMgbhdqMgz6gRYgCpBcrG9QvR?=
 =?iso-8859-1?Q?3FYjy4BdMT/cWShrbsJ1/2DgZKZKSR0VRapznbyazPg6rQlF6ov/BKfrvc?=
 =?iso-8859-1?Q?Nu95Wp8e/uHetAcPTB3bSeqrctOV00zQiSACSF1ITN+Ku9ltHdQT5Y7MxM?=
 =?iso-8859-1?Q?csd027Pv2xbREksRs50I34WdPQ8SaEyXeC8e4hkYbR0RMHSejwDswcyVFL?=
 =?iso-8859-1?Q?5tPZTQX8QY7S1d58peeOhEYecpg3BUUaBq32PSmKXRAaG4cv5KFTyS0X7U?=
 =?iso-8859-1?Q?8wnea5be0oKa2qaPMIfWFOWDuYhU56a/iEJjcDg/rILoOzt3lytJ6gnCJc?=
 =?iso-8859-1?Q?PCRok6E9qGUnF+j91sEz+8ZO6qThwQUTiwRCEcomYE8WNAe+82INtGc391?=
 =?iso-8859-1?Q?O9ccD/iReJJLihFUsTscZVJSz1+c8aaEtGzcVpn5P24vVY6TEO6PqIXUo1?=
 =?iso-8859-1?Q?wQxRVOlXlRTAOAc3Vd2jwO1ySqej/g5YcYSit1lYFLFRM2auWsCZoSVxyr?=
 =?iso-8859-1?Q?4WAELwKAnCOYrxqlXl7eajDuJZTUDI5oV8GYpr5IbdiGfqESAjQ4Bpn2TO?=
 =?iso-8859-1?Q?9z42mZonYqiYtg5xBPVf/ZER8=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pwm@vger.kernel.org
List-Id: <linux-pwm.vger.kernel.org>
List-Post: <mailto:linux-pwm@vger.kernel.org>
List-Help: <mailto:linux-pwm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pwm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pwm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pwm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: vt.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR05MB8380.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 171296b7-1126-403a-a754-08df67e94f21
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 09:26:26.2251
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 60956884-10ad-40fa-863d-4f32c1e3a37a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: InhePyYkQQOfvh9ODwFZQu+KUPXBQe1xAffYHviNyJsldMf5Ju/w7TuUyLB5xCq9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR05MB745892

Hi Georgios,=0A=
=0A=
I hit the same bug independently and ran my tests with your patch as=0A=
posted, on mainline a79543c10b20 from Dec 24 (x86_64 QEMU, KASAN). A=0A=
module with no unsafe code keeps an ARef<auxiliary::Device>, unregisters=0A=
the device and its parent, and then calls parent().fwnode().=0A=
=0A=
Boots with a KASAN report, 2,000 iterations per boot, 20 for PCI=0A=
=0A=
                                       without    with the patch=0A=
  faux device as the parent            5 of 5     does not compile=0A=
    control, reads the parent earlier  0 of 5     does not compile=0A=
  PCI device, removed through sysfs    5 of 5     does not compile=0A=
    control, holds the parent          0 of 5     does not compile=0A=
  parent() only in probe               0 of 5     0 of 5=0A=
=0A=
With the patch, the first four stop with E0599, because parent() is only=0A=
there for Device<Bound> now. So, the tests cannot make that call in safe=0A=
code anymore. The fwctl and pwm changes were only built.=0A=
=0A=
The report without the patch is this.=0A=
=0A=
  BUG: KASAN: slab-use-after-free in __dev_fwnode+0x2e/0x40=0A=
  Read of size 8=0A=
  Freed by task 87:=0A=
   kfree=0A=
   device_release=0A=
   kobject_put=0A=
=0A=
I suggest a Cc stable, because v7.3 has the bug too (5 of 5 boots, the=0A=
control 0 of 5). That is up to you and the maintainers.=0A=
=0A=
Tested-by: Juha Jeon <jjuha@vt.edu>=0A=
=0A=
I can send the test modules to the maintainers off the list.=0A=
=0A=
Claude Opus 5.6 was used to help find the suspected bug and to write=0A=
this message. A KASAN run confirmed the bug.=0A=
=0A=
Thanks,=0A=
Juha=
