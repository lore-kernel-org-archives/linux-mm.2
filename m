Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C1C4606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lnMcuHfD
Received: by kanga.kvack.org (Postfix)
	id E00526B06DF; Fri, 18 Dec 2026 15:14:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB1D06B06E0; Fri, 18 Dec 2026 15:14:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2ACF6B06E1; Fri, 18 Dec 2026 15:14:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2E4FC6B06DF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:14:24 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 65D33809AF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:14:23 +0000 (UTC)
X-FDA: 85558206006.18.00B6316
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	by imf23.hostedemail.com (Postfix) with ESMTP id F33C0140015
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:14:18 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=lnMcuHfD;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf23.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=stuart.summers@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797624859;
	b=w8dtHU5XVNLqlSjWYTfKpOgIGbcuJJtYrPzz4ZQ1hVKjGSANRQiM70GqXXMogxFIj5pA7X
	xgMWVD26YgLzKcTXuzE2rt9IiL/+4yGpy5XEv4VT8YdhvrWpvMPByRu39Z7QFjITBn8PQc
	CQ5+v/qYTHen9OsAk17fKGsZZUfTKvM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624859;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2sfBupvpNwxD9zxZH7N6+sRh5uuAJrrac0rz6d7H/h0=;
	b=QWbeZs+oA4wl9w9WWqo5cjBKxTPZCGPfu6ERzqcpPesc5WRA+99nNbzpExQGlrcBJ0+IB5
	NhnZJDsl/hfy3QiXwD1LEzmIJ6huh2QUBf2UETO8MGJxQUg776ivuCA9m7NtJnKu5hm1mZ
	R0ytZ/eFz5/XlysGSpsn5KYniCPR414=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=lnMcuHfD;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf23.hostedemail.com: domain of stuart.summers@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=stuart.summers@intel.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797624859; x=1829160859;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=2sfBupvpNwxD9zxZH7N6+sRh5uuAJrrac0rz6d7H/h0=;
  b=lnMcuHfD6qr3Bex9Qsa6cf5l5zNe5GrY6yLAZKBdQ2pm3iWL58PSQe9f
   4y92hP1iKJDiKYiOu1ew2AxJBwLCPwOw/YNIB30CXwUNVs3E2SJGgc5mD
   xuaZEx5Mp4/ttRO9/hVWVHtz6vUuDnF1yHIa4qz3AIsG9KTEYsR5f8YnV
   /nUizD5HmbVxNIHkYRdkG37cGmeHoepgjtKm8XqGdK2htohZ6lsRxVb4h
   hQHTaRhhG14PptYTNPdrR0NUtnxjoG6tB1/TMPAVBK4uvWDkmV2zpCrLw
   rQ2BqmV+jvoMHUTg0VNxytdZFS4MMEX/Jnl+v2va6NthZNdHlswLsS7lJ
   g==;
X-CSE-ConnectionGUID: cl07NuMTRjCkBEh6WKgjDg==
X-CSE-MsgGUID: xFFhvBL2RUaA2470nKjaQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6773150"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6773150"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:13:35 -0800
X-CSE-ConnectionGUID: w1cXMYvfSruqAXP/a88HrQ==
X-CSE-MsgGUID: KTm8Gk/RQYCEFh0LOkJ4vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17996483"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:13:35 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 12:13:34 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 12:13:34 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.61) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 12:13:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pc4OgNHjwnBiTSeKpugtcVqQhb2VB9n01i5d2ANDaV3jaQYhgvZe0uRlMe7cdgim+68+qo2IM+brMT5loz1HdMucMGkkZJg7iinqIDbtqoGctNSljba3zhUmxEfUblmK5xOETGwF8ujlTM1IhFctuZrtmxwR+mCBUrkL1N1LQmkriKZh44amWCA4NhYdHxCgsiUsDXY4bSlWDZNfnEd9MkGeVi8qTaSwBoC0Dax6boCrPetUwbHMhOrkDxBrq+CK7ijQ87y/9cE3RkZQhHPNr+5vIKJ3bWfZnZHFn9vkNqvNRaJB635PTZlfwbi89znYnRd0udACWHkeaOBGTKTeeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2sfBupvpNwxD9zxZH7N6+sRh5uuAJrrac0rz6d7H/h0=;
 b=HoP9VygWVhsF2HAxpyumuX8X3L+WdzvEhRbbLuh6I0BzlaUPXOBDMaAF+D3FmFt1ITaaVSnQzbQp62HizDXAUx6ee/y6svo3Hy1FQxJ5vuXuvOT3YFHD0b81hQ5PHY2Zkexj4gLNW4GLZ/Ho84lO4iOrwor9uCfv9ovhoga53Tq14Q5BRYHxRny5dHwZHFa0Rqf8DsGzvASLd6PWtTKs1kRLWnyHD06xcE+q4mfPb3fdUvbgKGYw6MuPxVWA+W20T8mQKJ2U/xymvhxLXOqEywDOH92WfaQy7tFpQ2lcBHXIbGlgQP4YvriN+dYp9yiS/ESSc9fgCVRZ6sa5lJ5G0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by DS4PPFFF98E87FA.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 20:13:31 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 20:13:31 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "Simon.Richter@hogyros.de" <Simon.Richter@hogyros.de>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Yang,
 Fei" <fei.yang@intel.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "Roper, Matthew D"
	<matthew.d.roper@intel.com>, "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
	"Tauro, Riana" <riana.tauro@intel.com>, "Vijay, Anoop C"
	<anoop.c.vijay@intel.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "Brost, Matthew" <matthew.brost@intel.com>,
	"Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>,
	"linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Topic: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Thread-Index: AQHdjailFFarsGLNlESD9BGe72qxELdiit+AgACyTgA=
