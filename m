Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8864D606A333
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=si14LPUc
Received: by kanga.kvack.org (Postfix)
	id D27F66B05C9; Tue,  1 Dec 2026 23:15:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD8E86B0611; Tue,  1 Dec 2026 23:15:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9FB76B060B; Tue,  1 Dec 2026 23:15:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5B9BF6B0611
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:15:38 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E19111C1D0B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:15:37 +0000 (UTC)
X-FDA: 85497729114.14.7F28675
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012069.outbound.protection.outlook.com [40.107.209.69])
	by imf09.hostedemail.com (Postfix) with ESMTP id E4CE6140006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:15:33 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=si14LPUc;
	spf=pass (imf09.hostedemail.com: domain of apopple@nvidia.com designates 40.107.209.69 as permitted sender) smtp.mailfrom=apopple@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796184934;
	b=woVNr4Vn6vzwpplHbRxJ+5vXO0Z8Te5e4y/uIWmEYgXhEC5mSb6jGihll8uuD2wFe0ji6E
	C8Z/MeScJbsHkTCP39ekZVAmK/DSDga6gkr6kwuEioul+8FAmLPF3s8rc5FeamK6TbAMNW
	bX1ayTpKmMAivSxq8on/3HgyMapJaH4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796184934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TKQ1y0SU0E7xPJiJLtFvGjpYfnWx+3e5J4syHJ1soEc=;
	b=1Z+F0anZzQqkDHfcZyelRQebIwQ3Qe66uDjKk4/7QjMFaeMyZ8ElBDFuiQ4CnYGWd7y2Za
	9a73Wbdf52Gl1ZNimA0iPpPLVCTejBHIpN/EUoccMPN3wsh+FLqTs2ng3qR93Zqbx79c+l
	mFnkY4wRp3eNZlMJUjFrx3nIu9/kTjo=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=si14LPUc;
	spf=pass (imf09.hostedemail.com: domain of apopple@nvidia.com designates 40.107.209.69 as permitted sender) smtp.mailfrom=apopple@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W2ca+QHrLxAOdr5N83DG+dLhaRb8Zp2ZsitjWgOinxBzQ6BCismB7XblU55l5nwoT22/vM4WxEERlKXHZrlta4kO6BW3hJK9w0gErOTBBXocctwgi0MZ0z+ZY94vHOvXK+3wtJU+lop4vzrqNiQEM7AZ98Ziy9YD89LK4T9D7h8meJ/Ayev7l/T6p5vqgsfdoTv1bZv7VAnvkJAqEt6RyM6p3ErIXcYpj8MLh1cAUE9zL5suMkq4M+Z7Jq93NuAMISyenFJoAb1KTfm7YilQI6CeNrQemNMgVVO0A4LZYBSn1iz8zj3ZCb4gT2ej8TW3mcrKWWrgw4VY96JyiWtkqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TKQ1y0SU0E7xPJiJLtFvGjpYfnWx+3e5J4syHJ1soEc=;
 b=Acr87yR1ANfUiwXiWhJSQU3YUxL3FqtFc/KfK8lvxiPwd4Mh1bXhuTmIarvDKkiqlDyDQLyea2LeIWIBedW6q9KU/NyEG2/pCcGSkQ0fJ4wpAqUyfJqnsybMQL60i0JvU7+nI5K13IM6OD3l5JRrJivLTZ+KzYNRJQv2ZSZNSub3CF6H9FO/Vz8m/z7wgAbymzcwkkg5lXd17WbFfxttx/kAo73DvI3bO0v3jE4Vjn0ys6BKPXlgilXPpVzPWYOfe4RoO2h6jERxU4zrjIV7e7yvA1XI11Ntk7zVAWB57pzNeEfxuCJpg2EavKy7afowzmaKAm1N5waCMxkgrZdk4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TKQ1y0SU0E7xPJiJLtFvGjpYfnWx+3e5J4syHJ1soEc=;
 b=si14LPUcmWK5dvdW2tkMoGe7waDQ4Qo9/GtNiVO2QxsgCKC7alp4vBQOICDSl4KZEIBhyuedjGeacLmvltCfEskFm8nPaDeAtdbZna7sMmp9bY8Jyuy3InL7pImBmT/oRFgFYWNfwIClij3jZAKfDzV383yW3SGuCAxvMH4xYASlE+SZFNLLpYlPHV130IVodP1+NCseCr7Yol7eBrxGlwn+MAjgSmaVULlSVwJXn6erc2nvaLp9RR7f80HNVDeIIdnG2H3yrDKEKtnSsHMC1M6GZJbkAH6k6ZOzoG139md6nRjeHiTwKMDRLxWJ/YJfSOhkdB2aamyjyj4V8zMMig==
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DM4PR12MB6039.namprd12.prod.outlook.com
 (2603:10b6:8:aa::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:15:18 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:15:18 +0000
Date: Wed, 2 Dec 2026 15:15:14 +1100
From: Alistair Popple <apopple@nvidia.com>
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
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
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
Message-ID: <aw-ZHVSvnUWE2zr9@nvdebian.thelocal>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
X-ClientProxiedBy: SY6PR01CA0040.ausprd01.prod.outlook.com
 (2603:10c6:10:e9::9) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|DM4PR12MB6039:EE_
X-MS-Office365-Filtering-Correlation-Id: e22666d0-2c1a-4b4d-3e1f-08df502adfca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|10067099003|18002099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261022105027099003|4143699003|11063799006|22082099003;
X-Microsoft-Antispam-Message-Info:
	kJJGdDFOjzlsv/4+s2CcRimGo4jUMtu+HX6qg8iJSKm5sOy+n2RjWcPB+KuVIhAGBYEHZRlKstDX2FMuzaL2u89nVCWZbDY/lt3SwHX3b4DE+VB2sdJ1yrBBiOS3hn88aI8HvRJCPnY5K1K52oCxZdCEiGbWjmZZtEnP1o5H6Sv9n8UvuICf+46mYr+/9HGH7MA3cqtmyRDwZKyk7mmb7wZEGHbcfWs3AqIbIdMrTyMeJOrK31setdAW+Vews7huah3JuLcoKVhv7qREuChO7zOVdjT+hXSfgN/YU2UYuTfav6spBGGT9YrhhyNSeaioXUCapMpZOYXzEMfn4/oPTFd1MVB7VsnuMWUDhU/iXbKNkHDlOTQ0lxl+2ZfcafQKQXCUV1YSWZk9z2fAY9IzL+VvOIGDvHncJFOCbYm7mnpFYFt0Gcst9pamdFYp7ZOZ5YO6i3Rxk9D1vkionSZQQx78aUhgUjUiPGvIVKyXunlEHIXgt600WJMiF2An5Yh1X54ICNHMDnPkF9kj0X7lmk28cpADZMrISAeviJ4HURNdL6cCce6VNVpJFp5uBQz7YpGQm0o5zHXx3W3VgqLjRGLaTQmckyBFLhGAwvIZN9ud++dKQDlpH+/yR4pGIQgMrI/KlIf2PYJq2pZmOpPS5T2v4XbuIISx/1S+GzL0gVY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(10067099003)(18002099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261022105027099003)(4143699003)(11063799006)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bdmLPshrYKC8b9TABpEWP+sNSHyoIVxXvdlnEEMcd79MrFN8ZC+a5GIW5S/k?=
 =?us-ascii?Q?8Qp7+X/b7lM3eJpBjN536yTabVNRCEexW0ghNSyiubYdN5eq3RzH9e97tbU9?=
 =?us-ascii?Q?QhNra6GyWuYBcE5g+qnb4NmqHndgglL9sLn1JXZc6ZzQQ+BwrbwyGZQqkK9x?=
 =?us-ascii?Q?rh4DO5M2SuFLOOSIJqLNFbMmAvV3R26pA2mKrNTFX0g3T1EedA+vfpmKs7TL?=
 =?us-ascii?Q?QisJ6ByfBDMBPLfAECEUrVgGtNl7PcRtXN8Aai05cAZHpcFPqXLbcNv1s5BE?=
 =?us-ascii?Q?hF/x+d71R2WshLMb/+iwj+f+lqGSOd9JBFNnNw8NDWQ1js/0g9wiBgzHc8Wz?=
 =?us-ascii?Q?eMudRd0cymcLvCMBz8WQviPAOkGLyNDihcAYrpqeEdvFTNiNNz8bBLS+zAVx?=
 =?us-ascii?Q?BP8JD+YsQT/GgFlZGynpbuVd9wXOHbgrr0hR47iuG4+X8heQA5wk4hpV9gfi?=
 =?us-ascii?Q?j8QzA5NlaG3QaOYa1orqFIPZVOgIOYRsIIrmPRMOMcx+srbDvwuWdaY0XX53?=
 =?us-ascii?Q?k4LI8ZH4Lpo5i6QKm6nt84wLPMaqVMV3ISkL+JB+I6b29hY1b7Ds1Ehx/6hd?=
 =?us-ascii?Q?iQ05mGpwDCYNiEvaVcQTZjtt0oHEdfskPwIcWXXKbEiKG411jKoehl2RDns9?=
 =?us-ascii?Q?VZXAKRNMpqu+inu6d7iDQlsgOpu6lzcL1jawVZte6KaIQSDmzJlqCDg32brx?=
 =?us-ascii?Q?dsmxKxye3VtKQb43Fel7c4C2Ccc42M7v+WGbE8IREVqjFAe0BdFjCQ6HCYfv?=
 =?us-ascii?Q?ehDekF+Hdqro9E84XlbjCa+JtQfee/CrAmdWpdPW+uVYCd1zmR/vFxSkHjC+?=
 =?us-ascii?Q?YhWLBHw9KXBE8Jz3s3KTok1d/NbizmkmShBPeipV4DJYZ2tfWtCtrmsxGdHI?=
 =?us-ascii?Q?UYVr54VYXo1/868TemKtN11YWodCGjxfgfTqEq0g/kSzMpDwYcvO2qcO+wGj?=
 =?us-ascii?Q?c9tp27qqerU+v3eGDTF+rt690sIE8C20bs1Ac8hzgCO7D4vb87kjbldik4fu?=
 =?us-ascii?Q?cGqGSWj8HvYnorN6pyl2hobyH25Tp+kvT5E3QEfpJ8GQHcVUvOj++TWZ2SSo?=
 =?us-ascii?Q?2024FxhyaB6RxdMKQQEhBgGgWvpEt1Ri49aXv0Pq3HRM76FlSu6EQ3Mdb0Ou?=
 =?us-ascii?Q?V69ODrWjcqH1xA6a6I6tnqxQ+L1xctpA/HAgEwGtwjVIy/kHR8uKGVoZ459M?=
 =?us-ascii?Q?BmKGXcGEexKGGwbnaMithiIg98zfyGsK8tzbIeZeII1W23cIyxr+sKHDVnTQ?=
 =?us-ascii?Q?juQgmiVBP8ZzRF/U0jNog8gPkIsFhXIVT3LIvJ52wZEOdaWgvYT4Qyxrx7Fh?=
 =?us-ascii?Q?zcv3zS841YPHXNU3PUU5RdLMpNldw9xZDnS74mkm9qCHvzAat96Q7xW2VAi/?=
 =?us-ascii?Q?Sh/v7XA1QFHM+NlZe2Kp9KsQVye3bzQ5D9Cs71W54Q0jsM5M3XhVFqg+dD94?=
 =?us-ascii?Q?SLBF4P07ltdGZk5b93L1Q2q4aop1nwcVPQvUrZtQiMZtZwTZIRvjA26LaATR?=
 =?us-ascii?Q?4yY9MkunUT/sRdelYf+JNq+Lgw7/RHS818MGjHG7OpQMHGYrUDgh9bFkrXj5?=
 =?us-ascii?Q?MQk5rPtJkc8PUtwz/6SZGCdJSmI/6N+PmPiJ7aSGsSdEXl5UeBuJEwgBOXMi?=
 =?us-ascii?Q?NBHjP/OnUiwOsf59GMg4nKf4QApeytpdob3AtEiST63nn0Iq1YlkX0euD4IA?=
 =?us-ascii?Q?Oh8vmF6WveSJe8QpdNSI2OwKpeo6Qx17OoP4XKk3pjilHh3aQIKvoH9sSPQZ?=
 =?us-ascii?Q?Zf9scznvZg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e22666d0-2c1a-4b4d-3e1f-08df502adfca
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:15:18.4307
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u9w9+6nIWyvUZJeJ0BZm94ikXgQ7YJ3XZckztGYkNtWTHdgmnOUFuB97GS507tf/VE06PvFYi0VymtWPvk/+XA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6039
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: E4CE6140006
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: e866ohdi31n75qrmxmdhm51yjox8ka1y
X-HE-Tag: 1796184933-848036
X-HE-Meta: U2FsdGVkX18JCGPZwrnpKa/qx4BbdcIIVJKb8y515AO6DA0zO/wW99JAYvn9xtn4D8FfgROatflff9Um7++w2uuOB4QdyosOcKY3RoxeRVDdgKUczycQp/BPEgqBh+mB+sno7NyngRpWIsKgo/Io1UnzzwGlL1O4K5pcBtOpynKyetPYYA5sOavEKKK707Or9BBeXheIQV4+LaOGmRc+Lmk/81Fa0mIG70p0WNm5MsoqDubAbFMGDzRYs7i+aiF+c36jvU+v/zdP3KE2XsNwNopmEw6tRwQSm4jjd2Y+Z1GLd5yaeeldCVw/PgjXDDv2Yk6JGBQ/WmH9KzhahVRxWfMRPBJcXwM873CpSrqmQODQLHghkj0ZwMdqz1tO6aSUZnfgG0cnv1y24Y5Kd6Y7wIk8N8TwXfqyLyHtMXwYbXGgc2ZjyJLxHwv9xDVvLd1mSBin/W8KdIUShDdW7EXkGlTk6oIq0BVV5DjxAgXxW/0U79PMEJ+I40X5B+nrU0+2kmjpTOpmqHgPSXj3zDlc7ZNTi4xzRkCeTywB9hNJaWi3GIx1aUZ4TB3tibqoIVQMkqQHg/c97aLN/7ar5CWPOac2yomoB3RkT7cyS5N2ZVhUUijSgu0nJjYVZLz11t3whO8eWVGZcpsv1EYCPOst6tLiWwukPT5oNFG+1LwWxFTHFFe7rVuMb1tGL8yZ2wBBWecKBAQZtC5lGzAMd0OjulcqJgMJDvS+2TZS5+E86QMUm3du9omEiPV+OwOWf+Zr6x5E2V22euC0vjiVvYy4eJP4z/63QcNqSx7gHGKCTyX/dfhSvtzcMUwvzUWzMcpF32qfAf/DYZiH9/o+z3KcEOvIbnLKw+mQpx4piwwUmoy6vKeG+5qOizAed17gbtgiLnXb7R/9MLckyNCWB8bM+yL3km2nQY1dYfDhfsTHFOMQ3oDWYs08Bmvd5POy0NOdmp0gTuR5svK/GP5x/kQ
 UnPTtGY/
 BquhC7hjmgzXkzuztU12XSWD/w/Ul3esJf4+AiU7YEpZ8zRnJbsAUwI5CHi24UMfzsyyGwWiQJuwE7r8iSB81V5iuWP/UIOTN4LIZGMZDbgeTRqehmFflJgoV9omVvGeU2nX3r+V0VCIyS4bS3SYg6XGEqzqyF2ypbdAaWQ/yakoIHgrmXZvK6LOsqgvtggIS6TGMk56s+GRDTZnTjTOPSP47+YR9hLevUptVHSBW7EPQeDT1dTUGbOgm/Zg3+xVaFAA+azaKWt354Be1nl16qUucgNmvfJVB8UvdndkQiMcHrgDfuqVdqwfEJpPp1wtDUoYyR05uft7atdiCgUN+AXTQL7V303zXFIp4mVcIU3s8lxW8u92UPws56kl+DXqRUKgxKeTLzQsyWn2yRfCW7i5uXuNDaeNlDG0Oegdf4RfAc+PKDEYjkgwlJnx/1sEcjQX64sxla71cdLmn55/pnStaffZZ5Q+FxoEJxsxbg3g3EwKjvwvH0oXwIbgHCriwcJsLZ/G4NDhDbmYmOn2JP/ubvjHeVzcNqnbkv4r+YGQlEpqnpeVR4xN+f4UvcdRIkgfbOQR5DM/MiVI/S4YwNXQ68c11YT+H6K8+K/khPrSqeKKEjCygbFc2nN3PLHt+mDehUr66xjBR1GqdxeftCdtJ6jSHmmoloIkHB4i0Jbgr1mTIBaG04p+2e87XNtA7Uh5AnceMhYpSjvbxc91fcbbl0UXDApZyt5lpeANR1Y6W5zc/cPPSWm5pbrpB6qgMQnjdgFoe1DtpU4mtAhQAqzfjtGZ2c2qefwZcBQ7BDFvWcqDoCByBNbQCq4YoWM+v2KLXK97fAKu+Ydog+PhapY4vYkVvm7E1asWy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 at 21:06 +1100, "David Hildenbrand (Arm)" <david@kernel.org> wrote...
> Device-private page table entries are weird: they are non-present page
> table entries, and the device can write to the memory without the CPU
> noticing or the CPU page tables reflecting it.

However the device itself could know.

> So there is no dirty bit on the PTE we could sync to the folio. And
> usually, nobody cares about the dirty bit for these folios, as these
> folios are not on the LRU. Device-coherent memory has the same problem:
> it is mapped through present PTEs, but the device writes through its own
> page tables and does not set the PTE dirty bit.
> 
> There is one problem, though: when we migrate such a clean folio back
> to system RAM, the new folio will be clean, and will be mapped through
> clean PTEs.

Unless the driver marks it dirty before finalizing migration. So this could
be part of the driver contract - it has to copy a dirty flag into the folio if
the page might be dirty. Of course no driver I looked at actually does that, so
until such a driver comes along I think this fix is fine.

Reviewed-by: Alistair Popple <apopple@nvidia.com>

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
> -- 
> 2.56.1
> 
> 

