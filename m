Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3994606A685
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 01:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ftrW+89F
Received: by kanga.kvack.org (Postfix)
	id 6E07A6B0602; Tue,  1 Dec 2026 20:17:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 691966B0605; Tue,  1 Dec 2026 20:17:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 531736B0606; Tue,  1 Dec 2026 20:17:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2538D6B0602
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:17:17 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A49A6120183
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:17:16 +0000 (UTC)
X-FDA: 85497279672.17.4D29832
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010028.outbound.protection.outlook.com [52.101.201.28])
	by imf08.hostedemail.com (Postfix) with ESMTP id ADCF516000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:17:13 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ftrW+89F;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf08.hostedemail.com: domain of ziy@nvidia.com designates 52.101.201.28 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796174234;
	b=4C9zmLrSusqkBWYZDnWW0KGnwM4Jx7oT7zJ/2tuRLCyRmBna96onp11L9vz0AFxOgzLvfA
	Gce3l+bz3e4Ow1NVublHTBATG6N2T6c1KzucfH6RX6SYsaGaYKCiDC76NNe/Y3OFRuwMRm
	OTI5useKRhdypSf2gc5f9vn0TRYS718=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796174234;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bEPL8Diwf2hJLcuSdm7LbkiaYE41bFxo1hy1jPUUWyY=;
	b=P6OmkxatPhR+BxHGconJyh6a6lIl0i00l25Fr1UL63LRtF1YYKNrtIUNZ17r1ZDOJB6XTn
	dGKS+D10SmGicR6y1Z1igVXAx6woGE5ezyLPCvEtN1DuAaN4vvesEXNj8L6lfiLIlwTQbu
	Xyq9+qpSf4bPmxPoLKK7pa+CGcEVPz8=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ftrW+89F;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf08.hostedemail.com: domain of ziy@nvidia.com designates 52.101.201.28 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kSYixAzr0m7cym0Gt4P1QjIac8g2/v5FwivJuunFe8B2W+Y9HolNAd3HJy9ccgjidIpL4e3YAWifY+NfCGaCpmgPCLECRr+bUMkhL0ArIJ5iV4zEBxIuXKsCR85TgJFyVLiX0VeHqQDZ+ZFEiQG5xIJvuMv83ENBxS9rec9jTXGO6g64G5YfOd7prWbtz2B0LGsvrNBKRikvBQXRkwsbw1r6NTm9BldlfgqWLYh14TisIUpyiMpUZq79/r6NoiFtI6L8Urayp+QlCaNT6Ecfs2yyZ/rL/6VVNRytb1cLE4mUn48/tpqWSB/Nt4MK8LBZ1vCYwOaTcFumnt7s/+vn2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bEPL8Diwf2hJLcuSdm7LbkiaYE41bFxo1hy1jPUUWyY=;
 b=jhSIbRGEVTCtI1ScrNt/cHLQD0/J0HrvnpXaOXTyAOj9v7wjwZzMsYOGJudOnyGvvJx1poS98MekTVxSJfypNv5V3pXn0EHtWyP9uHLsuO9XNdnqlvLwVgHCZD6LMl7RsNRbYCgWgqvmzc8Da4he/2e9qNdeatEnbUI4slVE4y5vkRB0z5fAWwNM4gOtL2O56SYJSnBi6HSQ5ymz68RPqoSCRgsGdIc9GVdljxA1Z3/YWGBEQxtHXwTHWum8GjIzsbFLRRPxiAGBl2ZnJ2Yph1vWd1X6vriXOwqbuu3sIC3tmQSkuk/ke1k17awK0rtYVuB1cqy9tskmk2ht0FPYWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bEPL8Diwf2hJLcuSdm7LbkiaYE41bFxo1hy1jPUUWyY=;
 b=ftrW+89FeI8sVM7jrfQ5mRb5KFIQGbqIeCKD7xSq0OHFTJPpZBIu3EKl1MoE6EjPK58g50NU7qmd/wRj3mfn40HgIcZg3Y+bo1SXZ6lJwxjr2IdNlrnRS+j71WU52IYwNX6+xN7Jx4hNyf4LSgWhpeg6ItoOjZLpatqZ94i9z9E5D4xNB/kzt/nXZqxqcdOxLshty9Ywd7+c4MqIw2ji/4hJXikK0Y8V42uz5G/eRvQjAWPQGTLxG2p+vLrqgrCmdzjBFDZAivETdr1qx+YgoNwv//sdrEBWNc1d/lf/FbWZ6powPv9du6WEIsUrcVfVSf2h1VKzpLHuG009oQha+g==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CH8PR12MB9813.namprd12.prod.outlook.com (2603:10b6:610:260::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 01:17:00 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 01:17:00 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 20:16:58 -0500
