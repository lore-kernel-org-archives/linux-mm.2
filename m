Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8122F606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 06:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X6ilnDwU
Received: by kanga.kvack.org (Postfix)
	id 2F5DD6B05B0; Tue, 22 Dec 2026 01:15:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 280036B05B1; Tue, 22 Dec 2026 01:15:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F9976B05B2; Tue, 22 Dec 2026 01:15:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CEDBE6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 01:15:28 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3E26F1A1570
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:15:28 +0000 (UTC)
X-FDA: 85570607136.19.50FE93A
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	by imf30.hostedemail.com (Postfix) with ESMTP id ADED680011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:15:23 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=X6ilnDwU;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf30.hostedemail.com: domain of elena.reshetova@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=elena.reshetova@intel.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797920124;
	b=g7U8o2J62av9a8nlgHeoh1E5Qr/VZSxTJyvT2aWSLX2y1YRlASOELtfyqtwdrGSkuKN9Eb
	d+iFLDx5Djjd8sF8wj0eg0qU+hFELjInwidd+SaaymdK0ZDMqcFZNhj1p0NLKYmzw1OhYC
	Q9QAFTaMeC3RDCqtGdwzzVEmaM86woo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797920124;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LG2hFPT86a8xNKi953jk3Fpdk5AsUCoe5nbRaOhhQ8E=;
	b=XqBDU88EqEeckzaGsdIY8URjsgqYW9qZEPXUb9jAXT+OBuocMvrXJCaIiTAISrXqlOGxS3
	SHTZlPCFeCCgcrRfNYp2n8odpR/pubV0h+imkzAVopKYgmKJaoKRD2ujeUYb2WBH5kY8el
	ccABhSBbhiHCS8PT87M4iMqtTjAaE98=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=X6ilnDwU;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf30.hostedemail.com: domain of elena.reshetova@intel.com designates 192.198.163.9 as permitted sender) smtp.mailfrom=elena.reshetova@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797920124; x=1829456124;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=LG2hFPT86a8xNKi953jk3Fpdk5AsUCoe5nbRaOhhQ8E=;
  b=X6ilnDwUSG/X6NPx39pe2bM9CE68PNInQV1KkIO6PO18fJZAVc149PxG
   ZOX03ucyShp38jqY5lbaG/WI1KBqpVbdPsdOGPeXJz3t2j4zz6MenOn5B
   7DqNfRvQCi6BB8ZOMZgTSjC3YjF36YwOibxfj22X3BvNm2XIz4Po8n5NC
   6axygLdjwHhYTRkW9V1RwDUh68QmaIl7qGohS0FGQ44LT4+Ql5LNDm19q
   3H8ykCxsKF5ErD7M/RvWhBVPi4J3rcMYc4F7d9pReBJiWpV4/WELFMxCV
   Jk3MJL6FyMdP8Bil3lnd8wOmeLzkznKl9YE7o8xI+d31SlAHElXDSbtSk
   Q==;
X-CSE-ConnectionGUID: LpZCaR75Tsqajcu/4EzcJQ==
X-CSE-MsgGUID: wNTMc6IlR0+A7PmM7k3S7A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6882895"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6882895"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:15:19 -0800
X-CSE-ConnectionGUID: FjCXMlzgRmmW0DQew7u2BA==
X-CSE-MsgGUID: 8/BUgCluT7u8ENU5gIEhJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19003916"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 22:15:15 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:15:15 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:15:15 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.26)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:15:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RhhaJVT5T2B7090y83pFaQ3b6QEPCQcpVqVYc/p3pdB4OyV+I90MjtqiVGCPQmrMA1k6Yd9F98WZR+R3X90+WrhGwPb4Mlo2gb4dlTN0hnXWee5kXuuVAYLm7ZLSz2y8SWRduQRHtDf1900ALw9QubJLvfV5C7FIJr23UpmjMCVAAU1puYduzKUGTP3+bknYj4x8J3c4Nou7E6T7/WAjiToppTxrHcR917/mqJzHMnAnOLSdQ0rJJ9PhwcgQjiiBE/hU473kbAMa+ML7AsLUdJ1KDWt000IPIr3sG+Y+2qFzn+2jtUrrpqwIrBq+vv2+lEJHLmiCK1SQNoHwrvA/xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LG2hFPT86a8xNKi953jk3Fpdk5AsUCoe5nbRaOhhQ8E=;
 b=wHeGreUl4FhmJUBh4S2/nfQviXyBbkY+UNFuNV5uehDoWjijoQxYogBQp0wFIYEz4X9q4jxK8tujoSKURD6WFSz7/N1wntP7RVH7Xz17qKHV7uDtQ/OmU16Gf0aYihLe1EWc4+kUjTEOxdvlRPd6CU54047FL7hIeukhQsw076Ez35DsUd+v53S9Z7dSZ8l3EbscdqP1UDrS/SgwyzFHbebJb4OFLEuAoNztsyIiqVvE0s6IQbfTDykErJIZ8X0fQW5+uw/OoUgb5I8HUbihj/3g4G6DpNQkP/SNNDwpxKGZrlK92g8nXqwq9NrJjM80VPanhoGpbfTujz/67bvdrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA0PR11MB8302.namprd11.prod.outlook.com (2603:10b6:208:482::10)
 by SN4PR11MB9967.namprd11.prod.outlook.com (2603:10b6:806:4fe::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 06:15:04 +0000
Received: from IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd]) by IA0PR11MB8302.namprd11.prod.outlook.com
 ([fe80::26a4:25ce:2ec1:26fd%3]) with mapi id 15.21.0731.005; Tue, 22 Dec 2026
 06:15:04 +0000
