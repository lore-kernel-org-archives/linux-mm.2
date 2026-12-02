Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2D70606A330
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MYMm3ImW
Received: by kanga.kvack.org (Postfix)
	id EA96D6B0623; Wed,  2 Dec 2026 09:17:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E806B6B0624; Wed,  2 Dec 2026 09:17:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6EB16B062E; Wed,  2 Dec 2026 09:17:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 62AC36B0623
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:17:21 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F2E8F1A0348
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:17:20 +0000 (UTC)
X-FDA: 85499245440.19.E59B4D1
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013041.outbound.protection.outlook.com [40.93.201.41])
	by imf26.hostedemail.com (Postfix) with ESMTP id B9DF214000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:17:17 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=MYMm3ImW;
	spf=pass (imf26.hostedemail.com: domain of shivankg@amd.com designates 40.93.201.41 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796221038;
	b=FnBXkGt1Vn7bX0miRf00SoGq6xn0Ca8Gr37lp/ITQ7ZA7RyzmihLX5mT6ckVjzirlm+fJ1
	diqRxkvsA69uW9GTZhFS02RYn2rVXccjWuwUcSfi1Djll7nSl0nmi8l0muzOg8mgpkQkf6
	UEBMdLV9byAItXVRS0KwhPIDO7+GvWI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221038;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fv/vow3Q5yMuT1t+KEgpRdCrhP/yOvB81i2bZxu4+40=;
	b=bH+h/Mss6fMVl2HGQsVww92txB/LgPzboDJxL7qULkJXgDT9pMsNvYiYhEUGcXs8SN9pCV
	iJ2V1Y/zRo3jABushIYKKKVOqtAHmE3SV0gSXsv3VBJ5GaJBkbRrc6JzDok9V8vShPs1/V
	HqAp00hloWURBC1NbdAr/GP7mF0hUD8=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=MYMm3ImW;
	spf=pass (imf26.hostedemail.com: domain of shivankg@amd.com designates 40.93.201.41 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iTEpcMr/mZi+GdEREkoicg+l1zpxmQdrKvyeUAYSbxDLFEnwHkq8CtaGiDVcA/q1LZ9I9kaCoIvNSMvyab+DQs/x89n+JTMlzknwGj16jjbtvFo/9NzxHhW2VT3obQZRSfIjXajzzuNgs9ZGjs+UIWQIKnJfPkx6ssQLwNA2RVqnLazY1Fub/gEORztvWzbZ7MECpP7dRn1IVBBuP5PrEeO7l1YYs4RM9vvbfOBDl+TxDbvy6koVwPwchXLSziMmmyyinTcwXxJ9wt1XLKF2p81YHvySMRS5TNeilCgBWUtoiEOixqcD0cXt5YkfTUWxapjrXN79xGwIZlyE+XDexw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fv/vow3Q5yMuT1t+KEgpRdCrhP/yOvB81i2bZxu4+40=;
 b=L2qwRaezafC8/7bCr+hI9fWPOmoQZjAwZhWOFrqDcG++8hqYH1jf98AApvpq68uIyBs4+J06WPPZo037pRhbOA8ZNF9vSFxAZw56o+juPP8+hw8q9TbD7Oua8b4mpYmSbzO9y85RuSYvQIxHGEnoETfWfJjnYgsFvEIVPnf8oA2uGYQ1eKPvVjKNCk4l7ZN1KqcrgSq2ikUH2uN3ZtB2VeJYZ3jToRANb1+JzHv+FJa6Vii9vTQ2axuJyOTURtu061Vf5zxNz/TuftXf7U1trnNznGKIPBKnJSNpNGGx31jHlXmEqkqN2i2lGNU9FTnezOjiyjqynjiqXQErd29H3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fv/vow3Q5yMuT1t+KEgpRdCrhP/yOvB81i2bZxu4+40=;
 b=MYMm3ImWWgjfUDFGRhNgU8ARRbyW9ZMeGLV/7PnY89YJ3Idwq+HpllqsyN3yY8TrplSQ7Y2JqgvPFN+evDdik619P9qIy5Yj12apzc4JYssew6a3nYP6vahuQ3hcujCxLQhS7WJOuRAFXYXve9B0cxNh32RHJmvEAVkHdPUiZAU=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by MN2PR12MB4288.namprd12.prod.outlook.com (2603:10b6:208:1d2::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:17:10 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 14:17:09 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "rppt@kernel.org" <rppt@kernel.org>, "byungchul@sk.com"
	<byungchul@sk.com>, "rakie.kim@sk.com" <rakie.kim@sk.com>,
	"vbabka@kernel.org" <vbabka@kernel.org>, "harry@kernel.org"
	<harry@kernel.org>, "ying.huang@linux.alibaba.com"
	<ying.huang@linux.alibaba.com>, "riel@surriel.com" <riel@surriel.com>,
	"david@kernel.org" <david@kernel.org>, "akpm@linux-foundation.org"
	<akpm@linux-foundation.org>, "matthew.brost@intel.com"
	<matthew.brost@intel.com>, "surenb@google.com" <surenb@google.com>,
	"gourry@gourry.net" <gourry@gourry.net>, "ziy@nvidia.com" <ziy@nvidia.com>,
	"jannh@google.com" <jannh@google.com>, "liam@infradead.org"
	<liam@infradead.org>, "joannelkoong@gmail.com" <joannelkoong@gmail.com>,
	"mhocko@suse.com" <mhocko@suse.com>, "ljs@kernel.org" <ljs@kernel.org>,
	"lance.yang@linux.dev" <lance.yang@linux.dev>, "joshua.hahnjy@gmail.com"
	<joshua.hahnjy@gmail.com>, "apopple@nvidia.com" <apopple@nvidia.com>
CC: "Rao, Bharata Bhasker" <bharata@amd.com>, "kinseyho@google.com"
	<kinseyho@google.com>, "dev.jain@arm.com" <dev.jain@arm.com>,
	"linmiaohe@huawei.com" <linmiaohe@huawei.com>, "kmanaouil.dev@gmail.com"
	<kmanaouil.dev@gmail.com>, "fvdl@google.com" <fvdl@google.com>,
	"usama.arif@linux.dev" <usama.arif@linux.dev>, "weixugc@google.com"
	<weixugc@google.com>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"rientjes@google.com" <rientjes@google.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out of
 try_to_migrate_one()
Thread-Topic: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out
 of try_to_migrate_one()
Thread-Index: AQHdgYOe9HhS0bhXkUOpO7GSdltKyLdJzJcA
Date: Wed, 2 Dec 2026 14:17:09 +0000
Message-ID: <594ab821cc50fa7d54010c2c9f8e447b3d9a23a4.camel@amd.com>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
	 <20261126-migrate-rmap-batch-v3-2-4112998fb472@amd.com>
	 <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
In-Reply-To: <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|MN2PR12MB4288:EE_
x-ms-office365-filtering-correlation-id: 8cf9b737-8606-481a-7626-08df507ef3e5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|921020|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 Lffk2JkzlQZCNk+D5Y717hotT3VGkpXd8Co+tegKmH+bmBb6QYIXwSkQ0OcKWd1JEMCy9du3geCzWxbJJYt0SjRV4xP+w5VJ1NMUjnGCyrZ+BTwHGekQHC2Cu9wy9coP0UNOe/ZX74iriNZSfafgscJkjw3xEnwMs+kGFNGdmFqqaqwHYoFkSqOn3lhSKmVeSe6AJl+0bWKdejkPoisIW40fPJllvFIO2lSYCDek9QhG09zFrZs20SLB4fSkThNvXCOR+zBTtD8CQNL+HM+28YQudO2kq9q4itpuuanQK+ydiPUx+njUgDle2AgCQ+92/LEkTtxQtvr6lq4HMUVg9fLcSMmLjmyjP6GTNamOkPr82gII7oI31gzThieVppba+7ETGefuHgJWlLxUwh1l+Id57jWV5XNqgF3Ngjbobuwgx3A7nHjLTb4vYwxOxrJ70Z7lHwrB1VJK4nykQQsdeXsfknPL1grRijyKkqXBHwMXP9rA5H6Y1YleS4H479UsVEFeYVqGZD4/piQS+CEYbfLYoIt/HHx8Wfp1+WyGtGQvSWAXSOBV/7zC3UJFc8LKSIxd4lrC928h5qBGzcfDJlcDnSF5okdzCBpnUJ8t0jr5BwNmFxctws8YWD5O0QnYcsSB0ienVwhXQXDzaKGMqH6LYO/JAHT20B2pogCQpnBDyAo9W7zikNPK3J5I5ugICRnCGug9d0gN8BfhS23re9D29reeX/CB1kAwKFf66U8k18vCTqRDlNHlgdMQGD10
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cVVZd0hQeUg1ZnlhR1VxNFVuanJlUXdiOHd2RnRNdWszYkYwZzE4RlBIUVBF?=
 =?utf-8?B?V1c0ckk2b0pFQThpNmZxd3VUZlhtUnpSU0xVek5sTVJuZmxHeXFKdG1IQjZN?=
 =?utf-8?B?RDhaY3RQZzE1N1VKMmtiaUlsaVpieEp3eXc5Skdvc2pnRlFlVkgrUUVBMmVm?=
 =?utf-8?B?SFRMTEExN2RZeEs3a0xja0dkeHpmdUJDZFhPdzVKeWhxUWhhMFNKNXZUTmZ5?=
 =?utf-8?B?cG5ldVNGclBxZ01vQUxkcVExN3VDeFBHRjNWT0hsUDROZDZ3RFQzMnR6dmVa?=
 =?utf-8?B?UnBwZUhyZ3dRcXJMVGpXLzJUa1ArMUs2VmJ2UytBZzA5c2ZGY3hFN29FUThi?=
 =?utf-8?B?ZXFobE10S3lHNDYzczBzRG80TUNoRUVWZGNSUEVTVFczMFByaDFXaUxUTXpM?=
 =?utf-8?B?QlNhWDhPeFVZUEZFNlVKaTVyZmNneWlXOHRZRDY4Smw0d3V1MEI1ay9hZ3do?=
 =?utf-8?B?TWtPL01XQUpTS0x2NmE1MnhibVl2QWU0bk1LWlkrRzNWaDVFY0hlTnhTQ1Ni?=
 =?utf-8?B?UmxxMlNtaUtlZzdJWUhVUHpRVDFET1dESEdDRjA3RVVZZ3hSMHg0MnlqK1Z5?=
 =?utf-8?B?OFViZjZYeU5sVm4rNGhQcURvbnJGVDd3TEptRzM4cHBxRDNCQSs4VldTV28y?=
 =?utf-8?B?TVBSeTZCbE1QcFRobWwvZGhpc1BXUTRXYzRRY1RlM2lNckpJckdvS3kzc3Bu?=
 =?utf-8?B?UURYZUxTRHRDRk9VTVZhOFd0Q3pVSnUybTBzQ2U4TGQxRUs2aVJGbmF2RzNC?=
 =?utf-8?B?di95SktzT3JYQVoyQ01EdlVBallNckF0RmNKeVRVbXZKVXl3Tjg5M0QxcFhC?=
 =?utf-8?B?WnpBK0dRVTVmb2lmK2Rld05mTGVuNjFINVFBYWx1TUJkUTc4VkJmY2tNalFl?=
 =?utf-8?B?VVVzUE5kR0RzdExQMk0rRkRhWHN0T0ZMVnJTUWZEZlM1Zit5ZlVZTGhubllN?=
 =?utf-8?B?U1Y4ek9MZVdsK29COEFHYmlVdkZOTmpYbGdjcUtRN01QVlVKQkdMTFBMQ2R0?=
 =?utf-8?B?NHFvbEorMTFZbHdxQnlCTzlPeWc3VlBudGtKSEdONWFxMmtIS3h3ZDZGL3Fu?=
 =?utf-8?B?WnQxdVM5dXk5RFZJQTkvNVIxRS9HNS82QmY4d0gzZnpRQVBqMENTYXpyQmk0?=
 =?utf-8?B?WE5CNGtZRW9FL2c4eU83TlpmUW81eVhBaThkRjJBNlJjNHRZUTFXVXBJUWxT?=
 =?utf-8?B?TzVlR2VoUG9JNjRSeGtnZ204M1FQYUtzdGRTVHNSUHZaWm1JTGp3RkVlSkdn?=
 =?utf-8?B?RWN1MWFJMzgza2czMWR5bURyWnhROTNPeWxXdk9mT0UxMnYycWxkTHpaNDUv?=
 =?utf-8?B?S21mMzM1c0FaSUltVWxSQ2xxUWorQWtiOXdwdzFXc2RLUnRqTzBQVndnUXFF?=
 =?utf-8?B?N1dVTzkzMFlxeFUzVmc2NEJsU2NtRlV3SC82TUNSZFplQlFFL3dxN01MS3RJ?=
 =?utf-8?B?R0Nhd2FMVFk0ZWdOOGU2S01iOU4xc1BoUVJVdndqWVVieDcwTlY4eDhWQ0Ro?=
 =?utf-8?B?MWlNVHNOSW1Takl1cGxFVHp4NU5RbFNNWmtjOHNidTZNSW4wQks4TEF3V1E4?=
 =?utf-8?B?VGlaMHVnVmZlTWZ4SFgwcWROUEFEWU1oUmhIVFIxZk9ONjlFVzcyU3JXTGtX?=
 =?utf-8?B?VUxWb1NVbEJmajBteTRZRDRhU29tU0RiYitITlhaR3ZrMTZwS05yYTlzUVlU?=
 =?utf-8?B?aURWVmdBM3hZeGRvMCs2N1VRTVZZeG9ma3pFblRBRzVGTHdLU0dyZmFzL2xQ?=
 =?utf-8?B?M2NzTDdwRkNpVHQ0UnpVejVOUUlFalZBZXplRFo4ME9aM1JDeUdJbm84Qnl2?=
 =?utf-8?B?RXI1S25kems5bXpVVnVsQ0RYdzBDa1FmVjV3U0JUZkdHSFdjRHNFTzZuRnJ4?=
 =?utf-8?B?VDhmZ2dRM0d5VnlvNzZ5MXljMWppZUJ1WlhwN1BnVkFZdmgvaExveE42aGxK?=
 =?utf-8?B?cHBMdjlLSjJyZjdUS1VVVnhkWE9CYkhmREVPYnB5d29ic1RRUTZ4K1Flbm4y?=
 =?utf-8?B?U2pMbWRFM3huUllVM2dVVllhN3NncUp2c29YVW56SmxDN0RYdTFpZ1ZOeVc1?=
 =?utf-8?B?d3lxNnh5RHF2QWVxQnl1cmJZSVdtREQwRnByMi8vSUVmTlN3OHhTTEtnUTVm?=
 =?utf-8?B?YU5QSUxEZDZKbkoydkhuUmlsbUdFb0pLRVhzU0xVekRLTUo5Ky83N0IyWHQx?=
 =?utf-8?B?WWZha0ljVEd5OFUzSmRidGI0RjdIcjJVNEh0YzgremRJTnhQdWhvSFhOTEJs?=
 =?utf-8?B?enF0bjdiZlVjdVlKNEpWSS9qV2gxSG5QaUdMdGNoRm5IVkNWYkhrQU1wS0tT?=
 =?utf-8?B?WHFOMmYwRGx1anFiaEg2K2RXRE5tOWZBZHhkQ1hGTkV3Uzl5aS9idz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4140A962E28E4145A71A7FF0B11BCD1E@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cf9b737-8606-481a-7626-08df507ef3e5
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 14:17:09.6975
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ipkK48QM+Woofa2OmCQ+mErwiApULFp4Gp6naavy42mZdyacnGkmHZhsw8YZL164btmrPLBB/4NFj3sIV0amVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4288
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: B9DF214000F
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 1xpzxogydcikhrbuwnu85mnyzzseu7mp
X-HE-Tag: 1796221037-905886
X-HE-Meta: U2FsdGVkX19vlS68InoIOoefa5PnqAKrBrYlTUFNclV3ql7QAcUgHsaxWNhGLTqc3Gq3NpWjtZ4wIHhcHgMZf3p4LibSc/nFKh4vCl79O/mCz/K9KxPzk/951kToKo9m3cXQt4JXaGUEcKpHIqJK8YHwkx/MwPH6v9UQy/TZB/kJJFouJ5+wSTgftFKLiH+vN6CsIF8afC7mebS0DAL3ZN7o13E6ccNe3pULQcUXwdb+j8JDAC6cUlIeqAj8tE0fqzRPrziSRcAagjQDJ9OyGlI028siF/Aj4Jfwuj+kr3wGd0CnO/skrJbgozdh+ahNyoKczqoteB/iT+JqaX/8KJlOcB1/D81EGJUUUu3kiBR+0K9YFlk7oyGzu8dBK0mB6xtjY/gmyKmb5pgDDjxywgSARgFJJgFtCsCoggu1FX/9JVBK2zH9Wx5uC7wPqXR9pJyDVMtyuVaTeLTUBDmDtDDHZVWq3nK2L7a18x6I0CwOGhavNT617Wjq7O87qpcafrVLjYrwxqiYw7B4rQZO27SlUS+HPZjesqljThk6kv3D6J43aC8hltm/otW7ZycTKPNqUD7dD7bY7PCK4MWTZfO15+IJRPM8VIEqrQPG/ve7Uh3komb0CtWmrDtN6Jv//msFeFSbtr3lP4wD5SdNrLMECs38d6N2ZKr+Fx2KK9qrvd/Gwj2FNOzyWc6ULDdAHo+hR+9m0yuPSnuoKRjkXDNzVm4yqqP6/evDEijigTaYKcNJT0sL6Z8ZnZKEhoa2DBs4XzgpCVyU9w2gCQjhfKYQfXHhGUPD2eK71DLHgrZfvpwPQ1SqWl+NXCiWPBkPWZ1MmRy9T9L6GQSw1SO0yAEJLIQ5p/mvAi1Nfs94Gx0PP8Ki3FnqiK/keD9g/BcweZy5S+ceGSTBX4DY3Fio0KoEduQamuSw1runLEmFVt2pBJVeMOmkxdMjvVW7vpEQdeuCIgmlBDxW2Djl7ij
 YhBL4a8N
 FApysNlP33d2PTfhC6Uj1zJvXGgLg+jkWHGlj9+T6Btxyf67iHM2KlvxdvYt1/QY6CPvZyjJicyVwlE8VKRoT2IMeO4kdLb6LEzcQy2igP717DRtsAoSIIXnBAi90tDr4+TdoZ09vBGspiID0IakUE2rAJU6n/pAp/bYkXBD59KdN0gEcULLLx8JtRtQRWJylPLNAtPc82k1SiJEmxsQ/I3e7h8hScWk07mxi8Nl3tl2agAfevHr0LBKuB5An2qpGf6FIi9UXx2OXRPlZbLuSVJrgNhfZo6bRlEp2FO8xS5mJny/NziVecIKBGBDraEHl3ooyV3bpeDxpiLLcRA/zp2d0PasKQ3KVt97tirKlppYABuKSGajjkPyXaYFIyrZR7ViaIS62quiaQLD9ADz6kCoQdl87Ir+sT1ykLcXyz/8kXh3mUKhZ7M7p/+MXg8y9veDnrjaW+sgt6Hu9S1sfd+gX1M89AuYzGEGT20+aeX3jWk2mlewskc06Z/7q1goCx5JODHv5OxSylCXq/oOR+dzIxwy6bKZIGe+wDzKwVmdZyCXThBPkZ716mMzbdt4CN1TnisuQyENINqucyUoJxN7L1jiAk8CR6fYDqOP0tBCMj7bJyIuCPJBfh9tcu2BTYEXVDHrhadVN+UgincN5WEbcw/OnfKMwou5Pgay10BRoeJx8xoll7yFY77Qru3TUdomwYlJlVa8ubleoeqNY2gpOI1zEOyA/e0nKf1vmUzARtjkZaK/uCsVI0kOHhh04lBpV+jcnTmkhTBLJC4j46t1SsBCg3ODwk9E48S+gbUNKAnvckhRBa+897hXDmHWsiVxhODvBiFJKBBXwzpRWCk5ktvb2nXdP6pbEq6CKwhIhoiZ/ljnWMrg+EInuhWXGCuVc5hzQ9raAVgW9eUyK29iuYYv1NSs2pCFM96sE85gR21K+7xwclbpOVA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDEyOjAzICswMTAwLCBEYXZpZCBIaWxkZW5icmFuZCAoQXJt
KSB3cm90ZToNCj4gT24gMTEvMjYvMjYgMTA6NTMsIFNoaXZhbmsgR2FyZyB3cm90ZToNCj4gPiB0
cnlfdG9fbWlncmF0ZV9vbmUoKSBpbnRlcmxlYXZlcyBodWdldGxiIHNwZWNpYWwgaGFuZGxpbmcg
dGhyb3VnaCB0aGUNCj4gPiByZWd1bGFyIFBURS9QTUQgbWlncmF0aW9uIHBhdGggd2l0aCBmb2xp
b190ZXN0X2h1Z2V0bGIoKSBjaGVja3MNCj4gPiBzY2F0dGVyZWQgYWNyb3NzIHRoZSB3YWxrLiBT
aW1wbGlmeSB0aGlzIGJ5IG1vdmluZyBodWdldGxiIGhhbmRsaW5nDQo+ID4gaW50byBpdHMgb3du
IHJtYXBfb25lIGNhbGxiYWNrLCB0cnlfdG9fbWlncmF0ZV9odWdldGxiX29uZSgpLg0KPiA+IA0K
PiA+IEZldyBtaW5vciBjaGFuZ2VzOg0KPiA+IC0gU2luY2UgaHVnZXRsYiB1c2VzIHNlcGFyYXRl
IGNvdW50ZXJzLCB1cGRhdGVfaGl3YXRlcl9yc3MoKSBpcyBub3QNCj4gPiBuZWVkZWQgZm9yIGh1
Z2V0bGIgcGF0aC4gQWxzbywgdXNlIGh1Z2VfcHRlX2RpcnR5IGluc3RlYWQgb2YgcHRlX2RpcnR5
DQo+ID4gLSBObyBQVk1XX1NZTkMgZmxhZyBpcyBuZWVkZWQgZm9yIGh1Z2V0bGINCj4gPiAtIGh1
Z2V0bGIgZm9saW8gaGFzIHNpbmdsZSBtYXBwaW5nIHBlciBWTUEsIHNvIG5vIGxvb3AgaXMgbmVl
ZGVkLg0KPiA+IC0gQ29udmVydCBWTV9CVUdfT04gdG8gVk1fV0FSTl9PTl9PTkNFIGFuZCBub3Qg
dXNlIGlycmVsZXZhbnQgV0FSTiBjaGVjay4NCj4gPiANCj4gPiBTaWduZWQtb2ZmLWJ5OiBTaGl2
YW5rIEdhcmcgPHNoaXZhbmtnQGFtZC5jb20+DQo+ID4gLS0tDQo+ID4gIG1tL3JtYXAuYyB8IDI1
MSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLQ0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMTQ0IGluc2VydGlvbnMoKyksIDEwNyBkZWxl
dGlvbnMoLSkNCj4gPiANCj4gPiBkaWZmIC0tZ2l0IGEvbW0vcm1hcC5jIGIvbW0vcm1hcC5jDQo+
ID4gaW5kZXggMzA0NTgxODU2ZDY3Li5mZTg3ZGYwNmZhMDYgMTAwNjQ0DQo+ID4gLS0tIGEvbW0v
cm1hcC5jDQo+ID4gKysrIGIvbW0vcm1hcC5jDQo+ID4gQEAgLTI1NTMsNiArMjU1MywxMzggQEAg
c3RhdGljIHB0ZV90IG1ha2VfbWlncmF0aW9uX3B0ZShzdHJ1Y3QgcGFnZSAqcGFnZSwgcHRlX3Qg
cHRldmFsLA0KPiA+ICAJcmV0dXJuIHN3cF9wdGU7DQo+ID4gIH0NCj4gPiAgDQo+ID4gKy8qDQo+
ID4gKyAqIFJlcGxhY2UgdGhlIGh1Z2V0bGIgcGFnZSB0YWJsZSBtYXBwaW5nIGZvciBmb2xpbyB3
aXRoIG1pZ3JhdGlvbiBlbnRyaWVzLg0KPiA+ICsgKg0KPiA+ICsgKiBAYXJnOiBlbnVtIHR0dV9m
bGFncyB3aWxsIGJlIHBhc3NlZCB0byB0aGlzIGFyZ3VtZW50Lg0KPiA+ICsgKi8NCj4gPiArc3Rh
dGljIGJvb2wgdHJ5X3RvX21pZ3JhdGVfaHVnZXRsYl9vbmUoc3RydWN0IGZvbGlvICpmb2xpbywN
Cj4gPiArCQlzdHJ1Y3Qgdm1fYXJlYV9zdHJ1Y3QgKnZtYSwgdW5zaWduZWQgbG9uZyBhZGRyZXNz
LCB2b2lkICphcmcpDQo+ID4gK3sNCj4gPiArCWNvbnN0IHVuc2lnbmVkIGxvbmcgaHN6ID0gaHVn
ZV9wYWdlX3NpemUoaHN0YXRlX3ZtYSh2bWEpKTsNCj4gPiArCURFRklORV9GT0xJT19WTUFfV0FM
Syhwdm13LCBmb2xpbywgdm1hLCBhZGRyZXNzLCAwKTsNCj4gPiArCWVudW0gdHR1X2ZsYWdzIGZs
YWdzID0gKGVudW0gdHR1X2ZsYWdzKShsb25nKWFyZzsNCj4gPiArCWJvb2wgYW5vbl9leGNsdXNp
dmUsIHdyaXRhYmxlLCByZXQgPSB0cnVlOw0KPiA+ICsJYm9vbCBhbm9uID0gZm9saW9fdGVzdF9h
bm9uKGZvbGlvKTsNCj4gPiArCXN0cnVjdCBtbV9zdHJ1Y3QgKm1tID0gdm1hLT52bV9tbTsNCj4g
PiArCXN0cnVjdCBtbXVfbm90aWZpZXJfcmFuZ2UgcmFuZ2U7DQo+ID4gKwl1bnNpZ25lZCBsb25n
IHBmbjsNCj4gPiArCXN0cnVjdCBwYWdlICpwYWdlOw0KPiA+ICsJcHRlX3QgcHRldmFsOw0KPiA+
ICsNCj4gPiArCXJhbmdlLmVuZCA9IHZtYV9hZGRyZXNzX2VuZCgmcHZtdyk7DQo+ID4gKwltbXVf
bm90aWZpZXJfcmFuZ2VfaW5pdCgmcmFuZ2UsIE1NVV9OT1RJRllfQ0xFQVIsIDAsIHZtYS0+dm1f
bW0sDQo+ID4gKwkJCQlhZGRyZXNzLCByYW5nZS5lbmQpOw0KPiA+ICsJLyogSWYgc2hhcmluZyBp
cyBwb3NzaWJsZSwgc3RhcnQgYW5kIGVuZCB3aWxsIGJlIGFkanVzdGVkIGFjY29yZGluZ2x5LiAq
Lw0KPiA+ICsJYWRqdXN0X3JhbmdlX2lmX3BtZF9zaGFyaW5nX3Bvc3NpYmxlKHZtYSwgJnJhbmdl
LnN0YXJ0LCAmcmFuZ2UuZW5kKTsNCj4gPiArCW1tdV9ub3RpZmllcl9pbnZhbGlkYXRlX3Jhbmdl
X3N0YXJ0KCZyYW5nZSk7DQo+ID4gKw0KPiA+ICsJLyogVGhlcmUgaXMgb25seSBhIHNpbmdsZSBt
YXBwaW5nIGluIGEgVk1BLiAqLw0KPiA+ICsJaWYgKCFwYWdlX3ZtYV9tYXBwZWRfd2FsaygmcHZt
dykpDQo+ID4gKwkJZ290byByYW5nZV9lbmQ7DQo+ID4gKw0KPiA+ICsJYWRkcmVzcyA9IHB2bXcu
YWRkcmVzczsNCj4gPiArCXB0ZXZhbCA9IGh1Z2VfcHRlcF9nZXQobW0sIGFkZHJlc3MsIHB2bXcu
cHRlKTsNCj4gPiArCWlmIChsaWtlbHkocHRlX3ByZXNlbnQocHRldmFsKSkpDQo+ID4gKwkJcGZu
ID0gcHRlX3BmbihwdGV2YWwpOw0KPiA+ICsJZWxzZQ0KPiA+ICsJCXBmbiA9IHNvZnRsZWFmX3Rv
X3Bmbihzb2Z0bGVhZl9mcm9tX3B0ZShwdGV2YWwpKTsNCj4gDQo+IERvIHdlIGhhdmUgc3VjaCBh
IGNhc2UgZm9yIGh1Z2V0bGI/DQo+IA0KPiANCj4gPiArDQo+ID4gKwlwYWdlID0gZm9saW9fcGFn
ZShmb2xpbywgcGZuIC0gZm9saW9fcGZuKGZvbGlvKSk7DQo+IA0KPiBIb3cgY2FuIHdlIGV2ZXIg
bm90IGJlIGF0IHRoZSBoZWFkIHBhZ2UuDQo+IA0KPiANCj4gTGlrZWx5LCBtb3N0IG9mIHRoaXMg
c291bGQgYmUgdmVyeSBzaW1pbGFyIHRvIHdoYXQgd2UgaGF2ZSBpbg0KPiB0cnlfdG9fdW5tYXBf
cG9pc29uZWRfaHVnZXRsYl9vbmUoKS4NCj4gDQoNCkFncmVlZC4gU28gSSBjYW4gZGlyZWN0bHkg
dXNlIGZvbGlvX3BhZ2UoZm9saW8sIDApIG9yICZmb2xpby0+cGFnZS4NCg0KdHJ5X3RvX3VubWFw
X3BvaXNvbmVkX2h1Z2V0bGJfb25lKCkgY292ZXJzIGJvdGggY2FzZSB3aXRoIHRoaXMNCglWTV9X
QVJOX09OX09OQ0UoIXB0ZV9wcmVzZW50KHB0ZXZhbCkpOw0KCVZNX1dBUk5fT05fT05DRShwdGVf
cGZuKHB0ZXZhbCkgIT0gZm9saW9fcGZuKGZvbGlvKSk7DQo+IA0KPiBXaGljaCByYWlzZXMgdGhl
IHF1ZXN0aW9uIGlmIHdlIGNhbiB1bmlmeSBzb21lIHN0dWZmIHRoZXJlIGluc3RlYWQ/IEl0J3Mg
KmEgbG90Kg0KPiBvZiBjb2RlIGR1cGxpY2F0aW9uLg0KPiANCj4gSnVzdCBuZWVkIHRvIHRlYWNo
IHRyeV90b191bm1hcF9wb2lzb25lZF9odWdldGxiX29uZSgpIHRvIGluc2VydCBtaWdyYXRpb24N
Cj4gZW50cmllcyB3aGVuIGFza2VkLg0KPiANCj4gU291bmRzIHJlYXNvbmFibGU/DQoNCnllcywg
bWFrZXMgc2Vuc2UuIEknbGwgZG8gdGhpcyBpbiBWNC4NClRoYW5rcyBmb3Igc3VnZ2VzdGlvbi4N
Cg0KQmVzdCByZWdhcmRzLA0KU2hpdmFuaw0K

