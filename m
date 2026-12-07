Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C837A606A338
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cOHVWnil
Received: by kanga.kvack.org (Postfix)
	id D4C916B00EF; Mon,  7 Dec 2026 01:34:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFD416B05B0; Mon,  7 Dec 2026 01:34:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC4E76B05B1; Mon,  7 Dec 2026 01:34:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 355186B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:34:00 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A409CC08CD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:33:59 +0000 (UTC)
X-FDA: 85516221798.24.F5F6B2E
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012037.outbound.protection.outlook.com [40.107.200.37])
	by imf16.hostedemail.com (Postfix) with ESMTP id 6F76818000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:33:56 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=cOHVWnil;
	spf=pass (imf16.hostedemail.com: domain of shivankg@amd.com designates 40.107.200.37 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796625236;
	b=RCcQ1+lrSY7Nvsvxwm9ArT75cptBDg+YI6ocGDNv4YDgxUgSRq6ToBYvzQbhchcQa8dh/h
	9zt5cRvjMA0jGbCtEmvIecA9hC2FUPyZKbdmh4+QtO8+vej8kRGs/BFIU9nzQVE/fFxox8
	weVwBsBb7mWzHpcOuMz4WD2E2f9RR98=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796625236;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N7Z8OWldXh935cOP/t7dow4DeYMSYP9Tlurzs1ARfcs=;
	b=KOZMwzUNmPxlFARGF1LhNHLYxsMh6nGFb5XNaX9pdJZiAeWbIZzeEAJsO/kehspRSpy/MB
	h6GFssyoSMBsSBi12h9w4/xzOzOISLvxtPAxLiQcSQa/cohfpLcp6O0Zx7pGYDM7bwMhtX
	+rmrbyV30LVk4NEWhSlrUZ2gn7+NsxI=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=cOHVWnil;
	spf=pass (imf16.hostedemail.com: domain of shivankg@amd.com designates 40.107.200.37 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=llmTLMlKyqIOVHBa7aE3E3Oe8eW+WJrHFoswiED7oyZNOj5jnmM+23HnEwJvyohL3Kelwyi9b4jpIN8BoE6gsik4ZPwHdv7amXFbsHc2tPwYT0xslPOMCNc1qDpgYKkU7Cmkgnk81ff3uqLK6MmpqwYSBclhCnkTdNULZ7aHlzWe+qrTHAfHQlnUeWBhRbumT17Zm+XnXaEcQvMNVYNsCdUmX0et7+1sxtJBU6AraSfZ0o3lHi1MEKqfecqjLH8SnF3041l3VERoNGw17k7Su0QZXpFgDAKCPJKl1EtQeh99QbbDjdAQnYczYQ3gH8UI29LdBThDSC7JTHzrxh1MvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N7Z8OWldXh935cOP/t7dow4DeYMSYP9Tlurzs1ARfcs=;
 b=TqeXqSX7dusLbjX/JKkaYGVBzy8mTElpFH2upP9Tl1cx5frdkuX0x8HLYl11wVmr4/opu67YmlaSOLK/nVPnUmYwvv/MJ8dp6Z7h7S6Gf6KmUpne4CXuRSS+1jB6D4eM76Rwzrl+ixISbUFU0gTlTaGDlGkKqioAd78Xrj3i7d8+jWIslq1wyxbeb1YXHz9YG8zl8EQRSLpZkZkBtm4pawZMNKiRaHiIrxOjkh6gGjM+80JBlHXvb+qIO7v48zRCnTbR2BB0juvpSzSEs53cGIMh48qtbgjnUMGLnJojKth96rvSV9jAYO2fueC1ikI3WZwIG7Mba00rbSqYxsz+fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N7Z8OWldXh935cOP/t7dow4DeYMSYP9Tlurzs1ARfcs=;
 b=cOHVWnilZhCiCQScfOcUzcIHaV/WFyzcjpCeBam8kT2idJK3xhIrtLybKww5/oYu9JGW1YCLTZkxskQcgqjiv165vgzz/F6Poc9vQ5CLRnoZyZkSd916AK2w+4Y11S8j3/nh7LsmrRMe0UGl0XQeCrDNq79JbRscL3C8o0LwC0w=
Received: from BN9PR12MB5259.namprd12.prod.outlook.com (2603:10b6:408:100::17)
 by DM4PR12MB6543.namprd12.prod.outlook.com (2603:10b6:8:8c::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Mon, 7 Dec 2026 06:33:50 +0000
Received: from BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed]) by BN9PR12MB5259.namprd12.prod.outlook.com
 ([fe80::122c:cca7:c2b3:90ed%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:33:50 +0000
From: "Garg, Shivank" <shivankg@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"ravis.opensrc@gmail.com" <ravis.opensrc@gmail.com>,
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
	<liam@infradead.org>, "gourry@gourry.net" <gourry@gourry.net>,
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
Subject: Re: [RFC PATCH 03/10] mm/migrate: add copy offload registration
 infrastructure
Thread-Topic: [RFC PATCH 03/10] mm/migrate: add copy offload registration
 infrastructure
Thread-Index: AQHdgZ71MxSMNxUDcUyhi3LAHUwzabdJzSCAgAdZdYA=
Date: Mon, 7 Dec 2026 06:33:50 +0000
Message-ID: <fb4d2a9b35f45e420c2b8e85cc62781191fc06b5.camel@amd.com>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
	 <20261201141259.2124188-4-daniel1.byrne@intel.com>
	 <sashiko-outbox-245938@kernel.org>
In-Reply-To: <sashiko-outbox-245938@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN9PR12MB5259:EE_|DM4PR12MB6543:EE_
x-ms-office365-filtering-correlation-id: 03b8c845-ab82-42d3-f887-08df542c0e17
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|23010399003|7416014|1800799024|261009223027099003|261026140227099003|261028144727099003|10067099003|261102123227099003|261022105027099003|56012099006|4143699003|11063799006|261021121427099003|6133799003|22082099003|18002099003|38070700021;
x-microsoft-antispam-message-info:
 ZXJsT6iRXclzr6tE8PpDFteHm4tbJuyGb2OCeopAzNG5ARLR3wpuIKS/Ly/qT1NK10KzAQL4sPoUZMdGVoJe4t5xSnFTXolA30No5fMQ6ddl+qUjNXdi9In/NhZ6OvR6b+Vtct48/1axo4E+GmfgjfLu80XU8GnXrDmjCwEuGarNFgKpueZxVFSSFYpaR1xYQk+M73CSrOdVXbWpR0St0VAM1TlzF02WHnxr3jZTEfCeKg4oLOSBci6MCXKLaYQ8v+My9ttu7D8a+ciYXxalTQa4C3RQt1iGTcr7jffngaqZ1tLZsjB/LenlmvUOpJZLYwveJ90FBfjPNUAJbZ2tZaO26FWqfb7yHZz2iMJJ0hUF0+VsYHWLtQiblrKJmfQ+DWg014eQjak2ySZKBrvJf+WF+Tw8B2RiBkXWs3KUtCKauAsxt2W1QrVpLJ8myn7ipy/7OEDgnqljQ0pFP/sOxYVkhAuY8hvxpcTb61QglDug1qhih0lQytCNUKCUDSnbGQTuyHJWe9P1zHAYgdqwbGOHi2t1K6YGYTq6GLnJATZoQvNyxEw+3KleOPuIdMqbYGChFKPYTM4LQMV6yWZ3r06mnlultqwmeFFv+Z4CmTAM+2BoIfJuf0UpjsTDNnfdNUkneFAUR+FuoT2NVqsEw7n4YzwS2BSvqr0HBpwUHAzt92Lu5kaUcTpTAYAj1KfPSqg8urR5l9fYAT1fhky74h/IT+8KAdumcK+j0QNvURI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR12MB5259.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(7416014)(1800799024)(261009223027099003)(261026140227099003)(261028144727099003)(10067099003)(261102123227099003)(261022105027099003)(56012099006)(4143699003)(11063799006)(261021121427099003)(6133799003)(22082099003)(18002099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WWVIdkZPYmpacmdRL3BPOXJPbUYvMWhnZFJ6ckR4RUxPSVA2RzVUR1ZCSDV3?=
 =?utf-8?B?R3dnWFhHUnBQSmZXM213VHBqczFmSCtRUjlwTHBXQlIvbE5TRTNndndCNy9n?=
 =?utf-8?B?aSt4ZzZ4WVlZZlVLeFUyR05LaWFEMTNMTXRnamo1SE0zaHNlR2JQYWRCYmoz?=
 =?utf-8?B?ZXQ5YlRlNlNSSzdJSDNWM2JVSE1RVVpacmJjOXBxbWxPdldySnZBcE4xRXlT?=
 =?utf-8?B?Y1BzRDlPaEZjSHNPWFp0WkQ1U2I4STY4RVJuWUJmQWIzN2NwUm1jL3Vidkxv?=
 =?utf-8?B?eFhFNlhmTWlEL3dsL1FOcDZOQy9xVFU2R2J5VU9jSUJYZUMrdVBxVzN5VXJj?=
 =?utf-8?B?MUEzU0k1TkY3L2V3bUh0T2JxZ2Q4RUJXcGpzQ0JLeDJrandlQXRhTVBGRGFE?=
 =?utf-8?B?TllLemJTUVNuVk5yV1RBbHZDeGo4NjVETmtCTXRWT2RuZzFJZkluSEFVQ2Er?=
 =?utf-8?B?STF2WmhKc3VoeG1zRHNQckpCdEQ2T05BeHJYTVEvand5d1lTMnBHZ2tZMTYw?=
 =?utf-8?B?YjBjV1JQeW1yL2lKVTBUQ3IxMllIdFYreUJGR1BQNjVBaUFORGloZjFlUm5S?=
 =?utf-8?B?OHRSZjhXM2RET1RSZ3N2SGswNzNpU2hxeHpXUFAvSVp5VjZoa2tsQ0FRZVFN?=
 =?utf-8?B?bnR4ZUtRWUZoeVhpR1VtQWhlWlpFRzJqMGF5TExUMXJ4bzc1MU1Id1hlalZz?=
 =?utf-8?B?SU5HZG5FbVpSRVRPM1lPUkJlbndoNG9xM3UvakR2QVhsUXdFTjJ6U0FBcExI?=
 =?utf-8?B?REsyTi80STMyTDc4TmQvUHRLMFM3bVp0NlR2a1dJNnl1Zjl1bmpFMUsxOVZn?=
 =?utf-8?B?YUUrRXNpaUF0MW9HczhabExPVVBCSjUzd3ExVHh5UlJ5N1NtYUVUdGM3a2xw?=
 =?utf-8?B?R0pVWUJuSFJLZWpBUFdvSERrN0dPRXh2ZmJJZXlLRktwQTF4ekVnb2pBd2hv?=
 =?utf-8?B?K2dwZW5tNDg0eEdaQ1JzcEMvekExMS9uUDgxUlo3TE9idlJuSkx3QnFQUjRF?=
 =?utf-8?B?ZXZXczEyMlhnam4wamphSXNSU2dqZ0NJbXlXWi8wYnZDdEpjQis4TUk1bEp4?=
 =?utf-8?B?aXF2b1prRDluVklpU2V5SFVPWDJSbFQxRG1YK3puMEZzS0w0VFM0ZGtHcEo2?=
 =?utf-8?B?Mm91NThSL2dsRllKcVAyVTYxQkJxTUdTWnB4RFh1S25lZGFtQVY1TUREUzZ4?=
 =?utf-8?B?eURhdG91YVRlL1dDa2YxSU1icjdpdk1aRFMwTjQzNmhCMU5ueFRlQ2NMNDNE?=
 =?utf-8?B?TEg3Umo4T01HMUxzYjV4ZkZYZDU4UnNMVGNsd1NuNWt4dWVzWmlsUklkL3pK?=
 =?utf-8?B?VzlLZDF4VFpkanhncnIxbUgyWEFNa1M3TCtJVjdxSTlENm4wZXJYWURBT1lL?=
 =?utf-8?B?bjdrNExFQllubzlYa3hLWVU1MWhwQnVtTnpWdkcxRm1zeWdjdXRxUGh5Zkg2?=
 =?utf-8?B?NEdhME1aWmxxb3Y4WDVTWGRIVzB3bVBPUkVkRzJUTmIzMWtibldYR0pFTEYv?=
 =?utf-8?B?OFFKcStlRnRhcHdaZXllZ3pUMHJFd2lxYlQvaURCS2p0MWYyK0NDMUZscmsx?=
 =?utf-8?B?ejRJcjh4NmpNcHFtM0ZoQk8wNHc4cE5OU0hIQ1ViNWJDbWxNTjUwLzFWcjJa?=
 =?utf-8?B?d0JZeGowVDhnaThZZmgxN1pCSG9BdWRaUkJOcWZSRjV6b3JPaUxJR3JSSHZM?=
 =?utf-8?B?ZGpsNU5jc09IQmhHUmhyV29nV0FNTFYrWmsxMTdwekRtSjBxdElLSmtWNUVN?=
 =?utf-8?B?elZibWQ4cEs4Tk5IdEVaak5NN1lZcTYrUjZ5RE01dEFaV1hvTXhSL2IzeW5k?=
 =?utf-8?B?SDRLR05kUUlEMzFSTEFOZndTVHc5SmUvdU9xWEljd0srMUlTKyt3YTg1YkxH?=
 =?utf-8?B?M0hvWW53QmRCajArbFVNaUI0MGtjVUc5VWFvajN1UThrQm1GMFEwZE54U3dB?=
 =?utf-8?B?eDVUV250ZGNKb3J6dXVWR01mR3lxZkVOY1VQTko5MXc2S0N2a3oxVER4M0Y5?=
 =?utf-8?B?UjAxYnRmay9xYy94cmMvL1FmTVJFWGVGS2F6Lzc0UDl4YjB1eVpqSHludXNm?=
 =?utf-8?B?MWhoemViNlY4RGgxdGtYRVlib2xaS2V5RG9QUEF6ZnAybjdiVnVRdGdLd05D?=
 =?utf-8?B?QnIyQlNBVDBjR1J0Y3RTMTFCU0N5UG5peCtVeXpNR3AzWC9SaEZZRmpPYnQ2?=
 =?utf-8?B?U1NWRmMySDErQ093cWxFODlZNzhBMHpVTGZTM1N3Y0tJL3ozdmFVaGVobVd6?=
 =?utf-8?B?RWFZQjdYZG9lWGhuMklxN29zOGVJQnZCbitnSUt4TFFCY05HKzA4eTJKM21s?=
 =?utf-8?B?SXhWWGEzcU1iblpEdVRvU0ZtUEZLeFo3OG5pTXpuRW1HUENtOE91QT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <738F8AC5A248924299B3C4D865F1DE41@namprd12.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5259.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03b8c845-ab82-42d3-f887-08df542c0e17
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 06:33:50.1327
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: r4t0E7Mpjio9GpK7wiLzZ/qPfVTTcfpPi6oIweNCgsOFBJ02LLtb+flVmFMeHr8h0CqicpbALFDCoSnSCkzTFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6543
X-Stat-Signature: 1rodw58cmxban43umkpoju8dx16si4se
X-Rspam-User:
X-Rspamd-Queue-Id: 6F76818000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796625236-318106
X-HE-Meta: U2FsdGVkX18l4fvUHUmQQ03TrASibsufFHirjn1Xd82pxOcl+zYmxE9RG0PFCOQvSh2wkXQWfoaxQI1eVV9XnxVpYrisHO4rs9gTbCayDvr3+hqBJsAmz9BQgkfFQKILc6yvedVc+6+3lMyaCqpNifeK45rIf94oG6RzlTiNeDPt0jn9NRdrScZZRx4DlUtU9RdQW2QNwIiMhvvqG8z+Vpj/8anOcdAwrvmcqISWG/dyN1iEkD2yMG8KaeoVPww4JZyCm1MZvll+hhY2o7G+Lc3pDH9Dzfbix8KrU259kjplRI1HsDZzdDq/94xDldB6V6CtBGs+wuEwf7TKglaNXUDhaSl/ghpZCB7bzji2AqCMCaYnFi2YtC4IPFfEIwECsaz8J7gcOv3IFwMhlsbfwfdEiqT9e9S3bGDHx3OM3jgYGFSX3jHCrpb3oRa96LGeZQH0qBK+yOMLzN5Tbtv4B68F7Yc+8Ic27+oAcwGWvFLUfiTj/imIqvNOBobWQoe3xIw3cOvKpzUSo4w5aUQU92J7YUcUSw/uAokMVBbihVUC4AK3BAstsSa7eZPxWCJKvqkDc1PwTVKYM2/6tYK7a4MpXdcdiWwAzMqm3rlx0i/psTVGyzkLsyMuBWCpeEB/w2ij8DtG7XjnyWNYAdbDfUUcPyXwLtSkorAMltWKK98FehbJBdBqdmi6xiyk8OeSFkRAv5Klk4mCWjWtE0TcVlLh7HPB4iEEPjZ9yT0cocCI8hX2T7aRAmeaUcT7cmGTKJ9M4xbAzHiHlEnS4ZHbEouXyDiY5scTFtvOPKOxxlf1YpXnQFxNuUuL25IU9kh+nkz508i5UqvQLozYP+kRBkE7LLi+GTuEvNk08+E5QBWrAYe5pSpJ95F92+NVnkoEzazBodIntgqnTkMJEoUkduItJUbIa/9xotfAzVVn1aiOxmwcuqNlMhRhk+UMs+mJQv0ZulhmiBGxrAzPiyw
 9Da6JnyL
 FHQZ/gugYek4/LENWwOhcCO9DaF/NOYKrGCAxqLc8ENDk+boLbgLonxxtWoNtiLJEdb2CLFyKyBfe/F8EknnU8wFfu6TOP/FFMsdgQovc8IaYjRaDyEfFvgO/9NLLiuCfiJ0K/PdZGXEOQa+VPjUdYUBk588g+9bQlkb8TLBe8pxtR5K48eSS8u5xPoCrJadBI4grAs0tzJdPnOHQhEnM8eZ/OJx33v4eA///gWBM8+eJotiR/hPi1gV4cYE49mSBIOeLP4B3WCMFyfOSxmkm+WPhlGIsNJaLDyKg4Esq7E7Gfo4DJDAe/ptHs6xKZVKsaPcTQy/fC3b5nCj5IRgSgU6mx8KGgcqDcwMJOYG28JbIH5xViCEXzghGTinrfkpHrl55/jURjGFGdb+xPzjFqPTRUyTYrh1wEcBO1z5I04m2nTwUe0DB363XF7ZGH5AdKzGlfN9zwLPP5ty80LK6Du1HZhmanWUfc3gtcnOTRQcDPH6RPID5KNuupfitvZ/47DQIgOKP6xgpElSTtnU7faUytWvVkNk5CkJNHvRTdDgnRqY27hdqcP05GX4Y2G15vGMPTJX801NJlCCLXoao6gX7WmZRy7CNc6hU43g8kKHvpzVUVlvcWPx/W5Hj3ysFINNamHkaKuIjs8MWcS2PX5BmAnPU3CowcNgMlTevqKv01Q2J8et1tfBfvLY7pg7T6YW8kJ28kW0j//lsSioK5MM5SO67OgdY5k70xuVkkT5RsOX70+CAVIcRNUeN969Mt602IvAHXpqkHGfsvDNFmfzhsnNe3M0koBz+GEp0hTqa9SmgC6qX0UY51k/2klqmf1iEcoPAVi/4f4Ds7TQyuV7Dw/fYMsuTwIJ+8R6W4e1gji2rT4jpsmtJUYHs+1EE7plIfMqmGks/RaNB4e5uXOzWqgf9v/5evcxI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDE0OjE5ICswMDAwLCBzYXNoaWtvLWJvdEBrZXJuZWwub3Jn
IHdyb3RlOg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJl
dmlldyBmb3VuZCAyIHBvdGVudGlhbA0KPiBpc3N1ZXMgdG8gY29uc2lkZXI6DQo+IC0gW0xvd10g
bW0vbWlncmF0ZTogTVJfTkVWRVIgc2VudGluZWwgaW5jbHVkZWQgaW4gb2ZmbG9hZCByZWFzb24g
bWFzaw0KPiAgIGFuZCBwYXJzZXINCj4gLSBbTG93XSBtbS9taWdyYXRlOiBtaXNzaW5nIHN0YXRp
YyBsaW5rYWdlIG9uIGZpbGUtbG9jYWwgb2ZmbG9hZCBrZXkgYW5kDQo+ICAgU1JDVQ0KPiAtLQ0K
PiANCj4gY29tbWl0IGYyYTJjMjA4ODA1MzRhY2JlYzUyMDE2N2Y5NmM2ZTMyNDFiMTMyNGMNCj4g
QXV0aG9yOiBTaGl2YW5rIEdhcmcgPHNoaXZhbmtnQGFtZC5jb20+DQo+IA0KPiBtbS9taWdyYXRl
OiBhZGQgY29weSBvZmZsb2FkIHJlZ2lzdHJhdGlvbiBpbmZyYXN0cnVjdHVyZQ0KPiANCj4gVGhp
cyBjb21taXQgYWRkcyBhIHJlZ2lzdHJhdGlvbiBpbnRlcmZhY2UgYW5kIHJlYXNvbi1tYXNrIGhl
bHBlcnMgYWxsb3dpbmcgYQ0KPiBiYXRjaC1jb3B5IG9mZmxvYWQgcHJvdmlkZXIgdG8gaGFuZGxl
IGZvbGlvIGNvcHlpbmcgaW4gbWlncmF0ZV9wYWdlc19iYXRjaCgpLg0KPiANCj4gPiBkaWZmIC0t
Z2l0IGEvaW5jbHVkZS9saW51eC9taWdyYXRlX2NvcHlfb2ZmbG9hZC5oIGIvaW5jbHVkZS9saW51
eC9taWdyYXRlX2NvcHlfb2ZmbG9hZC5oDQo+ID4gbmV3IGZpbGUgbW9kZSAxMDA2NDQNCj4gPiBp
bmRleCAwMDAwMDAwMDAwMDAwLi45Nzk0MWViZDQ5NzkxDQo+ID4gLS0tIC9kZXYvbnVsbA0KPiA+
ICsrKyBiL2luY2x1ZGUvbGludXgvbWlncmF0ZV9jb3B5X29mZmxvYWQuaA0KPiA+IEBAIC0wLDAg
KzEsNjkgQEANCj4gWyAuLi4gXQ0KPiA+ICsvKg0KPiA+ICsgKiBSZWFzb25zIHRoYXQgbWF5IGV2
ZXIgYmUgb2ZmbG9hZGVkLiBBIGRyaXZlcidzIG1hc2sgaXMgY2xhbXBlZCB0byB0aGlzLg0KPiA+
ICsgKiBBbGxvdyBhbGwgcmVhc29ucyBieSBkZWZhdWx0Lg0KPiA+ICsgKi8NCj4gPiArI2RlZmlu
ZSBNSUdSQVRFX09GRkxPQURfUkVBU09OU19BTExPV0VECQkoQklUKE1SX1RZUEVTKSAtIDEpDQo+
IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gU2hvdWxkIE1JR1JBVEVfT0ZGTE9BRF9SRUFTT05TX0FM
TE9XRUQsIG1pZ3JhdGVfb2ZmbG9hZF9yZWFzb25fbWFza19wYXJzZSgpLA0KPiBhbmQgbWlncmF0
ZV9vZmZsb2FkX3JlYXNvbl9tYXNrX2Zvcm1hdCgpIHN0b3AgYXQgTVJfTkVWRVIgaW5zdGVhZCBv
Zg0KPiBNUl9UWVBFUz8NCj4gDQo+IEluIGVudW0gbWlncmF0ZV9yZWFzb24sIE1SX05FVkVSICgi
bmV2ZXJfbWlncmF0ZWQiKSBpcyBhIHBhZ2Vfb3duZXIgc2VudGluZWwNCj4gZm9yIHBhZ2VzIHRo
YXQgaGF2ZSBuZXZlciBiZWVuIG1pZ3JhdGVkIHJhdGhlciB0aGFuIGEgdmFsaWQgbWlncmF0aW9u
IHJlYXNvbi4NCj4gVXNpbmcgTVJfVFlQRVMgaW5jbHVkZXMgQklUKE1SX05FVkVSKSBpbiBkZWZh
dWx0IGFuZCAiYWxsIiBtYXNrcywgY2F1c2luZw0KPiBtaWdyYXRlX29mZmxvYWRfcmVhc29uX21h
c2tfZm9ybWF0KCkgdG8gZW1pdCAibmV2ZXJfbWlncmF0ZWQiIGFuZA0KPiBtaWdyYXRlX29mZmxv
YWRfcmVhc29uX21hc2tfcGFyc2UoKSB0byBhY2NlcHQgaXQgYXMgYW4gb2ZmbG9hZCByZWFzb24u
DQoNCkFjay4NCk1SX05FVkVSIHdhcyBhZGRlZCBhZnRlciBteSB2NiBwb3N0aW5nLiBJJ2xsIGZp
eCB0aGlzIGluIHY3Lg0KDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9tbS9taWdyYXRlX2NvcHlfb2Zm
bG9hZC5jIGIvbW0vbWlncmF0ZV9jb3B5X29mZmxvYWQuYw0KPiA+IG5ldyBmaWxlIG1vZGUgMTAw
NjQ0DQo+ID4gaW5kZXggMDAwMDAwMDAwMDAwMC4uMzM1ZGI4ZTgwNTU2MA0KPiA+IC0tLSAvZGV2
L251bGwNCj4gPiArKysgYi9tbS9taWdyYXRlX2NvcHlfb2ZmbG9hZC5jDQo+ID4gQEAgLTAsMCAr
MSwyNDkgQEANCj4gWyAuLi4gXQ0KPiA+ICtERUZJTkVfU1RBVElDX0tFWV9GQUxTRShtaWdyYXRl
X29mZmxvYWRfZW5hYmxlZCk7DQo+ID4gK0RFRklORV9TUkNVKG1pZ3JhdGVfb2ZmbG9hZF9zcmN1
KTsNCj4gDQo+IFtTZXZlcml0eTogTG93XQ0KPiBTaG91bGQgbWlncmF0ZV9vZmZsb2FkX2VuYWJs
ZWQgYW5kIG1pZ3JhdGVfb2ZmbG9hZF9zcmN1IGJlIHN0YXRpYyAodXNpbmcNCj4gc3RhdGljIERF
RklORV9TVEFUSUNfS0VZX0ZBTFNFKCkgYW5kIERFRklORV9TVEFUSUNfU1JDVSgpKT8gIE5laXRo
ZXIgc3ltYm9sDQo+IGlzIGRlY2xhcmVkIGluIGEgaGVhZGVyIG9yIHVzZWQgb3V0c2lkZSBtbS9t
aWdyYXRlX2NvcHlfb2ZmbG9hZC5jLCBzbw0KPiBkZWZpbmluZyB0aGVtIHdpdGggZXh0ZXJuYWwg
bGlua2FnZSB0cmlnZ2VycyBzcGFyc2UgLVdkZWNsIGFuZCBjb21waWxlcg0KPiAtV21pc3Npbmct
dmFyaWFibGUtZGVjbGFyYXRpb25zIHdhcm5pbmdzLg0KDQp5ZXMsIHdpbGwgbWFrZSBpdCBzdGF0
aWMgaW4gbmV4dCBwb3N0aW5nLg0KDQpUaGFua3MsDQpTaGl2YW5rDQo=