Message-Id: <DN9UMCGZKOQT.34VJOBO6NVJTJ@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Hugh Dickins"
 <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Mike Rapoport" <rppt@kernel.org>,
 "Peter Xu" <peterx@redhat.com>, "Michal Hocko" <mhocko@suse.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Manfred Spraul" <manfred@colorfullife.com>,
 "Davidlohr Bueso" <dave@stgolabs.net>, "Cyrill Gorcunov"
 <gorcunov@gmail.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico Pache"
 <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev Jain"
 <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang"
 <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Rik van Riel" <riel@surriel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann Horn"
 <jannh@google.com>, "Yang Shi" <shy828301@gmail.com>, "Zach O'Keefe"
 <zokeefe@google.com>, "Song Liu" <song@kernel.org>, "David Stevens"
 <stevensd@chromium.org>, "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Alex
 Williamson" <alex@shazbot.org>, "Suren Baghdasaryan" <surenb@google.com>,
 "Dave Jiang" <dave.jiang@intel.com>, "Matthew Wilcox"
 <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "David
 Rientjes" <rientjes@google.com>, "Shakeel Butt" <shakeel.butt@linux.dev>,
 "Jan Kara" <jack@suse.cz>, "Mel Gorman" <mgorman@suse.de>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "John Hubbard" <jhubbard@nvidia.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, "Vivek Kasireddy"
 <vivek.kasireddy@intel.com>, "Dave Airlie" <airlied@redhat.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>,
 "Byungchul Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>,
 "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Hagen Paul Pfeifer" <hagen@jauu.net>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "Felix Kuehling"
 <Felix.Kuehling@amd.com>, "Alex Sierra" <alex.sierra@amd.com>, "Balbir
 Singh" <balbirs@nvidia.com>, "Kairui Song" <kasong@tencent.com>, "Qi Zheng"
 <qi.zheng@linux.dev>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He"
 <baoquan.he@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "Muchun Song"
 <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Rakie Kim"
 <rakie.kim@sk.com>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter"
 <cl@gentwo.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Clark Williams"
 <clrkwllms@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Alexei
 Starovoitov" <ast@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Shivank Garg" <shivankg@amd.com>
From: "Zi Yan" <ziy@nvidia.com>
Subject: Re: [PATCH 14/32] mm/huge_memory: split huge zero PMDs on unshare
 faults
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-cxl@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, "SJ Park" <sj@kernel.org>, "Chris Mason"
 <mason@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
X-ClientProxiedBy: BL1PR13CA0230.namprd13.prod.outlook.com
 (2603:10b6:208:2bf::25) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CH8PR12MB9813:EE_
