Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 127A3606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 10:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3ollYAmB
Received: by kanga.kvack.org (Postfix)
	id B3BC06B05C0; Fri, 18 Dec 2026 05:00:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AECF16B05C2; Fri, 18 Dec 2026 05:00:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B48B6B05C3; Fri, 18 Dec 2026 05:00:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D6AFB6B05C0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:00:38 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 50F4BC06EB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:00:38 +0000 (UTC)
X-FDA: 85556659356.19.C29CE3C
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011009.outbound.protection.outlook.com [52.101.52.9])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4601580013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:00:35 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=3ollYAmB;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf30.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.52.9 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797588035;
	b=AasIw3j7rAJOb2VGHtGaOZWx942w3cj2Dg+RXydQ6GBthFpSscFWDVphPSOVnabzbeGW9l
	HkliAShxk+A0sPnDdkXU5hCFnB49Xo4Q4FIpHvSnTDGuSF1OIvjaUPYG8cesiXRyU41iaw
	JAtCzXQBDIqNWAbPM3ENEZzrX4we1cM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797588035;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ViTTi7Xgup+ELMkqs0v35jL5h0E/qATrNh4I8sPDKMw=;
	b=yq0ZlBEDSiB8s2KNAnHiH79ngSrdyrn357eTONno7bMtADGEWxIFGaPcS9cpsRMH2UdwPo
	XF17+JWnicRWc5+z4O5XZXo6Eqovqzx4b4+TRV+R2p+qpVjQzFGQiN8NutSEf3mKJb+4xD
	3VeUoyx19dIQd4xEfTQcwb+VQwYMEm8=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=3ollYAmB;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf30.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.52.9 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ivVlbo6L5i2ooImnKXvPDPO6g6mNaJEUFXlHhTZusapYjEiSXWCQEVR1inxGx+qCQXZ+erM6qlfrXmJpxdo8PK6MfQNvPDaHV8xqrPW/ziK5VVyNYWa26OjCjTix+O8kFWIzAMSl419XHKIkl6UBBPlz4OKneJp9Cen/j/AAxyi4hd+IPcJNAiOA30uT7kVz2Awxfq0xGrSom4hgMHHbQq/3ZDLB7g3ZzRTqUZFmTvUBGcKwb0Ohrv+YINt2Tr3ybToWDPzA6MlB3g/LSIGHI84dpvYZR/0q7mb8G8QbObjsVSN+2rQ8kxmnB2QwCU/camkcJx2EBnUlBVQ7eZi+lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ViTTi7Xgup+ELMkqs0v35jL5h0E/qATrNh4I8sPDKMw=;
 b=bKFv0OD7XrDTLEjTf/cdd6Ejs+z7GuiIAU60FRiKg1clAPYIkuRc2LyJDtExQ4nzG9fl7W6nZgKZxztEaaZM6vZxqZv/UjhqT3reXDCijPC+MYt9Tzo6mhbfWlcLsw0A1QXg9AqZQn8prdWMXnPzi70EN7OYhOqAcUwDra2mEC+B1B6GShKTUgiRspkXP7UROD00ki5ih7TRiziZsaqkfItOXSV+RF7lkJa6ChQio0O0F07Pc4OKeMxN6WrB6r0BMXEkq+aMiBVN2BufEq6rgVX7ul8XeOOf0NUFb862nHugkRWxwvL3PvO7dKQSiZiqR5tWFexrp4sBmbQJMOQxDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ViTTi7Xgup+ELMkqs0v35jL5h0E/qATrNh4I8sPDKMw=;
 b=3ollYAmByEWhhUun8nqHK/N2C8RvQsFb0MPH9fbwyzU4L5Ch0FDhe+tKCRvTmKvAx6FUwQZZr1QDfg9Lc3JA+G6ns5YBF5TpoxgkQZZIZdm6WvoDRnvgFMFeCoyAObL38n2IhKpGYIo+cIiRaxS+Qr+wnhigOYmigrFetU2mzkU=
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by DM4PR12MB6303.namprd12.prod.outlook.com
 (2603:10b6:8:a3::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 10:00:27 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:00:27 +0000
Message-ID: <eb533c2a-001b-4675-bdb9-c253f7322eeb@amd.com>
Date: Fri, 18 Dec 2026 11:00:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/28] mm/gup: stop populating on a fatal signal
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FRYP281CA0007.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::17)
 To IA3SPR01MB72172.namprd12.prod.outlook.com (2603:10b6:208:715::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|DM4PR12MB6303:EE_
X-MS-Office365-Filtering-Correlation-Id: e9a170c6-5127-4816-2ef7-08df5cedbe01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|921020|261028144727099003|10067099003|261021123027099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	CN0tGJjWXl7vzdQzv+zbMOlnjG+t1KY2jwziuPY6fS9Ac3ka3J2sQa6lKSNT23/7okH1x/PFsk4ylr0H2lMzxunmTH6IY/oJf6HfiBC2CptenZfiV35SC0f82w3JpXvM2hHXSxQcBYW3o8I6mi0loro4VPpGsAcMm7zmNm7YR7QCT3kTgvJ5ctE62/V7R1Y87/K2DXpYFfCdCiWMX3byIkHkkp8u7YO3FNNvl/Rol2FbCdBVyVs95ZEJEuKhmWVupGulcjSRyvkG5ib6Gtpn8gv24VHoTQCEO9RG9xMR8MPLhMcqh0It26qP+pgrzgrfuFUNxSEkc1HffdfuzucHYma4V4RMGocf2JsKHqYJkBzBDmpcHpBVAGGIii4ZLOoA+Uw/2tOf4tEXJR+vRXo5I2b+Bj9w7bI9b9OxOagkw8nVAe+14H1Plf/f1GVHIUs1fhuEHQFi6Q86pQqXAHd5+eyyMskE9kvKo4NAbNF0raZ3MwgXGQV3Wyh1jAvyz+2qetxzW+tElpPN+uzktqQdBBo6JyfSX+jmIVG1nNbU47sOc+IuJgQRlwkPh4sLBTfJ0dCf7hZoQbz8ACKq/c+dbtjHPLPcjdfxvhi+FIlBe4MWgg8XtIpFwWc9F7u5SXqBGXN7g25EjnLDPcs+CBK2PKi5AQzygFa4MpM61Kz6MkVdost7YhSn/RcB8PMQDUVNucRlZRzrWqvUTedGn9w9dA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(921020)(261028144727099003)(10067099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?emNlR2NreUJSc1NkakRBTC92eC81elBTb3p4VVZHalpVaHY2WVFvcjYzdy9W?=
 =?utf-8?B?V0haZWswRzVRVmxOTUJOOTlmQUI4L1U0UjI1Q0hrYys4bDk0M0JzdFczYmVC?=
 =?utf-8?B?SzRweUhUOWxnNmk1TGE0cFFqQjlxRFAzRjUycC8wbFF1cEZmZWVqVmxTYlJF?=
 =?utf-8?B?L09nUGVJRTlsemgvMjIrQnA5MUxjMm13TVd5VzFwdW9Od0lLZlljNXlxdkhC?=
 =?utf-8?B?U1lkTGlMTHJLd0E4R0pabUNpdFlDZS8yUW5uWEhkMkp5bnNCZHZJdzYzOU4x?=
 =?utf-8?B?a0EyNjNReG1scTZkbEUyZnlWRG5yR1FFMGlEaVVMZTByVlRoR1dMYmJkT2pr?=
 =?utf-8?B?cDIzNk5uT2NWMXBzTEJuYmlqOWZyQlE0NGlac1l4cjdSbG1lZTFJR09HNXE5?=
 =?utf-8?B?SFRBSDVXSk9Wei9aUjFUa0pUalg4c2R5T3B6dE5VaUZtY2tZSXM2NndyV0Ra?=
 =?utf-8?B?d1RRRVJjZkhCYnQ2UTRPblRXajR2OE9BWDJXM2dhSkNGanJqeDZpYUc1bVJR?=
 =?utf-8?B?ZEdOaWpIUzZJVW9wb0F5eFY4ZWtTWlNONXBiMDMya3djRmlkdkU1UExJeTEy?=
 =?utf-8?B?aVVhOEZGbzNLdmx0Q3E5d25UZFA4Q0NGQThRSzhpTUVIWmM0VmluZnJyQ3Yx?=
 =?utf-8?B?MEJOWjVGZXhwWmFTUlVZTStFK2dzZm16R05YN2lvcEFPODh6NHdIdFFPRzRU?=
 =?utf-8?B?K0dKbnpSWENXUzNMZkN1dGs4R0QyY29oMW5VWktJblJIL3k0OEY3dkN6VUxE?=
 =?utf-8?B?NStOZDM5bGhYbituTmVqVlN0Z0pCbzBoQStDYXdlck5OUUg5cW8ySUZPRkJo?=
 =?utf-8?B?N1dTeWFjYjg3bi92Um9ib1FsYVczckRjejJteVBZTmtCOXAyRS9RaUQxKyt3?=
 =?utf-8?B?RU9lNCs0Q1BJTllSbTR2NkFIRFNkZHVySVc5bncyWVhIa0VlaXhjS1FZNkpG?=
 =?utf-8?B?Y2N4RE9hRTFZSVZJOEE1ZGdoait5c3lzSU9CNmtma0ZZaDZwbXdYcGNyRDgw?=
 =?utf-8?B?Z1dHbU8wejhFbmc0MlNyV1pydWpSVjBnclFrZjAwSVlab1crRDljUGtiVUd2?=
 =?utf-8?B?QUxLaVpTaGtRNmZ0Y2FaNUplYk5qVWlTSysxQVk4SVdNSUJrREVhN1hFRjBC?=
 =?utf-8?B?Y1RkTDI3bkJXcVJYaklOWEZnK002UStubndGdGlrYThNTEZCRHlQSEtMMWdk?=
 =?utf-8?B?UlF5cVpSYVRWVTZnOVd5emJRS3ZmUXhlY0NMTVRFbnR1czVIL1ZqNkJSZlU3?=
 =?utf-8?B?SkpTYjRmNDM2NTFDYnZaa2I2ZzZLR25NSkF2RFhQeUY3aExXYlREN3hWVURW?=
 =?utf-8?B?QUhGQzhlZVFkTFJXeWlpcldONS9sRWdIWmU2TVVEV0pQYUM4RUtTN2JteFFn?=
 =?utf-8?B?NzVLT2hVMUZlaVA0MnFPTW13WXE0ZmlyL2wyUkZlVExzR1hwejA2bURnMGQv?=
 =?utf-8?B?ZmRGOGFIaEFaeE9ETDRBcHgxTDFPNHdYc0t5YWxVblRxN21xK1JqL2ZGa3V2?=
 =?utf-8?B?Yld1WjZXeit4MjBGUmZmU25RN1N5cW83dUMzVlhvSmQ0VUdSVlp6RldtZkp2?=
 =?utf-8?B?U3N0L00rNFYyV1dYNGVwUHhHY2pBbUY0Tjd5K01DbXJ3T1l5b2o4L2FTeXVO?=
 =?utf-8?B?bU9HTUY1TnBSRnJ2alZuS0d6dlNlK093MEgxMy9IRHZ5M3BmaCtsTVZua1dY?=
 =?utf-8?B?dFgxMlovMkxkbnU0Mjh2ZlF6blo1T1RNN0hlbVlqNXJGOTVHRXRPVlhKOVRm?=
 =?utf-8?B?QzlNZTAySERIVWxLZGhzeHVGbldJQTcvV0NPcVNpNzVnSzhheEZobG54KzBk?=
 =?utf-8?B?NzNQdExob0NZQUFOYkcycDFjdTlDOSt2VmFGSE1DalQwYXU3RzlzYVdTSUhS?=
 =?utf-8?B?Y0tDdzNuK2hlNjBsTGlyQXY3UFZrUnZHQitLQ1RxZFgrQXJXakxkN1hBeEM1?=
 =?utf-8?B?UnY4cWI2S1VUa1dGWlNJQTk1WDZ0UEtPQ0VFM3FRVEliSW9tSDU3cmFZL1pJ?=
 =?utf-8?B?RGhIQWdkbWxKaXpDaGJHakdRTUFuODI1bmwrUWJCb2s5K2dFeXNqTDEwK2hj?=
 =?utf-8?B?UkpCK3hIdWNiK1c1bmJHS05sci9uM2FpMGRNcGsxcnRma0hCUDdMZXZWdVhG?=
 =?utf-8?B?aktMQ0piSVV0cUtuVzdsOE1MZER3Z2dueDIvQk5vbmpUS3ZwZDRZS1pWNTNw?=
 =?utf-8?B?a3A4M0IyS29zUnF2SmJ5MGJqZExuYW9KblUzWVEzbE5rNWtzRW9IbGF6OFFn?=
 =?utf-8?B?d2xOZGcxTm93Qzd5Y2NhcWd6a0QrRE1CWWZpeTQrT3hVejhPd1Z0ajRjOUZv?=
 =?utf-8?Q?sk9arAOt9RPHiZosj4?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9a170c6-5127-4816-2ef7-08df5cedbe01
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:00:27.5686
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vFhvEiIu/LMhL63s/ALGIuT/XVaJCkGqfsGoavNSisDL7AMfSnJt8gIGZqP5CShbWUWTkiQma0JJmXmCTghUSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6303
X-Stat-Signature: qkiipfark34aifbha4mtg3wyfn8e9nqn
X-Rspam-User:
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 4601580013
X-Rspamd-Server: rspam01
X-HE-Tag: 1797588035-713150
X-HE-Meta: U2FsdGVkX1/FrzOEIH6swLlrXw08w6pxz9razQkJIixijGZzAR4TqM69NOGSmJym7pDQUvuWCtwia4a7mG4OYOHhfLPr/hJPgGcAd9rcLx250KumRfKZF147hV/WzBttUxqG8WRP9zSkq8TSBRAB1Hr0TAp7s0sNzmnSGerzRfPjLbigDiYHVJ5CvLtadaoDBfkOsCh+ZHwesNqS15kDGYik62rMVsZ2Brgs0J5UCA1jvVfS2UOWzMT5Lx4d4E7nH4L+wZn7gcTT4DAWcdNlUSxk39v6jpCsiEsYkih2fq1C3h5KL4c9qSnBV2t+OUaPK20gAif7yUx32Uw+EcBBriXEN8n7YATYezVJ6trc8xtJqrEMG/yV7Q7wplNEdTPI3EoqrZNhEiDGInaRAQJnmhwxqlFZtN97Bl0Ns4VyzSzyBPee9Y1jACkvKnoGzqAefwrrgG7JaQnkiYFyG7I5tI4NWq723xCTo6WsLzQPLs6r1RyNkMz1g8EH36uEf+eVRht9h6/sBO9sd9Y3pyncY5adCijNFjrx/VXrqQF2fTdxet6qziUHWLg8bCXwX2MtIJH8bbD6iV0rcP9nd68GBoTh/LTyYoeXKCwynzhWxILjGtB0Xk/GyCShCFJ9Mzk3IJ0IXrALYrQ5ZudXaEIp64gGURLw9r0+6dCZYxJHbsBZmuM1radX1IXl4itmxkASWVUMFFZx9967BmzOZXJU7gVyF5Ggpq5SqGmnepQjnqDFyqW0CNpRpsG7FZ/OWg+XsZoi/tftZHIyL3II6PgjxIlv9FgzgF3Or3Mj47ZgEcvpVpB7WtX4sU3cCjuFqgr5NE9lhvmQYdXUP8blJH+ysUxx5Qd5+3VlMtnXB94HxuveM5KYlas/G/X1ECKQGCn21zSVtfgN7skI7fJsvzb4IdUxXz0EPDqxFtiy5QZhLSngeG0XUGze43EZv5ZtYfcUFlvc70MvWDWeRHvBqGG
 KVXEqKYH
 TWoF14fjocLq0MmJ8K6lsq1MGwdzafmJyT2W+jBtMVdFxZsaKO8SApNywo5Fy1UhkuFpl695HpbAuLZNL0CdayTG9XwaGdSUYTN5xEevxJc2HX3gecktznmY1988J+xTImStVooAjZqMo1XBRDI3WmGVlyHAyAFtOkUDpRR2uOmRSmJEjRb1HmOUQOfpDW5JcQnYMM6zCzkO6XBozx6XxYrHBR7zRoSKCYarEBpiO9zmdlr2WVg82/MuzkdqzzD2sC68e5xSPuIgWMcVxPSoaqw3ig0pdzYLwfthmcfmjaFNE3LNGsLe2suBsPm/BoBG4g68NivH8Vem4IaZKqVelpD99m/I0VI3n0aS0nhOGjWIzmHiPA84Cjo9POAV0mFpgHt99W/dC1Ao7qyxQ4aKcgScuTfE/s+DkbImHjzTJA41BLh/7Mmx6gz+FYrLbccMtAGfyaXNOhUk8SCN3dQGPmsQLaSf1whaFJx5P7Z2kRvCMlI72VKa/OUeOyHfrARdv3EkLIWnBSB/NuA7TdDu1jPbfvmTe2SohU8LtlMwjL0V35WNgZ72AsDBxxOHc4cNq8zdcbZqbZJVeqtXXvfGHSS9QXFkr11s7TmflzVvqdMkZEysPr6oMoqldWq9RdjdhdB6woKPfURNHz5BYa8lnbUBCzU8DLq2+Uh0AzpqZILBXRtPNBOJ4UP8mw/EXxdsQbzOxtCRnlFFOJjy53XUFxdF3uUOby6VhkSrWuzt+TNvlWsGeDCa5xG+9vBwmcOB0vaTSrAMlW4ko0kGHsw0M8e38z188SfyAnj6G4pW/EXZzmH6n6jqzBSc/dPiBRE7A5Sv3XKE19SWCpP8ZpZAxpGgTqA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> __mm_populate() ignores errors when populating if ignore_errors is set, and
> simply continues processing the next VMA.
>
> That includes -EINTR, which is returned on fatal signals. Consequently, a
> killed task continues with all remaining VMAs, getting -EINTR for each of
> them.
>
> Let's just stop on -EINTR even when ignoring errors.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Pankaj Gupta <pankaj.gupta@amd.com>

> ---
>   mm/gup.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/gup.c b/mm/gup.c
> index c7fa85a4e71df..39eb0eb01b67e 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -2069,7 +2069,7 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
>   		 */
>   		ret = populate_vma_page_range(vma, nstart, nend, &locked);
>   		if (ret < 0) {
> -			if (ignore_errors) {
> +			if (ignore_errors && ret != -EINTR) {
>   				ret = 0;
>   				continue;	/* continue at next VMA */
>   			}
>