From: "Reshetova, Elena" <elena.reshetova@intel.com>
To: Jason Gunthorpe <jgg@nvidia.com>, Alexey Kardashevskiy <aik@amd.com>
CC: "Hansen, Dave" <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
	Aneesh Kumar K.V <aneesh.kumar@kernel.org>, Catalin Marinas
	<catalin.marinas@arm.com>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
	=?utf-8?B?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, Joerg Roedel
	<joro@8bytes.org>, Marc Zyngier <maz@kernel.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>, Steven Price
	<steven.price@arm.com>, Sumit Semwal <sumit.semwal@linaro.org>, "Suzuki K
 Poulose" <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>, Christian Borntraeger
	<borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>, "Edgecombe,
 Rick P" <rick.p.edgecombe@intel.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, "Cui, Dexuan"
	<decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>, Peter Zijlstra
	<peterz@infradead.org>, Alexander Gordeev <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
	"x86@kernel.org" <x86@kernel.org>, "dri-devel@lists.freedesktop.org"
	<dri-devel@lists.freedesktop.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "linaro-mm-sig@lists.linaro.org"
	<linaro-mm-sig@lists.linaro.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "patches@lists.linux.dev"
	<patches@lists.linux.dev>
Subject: RE: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Thread-Topic: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Thread-Index: AQHdjSAG90KZJYtJAEOjSWU/vXDvf7dfQXKAgAAVEYCAAS/LAIAAy48AgAW8lgCAAJQnAIAA+TgQ
Date: Tue, 22 Dec 2026 06:15:03 +0000
Message-ID: <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
 <20261221151744.GD130723@nvidia.com>
