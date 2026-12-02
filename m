Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BC05606A334
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YoBIfO/j
Received: by kanga.kvack.org (Postfix)
	id B09A26B05CA; Wed,  2 Dec 2026 12:00:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABAB26B0616; Wed,  2 Dec 2026 12:00:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 981CC6B060E; Wed,  2 Dec 2026 12:00:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6CFAE6B0642
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:00:52 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EA7AFA7F22
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:00:51 +0000 (UTC)
X-FDA: 85499657502.29.BBC9EE5
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012069.outbound.protection.outlook.com [40.107.209.69])
	by imf23.hostedemail.com (Postfix) with ESMTP id D38D7140012
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:00:48 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="YoBIfO/j";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf23.hostedemail.com: domain of ziy@nvidia.com designates 40.107.209.69 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796230849;
	b=r9aIUGqKc+xoAeHIqFkIZ3L8K6aFaqrFgp6ytqUsSQeYOhzHm5N1CCux3TFc/EDLZzSf92
	WRWG5SZCE8HmjUEx03Z2TmksQbNceu1UJuSrypPC4rPZnh+48Kj8xL11IoHXVIYh2ZcDUU
	l+HGXPf7U3z6NH2QMFP8TS655KwlIak=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796230849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3poVoxeKrht2M0d7QxHG+U3FE+GYZwaVg3BbKZdky+I=;
	b=CkXBRObFSZ4B286lC7WmgTXrbALCL0w1j+plj7nVJ0rNFFrmcEOu3K6hVnLSlz0FWlC6Ez
	IAld5kZ5HWbWI1CY+pH7WqZ0XRbGX3NP35WhbdNo1C3oQzWq7n7b15Wmrww2zS6rEOEuwe
	Lu6HnRGhiJI9rQjIP2pGY19SP434VyA=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="YoBIfO/j";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf23.hostedemail.com: domain of ziy@nvidia.com designates 40.107.209.69 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l5rCtyzRCQyjSRy7p5TvEDx3qaVHlT2mafAPjkftU3v7M9wF6awajCBIJEAHhtCAxCa3QKC7fQWtAsKuSXoIHDgS8N2cEEAVU8E9+kSty91xZ9Ighc5ebsMRg9rHwTdFyXXuyaiyFU0714Af6bpezvM8Nkf/2fWHmjMZgkjWr+gp2Zh7qmmIOquQF9MR/1d9uu3lw+Of57tb6aesn7/c0/IbXpJqon4aWT2QApEVb+4KNwFp+sVJBo9T8JiziRWc4po5BVa/46CYIj5uxLJIZeGA2zvBqi4HyyP/rNtCaXaFv40IyM/K51/SL8yEE5gS5KdmyY2pQwDJ9nZlDipeRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3poVoxeKrht2M0d7QxHG+U3FE+GYZwaVg3BbKZdky+I=;
 b=pSU1LekvYM4L401toZaeMn1UpADj1+5JRiBvJivLI6NIOmr8bonMARYbljbxRdFrngy38ZQefT742jOt8uDJJJ/v514bLoS1ElGn8BcC75CwjBJvPg7DHzHwuSJquNHXkYhCZcrBRBdC40yctr6qB1/eC6PPe26kwjBnu4TALMd29F47wvnYxV9cT/seOaG9XFMcWQwMzGrEILlbCvEXgxvLYgrd98jietlUjZDwBVYWevyl6kBqm1Bq4Z7RvgToK1KX9wpL3TakXno96QIsFZ2hx/NH2uxsQ/+NZW/UE9coGzE5E3v0NmIjW/It+MHUq8rxc/CX5NifYYcbl/w9RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3poVoxeKrht2M0d7QxHG+U3FE+GYZwaVg3BbKZdky+I=;
 b=YoBIfO/j3Cg63q7ViMsnVVgeJvfe55aez+Pi18JY7VFejn9/CUS8TD5MbpX3SXvZrdAEMV0KBd42axI6Z+El7vhRe4bC+Nboc/zxabTiaqmSR1gvdAnB+z+mzcXijQ8YqNc3urRRnMy7Lbh1MZ7rqQrk86F3/3kf1Bp9WhPmsQAlSl8uz64r9fsBBrWsNCO27QATcW8Us8UKrLXDD8ZPJY6OOYOMuMJnwO5Af1tBz0+VHFXDsS3aNBIAhwH2jpVmdDGLfXSRcp4VrZkbJxy5+r91YLdG5DKcY02x4TF+SvpxnmaLT0Unh/XE1qBaLonk9xV7K+Q1rqlXV+O/uvkJTg==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DSAPR12MB520039.namprd12.prod.outlook.com (2603:10b6:8:518::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:00:34 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 17:00:34 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 12:00:30 -0500
Message-Id: <DNAEORLU5NJT.356GC2XF1PXLG@nvidia.com>
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-cxl@vger.kernel.org>,
 <linux-rt-devel@lists.linux.dev>, "SJ Park" <sj@kernel.org>,
 <stable@vger.kernel.org>, "Chris Mason" <mason@kernel.org>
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
Subject: Re: [PATCH 30/32] mm/migrate: fix KSM oddity by checking expected
 refcount without mappings
X-Mailer: aerc 0.22.0
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-30-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-30-f66094116801@kernel.org>
X-ClientProxiedBy: YQZPR01CA0061.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:88::22) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DSAPR12MB520039:EE_
X-MS-Office365-Filtering-Correlation-Id: 08b632cc-982a-4e89-9a21-08df5095c7ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|921020|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|5023799004|11063799006|4143699003|18002099003;
X-Microsoft-Antispam-Message-Info:
	f4+jk+S83zqNAvBCNXWHeJThDtzXfSueDiPA4W9SB5S8i/Xz0ZMUoJItUnA4McftrDiauz9N2qTiC2KMKGrvrxDYIoETKWE/Zuh4RhvkgnDVTOrU/E0cWAzKUtOOqw3ERBDfyCVw179tmbaAd36EQiERzIJB4zVm7iPOq9O95uXLtqF/9NrKUO6BBRHUaovJ7dyHaLm8Zx6DXS57mmSLQu4bHT/xx0EIWDEiciRXLLTu2rgqOGYQC+IsMg87gk/8YIz7BpTb7c7d8XvVv05Mh4ybZlYHnYJjWXtCDkA4wlw7uIXR74zwiFI7HS7qSIggBcB9R+Ai9goli62mSRzCey8M08ByRIp9HfNMGA56uVbTFYxM287y4xD7Fc/iwOPbgzJXHq41F8arS+wZKkFoa5M2yZn02/aTB6NjsR3YSMEZshcQACeG6LpHRl06mOSIMRjaYxNCmkeb0tzYvwSyZ5b1omBm//HRnNluFYeJtbBiuM5kqSax2RcWmOte/+DXdLzadE95N5+ewvc9eWzixJfoxfaqVbqf0ARd/P1WmlFjYCjc+loGPIbANDJgqXHhPbpoFzlrPBS8HNL73z5KUVHInhObTwo8Dl8KTTu0SFevdCL7DMYGSJkJpWO85VZHRH0+Ihjf41GjLeu3n0K691IcwtTwPWcgCRN9cdKN4U+IAFhqFJiXS7jmNZrqFzW4WRQ3L9qKpHSwMDZWpu6ZwA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(921020)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bzNoN0JUWXdDaUR5dnlLWUFlTEMwN3o2RUVJL290STJtbG9RRktQclA4RFJP?=
 =?utf-8?B?blJ4SzRiS1ZBRWlHTE9QTnpCYUdXWVV0eUZxQ0NlZlBucXdra2ErbTZUeGla?=
 =?utf-8?B?ZXFISGZsTHVXZktrYlAwYU9XYXlYc1d0MEM3TFo1Qjczc1BZSGx6Ymxtc25Z?=
 =?utf-8?B?TGNXaS9INDZWZFRCcURCaDlrdVk5bnV5eWNSelo4YU9yWHJJc2RUNUloaElF?=
 =?utf-8?B?dXlMUmVMUVV5Q2xUYVBKVmFRQ05HNXVTNDEreERncFdyZzlPL1c1WVY5eWRX?=
 =?utf-8?B?Nmg2dVdJZjhXdElKSmNGa09ycTVMTHFUbzhIa1BEQTladVdrTEFiLy9SZU01?=
 =?utf-8?B?K3dFNFo1NkF6V0xpbmJkZVVnZmZ6NnorNEttT3RPMXBIMExYYjM1a1FCbHJ5?=
 =?utf-8?B?VDJSb2ZnYVFHMnRUMFhSZ0Y3aUpHaVFRUmd6a1FaOUswUEJQTGFtWWdGUVlR?=
 =?utf-8?B?elZBcjNkeitHSmpaL0FlK1Z5ZWl6c2tqbzFlVUFoNDIvSndsbVFjVU9uQ1JY?=
 =?utf-8?B?bnNIcXcyQXdXZE5RM3NIRE5GZUQwZzF0R3Eya2RKTHEyRDEwVi96SmxwMTdG?=
 =?utf-8?B?cTNxY0VWTDlCWWtHcnBWU2pTUXF6OWlKbGt0OE9nemg1MFpqRFdQeXNsTlRR?=
 =?utf-8?B?Z3dxRWsxMmdDbkd1STNCMFFZTFNVbmsyc09nSmorcGdmM0wxY2dZVDRGMFND?=
 =?utf-8?B?YUpMc2xkcE9UbGtsdkFmQnJFKzNGK2FQSDVBdTRZRW9VdDJSTlE3bW9Yb3BT?=
 =?utf-8?B?L0ZLTkJNMWwzeGZtVHVwcVJZaXo1ZC9wL0xHY1IyZDJmZFE4SjN5c0EyTEo5?=
 =?utf-8?B?SjkydGtZRFdUOUtFMVJOQmFKTklTb2JpV1oySTZXSmZtU0RUa2tKbWppcUt3?=
 =?utf-8?B?NEpzczBMU3pxblNTeTdGUW1qWDcrUlZDclJiSGVlMHJnWlh1VjFaZEZ6T291?=
 =?utf-8?B?cmFnMG53ZzJGb21SZGJLRjJlZVo3M3dhb2pmVTg3OEJwUVF3c2UxbVRQRUsz?=
 =?utf-8?B?UFMwaUgxMFlnc3ZlQ010MHRDQUI0dTZ5SlpLYU1oNngrNWI0dVc5OHExL2Y3?=
 =?utf-8?B?Nm5sKzd5WHUwY2dWMXZqb1ZUMWlEMlphV3pIOTJiUlpVUi9lV2tOMDJKdjJw?=
 =?utf-8?B?WVdnR3pIMGlWUmJuUjREZUxUYWk0OU9Ra3pEdnZvNm5nUEdEOEo0RS9XQXB0?=
 =?utf-8?B?QlZRa2IrWllMZkRnQ2RBdmdOSFFzSkR4bVVtN092aXluZ2IxZzFVTFRSc0J2?=
 =?utf-8?B?THlyNFJOUmFpbFVwSE4zT1o5WkVWOEYvdmh4a1ZNMDJQd2p4OEdJNU5taXJo?=
 =?utf-8?B?OTNXOE0vRkpQSnpSZ3p2dThxN3JjTjBHM0lUeFBkbDNvS3UrTlc5ZXA4WTR2?=
 =?utf-8?B?dmZ6a0VGUEcrTDVMYW13bkp0Q2tRaWRvSGJZZXo2MmNHSDNXWVBpZ1VIazNW?=
 =?utf-8?B?Rk5GM2lwdkFmdW5Ib2NETWtQYndCTFJQY3ptTmZUZWVCRE9tQkFxQTFXbDBJ?=
 =?utf-8?B?YXVQR1lsZ0Z1cG5zQzlMTzdnT1FtR1gwZzI0ekwybU10aHFtUzI0akRWS1Q4?=
 =?utf-8?B?NEQwMlI0RVNBOXBKUmlTNlRYZEt4cktyd045dWFzcnpwcFBxYjZyWUV1UEFU?=
 =?utf-8?B?c0lxcFFzMmJCLzVjM3dCSGJjY2x4Y282V0s5ZWdxUTh0NWlyc1BLS0p0eDUv?=
 =?utf-8?B?N0QxSSs4SUk2Q0Y0OTlWZSthWEtqMXNYUkkvTTVKRURlRTJPY09sVUMzMFZX?=
 =?utf-8?B?RURSU1EyaEZPamlSYkxwSU5yZDdFelJJbWFMMnR3S1NkRnZMeG5KUmRpZHQy?=
 =?utf-8?B?cTZISVBjVldId21vcldFUmNxNHNsTjBTZ1c2WXJSWFRhb0dDMGJ6d1lYTDJP?=
 =?utf-8?B?cEg5ck4yK1BjVXhNTWpUcmFwTUhLbzJ4eVJGZll5WGszZmRPcTFHMkxOdk9O?=
 =?utf-8?B?ZlYxNFJ0QTRKTjFSY3VtTFZWcklMTktGaGM3NUJ0TTliQXArUWk1cVhKdjlJ?=
 =?utf-8?B?elY2OHpQZDFqMit4ZmZSd3NIZGV1bHd6SksyekhTampXaEIrSVl3NUlzaks5?=
 =?utf-8?B?aFMwSUY3TXJCeWcwZ08zRFBlQk5pb091VHQrYVpTS3NGa3FoUk8yVmhaaDQy?=
 =?utf-8?B?eFB3STZGWkFqbmxCWTRjWWo0U3VCQVZFWGZtRVowMmZNKzhQOWtmdmxHQjZZ?=
 =?utf-8?B?aUs0Tk5kbHpNVGUwbDBvYTE2RkN0WnN2OUZmb2s0Rlc5eHdEb01mQjFLa2E0?=
 =?utf-8?B?RjBhUExnbVlYdzFVMVJWenBjT081MlptakQ4bU1HSWZWSlVuaEZ4ZFJUV3N3?=
 =?utf-8?Q?QuZcEkRcwYLVm/t7DE?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 08b632cc-982a-4e89-9a21-08df5095c7ec
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:00:34.5789
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m6fHlVb5KQ7AyfL4aKWytu1SaaZoX+C5ZkuuipmkKEjhGPyVc5u3uLe7Vr0bEvIg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSAPR12MB520039
X-Stat-Signature: 3ubdrxoe8ysc4ndgpynm9pcrf8ebsres
X-Rspamd-Queue-Id: D38D7140012
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796230848-339706
X-HE-Meta: U2FsdGVkX1/XnVk7EvFjO9JQKdbzULWUE6pJlS3UxJaH0Zgr2CJJMeuSVuraAEA+SXgtBeEf0J7Q4VeZLr2E9Su6nJVeDsFmjGVxCLPWi4yQ2iCMSMkAhQ+uiYjbP8hH1ZR/Uw3FL/L9Fsb7PgQ4dKsMcnu+Su9qL/d5cM9Ci9j2jomiRTypr3haapxGWk8YAXtrMzqn5s9qHYTDZT6GaG0nbjtksp73lEoBzzGVJGMDLZQ3mGd/szI71rou8w9HSzPKu4EEtUcBOYFsu1vvB3HzvIl346WQ/NkGParBQiB1g6pAG+rg0QHi1Q55ZBQDsSZidJ+4PNREmKlj3ZPY0qcATIQZrmOKHw+VxXWgyqa+pkV/JUWjMFwegnuejekhymYFJEI7HDJgu6lXeFu5au9AD6LQRd54AxHQfZVSle/PCEMIBpfzUWT7Wiky2s+xIw+1u/60C//eHmlQnqRT1bld+slIXhtJTggVbGzU4kbzNK1Cvz9xAPnRzSvttfqBGfjv1iq0gg95zqzx+dtLV+Pdg4L8aJJqQbkLw8jthIF2bQ9ZsQ35aTmus+ojZc7LeHg6Kd+RyNbYXpW3dYNP0ZDKrQdEzL9zNf1tMs9EhTguHQ2PPqZ0ncVlrGt5xgZhneTsHTVGula843lEPbBZERpnKCSw7z2djUQ7513Mx7q/7MlsPteGB2o1dHJso9ZDYR/Lo6wCv6ym67+pmqV1cquH7uXBTr86c8uAkVvmrYrobVUO9kL6yEIKa++3m/oDFD2cvor1NdnDf36VBJk9/yb/wgCx0VH30Plc3X4ecsVDq1n0W+I0rRdko1UQ0GHcHMYybUaW0LW7GdwU/iFzIbhUeOWOZbrdesMRKP8TQ1QVu0VYmgmZJhmm+zM/5NsWrj+lzq4tGif1zxecP01Hqz3aVYCgt6uhOYqZql4obpamdYl7P+Df+xaKeQ8ohViULRCMk72bcNsMIZwPqfa
 wk8mzSUL
 TOpdz+hnNL5F2qsnB/WZwpju/1FjMvsaOlst4tk6il6dkNv3gfFAoCVm+sQT7CNNHYi6MSwDip8M/HJQxI6XONtsLPVMnJ2rAKwAcx8Rm4rzih4769qf3cYn9nsxS77XqkLcYdwrISFHDX1qIf5y6hLaTfVJsiqFmJl/ZtHeX9qccQkijvrHEvv5n29VGRsugqCNYzZg3vVhAcv8L7D+W7WJUMFPg8wW7tubOZxxzH19DmTIEs4BLhLAKaE5XdTMLvpdsqLTI1uNqq/DRrHhA8nbZOe9J13tOC4QFo7uQzxX4bzC/qVhaeyAc1VPQ4FKwabl2CbGFjryL3i8VVfQDC3J74zkYPaDXBQhtF/jlPhQUAzlz+od91HexEv6Mzk66mUn8hGJgiM20YcBjGQQRlOpen7NsS3q6vCgxtn2my1iCbY9QtjrV92rfAYvNPF3Sq5vML0KGdOmPb2HBd2zP/VhDurHcDeLaImbovokv8b6kI8DOyQhuzcZpOPi8SkSPBx4ZV9O18TNt3xwwtx4JRn7mgmxOSz6Ijtx+gseNI20rrf6+ky94fTzIr8V+IzRazL7fLSiRbkRA/DbAHup18OtujxJWlCI48JDfYoV/inoRQ6koUMyyVzR7SRM/a8DV5zU/sSUASbdj14BzBigs0Ewa7Umnynp+51if29UoNxabGLu0/YZB5y7SBAA+RZMMtMdhZNiw64UMZxx7gTIKQM7SWIr/96nFenvzLPL6N96/+ws/N1mSWkCyOeM/iG1UPn5Ku3GcHj7/ONNbrglskza2qAwP2ZKk4Ha2TcUqtSw43+sJkF1a5Px4ZMkuQL5W9ptb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun Nov 29, 2026 at 5:07 AM EST, David Hildenbrand (Arm) wrote:
