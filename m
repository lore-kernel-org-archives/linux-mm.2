Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3BA7606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=g4jNGNq3
Received: by kanga.kvack.org (Postfix)
	id DCE826B05FF; Tue,  1 Dec 2026 11:06:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7F0C6B0603; Tue,  1 Dec 2026 11:06:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C44346B0616; Tue,  1 Dec 2026 11:06:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 74C046B05FF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:06:09 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D06E11A0E2F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:06:08 +0000 (UTC)
X-FDA: 85495890816.11.FA3D9F3
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012030.outbound.protection.outlook.com [52.101.43.30])
	by imf04.hostedemail.com (Postfix) with ESMTP id 5E59740005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:06:05 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=g4jNGNq3;
	spf=pass (imf04.hostedemail.com: domain of shivankg@amd.com designates 52.101.43.30 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796141165;
	b=PlyrTPsYJcKhfPcoEiPzVQ50QUAuDIXpVNW9gpmwFl2Lt2WimAtuTJXN/hyG8XfRzpG5lQ
	ZG4uToCxbj8y9uG7O4e9eGouXmUFZD2UQbr/+HJe77nvCnKaKVDKPtwOV0GTZdAGva4rk4
	nyg8X5FY9vXPexMOPAPV/FGkw1mU7yg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796141165;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZnpsdxQMRQVkZGtEXFaFPwePdXzZK2Q5xdIMXgXj8pg=;
	b=ALLwjQHqEAIyk37wpu4WVXq8ci6nQBzFVgYQ2GBsr8NiiFbxF4BlDBsaLnXYCyrr7kUgCw
	fIGiOFlWNyfQLVAmschDw5JVWSO9wT1xChzib+5FGH0ov9YO8eBfwDFBx0+t+cJwRIQ5wq
	Txe6C6sYghkilSM7eRGh8+L1NC1UEJM=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=g4jNGNq3;
	spf=pass (imf04.hostedemail.com: domain of shivankg@amd.com designates 52.101.43.30 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vGS9t2TKF+nCZKkB2OBeOYr8BtnBRNsS0Li5ppvGd2HtTsUk10wK3368a/dOfVuPTe1UoCibHlgJT88LWf3axx6t2e9Vg/A7RWgKW1kjjydfw9PyutH+F0OPZjqgcG28fxuwXNAaoKqvahAvBIeXYJeVFY0niA2qbh4Y8qMPv1wx486wPF82HtNtfzwE8VS7v2iJOJrz/nO2/p68Ppq1kZ9wWOLwxnK+hMLy3rM0ZeKJT17Amp9r4bbKFOJmh0i2LsSOSCriQvuTZuIXJJADnQ+vUot3wr465qZblfX35vt5B5aFsnwDZqPPjCM/dM8ovyQ/1OvKcpizBHUYmchP0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZnpsdxQMRQVkZGtEXFaFPwePdXzZK2Q5xdIMXgXj8pg=;
 b=gwotANRARYz/0DRyG9Kc3mG/Ir+ytJGuaxMbCg7FIlE4zR3MQDK9Ina8CUvZ/wr8vBJv1YK+vYOKesprSaDYM6h3dp3hqOKyWg9ZoiwjTr0xoOFzJHSUp1KN2uaY2gG9OFTFx2gJ45vYrY7yG5nSLMMvKvtsFfKQOfYAx7rW5aQLwTDdS9/lh8g5HpzIiS7YqDTTzi2w/bvQo0CDqWN+y1jBQhjvXHRNyuJKqCcZXepcUThdy0kagaIT3xIyutudxN7YNNEuoB021w0IMQQlpd97d1M4LK6zigW2gZUC9M9/CBdY5xXNhtN1wINKhAtH/7Ksh7I8JMYdYEX1hFVbAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZnpsdxQMRQVkZGtEXFaFPwePdXzZK2Q5xdIMXgXj8pg=;
 b=g4jNGNq3wPPdIe1KVa/PlNZAeqms88rpYgcXJWmKk5eP39zWmB+0WeJ5xP5RQ3b2MxS3pP7JKSJefx4UCnc5Os1bMFLe5ybs2cITHCsjk94r3/fn2/N2qhNnFQMvv8XBVBE27HHR09tgyQWGeUf/ZN+zSSb5gbrpRaeoB1RJnVY=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by SA1PR12MB9003.namprd12.prod.outlook.com (2603:10b6:806:389::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 16:05:32 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 16:05:27 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "dave.hansen@intel.com" <dave.hansen@intel.com>, "ravis.opensrc@gmail.com"
	<ravis.opensrc@gmail.com>, "daniel1.byrne@intel.com"
	<daniel1.byrne@intel.com>
CC: "xuezhengchu@huawei.com" <xuezhengchu@huawei.com>,
	"ying.huang@linux.alibaba.com" <ying.huang@linux.alibaba.com>,
	"sj@kernel.org" <sj@kernel.org>, "pravintamkhane@google.com"
	<pravintamkhane@google.com>, "shakeel.butt@linux.dev"
	<shakeel.butt@linux.dev>, "riel@surriel.com" <riel@surriel.com>,
	"joshua.hahnjy@gmail.com" <joshua.hahnjy@gmail.com>, "david@kernel.org"
	<david@kernel.org>, "mhocko@suse.com" <mhocko@suse.com>,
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
	"ljs@kernel.org" <ljs@kernel.org>, "Frank.li@nxp.com" <Frank.li@nxp.com>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "akpm@linux-foundation.org"
	<akpm@linux-foundation.org>, "vkoul@kernel.org" <vkoul@kernel.org>,
	"nifan.cxl@gmail.com" <nifan.cxl@gmail.com>, "jic23@kernel.org"
	<jic23@kernel.org>, "dmaengine@vger.kernel.org" <dmaengine@vger.kernel.org>
Subject: Re: [RFC PATCH 00/10] mm/migrate: dcbm for Intel DSA, on top of the
 batch copy offload RFC v6
Thread-Topic: [RFC PATCH 00/10] mm/migrate: dcbm for Intel DSA, on top of the
 batch copy offload RFC v6
Thread-Index: AQHdgZ7/nL1MoyOYSU2aWpxlB860k7dITMMAgAALi4A=
Date: Tue, 1 Dec 2026 16:05:27 +0000
Message-ID: <7b080ebf3d371254721fd7b4eb027554521ec2d2.camel@amd.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
	 <886b3ef3-d5ec-4b09-9a98-c1522728add7@intel.com>
In-Reply-To: <886b3ef3-d5ec-4b09-9a98-c1522728add7@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|SA1PR12MB9003:EE_
x-ms-office365-filtering-correlation-id: 5739c0e2-5a6b-4793-f0cc-08df4fc4eaa5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|261028144727099003|56012099006|261021130227099003|261021123027099003|261026130827099003|261026121527099003|261026140227099003|261021135927099003|261102123227099003|10067099003|261021121427099003|261022115727099003|261022075727099003|261022113327099003|261022105027099003|38070700021;
x-microsoft-antispam-message-info:
 jTHstgq195cBVLv+xadYJ+uWYV5zVxlrT47ijvToxJFs5wTS9e6n1zjtNPfKC7kMofzpSd5j091ib2NtN1pmVGNp9Ax583mZQp3g78TAYxlDiPb82pAnHgIt/YRyi/tsgba13alkKnWEpFvuaOh52PSnkEuYnyGDw3mYLSDCWyv1tfrli+YvKvLtu7HC8FkBpmQzrCs3eQp+Jq0Y3ovms6zDMb2rRJLKMI8ASZGR31tUoFkwHT4O2gwBtH2yxY9k27CU5uJJUWUCL1pDP207Jr5g1YHy9Hp0HE/09YXbs07v1+wFhtujm09HZkPVCzGJrCmIsTcGpkUDFzuLwtCHwjsadlLn0gKD8TnVBjLiH9VHOpCSZFXWNM+/DuazYL6Xkz9tzEQsAR+4Kd+0fgJW9JcV+uKxhgdERKEIwNlkXUIjsK+t/t8z2zegvXb6MhiQFwR3M7/my+0WkGQxplpGSeSplr0Ccfrp0Co2YMaK14EB0COglvVZ7UlqKln5+EaxgIpPJuFmnG7YcwgtvtauSGFgshZB8lTVvdlXKx8s9tDATY2XMdwTHUlEUGVWCkigEM7YSRnnpn8ewLGGIsI19MRz4eo5PUYc4k6xHntmROGVy5QXItQDugqw+2TnwWvkQoE9I+ubDODkDF4KwiNlZxFjoMHIN9IaQtgHiX+k5I8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(56012099006)(261021130227099003)(261021123027099003)(261026130827099003)(261026121527099003)(261026140227099003)(261021135927099003)(261102123227099003)(10067099003)(261021121427099003)(261022115727099003)(261022075727099003)(261022113327099003)(261022105027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aStsYjN6YndLWFlGY2tTQWZsOW9mWnJ0NU1PNDN5T0kzVGtkVGtxNHE3ekI4?=
 =?utf-8?B?RkRmWmNmZ3JKR3Zrc2Jua0pVK25uQkptRHkvVmJPdHZUUUhjc0grajVibjd4?=
 =?utf-8?B?enphMFJaUVJQQlk5bkFTMFVyQ2RuMzJwSFNQbHpSeTU5cjRuYnFRZVNXbmpq?=
 =?utf-8?B?S0d4NnJhMW56Ly9RMlVuSnQxdXJsR0FLbjhYWnZydVlVUldrWkNIRjVZOTZX?=
 =?utf-8?B?VDVNOFZtQVZkdUdET3ZySUpKN1ZudjFGSThBUUVMYTRhQTZiMUNBcnFRcXg0?=
 =?utf-8?B?MW1DVy9EZlJWblp6M1g5cjM1NUh1Q0hTbk5xTHRsbFFMUVhRaVVoZlBQdFla?=
 =?utf-8?B?b1ZINnpwWUJnOXd6SWJ2dzdMaGNSTjNPT1dOd095TDFuVnNsa0dpR3dYdG1O?=
 =?utf-8?B?TytDYnFaWllpWm5RZ29uUk5sY1FzeUV5cEZLbzY0YWY2cU93M2QwNXZtdFFo?=
 =?utf-8?B?bVN3WFovZVA4VXBRUDdiYlhzSlA0NnFTNXpkUks0ZStYWHNDcTNPaFJwTmpH?=
 =?utf-8?B?T0xHVElPcmxpcHFFYUlMRTNqWitPWVNoUTgzNkhTSDNXVUJWL3JkbVc0R2o3?=
 =?utf-8?B?Z2hJcWVXUzdmTU82NmkxekhhalR0OXlnZUtjZE5xRSt6WjA3eTFSVGMrTUpJ?=
 =?utf-8?B?Zkt1RFYraDJYTkV1Q0RBN3ZwcGtwbWhNUVJSUkdKb3VOdExQRjh6RkhPRHJH?=
 =?utf-8?B?TGlUc3k3S3puRURGMkM0a3BvTVQvVlRiYTBhWnFuV1VpblB2TVdncDkvQ0VZ?=
 =?utf-8?B?V09LQ2JIS0VGM1piL2NzMzBQdVlEMGRRMGsyblJZWjhsSC9idzRGeC95Nmpv?=
 =?utf-8?B?Z05QeFBSYkU4Z1pSaUV4VGd3OEVaMncvOURGUk13K2NOWWJGTWtPSTJhV0Jv?=
 =?utf-8?B?a0FzZmJsUklEcURDbENSaDRJcFZBQk5Hd3VkV2xIODlYNzNCUkFNWUh6cUhV?=
 =?utf-8?B?eWVuUzdxWVlqeHRMYkZMZWszalZTNjdFbUxtN20zdGdMWGdVSmxBQmUxT1ZY?=
 =?utf-8?B?Wk52a05maTQxdm9MWDVkTVVYQVpGM096TVo1TDNGZG9RUlZVMzdIQUpNWVVP?=
 =?utf-8?B?Z00weURRNnIrVTVGVko2bzl0bVE2ckdiZUJaV2dDK1V1ZDcvL3RjMER5dzhp?=
 =?utf-8?B?b3BYSTlqS0Q5YzdSNE5JQVJGeGRaL1kzZlc1WkY2UzRIMFRvVElWaG1MWlRR?=
 =?utf-8?B?UTdZL3orSGRtNUpSWjFmOWVXZ0ZERHBvRExSUndLaTdkQmwveFN2RExZVU03?=
 =?utf-8?B?SWZRUktXenJPTzN4MTk1NkZ3dXFoWDJIb3BVb0kzOGNwT2tMVkJxNVpjeFg5?=
 =?utf-8?B?V3BBdzd0a0Y1T3FGRGp3WFc5RFA2K3BuQ1lpUEk0bDhVNHBWTU1YYlZKWTV4?=
 =?utf-8?B?WjU3dldPWUVFWjFWNEtaY1Z3TDY4Qko2Nk5iazJOR2NqdnlocktwVU5YNjFa?=
 =?utf-8?B?Q2liaEpUY2FCeDEwclRGRFNEeDc5R3cwNk5ReHRCOXZVanBaR2dMZmxwZ05G?=
 =?utf-8?B?NVROYUJvQmZiRUNmT1E3VWJUU1dLRXE2UWl0OTNabkgrcldmcUE1bllNbWVj?=
 =?utf-8?B?YkY2NFp5V1JWdGZCNURwYWdLYWhXZ3N3cGtqbDg5RkFjQmN2bXRCazd0R3BY?=
 =?utf-8?B?akVnS013dnZqY1ZUSzRjQ0lyNVR1YnJwTHUyVEs5Qnp4UUJteTZGNDhSbUk1?=
 =?utf-8?B?Y3BMK29kUldhY2VUVE11V2dmbWlOZ2tXV1ZLZ050b2xkUXV0SlhiT1dsQUQz?=
 =?utf-8?B?bTJGeUdReXJDNWI3WEUrdEplOTl6Q0RkRGlOejJiWkpVSVFCMENnemxYaW90?=
 =?utf-8?B?WWhjZ1RIYWxLdzdxOUR1THRFQ1JXcDhQR25KWVltazhNbnpsL3psdzQ4OWNK?=
 =?utf-8?B?c3RrNGJnZXkzcTEwTGF5OEdrR1duOHhKeDdNbFBZc29DSGt6MUFaeVZyenF5?=
 =?utf-8?B?dHVXZ2t4am1RTlQwaURPZnpRY0RxTVdkNlkvUlBvUlg0dDRCUGV3ZEdVQ0lx?=
 =?utf-8?B?S25ZcU1MZVhGZnEwcVNyYjAwZ2N1UzdqdDdBWnZxZDh1U0Y5N1Rwck9wQ0hZ?=
 =?utf-8?B?WkllMlVYY0l0WFdpSENzYmphcjdFV3E2SE01OWFwV2QzaEVKUHQzMjBiM2hu?=
 =?utf-8?B?NDNXRUNZL2Jzbyt4SkF2NkpqSE1BUXJ6R3VjQkx5ZlRLenA5bkhPbWRkVE1m?=
 =?utf-8?B?N0gxVGI0blF6WU96VGpDTXZ4cUhCUmhXQWtiUDZzaGtkMjhTN3hNNjRpN0cx?=
 =?utf-8?B?Z0pGYW1iUzl4STMwTU9ERktpSUVaenZuRHdnOThLWit3encyZ2ZkaTgvdyta?=
 =?utf-8?B?Q05jZjVDK1JoWjQzbHpxR2pta2dHdUJiTGZJOHZjZ25HdHVvK0dpdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <6E078146F0359440811D09FEBDC5E575@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5739c0e2-5a6b-4793-f0cc-08df4fc4eaa5
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 16:05:27.8621
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JsKkueqItV884pHrumqi1bAZdvY4k7jO6DkKtDDFePzUwI6PV/OU7Jo1TopS60h1hG/bL8irqgqodf7l9wCJUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9003
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5E59740005
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: w8hrukt5dm1b51tq7bktnc7jdqcc93a8
X-HE-Tag: 1796141165-388641
X-HE-Meta: U2FsdGVkX19mdGTN+RahFUn3DgKnM4e5x09qd/nhqwiBM+pI/tjuxZUbli6fUpzXU6t4e4CpbMR6VxtJRztKzjnA3jAxXl5PwEipgqBKpbxk01us+UwePvWhDa0hshJTZiQ/Hu+z7HjXDn0D5b50TUYJh4ut8CcJLrhlAH5BM6U6Kf1vWCpdmo3DZIaWX9xMn4T1nkv/D2C7PI5pUSjYecsL3irQdB0vPkjZIKiTGorzs+DGy4VidX72uCvMRjgIu6tLGZvpXo/tytpCGJHZa5MhYXJNP7NJ8ybyUXhcTSiwG+GNtLUlu/JU+BL8sQsIQgAptZNJowA04pPx/gQKHgV90D9vsDfp+LtlV0KnlL5BcnHG8E4Hobox5UjqlMqDAS8gCME/0TaUMLsj7P2qXEybm6OJ+MFVkap16P8pEYvPeBo24AWqs6n8ybqVu2kURRccUvV5nkqEdraEHrl4Cbhq4jdy5w0ycGxnyYdbKf/Fjq+E9mACrRNQVeZz2vFzfK4JXotdj00L5ekdFPD+Lwcq2lR3Z4N74E3y1qQZc4OfhRbCySTcwCJuTCxKmKmRGm9LNNR/nxxUemhCJEvWK/Kr4vRCLNvgudzjVjrzZrSoeanVt3lgXwdMlJeEOgDZ41AYTxcW3MWltxL+aJlHADcVvX2ZaykZsvA7ra0GhfveziWNRRQV5D6UOykuf9XZMKEPx2TRlljefK4qz//E3blnY9dwMVPURoyjdEj6HDoOmgIUN/g+t45JFr3ynj7qbgAULPZfweoMi6rwE5FkshHgNJOSRkIHHRSLZQJdNfF6Ycr9k0+zmVzngq3EYGg/dVE2R2lHVFcP8L3kI2H0m34QUn2VKM3wXLS3GvAlYl6c1XLFx+En95ur109yGDXzipiAdrWDP1v0OcKTdTyBPcR0NypKfRUSICvnG6JMLY1rtUSSK62znwi3BYKql1Ki+M/gVia+JhfnVDawxZs
 PynK+Bic
 +ZpiM+VeD6MVIBXcmGSIqdUEkBI5Fi2euNTmLGzQNBjj+RoKw9uQPxM8DlVLVCSSG1HOqulWBP82ZTpQe+7b3MCD6DSBhfzyAZozUG6rwjHnKXpBLX9I7UivCFQcYED+cBbPFMAp2D6KWwmXtbyPU33yxh4jqf4NOxtlLYipBVFN7iO/wEuv2DUcEKEthN5aiOPa8lGnX2WZlzn2NUZW2NRiR0GAPR056mHWVqL4NAUCYUD9p5oIx2jVUHAaeefyMJOyKnkwfWaD+JxJzob0GscjQqqw3OnUytuNhRVkXR1AFuAKXbAHylu5OLH4uqLGGfzhESinboJNctRZG78M+ALM8E0nxhGIdZPO5X/1Q5AvMQmtz/sH9mlpk+V/3aCjAdImxRQ+w3fnkCR3fmbzZEntU6YP3J4QKSyZRMQhiwa7UhsI2qlqdFc023/kersnyzgq8RcSlXungCw2hhmS/nCmol3I5F04coXBx+fWOozu3hSz35EA0oLEvn8u+uPivZuV8jLJ9H68W7wnETfld2L4x3nW4hIVUAHgdn8boEesQ3JwLAhXh3WTEsL1wRzKjsayCWVv0Mkwmcqdq5K4gpK3ykqnHGx8budgWVkr7yfzciI/1lLrZYHteKFt9pgUiReHmKj3k5fQGu0CdD297IH3ehx/2IuwrWTDtzHIOpqO76qxTS/RSKomdneWSx7/48S0QmbaPRnfo/+jAj+6kuUP/KDjnr3hv5h1KwBoMa4oCaYRFa1FZL4Wt+XXAKB2ROSegkANU3vURN2w2Hm+J6Oe66XJ2X/CjX7hCPJZIbjca5zgk5eBtjR5Cso8Fsig9MZ/eXl6/QFOceWaThuj9ygjGoeTp208/5elPhNG6U7lr/6bwmpG0Q6MtFBiNrgs35C4ndTD3elIdzjSNiT4XYgtCIxSDojnT4j1L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDA3OjI0IC0wODAwLCBEYXZlIEhhbnNlbiB3cm90ZToNCj4g
T24gMTIvMS8yNiAwNjoxMiwgRGFuaWVsIEJ5cm5lIHdyb3RlOg0KPiA+IFRoaXMgaXMgbXkgaW1w
bGVtZW50YXRpb24gb2YgZGNibSBmb3IgSW50ZWwgRFNBDQo+IA0KPiBGaXJzdCBvZiBhbGwsIHdo
YXQncyBhIGRjYm0/IDspDQoNCkhpIERhdmUsDQoNClRoYXQgbmFtZSBpcyBtaW5lLiBkY2JtIGlz
IHRoZSAiRE1BIENvcmUgKG9yIENvcHkpIEJhdGNoIE1pZ3JhdG9yIiwgdGhlDQpyZWZlcmVuY2Ug
ZHJpdmVyIGluIG15IFJGQyAiQWNjZWxlcmF0ZSBwYWdlIG1pZ3JhdGlvbiB3aXRoIGJhdGNoIGNv
cHlpbmcNCmFuZCBoYXJkd2FyZSBvZmZsb2FkIiBbMV0uDQoNClsxXQ0KaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvYWxsLzIwMjYwNjMwLXNoaXZhbmstYmF0Y2gtbWlncmF0ZS1vZmZsb2FkLXY2LTAt
ZGE5NWQ3ZThiOGEyQGFtZC5jb20NCg0KPiANCj4gTG9va2luZyBhdCB0aGlzLCBJJ20gaGF2aW5n
IGEgaGFyZCB0aW1lIHVuZGVyc3RhbmRpbmcgd2hhdCB0aGUgZ29hbCBvZg0KPiB0aGlzIHBvc3Rp
bmcgaXMuIFdoYXQgc2hvdWxkIHRob3NlIG9mIHVzIG9uIHRoZSBsYXJnZSBjYyBkbyB3aXRoIGl0
Pw0KDQpUaGUgZ29hbCBvZiB0aGUgb3ZlcmFsbCBzZXJpZXMgaXMgdG8gbWFrZSBwYWdlIG1pZ3Jh
dGlvbiBmYXN0ZXIgYW5kIGNoZWFwZXINCm9uIHRoZSBDUFUgYnkgb2ZmbG9hZGluZyB0aGUgZm9s
aW8gY29weSB0byBvdGhlcndpc2UgaWRsZSBETUEgZW5naW5lcywNCnRocm91Z2ggdGhlIGRtYWVu
Z2luZSBjb3JlLUFQSXMuIFRoaXMgbWF0dGVycyBmb3IgYnVsayBtaWdyYXRpb24gc3VjaCBhcw0K
bWVtb3J5IHRpZXJpbmcgKHByb21vdGlvbiBhbmQgZGVtb3Rpb24gYmV0d2VlbiBEUkFNIGFuZCBD
WEwpIGFuZA0KY29tcGFjdGlvbi4NCg0KVGhlIENjIGxpc3QgaXMgdGhlIG9uZSBmcm9tIG15IHNl
cmllcywgd2hpY2ggaXMgd2h5IGl0IGlzIHNvIGxhcmdlLg0KSXQgaGFzIGdyb3duIG92ZXIgcmV2
aXNpb25zLiBGb3IgdjcsIEknbGwgdHJpbSBpdC4NCg0KVGhhbmtzLA0KU2hpdmFuaw0K