Date: Fri, 18 Dec 2026 20:13:31 +0000
Message-ID: <d20492f27896c6f8352cf3e0efa77caf649c4c6e.camel@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
	 <20261216215837.89235-8-stuart.summers@intel.com>
	 <5f9b0e20-7e36-4b85-971c-14fd7cc41bb1@hogyros.de>
In-Reply-To: <5f9b0e20-7e36-4b85-971c-14fd7cc41bb1@hogyros.de>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2 
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|DS4PPFFF98E87FA:EE_
x-ms-office365-filtering-correlation-id: 989f6aef-75f8-41f7-3ef8-08df5d4362df
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|261021121427099003|56012099006|5023799004|11063799006|4143699003;
x-microsoft-antispam-message-info: CdYMjVC8bZtfq3ZQ+5wFZy2LGO4BEiCM0MGdPHDWapnu6Gdt3uDbZivsh17NbI0dC7EA/0o7IRTzNa4tgUkWg2WMkDo8ePQXXaunGzqn1guaBNtpMwxgsdr89T76ioQ0pVPZgeudscmghjbbzt+JDCiiW7LCveyeI0G2IWMs5EllvWIgN4+HzxsthKAfiZGuBULD8StHSA5S1eGdm4jjAte7wK9B6ZgNsdnyUPM+yilfx3DHnnFQ0CliAwSep/hFcqon5Y+by9gNPeicOSKjuGL/7mgwkdvrspsl0SThUK0Q3vDmWvrFY8OiPXHc6Z6EteI6QwGZlxsxUdqZqvcXXeetZWgdmoyCXSMjnnt40SgB7sf60vOIBNOmtbvd9U8E/y0frUVFSzGfRW8GqyHSmOzqj/2DtSFtC1TZ5r56q0s6Jhdj61PpBNFRZZXW/MaWXMKfljzTIatC22LB3bL7UeZy3Vpw2HrvhIG5nFeTbh3Bm09+JyFANBI2uoiFCILnt6FjsZ9HdKzD9rycdx1tVXIX70t1AI79HQaZVaM30L4PlNAmXL39sDHkvF1DUXMRO6QUg9XGnncSKGI1FkjDODPOIOfu7HefWc9u9Olo/IBu8yP1teEBblxHClCbeiJAGaxxNcrExc/DGWIQIxm+Mdiu4JcVZcSEXrb+Obos8huxDsV9yHETBE+k2P0cRfO/UoD9iYR4i8CHjiPUvmULg5AQo1sx3mFhHRbiZtEwvV8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AT6PR11MB072844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021121427099003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ckRFZUhFZmFiL2QvWGhVNXlmelpXdW84WDNBdU42ZUVOeTd6THo4ZDRYNXU1?=
 =?utf-8?B?SjJtVWFQNnJJdis5Yi9memJWRi92N3RKK3N1RDdCQkRPNE1ReVJIUWtZbEFy?=
 =?utf-8?B?OXNFOGw3dkxSR1haZVZlTjRxUmgxc2VzNWlqemhCRlRmTjJiM3VSOFpvNkQ2?=
 =?utf-8?B?RHVMdUZvdXhMdnpxMUJjZlBodlpTNHlwOTlDenhGZlZjS1RaaHNscExRbVJ2?=
 =?utf-8?B?RmxqR3VMQmJJdFNrVHJLK3AwVHFXaGtua0pJNlg2cHVOdlhyelNlaU16c1Zq?=
 =?utf-8?B?MHN2amh4MXVlUmFnaGE5L1JHUnBLQWVPdXZRdENMMFY0Rk9kOFdsbkJSRGtM?=
 =?utf-8?B?Mm96b1lmamFINlg3MUFGd2hIQWtBMUFQWk1aZExpZElaK3JUTGpPMFFKbHN3?=
 =?utf-8?B?NjdFN3ZhR3hSNFEzalZsbjdDKy8yRDFzaFBaZ21vV1hLTnR5TnJvVlJiaDJu?=
 =?utf-8?B?ZmZhYSswVTFjaUg1Z2xoMjVhNHhIUkJhblVWWjZoUUloZXd0OEpyckhuYUtJ?=
 =?utf-8?B?MnpzQURJYStGcEpSOExmWExUL2ZCVXN5MjNNWmRTb1N4eVZRSDdOanpGL0ZD?=
 =?utf-8?B?aER1WEV6alZJZVZsclRFMHg2cGZFZFl2Y05QK255K3J6ODBDQ2Z2N3RrQlUy?=
 =?utf-8?B?L3ZsaTcxUjJIWGJsRzFWWkt2WERlT3E2RU5rRGpIUG5RUzJEVlZtYVFLRHdM?=
 =?utf-8?B?VU1WV0FWak9XTmlnRkdySHZLUGhCaXRKck5VWGhiSUlkcDJITjV6Z1NvcEVF?=
 =?utf-8?B?ZW5EY2hwTWoxVlNTN0xPbzdrUmh3bk9vQXpPaHIrOVliRllESytvWWxLK2hk?=
 =?utf-8?B?czNYSW4wMmhCbGRWN0Y5RnYrYVJxR3A4VVMxK3VCamhESVYvcWRBVEloaUJo?=
 =?utf-8?B?c25WZktUWmVjS0RLTmtNNVF2VnhaeUhxMnZPYkI3NFNvc3d1V0U3Y2VxZ2pI?=
 =?utf-8?B?WkREWXpuY213VzlZOVBxQ29PMlErVzNaSlRKWG8rTkZhZC9rSnIyT1ZuYWl0?=
 =?utf-8?B?RFpzNytmTnRXVGJJOTFJb090N3FRWnFxUUJHUDFSaFpFcnBOMytFd0g2bFVs?=
 =?utf-8?B?bVd0dFZucGwrUnkzK1BtbkZxN0Z5eEJmOGpXalVVZXZ0a21TOW5BbzhIT0c2?=
 =?utf-8?B?UUJ6WDlsTnlWSnlEZVdMVXpaRG54MkJzVERqWlZhdFovOVpwbjV6U2Q2QkVE?=
 =?utf-8?B?Z0R3QkY5ZXo5bjROa0dMcjJSbGRMZjZORUJlVDdESk1HQUM4N0pFTUNyN2Zv?=
 =?utf-8?B?QkZmdGU4REJOcktWbHJ4YWFHdjcyS0MyeWZjcTFiQjcwcmEwd3pVTVhMK28x?=
 =?utf-8?B?WWx6ejBuU3RuQXpZYm1IYkxURFdXaStoWDhmcGNDSXFKSU1EeXNZUGJKejIx?=
 =?utf-8?B?aWt5Nnl0a0Q2U2hQUS9hM0I0azlOWE05RkE2Unk0Z0w5ekllUkd4TGxVWjFq?=
 =?utf-8?B?dHJER24xSDB5TFk2QU9qa3NNcHlFelMrNS9TWm4wVENJbWdqaDJlekNNeDNp?=
 =?utf-8?B?VGh1MXczWDFoWjVSM1kyMjlKZnkzejd0aHpDelNIbG9sMVVjSGlzamI4aDgz?=
 =?utf-8?B?T21HVGRlK0FTL2JnWkdBK0ZqRVg0Y2xrd2R5cHluSCt3YU95ekl6Q1BOZUNx?=
 =?utf-8?B?cSt4YmpCY1pEUENmdG5IWitNV2E2citudFdIMnE4d1cwVDkyY3pvTHk2aVB4?=
 =?utf-8?B?M0tQUmUwT1NnV1JOQ1ZlZ2V1cjRmd1lOOWpnUkRwN2NIOEhXcWxmamdWbG40?=
 =?utf-8?B?M2FVQ3dVb3Q1RG8wKzNlNHBDeG5PeXU4dDR4OVFuK3R4N05ianlZaEVmbFNq?=
 =?utf-8?B?Um13RlRKZ3YrMDF2V1VhaGRnK0xWMUlhdDczNW1sMnZoNklNWXZHMmUxUXZF?=
 =?utf-8?B?VWtCSmZjL0VHQ0RLVTBkQ0dWdzluc3dOak9qVXIyNFp4MTVVMlBWeHhja0Nh?=
 =?utf-8?B?VW5pYWlJZXJYc3UxalJOQzgrYkw0VlVWVVh6aVh5NFdvYVJhdGFGdzNkRWJ3?=
 =?utf-8?B?Yk5qenUzbHQ3S3hKdG5XR2Iwd1ZBd3VjT2xOdmEwMXRCbXlQL09hYVFHNkZs?=
 =?utf-8?B?NGpoanJkZTdiZGhHVXV6VUpheThiNzd6citmRnRwTUdLNFNzeWN0ZEFwZFZU?=
 =?utf-8?B?OVQwMHM3c3BmYUJPNEJ4TEQ0bk9iQlQxZVQ5b0pJMElnSk1SazUvcFVBMUZz?=
 =?utf-8?B?Q0oyMmdqL1Q4QVZlejlURUpKRWwwYVBRNW54ZTZ3bHdLak5JQmFMR21yQzl2?=
 =?utf-8?B?SzZDdEtnSkNYdGNsbE1LWFF0cWhjdTc4cHRrVUFSQXpvRmE1bnNCZnQvbTVG?=
 =?utf-8?B?ZlFjRkZHWnJRWGxqZmZtazUxdnZzbVZ2YjdybUZYeUU0R2l4MlNYcEU2Tzho?=
 =?utf-8?Q?lArbicIW/+HtBsn4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C60EC66D7122C1458A444DCC120C7433@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: biaIqVG9wijv5fBGfPtcEtP6eAo6x7UqOXNMeVDMaX9HkmnxHavzopxk8ebjWSy8xpQZphd8MAvklDLZ48idPtdYKghX7hua+skiWBAdshMDxMJ3pDVMfFBrr/z0nuFkiBxrTIPIU1Eud+X/AgkCjBP+NdZbPEtDt5qoEzpxOi4fPXvX+G0VmXWgY8Px4zSDYy17WW0E6QI2VS6nnTXkIcKCFeuQqhvU5yXhWp33YYGJ5FwJOR+xFkvRN21YwJIclw0kH0UipnuWTz2dY1xSAY0rfoKu3rQg+mQdPl/cqwRTvs6z5RT8eetEaQCpUYzAVubTTX1B//hrHRfakFpSnw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 989f6aef-75f8-41f7-3ef8-08df5d4362df
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 20:13:31.2455
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Yu403nWdfWmyUXy/xHfwdlEyt+cBfHVo+dDu3rbIEt7UBT+jMfgJbpzQp33AAh1J4wpHxgq3b0bD5/oFC1WIhk7/DV4Mz0D2W5S7/dWKOpE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFFF98E87FA
X-OriginatorOrg: intel.com
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: F33C0140015
X-Stat-Signature: dhzht8x6ofz5ysgqs4eqsqrx4hjfsgp3
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797624858-785602
X-HE-Meta: U2FsdGVkX183K7fEUkRT0IGYvM//Q6wBRNICFN53wBRIIUeXPi076Q0hadhKq+Zo7Jvdnp6UgO/2DryWJkpliYoBowROjdaFskOGuwJJpVm+XmYX6XiR05FM4Er2FzZlUmp+ZarHVaFnK1KIfGoZJ/E1k7tjq++qJ6BmIxIH7fT/6ag5IaN8f/pKdb7cVPMJzXXiyKvWfvJC6uJC7g51so3tdmAYHO10cwvoNrJ8ObHa8bNlNHUvOrOLzmfNQ06CtfxDQUxL34eDDa0VdbwV7ORVauHQdur2U3OFf5du3J9l6rC6n1YAkYi8+rm5afmkesFjdYxH+cRohR/XLn5/UsC3kVewiFqY+W3Qqe72KPZ6ixefvWdCjfaxrLFAk2vBlCzP5jcPhH19mivJ7zBYUwFZIR/7LYbWDy+nP7m9FSnvx7867ZShvAmZEGvg005vEOWe6njKE3m04VasrXDAMJgiihlvPXp9OESZRJCF+Z/kvIPRWG31joDMV0H21q3R/dRUIWu8B3Kw1q8Zl7Clfe3wxwUqSFzMLdZ5T0BbNkkzt0C/UAWmYJGnryd+ZcPtf3OfWCNuKHFWcrlbMiNHW4y3Bksa1ZnZHnBz9UuaO6CmxuHgaDcHGsgsbMSGcw8Ob7PgtTBbbtz1VfXY9wEjlhk2jJgkBAWbvngDjGWwzhqah2xhKLl0KJd8cPu0wlgJQqy4o0XjiSZ/0CAKWELKRUtK4Nwlr6LhNwFxWdDJGBxoh+BLT6ih1l5lAZfsUHtE9yeg7l/X28yZGaAn3OfzhhuVAjDNM1Gu6e/mkiWKLLi0Js+S8opMSm/Wz7ppRJ+QgaednC2tfegB7qijJwkrv89GctFNdvB7iLtnH5w2+6efKmuPAOu4d3Fydo0wBmXnIny2plJGjFBeXAst+/k/DkDwPu4ZgFw7Lt7Xcs3hCu4k8nSADd7t0c86Zh3RXaXC6nibvHFO6Pu4oriwv7n
 pSoSmpZ8
 SLFKcvCPZWGSEZKUSB2THAmF1v5+91eKnL9wLGq6qXegR7qS46QfLdSZhhpOp3dG4vKZXb8L59KDQ5j860xkKJ0Q9DBFuw8oAPnBwlyX8JZNi+2gTyB2GaQ9hSwvHQi93FcEP1FVvFfPRwc7oaKmq3xf8dEQqXVZF9v76HAlJ1kZLrhJtxa9eSMFeGcSjNz2/Qw4e4+0OQa+uJGoPjNdtGn7fBKiLzkUmFoXLXwZUBbogbLly1aUkzAs8XFPOAXzaAzKMY22NSd5Hd/Yii0kvvFb1+JCrAAORmarhawiBEwvKp/1vXoGh+cMtXAf/XnKMtzR+7CnVkHW9Po8Q0/Qx/OSEnmM3pK6yTCL8T2xUcsQNaoUragP/iprCqI7EUsQFwiN/bIx+upNGfT7WlyyQZKg1w0iVq7ImrWfwF1HKoe7Q3LGctHbVBs1UDESrFSQfi9x0g+rFQ+rGACEPI/nmkkdHPc/1YH2R0xq9fRCg1WtbDaMXVWITxE0TJG7rOhAosU7dsp5YkJMXf6gjJucYYy+2a14yb+u0FKJowp7UiXzFh52sxsAYbHneP5z2LFLyffDdZaF5lMTH2JKcME8jtYI2okMlAc2A9VGqE0CkIdPO5w7rjArMv/h8kKep3H5RrTe50PERaKvYhv1Xgf+faR1YzMxJAMIXfDGf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTE4IGF0IDE4OjM1ICswOTAwLCBTaW1vbiBSaWNodGVyIHdyb3RlOg0K
