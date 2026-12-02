Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47B63606A33F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U6Vk5s9U
Received: by kanga.kvack.org (Postfix)
	id 752526B05EF; Wed,  2 Dec 2026 04:38:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 702196B05F8; Wed,  2 Dec 2026 04:38:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A6046B0606; Wed,  2 Dec 2026 04:38:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9AFD96B05EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:38:45 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 279AB140243
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:38:45 +0000 (UTC)
X-FDA: 85498543410.13.76684CE
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013052.outbound.protection.outlook.com [40.93.196.52])
	by imf21.hostedemail.com (Postfix) with ESMTP id 444CF1C0006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:38:42 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=U6Vk5s9U;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf21.hostedemail.com: domain of balbirs@nvidia.com designates 40.93.196.52 as permitted sender) smtp.mailfrom=balbirs@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796204322;
	b=1Z/oGSp7PEQoRA6ZVzgcql2gHe2BS+kE0cVP7Pt7+q9GiIaGtQFws20M08L/Cj6D5V956u
	azG6IcKaoNjtxOnhgCLkWlyzNmA7R8IcSvk6XDkIuPSWBZ8PCDEAPFfsvMmbuWi+WEfLzt
	U7e9cKfuKuB5i5QabtS98sc6xSlX0aU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796204322;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+imv1Zia/vfCwJ9JXpB9bttsBN0/3wTtFp0soWeEoDE=;
	b=8b6Zi+UoQDKanF/rck0TfeuutwOtZn/jbYDXEHDO7VR59uXgb79MQU1a6TMeI5XSKIcwQC
	dyR0TBDufOLvL33je48osXGCTOSgRD0djVKEmm0bse/wrk9u//IMlEKFDKLDCcfGRYCmtz
	TquqGNQ5kTq1VfSis4Q6coU6kY9EwWo=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=U6Vk5s9U;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf21.hostedemail.com: domain of balbirs@nvidia.com designates 40.93.196.52 as permitted sender) smtp.mailfrom=balbirs@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aJHladgq+/ZwBerJcYl5I3T/K7NUAkDudflB8+SV/xB6JvmtmrIzaK59/HB0nBQ6uZtTpnVSo/BeTNtvuOXQPXlCmTfVpsUtLhv92TPrmGdIBuoTsq03FyBEiTaCoXfNhFScIjhiqH/Ak97vKGsfzReb/6CNVnag2U2JCJdVCpNSbaSvjSJ54GjGrQc8LTK6jAF2X1dQdknGfjcQSOKGV9X9zXsedT2+vaQ75if+bTkIJemYv4A6O6sTqyoKrr5i3IDBD5KWftQ2PYt1G8+3efqAppWZZ8YYkbvFC9jTUFA8fm1YeenUvVTOY1yV1ZtaBO+e+Up9zWy6waKS87mz3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+imv1Zia/vfCwJ9JXpB9bttsBN0/3wTtFp0soWeEoDE=;
 b=iHtGa3mM7wQp9an8dz3ZzZ71d0X+VtfaEfKbgTVAo9kQZu/po83VgigLIIA6pW20Ibo076qssILVlqvAelyATJha6gyXXrNb3sHnmSC75wAP5CEox7thqQx67l4dtAAIHAjngXsH71YCqA/V/ezv+pPU1vtuQ2fWxHXKYr4oQvgSwDwvc+NTEs0vRrxv7w+KTW0bR5mVBF3zncWgT8JgkoG1IZpWiToNlAmlHqz0nw+F+XsgpCkwAi94UfNUxeNSiLIS+3yobd7YVnhRO7DhLOhS56y081ikCxCaTCicEdMOBTG/fkNHc0WlgYNBiBhc5O0CkeJOlLmiYhNbBzABlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+imv1Zia/vfCwJ9JXpB9bttsBN0/3wTtFp0soWeEoDE=;
 b=U6Vk5s9Ul0ni5RgXFwZz7yblDz1v1bGoROQdjk79dEokZ4tyoWGMg5oppHNAwDNMRM4GRjYVETHbIZMeIOMcDnXlLYgWYdqQk8g9Ypps2WvnfaMosgj1PDz7cwAbA4O8EUS+uWvLH1nO4+dt4UXwORKxShCpUUXpt32rdDXtePwZDVxTw3yti6bHQuISWyvKxbXU7BCrNAtNVuTTb2DlSGYDIkf1lfnWIryNTEZmyxWyh4sZeHeWAeuSgztCLeANlFXWY8KwVCodfgfNekJEHII5pzvTxIie8FavwI8MhSSfeulW6/Ht1ZX9He+fDNDFRalLbWlz/YSanlfkJC/Iqg==
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by SA1PR12MB8857.namprd12.prod.outlook.com (2603:10b6:806:38d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 09:38:34 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:38:34 +0000
Date: Wed, 2 Dec 2026 20:38:28 +1100
From: Balbir Singh <balbirs@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 21/32] mm/migrate_device: mark folios leaving device
 memory dirty
