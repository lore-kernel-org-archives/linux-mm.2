Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1644E606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iDQK1JiJ
Received: by kanga.kvack.org (Postfix)
	id 14D1D6B05B6; Mon, 30 Nov 2026 12:18:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 124D06B05B8; Mon, 30 Nov 2026 12:18:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 013896B05B9; Mon, 30 Nov 2026 12:17:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C12516B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:17:59 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 484A0A0B60
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:17:54 +0000 (UTC)
X-FDA: 85492442868.12.B3DCB1F
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010018.outbound.protection.outlook.com [40.93.198.18])
	by imf25.hostedemail.com (Postfix) with ESMTP id 35BB8A000A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:17:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=iDQK1JiJ;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf25.hostedemail.com: domain of ziy@nvidia.com designates 40.93.198.18 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796059071;
	b=NPTA5Wilui3zdX9HH9D9doyB3SDH/iP9bMwDbwAxCLlsZVYf4qt2j0dRtS6DhGOxvtbZ3w
	GEhQJBgXmIFTx9WosnWZ0D+mxzS4cfGIwJ0u1LEG/UoltfxTeKEzkVAUOUzG6WA5SRqzYA
	0r9pAFGet684C/9M5f4Tvixjj42haQg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059071;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FJKYL0vExSZns7fTN/LqAupdHdhVQiujjbDv8O0WqCQ=;
	b=r45bZOCu2XIdx0F/psI0/gP7gWGZVMYhKrEoBHFH5DBv1GJ1L5dI3dAKuERK0o03Kgziz3
	FmSDMzgPR7qAcdrKLDeNiPcsiFkHUFSc3DcKk7PQSt0Mh7edChgSeN00TkeUGj0xE9pwi7
	6gyb3KGlhf89lOvuVBereKv6P/L6G2c=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=iDQK1JiJ;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf25.hostedemail.com: domain of ziy@nvidia.com designates 40.93.198.18 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ot3krHNAgV/EL25HT9i4jyngXm2zD8FZZA7I/vIXwJ/EhPjImRWzKKuH4+khmwiB5EDcM3LbUNyq8pfTNSWYIKBbVwjtS/XRv/TqQ32+kMEqbPuOm6IxEV27cgq2ZHPGNJt/g4nVBgN0YYLBb33DnzmkXoG7qcexKar11wlr+6nnhXy9AsqQCe43QLA9Kab0JpLU/LxiCSh0lSEsKrWBu0Tu2HyAkbcLEEadL4yN4yf8xsFcv1sluyMvDeK9pLwGWlc7EFkaJig69SabcNRH2rjKpSdW9ZEZimDJoeP9sc8OUqudQBVSdANNeLF5GrqjKueaCvbYI4GQcgElXRCl/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FJKYL0vExSZns7fTN/LqAupdHdhVQiujjbDv8O0WqCQ=;
 b=uLtuSGVUPB3xg3ZvJK0H2PqQJxqTW+tyVHNydk8HQaczm//NBy0lzwYKP/N0QttOVk+XDq47lWnwhta02M2bteticyBhfrIJJOYI5LeOYx6FH7OQ26QYG+yXlbWEXgyaJI8zaGCLNpuPS8CrQ51OB7UdW+eF59fYowbGdveFD3/s8t3pYckaCVHZo9ElYXpJJJtaRsJ59ItKOwlp44dKXBlwzxIirYeVdIw9cxUW646/iXRQ5sBZZgwVjZ7iXlYdIG2nlcNyX0Y53HkQy9t6mh3ANNGKLae81IGIAbbWhOxVjMiriKYlRJtn90TABjMS8jZMn6wTgEKGwKIHGahE7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FJKYL0vExSZns7fTN/LqAupdHdhVQiujjbDv8O0WqCQ=;
 b=iDQK1JiJnBArCygCjp3Pjv3zJywIhJSD7HxSoEnbXHOCpsQ5dJ12/5LADNAxBPhzkJd6GAjedwC8kiG0sm/K4sC6r6Nf71jlairwUhknOYyKhAHnCh2hV+C6qAXzm3m+uOQcgZhQn62uXFHENOl8S/EfoveuFPyJx4Il3VKK3MVgVHwGnxpuLbKM9Fol/RimdKo+AGmee8IQPZSkXamCUzI0Cp47HHO1AXuTU6kT5R+OWyeyDroPFlzHVVBJVmmODkAqXfRHX5MHcFaYsuQxNwMFbji1pEXY8ObnB3MwXTjqRZkIGhAHBtW0vFA0xeAsqx324N6cvQ3h6CH7ddHtSg==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CY5PR12MB6432.namprd12.prod.outlook.com (2603:10b6:930:38::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:13:52 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:13:50 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 12:13:45 -0500
Message-Id: <DN8PPTXFQE3T.14XLA9ISEGSJB@nvidia.com>
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal
 signal
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-cxl@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, "SJ Park" <sj@kernel.org>, "Chris Mason"
 <mason@kernel.org>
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
X-Mailer: aerc 0.22.0
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
X-ClientProxiedBy: YQBPR0101CA0074.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:4::7) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CY5PR12MB6432:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fb3efb3-e8c0-4122-bec5-08df4f054d58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|921020|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022075727099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	oNPWpllApSZys3XprV4n5L4A5axAUGBEKdq4/VIAMcRayH8noeB6rqyHZrLbVAPF0NlnnVxEzMJJwOl2P0YpVdGtrH9ZPopR68fik7iCw4uLDPrpuqe1BUgIJxm/St17U2GiF6tiipFNdbPk6DSGWg9Pwm5UjX/BdZ4W/rbVBlw+OTV7HkDDQF4VtXgDITPL2AOXtwHyPhbp9pu9CZ6ATLP7DIOXIaZB4b9cwxXN6WAGdsajX6AzlVqdX09TUhBXtdzFeNuWtVZYOr7Cg5eJ2fucqNU+k4epRvDNOtr+Yq9bvCynoZehQSxmtjuLjw5AW1zw+S/LUz9CM/MAddlM7RToABDQC9YfAVi/BHt5tJYkN0NFAp1IMz4/VM7j7pptCmLGrE+xCk2mpoKGkzjKSe3MIHOK9ol79AVMd4Jd9oJLmVvORVNQJOMBipYmbrqv1endsnyQD0qDgQnoWo2zD5N86WlX85y/RSbJWWaMFUWaxYHuGiMkGEWjzvErynCW9WG1oeOHBMsXNIpZ4rvpmr49ohkyW2UA8FdUYV/jU69CtgWzRrHsdC1Zb5OlCcL4g4vquPCT2IH1eBuaJh/nv073XN2DgEasmXg0qxClGly/L3/CUvPjsuJlzDZksn0iLaL15DUU+9sHbWcnvtguwMpI8VSE+hHaQnaw2/tvXJw3BC3zKpbeParPhU1xUg6cH2VF/p2UJZs2lXjt6TZs5g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(921020)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VEs4VGs2SVVoUW11UFBGcmJ0UUx6OW5FTE4vWFlUZnQyWEpJS05wYjRNcUdN?=
 =?utf-8?B?Ky9IUUJBRnJnRENPVXpNYWc4UUZwOSs2dFRNMGd5NnJnQ1ZEcWpFZGJJQUNp?=
 =?utf-8?B?bHVEU0Yycjl6THEwOGVZTHM1bGZVT1B0Wjdla3R1WDBHVFJ5OUdGT0xoYVdH?=
 =?utf-8?B?SjQ5a3RBa1FGQXNMTTlFRDNOSGtRc2tGR2hFQmk4djJFMVJkbGN5M0E3MGti?=
 =?utf-8?B?UnZCemdoVTNhZTBYMjk2SDE0d3d3U002TGJWVUpTRnNZeDU1ZkpqZzFaZ2No?=
 =?utf-8?B?K1NLdkRrVjB1T2paaVhkREJuY29yOVphYW1ybVVsdUZUZ1dHdkdLSHl5Z3Q0?=
 =?utf-8?B?WTBaNU1tZzErTHg3MlRFaE12OER5bVNFUlNWc3BNeEVzOThaeGtzSjR4RGV1?=
 =?utf-8?B?NGlmc1hHWTlBNytZenJ6amdBY2VNbzNXVFo5TnJDdnJ3UnJzbTBSTmMzWXp0?=
 =?utf-8?B?REJMNldHdG5MU1RubVg5V0tmR3VqK24wb0RkNjV0UFlpSmZqZ2lnOUVXWmln?=
 =?utf-8?B?UjNzRUJPWlp2QnlTaXc3ODJvMUY3NDFtSmZuOTA5UnlPbVNIODVGZE80QVpV?=
 =?utf-8?B?YjFCUEZ3RUw5M3pod3NzZkVQNURGK2FzM1lmdzlPeTFGbDRvWEQ5ZHBOK3ZM?=
 =?utf-8?B?N2dGc3VZblJybENSTG11QlhsRTdhelhTbkVodHVlcnVrZUpWZGxlSWpVOWx6?=
 =?utf-8?B?ZVZickpCMVFrMGF5elJKbm9WWG9kelc0NlRDbjJuMVZsZnZsWWp0YnN3SkRC?=
 =?utf-8?B?TmRXUVFNWHVQZHlpbFBZV1ZKY2F3TGpvWm03QmRGREVVb2pxQ1h5NUllTDh0?=
 =?utf-8?B?cjNEc1JXVFRycnNNeEltVU1PSVp1VVJoQ1VUWjl3ZVk0Uk1mU0I4REpRSmxR?=
 =?utf-8?B?TThrYVlHdGJKQngrRTgzRG1EcWxDTFF5WUNQSlRRbVhMdGUwQjdYd2FoT0l3?=
 =?utf-8?B?N01rTkJYSWN3YWJnN2JsTWNIQys1dW5ESXlrSnhqaVNZeXN1VjZxb2VROHJN?=
 =?utf-8?B?WDZPZ3J1ZGNkeW9Kc21FUWFIU1BwOHRJNmpWUzhCZmdnUlhDSUJpVG5oUmg2?=
 =?utf-8?B?d2ZZUlNOb09kRWFnWkFoVzU1Zmo0S1o1QkZZbHgyVjduOTdvY2pQc3o4UVdE?=
 =?utf-8?B?MVBTdlBmZWk0cmVNVDd5cGNkN2RkbDVOb0ZlMWVoT2RmRkMzK0tRajFLdS9J?=
 =?utf-8?B?OTM1eEcvc01aV0hFVkVLczIyQWVXWlJlYkp0bkl1b0oxZlNBWW92b2RWV3VW?=
 =?utf-8?B?M1BobVRscWV1UCt6TnVXVnN2d0ZDT1NUY1ptUHJBOTl0d0JBK0E4UGdGa2Yw?=
 =?utf-8?B?YnZIMUNsVlBqbnMwY0UraVMvYWFvV1hIR3pBdzhhWWdVcUY1S214ZFI3T2tj?=
 =?utf-8?B?bzNyQi9qU01zbjVXN0pFNXpnSW5LVStWN01zNlRyMVFkVVErN2hrUnArdGNN?=
 =?utf-8?B?Y0sxSDlMSTRTUi9odm1MNEdzZ0wrUWhlS3E5SDV3TEdRcVBNbGErdXlSbW1q?=
 =?utf-8?B?ZG1kSGdpZDZzUjlsWEVXQjR2cnRISXRIZmxCVEswMkNDRTY1NTN5dG55YlNT?=
 =?utf-8?B?QWhpWmZ4ejdrOTNHaWkrclFEWUVUaVU0REVYTm9reHlmekRvOHZLcWROYTFz?=
 =?utf-8?B?RlJGM2lMWFRKMkVEaUdYczN1d1FydEtRK29Ia2dWUnMrdGNHbDY0WGFNQ1lC?=
 =?utf-8?B?RXVHSnkrTTdQVG1pK0kvS3BrQWMxUWEvZjl1WVoyV1ZrWS9TS3JPOEdxS1lO?=
 =?utf-8?B?VmF2S0RycmFmZkFaVVJBNktuRmZ0UVFtZ1BMcWZmU1dNNGJ0YXFxZHhrRW01?=
 =?utf-8?B?cXBzSTlabFQ3c0MwQ1ROYlZvU0JKZkpPdjA0TVJZOVZzcjIxUUx2STNna3No?=
 =?utf-8?B?NmpiQzZMU3hyZXJTM283cXcybXlaVFZMSndReWxIZkZ2LzZIMUpRVjNwWG1N?=
 =?utf-8?B?Zk5xSmNFNkVrYjN4anVnclFIWFRteERUUExaeUNNaHZoQXNoY1N2Y3o4WmVs?=
 =?utf-8?B?TXpMMEJzVmVGQkxLaitheThhc3VqU210RTFiOFNKY2NyTmR2bVdyS1VBa2Zk?=
 =?utf-8?B?Yytrc3JhWjJYRXN0QlRtekIrcnU5S2FRRk5MVHFBUStvcDA5MCt0c29pU01C?=
 =?utf-8?B?TWM2djRtcFZVeEFkQnNkakJTVlVMOERxVnBYYy9HeDFMOHFZVmhIZkVTV0xn?=
 =?utf-8?B?RERmRnc5bmM3M0lNR3hnZ2FvYmVvY1RwZWNhanhiUXpBV05teEJ0T3R6Vkc4?=
 =?utf-8?B?bzZyOUYrcHZFajRzOFBRdi9NZ1RPSGZWTDIxVWZyaTVVQjlMTkp1VDdmUmsx?=
 =?utf-8?Q?NTclCHBKAWffZj1mJR?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fb3efb3-e8c0-4122-bec5-08df4f054d58
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:13:50.2406
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M19Ha7BJj95k8vGGNDOM3sNlflsG7tEss2/k+RFEccLQZJLRAq9VLOjvnky8hTbn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6432
X-Rspamd-Queue-Id: 35BB8A000A
X-Stat-Signature: ao4ychr1e7zbryxcw1in1knmbs76ytd3
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796059071-867308
X-HE-Meta: U2FsdGVkX19SMKtpe2M5QUaco1uJjSq1s+8RgBah59VOqeO9kvv9FVnmEnRCUMRppDtphLcrf+hARZUA1jRACyLBZ1iQ98+qleED6g/HjBSXUfdkHbcIGrFRRmGzc23jaUeJGlkFvgPSjQK8Rb0wYT1g7MMIQXRGcliK+LwFqzux/UXR32DWKxhgVPc8Anhz8eh8as4kzT1nWgRNOc6LH6dXaLxBHRzl5WrsgxzQLr2zPC2ktOk3DzmqKx9f3IQGxkG8I6OhGN5lKdWZrRQtQYyYKx02H/fkWTw8n4n7LPL8hA9q4bth9AZnUrxLdFx/IwYn13mIL+miWesk9mkAGW9kaMBDsN1WTj1DMuA8r8CE+LAlUbAq6mWqxtcLpQQ5+CctAlrsycdEGSFich9dtIyQWxCbhMgd68gCfSv8ILUbXQqYKa5pFmVuWXbL+61LP499O5HmnCwHO/ymvGIZWCoZNQT4oJUlQfed31+imlA0DwX5nC0v9sYfNtXORay4nKcRRFmWbwSuqWCaa6tzHIwWZddXzRbKcTst/W1w2lEl2zypTa8LyA54zVAcDR5pJjrdxLls219iea3blUA2aQUU3A5CZxSxP2OcFUqnEhWfKGY1Ckx9Jlczw3wYQgw/JtpyrLp8Hz6B8Bipc4dsvCsd9spdK5VHM7LscpQ2UKu4kvQtay7fbncDD2wOBj98Fbe4bsBWJOte60wS9KqHi6xAXb1ggrhb2pywoutBRVoZUwW5tG5r/yUZI8ub4VqP93Ml9SD04zMZ6EOB6ffvn79QnapD4wgruGTHmFE0AwOkumS8qmBCJOtDxN1iEqgeCKVgE3j0onQ2XV+NuLlkdDtrP6RbvH0/rAyMRdKWMeTn43141k7YfPXaKZiyz2GgwjhNR+Wr0KJnHytudr8UiTvkWt8kL7Ih1dRjfBdoPwm8rooSbGM9KaG/NeaX5UmQaf55+5WaQNwZCh+4cem
 ueGXiqxG
 Tw9sYUZUzkY58xKTjVBjV0zaOr6i3VnbzvSjzQtTyvowJyOvB8+SFl+vO2bLT+lxzG3OqncVr5txPFukIXP59dbEG1pBLzuE9ZE1IMr2fj9MC8uNJoOEqKnWTSKb12hUf50g1L/F9KjmBLoK8UyGAZXBmQySN5VPIPKJNVDeaN0htKLPJTtpSihDbTcIIZD0/Nixaa6oUbN7zSkQZHCX+3nuxOZi0T1iynl5TypKw+/CmjAsh6Kb8nn6puv6LVCc0lIQUhHCzW3SOXzv8wSzAVQjftdYebHwCoafYVtz/G8w3h3V2KilbrvVXGKPPbmflE2KpE94Zr/LE1YpyQ9ujRxr7+TBrzqVxMPb9MAOzbKfAkop5wIKm9t1S5li9wQ9Wp0HnXO7sRulHJgcFM0ktfxcW89agQTrdsOqxf/kIuovXW1ZsYirnzlT/Mg2yVb2gh6Q3FbvpfXBs59NbdgLktzRlxik486u0H16D1pqegC/ESxQQuVUSonqX+Zf2B4oZoI8MdvezLlOhTe207T6CumvZQrCiQePrzCERY+z0YNyUJuRYgfr6niRmvSHKjc1k1/17xW62u2zTh3bQaDTMtQWu+9FHud4ef5HT3SbfxjqNftAIkw0g2v1MmNG+cZauv7oiKowGFCwFaLCHKiakrcSZuByQhwMZDJmXvnWe4ma6w14Y1oMMJNebS17mP4zHxWLm/Bw3Apnp3Djgou77QCplj7SsW28ti0ZPxK8CJbu4O0w+0NxPs84KDy8MGgS1XOoYtWczam+AfLgGfy8jYPd7fGg+tGuKwQ/ElPKwoqkEkgSnOr9LGhq3Tw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun Nov 29, 2026 at 5:06 AM EST, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
>
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
>
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
>
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage c=
ollapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/khugepaged.c | 4 ++++
>  1 file changed, 4 insertions(+)
>

Makes sense.

Acked-by: Zi Yan <ziy@nvidia.com>

--=20
Best Regards,
Yan, Zi