PiANCj4gDQo+IE9uIDEyLzE3LzI2IDY6NTggQU0sIFN0dWFydCBTdW1tZXJzIHdyb3RlOg0KPiAN
Cj4gPiBQQ0lfUDJQRE1BX01BUF9CVVNfQUREUiBtYXBwaW5ncyB1c2UgdGhlIHByb3ZpZGVyJ3Mg
YnVzIGFkZHJlc3MNCj4gPiBkaXJlY3RseSwNCj4gPiB3aXRoIG5vIElPVkEgYWxsb2NhdGlvbiBv
ciBkbWFfY2FwYWJsZSgpIGNoZWNrLiBBIGNsaWVudCB3aXRoIGEgRE1BDQo+ID4gbWFzaw0KPiA+
IG5hcnJvd2VyIHRoYW4gdGhlIHByb3ZpZGVyJ3MgQkFSIGJ1cyBhZGRyZXNzIGlzIGhhbmRlZCBh
biBhZGRyZXNzDQo+ID4gaXQgY2Fubm90DQo+ID4gcmVhY2gsIGFuZCBzaWxlbnRseSB0cnVuY2F0
ZXMgaXQuDQo+IA0KPiBTbywgSSBoYXZlIGEgd2VpcmQgZXhhbXBsZSB0aGF0IGlzIGxhcmdlbHkg
aHlwb3RoZXRpY2FsIChhbmQNCj4gZGVmaW5pdGVseSANCj4gbm90IGEgYmxvY2tlcikgYmVjYXVz
ZSBJIGRvbid0IHJlYWxseSBoYXZlIGEgMzIgYml0IFAyUERNQSBjbGllbnQgaW4NCj4gdGhlIA0K
PiBzYW1lIGRvbWFpbiwgYnV0IG1heWJlIHN0aWxsIHdvcnRoIGxvb2tpbmcgYXQgaW4gdGhpcyBj
b250ZXh0Og0KPiANCj4gTXkgbWFjaGluZSBoYXMgYW4gYWRkcmVzcyB0cmFuc2xhdGlvbiBmb3Ig
Q1BVLT5QQ0llIGxpa2UNCj4gDQo+IMKgwqDCoMKgIC8NCj4gwqDCoMKgwqDCoMKgICNhZGRyZXNz
LWNlbGxzwqDCoMKgIDINCj4gwqDCoMKgwqDCoMKgICNzaXplLWNlbGxzwqDCoMKgwqDCoMKgIDIN
Cj4gwqDCoMKgwqAgL3BjaWV4QDYyMGMzYzAwMDAwMDAvDQo+IMKgwqDCoMKgwqDCoCAjYWRkcmVz
cy1jZWxsc8KgwqDCoCAzDQo+IMKgwqDCoMKgwqDCoCAjc2l6ZS1jZWxsc8KgwqDCoMKgwqDCoCAy
DQo+IMKgwqDCoMKgwqDCoCByYW5nZXPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIDAyMDAwMDAwIDAw
MDAwMDAwIDgwMDAwMDAwDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCAwMDA2MjBjMCAwMDAwMDAwMA0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgMDAwMDAwMDAgN2ZmZjAwMDANCj4gwqDCoMKgwqAgL3Bj
aWV4QDYyMGMzYzAwMDAwMDAvcGNpQDAvDQo+IMKgwqDCoMKgwqDCoCAjYWRkcmVzcy1jZWxsc8Kg
wqDCoCAzDQo+IMKgwqDCoMKgwqDCoCAjc2l6ZS1jZWxsc8KgwqDCoMKgwqDCoCAyDQo+IMKgwqDC
oMKgwqDCoCByYW5nZXPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIDAyMDAwMDAwIDAwMDAwMDAwIDAw
MDAwMDAwDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oCAwMjAwMDAwMCAwMDAwMDAwMCAwMDAwMDAwMA0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZjAwMDAwMDAgMDAwMDAwMDANCj4gwqDCoMKgwqAgLi4u
DQo+IMKgwqDCoMKgIC9wY2lleEA2MjBjM2MwMDAwMDAwL3BjaUAwL3BjaUAwL3BjaUAxL3ZnYUAw
Lw0KPiDCoMKgwqDCoMKgwqAgcmVnwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAwMDAzMDAw
MCAwMDAwMDAwMCAwMDAwMDAwMA0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqAgMDAwMDAwMDAgMDAwMDAwMDANCj4gDQo+IFRoZSAicmFuZ2VzIiBwcm9w
ZXJ0eSBpcyBhIGxpc3Qgb2YgKGNoaWxkLWFkZHIgcGFyZW50LWFkZHIgc2l6ZSkNCj4gdHVwbGVz
LCANCj4gYW5kIFBDSSB1c2VzIGFuIGV4dHJhIDMyIGJpdHMgdG8gZW5jb2RlIHRoZSBCQVIgdHlw
ZSBhbmQgZGV2aWNlDQo+IGFkZHJlc3MsIA0KPiB0aGF0IHNob3VsZCBleHBsYWluIHRoZSBmb3Jt
YXQuDQo+IA0KPiBTbyBpZiBJIGludGVycHJldCB0aGlzIGNvcnJlY3RseSwgdGhhdCBQQ0llIHJv
b3QgY29tcGxleCBkZWNvZGVzIHRoZSANCj4gcmFuZ2UgZnJvbSAweDYyMGMwMDAwMDAwMDAgdG8g
MHg2MjBjMDdmZmYwMDAwLCBhbmQgZ2VuZXJhdGVzIDMyLWJpdCANCj4gKDNEVykgYWRkcmVzc2Vz
IG9uIHRoZSBQQ0kgc2lkZSwgZnJvbSAweDgwMDAwMDAwIHRvIDB4ZmZmZjAwMDAuIFRoZSANCj4g
InBjaUAwIiBkZXZpY2UgYmVsb3cgdGhhdCB0aGVuIHByb3ZpZGVzIGEgMTUgRXhhYnl0ZSBpZGVu
dGl0eQ0KPiBtYXBwaW5nLCANCj4gYW5kIHNvIGRvIHRoZSBvdGhlciBQQ0kgYnJpZGdlcyBiZWxv
dywgd2hpY2ggSSd2ZSBvbWl0dGVkLg0KPiANCj4gVGhlICJyZWciIHByb3BlcnR5IG9uIHRoZSBh
Y3R1YWwgZGV2aWNlIGFwcGVhcnMgdG8gYmUgc29tZXdoYXQNCj4gZ2FyYmFnZSwgDQo+IGl0IGhh
cyB0aGUgY29ycmVjdCBidXMgbnVtYmVyICgzKSwgYnV0IG5vIGFkZHJlc3Mgb3Igc2l6ZS4NCj4g
UHJlc3VtYWJseSwgDQo+IHRoZSBmaXJtd2FyZSBsZWF2ZXMgaXQgdW5pbml0aWFsaXplZCwgYW5k
IGFmdGVyIExpbnV4IHRha2VzIG92ZXIsIHRoZQ0KPiBkZXZpY2UgdHJlZSBpcyBub3QgdXBkYXRl
ZC4NCj4gDQo+IEJBUjAgb24gdGhlIFZHQSBjYXJkIGlzIDA0IDAwIDAwIDgwIDAwIDAwIDAwIDAw
ICgweDgwMDAwMDA0KSwgc28gYSANCj4gbm9uLXByZWZldGNoYWJsZSA2NC1iaXQgQkFSIGF0IDB4
ODAwMDAwMDAuIE15IGV4cGVjdGF0aW9uIHdvdWxkIGJlDQo+IHRoYXQgDQo+IGEgY2FyZCB0aGF0
IHN1cHBvcnRzIDMyLWJpdCBhZGRyZXNzaW5nIG9ubHkgd291bGQgYmUgYWJsZSB0byBhZGRyZXNz
IA0KPiB0aGlzIEJBUiwgcHJvdmlkZWQgaXQgaXMgaW5zaWRlIHRoZSBzYW1lIFBDSSBkb21haW4u
DQo+IA0KPiBCQVIyIG9uIHRoZSBWR0EgY2FyZCBpcyAwYyAwMCAwMCAwMCAwNCAyMCAwNiAwMCAo
MHg2MjAwNDAwMDAwMDAwYyksIA0KPiB3aGljaCBpcyBhIENQVSBwaHlzaWNhbCBhZGRyZXNzLCBz
byBhcHBhcmVudGx5IHRoZXJlIGlzIGFsc28gYW4NCj4gaWRlbnRpdHkgDQo+IG1hcHBpbmcgaW5z
aWRlIHRoZSByb290IGNvbXBsZXggdGhhdCBpcyBjcmVhdGVkIGFmdGVyIExpbnV4IGJvb3RzLg0K
PiANCj4gbHNwY2kgc2hvd3MgdGhlIGV4cGVjdGVkIENQVSB2aXNpYmxlIGFkZHJlc3NlczoNCj4g
wqDCoMKgwqDCoMKgwqDCoCBNZW1vcnkgYXQgNjIwYzAwMDAwMDAwMCAoNjQtYml0LCBub24tcHJl
ZmV0Y2hhYmxlKQ0KPiBbc2l6ZT0xNk1dDQo+IMKgwqDCoMKgwqDCoMKgwqAgTWVtb3J5IGF0IDYy
MDA0MDAwMDAwMDAgKDY0LWJpdCwgcHJlZmV0Y2hhYmxlKSBbc2l6ZT0xNkddDQo+IA0KPiA+IC3C
oMKgwqDCoMKgwqDCoHJldHVybiBwYWRkciArIHByb3ZpZGVyLT5idXNfb2Zmc2V0Ow0KPiA+ICvC
oMKgwqDCoMKgwqDCoGRtYV9hZGRyX3QgYWRkciA9IHBhZGRyICsgcHJvdmlkZXItPmJ1c19vZmZz
ZXQ7DQo+ID4gKw0KPiA+ICvCoMKgwqDCoMKgwqDCoGlmIChhZGRyICsgc2l6ZSAtIDEgPiBtaW5f
bm90X3plcm8oZG1hX2dldF9tYXNrKGRldiksDQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgZGV2LT5idXNfZG1hX2xpbWl0KSkNCj4gPiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgcmV0dXJuIERNQV9NQVBQSU5HX0VSUk9SOw0KPiBTbyBpbiBteSBjYXNlLCAicGFkZHIgKyBw
cm92aWRlci0+YnVzX29mZnNldCIgd291bGQgbmVlZCB0byBldmFsdWF0ZQ0KPiB0byANCj4gMHg4
MDAwMDAwMCBmb3IgQkFSMCwgYW5kIDYyMDA0MDAwMDAwMDAgZm9yIEJBUjIgZm9yIHRoaXMgdGVz
dCB0byB3b3JrDQo+IGNvcnJlY3RseSwgYW5kIGFjY2VwdCBCQVIwIGFuZCByZWplY3QgQkFSMi4N
Cj4gDQo+IFByZXN1bWFibHksIHBhZGRyIGlzIGEgQ1BVLXNpZGUgRE1BIGFkZHJlc3MsIHdoaWNo
IHdvdWxkIGJlIA0KPiA2MjBjMDAwMDAwMDAwIGZvciBCQVIwLCBzbyBwcm92aWRlci0+YnVzX29m
ZnNldCB3b3VsZCBoYXZlIHRvIGJlIA0KPiAweGZmZjlkZjQwMDAwMDAwMDAuIFRoaXMgYWNjaWRl
bnRhbGx5IHdvcmtzIGZvciBCQVIyLCBiZWNhdXNlIHRoZQ0KDQpTbyBsb29raW5nIGF0IHBjaW1f
cDJwZG1hX2luaXQoKSwgaXQgbG9va3MgbGlrZSB3ZSdyZSBzZXR0aW5nIHRoZSBidXMNCm9mZnNl
dCBwZXIgQkFSIGFjdHVhbGx5Og0KDQogICAgICAgIGZvciAoaSA9IDA7IGkgPCBQQ0lfU1REX05V
TV9CQVJTOyBpKyspIHsNCiAgICAgICAgICAgICAgICBpZiAoIShwY2lfcmVzb3VyY2VfZmxhZ3Mo
cGRldiwgaSkgJiBJT1JFU09VUkNFX01FTSkpDQogICAgICAgICAgICAgICAgICAgICAgICBjb250
aW51ZTsNCg0KICAgICAgICAgICAgICAgIHAycC0+bWVtW2ldLm93bmVyID0gJnBkZXYtPmRldjsN
CiAgICAgICAgICAgICAgICBwMnAtPm1lbVtpXS5idXNfb2Zmc2V0ID0NCiAgICAgICAgICAgICAg
ICAgICAgICAgIHBjaV9idXNfYWRkcmVzcyhwZGV2LCBpKSAtDQpwY2lfcmVzb3VyY2Vfc3RhcnQo
cGRldiwgaSk7DQogICAgICAgIH0NCg0KU28gaW4geW91ciBjYXNlIGl0IHNob3VsZCBiZSBhIHJh
dyA2MjAwNDAwMDAwMDAwIHJhdGhlciB0aGFuIGFwcGx5aW5nDQp0aGUgb2Zmc2V0IGZyb20gQkFS
MCBhbmQgZmFpbGluZyB0aGUgY2hlY2sgZGlyZWN0bHkuDQoNClRoYW5rcywNClN0dWFydA0KDQo+
IHJlc3VsdCANCj4gaXMgMHhmZmZmZmY0NDAwMDAwMDAwLCB3aGljaCBkb2VzIG5vdCBmaXQgaW50
byAzMiBiaXRzLCBidXQgaXQgc3RpbGwgDQo+IGdpdmVzIG1lIGFuIHVuZWFzeSBmZWVsaW5nLg0K
PiANCj4gQW0gSSByZWFkaW5nIGFueSBvZiB0aGlzIHdyb25nLCBvciBpcyB0aGVyZSBhIGhvcnJp
YmxlIGRlZXANCj4gcmFiYml0aG9sZSBoZXJlPw0KPiANCj4gwqDCoMKgIFNpbW9uDQoNCg==