Message-ID: <aw_j-XcBHZCCs5HJ@parvat>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
X-ClientProxiedBy: ME3P282CA0124.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1c4::6) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|SA1PR12MB8857:EE_
X-MS-Office365-Filtering-Correlation-Id: 11ef927f-83eb-4247-b062-08df5058086d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	l+Td9sReY7lz7Y+KuEL1jZTjZ/tUjr+/WXcb7JoJeheDQXpzTZkBx2XVYX8q5pCHbWCuFzYaXWytpcio39p4ERC5KepTNKL/tTchUn3eMa3SxLMuTvSfqVbR3EI7rvrrCTD+X15JQi/zs+f+KVwlWDYHq0uWopQrUFhgrPBIIi1evJitQPyFvFLaqRJw2TS6Nxv7C7+LbiFfJ9mxx3E0AhhvsBmqYW8EDFK6gLwaZA5bLFxE7rOENIWfZGxzcUSyFnt0WksyeKhYotcyGtuD0AzvAlChDvEKPwSRZZN9nQaHvAy4ZpNc+a7kHI/RQ0g5JDA59ybAjxsXuoAVFSfZHKPzRfl9Xjz25TDloeal+8Bj0GBEuA6ZpkIZEPely2nahM+vfkug5zeNq4LLVKYKQpz2uKiPo5XvaRQktUUK9eMkzSuyVo4Aeo0fzco5hbo9JWAeaAKJ/6H0cBAsXzUD8REHUxgpIuaOz0dedDO2/ZivxNIEE39qoSwVkJ5wd+k0baiX8x8KA0M2m7cOJ2GK7ku5qqrH3fTnm4SWK534whzr5W2m67q/jwt0g9k33iod4K9W1vMXl3sJbmp119hwB+PUI14Wk8Hg1CNFfD9qlhq/hG+MHWwdW5lkGBgN8qY2egGBCOauCwzq8hSPeK8XihI7ahp6JGXY5HDHlO6+t2A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MG1wYmloZHBwR3laTmNLRWVZZTZJUXV6VmpCb0NTMFkxZlBWMFU3MVZjV203?=
 =?utf-8?B?R1lRbmg4bWZXRk5VVlFrcXpiMVVscGhZRWZ4N3k4R1BRcFk5ZUlaV1p6NHcz?=
 =?utf-8?B?NURWaTlNNWxIcHlQbXNhSEgrR3BwSWZsRlZadmJzcXIzSng4UHBrR1Q5aG1J?=
 =?utf-8?B?Ti9QMGVLUkNENmxZRkVaUnFtdXJSM0NJV1AzMUczYjg3TUhxbnRhSnJvSEdP?=
 =?utf-8?B?eDVvanE5RHBoNldMVXhWa0pEbFhaL1VXUFdMSDZ4ME9abFdpeXc2a1A4azB6?=
 =?utf-8?B?RksrL1J6b0c3VGRnazBjSFlOZUhwRzZvQmlCM2VKNWdEOWtrcjNmZ1l1WXFs?=
 =?utf-8?B?azNJb0JGVC90Qk5hQzZKUzhWRklIbWlJZzV5YjI4Nk9MUTFpNEFBWnJlSWpB?=
 =?utf-8?B?YnhZT3o3SEJTTVRmQXNkYlhIa1hrYWllYmlKa09TWjhiSUVRcGNTVmpFUFBa?=
 =?utf-8?B?aUtVZXpLMHZ6REtJVzZYYzZPOXZMTy92U2ZyV3pjYWlJRHRaN0lROE9paHll?=
 =?utf-8?B?dkdza0tYaVJoaWU1VVcrRUxRRDRhK3JJOUlZZW8zOExwd0o1Vi9GSmxxU3Bv?=
 =?utf-8?B?WDROVzZwcktMTTVIYzBiWEVaclBIUGY1a0svZEhGeDREa1ZpTXJMb3ZxMkNy?=
 =?utf-8?B?S1k4amZKM29ncTZRMTZHUHVKdkNUT0VGNDdIOVorNDNKT1BvdHJxMWVvTVlN?=
 =?utf-8?B?dzMvVGVQSEpmWk5xYzVoaWJCTVZIbTVUVEQ2NURxYmc4YUxRb3lSYThZZm9Y?=
 =?utf-8?B?ZGM3NVJJTjUrcEZzTEdCcmlWNVpMQXk1KzRud3lKVlh6VW0xd081UnhvSEVY?=
 =?utf-8?B?eHdLOWlrWDVrdjZ5OGJtK2p3OElGdmlsUHAyeHpqMzVuU0wzZE5NRTZaM0RT?=
 =?utf-8?B?S0hRWDNONmZsZ295a014NGVhOWJWRktmMjRsdHZvMGlhOTVFcmhYSWh4Yndx?=
 =?utf-8?B?YkNsemlWYktWdFl5ZXVFUUdxVkhWVVhlZXBXSUxPc1BCOVdFTUE3VGhsa2hZ?=
 =?utf-8?B?RU5UWWE2dnUrWEdrRmJ6Nlo4eGlHZUlPMTMvN0pKWUVqczdkc1U1SGNEV3FQ?=
 =?utf-8?B?MGI3M3Q4QVZiUll2RUdpQndXbE51UHZuV2xNVlN6VnNCblpSdVorVlpuUFFO?=
 =?utf-8?B?V0JsclFvaFVTR1dFbVYrME5UTm8rODZwVTJkQ0MyUUVTZmR4WTRQYzc3TExM?=
 =?utf-8?B?OHBSRVB2Z0hLS2pqZlZLaTMyTTkrc2JSSVl0YU13Q0JVckZvSW42WnFDVjMy?=
 =?utf-8?B?T3NjQzVUc2R5Ky9XSERYbGlkS2doNUpYMlBmMy8yTEx0S2g0bkNJVGwrSnN2?=
 =?utf-8?B?eC9Eclk0amhtN0dDVWxFZFBBQm00VUNTREZSM05zRllLYm1QZWE0UWpPVUV4?=
 =?utf-8?B?WE0vcnNkMWVuTXlKVlg4K3B5UWVBRzRQVkJxQmtUVzNNbVdVcjMzcjJNVnMv?=
 =?utf-8?B?d0xZbktsak5BT2R3elA1TnZyeks1bXNrQlBqUUFuSW9ZMXNsWVhQR2R2ajVz?=
 =?utf-8?B?MWlKdGVRVUVrSjg0YlNoR2NmNVJ4dnpzc3E0bC9lNGRtSGNoaGZJTVQxMU1M?=
 =?utf-8?B?MVdlaW5jaG9YemtWYUZjbi91QS83Q2RIUEl3RWJNSFhJQ3pvU0VLeTFWa3Iw?=
 =?utf-8?B?RzNJSVVaWGVaWVIrVTdxZlo1NE4yczEvWWluOGxTSGV4bjJRY0hDMjF6akxi?=
 =?utf-8?B?VHEzUW5RWVJZa2N6a2VPMzBHOGhKMGo5d1NWZEhLQXB1NXBqTzJ3U3lIVGJ4?=
 =?utf-8?B?UUFOUVlpeGVwNm9BT3M0S0xFSVcxcW9sQTRRdFBEZWZYbGp4M1B3Y0JueHJT?=
 =?utf-8?B?MzljK2crYk9icTZ2a1Z0N01XTVBPTUpaTWJGam1kRjcyOTNvWk54TDJqSWUw?=
 =?utf-8?B?SjdGTTcrQXljdjliNTVHaEplVXFaUThLSHNjZE9mTzV1RUpGWU1PSExvVnUr?=
 =?utf-8?B?K0hjbjdPMzYza0ViVW9LM0F3dFUyY0MrQjdoQnNqYlhEbUNIVTl3RFFGYjZT?=
 =?utf-8?B?U1ZYeWNWaW1Hb1JIak0zWncrY3NXTm96b1lsMjJRMUZZdFN4STE5SVVOR3hk?=
 =?utf-8?B?R1Q4RGtzR1pMWDlVKy9RRjc5b2htbTR5eHpxZWlYMWs5ZEtwM3I5Ykh3ZG9v?=
 =?utf-8?B?dEVDWjIvcENMckZuVFVmSWlzZXpEejU0bkZJendpOGtXVjRUeldPaEhMV09n?=
 =?utf-8?B?Y2dYcjI2cWtJV3JTeUtmWUFLY0xUVEllRGtJUFNWOVpEV0NLTjVZNDFDTnJa?=
 =?utf-8?B?RHgrL25uU2ZiZVBtd1RDV290OU91ZzdVLy9rSE1lQXd6eVRMamg4Vkd3MGl5?=
 =?utf-8?B?b2IyU1JqdG15MmxjaHVIcnArdk1wcFkvZTBuRjJXQTNyUENDcW1hdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11ef927f-83eb-4247-b062-08df5058086d
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:38:34.1682
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8+LpfVqJlfR9180xDfAhbzD21kNU6ksmoq6F23jWIHWcnlMPk51Gz0crxlxqo6HlGvw37dcseuReLlimB4vyqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8857
X-Stat-Signature: yharwors63jhb674gc3dxqdh6djoifcu
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 444CF1C0006
X-HE-Tag: 1796204322-678547
X-HE-Meta: U2FsdGVkX18hL7wODk9dzavGLaehIsv9yzSqA5Vd3apDPHey1xzpWcEOufvSv3xeOa4pZEGjm+KKpiFNLaHWqB9b6qbmD+/em9HC+gSm134fixMY9lOw6RE516fVDIPBqZ6NcreR4rzzd5YSl1i9cCU6rXx80tEBxHdMKusMDoeBl3gfKzWSF3DY06rjivm7zEAVKOHfe4UVDdCFljdhDB5ZNI4wW5HlRkmTWJDGyxqoq9zP7RGo9g82WGXGyNuzdkyyLyuG+SfjKK/KOIojWdoY0BlZw4xeDejmVnqrqxULJ4Sid18rcGkvsoHRziDsnBd3u4IV+rRLiVBVLi/hQUWwaD/w3mCwm3EP7XbOQieVX9+CBrpgXuZdOGw+Z8YG8Dk8Tjsdfc8pN+E5xowPsOMULmPCJM6Iz1BH05lqXJHI7nxkoX11zPy/yWUo9TIyKLjQZt8dEG9Kk9UcqlAbs0dLUVPUORmqEbAfVu3RNj/8RAjhJGAg5YarpbgmYvZB75KHFGJ2lKcr/9jdmA1yj4UfIB60XtJE/tf843VJO88DzCKOpN2Gxv36tDesn7ORIAb9bkPmESQzB+bz0kF4YNaA4pHrPhYG8sMdsm9hdN+NE0NwbXyfAXx/CaiRrwm5QDBDgrknwSWxScfO8Bd7ztvYovZ+2FFwpNqzoVhrT/nB+LAMqWWtJOM50k7fU2jJDu8kAt5OviRuODB1jKzW6e9yyK/5rmnlIUJRWQLK9Xgk028y3yNMveGkDD4dQAw6a/fQS0b27bq1dPVEr5uYEcUyUMnliGy49nTnxMujvgmK2ULTC9PMNyFv5yi9cNX+qcNdJGGxvH3X4RSzGNUKAVJ1lKvSrdRikOPUxSy46+sAQImCSPXdI0Uv2GuWLhJ5hF1kOjR5neK5NSeVZZsGtG30pZ2qL03f0WzX9hoIVbHtzILR96X79h6F/wEPHW5l1h5eWQOkRpfOVQkKwlk
 zDJySzGe
 ZtC8AcTQiQpxh6VYadEWQHvY514R13lnlZbE6Lh9mxn9dhwjywYCGKXXQoeaQZX9Qf1UOGvBAoJtxi27uarixXozo9Ja9HEJAjh/G4SwuSFnN9bZbZsYNIZKgopDCTbY0qI+pBndu31C39CxlTDCZjNz8Wk5PvCYdVjQEmolUNoeTJupkDNEES7aEdcpOzIkUH/G+aTLLm/FvUEuMFSoOGcY36ObarHA4TcgLT9r/eZQVP907Ek/yH5EcZVRaXlCYuECWLbjq6n9qaFxUT7iSyvMc6n0KHMKGiP/kDjQfYg7PlOd9CSxk+yymVGrOKSN3ElcnfJBZI+RTLej7kRJWwAEyXmANjZN+h9yp0Obmyf+V2Fg/rnmLOZITyGKyDXEPUVU4X6HstkBIa/iFjqDO12JYPAaHtqRN3mANbuzVMDaMpS1YjcgT5uVUuyHvxtM0vjD0GE6K+dSyOHBAyyfc3R0CwHk4lqoTTgRE5+GuQ6nIM54zsGWWHRXRMIba7+WjHJozrm3AfY2VosCJorLCbaFFNHgPkkwlSoA5GiebO30Lt4FlNeZFaUiOeZZOF+JV3x6vhINWDANw4X7AYjuGxlUSe7zKffhGzbjiKYYAQvdUL9rf5Z81vYreIyHRALV5JeVNMo2OZQR+BtDgaM16dW2H38XN8YBM8NOD2KBfTkyAw0YsgHgbDeUxdNdLwu9bYgqWRUlj6D0KFCthBZpaudeBwv4eLVT2dTszIWeyFMYqbr2bc9kyA+Eir1czCqn82RD9Y7FakWbC0WJG8Nwcy3KQza7VyHtD+s2rst9JhnaGkMk8G1/8861FgqVKYq73VnZtzwqOmoA1pdcNqMnUWtVVciRSNwqtZ9Q0d9IhY4yk0srqLPhaeD/n9X4nW4fu7yarZc2ya5tBXXA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 11:06:52AM +0100, David Hildenbrand (Arm) wrote:
> Device-private page table entries are weird: they are non-present page
> table entries, and the device can write to the memory without the CPU
> noticing or the CPU page tables reflecting it.
> 
> So there is no dirty bit on the PTE we could sync to the folio. And
> usually, nobody cares about the dirty bit for these folios, as these
> folios are not on the LRU. Device-coherent memory has the same problem:
> it is mapped through present PTEs, but the device writes through its own
> page tables and does not set the PTE dirty bit.
> 
> There is one problem, though: when we migrate such a clean folio back
> to system RAM, the new folio will be clean, and will be mapped through
> clean PTEs.
> 
> Consequently, reclaim can discard the data if the folio is lazyfree:
> 
>  (1) MADV_FREE on an ordinary anonymous folio makes the folio lazyfree
>      and clean.
>  (2) We migrate the folio to device memory. The new (device) folio is
>      lazyfree and clean.
>  (3) The device writes to the folio.
>  (4) We migrate the folio back to system RAM. The new folio is still
>      lazyfree, and clean just like the PTE that now maps it.
>  (5) Reclaim discards the folio, and the data the device wrote is lost.
> 
> Similarly, after fork(), a child that shares such a clean folio can call
> MADV_FREE, which does not check a clean folio for other mappings.
> 
> So let's fix it by simply marking folios dirty when migrating them out
> of device memory.
> 
> This has low urgency, as it requires MADV_FREE on memory that is
> migrated to device memory and written by the device.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 8315ada7f095 ("mm/migrate: allow migrate_vma() to alloc new page on empty entry")
> Fixes: f25cbb7a95a2 ("mm: add zone device coherent type memory support")
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/migrate_device.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index 4d1b2067b60aa..c6473f2e5388b 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -1293,10 +1293,18 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>  			mapping = folio_mapping(folio);
>  
>  			r = folio_migrate_mapping(mapping, newfolio, folio, extra_cnt);
> -			if (r)
> +			if (r) {
>  				src_pfns[i+j] &= ~MIGRATE_PFN_MIGRATE;
> -			else
> -				folio_migrate_flags(newfolio, folio);
> +				continue;
> +			}
> +			folio_migrate_flags(newfolio, folio);
> +			/*
> +			 * A device can write to device memory without setting
> +			 * any dirty bit, so just consider folios that leave
> +			 * device memory dirty.
> +			 */
> +			if (folio_is_zone_device(folio))
> +				folio_mark_dirty(newfolio);
>  		}
>  next:
>  		i += nr;
> 

Like Alistair said it should be a part of the driver contract. But I
don't think we have any guarantees as the moment.
For zone device coherent, if we were using only ATS for translation,
we could assume that it would propagate the dirty bit, but that's
not a guarantee in our definition of HMM.

Reviewed-by: Balbir Singh <balbirs@nvidia.com>

