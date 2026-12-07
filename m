Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 717E4606A338
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2NiLWB4j
Received: by kanga.kvack.org (Postfix)
	id 822316B00EF; Mon,  7 Dec 2026 04:48:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FA1D6B05B0; Mon,  7 Dec 2026 04:48:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C1F26B05B2; Mon,  7 Dec 2026 04:48:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 179AA6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:48:38 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E199CA093E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:48:36 +0000 (UTC)
X-FDA: 85516712232.07.E418EE8
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012003.outbound.protection.outlook.com [40.93.195.3])
	by imf22.hostedemail.com (Postfix) with ESMTP id AA975C0003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:48:33 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=2NiLWB4j;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf22.hostedemail.com: domain of shivankg@amd.com designates 40.93.195.3 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796636914;
	b=pgtz0C5pB43v/QgbMjKX/U8VmsN2p1j6t8wXOn1/c4FHL1vJy/DrF9dfMqSdeqalNGsg+5
	fK/II/+Hhcy2eOHvp4HSWhNqv/7lTlUk82i2cq1fnZwMCbQxKZ3RKxsmTAPaX+kb0seC0q
	XwWlM0AVzb4cNOnddy9477sfw7C5Bp4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796636914;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y+QGPcqYwgKJs+sVvrBXZVHDSqxZ5e3b3UVmzoThpWc=;
	b=IGJIjbVv3/beKsUt8o5XhRoa0FW9/YVWDFE2bvcCt2wQpx8Tlruv7I+x3cN7+j7CjhrPYu
	431pPHUWZpnY6z7yQhPoD50klmmbvCo6Lxnq1oU5v1es61hPoVUMoeLQN8NN8ZK7HMy9nD
	BzbN192BwtydgFtlL6lw7hp0f1qYK0s=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=2NiLWB4j;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf22.hostedemail.com: domain of shivankg@amd.com designates 40.93.195.3 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ltro5vHedlb/0bmBb11BJY9zkLOS+AEnTxu2empCJYJnN5b3En1K+0qj2XuV8KLZEKp0r8JqH4pXhqN8TiwNcUFrTFnsgyuXvvvZCx8mYpjScgK54qh5BZn1j5+dqbdRJfFZh3KkPn6gPuTYKyYF9FAvfamDy9hD5qriKHrihZFf0iiCP2q/ZDKvlPZl7Qq/d9tKt5oMITM1dR+UEjI6DX7vOHbR76EIKx5QAgRIolDB3GJBDTDa4mg7zSYA5zFRvn5+7oAx2Q/r7RFyMFhojGB9brAdfqqh0l8QpQBsOP0XEcymV6n9bPgffr7HzB7zElFQWVap7efgb7DJvRephA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y+QGPcqYwgKJs+sVvrBXZVHDSqxZ5e3b3UVmzoThpWc=;
 b=qsY3qlIdRQZBWAHJAF978WU39gBcLDeTAA+gmvP0ThAOH6EG4GY42G8QW96Xn0TL8jcYuir7h98ksOqzYWO3wx8t6GWZbGePgWX0fpBkwZ2IKNXDzz/gDOvlrCfamXTgFNxYc2iHpM7BPj72bZt8qDAN1Tmc0vJTPI2ul7MJTAwDDiU81sykPOYcpQ2wslQVicyGVEar2YeVG7c+RqI/tLAkqacEYkDYzx3nuvFwtFntC2Fyf+so0KsGvZ5ZpBBQ6WEPlCPE2XnbNdkzQLMUF1ILxZyfkEgtceMZKxStd4ANeZQ1kZemUFqGE1sXE9AgcDNguCs/0vReXEC8IUvkvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y+QGPcqYwgKJs+sVvrBXZVHDSqxZ5e3b3UVmzoThpWc=;
 b=2NiLWB4jWtPMOkGluZtcya2HKBlvqvx1p2xF/QXNgoEj561sxCff3/Z4xnCdiKpV1nStfBiE5xs0n/Ezm36ADnUqz8/iSQ86qm4oT5ZRfeCT2s5w5AFfedarQV51puEwCx2Y6Nixeg3CmAkXqiEg/VKmarGLDtOOdeo60BM888A=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by PH7PR12MB6490.namprd12.prod.outlook.com (2603:10b6:510:1f5::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:48:27 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:48:27 +0000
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
Subject: Re: [RFC PATCH 05/10] mm/migrate: give hugetlb its own bit for the
 content-copied marker
Thread-Topic: [RFC PATCH 05/10] mm/migrate: give hugetlb its own bit for the
 content-copied marker
Thread-Index: AQHdgZ75W62v08feSkKB27fV+vgaqrdRXPcA
Date: Mon, 7 Dec 2026 09:48:27 +0000
Message-ID: <00b9d8eaa76ebe0b20a4f06ff2fa089c957dc782.camel@amd.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
	 <20261201141259.2124188-6-daniel1.byrne@intel.com>
In-Reply-To: <20261201141259.2124188-6-daniel1.byrne@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|PH7PR12MB6490:EE_
x-ms-office365-filtering-correlation-id: 2d699a5f-b3e6-422d-6fc7-08df54473e59
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|5023799004|11063799006|4143699003;
x-microsoft-antispam-message-info:
 EC+jS2AGIWIyLZzFxe47RYLiVmY7cm0I9Quy5lzGloTIP8It7SIn12iiewJqxKhXwCiNoHJFXydKusnEGrx/PhDC1PL6Hmtqe7ZIDmHick98A7b2NJdsJQBRGmKLLGn1nnv/8kYmu9eYWi5TDOY1T17kberzn3mp0WG84mIFbtOst494MAMiulTUiHNBZOd6XMp0PCJxPPWfI5mYkzDDvfghgqDMdFlfPWHgdsANz6r2GAo8dtXAPUiv4ai+Eb2/wAHQgnR5T4+5/b6oM5XQXOprd90oQOC2qfCKEaUkYonwtoKSQ9SDvZKr7104wlBiSOOMbqAItBCey5jERJJZoyFoThaTTO4n0LsGAtpOSE/HMkOe/cpZSsul5YaSfaLZDwbbdcp0V9Y1IsjXSjA0ZvvcjqyNrVQyT5AOxJNxSOYzpen8ie5jBQW/RRGTKUAIp+u0ZLgueT0sl9Hf5p+hl3xpqhwYWbNsk0josUswDnZQbsD9QObKQZzQfsm4Kz/PlwCGmbiE52lidiYg8JJUdnAFj1j08vtUxVDKaoleOEpWqguSg8IpVyKLqvClKItm0ykn8RXdnxhOoD4glfxcui9Qf9G1lS4hq8H0aLeoxiif8Ym9cecswg058YcLFcAvInzPYMXU47yTnQIhDJfYYQeTgyMKkMk2CDP1xuwjIQi33iasIeT6Jg+A1vlzXeRO6lkBmxhy8gjEMUDRNufV2+z0SSzUu38odckRS76osBw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SzdOQkN0Z2pFN05HTlIvMEsyRnA2eUpseW12NmJmVkR3bDNyeDJmQlduY3RE?=
 =?utf-8?B?NEJOSittSDExdndWMlBLUGtuTU1rckJJeVRoS1JKK20xM3BuemRiUEVBR3RV?=
 =?utf-8?B?U0ZNYzJVQWFCazFFdmJJUWNKNTltTU1tdytPaklxcTk4SWtlRnpPdGdvaEZN?=
 =?utf-8?B?bHVsNTZEa0dkWmNVTVk4V0VzQkllZUNvZVdmSG9ON0JEQnRMbkhSVzBYYXlM?=
 =?utf-8?B?Z3d0UTU5QzhzamRMTXZEeFJhNEVsTnZXZVV4bmFHZi9KMFFwL2lHYjFUSjBJ?=
 =?utf-8?B?eXJQRE1VazQyMEhkSTR1NktGRURsUEMwK01DQ1lpN24rcVkydGVQY2dCbWhG?=
 =?utf-8?B?eTNmTkhHRSt4SmxpREJ4aHVGRmxycHVveWlsSTIxSmQ1SzgwWFRvMFZ5amJF?=
 =?utf-8?B?MkxLZnlMSkRtQy9wMkNseE12Mjd0MFg0c09KMmJ5UzlQaWJSb05TNU5BcnBn?=
 =?utf-8?B?b2Q5L3Rrd2pyYTkyQ0M3N2JXRUE3YlBDNk12dnVpVnQ0b2dHM2wwSDdqK3Zq?=
 =?utf-8?B?LzdmMXZDL1REWVlDL2ZBb2NxMmp4ZnN0RmxVMkEvRThYU3ZRdHhGa29BZDJS?=
 =?utf-8?B?N1U4M2p0QnRDWFQ0aW1ENWlmT3VtRURHaXArTFNxelVaOTM0LzhCVnRCNUZW?=
 =?utf-8?B?bDZOMGlMRE1YaTYxV0N5YVgxdGNWbDRvWndqbzVqYTZtZDFKT2JrNnlYcEl0?=
 =?utf-8?B?NG9CRzc3aGN4VnkwTlFsZVI1a1R5M0RBeDNhWEZtck5wZHNORjhJTXlrYjAr?=
 =?utf-8?B?RGducFRwSnRiYSs1amdERXV5anR2cDJ1cXpjMkZtc2NxYks1VDVCVDRxWGQx?=
 =?utf-8?B?WStCcUJvMG5Xd0RDSU9mYzZaNFhBcmJvajliMndTUGR2TEtneGpRSjhYNWxM?=
 =?utf-8?B?dGF3dGJ1T3VnQmtMV054Qmsxb0duOGcrekZwUnhKeHNTdkFDNzYrQXBuZUpL?=
 =?utf-8?B?TDZqTHIrSi9zbEFEOG56OHFXV1prcUJYSzRCTzA0aFpoWWNhOTVXbmhzWEpU?=
 =?utf-8?B?RHZiZDFTT0xFQno4MkE4L1k5WU5BWTVtYkJ0aTRBYTJtN0ZWUno0U0prVWFt?=
 =?utf-8?B?L25LYTVENndjSER4ZzZrenlXT1BmTzlVWitRUmFSL3B2NXRhNUtjRVVyZXBX?=
 =?utf-8?B?bm9HMHA2R2s4QlVKU2hoUU5QMVRDdTVmYXNqRTdRTWxzdEJWaSsrZmpJalVZ?=
 =?utf-8?B?Ly9VY1RvdE05d2lDKzlxM2Q5bE9JMXRWRTUwVVJnVFhKUHBNdSt1a0xvbmtr?=
 =?utf-8?B?UDV0cUFvZVNuSkxkOEpCSGRpVVJKUmt2TzlWMWlFMjJZN1lsWE9DcU96dHRq?=
 =?utf-8?B?OU9UOXhFb0IvOVBFRkx2QmliQ3pwMGo5MVFIRG16K3AwQkx1YzFqdU5sS0dN?=
 =?utf-8?B?WGdZbW13MC8zSS8wcjRvWG5jVmU2WVRWaE0weEErMGk4MHdXWkdlaVVVbk1a?=
 =?utf-8?B?Z2pxSkRFay9wVGRtaS9MN2RKVzh4bFJjRzc5YWw3SXlXUWtEQ3AvWEVWNmFi?=
 =?utf-8?B?VFB3Z0RXS21EeVdVNUdKRjhXZVdDbnJCMnBjSnA5ZkptMG1LbUNKMkZKVHBI?=
 =?utf-8?B?WkNZeTJYUG95UkJ6VUJNWEdTdlB6T20yMExUS3hOQ0RnV1c4K05lenk3WVBH?=
 =?utf-8?B?S0FQQmdvVkhPaXVGNjBTVWR6VlZDc1RZdmI4NjFKYW5JMGd2MzhGTndzZHNp?=
 =?utf-8?B?Y3VyQUZCWU03WURtdGtkMlZDYjlFZzBObTRtNndDT2xtM01yRFk2SGYwK1g2?=
 =?utf-8?B?cXdJandLV1pMdVpQTzR3ZzhSNW15M0J3cldkZnFzQTRPUzV0RWFlWTJXWmxG?=
 =?utf-8?B?VlBoVk9ZQzZ2QU5RblVJcGNjamFNUXl3UXVKMzByMkErUEhsaDk5dnoyQ1V6?=
 =?utf-8?B?NnhYM3BJYzFnMHVGaFlEOEM5MjdlWGE3d1VNYm92VzNFMVpGSFJvZ0VWeVNt?=
 =?utf-8?B?WC9rTyt6STM4SlN3RUFMZGJMelRJYUlSTUw3akhqQW9kb25RUmVSUEhYWHQ2?=
 =?utf-8?B?a0s0YXVXMkwwd0srZzAyV2dzK2dCVnFMUXRabmRxVnhxYjlMdkpaZGV4bXhk?=
 =?utf-8?B?RVc2cUpOTzRtTktBb0hkMVYyOVprZFhvOG5MVmhTempwdCtRdTFZTC9sSWl2?=
 =?utf-8?B?Y1RDRE0wS01iSGZVbE5RK2JYSGZEYmRGYmdXOWlxZXdrSllKajBvdnlDMFk1?=
 =?utf-8?B?ODlpUDZXcURHNHVDaUh4cUhoSG9NZG5uMWVzK1NFZGdkcW5HR3pHMmpBNzly?=
 =?utf-8?B?UC9OTkRuaWZKeWQwK01rR2VOc2RYb0JmYmQ4ejdXKzZsZzZVZ2xhcXVnWWFM?=
 =?utf-8?B?OUJNOVIxWk94dlZEZWdmNTliSEtKMWM4TnJqekx5ZFdmdFl6Tm5Udz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9D4B1601A3EFF44B828D54CCA33CB26F@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d699a5f-b3e6-422d-6fc7-08df54473e59
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 09:48:27.5336
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: voTStc9NmFbtzTfvBTl7THaIKrBd2huvhzN+wnm4+a3TBA7k3OGplFAZOwrH1wtXd979EpC+v5FJZ6XjDavx1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6490
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: z9h8m53r6fbcr9ffawmf6zkwdptiyebk
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AA975C0003
X-HE-Tag: 1796636913-399240
X-HE-Meta: U2FsdGVkX190T92l/uZiTssYTHNpHtNhEtMusvkAbqHA8jzuAtvZ0UXnhb32arx47QUdKq8Mb5oc/6vIBY+h1gE5P+OVYqlMrp1j1Jo/j3kmqaD/IAubpZIKJd1FklG+ShUB+iR4cwAZNHMzEa2UbgzRRJMq1MC4YJjWeUHob8yO0oTwtiSDUsNitsX020r95c0qm8LLFnrRFUfmoDSdDKuXGRoRyC5W3LCd1c6s8IT7n4MRMu98tRvZIou6+grZzTOQtiCRByrycctIlydkKRWYqou2tp2sm2IlJRakipzj0ysLRHYxkQgTLdAvnHzli56upUlg8AIuAdqSgE3LOh08KGjxFqw3ztmVr6MBU9ulhGljXJArkcsAITqInyejr1r1dvFAw8j3jU6NEfn4puaBuOKe6G5hXg6O9iiXDR2FAk9yrkHhLMcB2EaDkBPwtVo0hQeo6kuLzkQeKOJnvIMhOc9TzqJVQQmk30sGe4vIuQta0aw1hICWuX09w2BLCyXmeNTqN2iTxFq6a2WvPdCx98u+fAgiVAkf66T900bPs8oDFHSPQ9EmmW8+Yzp11//GI3GNZMBBovp0uEqFXmvOYiMI8fGn5veu2KHSg/VxChB7Z6onJByu9nVZz+NIiGVS6e8bZO3aD2dkaIYePJaQ2AQD/Lghwy+DXvbOcc2kMGQmBGFklXJHc+qr6lzjNdMRapamZ7CKkQKojOAEEKb9l8ZQC7jvXuY62zRPxBRELHVchheRI6HuR32h3mNb7nVadMQNxdesPiXnzJQqDqHUjBn1AG1BXItLHyjne7JsU3M84t/7ZjMIGTRz/K+HKs6VVSruPeX1zJQUelKYfc4dSrl/+hL6UDqVpABW6dxBvbPjMhcH0hK+WCXbcuaJpZ5p9hJC4UOkVHDo+3qLKiEDUWQV+/XpSyKMsNaxdaOu9nS+ozvD3bBjj/E4DHh6IY9llrjUtcGS53RspnN
 hqZ/8JRx
 JPJli7TKBLpvQQbFrid+zg1FZXTSwmkQxS128pHQYSMgDahNKfqYUr+0yL5xYGqyLla1y6OUcg9/wv4Jn25C7ejg6DwByXaOGVtkxYDmrwIGfC5toYRbQsUqNseKIZuYZ4tyvcPA3beqv75Eo6SiN25KQ86c7M3wngSeli7oeEjN7+4bABWA1oPSsl3HmDVjPXU4ugM7wGDKYGA4Jif5TIh53uKy1kZeh4cNOMmhNN7WAwxCPltd5dKbOf/nHHCKg7Ndq0AsArFUI5wJoo9K2b36XPfYBD6F5xMq5vq4P4CWb94qkdztkP9J6/z+qP1bvUqNhPB5rmBxEqnvlZXMrXhwZRb5e63IR4i4FDKx2B6clGlG59oN0FBKeqL+rHZI3Fuealh69oIL0q4HpLE97PtBIVePyCQ6kyk2K/es11CjkQupi7+N9G/kkWcprp0QDr5XmZv6r8TbD7Dav8Akw53ANy4FR7LTPsFk+q0sMVnfUObFXCDhzZ+ENTwA32h29vyXc+GDIRA36AkgFesryi4hfFvErsomrXQ4A4PhDzyYlcKlFLjPnjB0GUBZSZyje8dIjDEzoj87iVTmWBYMyIQE6L1XXwhQNHizIHmVgxLLY7nSs7cE3pmeyWGZUBqNeImZXC0wgWFKeOCwLsLxFl9j9WMAisWrgk0SNj+Pplhj5FIk3nOX8NHyvh2FajREJe80q79pI7caVVw6/MRj0gBDzaQ9xL+go6eUyQGJxIFuagdWffphmB6robIZLsnNv82gxxvN3lCyLq9eKcGcECSKefBwPdZAsFopaH+jHHLFVXKQ8MiakbJ8CdhyArGRrJXseynCB7hZ+KKz4VB0LJOjKQaV++kX5xnIAJFE0D7fwTrMiOlh6OdqPDFlaVpq6j5+XAy3d5WX4nTA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDA2OjEyIC0wODAwLCBEYW5pZWwgQnlybmUgd3JvdGU6DQo+
IEZPTElPX0NPTlRFTlRfQ09QSUVEIGlzIEJJVCgyKSBvZiBkc3QtPm1pZ3JhdGVfaW5mbywgd2hp
Y2ggYWxpYXNlcw0KPiBmb2xpby0+cHJpdmF0ZS4gT24gYSBodWdldGxiIGZvbGlvIHRoYXQgd29y
ZCBob2xkcyBodWdldGxiJ3Mgb3duIGZsYWdzLA0KPiBhbmQgYml0IDIgaXMgSFBHX3RlbXBvcmFy
eS4gQSBzdXJwbHVzIGh1Z2V0bGIgZGVzdGluYXRpb24gaGFzIGl0IHNldCwgc28NCj4gX19taWdy
YXRlX2ZvbGlvKCkgcmVhZHMgdGhlIGRlc3RpbmF0aW9uIGFzIGFscmVhZHkgY29waWVkLCBza2lw
cyB0aGUNCj4gY29weSBhbmQgY2xlYXJzIHRoZSBmbGFnLiBUaGUgZGF0YSBvZiB0aGUgc291cmNl
IGZvbGlvIGlzIGxvc3QuDQo+IA0KPiBHaXZlIHRoZSBtYXJrZXIgYSBiaXQgb2YgaXRzIG93biBv
biBhIGh1Z2V0bGIgZm9saW8uIEhQR19DT05URU5UX0NPUElFRA0KPiBpcyB0aGUgdG9wIGJpdCBv
ZiB0aGUgZmxhZyB3b3JkLCB3aGljaCBodWdldGxiIGRvZXMgbm90IHVzZSwgYW5kIGENCj4gQlVJ
TERfQlVHX09OIGtlZXBzIGl0IGFib3ZlIHRoZSBmbGFncyBodWdldGxiIGRlZmluZXMuIEl0IGlz
IHNldCBhbmQNCj4gY2xlYXJlZCB3aXRoIHRoZSBhdG9taWMgYml0IG9wZXJhdGlvbnMgdGhhdCBo
dWdldGxiIHVzZXMgZm9yIGl0cyBmbGFncy4NCj4gDQo+IFNldCBhbmQgY29uc3VtZSB0aGUgbWFy
a2VyIHRocm91Z2ggZm9saW9fc2V0X21pZ3JhdGVfY29waWVkKCkgYW5kDQo+IGZvbGlvX3Rlc3Rf
Y2xlYXJfbWlncmF0ZV9jb3BpZWQoKSwgd2hpY2ggcGljayB0aGUgZW5jb2RpbmcgYnkgdGhlIHR5
cGUNCj4gb2YgdGhlIGZvbGlvLCBhbmQgdXNlIHRoZW0gaW4gdGhlIGJhdGNoIHBhdGggYW5kIGlu
IGRjYm0uDQo+IG1pZ3JhdGVfaHVnZV9wYWdlX21vdmVfbWFwcGluZygpIGNvbnN1bWVzIHRoZSBt
YXJrZXIgYXMgd2VsbC4gTm90aGluZw0KPiBtYXJrcyBhIGh1Z2V0bGIgZGVzdGluYXRpb24geWV0
LCBzbyB0aGlzIG9ubHkga2VlcHMgYSBiYXRjaGVkIGh1Z2V0bGINCj4gY29weSBmcm9tIG5lZWRp
bmcgYW5vdGhlciBjaGFuZ2UgdGhlcmUuDQo+IA0KPiBUaGlzIGlzIGEgZml4IHRvICJtbS9taWdy
YXRlOiBza2lwIGRhdGEgY29weSBmb3IgYWxyZWFkeS1jb3BpZWQgZm9saW9zIg0KPiBhbmQgaXMg
bWVhbnQgdG8gYmUgZm9sZGVkIGludG8gaXQuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBEYW5pZWwg
QnlybmUgPGRhbmllbDEuYnlybmVAaW50ZWwuY29tPg0KPiAtLS0NCj4gQSBmaXggdG8gcGF0Y2gg
MSwgd2l0aCBwYXRjaGVzIDIgYW5kIDQgY29udmVydGVkIHRvIHRoZSBoZWxwZXIuIEZvcg0KPiBm
b2xkaW5nIGludG8gdjcuIE9uIHBhdGNoZXMgMSB0byA0IGFsb25lLCAxIEdpQiBvZiBhbm9ueW1v
dXMgaHVnZXRsYg0KPiBwYWdlcyBtb3ZlZCB0byBzdXJwbHVzIGRlc3RpbmF0aW9ucyB3aXRoIG1v
dmVfcGFnZXMoKSBjb21lcyBiYWNrIHdpdGgNCj4gZXZlcnkgd29yZCB3cm9uZy4gVGhlIGNvdmVy
IGxldHRlciBoYXMgdGhlIHJ1bi4NCj4gDQo+ICBkcml2ZXJzL21pZ3JhdGVfb2ZmbG9hZC9kY2Jt
L2RjYm0uYyB8ICA2ICsrLS0NCj4gIGluY2x1ZGUvbGludXgvbWlncmF0ZS5oICAgICAgICAgICAg
IHwgNTYgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysNCj4gIG1tL21pZ3JhdGUuYyAgICAg
ICAgICAgICAgICAgICAgICAgIHwgMTcgKysrKystLS0tDQo+ICAzIGZpbGVzIGNoYW5nZWQsIDY3
IGluc2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvbWlncmF0ZV9vZmZsb2FkL2RjYm0vZGNibS5jIGIvZHJpdmVycy9taWdyYXRlX29mZmxvYWQv
ZGNibS9kY2JtLmMNCj4gaW5kZXggYmFjYmNjNjg5MTcxLi4zZGY5MjMyNTg2ZmYgMTAwNjQ0DQo+
IC0tLSBhL2RyaXZlcnMvbWlncmF0ZV9vZmZsb2FkL2RjYm0vZGNibS5jDQo+ICsrKyBiL2RyaXZl
cnMvbWlncmF0ZV9vZmZsb2FkL2RjYm0vZGNibS5jDQo+IEBAIC0yODYsMTEgKzI4NiwxMSBAQCBz
dGF0aWMgaW50IGZvbGlvc19jb3B5X2RtYShzdHJ1Y3QgbGlzdF9oZWFkICpkc3RfbGlzdCwNCj4g
ICAgICAgICB9DQo+IA0KPiAgICAgICAgIC8qDQo+IC0gICAgICAgICogQWxsIGZvbGlvcyBjb3Bp
ZWQ7IG1hcmsgZWFjaCBkc3Qgd2l0aCBGT0xJT19DT05URU5UX0NPUElFRCBzbw0KPiAtICAgICAg
ICAqIF9fbWlncmF0ZV9mb2xpbygpIHNraXBzIHRoZSBwZXItZm9saW8gY29weSBpbiB0aGUgbW92
ZSBwaGFzZS4NCj4gKyAgICAgICAgKiBBbGwgZm9saW9zIGNvcGllZDsgbWFyayBlYWNoIGRlc3Rp
bmF0aW9uIHNvIHRoZSBtb3ZlIHBoYXNlDQo+ICsgICAgICAgICogc2tpcHMgdGhlIHBlci1mb2xp
byBjb3B5Lg0KPiAgICAgICAgICAqLw0KPiAgICAgICAgIGxpc3RfZm9yX2VhY2hfZW50cnkoZHN0
LCBkc3RfbGlzdCwgbHJ1KQ0KPiAtICAgICAgICAgICAgICAgZHN0LT5taWdyYXRlX2luZm8gfD0g
Rk9MSU9fQ09OVEVOVF9DT1BJRUQ7DQo+ICsgICAgICAgICAgICAgICBmb2xpb19zZXRfbWlncmF0
ZV9jb3BpZWQoZHN0KTsNCj4gDQo+ICAgICAgICAgY2xlYW51cF9kbWFfd29yayh3b3JrcywgYWN0
dWFsX2NoYW5uZWxzKTsNCj4gDQo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2xpbnV4L21pZ3JhdGUu
aCBiL2luY2x1ZGUvbGludXgvbWlncmF0ZS5oDQo+IGluZGV4IDhlNzYyZjliYzE2Zi4uOTM1MzA0
Yzg5YzhjIDEwMDY0NA0KPiAtLS0gYS9pbmNsdWRlL2xpbnV4L21pZ3JhdGUuaA0KPiArKysgYi9p
bmNsdWRlL2xpbnV4L21pZ3JhdGUuaA0KPiBAQCAtMyw2ICszLDcgQEANCj4gICNkZWZpbmUgX0xJ
TlVYX01JR1JBVEVfSA0KPiANCj4gICNpbmNsdWRlIDxsaW51eC9tbS5oPg0KPiArI2luY2x1ZGUg
PGxpbnV4L2JpdG9wcy5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L21lbXBvbGljeS5oPg0KPiAgI2lu
Y2x1ZGUgPGxpbnV4L21pZ3JhdGVfbW9kZS5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L2h1Z2V0bGIu
aD4NCj4gQEAgLTg4LDYgKzg5LDE4IEBAIGludCBtaWdyYXRlX2ZvbGlvc19tY19jb3B5KHN0cnVj
dCBsaXN0X2hlYWQgKmRzdF9saXN0LA0KPiAgICogRk9MSU9fQ09OVEVOVF9DT1BJRUQgdGVsbHMg
X19taWdyYXRlX2ZvbGlvKCkgdGhhdCB0aGUgZm9saW8gY29udGVudHMNCj4gICAqIGhhdmUgYWxy
ZWFkeSBiZWVuIGNvcGllZCwgc28gdGhlIHBlci1mb2xpbyBjb3B5IGNhbiBiZSBza2lwcGVkLiBB
DQo+ICAgKiBkcml2ZXIgbXVzdCBzZXQgdGhpcyBiaXQgb24gZWFjaCBkc3QgZm9saW8gaXQgY29w
aWVkLg0KPiArICoNCj4gKyAqIG1pZ3JhdGVfaW5mbyBhbGlhc2VzIGZvbGlvLT5wcml2YXRlLCB3
aGljaCBodWdldGxiIHVzZXMgYXMgaXRzIG93bg0KPiArICogZmxhZyB3b3JkLCBzbyBGT0xJT19X
QVNfKiBhbmQgdGhlIGFub25fdm1hIHBvaW50ZXIgbWF5IG5ldmVyIGJlDQo+ICsgKiBzdG9yZWQg
b24gYSBodWdldGxiIGZvbGlvIC0gaXQgaXMgbWlncmF0ZWQgb25lIGZvbGlvIGF0IGEgdGltZSBh
bmQNCj4gKyAqIG5ldmVyIHJlYWNoZXMgdGhlIGJhdGNoZWQgcGF0aCB0aGF0IHJlY29yZHMgdGhl
bS4NCj4gKyAqDQo+ICsgKiBUaGUgY29udGVudC1jb3BpZWQgbWFya2VyIGlzIG5lZWRlZCBvbiBo
dWdldGxiIHRvbywgc28gaXQgbGl2ZXMgaW4NCj4gKyAqIEhQR19DT05URU5UX0NPUElFRCBmb3Ig
dGhvc2UgZm9saW9zOiBhIGJpdCBvZiB0aGUgc2FtZSB3b3JkIHRoYXQNCj4gKyAqIGh1Z2V0bGIg
aXRzZWxmIGRvZXMgbm90IHVzZSwgc2V0IGFuZCBjbGVhcmVkIHdpdGggdGhlIGF0b21pYw0KPiAr
ICogb3BlcmF0aW9ucyBodWdldGxiIHVzZXMgZm9yIGl0cyBmbGFncy4gVXNlDQo+ICsgKiBmb2xp
b19zZXRfbWlncmF0ZV9jb3BpZWQoKSBhbmQgZm9saW9fdGVzdF9jbGVhcl9taWdyYXRlX2NvcGll
ZCgpDQo+ICsgKiByYXRoZXIgdGhhbiB0b3VjaGluZyBlaXRoZXIgZW5jb2RpbmcgZGlyZWN0bHku
DQo+ICAgKi8NCj4gIGVudW0gew0KPiAgICAgICAgIEZPTElPX1dBU19NQVBQRUQgICAgICAgID0g
QklUKDApLA0KPiBAQCAtMTAxLDYgKzExNCw0OSBAQCBlbnVtIHsNCj4gICNlbmRpZg0KPiAgfTsN
Cj4gDQo+ICsvKg0KPiArICogV2hlcmUgdGhlIG1hcmtlciBsaXZlcyBvbiBhIGh1Z2V0bGIgZm9s
aW86IHRoZSB0b3AgYml0IG9mIHRoZSBmbGFnDQo+ICsgKiB3b3JkLCBmYXIgYWJvdmUgdGhlIGZs
YWdzIGh1Z2V0bGIgZGVmaW5lcyAoc2VlIHRoZSBCVUlMRF9CVUdfT04gaW4NCj4gKyAqIGZvbGlv
X3NldF9taWdyYXRlX2NvcGllZCgpKS4NCj4gKyAqLw0KPiArI2RlZmluZSBIUEdfQ09OVEVOVF9D
T1BJRUQgICAgIChCSVRTX1BFUl9MT05HIC0gMSkNCj4gKw0KPiArLyoqDQo+ICsgKiBmb2xpb19z
ZXRfbWlncmF0ZV9jb3BpZWQgLSBtYXJrIGEgZGVzdGluYXRpb24gZm9saW8gYXMgYWxyZWFkeSBj
b3BpZWQuDQo+ICsgKiBAZHN0OiBkZXN0aW5hdGlvbiBmb2xpbywgb3duZWQgYnkgdGhlIGNhbGxl
ciBhbmQgbm90IHlldCB2aXNpYmxlLg0KPiArICoNCj4gKyAqIFByb3ZpZGVycyBjYWxsIHRoaXMg
Zm9yIGV2ZXJ5IGRlc3RpbmF0aW9uIHdob3NlIGNvbnRlbnRzIHRoZXkgY29waWVkLA0KPiArICog
c28gdGhhdCB0aGUgbW92ZSBwaGFzZSBza2lwcyB0aGUgcGVyLWZvbGlvIGNvcHkuDQo+ICsgKi8N
Cj4gK3N0YXRpYyBpbmxpbmUgdm9pZCBmb2xpb19zZXRfbWlncmF0ZV9jb3BpZWQoc3RydWN0IGZv
bGlvICpkc3QpDQo+ICt7DQo+ICsgICAgICAgQlVJTERfQlVHX09OKF9fTlJfSFBBR0VGTEFHUyA+
IEhQR19DT05URU5UX0NPUElFRCk7DQo+ICsNCj4gKyAgICAgICBpZiAoZm9saW9fdGVzdF9odWdl
dGxiKGRzdCkpDQo+ICsgICAgICAgICAgICAgICBzZXRfYml0KEhQR19DT05URU5UX0NPUElFRCwg
KHVuc2lnbmVkIGxvbmcgKikmZHN0LT5wcml2YXRlKTsNCj4gKyAgICAgICBlbHNlDQo+ICsgICAg
ICAgICAgICAgICBkc3QtPm1pZ3JhdGVfaW5mbyB8PSBGT0xJT19DT05URU5UX0NPUElFRDsNCj4g
K30NCj4gKw0KPiArLyoqDQo+ICsgKiBmb2xpb190ZXN0X2NsZWFyX21pZ3JhdGVfY29waWVkIC0g
Y29uc3VtZSB0aGUgYWxyZWFkeS1jb3BpZWQgbWFya2VyLg0KPiArICogQGRzdDogZGVzdGluYXRp
b24gZm9saW8gYmVpbmcgbW92ZWQuDQo+ICsgKg0KPiArICogUmV0dXJuOiB0cnVlIHdoZW4gdGhl
IGNvbnRlbnRzIHdlcmUgY29waWVkIGJlZm9yZSB0aGUgbW92ZSBwaGFzZSwgaW4NCj4gKyAqIHdo
aWNoIGNhc2UgdGhlIG1hcmtlciBpcyBjbGVhcmVkLg0KPiArICovDQo+ICtzdGF0aWMgaW5saW5l
IGJvb2wgZm9saW9fdGVzdF9jbGVhcl9taWdyYXRlX2NvcGllZChzdHJ1Y3QgZm9saW8gKmRzdCkN
Cj4gK3sNCj4gKyAgICAgICBpZiAoZm9saW9fdGVzdF9odWdldGxiKGRzdCkpDQo+ICsgICAgICAg
ICAgICAgICByZXR1cm4gdGVzdF9hbmRfY2xlYXJfYml0KEhQR19DT05URU5UX0NPUElFRCwNCj4g
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKHVuc2lnbmVkIGxvbmcg
KikmZHN0LT5wcml2YXRlKTsNCj4gKw0KPiArICAgICAgIGlmICghKGRzdC0+bWlncmF0ZV9pbmZv
ICYgRk9MSU9fQ09OVEVOVF9DT1BJRUQpKQ0KPiArICAgICAgICAgICAgICAgcmV0dXJuIGZhbHNl
Ow0KPiArICAgICAgIGRzdC0+bWlncmF0ZV9pbmZvICY9IH5GT0xJT19DT05URU5UX0NPUElFRDsN
Cj4gKyAgICAgICByZXR1cm4gdHJ1ZTsNCj4gK30NCj4gKw0KPiAgI2Vsc2UNCj4gDQo+ICBzdGF0
aWMgaW5saW5lIHZvaWQgcHV0YmFja19tb3ZhYmxlX3BhZ2VzKHN0cnVjdCBsaXN0X2hlYWQgKmwp
IHt9DQo+IGRpZmYgLS1naXQgYS9tbS9taWdyYXRlLmMgYi9tbS9taWdyYXRlLmMNCj4gaW5kZXgg
NTMxZDU0YjIxODVlLi43OTk3MDE3MGE1M2EgMTAwNjQ0DQo+IC0tLSBhL21tL21pZ3JhdGUuYw0K
PiArKysgYi9tbS9taWdyYXRlLmMNCj4gQEAgLTc0MiwxMyArNzQyLDE2IEBAIGludCBtaWdyYXRl
X2h1Z2VfcGFnZV9tb3ZlX21hcHBpbmcoc3RydWN0IGFkZHJlc3Nfc3BhY2UgKm1hcHBpbmcsDQo+
ICB7DQo+ICAgICAgICAgWEFfU1RBVEUoeGFzLCAmbWFwcGluZy0+aV9wYWdlcywgc3JjLT5pbmRl
eCk7DQo+ICAgICAgICAgaW50IHJjLCBleHBlY3RlZF9jb3VudCA9IGZvbGlvX2V4cGVjdGVkX3Jl
Zl9jb3VudChzcmMpICsgMTsNCj4gKyAgICAgICBjb25zdCBib29sIGFscmVhZHlfY29waWVkID0g
Zm9saW9fdGVzdF9jbGVhcl9taWdyYXRlX2NvcGllZChkc3QpOw0KPiANCj4gICAgICAgICBpZiAo
Zm9saW9fcmVmX2NvdW50KHNyYykgIT0gZXhwZWN0ZWRfY291bnQpDQo+ICAgICAgICAgICAgICAg
ICByZXR1cm4gLUVBR0FJTjsNCj4gDQo+IC0gICAgICAgcmMgPSBmb2xpb19tY19jb3B5KGRzdCwg
c3JjKTsNCj4gLSAgICAgICBpZiAodW5saWtlbHkocmMpKQ0KPiAtICAgICAgICAgICAgICAgcmV0
dXJuIHJjOw0KPiArICAgICAgIGlmICghYWxyZWFkeV9jb3BpZWQpIHsNCj4gKyAgICAgICAgICAg
ICAgIHJjID0gZm9saW9fbWNfY29weShkc3QsIHNyYyk7DQo+ICsgICAgICAgICAgICAgICBpZiAo
dW5saWtlbHkocmMpKQ0KPiArICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gcmM7DQo+ICsg
ICAgICAgfQ0KPiANCj4gICAgICAgICB4YXNfbG9ja19pcnEoJnhhcyk7DQo+ICAgICAgICAgaWYg
KCFmb2xpb19yZWZfZnJlZXplKHNyYywgZXhwZWN0ZWRfY291bnQpKSB7DQo+IEBAIC04NzIsMTEg
Kzg3NSw3IEBAIHN0YXRpYyBpbnQgX19taWdyYXRlX2ZvbGlvKHN0cnVjdCBhZGRyZXNzX3NwYWNl
ICptYXBwaW5nLCBzdHJ1Y3QgZm9saW8gKmRzdCwNCj4gICAgICAgICAgICAgICAgICAgICAgICAg
ICAgZW51bSBtaWdyYXRlX21vZGUgbW9kZSkNCj4gIHsNCj4gICAgICAgICBpbnQgcmMsIGV4cGVj
dGVkX2NvdW50ID0gZm9saW9fZXhwZWN0ZWRfcmVmX2NvdW50KHNyYykgKyAxOw0KPiAtICAgICAg
IGNvbnN0IGJvb2wgYWxyZWFkeV9jb3BpZWQgPSBkc3QtPm1pZ3JhdGVfaW5mbyAmIEZPTElPX0NP
TlRFTlRfQ09QSUVEOw0KPiAtDQo+IC0gICAgICAgLyogQ29uc3VtZSB0aGUgY29udGVudCBjb3Bp
ZWQgbWFya2VyICovDQo+IC0gICAgICAgaWYgKGFscmVhZHlfY29waWVkKQ0KPiAtICAgICAgICAg
ICAgICAgZHN0LT5taWdyYXRlX2luZm8gJj0gfkZPTElPX0NPTlRFTlRfQ09QSUVEOw0KPiArICAg
ICAgIGNvbnN0IGJvb2wgYWxyZWFkeV9jb3BpZWQgPSBmb2xpb190ZXN0X2NsZWFyX21pZ3JhdGVf
Y29waWVkKGRzdCk7DQo+IA0KPiAgICAgICAgIC8qIENoZWNrIHdoZXRoZXIgc3JjIGRvZXMgbm90
IGhhdmUgZXh0cmEgcmVmcyBiZWZvcmUgd2UgZG8gbW9yZSB3b3JrICovDQo+ICAgICAgICAgaWYg
KGZvbGlvX3JlZl9jb3VudChzcmMpICE9IGV4cGVjdGVkX2NvdW50KQ0KPiBAQCAtMTc2Nyw3ICsx
NzY2LDcgQEAgaW50IG1pZ3JhdGVfZm9saW9zX21jX2NvcHkoc3RydWN0IGxpc3RfaGVhZCAqZHN0
X2xpc3QsDQo+ICAgICAgICAgICAgICAgICByZXQgPSBmb2xpb19tY19jb3B5KGRzdCwgc3JjKTsN
Cj4gICAgICAgICAgICAgICAgIGlmIChyZXQpDQo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJl
dHVybiByZXQ7DQo+IC0gICAgICAgICAgICAgICBkc3QtPm1pZ3JhdGVfaW5mbyB8PSBGT0xJT19D
T05URU5UX0NPUElFRDsNCj4gKyAgICAgICAgICAgICAgIGZvbGlvX3NldF9taWdyYXRlX2NvcGll
ZChkc3QpOw0KPiAgICAgICAgICAgICAgICAgZHN0ID0gbGlzdF9uZXh0X2VudHJ5KGRzdCwgbHJ1
KTsNCj4gICAgICAgICAgICAgICAgIGNvbmRfcmVzY2hlZCgpOw0KPiAgICAgICAgIH0NCj4gLS0N
Cj4gMi40My4wDQoNClRoYW5rcyBmb3IgY2F0Y2hpbmcgdGhpcyBhbmQgZm9yIGZpeC4gU2luY2Us
IGh1Z2V0bGIgbmV2ZXIgZ29lcyB0aHJvdWdoIHRoZQ0KYmF0Y2ggcGF0aCB5ZXQsIEknZCByYXRo
ZXIgbm90IGFkZCBzZXBhcmF0ZSBtYXJrZXIgSFBHX0NPTlRFTlRfQ09QSUVELg0KRm9yIHY3LCBJ
J2xsIG1ha2UgX19taWdyYXRlX2ZvbGlvKCkgaWdub3JlIHRoZSBtYXJrZXIgZm9yIEh1Z2V0bGIN
CmRlc3RpbmF0aW9ucywgYW5kIGFkZCB0aGlzIGlmIGJhdGNoZWQgaHVnZXRsYiBjb3B5IGlzIHN1
cHBvcnRlZCBpbiBmdXR1cmUuDQoNClRoYW5rcywNClNoaXZhbmsNCg0KDQo=