In-Reply-To: <20261221151744.GD130723@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA0PR11MB8302:EE_|SN4PR11MB9967:EE_
x-ms-office365-filtering-correlation-id: 06d79f5f-772d-443b-8650-08df5ff2eafd
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|38070700021|10067099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|261022075727099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: qTVBOPlAoHRF/Bztv6SxwAWFyrhNMH+HB+iCJjdLYLFEkMaHl1iN2NoDkWVfCYTMwzaaC3dz7P8e+Pyrwcq6ZzQvtgd2a5XowWyfteZsg6M95jbb1uYkcZZyXhXSqnsV7ujtwyGw/clNL8fZaCiZCopt6M1s6x7HvjXHGcrWdC2979CS/BmyG+2DrWI20kSeTEcz8yY2uGft5Q6OGpT7clOxr9IHyGI/iHn+OzFoOHMVP77QrpeOxrSTSK1vbvFmmKJ+FdG56RGWBZnBqjis19RX1wDLKCC9kR4E+bvO36vfz+16f+E2JN5SFpxwzb8lNoeC+VCuvrECyILj/CYqdZfoRQDryoTetKpJL0F/K93H9m2dfr9Wo3yww/c2iWHy/GwaN5BauL/P8kmSkgpMYp6LS8rzIRrdjbpiv0st3ViwNSiowFwt52hGzpkgME79rKSrfyqrmkdJsj+7eHHiqQ4g0Tirqc4WFXKs6blkmR9vGpjg9j7HaNq7Oe9VKC5QHtskTBlp0u9EZZdaS0E0q+9WUBh77znQ5QCDOIZpAYD4JsAUZgcyJ1ofz5QNy7TFLxYP2MatmodVi31x7dpbus2byB+SNIlqf6t1NgodzG272Vij8DWc1ff4K9nh4s+IGJWihyRhYZiari0OI2Ym7XjTe0fPT/msltL22EtxyCLU5Sed3JkZiMdf79gPcMCAMGerXa9f/SWaJY8mA/OFYqol8IGP5QrZdhe00XDq6js=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8302.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(261022075727099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eGlnNmp1RFdFajVKN2ZUMkVEclZxR1NUZmdidVBxRkxmVEJ6MEljaCt1b2dj?=
 =?utf-8?B?R2FrNVBnRlZEeFlwZzB4RGV4Z1Z6N3VsNnJNMlo4ZTQxZ0p4c3FEQmxzRTRV?=
 =?utf-8?B?dHo4b2Q1aFArMU5kdFVXZTFwTVhyb0I4NjBqMGlwZXBhU1VWRUtnRjVzMlE5?=
 =?utf-8?B?U1VFWXZoc0lmdGRXOTBQMEhDcFI4K3NqMGZlQ3ZDamZ1R0F4RGJPMzdhT2JH?=
 =?utf-8?B?YkJhOGN6eEVMTlpjWmFucU93ZjI5UmpHa2J6VFhyblRicSsxKzVLanBiVXhL?=
 =?utf-8?B?bFRBUGEyL1hWcXc0dVNMUU44cnVSYndkQUR3b3c1TE1HNzNCc1c1YS9tN0hE?=
 =?utf-8?B?eHNsMjd2VDJ6bHV3eURKeHlDLzJBcFhzcGxaQldjeE1ZU1dMTFdiSTJWNW5W?=
 =?utf-8?B?aWdHYnlmN05pWW9QajFRZ1piY3VFelNIdFpxR1hId21oQVRYSENnczZoZWp0?=
 =?utf-8?B?U24zNllxUThxVW9EdW9HMXNiRFRYa3l2WEEzbjJRUys1L1ExcitoV09VVWp6?=
 =?utf-8?B?TzUvcDg5VjN2OHNHZHg0Vlp2T24vQTdqbXU0bjdFY1JvalZsYThxRHU4aXFm?=
 =?utf-8?B?QmVWcy8vWEJlbEs4SVJsM1AxbzNGS1l3dHZ1S2Yyalg1OC9KZktmNjJoSy9q?=
 =?utf-8?B?RGV2aHdaQWJBbUVuT05WSVJOMnVMVk9vUUpuSEluamRZdjIvOGd1dXdqNTdS?=
 =?utf-8?B?RVdYdm9TenZvYmhNOHBubDQ5RytuUk94NHdpUHl4ZllMU2JzZTZmL2lLV1Ar?=
 =?utf-8?B?eUtLcnlPaFQxZjZpUG5oZTdRdkN2S1J6UHYrc3kxOHdIRFRDTDVIRjJZVGNu?=
 =?utf-8?B?SEdkK0tzMlJPSzVvalZodTN3MEs5QS9sQVZtUldEejZJU3I1TURtc1hTT0pM?=
 =?utf-8?B?alptUHhNdENKRGRHZGZudDRiNmJxYVZPRHJJaHZGQmQ1RzRGdGRnU1VYQUgz?=
 =?utf-8?B?cFFiUFRiMW4rMEdod25JV213RFJsOW5Tang2cmg5Q0VpeEhWRmV5dzBYTmls?=
 =?utf-8?B?U0sreHZjRnpIVXFhbVdIUEJkSHdINVdiRFFRQXVzNElldTBGYkd0RWtEeHVN?=
 =?utf-8?B?TWw4U0NIaTZsbjFHbmVBcUdpUCtWM1BGNlJFUkFwS0g1MExzVWV6UjlDY1BI?=
 =?utf-8?B?ZzNkb1hxRC9VZUVxWW51dzJFemdaZE4yakh3cmlTa2g5UXpqY01qTkJNQmI0?=
 =?utf-8?B?MU9LQ0VhMlNSNk94RVkyU2tXVk1aWmRrbXkvQkpWM0MvRU5nWHJBVkNzanIy?=
 =?utf-8?B?U21aNEFlaXZiOUw4cUFDa0pDTXU0cGxMSmdSVkt3QkRkUVo0ZW1yMDUrNEtt?=
 =?utf-8?B?ODdmUmFJdlc4RjVEd1FUanhHSE9qd25XWEF6bkJacVUrOWw0TmFqT2wvdnNZ?=
 =?utf-8?B?OStVM3BMQ01Jd2JjL01pSVFYK3hvKzNYU3hOK3RFcWRwMVl1M1QvV3ZkYXE1?=
 =?utf-8?B?V1FCRnVCL3JHYVh4aVNVSUludy93eWhDTFRKeFR4V3pvTjZkZ3V1b09XYngv?=
 =?utf-8?B?bjRlOGNlekRzNW5FWEdYNitSekRmazdmZFppNXdxRWx2WW54SU1nb3NiMlpa?=
 =?utf-8?B?VFVBTnIyM1N6eGp6QTZia2ZlVU82THVpSmdyc0swUmFBY3NxUnV0MHkwa0ZX?=
 =?utf-8?B?cThtZ082WHY2NTZkakw2eE9Ddy9uRXB4bVlqa3pQOGw5dmhUUnl6SXZsQnpQ?=
 =?utf-8?B?TU96UHRJcThjcCtycTNMazV1WXRDS2ozMTNIWGdxQnVOcXBCWFNRSDRNQzFY?=
 =?utf-8?B?Q0VvVXdYa0Z0RkthaHE0N3VLcVF4TXFkbUNCZzR6QXJqSzdlTFNodjNQYlgr?=
 =?utf-8?B?Skl1bnJjZXVvSmMzTk1FbG1vOG9HcDVBa0tlcG5IUGpUZDc1cTdOWnpVeXY3?=
 =?utf-8?B?TTNvSGhkZ2FlZExIVFllV2h1aExWT01xUUppalpHck1IelE2bHdBOHVTS3l1?=
 =?utf-8?B?anorbHRqMXpUcGlCMmEyM0lqWXBwbEZCMSs4L3I2ZktWYkJCVGk2TThaYS9P?=
 =?utf-8?B?TUFWTlVqbEo0cWNEbVBjUGwwb3ZEbW5hbkJQaUpXNktYeGwrTzFrbDJuMlBB?=
 =?utf-8?B?cmhlZ08zVVQ5Um5TaXJ2ck91Q3VYak1lWDlVYVZFMjRjSmxTOHNIQy94M09k?=
 =?utf-8?B?VmpaM1pnaDRPQ09aVXd5WGdCcVM1UHBwanFxMVZ4Tno4b3k4TklwdVIyM0Mz?=
 =?utf-8?B?YlVzUkhJU3cxL3NBazdGNFBscG9XMjg5UEx2QjJxbElkbnIrK3ZPQXNsUEhZ?=
 =?utf-8?B?bEpyamdwcThkT2xBc2hmUFRrdU9MdnBWMnpTRitvZEFmcjB4YnhwNXoxaEhM?=
 =?utf-8?B?cHFCUjRFVjNjM0lab0doL0N2dStrVWgzK05zTTBES0NPUXE3MDlQMVozWmxS?=
 =?utf-8?Q?iA+PeKU64NjoFHnbNZ8SiAIg2VmmMUYQhPMarvl68xaO5?=
x-ms-exchange-antispam-messagedata-1: wkbFGEngv88IDw==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: WCerIVwEPtrj8GhOJhIuWelDgYWo51PBlzvkrZ+7YwAlx4nEUTXNPGC2mAPCnBZ3UafYEvyBf0KrYg4Vvhz7fX9eQ/cr5F7lT8ZDrsfTcwIRMzpWNZMGDKYiuOIPdOBWy+msCnEQwRM70+2VyORPNLCnr4vQhpIoCbNdQrG97wbzPRA9gbeYXlaWxvn8e59dGfSLUWe8o64QljmtNfs2mN5LDq5GCebxzBpYVuikHbWlEGzI97GQzJLybd9OcpF+fJpV15uhNbeP6oqgfYUvKRaPrOQ4u79PvKPmAAXD/hfPncQSaCHwbKv8H321Qd7SDTiSGUfA+drBFu5Q6UfrDA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8302.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06d79f5f-772d-443b-8650-08df5ff2eafd
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:15:03.8886
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SuH5b5QYkWqJ/sE1uu+OykPvk7FiTjulT+7d2HqLHn9+/qjXJhpa8Kdrlvy/NJJncYFclytwSMKMuHT2/+7oEoeHyon9lV2EC2x5u884soI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR11MB9967
X-OriginatorOrg: intel.com
X-Rspamd-Queue-Id: ADED680011
X-Stat-Signature: wrk3umkd58zpgcxoqbw5uirag4pui97b
X-Rspam-User:
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797920123-757146
X-HE-Meta: U2FsdGVkX19bVKruSK+OtXPkLdXpPP36XnNnyFLuoNnVovrj5y+S9YRqBj6/ubSKsuXlPma1/a3MyJCo1yREN274XFDeWZwlLZNDQSdzMq1r0KZ/gzCC7fZeRtxAs1jNq9kTiJH6wxkrYPsZgg37hOJPJXHOA45nuRu92P43WJ2ssGTZm3u8LpxxAgi0dokEv3Yk3GkAX8nVJu8ftSCeam90eoG9o4AFKbDfkc4sKDSCCzIYS5fDtc+ki9R/0heZGfojKeM2fzMGMIEf9JTVn3t8o38Irdw600gniEL1W9wpEUwul81RruWIN5oMCDAe75z+CwC722VCRZzu8zA0cLChy1it2vNBaYw7gvDGRHZhT5vwTwNLau9yLR4K3Hlj7HVd4ujusM+xlwUk6xzNI7CabmJIGD3v8BP7aeJGbd5eRQNJHOi0/WZ5XIzTNrADzGlo+taPdj3IrRmg+JSPnufRSsHV18WLIU0jq6J/9edxZ9kjhcf4H8GFMHKljahbEJMMQtzepL9Gl4B/OrYYIVlEkIqCPPzMgogUTeqTpoc5/QKiCGLbuiZlN3NE9aSm6cbizbE+/wxZE11D9jl3rB0VSLbNAuva/rrVFccNHcZAUtq3m3t0ExsV+zN+4cbvwCLbuADWR0jd6lCOsZjmLe/Uc6DunoJFo8rmBzzYodnUZXl8ETE2Ev3l8DAi3rPzTdKgVF1CnrtrRSbGoZd3pfc09/XGQhuUUKYiRzXz0ksfxhrxbs8upWrYP4Bda4ox3Ampr3ftzu8oaUCb+pHVGndyvnHVIUrp5Qd6+XxUc5/agynH/PYPu6xLpKTSyTE347QOI31JMlUlYu6f3CwCGaavXJKBqbYZD9PbH1U3D1bn9/yMbnCVmVrRVRcomUKgwMfrKKdWQsXJf21dwHMukm8CRuEhbJo4+QPMX4xMKH6WgM64qAZEJxnyWCKSYJ6sc5aWW+ZSovxbjjGd9wf
 5ZD7m5W/
 IGNUr5fuix9hNDTgDvQ2Q+Hh3jhdEEWN2WnbLNQZ7epD6xlzeD8CENowo9gJTaNDJwEdenvNyyXvkpgdiMwH1fC2DJfkxZhPMH8Ux6OHndt8QG7eLNpjKDtCbp63neQwIXVVS8NtrxIz8MhW75MuYGXzCmQWA40nxki+Q6Y9tQJH/xpdp4vKL4LZ6wQignnGYMhQLqsgxa7xUA313KT/rLL/JL5czUkM9j6UkJK3BV5tVv+dMMfQ2QPWQ3nHhw9fxSEvfqdI4R5cX4OwKzpMshTIO5OH3SL/+yYoc9JSGoh3vOoBEMU/iBq1eb1F/gM4dLt9Vsq1eijjvdbH6TXFHXf9pHXbBn2vlLkqTLSyBQJHcz9HLM4SsMRHEsFAHSlw1iVXaGAGoskvU1fzy4azVk8YNqAxp3AzJFSuslUpb3wGStqe38Mkj74DnDZqNI2SRm8yABqH9wFPwrW1lg6iWVBWDVBrBGvVDDah8p2xFPog6rOwTpdNzGMcysecYSZkVbNS5q0d9JcZa1YGFddPU8FVS0SZoQeBpfG/BMY2cGneE6AWHSl2Nlvp3RtpNUPJMyFvRU8lLrkcnI4xnsfxVnlNuT6dacZJt8IGXmG1Gtt0EXH/FBVfTojxrN5jFqQsEx+v/JBRTYScwQT1pjjRXZFG4vsV+cDf4Z8K2VxkA6fIUx6N3Wgnf1vJlBEgemrxEoDZK+YcP4ravfpSpebo014E7ZwwrLxgA/0jHF4tuGwqjj8M1hAGruNePBtB4Tyl4huldEsOysnu2GRsXMAYYcAj7nGyosh02owiR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

IA0KPiBPbiBNb24sIERlYyAyMSwgMjAyNiBhdCAwNToyNzoyOFBNICsxMTAwLCBBbGV4ZXkgS2Fy
ZGFzaGV2c2tpeSB3cm90ZToNCj4gPiBJJ2QgYWRkIHRoYXQgdGhlcmUgYXJlIHR3byBkaXN0aW5j
dCBjYXNlcyBmb3IgemVyb2luZyAxKSBoaWRpbmcNCj4gPiBzZWNyZXRzIG9yIDIpIGdldHRpbmcg
Z3VhcmFudGVlZCB6ZXJvZWQgbWVtb3J5LiBBbmQgMikgZGlkIG5vdA0KPiA+IHJlYWxseSB3b3Jr
IGJ1dCBldmVyeW9uZSBrbm93cyB0byBub3QgdHJ1c3QgX19HRlBfWkVSTyBzbyB3ZSBoYXZlDQo+
ID4gbWVtc2V0KDApIHJpZ2h0IGFmdGVyIGNvbnZlcnNpb25zIGFsbCBvdmVyIHRoZSBwbGFjZS4N
Cj4gDQo+IFdoYXQ/IFRoYXQncyBub3QgdHJ1ZSBhdCBhbGwuIEdGUF9aRVJPIHdvcmtzIGluIHRo
ZSBrZXJuZWwuDQo+IA0KPiBXaGVuIHdlIGhhdmUgYW4gcHJvcGVyIGFsbG9jYXRvciBBUEkgRm9y
IHNoYXJlZCBtZW1vcnkgcGxhY2VzIHdpbGwgdXNlDQo+IGl0IHdpdGggR0ZQX1pFUk8gYW5kIGl0
IGJldHRlciByZXR1cm4gMCdkIG1lbW9yeSBiYWNrLiBXZSBjYW4gaGlkZSBhbnkNCj4gYXJjaCBv
cHRpbWl6YXRpb25zIGhlcmUgYWJvdXQgaG93IG1hbnkgemVyb2luZ3MgYXJlIHJlcXVpcmVkIGlu
c2lkZQ0KPiB0aGUgYWxsb2NhdGlvbi4gRm9yIG5vdyB3ZSBzaG91bGQgemVybyBkdXJpbmcgYWxs
b2NhdGlvbiBhbmQgemVybw0KPiBhZnRlciBzZXRfbWVtb3J5X2RlY3J5cHRlZCBpbiBjb21tb24g
Y29kZS4gRG9lcyBURFggcmVxdWlyZSB6ZXJvaW5nDQo+IGFmdGVyIHNldF9tZW1vcnlfZW5jcnlw
dGVkIHRvbz8gT3IgaXMgaXQgc2FmZSB0byByZWFkIGZyb20gdGhhdCBraW5kDQo+IG9mIG1lbW9y
eT8NCg0KT24gY29udmVyc2lvbnMgZnJvbSBzaGFyZWQgdG8gcHJpdmF0ZSwgVERYIE1vZHVsZSB3
aWxsIHplcm8gdGhlIG1lbW9yeQ0KZHVyaW5nIFRESC5NRU0uUEFHRS5BVUcgc28gdGhhdCBndWVz
dCBhbHdheXMgZ2V0cyBhIHplcm8gcGFnZSB3aGVuDQppdCBhY2NlcHRzIGl0LiBTbyB6ZXJveWlu
ZyBpdCBub3QgbmVlZGVkIGluIHRoaXMgY2FzZS4gDQoNCkJlc3QgUmVnYXJkcywNCkVsZW5hLg0K
DQo=

