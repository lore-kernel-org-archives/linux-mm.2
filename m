Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AD3A606A33F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z8/Ac+Cj
Received: by kanga.kvack.org (Postfix)
	id 8759C6B05B1; Mon,  7 Dec 2026 05:45:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84CCD6B05B9; Mon,  7 Dec 2026 05:45:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 714E76B05BA; Mon,  7 Dec 2026 05:45:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 086346B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:45:28 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 26AFA4097F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:45:27 +0000 (UTC)
X-FDA: 85516855494.30.16589CE
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012024.outbound.protection.outlook.com [40.107.200.24])
	by imf11.hostedemail.com (Postfix) with ESMTP id F284540009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:45:23 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b="Z8/Ac+Cj";
	spf=pass (imf11.hostedemail.com: domain of shivankg@amd.com designates 40.107.200.24 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796640324;
	b=aJS4t/MT2jkFkKXqq6W+BsraYGwPIPgXm4yGzAia5ZtpArnh3jJphg4pcdEP4Sc9NjYkUt
	ak3V9xPLjFsgF0h6OO7xTgF9KNVPuypncQVk78dXJrCZ7s9sOmqJqR1pq/1iGhIn3FcZp2
	ICJVvIfrwN6MpIyL+3XT6m2cuxhPzRs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796640324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=23Lrrxag1KnDLeHgUgxc0/bOljOGGYisUmtgLyYi3rI=;
	b=IG4WfL2WEPQpZfC+6C0yjmb6LW0jAoZVfw6+Nj/whc8C2dPe2q+seKaMqDLym6B+068Lt/
	6wy+Cte9eexfQigThVgCwEs4Gpu6PLJsdptCsVlRXAouDHXTJ/m/qKEf18Mkg1vsda0Hkb
	ZmFPCR1VxfkcD5rQVRS8/XFVdczWiGU=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b="Z8/Ac+Cj";
	spf=pass (imf11.hostedemail.com: domain of shivankg@amd.com designates 40.107.200.24 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cxhUe6aa8MwJdOa8/RxqXNIlM2xFCblusGR3ORwb4C5uscFFMnC/FO/LFF8M6B0WL9U+tiPo1t95zhDQyWenqGcxNNhH0sJy0oSzVwqApXaiIz9ks3z0x5P0RPrQrOq40Hbc7rWGf+f3E0vrZ68wItQx54hOd25IchVUXANwl9brfFLPyAfjMZ2NpFuxi1hXrobZDULiHpdPz028pzRL5uNjfv1rA+6MqRRjOnZLS2VATb0vwYEyiI2Nd7yrPw9A6ddc1JIeW7993yc03t57szVTjKfftiEWyhK5P2hUI4IhxxRgkuQX2dsv2yD2O6Elw4atBJ9mWGrosKHUwjqqqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=23Lrrxag1KnDLeHgUgxc0/bOljOGGYisUmtgLyYi3rI=;
 b=knscZu9zWvyhiTSy1lcTpSDV3ub0PHRVYvV/SCxi1CBsbJFx455kPlgETVYcGIARSxW43GAMcM7KUEOcHyE6h9pnemyOFe/zi39gxUGYhySBP1MNIR30MpXPVidZGrmHwwcEUib2h/fuqMt2ZSC1vblruRjXGvihE306Q9Z98ZTbpshdtJluRIpp3d9qvZWC2itBVCd79wYlUaKHij/0IHP4zy3ojkbZYg6TgXnjqHnyVrQWHUHDmvx33KASbpRX+az2KdQlPpHoguo4aOe9OB5iNenb6J6Rj7pEeV2jGfVRYgl5UXbPP8SELPSeLCvxaYo255z4OyTIJBn7sgmJIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=23Lrrxag1KnDLeHgUgxc0/bOljOGGYisUmtgLyYi3rI=;
 b=Z8/Ac+CjVRJ3oBtKlIJ6ss0Rd/4rg1+J/NlxF7XXsYLiUZzXVhiPwENhKBo/UEBKKFT6aWCwLmUBte+1dkpTyEV8z/P0heyBwb1RDoNQe/QMWH+EiS1ttBzLlNuoJFPuDnomfiJdTIEG4fJFZGCcZojLOxFoHsruBUwk2zr1UWk=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by IA4PR12MB287555.namprd12.prod.outlook.com (2603:10b6:207:14e::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:45:20 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:45:20 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "ravis.opensrc@gmail.com" <ravis.opensrc@gmail.com>,
	"daniel1.byrne@intel.com" <daniel1.byrne@intel.com>
CC: "linux-mm@kvack.org" <linux-mm@kvack.org>, "xuezhengchu@huawei.com"
	<xuezhengchu@huawei.com>, "ying.huang@linux.alibaba.com"
	<ying.huang@linux.alibaba.com>, "sj@kernel.org" <sj@kernel.org>,
	"pravintamkhane@google.com" <pravintamkhane@google.com>,
	"shakeel.butt@linux.dev" <shakeel.butt@linux.dev>, "riel@surriel.com"
	<riel@surriel.com>, "joshua.hahnjy@gmail.com" <joshua.hahnjy@gmail.com>,
	"david@kernel.org" <david@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>, "rientjes@google.com"
	<rientjes@google.com>, "hannes@cmpxchg.org" <hannes@cmpxchg.org>,
	"kinseyho@google.com" <kinseyho@google.com>, "kmanaouil.dev@gmail.com"
	<kmanaouil.dev@gmail.com>, "tj@kernel.org" <tj@kernel.org>,
	"weixugc@google.com" <weixugc@google.com>, "liam@infradead.org"
	<liam@infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "gourry@gourry.net" <gourry@gourry.net>,
	"vinicius.gomes@intel.com" <vinicius.gomes@intel.com>, "Rao, Bharata Bhasker"
	<bharata@amd.com>, "byungchul@sk.com" <byungchul@sk.com>, "djbw@kernel.org"
	<djbw@kernel.org>, "dave.jiang@intel.com" <dave.jiang@intel.com>,
	"rppt@kernel.org" <rppt@kernel.org>, "willy@infradead.org"
	<willy@infradead.org>, "surenb@google.com" <surenb@google.com>,
	"fvdl@google.com" <fvdl@google.com>, "matthew.brost@intel.com"
	<matthew.brost@intel.com>, "Lynch, Nathan" <Nathan.Lynch@amd.com>,
	"jhubbard@nvidia.com" <jhubbard@nvidia.com>, "peterx@redhat.com"
	<peterx@redhat.com>, "yiannis@zptcorp.com" <yiannis@zptcorp.com>,
	"michael.day@amd.com" <michael.day@amd.com>, "rakie.kim@sk.com"
	<rakie.kim@sk.com>, "Frank.Li@kernel.org" <Frank.Li@kernel.org>,
	"dave@stgolabs.net" <dave@stgolabs.net>, "apopple@nvidia.com"
	<apopple@nvidia.com>, "ziy@nvidia.com" <ziy@nvidia.com>, "vbabka@kernel.org"
	<vbabka@kernel.org>, "tejavojjala@google.com" <tejavojjala@google.com>,
	"ljs@kernel.org" <ljs@kernel.org>, "dave.hansen@intel.com"
	<dave.hansen@intel.com>, "Frank.li@nxp.com" <Frank.li@nxp.com>,
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>, "vkoul@kernel.org"
	<vkoul@kernel.org>, "nifan.cxl@gmail.com" <nifan.cxl@gmail.com>,
	"jic23@kernel.org" <jic23@kernel.org>, "dmaengine@vger.kernel.org"
	<dmaengine@vger.kernel.org>
Subject: Re: [RFC PATCH 06/10] mm/migrate: keep folios with private data off
 the batch copy
Thread-Topic: [RFC PATCH 06/10] mm/migrate: keep folios with private data off
 the batch copy
Thread-Index: AQHdgZ77kl3BtVHdWEGOxAw6nlkDmbdRbNyA
Date: Mon, 7 Dec 2026 10:45:20 +0000
Message-ID: <1fc5bf25de84fcc004541b683ac16e9ab130d356.camel@amd.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
	 <20261201141259.2124188-7-daniel1.byrne@intel.com>
In-Reply-To: <20261201141259.2124188-7-daniel1.byrne@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|IA4PR12MB287555:EE_
x-ms-office365-filtering-correlation-id: d22ac0ba-7bd0-41b2-ccba-08df544f307c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|38070700021|10067099003|261102123227099003|56012099006|261021121427099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 jJsVYjaUfz/0zjn9tYBiWyb5MGGT5lqrXdbP+H5CpvChO0mrFRMSYF8oQV5pqEbZTAKezT6PKsH6kxH/tuMgcpcb0youuJIxzGcKN1df6PUl5N+C2Dkn3uGNdy6Fjqd99yjEZOfMugrOIO384IZwe5GN1fyn2VNIgeHj98o6e025jjBsFvraYxlhb+lb6bnXSUTC63QrSoY32ZEu8K1TFJPjj/tCV2m8X85vaG6oGeZCELj/1FOMyHZS3x9/quYmEVEOEg262ptMaaJZPdU1K5tbhouIX2iwLYKDrtO4y/AiifkDx703gx9emeq1SL/sW+LUWZos6QvpAT+U1lrpZyBHf4dkMyCV3mC9DYkOQoqUY8jjYm59yLxjWASSN9U/RifbCKJtVavIDHv3uE9wWsNYwwDXKPwpTxheJEJZxRZ8Fwgq90bb1MntyK3pUIlPRx/us7lobMOTUbXyb3xNq4GBDFsXy2coS45EnB0IqDVQl+wvLUgkkZEuM/CZ2+nyJBEIBZ4AcvDJ3W021oFJmB6JHvotb+JDZk+CqRHuTPFrmK/Zez/1M20xey8VreFWDocWPeog39rVi/sMuQhi0A6bLmRryHrve7sO8ZCVvsujR1kgV8Z0fPDdFAMnwq4j5wiyOzi1Qy6NCf3FPL3xqlOoKsI09Fci4SHpMQ+4or7O+jzkRKkRbwXjhm3APcIqdP/agSiqPEIJ4zSUMTvHsC5Qb/pOTLPArBkmDsRtSro=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZHlBZWVmNlVpQzJFN1djc0RqaFVwTWxxS0xHV2JmTWRjWmVrN3ZsZExHN3ds?=
 =?utf-8?B?dW9sV3hPaHhKVmQ4elJHdUJob2NQMzFheDJDMHFoOHF5M1RBcTZOTWNTbm56?=
 =?utf-8?B?dEJYQWRDS3lYalRZRXBtMW5NN0ZUbHgvdXdDOVY1cCs3N3JaSVNNdHFrb09U?=
 =?utf-8?B?NklpaitlRFRHM1pKSWRibXpINUluODkzc2ppZERGL2pyZ043c2FsRlFYRHBS?=
 =?utf-8?B?YXhmcjVIbXpFY2VZL3pTSW5NZFVua2dQYzRXM0tuNGxKSGlBMmZ6QUkyeTRQ?=
 =?utf-8?B?d3VSU3F4aCtPcnlFZUh4SDVDWmM0L0t3bGxSVG1sK3l2THgwaUxQaW04Wk9B?=
 =?utf-8?B?QVlUZExndzVsWkNoUDJTTnNQSmdNU2RBNkRuQ1RUQlU4dWVCNVprclQzN0FL?=
 =?utf-8?B?T3BiV25kNmM5YmQ5R3lJUHlEWFlUU3JpNXJjYnI1dFZPWmUvVWhIT2t6VnQw?=
 =?utf-8?B?S2dnNUFzbG1NSS9qalJ1Zi92SytOSjRIYld4bisvSlJZOUxyeHBxc0dlenE4?=
 =?utf-8?B?Y09EeStyUDM1Tkw4aHVsanVzMWN4dkg0T1UyNUlmMmkyU2NqbWs1T3ovZHJs?=
 =?utf-8?B?c1Y0Y1B5bDhNVzV5bG1QSVViSFJWYi9wc3U4bXVMdHNLQXdYY1JaaWRGd3VB?=
 =?utf-8?B?Uy9KZ0R5V0dyZlZNWkxoYlpTVGFtSFR4dTZ4Y1ZUK21OTkEwclBpZFdxb0Nn?=
 =?utf-8?B?eWk5VkIvZnFVc3FhbjVsOHd2YzBLek1QT2k1ZGpoUEs4Y25hTCtiN20reVJD?=
 =?utf-8?B?c1EvL1lUZjVpOEVQT0FGNDZEWmUwb0lVMTdIWmdqVDZOb1E3MklSeGRYaWZa?=
 =?utf-8?B?L0dNWFVzZ3E2VGpiVDN5ekhrTHVoKzJqK0JNdm9tSUZvS2oydXRZMDFoOFR1?=
 =?utf-8?B?TFJxR2pNSEh3SldnbGF3ODI3b2p1SHcvTXpuY09IN2w3U3czT1pINCtEVFRS?=
 =?utf-8?B?K1gwZkFxNnhWMVZEci9LWDlwZEw0Y0RVNWJaQ3QzbWZFU212UkFEbXNPd1dh?=
 =?utf-8?B?eFZiVmh6TnUySm11NjU2L29iNWU2aFducGxrTUNkTnoyaTY5bnlEVUxwOFp5?=
 =?utf-8?B?eStxRlVMaTJUM3R3VGxDYkw4Uk9sRHpKT2o1bWNHbnNxb05DYnZOV1h4N1lN?=
 =?utf-8?B?QkdPUWlFSTNKbmg5T3B5VmFRTjIxSFlhWHFUUll5bHRGcWZkN2QrR0dIRnJm?=
 =?utf-8?B?UXAyelZ4UXNtS3Qyc3VUdGhiOUxad2FKZy8rcElWTlgvTGUxRWtHVHYzS3hw?=
 =?utf-8?B?V0t2SlNnbDZCK2U4RDZUS3JXbCtIdDNTMzVNc05uUEh1eVJsWlBjMnk1N0Fy?=
 =?utf-8?B?N1JuR0pPRzdqN3ZjSnhQWGtNaUZkYjhETjBpUVpiazFFRVpEQTBoUEhQNUZQ?=
 =?utf-8?B?T3VLaFNPcW9KbFBHZHpEUU54UGtIbHlKSXRwLzdIU3BPbW0xbCtYRTFhc1Ru?=
 =?utf-8?B?VVJuY0tHeGl6VUUyeGRtQ1R2SzRQNUFvYUV0UTRHV0cxMHlmenRiSWtQRVBa?=
 =?utf-8?B?NTN0WERML3p5aC9IWjJRcGhiV1FMNmpzYVhwZUJkSEphbi92cy9nS0kwdUtV?=
 =?utf-8?B?c09nWmVKY01jSnRjVXVZTm1rcTU4MHN4WUdTTmhpejh2TVFHNXdrUGtIYVZk?=
 =?utf-8?B?d3BwcTNoN2c3dm5lNngrTFExMElKV2lBam5YeC9Ea2wyMTU0dklSREZvc3RO?=
 =?utf-8?B?aUxYVGxFNGFaOVhrSWtyZ1diUUI1YTMvSS81bUJKLzZ5bUVpb3V4bnN4TFV1?=
 =?utf-8?B?ZFl3bTBuUUZ3alpqamNEaFRKbEhObDY3RG9JclQwLzhHL3RxckRrMExZOGho?=
 =?utf-8?B?K3kwYTRBS3hKMXZHa1E5ZWc1VVZLU0lJdm1KRlRDWTljMmlsbTZIa1QwR2JO?=
 =?utf-8?B?M0lyUTBZUllGSmdRNk8rUjZkNVYyNjMwOVdzRHp3aVcwS29jL0RFZXhmOXNC?=
 =?utf-8?B?N2l5UEdxUU1sQTBwcllycERlQ0N4eTM0Qk5Za1h6ZThGbWc4WXNiRGRNN0RN?=
 =?utf-8?B?M1ptYWZVaWlFWlpYSE1LZHY1bUZJMktJT3lPUkw3WVVrZTNTZUVGY3M1Ynoz?=
 =?utf-8?B?UnlkS1ppWHNxNGhKNCtVd3dGTXFuRUM0Y1J3bmUwUnpENXFobjlWWTAxdHdI?=
 =?utf-8?B?b0RLSmppSE5VZ1plcEdpYjZNS2tlbXNzUjVNV0pDbXVMQ1pPTGh0Z2wzdmJ3?=
 =?utf-8?B?b3dyU0dYTXhHN3h5VHY5TlJMSWdiVG0vdldqN1NvRWxSdmw1S3FGOVFaWmht?=
 =?utf-8?B?aVYxbDdsTHQva1VKOVRsTTVab0pkQnVzSzBpbjJSQi9QM2pmYkYyMHczaWha?=
 =?utf-8?B?aHVjcGxEY0VqYjg1cjN6TGhIWDRJRUVUV1gvTXR5L1ZqRHBkS05IQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B43A47F162A36D42A5E17325AC0AEF38@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d22ac0ba-7bd0-41b2-ccba-08df544f307c
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 10:45:20.1929
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7Wii8Wtcf+UVuwmyoUbJHSTN2Ag/Yg4K3lIes9OijAnUETxp1k56dKd1UkT/gQXUNKlgb5BKqTp2kG+aQpKVCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB287555
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: F284540009
X-Stat-Signature: 3eictohkcwmdqrqtyxsdg51pchotc4ig
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796640323-486575
X-HE-Meta: U2FsdGVkX1/IEnoL6qYEax/hVfy8o6yn0Ysy70TDiJWqngI+JTiP04tNLB4uuxQAl92mpUuZNJmETb8JjN/Yh13GzOK5Gg80eQc3jMCUT6SKNPq0N4Q1oOre1bdcOxP/Un1roE2G7fMW1UQbPMv1s1OpxLOqJQM3a5pgbmEZOS/+2g+JIj2uEY/QTwRqSlYYVt20cHLbBqri4R/YMwwl1Q0XdddK1FzsI6/GvgPwzQDRXhaLtbPqTFxmaaWWkcUGPsEoSW/l0lDZEf+iQYbxRt3toMn1X5BZwQDSEinn8oIlUR4Ebq92zNtx6uz4/CG8Ktaykf+85fsIFbIZE3GuUFym2Ha9g+im6XpOSdcMYTFRCHIynypN0DWmVsPousSr/RELcOPs2qKZZhOOJZGdK/opd9rIiqvmzcihnEM/+jD1ZlHtBe4u8MuYLDu7yXYYAoXo9i9IHawr3/jV1W5/gRcWb7KRO7g9l2fHb2+qIW5t8MKcxIhkCK/vyRhXMUxvAclT82bDXtQE8xz92WhnLrIUkyJUe9g9WgUSGtdtlFocgMgsQAOtaJwBwfqIU0y5A5lbI3R4C4emoEd/gZ85L/FDJ1IutptvePJ1vNpM4FGEy6XevlteCQUXicWtn+TD8ppWlu+mA1wF8+P39NIlvPXTMlAA94lh4YdSPY6W003wuswVHVH6w2j1y1Hn02WhaeXBo/KpHMP1h5W5FysFArkBEA92oPZMQPW6qEIzmLtYPJKlrvB9Syox5s827cxdO9PB4TXY6erDG708IoqgwbVNOA32jSZ8VSl4A0Z88Wg+wg8HESV0H3S5wFB6jCX8v9FTE7Gb0OFwL6zmNAD2Gt1krILnXlmy7bSyrsEoR8ChjR/Jj1uYhP9tlUutLLXfub8pfGR2scYnwTg2qUsFw9tEciqwUY0/z2KvpQaIH1UuItAjVQmJY9t8Xr611q9fVG4sSnk2gAvotxUyIOs
 y408XiFt
 fB1lT0iTxLnOsZe8i+4tg8Kr7f1A3dykF/RNAQSRvGzJfO0+5zs3NNZt9avXFegMsArJ+199tQ2rsNfm25YJbnjefhsyaDMtphm+PFT3qyzT9ydk33Wath2/iQiARbaFCAzs2pKMlMVwazWR+egR4+1ifckUqxEsdCRMfhREMBLjvuKx7Ap8P/ZjTqsc+4MmjnT/CdOMoFFWjmG7au1tBEwWPBVsAfGnfQuuocRyvYZOO6ITM77N0V4zq5cLnFP7UmIFq9m2BqWDfdygJpWDcRp90Ycljqd7YVusV9tiktHoN9bKlnW77xtWOOK6MvaZfUfoOJZ5Uv4aWRzb/Fj+IM8viMGz6ZWEgP+aP6PAIL9OS04PCE4B8aCFZzwwHWWpPTfKUCLPFENPJsMQl3GMmEjaR3R+/YMKjTWqi6cfkwBAYbBw4fKWK9uC3blt9hfnnDAPybFBccGcrly+JQk375Hk71dKd5vLhUi9avTyVzht5Xiv78S6gdCtYKLD61WKTYZrgp7kFDHHk9j09lrAejSVnocRUZ3aYC36rRpBMhPv3YQMnE0oQbAdC1D0LGj7IZHzb2Dvfgd/df1jv+9Enyygwlwqd6WGKu7gYFpqM397REMw6mufBCoAhnaXWbTFfhzeOlxZikUdfXim5ObPY3DkzS+dDJhDi4F+1LK59MZdd1UuOToxmd+Gb/gEjlyXoBG+62krSqdUKsoXKM+lIAM7jVZ1vmxGBecG+W4PzkUOpyEVnHhgFDbY400f+UGZeREU86CPfoOKOM8i/igitJXzQukFtE6gUy8vr5od5LSdOGfZBv91nxmudlUiARIv6QlhD0Er4nNWqmuNB3/x8Uz4AmS3WzxBd1trjGVP18wVd57PjuxbONLKS5foXUqTTSjTys838Gr6R93c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDA2OjEyIC0wODAwLCBEYW5pZWwgQnlybmUgd3JvdGU6DQo+
IFRoZSBiYXRjaCBwYXRoIGNvcGllcyBhIGZvbGlvIGFmdGVyIGl0IGlzIHVubWFwcGVkIGFuZCBi
ZWZvcmUgdGhlIG1vdmUNCj4gcGhhc2UuIEJ1ZmZlciBoZWFkcyBhcmUgd3JpdHRlbiB0aHJvdWdo
IHdpdGhvdXQgYSBmb2xpbyByZWZlcmVuY2UsIGFuZA0KPiBfX2J1ZmZlcl9taWdyYXRlX2ZvbGlv
KCkga2VlcHMgc3VjaCB3cml0ZXJzIG91dCBvbmx5IGluIHRoZSBtb3ZlIHBoYXNlLA0KPiBhZnRl
ciBhIGJhdGNoZWQgY29weSBoYXMgYWxyZWFkeSBydW4uIFRoZSBkZXN0aW5hdGlvbiBjYW4gdGhl
biBtaXNzIGENCj4gd3JpdGUuIE90aGVyIHVzZXJzIG9mIGZvbGlvLT5wcml2YXRlIGhhdmUgbWln
cmF0ZV9mb2xpbygpIGNhbGxiYWNrcyB3aXRoDQo+IGNoZWNrcyBvZiB0aGVpciBvd24sIGFuZCBh
IGNvcHkgbWFkZSBhaGVhZCBvZiB0aGVtIGJ5cGFzc2VzIHRob3NlIHRvby4NCj4gDQo+IFJlZnVz
ZSB0aGUgYmF0Y2ggY29weSBmb3IgYSBmb2xpbyB0aGF0IGhhcyBwcml2YXRlIGRhdGEgYXR0YWNo
ZWQsIGFuZA0KPiBmb3Igb25lIHdob3NlIG1hcHBpbmcgbWlncmF0ZXMgdGhyb3VnaCBhIGNhbGxi
YWNrIG90aGVyIHRoYW4NCj4gbWlncmF0ZV9mb2xpbygpLCBmaWxlbWFwX21pZ3JhdGVfZm9saW8o
KSBhbmQgdGhlIHR3byBidWZmZXIgaGVhZCBvbmVzLg0KPiBTdWNoIGEgZm9saW8gdGFrZXMgdGhl
IHBlci1mb2xpbyBjb3B5IGluIHRoZSBtb3ZlIHBoYXNlLCBhcyBiZWZvcmUgdGhlDQo+IGJhdGNo
IHBhdGguDQo+IA0KPiBUaGlzIGlzIGEgZml4IHRvICJtbS9taWdyYXRlOiBhZGQgYmF0Y2gtY29w
eSBwYXRoIGluDQo+IG1pZ3JhdGVfcGFnZXNfYmF0Y2giIGFuZCBpcyBtZWFudCB0byBiZSBmb2xk
ZWQgaW50byBpdC4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IERhbmllbCBCeXJuZSA8ZGFuaWVsMS5i
eXJuZUBpbnRlbC5jb20+DQo+IA0KPiANCg0KQWdyZWVkLiB0aGFua3MuIEknbGwgdXNlIGl0IGFu
ZCB0YWtlIGNhcmUgb2YgU2FzaGlrbyBjb21tZW50Lg0KDQo+IC0tLQ0KPiBBIGZpeCB0byBwYXRj
aCAyLiBGb3IgZm9sZGluZyBpbnRvIHY3Lg0KPiANCj4gIG1tL21pZ3JhdGUuYyB8IDI0ICsrKysr
KysrKysrKysrKysrKysrKysrKw0KPiAgMSBmaWxlIGNoYW5nZWQsIDI0IGluc2VydGlvbnMoKykN
Cj4gDQo+IGRpZmYgLS1naXQgYS9tbS9taWdyYXRlLmMgYi9tbS9taWdyYXRlLmMNCj4gaW5kZXgg
Nzk5NzAxNzBhNTNhLi5lNTg0YzM3NzY2MTggMTAwNjQ0DQo+IC0tLSBhL21tL21pZ3JhdGUuYw0K
PiArKysgYi9tbS9taWdyYXRlLmMNCj4gQEAgLTE3MjIsMTAgKzE3MjIsMzQgQEAgc3RhdGljIGlu
dCBtaWdyYXRlX2h1Z2V0bGJzKHN0cnVjdCBsaXN0X2hlYWQgKmZyb20sIG5ld19mb2xpb190IGdl
dF9uZXdfZm9saW8sDQo+IA0KPiAgc3RhdGljIGJvb2wgZm9saW9fY2FuX2JhdGNoX2NvcHkoc3Ry
dWN0IGZvbGlvICpmb2xpbykNCj4gIHsNCj4gKyAgICAgICBzdHJ1Y3QgYWRkcmVzc19zcGFjZSAq
bWFwcGluZzsNCj4gKw0KPiAgICAgICAgIC8qIG1vdmFibGVfb3BzIHBhZ2VzIGhhdmUgYSBzZXBh
cmF0ZSBtaWdyYXRpb24gcGF0aCAqLw0KPiAgICAgICAgIGlmICh1bmxpa2VseShwYWdlX2hhc19t
b3ZhYmxlX29wcygmZm9saW8tPnBhZ2UpKSkNCj4gICAgICAgICAgICAgICAgIHJldHVybiBmYWxz
ZTsNCj4gDQo+ICsgICAgICAgLyoNCj4gKyAgICAgICAgKiBCdWZmZXIgaGVhZHMgYXJlIHdyaXR0
ZW4gdGhyb3VnaCB3aXRob3V0IGEgZm9saW8gcmVmZXJlbmNlLCBhbmQNCj4gKyAgICAgICAgKiBf
X2J1ZmZlcl9taWdyYXRlX2ZvbGlvKCkga2VlcHMgc3VjaCB3cml0ZXJzIG91dCBvbmx5IGluIHRo
ZSBtb3ZlDQo+ICsgICAgICAgICogcGhhc2UsIGFmdGVyIGEgYmF0Y2hlZCBjb3B5IHdvdWxkIGFs
cmVhZHkgaGF2ZSBydW4uIE90aGVyIHVzZXJzDQo+ICsgICAgICAgICogb2YgZm9saW8tPnByaXZh
dGUgaGF2ZSBtaWdyYXRlX2ZvbGlvKCkgY2FsbGJhY2tzIHdpdGggY2hlY2tzIG9mDQo+ICsgICAg
ICAgICogdGhlaXIgb3duIHRoYXQgYSBjb3B5IG1hZGUgYWhlYWQgb2YgdGhlbSB3b3VsZCBieXBh
c3MgYXMgd2VsbC4NCj4gKyAgICAgICAgKi8NCj4gKyAgICAgICBpZiAoZm9saW9faGFzX2F0dGFj
aGVkX3ByaXZhdGUoZm9saW8pKQ0KPiArICAgICAgICAgICAgICAgcmV0dXJuIGZhbHNlOw0KPiAr
DQo+ICsgICAgICAgbWFwcGluZyA9IGZvbGlvX21hcHBpbmcoZm9saW8pOw0KPiArICAgICAgIGlm
IChtYXBwaW5nKSB7DQo+ICsgICAgICAgICAgICAgICBjb25zdCBzdHJ1Y3QgYWRkcmVzc19zcGFj
ZV9vcGVyYXRpb25zICphX29wcyA9IG1hcHBpbmctPmFfb3BzOw0KPiArDQo+ICsgICAgICAgICAg
ICAgICBpZiAoYV9vcHMtPm1pZ3JhdGVfZm9saW8gJiYNCj4gKyAgICAgICAgICAgICAgICAgICBh
X29wcy0+bWlncmF0ZV9mb2xpbyAhPSBtaWdyYXRlX2ZvbGlvICYmDQo+ICsgICAgICAgICAgICAg
ICAgICAgYV9vcHMtPm1pZ3JhdGVfZm9saW8gIT0gZmlsZW1hcF9taWdyYXRlX2ZvbGlvICYmDQo+
ICsgICAgICAgICAgICAgICAgICAgYV9vcHMtPm1pZ3JhdGVfZm9saW8gIT0gYnVmZmVyX21pZ3Jh
dGVfZm9saW8gJiYNCj4gKyAgICAgICAgICAgICAgICAgICBhX29wcy0+bWlncmF0ZV9mb2xpbyAh
PSBidWZmZXJfbWlncmF0ZV9mb2xpb19ub3JlZnMpDQo+ICsgICAgICAgICAgICAgICAgICAgICAg
IHJldHVybiBmYWxzZTsNCj4gKyAgICAgICB9DQo+ICsNCj4gICAgICAgICAvKg0KPiAgICAgICAg
ICAqIE9ubHkgYmF0Y2ggd2hlbiByZWZjb3VudCBtYXRjaGVzIHRoZSBleHBlY3RlZCByZWZjb3Vu
dC4NCj4gICAgICAgICAgKiBPdGhlcndpc2UgYSBHVVAgaG9sZGVyIGNvdWxkIG1vZGlmeSBzcmMg
YmV0d2VlbiB0aGUNCj4gLS0NCj4gMi40My4wDQo=