> KSM can add page table mappings to an unmapped folio while it is locked
> and getting migrated. While that is completely inconsistent with

The first sentence is confusing, since I read it as if KSM adds mappings
while holding the folio lock.

How about ?

KSM can add page table mappings to a folio that the migration code has
locked and unmapped.

> everything else in MM and should be reworked, changing that is a bigger
> task.
>
> When ksmd establishes a new page table mapping, it holds a reference on
> the KSM folio from stable_tree_search() to stable_tree_append(), and
> relies on migration to back off due to the raised reference. However,
> __migrate_folio() considers the mapcount as well, assuming that it is
> simply 0. A mapping that goes away after the mapcount is read and before
> the refcount is read can hide ksmd's reference:
>
>                                          refcount  mapcount
>     unmapped, held by migration and ksmd        2         0
>     replace_page()                              3         1
>       expected_count =3D mapcount + 1 =3D 2
>     write fault, COW                            2         0
>       folio_ref_count() =3D=3D expected_count
>
> Consequently, folio_migrate_ksm() clears the stable node of the old
> folio, crashing ksmd when dereferencing a NULL pointer.
>
> Let's fix it for now by not considering page table mappings in
> __migrate_folio().
>
> This has medium urgency, as ksmd can crash due to a NULL pointer
> dereference, although the race should be very hard to hit.
>
> Fixes: 86ebd50224c0 ("mm: add folio_expected_ref_count() for reference co=
unt calculation")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  include/linux/mm.h | 62 ++++++++++++++++++++++++++++++++++--------------=
------
>  mm/migrate.c       |  2 +-
>  2 files changed, 40 insertions(+), 24 deletions(-)
>
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index d09173a94e9cd..a8cb634a227d3 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -3212,6 +3212,42 @@ static inline bool folio_maybe_mapped_shared(struc=
t folio *folio)
>  	return test_bit(FOLIO_MM_IDS_SHARED_BITNUM, &folio->_mm_ids);
>  }
> =20
> +/**
> + * folio_expected_unmapped_ref_count - expected refcount ignoring page t=
able
> + *				       mappings
> + * @folio: the folio
> + *
> + * Like folio_expected_ref_count(), but without references from page tab=
le
> + * mappings: any page table mapping will be detected as an unexpected re=
ference.
> + *
> + * Returns: the expected folio refcount, excluding page table mappings.
> + */
> +static inline int folio_expected_unmapped_ref_count(const struct folio *=
folio)
> +{
> +	const int order =3D folio_order(folio);
> +	int ref_count =3D 0;
> +
> +	if (WARN_ON_ONCE(page_has_type(&folio->page) && !folio_test_hugetlb(fol=
io)))
> +		return 0;
> +
> +	/* One reference per page from the swapcache. */
> +	ref_count +=3D folio_test_swapcache(folio) << order;
> +
> +	if (!folio_test_anon(folio)) {
> +		/*
> +		 * One reference per page from the pagecache.
> +		 * Use data_race() since folio might not be locked.
> +		 */
> +		ref_count +=3D !!data_race(folio->mapping) << order;
> +		/*
> +		 * One reference from filesystem private data.
> +		 */
> +		ref_count +=3D folio_has_attached_private(folio);
> +	}
> +
> +	return ref_count;
> +}
> +
>  /**
>   * folio_expected_ref_count - calculate the expected folio refcount
>   * @folio: the folio
> @@ -3226,7 +3262,8 @@ static inline bool folio_maybe_mapped_shared(struct=
 folio *folio)
>   * the LRU cache does not apply.
>   *
>   * Calling this function on an unmapped folio -- !folio_mapped() -- that=
 is
> - * locked will return a stable result.
> + * locked will return a stable result, unless it is a KSM folio: KSM can=
 map
> + * these without the folio lock.
>   *
>   * Calling this function on a mapped folio will not result in a stable r=
esult,
>   * because nothing stops additional page table mappings from coming (e.g=
.,
> @@ -3247,29 +3284,8 @@ static inline bool folio_maybe_mapped_shared(struc=
t folio *folio)
>   */
>  static inline int folio_expected_ref_count(const struct folio *folio)
>  {
> -	const int order =3D folio_order(folio);
> -	int ref_count =3D 0;
> -
> -	if (WARN_ON_ONCE(page_has_type(&folio->page) && !folio_test_hugetlb(fol=
io)))
> -		return 0;
> -
> -	/* One reference per page from the swapcache. */
> -	ref_count +=3D folio_test_swapcache(folio) << order;
> -
> -	if (!folio_test_anon(folio)) {
> -		/*
> -		 * One reference per page from the pagecache.
> -		 * Use data_race() since folio might not be locked.
> -		 */
> -		ref_count +=3D !!data_race(folio->mapping) << order;
> -		/*
> -		 * One reference from filesystem private data.
> -		 */
> -		ref_count +=3D folio_has_attached_private(folio);
> -	}
> -
>  	/* One reference per page table mapping. */
> -	return ref_count + folio_mapcount(folio);
> +	return folio_expected_unmapped_ref_count(folio) + folio_mapcount(folio)=
;
>  }
> =20
>  #ifndef HAVE_ARCH_MAKE_FOLIO_ACCESSIBLE
> diff --git a/mm/migrate.c b/mm/migrate.c
> index bae9b801d7fb2..fbe12c4cd8abd 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -914,7 +914,7 @@ static int __migrate_folio(struct address_space *mapp=
ing, struct folio *dst,
>  			   struct folio *src, void *src_private,
>  			   enum migrate_mode mode)
>  {
> -	int rc, expected_count =3D folio_expected_ref_count(src) + 1;
> +	int rc, expected_count =3D folio_expected_unmapped_ref_count(src) + 1;
> =20
>  	/* Check whether src does not have extra refs before we do more work */
>  	if (folio_ref_count(src) !=3D expected_count)

Sigh, another special case to clean up later. Anyway,

Reviewed-by: Zi Yan <ziy@nvidia.com>


--=20
Best Regards,
Yan, Zi


