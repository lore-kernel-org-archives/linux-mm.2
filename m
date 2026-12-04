Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6838D606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=YzNQsUQo
Received: by kanga.kvack.org (Postfix)
	id 817156B05B8; Fri,  4 Dec 2026 12:14:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C76A6B05B9; Fri,  4 Dec 2026 12:14:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6689E6B05BA; Fri,  4 Dec 2026 12:14:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3A45A6B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:14:45 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4A26F120502
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:14:43 +0000 (UTC)
X-FDA: 85506950046.28.DAD025B
Received: from fra-out-006.esa.eu-central-1.outbound.mail-perimeter.amazon.com (fra-out-006.esa.eu-central-1.outbound.mail-perimeter.amazon.com [18.197.217.180])
	by imf26.hostedemail.com (Postfix) with ESMTP id 92FF214000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:14:39 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=YzNQsUQo;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf26.hostedemail.com: domain of "prvs=7915359e0=graf@amazon.de" designates 18.197.217.180 as permitted sender) smtp.mailfrom="prvs=7915359e0=graf@amazon.de"
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796404480;
	b=Ce2P+OESPM/NOfzjGsyGeQ7uPwfWbqqQ2/N9VtlMTuryk4AwNmLdjEaV8CF9Z18kBI9LEX
	acBiieOTatr+UbFOT74lB9MyeGMXpx8/ByfHiu/v4lA5btzbeCAmIwloLd68cDyMIFXOZe
	w9cKLxNiz3VOx4wKb33TSckLyEEOAvQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796404480;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kJ41lKMS445N1CeBdRnG5fcWT0GFogjaNVW7941LYLQ=;
	b=lUhN3DslLL7EMgyp0AB7nwXFsCKG85BwQFGMyFK2MgFR1XCwL8wNYphk+E3jV0C+n0XWkI
	UAZLL7OsjnCVB4r+gKIHDEo7d25aiG5cErYjDOfXEnLFsayBWMnRWX/co2YrCknkSY4KRN
	HviXf2aV7rxRo2kqWPUjIFitDnoTshE=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=amazon.de header.s=amazoncorp2 header.b=YzNQsUQo;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amazon.de;
	spf=pass (imf26.hostedemail.com: domain of "prvs=7915359e0=graf@amazon.de" designates 18.197.217.180 as permitted sender) smtp.mailfrom="prvs=7915359e0=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1796404479; x=1827940479;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=kJ41lKMS445N1CeBdRnG5fcWT0GFogjaNVW7941LYLQ=;
  b=YzNQsUQoyQT/bvIBQ4Rz3tYD0kNOZfK66C/XsFNoWZgQYDQ0OUvYLYQk
   SRegtskWk6F3J5UmBSDPgBkEllAUPdbjK/1t86nwi5+Vtmf+4CcpvqrWK
   gB+85wRIT9HmW4uM9VDsD7M6OJIEfIqInqhVXbm13FholyYZikdjaQeLk
   qKCmnRvIcLJ0u5JNJW7zhcvDMUqz2JdpGEwOUWgDLO+rNVyyey3LBImK9
   k8qcos/hXzMZxFGKi2+kOWyZkOksztHR+4hhNqWlMxK15/dJr38IMif28
   zOgVmdhcWIi6Sdj63YARG0qnGKCTqXtAmSHXrVKDl/Jp9g0aAGf8vjiAW
   Q==;
X-CSE-ConnectionGUID: ZsHhkBEPSnauajs5xvb+kA==
X-CSE-MsgGUID: U3ffZxM4Sga/xP9k10jT7Q==
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="24017030"
Received: from ip-10-6-3-216.eu-central-1.compute.internal (HELO smtpout.naws.eu-central-1.prod.farcaster.email.amazon.dev) ([10.6.3.216])
  by internal-fra-out-006.esa.eu-central-1.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 17:14:33 +0000