X-MS-Office365-Filtering-Correlation-Id: e8f0369c-a2ad-407a-91b9-08df5011f746
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|4143699003|11063799006|6133799003|22082099003|18002099003|921020|10067099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	6kSKCddyiQzP9+sn3ctAlOZNPo4b5H/1FFG2SvfvLa0VHlY4/jATYKU8Qs6hj9yPCgBblH+nY9ETz2YtlgNxmgf/RLDrEp6ZB/f5hQSfCkh7Pwl+01G1MxrdPx8UHZdDevOhLDfBqgqlQCjcTpjh6W27PRyQHwGUFSDkwBsP8/lX/+uwW/kjt0HutQ72YvHAXpkjC3D/EZcJsXFHf2ceeFsiCh792+iWi89EdEAeFZgcVfxg+0BDuUBs+4/WW0WH6yC0/SgmByhp3Oo+L8pa7epphNUNgzMQQBfIZMZSNexoJ0AkVKoHIc3jHbo2uQsp37uKLfFdD+yDo4RYvYZwTfriMOsvrAmowuX6qgpI96yCzEoTbLL+oOHP6K6fNQ96fYQhXkyQ9dS5+s+4DtZQner0UdqJmS4LBzeEHmLfMLtOYvaqagVFqNcosqdLLKkoVSQlFnVYqtJ6KNKMF7Pq+J25lt28llR34MUJssAp1xVRdbkM+m6wfIfg4a6jZzld3eDLSQhrwjDtst7aDTaO6cXGGzaSQHgn32BazPxqPOR0LaVgbV2zCZSKA9fFNTYHTeicDZtJGzJp4t77hu28lpM4JZqYPC/XjTrj56OG+1NMabVGzaPEYlTlyDrj8OfMIp+AtO3oT3IbHQmKD0HlDI6E5+Xxoefc4JM5yVMIVm2HVmmxN1yp3fm+Pybuyr2mhyxh/TcY6PhLtN7dCIeLxw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aElka2l4ZWdqK1E2eDFVY0JTZW5mMEJjRGFOYWxTV3lwSnBKUXUwMkt1UWRU?=
 =?utf-8?B?YitROUlhcDRpSHphcWJ3T1JWZWRLSUdpd1FpUlplelJsak44QjVBaTFqblN3?=
 =?utf-8?B?ZFk4bnAwTmVKNFVmZGhyV2plZGpyNytBU2l5Zmo3bEpwdm1DTmZLVkkvdDZj?=
 =?utf-8?B?RkdFaG0wdHRWUkh6Q0x3TElqV3dYOE9QMHJGdDlFdy8rOHhuNldTeEtwci9i?=
 =?utf-8?B?eTRhekdjb0krYXJweDduaUU2cmlSUTRhS1R4VWpnYzdJSFU0ZmJ4bFZRSVFF?=
 =?utf-8?B?cmZhWUFMUDRSSlBUY2hjRTMrc3pvTVd1MEtkQTdiTlJocE45dzBGNWdqc2pV?=
 =?utf-8?B?Y01vcVIzZzh1bFEvOEQ3L0M3Y2tXeWFvSVB0M09jdVhWWGdrQ3puSHM3UnJ3?=
 =?utf-8?B?cktYS3VqUjhjNWV1Z3ZjcjYvcjlXaUwya290ZG5NK3FyUiszNzNGMDhjWi9Z?=
 =?utf-8?B?clJxazc3NEhYODIxZUU2TmkySkRqWEhkcVQ5NDVzYlFoUXQ4RWpjL3psQWhq?=
 =?utf-8?B?R2dvNmFqNGNQV3pKQm5jNnY4cDdpRFBSNUJMbDdOcXFrMXBKQlo0VEVQd1dW?=
 =?utf-8?B?WldHa3lTd01MZng4REkxVlViSnpQVG9EQ0dpdW9Ub3JBQW9lZlRxcGN1aTVq?=
 =?utf-8?B?SzZQL0VxQkxNcEt1bzRPZ0VnZjdydGtvQ1ZjT0JBd2M5cXJoalZrRFZOY00r?=
 =?utf-8?B?VFNhSCt1OUtTY1M5U0VKZHdJcWpVWUdzNDlOL1JGYkhsQTRkVHp6aUhNdWNz?=
 =?utf-8?B?ZERUQ0hFdzBtV1ZUWm9KU3c4QmJkS1N2T1ZIcml5Q3k5cmxtcmEvNFFMLysw?=
 =?utf-8?B?Y0VtVVJEK2RwRGpFRmljMHQvU2IrYzRZSW9tN1VZKzN4UTJkMkU0WjdJUDE4?=
 =?utf-8?B?THpVb29MWjBrSTZHaFJ5YnBoaHJNT2x5Y2M3STJSRmw0dWRuU3hPc3RudW9X?=
 =?utf-8?B?SXVWTXFwWmRUd3RaSjEvZzNIdFhhakdQeDFINFBlRmxXWWRVSFdlQktEa0Vw?=
 =?utf-8?B?dUN0UGkvVUxiTFFEMnFwalZ5amxaMU5rUnczcUd0cU1zMlJ6cUpiR2NsVXAv?=
 =?utf-8?B?NytraVh6MWIzblJYSVByVEdYbEJHdWJJcTdXcnNieVBXTjVtcStBQXJBbmwr?=
 =?utf-8?B?K21WZ1lOQURwUEdaNGs1RWh4NjBkRHBMUitPVUYwT09YNWY0b3JZeEV6Y0Za?=
 =?utf-8?B?Ujdrc25FdVh4MWZOWFdaLzlsSEVXRk0rU3hNMlhvWVQ3VCtZU2kvTVpnMjB6?=
 =?utf-8?B?ak9OdVJhQkhya05FQkJyOGovZHQzTFVRVDJQTUFYTFIvL3EzY1B6SkEvOUl2?=
 =?utf-8?B?blhQTHBUQmdPZFdvT01xY0w1TVNvbXA2V3cwejMxYVFEN00vT0d6TTVlY0FS?=
 =?utf-8?B?U1NmNzB5SVlFT3VZWXVJZzY5UjVXQ2pMSkZmQzlMRU1sTjhUS1BsdkE1RGtW?=
 =?utf-8?B?QjdJa0NTV3ZaTWwvUm5ScUNJNk9oMnZPZkR6elVRTWh3VHlrZ3d1Q3oyd3Bp?=
 =?utf-8?B?bU5KdDZIeldEY3ZabmVPSnlCOE9XbEhrTEdFRzF6ZkJEZGVtcUtnMjBrbUEy?=
 =?utf-8?B?UzJwOUZXdjRKZ25jNnRMVm0xcnJnY0ZFdzNVVThqbW1UeEREbVY3akNCRkhM?=
 =?utf-8?B?b0xCb214RVdyWHNLM2lQTkd2aFJlWEw4ZnFtUGtQOFQ4M05RQnJESkVvUFps?=
 =?utf-8?B?V1o5SmNSMFM1SmtvSGdyVE9xZ3N0QmdJZ2Z6WFBPaEFLU0RrRVNNSzNxK2FS?=
 =?utf-8?B?ZCs5NUpuM1podjhKdVE0bXJMWUtLMWNDV0xOeVJoQWthRjhnQW5mTFU5SjZ3?=
 =?utf-8?B?V0ZObm5HU1RZZlgwK3VZNm5Kc1pFcEpTaUhBV1gxcmJsTWt3TW9QT0NxSEp3?=
 =?utf-8?B?cHIrU3c3U05ONmNrdEdxMFlZbjFXOTlIYVNyNVlJaFg1Ti9tVHA5YU9aZGkr?=
 =?utf-8?B?bWVPYVp5TUZkNmNLNkh1VERPSHpRWTJLaVVUaG1kSE5JMlBDdmxkWGlPS3NW?=
 =?utf-8?B?Q2NZUVN0TnBLb1VWVGtzZzMvcWpURE05Z2tyalN0QW9udzl2VlBhejJFS3Zl?=
 =?utf-8?B?dFNPdXBaNGgzYmt2aEU1V0VJaVV4d3MvemxlaHB5bXF0Z1pDYUtkYkVrTkNo?=
 =?utf-8?B?ZjhndGMwZ0duWFlMTHJ4TVN2TFpHSTRjS3o4cFdRL3Q1MmlESnpDRnhHT1lp?=
 =?utf-8?B?czJxWDRpVmkvdVRtSE1BckhwME9nTWdmbXU3UWNVUTEyZEZSbmdJalNTeVNY?=
 =?utf-8?B?QmZKSUVDWUsxb2IyMUJMUXBZaE5hMmZJNUVXdW5GR2ZWRnArRDFRb2RUb2dG?=
 =?utf-8?B?eVVUdEc5cnhyajBQODN1OVJYN3FrTm1NZlJ3WTczKzIzejBWT3IvUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8f0369c-a2ad-407a-91b9-08df5011f746
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:17:00.5826
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O/G0feKi8a0kdMj5aruJ+X0II01PFaIRB+T9prb1fngIiA4rzEBzZpsh3RtKu0Jd
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9813
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: ADCF516000D
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 863rnuafzar66qiyz5r1d5s38fk9t8gj
X-HE-Tag: 1796174233-529645
X-HE-Meta: U2FsdGVkX19/kv0JBgRwu5QFmYMRcH3hGIV3rq7A/FQ7Jdw2Ru94K/pi1m36YJVZ/NWBlNY/g56iizMptcfTo85qvtE8WG0CiaP9EfBG9f/jXvp5Sjk88hzp/ogkdZ5IZzHa8JuEm4dpBe+peIf2LUsazKAPGnwvDooEaJd5JLfjQZ9Fn40E6ZR/sihDKoRweVW3/LUGf+fv7vBDOWkiwVaZtIG2Q1klN44YgytYFSi1bHr9CLw4Et/oS4z5/H/SSpo4dy4JCHXXsaizgmCeM7OKCZhwux3CLDOjAhQeBFUQbiz66bfqh3EsAKl1aapa05coMMlRyZbD6PjK4ITcFs/frQ9Tilg8Vyg5h37EoEIeMCDRa0WjJVUMsuYbQ2bZA2cHwvKTA2soJ1R/YRhQtVZlcnWrL5da/iDbd2CEIKoRoeBgrCJrVCCHQzwOFY4edlRMymlbAi/z/fWy2dOG2U6+Yyoe6XEWMZqvBF1VvVIKsbbUB2lLGqEzzRLQKXMYXvPs5xfc4ZTo5h10anFvXRFvyKaGPhlLhEcGyP6f/mvEWdp1HHQyihiAlFDd28jsBf5UwYutdqgzyDeHILcAp3v60Qscmda83XTY5R6NX6OkC64/T9CmFmQ6yr2+pkZe4XLg/QrJgXlmCWBRNWWvjqVOe2DzlNriwGnrr2kX79n47I/dz5ddf3LLlka2wSml8bGHA0O0gA59pz00sr3+x6I7hjGg4mMsF2aMGAkeOX2XFdDolp4DX8X9sR7a90g2Y7hlRfRh9JsJXXwnk5sh+meo24RsRxooO5YW1HrIQ8FSCpEEEi0lQ/QrbN34SZ+VfA5A0UMSfX/SJCxSg5/7t5k4DSQNg/knXWVIfIOx4PgbfZRC4AgPB1nDRAeH4zJGwcj53Ve72rmLeHbCF0o88xXEs8JA1xavgu7E7DZfcLAB+HFjmunU28Ksh2R+ImH3DnM/kqrUBm/OunZp6I3
 499LRfcH
 EixHcmZfPZ8ONbjd2kqdLqpIUkTBFSRigKboHjhCamWolXiIXyFwhOMSWMGMTzpzVHfeaWrJDQ8Rx9FKFdWS/yugvLuPPDy1rvAf6Xn7cYSd+zDhz+ZtEy9ya5V3M0RlH9LGXMffuX4Wor5quG11kHh9vK6DnbuSRCOtoQdDUr0Uv+UD1OzQPddqjrYpHDQENv5pB2g4i09dDolbm5Lqay2tUZBlp83v1LlgjaIyPCAmq0DN48NH33z8lcgu+IP7t5Uz+jH6dyAtvMuLkurLgxk2vUXyemawK3Yb2TXzpg5zVBFuWNOA9RLsO2qC1H1SRz8PmPSmcJ2lNMj7eqsQQ9KjFnhSWVFLN4r8F8QcIBdvtnQyCYd9d9IdWwfGyA+1ANmt3wfAoHF4wOcSYncjdHFQx3isDF8j5i2NegHxh9ahLualzKch69MxE392NtJmVZGPXUaA3HIbROri/DYOV41JkXo/turvzY9zRoMV9zcoashHdMnJk5FbQpxtD2lSg7OP5Qz6ROvDd2k0kUqyuys62atD2o5++nLVZ/mBE5xOY7+fx6+36/5LfHNT1eiFmTV1vimr0y/bErmV8ArgsN0mTdRVOAEp5+pp1wuByxwO6wXYkGZv0Btb1gR+SfsSVAki4y4V0nGMlxr8EiRvuTxJ3MxlAs+QjHg4yqBQatHrj34t3ub7iRGfDjc8jyw7eRb2nF3x7J1F3r+XPCpxhBEgT76+zUhmeGHHLIVO0KXmvfYKRi+D3Ovfc/JtED4q6dpEVjsyPtWZbKHrNsR70u9jZTU6/QPPp5Z4J8dFixquxC5v7Ww8+dxSsOax1soiJEK57jSF4OiNUaDJKdu0KWWo/reE9SJN5OPmxKWo+CZ5ZqVQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun Nov 29, 2026 at 5:06 AM EST, David Hildenbrand (Arm) wrote:
> FAULT_FLAG_UNSHARE breaks COW without making the mapping writable.
> Unlike FAULT_FLAG_WRITE, it must leave write protection in place so
> that a later write still faults.
>
> A read-only long-term pin can trigger an unshare fault on a huge zero
> PMD. do_huge_zero_wp_pmd() treats it as a write fault: it marks the
> replacement THP dirty, makes it writable if the VMA allows writes, and
> drops any UFFD write protection.
>
> Consequently, a later write no longer faults, which, for example,
> bypasses UFFD write protection.
>
> Let's fix it by returning VM_FAULT_FALLBACK for unshare faults, so the
> caller splits the PMD. The PTE fault path already handles unsharing
> while keeping the mapping read-only and preserving UFFD write protection
> and soft-dirty state.
>
> This has low urgency, as it requires a read-only long-term pin of a huge
> zero PMD. No need to CC stable.
>
> Fixes: 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/huge_memory.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>

LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

--=20
Best Regards,
Yan, Zi