Received: from EX19MTAEUC001.ant.amazon.com [54.240.197.233:9131]
 by smtpin.naws.eu-central-1.prod.farcaster.email.amazon.dev [10.0.26.218:2525] with esmtp (Farcaster)
 id 2fe10dc9-7e3f-4011-b2f3-6ae5a92904dd; Fri, 4 Dec 2026 17:14:33 +0000 (UTC)
X-Farcaster-Flow-ID: 2fe10dc9-7e3f-4011-b2f3-6ae5a92904dd
Received: from EX19EXOEUA002.ant.amazon.com (10.252.50.139) by
 EX19MTAEUC001.ant.amazon.com (10.252.51.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 4 Dec 2026 17:14:33 +0000
Received: from EX19EXOEUC001.ant.amazon.com (10.252.51.133) by
 EX19EXOEUA002.ant.amazon.com (10.252.50.139) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 4 Dec 2026 17:14:32 +0000
Received: from FR4P281CU032.outbound.protection.outlook.com (10.252.50.44) by
 EX19EXOEUC001.ant.amazon.com (10.252.51.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Fri, 4 Dec 2026 17:14:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WophixMPqwz7N90g1uteMvqGyqzEoxbi4Tg4VnwhflfN91Qfccs71lTGKdlzWekuX0CvVWPrzuw2sE/XvxpxwWAipBIcHkTCFFa9QI62vQXHtfEValoQvZ2OJfEJEA/JgTcpOcKSeyVurVeic2qWnWhq+TOL0KEQDt34v8gCjVPQ5mOB3E4h9UZQTuaDEeiMfywGXN4mjoDegL85Kvtm9ZuurHNLlN4aBq8Rd4HNbmjum/aTXTP49XS3wrv3/WCfMK+1W5aSOFEKgmwJ0VfleNDTpEhenXHrjRyZX2QIFiov9UWaby46BjdJy9HtNgCynlmjfO52WCa5X8ehpQnZ6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kJ41lKMS445N1CeBdRnG5fcWT0GFogjaNVW7941LYLQ=;
 b=uBJN36clf8eZKKgIu0JGh1r+t02RBqy7bZ1ZyPs1r+QPzrK1wvwk18nc+kZ5i7X2anZUsY8mQP4MMYVI9SfLlugQu9UEjoRmFlKjz5DfVWBJcHxoYi+Zi9QU6fZnEVhe2inv0hQ9GiHnEFqkk4SzGaYvLgFzBi0pU7Hg6b2pIVdCzDUJ4niN4nYMwqdPv9NRy1j93ZOQHwbv9eqCoa3WwCxawOqb91IpBCqarZ+0eUiRvxnu2EO7quQGuy9iOEOF7Y1IFBv7QjmGLZYo1Mbqfn8Xobcd8eyQG3WrsVu/sFtm9o3ogWKwOkQ2ic8LLnFrYscBNUz0hLO2z+tRoU/Awg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.de; dmarc=pass action=none header.from=amazon.de;
 dkim=pass header.d=amazon.de; arc=none
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:20d::13) by FR6P281MB4566.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:156::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 17:14:28 +0000
Received: from FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d]) by FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
 ([fe80::7b1c:7a5d:c405:6c4d%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 17:14:28 +0000
From: "Graf (AWS), Alexander" <graf@amazon.de>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, "Naoya
 Horiguchi" <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>,
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, Chengming Zhou
	<chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song
	<baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt
	<shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He
	<baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan
	<ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, Joshua Hahn
	<joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, Gregory Price
	<gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, "David
 Rientjes" <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter
	<cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, Chris Li
	<chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham
	<nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett"
	<liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, Ryan Roberts
	<ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang
	<lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau
	<kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, "Muchun
 Song" <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, "Pedro
 Falcato" <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel
	<riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>
CC: "linux-mm@kvack.org" <linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 11/17] MAINTAINERS: remove inactive KHO reviewer
Thread-Topic: [PATCH 11/17] MAINTAINERS: remove inactive KHO reviewer
Thread-Index: AQHdhBLrrMO0OUcMXEGV5qnVNJvZtg==
Date: Fri, 4 Dec 2026 17:14:28 +0000
Message-ID: <79e585d6-c9f1-4d84-908e-85d4f38c6923@amazon.com>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-11-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-11-a20c7610600e@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FRVP281MB744463:EE_|FR6P281MB4566:EE_
x-ms-office365-filtering-correlation-id: a2ac2b51-68fa-477d-b538-08df522a0da5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|38070700021|921020|56012099006|4143699003|11063799006|261026121527099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: L7mClFfdcBwXBU587mmWFwmRju5lI5vKV4tP+K/DphhJ4bXnawJk+mdLmEMTKYC58vPjmScn0VUAaItAEXgLO3zebG2VH/kLp8/IGjwpznmfs0rtZTvyLMG2gTLJM0yRfbFGZT9rZFZXnQzNlpbn7Ld1otELEj0JXa1HF51qLuB4+OgS0Dcot4jNL96aVdY8axG/MJNSut67IZirbZvh7ek8JpSbtlpgAIB+EHGMcE0BS90thihuOsXAqeSE6wtQBogF7c4DL5NK4ZUr6wW6ebWDVZ4pKLc/YXEk3AxPzo4z4VgWAXUgm+bLG9eq2DZO6D3NFZRy1a1SMm6kMtnRz0/RNuP+GO+RLidEBHNRpCVNhpnmbYHXehePNBWVkZsjWEJ9i8z8BMoQv3N8vdEYW7KbDDScaC03esrG8NgIXNq9SxeUTdOadf6uvKzWJmNkxPTOjRSsN7Def3n0zrGysKMRkd5o8m+F7LRoy7AHK27ha8I+IPdi9hbwgQkRvJ/k07KaqV/YtI4NAQlXfePzy2xCK88t+6joQM+jLc8+fvZbWQCEaLYIxJydkNSsp6oynzaRt32R4sHj7+ysjjEKw3OTm1g7TgT1pLZzxAixTVM3ik52QVODGSwVDQ9k/vDwALkogFAspMFAUlkuGGFWfvIuCwBLXea22CB3h7aG3Zu/tXX0RkfGe1MBWkXF9AiJq38vC2BcVeYUPjBVF2Lghm8xJ7zKnhIUcmh+ARG+Fq1jHA0+cITeng8ZeJxzSubE
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(921020)(56012099006)(4143699003)(11063799006)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?TE5FWTVYODlaRnZzRjV4STZndUhvUW9ZNzJsNm8xR1Npa1pIMFdiRUN1L2g5?=
 =?utf-8?B?VWRVYTRPSFc5bHJVNUFrY01LaHFkYkRrUlZWWGFLUlNGMDBIMkpCNm15SVJ2?=
 =?utf-8?B?c0E1L05CL0dJbEYzT1dOZUNuZENlMVVtK3o5V2NzSlBjOTdHYTJZV0c2OW1m?=
 =?utf-8?B?OEV6aHh6MVlhS25CU3FuVEVMQXM5OG85VnAweE8wQ2s0Rk4vSHgvQzVJb1Iz?=
 =?utf-8?B?czFrWWlCMHFMMDEvck40R3Nxc1RBb3FSUjRFRTJQQ2tJL283WjZyK0ZPOTMx?=
 =?utf-8?B?aWZtbUs4dnBYSWFuUzRaUjN3MitTOEQ3TDM3a2pXTURHZFcyTE5oU0YvVlFU?=
 =?utf-8?B?QkJvWkdlUDU1YnZiRUdPdHJCWjltaDlrSzNDZ1Z6K0E0U25IRTZkV1ltSG5v?=
 =?utf-8?B?bTV3VGpMYWtWNXNhSUxIQlp5cmhGeXVGSnNqV2FWeVhNaTFjZ3pnRGVHTE1k?=
 =?utf-8?B?N2haM1pORllQQW9uTkNvR1RQcFFyeWFyZWExaU9ndU5BYXFjRThxa3BZM2ZI?=
 =?utf-8?B?US9ucTVMRkVscEYxdHlTQU52YTBiSXF2TVhhVnNBNUM1d0NqdE5icHNjZjh3?=
 =?utf-8?B?UjhESGlEVkJNUmxFaGh1RUpxSzE4aEdBQ1pPRVhkbVY0SE4rTnFyZlJjV0dw?=
 =?utf-8?B?LzAxSGljYXBlc0puZ2pTcTlQS09nM1pDeG1hSk5Mdzl3NTZBekY0aUlVU0FO?=
 =?utf-8?B?akx2YmZ5NWxRTldLWHpFUk5mbDRJV3NoTGsrSjFlQitQeVk0azQ2OW1xUjJp?=
 =?utf-8?B?bnY3OWxRR3BHSjNyd3FCZjdKVkQxWXVqRHBXNVRMSXJIOWNiTEZSY0QvMUF4?=
 =?utf-8?B?ckF3S1dXbkZja1ByRXMyVzh0MTZqQ1NvUXpVQVM5OXZ6YXVBWDUzK3FyTG5z?=
 =?utf-8?B?TmwwM0w5ZHBmNDRNaXFGbjkvWGtiMS9FRjVLMTRqNjNvVjhxZVZhNVFYWUUz?=
 =?utf-8?B?V21NcDFrZTRHMTF4OVUxZ2c1bTIzN1JSaktsbGlPNnd2V2VLRFcyYWtvMnY5?=
 =?utf-8?B?TzlaWks1TXE2cHdmdTZ5NVN4QmVvbFB5eXBlUGlGcXVsZXQ4cy9wYysvRXZI?=
 =?utf-8?B?ZDRxaFluRlhxUXdZSlZ6eWQ1VVc2Q3lpUkRoNUR0RDRQR2NlR05UTWpjRCtt?=
 =?utf-8?B?bXlDdWRyMDMvNnFXZ0pjbG1KWjd5RFRlZ29jZFB4dFl6RjluNVE1MEsxWmg5?=
 =?utf-8?B?OEwraHZ6ZVJOTE9Rc1N5MDlCVkNJb1lMTGUwNjJ5TFpqN1VWNDd3RTZYMS9t?=
 =?utf-8?B?UkkvTm9HT3NUUnNBT0Y0S3NXV1N4U3BjVEFubFFTdE12eDh0YXhtR0V1WHJG?=
 =?utf-8?B?MFovWVg3M09vSnVRbUFIWFgrR0ZpRThKbHpobTBySm5MZnFXcjcrbDU0Vk1a?=
 =?utf-8?B?Q0U1Z0ZFK2dxUzFaa0V1UTNBNjNlU3hFK1lSVEEyVExqbHdwSFVETFR0Tkdu?=
 =?utf-8?B?bUtRM2pTSDFDNXBBcFRDalh3V20zdWk5cnZJRDdsZk9ydGI1Ly9ScFl0R1o3?=
 =?utf-8?B?SGsyRkFNbzVnYTZQbkl3NDJxL2VudkpTSmtsTEwxeVBpcmp6N2JENzhxcmU1?=
 =?utf-8?B?bUJQR3U5V3QxREVkczEvRzFLb3FnT1RXRngxNStEVFpaL2NkaFFkMGlnZVFv?=
 =?utf-8?B?MmppL29UNGVQTEdiT1RsYVhsbzh6UkM0NU12NVFGVEZYcTNKaXFWN2xEK2k2?=
 =?utf-8?B?Z3ZmMGVUeXZZNURKUG5qSUU3VjRhS2RIODhxUUs4TFRjRVlYMWYxY0lkajBn?=
 =?utf-8?B?NnM3Q0VSZWhPSDRReEFjdWkwN3VYdFRNVDRzcG5zSWh3RjdiOXJpZm56R1ZU?=
 =?utf-8?B?cWJUd3VjZ2tkVkd0K25Wc1lLcUdJbHJMOGM0T2czbzFwT0N5YzU0YSs5Rng1?=
 =?utf-8?B?RFlFZ0w0aEZFZFhZS3BqMmJ5YzAybWtCOTBXbVlNdzdtUkZlZXlPdHFzTGN2?=
 =?utf-8?B?WnAwNjVIRkNVY0VvYXpxUWJFeVF6Y0xHZjVCbDFNMGphMWZ3RWt3eGNKUzFq?=
 =?utf-8?B?L1ExdUJ5MzJLeUJzMjFqZ2Y3dUNoVDRvczQ1K3pVdC9lZm5aSkhmRm5nR1ow?=
 =?utf-8?B?QWp0ZUhaakZpbEtER0RCK3dwTmg5QlNIa05LUWxFVnFZVndsSGZEcDBUVFpW?=
 =?utf-8?B?LzNCMXpSWXFZZGxzNEZtcCtnTW9pUGJpbjZ6TURmTEZRYnlHU3ozRkY1VEto?=
 =?utf-8?B?OVNJcjhseW1NcmQ2ZzYxTUJvZEhjTUFMcXlFeFR0b3NRc0RNV3J6cmcyOVN5?=
 =?utf-8?B?YWVLNDExekJkK3ppYWQ5Y3BDZUlGa24xNmMwcThzRytZVUI2Z1NJcmdqdkpr?=
 =?utf-8?Q?wSgj7XkR87h0AOVY9W?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E5FE7E6B55DE534CA9D43D8B58A3BD92@DEUP281.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: nB0hCrqDYouaghVizt2IWleunmG/aJxEKOTw4v+uuc3L2b7VGHBKp3hSvERa/bkvisOTyMLsaHxJb2myE890+CKHoNx1Hlswr2NN6iSyD/zJ/QTlmmeEzLqX6l7ruFXZXAtBXridU6xbKysy9hMk+zK0tprbLktqpPTJItBhvq3vycv1d76/T2DveAHk6mb/S+Jm1akQRXs8fU5EToq+2BWLRM4+/o1FMVWT2CTGQ5zcJ16tV1+tTvQiUienbKu/3J7IXol5r+OPzBz4NQ9sdGJHRigKjWp0XbZ9hmDxgrfivq5oZVOHI7A6ugI6rYU21QrfLybi1lig+RUTLvji8A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FRVP281MB744463.DEUP281.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a2ac2b51-68fa-477d-b538-08df522a0da5
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 17:14:28.0919
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MIdDtw03oXfth2+kY/2lRJ/rBH0qkp0dPdFzgpVFV7gQWUKKbqOqRlP7nnmnQD35
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FR6P281MB4566
X-OriginatorOrg: amazon.de
X-Stat-Signature: cfkeg8dbqwg6y8tbfccoidx5ayn5wdd8
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 92FF214000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796404479-303756
X-HE-Meta: U2FsdGVkX18X7RCf8LqHHYmMzmV2FjuJf2Nn3RYrj5MOPGs4bKBAAB1sFer1CoRC+9AW6cwUO6IpXnXDLR6vLUgWz9rHmoVuadbNOYI/9Q0+QBEVT7zaUWS3Xsdatf9+Io4VJrY7vyIvg7LFla5WxMBUsjBK9OfWPiPyyQY2g9cj/D0vKA7+MLj1RkOJaenWlX0whh5/hKSk9/gkCCcgg3fQ6A5ruUQIITyDErszLlqsQhAkBXzZgFWoSU4ZGWUKyb4gizre9nNSIplrMs3A001IWsA49Y6/uv7NNAvZSXTbtpze6XtW5cBNVsTq41181tq1GoSARKMJc42r6llk8NQ47tCyJLdksAIkOv3J4VljTRxDd3r1p8yfVzQurECbrzZYsW7DY6Was8F/KrAR77FC145i9ky3vPyIrP4gX+YUF5ZC3Uj1+ClIKbUC2/pkhsWU+vQ3z1uBarStZkrUPiVLFMb9ct17iuGgZjmgzie8fkoWV9sGiLnJ+WvBLdTUrWKSg+R61tTJ4DSFHV0UIT4eDskaGKFbzYqHMrbIRcWtXUkI6Z3LAqQ624C3OXeUIoQaDWBgV/3HpnWJniaOwAOeNGkGSNxBP0jqASlua0lKXHInlii5GPR1e0U7cP9w9AISNdzKLibjb0eIWUQ3KQBADLHK64TUH5qPVYMsEfXl9MYWYcLldpAS89vfFOMXOcnFjNEyTn3Qr6Q1VOyieXOKthET8mgN/FaW5UJyMgzHzUCXmm6Be0lD7zNuq0zlYZl/0DZLoOds0G1W0XPcUvUIaJEOmONxnXvo+bp83eJUbW/a7/NkKL9xqcLyfGbu6ZwWclKLTdPWFX5O2YnURFgqtZqZnW31JiIFWlhvDjz1j8nq2dgXYrgPaWFmDTn0HEWZUrGjkBcdP1aiTsbxV/YA8ybm3rOP4meqKuW6pqyZPEQ4Jc29mV052nhklOHKlD77k3g0GuF+YXCFG3l
 gu79dBfv
 lBqJVa2ckUWxbZO4M9/f3FvjVlLevbNBI2KpOrLHCYDzWZbhbHD5eIfhTHOVSwYAMyCoXqSbs5GQbjsajIpNz1HeQ4Yb6rcE1A3j4OJNX7h86wemLMXsKr3cGUCpfea5LS+txWtJ80CtIuGUbiAX0Z8QU4V38pJZ+Jq83djuybORxr7HA06UrWAU0iG+y36oZRvLj1IDM6T+TzRNtSWMAmtGL6Xe2oIK6KjIdHvjrRmLWkszmSNVAHn82Jbprgzj6lhRC5DfE3PiJMBFThAZb90dcpQIjwQ83d58p4SBQzvzQ0z9RuiuunYvrvkI7gr9v9n9mKhd2EVfaPPrKPzz2mhUINdwzlUOwFsNXKVgJfyUQq2QxeWw3qLwzuvebYWVt6OEV3BBAD8Wefdh/ptsE4vdQHu0ejQIzBrXQweoAONcLpb+EbnQ7+Ee60TvWi5zflTHF0N3qJ0r1SYISXeHm21tg6sK0Vrbc8Cio2Klh1EraLhfAJW4dYNtfrdAgXk63ZJJE7lKa+zlRtwFkweT8nzhugsnd5YtV381ShWJ0NrT+/58utdHoC6OjyVyKQTYBxiLVc1LZsURh/ZOPT0PVtnTokI+/AQcze2BbeQIO9Q1lKwHV1k7adIwsSOEDbdNiGN5Cz8aetY0Al+81n3Vlx6qzh6Icq0QCyvil86Jcq2p3RDcRbkjwBgntdXpp9ba7S5bC46cP+17sx/CSYqrf3wlytY5UomXVEDPr3IjTETlUSpc90vn5ERVAel1CFS1m6iPR9ealqdRIYMZLs/P3iRzql2sAqbK+9nfQJnMgPW6Et8LeDaYAPZTL/ToquVNIXfilY4JVcus0pytiJ6qWPzZ/sfBGpkN6fFcqWt9SBqBIWw5Wa/f3Fjpyj7aPGL2RcuX5pCcKhzrWmcXhAoyX8f+OqdxA6xJEw6l21pMNHRv35Q/wkFCVaAVn7BUzMV27f12eiDBbqrnvM8HraRg40lK376KG
 kyLnogr0
 eIKnHFhFPu/EWTUTHyO6fNTVHvkM3kfxeV8osOJxIuukIEzbWNA0g9hgmuG8/HNCaDM8Gnf+gN62cvzHxxQ+O/wM/RqtHUDBrAWKLYoZPdhHVUDjwGNSHIIC1Pq50Hp89j9F0OgTLW/yZG6GZDUGuQgNoFk4zJAlqsmoOF2eWGWiWm/FiW/xS2kkCTCFDg+hWs96LBA+cKFG4ZU8X+nTdqgS29C3k5hKKrmeGd67IoE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQpPbiAwMS4xMi4yNiAxOTo1OSwgTG9yZW56byBTdG9ha2VzIChBUk0pIHdyb3RlOg0KPiBDQVVU
SU9OOiBUaGlzIGVtYWlsIG9yaWdpbmF0ZWQgZnJvbSBvdXRzaWRlIG9mIHRoZSBvcmdhbml6YXRp
b24uIERvIG5vdCBjbGljayBsaW5rcyBvciBvcGVuIGF0dGFjaG1lbnRzIHVubGVzcyB5b3UgY2Fu
IGNvbmZpcm0gdGhlIHNlbmRlciBhbmQga25vdyB0aGUgY29udGVudCBpcyBzYWZlLg0KPg0KPg0K
Pg0KPiBPdmVyIHRoZSBwYXN0IDEyIG1vbnRocyAxOTMgc2VyaWVzIHRvdWNoZWQgdGhlIEtITyBl
bnRyeSwgZHJhd2luZyA5MDYNCj4gcmVwbGllcy4NCj4NCj4gQWxleGFuZGVyIEdyYWYgLSAyIHJl
cGxpZXMuDQo+DQo+IFJlbW92ZSB0aGVtIGFzIGEgcmV2aWV3ZXIuDQo+DQo+IFNpZ25lZC1vZmYt
Ynk6IExvcmVuem8gU3RvYWtlcyAoQVJNKSA8bGpzQGtlcm5lbC5vcmc+DQoNCg0KUmV2aWV3ZWQt
Ynk6IEFsZXhhbmRlciBHcmFmIDxncmFmQGFtYXpvbi5jb20+DQoNCkFsZXgNCg0KDQo+IC0tLQ0K
PiAgIE1BSU5UQUlORVJTIHwgMSAtDQo+ICAgMSBmaWxlIGNoYW5nZWQsIDEgZGVsZXRpb24oLSkN
Cj4NCj4gZGlmZiAtLWdpdCBhL01BSU5UQUlORVJTIGIvTUFJTlRBSU5FUlMNCj4gaW5kZXggYmQ1
YWJmNzY0MThkLi42ZjQxZTRjZmI4YjUgMTAwNjQ0DQo+IC0tLSBhL01BSU5UQUlORVJTDQo+ICsr
KyBiL01BSU5UQUlORVJTDQo+IEBAIC0xNDc4Myw3ICsxNDc4Myw2IEBAIEtFWEVDIEhBTkRPVkVS
IChLSE8pDQo+ICAgTTogICAgIE1pa2UgUmFwb3BvcnQgPHJwcHRAa2VybmVsLm9yZz4NCj4gICBN
OiAgICAgUGFzaGEgVGF0YXNoaW4gPHBhc2hhLnRhdGFzaGluQHNvbGVlbi5jb20+DQo+ICAgTTog
ICAgIFByYXR5dXNoIFlhZGF2IDxwcmF0eXVzaEBrZXJuZWwub3JnPg0KPiAtUjogICAgIEFsZXhh
bmRlciBHcmFmIDxncmFmQGFtYXpvbi5jb20+DQo+ICAgTDogICAgIGtleGVjQGxpc3RzLmluZnJh
ZGVhZC5vcmcNCj4gICBMOiAgICAgbGludXgtbW1Aa3ZhY2sub3JnDQo+ICAgUzogICAgIE1haW50
YWluZWQNCj4NCj4gLS0NCj4gMi41Ni4x

