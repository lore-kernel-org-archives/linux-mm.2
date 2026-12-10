Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 862C9606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 22:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=barZV5ZC
Received: by kanga.kvack.org (Postfix)
	id 95E966B099E; Thu, 10 Dec 2026 17:01:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 936E76B099F; Thu, 10 Dec 2026 17:01:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 825B96B09A0; Thu, 10 Dec 2026 17:01:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1B5026B099E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:01:11 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8EAB9C0895
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:01:10 +0000 (UTC)
X-FDA: 85529444700.01.80D5CD3
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013052.outbound.protection.outlook.com [40.107.201.52])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8AAC7C0015
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:01:07 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=barZV5ZC;
	spf=pass (imf22.hostedemail.com: domain of fenghuay@nvidia.com designates 40.107.201.52 as permitted sender) smtp.mailfrom=fenghuay@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796940067;
	b=iKdwqAYeC4kyLV+YGquyo4utEzsYQ7j1iJB1qrR7B/JbmkcTUspp0rzoeikN1o4aTbB7C4
	PSf8RfnKotGLPSaAtkOjZLDdalWYrs5BVKiNtwGalRYbZrrLIgq/Vk5Jtwj2YvXl+R64/e
	7WQ6l+JjES2csY7+uFD4xhchoYzp50c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796940067;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8/9sXQBJG1tRqpN2Ui+3F+YlfpmMcD+f9YSfiq8eb1E=;
	b=1Wu+mp5LmbmH/w1FkH6XkPmrrd1aNpEflwEQRGewh0zW3TtJYqNhB9j7BjFD6tCFHgt1tR
	5/Ly9LToaLXizS8CQp6lhq+pVjSTj4soR0GWn9mNB5FeCwhdUwtv7TIOcM9kBaJ/BYyGQb
	qqHglJMecP3e4aNWFJ3ujWSxFpi4/a8=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=barZV5ZC;
	spf=pass (imf22.hostedemail.com: domain of fenghuay@nvidia.com designates 40.107.201.52 as permitted sender) smtp.mailfrom=fenghuay@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ut5Err4d549lQek9TaScVym6OCLERTh3GbDwRD3s1wm9rZgnNRKDmoHmH5oK9XuYTAbE+5Dm2EhN/q8ZhviiS4SEm7quhFxlwS2J1pJEIkor8BrT6BVbmtTDZXGYHzxJVliBawQ4hefPsyot5lbZbf4oEv4FPyldt7s5lTQ0lX2CE/2R0dmgAiemohSajfHjxF2VlnGZfpk3GWddRPcgbfekvwUn5vu1PYhHHnwSJPxwqKmFmmBsKoRm7rrPXAHdabc9i6MXq0jLEylesCUNM1P0aJ9g1FlBM8az4/lyd/xIRsE2hwOo/wVspZS2wPee/FjAF+JDZ8e3S2mQKZLYZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8/9sXQBJG1tRqpN2Ui+3F+YlfpmMcD+f9YSfiq8eb1E=;
 b=STaeYBN109XU/+GH8oxAQxOMYjxldKGLH05kz1NfFW5T4nTS8KsEF+qrfynDx8B7ddlX+ll5pPrkXscK7BfvblpNj2ltLRYh8HyIw45iFCybnsY4o5fg40rwgUe7eYoTZIscFbsArY5v5tc9MAceVzaw9h1bcd9DBNVaxvVQCzdaowdWQKCLRW4Z7LMf6tKUTNk10i9K9rzJaYoMWW2UBbXzJgiewapyQrFiMXB4syF4NlbVttre0URPzssbyRpcE+jwjHRXW1zmzPOZOHkdSlAvBn/ZLZNu7wunC6hx9c/k2p8piyOXmO8TKCtct/G5Zly0hN80OujCpfEhVGfdVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8/9sXQBJG1tRqpN2Ui+3F+YlfpmMcD+f9YSfiq8eb1E=;
 b=barZV5ZC6Q1NrkDcZ1JOkkwSxHdp37/5ETEUHP1mPodspILwZRzHcRWGDNyRHJ4O9KwLcWtWiea+OAuN91Bx4MT2Hq/eznf4XhkcGaSzQohdXERc1BUGUtJHieTRNbo/YElUOf/pK8JN4iL5gqQUK2own7qpvjBU9oFoDbNVW0I/J7+ApfnwfBt0ipAtbBkoroZbeokAaGH9RkfF0yBUvj/cGJaoPUryV2aQSMYUfmEgkuAqFHChnRqY4A/1/BdAxmax9e5QdPNw2hStsEyvtrSyz68DIlRRZ00wsjDCGDGLcXfUPLF3DWvueclKvlhdfLWd9Z/6iyX9H1VED6iQQg==
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by MW4PR12MB7440.namprd12.prod.outlook.com (2603:10b6:303:223::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 22:01:02 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 22:01:02 +0000
Message-ID: <2b83a2c2-4814-4d9b-bc9d-54b43faaacba@nvidia.com>
Date: Thu, 10 Dec 2026 14:00:59 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] fork,arm,x86,fs/resctrl: Fix stale resource group
 assignment vs copy_process()
To: Reinette Chatre <reinette.chatre@intel.com>, kees@kernel.org,
 mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, david@kernel.org, ljs@kernel.org,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, surenb@google.com,
 mhocko@suse.com, tony.luck@intel.com, ben.horgan@arm.com, bp@alien8.de,
 tglx@linutronix.de, Dave Hansen <dave.hansen@linux.intel.com>,
 Dave.Martin@arm.com, james.morse@arm.com, babu.moger@amd.com,
 fustini@kernel.org, jedrzej.wasiukiewicz@intel.com
Cc: peternewman@google.com, yu.c.chen@intel.com, x86@kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, patches@lists.linux.dev
References: <cover.1796411500.git.reinette.chatre@intel.com>
 <a157cbf2e2db3ef6a1d81e99395845b4c96681b7.1796411500.git.reinette.chatre@intel.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <a157cbf2e2db3ef6a1d81e99395845b4c96681b7.1796411500.git.reinette.chatre@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BYAPR05CA0001.namprd05.prod.outlook.com
 (2603:10b6:a03:74::41) To DS4PR12MB033229.namprd12.prod.outlook.com
 (2603:10b6:8:50c::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|MW4PR12MB7440:EE_
X-MS-Office365-Filtering-Correlation-Id: 8cd05141-03ae-4944-2c0c-08df5709147d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|4143699003|11063799006|22082099003|18002099003|921020|261026121527099003|56012099006|261021121427099003|261028144727099003|261026140227099003|261102123227099003|10067099003|261022105027099003|261009223027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	HWQKsbvjbAMJjnK/iGRGArAuTy6iBTMgSUEP8naD+DkOnkXvNkgsNgdGtFx+QukE4Mah6sR1Bqbhpfdb/icd4DWF2FVoHTUFS6z0kmnPOUfvVKdgyRFBwJuyvu3OtUdE8TfXIqqAAARee+h7Nik6T+JHAldR2kD2MEIlieLygzzsYf6mKXjfqxjK3+/IWWrLctTRx+vhDSjrEb/e2EmwUsw5apirq8//mf9iSTxXLkR6vK29TW3gY1mu+WEbPc4VRxhbJoSnr/1dYPlgYEmTZ+q+p7CRRDCK0ya4f29lZsUVu7gbxpR9tI3V8dKvEnVdaNUcnYU3yr0Zqmyj4wEU/BMTVXPVrlqLIY76IGPBxGHWia6Cm6SbNX4C3pZy0a2oUkXJTtfKWcuoqGmsLOUswvuDu/NRnLvLYjNCwvCXUjgQWlyB9zGgtAYF4L4xBlx7wxp8v2ALHSBqphwYnnnLGhUbgYq+zcsEb3n87uosXl552XvEr1HT1ErphnVlg4RV/BjrK6onb57mB63ylmJZM6k9Onl/dqbyA2Otfg05/mBuD/xVYhfBVv2Bl/v9Gn331GH8yW+S8IqMEH1ctBJLwwW2u0sf7LaErJtk7Y4VirQ8AODeJinaLk0F79dNqcNL3l1+tg/lArm+pyWkRBy1Z0FktN4rdikTRu5LehsitKOAU7aNilNZt6n3CBmjAEH42Ws65U6bDf1zp+GO2OKb7w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(11063799006)(22082099003)(18002099003)(921020)(261026121527099003)(56012099006)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(10067099003)(261022105027099003)(261009223027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NnNwVytGeEQvSUVqNTZ5M3V0NG1PcTl5L1NkbjJTeUEvSTlRM1JXcFNWRVNY?=
 =?utf-8?B?S2laN3BRUGFLdTYwakhkcGJFVHpqTXBEUXdtN0VleDZ3TU4va0xTc3JyUWg2?=
 =?utf-8?B?UjhUVy9zYTdhb09KNzJZZjQ5R00xaGZuQm1mR1NHWmFiSFVEM09SbGVyZ3o5?=
 =?utf-8?B?QXpxOUFiRUFCUFE5SS9VVmlsWlRCUndwYk9iRGptaDdqTndHNWY2VEQySjRs?=
 =?utf-8?B?L3h5c1lkSXpXaHNOY05sWFd0SWlOMExOVncwNUw0bDZiL3hsQk9tUnh1Vmpv?=
 =?utf-8?B?TlFocjVybVZYdGc5Q01lTDl2UU1LbGhKM2hteHFZU1BIV1RhN3J2VVVYc3Bm?=
 =?utf-8?B?SGNaV1dmc3Qrc1dBeW5lOHhZNUFlbVo2RExCRER5WXY3ZUZaQVhTcGV5VU1n?=
 =?utf-8?B?RnpVZXdvL1BUVmp0cFNiMmVrT1hIS0wxL08xWldKd3ovU21xUzgwV0IwYTRX?=
 =?utf-8?B?K2RibWpva3UzcnpyYldUa29ZTk1BdHRJTnB6aTdoQkF0MHJrOCtyZWoxeitn?=
 =?utf-8?B?MkRZa3RQMmRpUmlHR1c4Tm80TWp0RjRseDJGdE5IWTZGM0VKR2FjU000emxC?=
 =?utf-8?B?MkJJekJYQmZpOUtiUWYzNkw2V1JzbUoySG82WVNOZTFTakZhME03bXpqOVRa?=
 =?utf-8?B?cnd5cW1KeklTdHN5MzRYWjJtakJvbjZ5VGJrbFJkcHVHWXJTUUEwbTJDTHY5?=
 =?utf-8?B?dlBhYWg0ck9HSE02S0hqZWU4Z01lNlJXRG52b09BcnB0NFNWQlMxU1JoWXIy?=
 =?utf-8?B?YkxzczZEcTNwQXZGemFJTUhTTHFhMk0xNlZUR3NVb2V3SHlJQTJ3ZDhRdG1L?=
 =?utf-8?B?dDR1MUVLMjR0cFAydmUzZ3lQSVVlVTFGeHRCYjZvOTRPR2FOVjA5RTZ5L3FZ?=
 =?utf-8?B?SEt3OGNVWktadjA0SDdicTdxWjdDUFlNdXVZQlZzcUNrVEVHbjNyVGx3dXlI?=
 =?utf-8?B?L09Kbmg4NGx4UytMRkVWdGE5dkZFQjFEMzRWN0g1SFhsa01wK05UM25hUGp4?=
 =?utf-8?B?dng4UFlxaVZzVEw0N21CYUN2QS80VHRnaGRNYnZmMUMwNEJSRFo4ajBHWXAy?=
 =?utf-8?B?eHRldVllSklNcjBLZ1ZpUHRubFhyUzRkZDJINzFCTnpJQkVma1N3SVdMc3ZJ?=
 =?utf-8?B?OHVpajZPMVJFTDBVQVVBMkpjd3IvbFZqRy9vb041MXUvNHBydjEwZTFNTGtl?=
 =?utf-8?B?T3FpVUZ6dzdMMEVRb0dobk8yNnBIT3RxT0pTaFMwdXFZRTkxVWdEeG9oM0N3?=
 =?utf-8?B?UFZkZFZtSVJFY1ZySGFjVVV4SFMzcy8xMElTbUE3eGlvV2JvZ3ZTb2tMRlVU?=
 =?utf-8?B?VW5VekdVODJFcy9zb1E5MjNsK0h2TkVKa2xBbU5qa3gzY0o4Z2M3UlBCVVFv?=
 =?utf-8?B?ZS9kb2tPOU1qNHd2WXpuN0I4OEJrTU5VQXp2aHBMUDJsQ0R5UkJFK2UzSlh4?=
 =?utf-8?B?dGdKcHJmQjVVQWV3SGlWdVhlRkNlODZxYnRZUlpSdHRKRm5rUzFuaHdhWnRL?=
 =?utf-8?B?b0hMOWQraFYxcEx6ZlhMbnFSdTIzYUlacG8zbUVoMnVWb3krMGxmVVExbzlW?=
 =?utf-8?B?UE5xaXNRMlJpdnFWVnZzaWwwSzVjeWZrdkRXNEdGNWdDdWJQMWZtbzRYR0Z5?=
 =?utf-8?B?RFVMVU9GZ09hcEtwQzU1cHNGMDI4NDJsUmc4R3gxVW8rdDM1eDBGWk5kaU92?=
 =?utf-8?B?amRuTGFUaU8xVm9obU80aG5ydWkyRTJDN2d5RjdxT3FWT1hTOERtL1RkTDQv?=
 =?utf-8?B?MnFqNWMxcFNXZll6MFgwRFBSdUF4d2h5L2Y4Uml0RWNIenBCb0lhdGwxeCty?=
 =?utf-8?B?U0ttTU1TS0k4T2p4ay8rVXNRcFBkRXc5SjBWUW1PdGFpMGhuN3lha1NCU2dq?=
 =?utf-8?B?RUx1dUR4bDh0aURTdWxHd1dGRFFmdCt4MjNvU3NPYmQ3QW9YcW5wTWlJVjg2?=
 =?utf-8?B?OGphZ1lhM0R2cGJHMnpXTGthZVJXRnBZNjhwOENYNklKWWw4eDR2Vnc3SUJl?=
 =?utf-8?B?cFB6cUdPTmxqcmFwaGtJVGdETkRPblFlTjhJUW1vUDd2WEwzWkJjWmw5THBa?=
 =?utf-8?B?a2tqMXBEOFVSWERLMHl6Q052aEx5WjljZHc0aldzcmt3ay85OUdDWGg3KzQ0?=
 =?utf-8?B?YXNhRjRKZnhrTG94Wnc1NTBOODUyRjd6elpCVk1OU3pQZW9Rd1pmdnNQMnFB?=
 =?utf-8?B?YmxGSjlOaGZFdDJsVjlraElqN25kY1lod2NXRHBOVVpkV1VTRnJnZkc0WWJm?=
 =?utf-8?B?dmZpMWRMMkIreU1ITmk0b0JCUTdEUkVPb3NmRXR1YlVZMVVrZm9Wa0lpWW5Z?=
 =?utf-8?B?cEFSbDQ1RHd5dUdJNzBwVnVpSzdOUzN1b1ZZNUUxYUJLVnNGZ015dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8cd05141-03ae-4944-2c0c-08df5709147d
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:01:02.1030
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mbqergDYarnV531g/SJ+/IrNfvdbQqJzpxlN8Q4MvtBI+J/y7rSarHpkV/lC0+PrIgTIBnNSAzYa72CXASjghA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7440
X-Stat-Signature: b5567ugu39ptnrkzuj3xruyorzku5qof
X-Rspam-User:
X-Rspamd-Queue-Id: 8AAC7C0015
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796940067-914264
X-HE-Meta: U2FsdGVkX18evvfuAnrs8heZd6Zf+edJj/uAYTLoOscERpx0uzM+hwXqzmXTclFiock1xuH9YpR7a/faf2S5aeRowKtyLzMELBRfvKbwYFjDn/7nYW3Rte6qNnG7uLgnJTPIKa8E80oBha3DvjX+tltPNmgDX7hpksqXeF/tKw1xRtwzLDMJPjjOLSEcz7TnLx/NiGotNTXdKG7C1AbkG+ukAk5H8CfCNUSctxXEJba4dRD0eFFiExFs8R9ETSgjCvepUQseQ0pQndH993hT2Sp7CQZEkQ81ohr5wirktgT+vH3slwHGIpUMmTHZsGz21BAKiuBJ4730wGHEyAXXNMwowVmi8PtQtTV2Z+6auYIbOvlLl36El/V+lWFxIkSP3LFyaraHe3zaKsiTjHnUIUpQiCE/Tswqp7jRBymvwugG+SWhMH54IMJwL0sZEg4uCbgcLREVET0AEWjewUuxsNKC5ahi2+23EDtCMQnOJkUjrzYmxyxnjtFdl65tD2UyyqtUcHPczX5fOyp39hKLvRrwBakXNU1o8lV1SM8XZgGn9L8JEIeusEOQMf0ALiRM9Er/zR9VmHdMC9ceglbSvrjAsuu3dEngMry0xLmDbZElZnZfxy56CERQ2CfzaPRsDoNfh8+2WYyVSJshlKlKbeXhf+hCRM+D0YBLvkegtMKISANuLhel+tDHnNFnDfh+/PRiKJvty/tGf9aXLl3Tyi2K5IA2Dl0MMsakjcViL1+7KyvtR0f7ltAbKXwP+dhciNBAQ+Ynrwehcar2nqnOhe7MlmhMH25tXHaTN3wJfA/oYB9ZUJ67qooHwyefU7tY9W67B0IRbnXOJJRdWkgssnLwj5d/FLSWD1HxDBuKlDrzsNJ+4XEe/0JrnkkTPM6+hky5nWn7LFd2EQ4VvpgrjAAGSMSVyPftSog8x2fp2l0fh32p51AbRk8GkV5zQhlO/Abfa2KXwfVhIQ5dE8O
 qAmZljrc
 gKF9t/T4IjW2H1IUcLE54aVV1uWQNImBOONWqXoqCK0JqCVJUYUmGI0o1X/VfNu1MvbAdHxluCCGF1EcpjvFbATPGMxNgiMvEzR+Zee4vO5848iIgy91moA3eqVNWST6AN5MA9HCxTd+SRQX33FQjS/QGbr84BbARazYCMBJcOuo2hSJt4Yh3yN4hHuvrnmSV/qu3aETMC0Dya9GMOGeWZwKlcsfCuoCsQ4JhrHFpAu+SAs/VULKzdZ58kWLx2G6RmnawbCI7uNIp8QETihucAnB3zVPqsQiyOnT012cfEbXCehUHKmDNBr9wY8ysxRjCRiAZtzN5EOQZAvNZ1WyShN1BNVIiW3AWH/uCJp0hWz6GKIIo5kWM2n5jmOJkQnXBVeJ8GxqBV/fkoTrt/d4IaRJF2wvj2CbS0XtaXGQR8N8dE52J8yMcmgVpoD9wzfiRQGu+eynCVWaJzLRvBxefoeKjVKg5SmbspnoGrClP3Tpowwj1AfQgDqeOXYABjVs6cETwHZKdY0ow2QPRqbUG8bLD1HBnhoQ5x1e4WG7NNTcBJx0BRHqJe2O7IAORPJUcvrb3yzr2GyjkI10jY5gD9bFjNcodtC5fJpP5MnWy4Mtb2r1DNCBOO38AbdWmHPqvnapjgBcUeFFS8ADckeOC7elf9yKDoTvyVYDmTcclwoVmW2eqJTb5/jsscOtmlFtp2GtSXeiVCPEoiwU3veoNp7Zq6UHVD3JlbuzmAIaj8UxLToB8IP/GqPTe149Vwg1eh6N6gA6R+QRfoGZSEQ86cUqTAfmFO7I3nTPzEamDZpHIXkqjGWOE1dAjkw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Reinette,

On 12/4/26 11:15, Reinette Chatre wrote:
> During fork a task's CLOSID and RMID are copied into the new task by
> dup_task_struct(), early in copy_process() without holding tasklist_lock
> or any lock that resctrl takes. The new task becomes visible to a walk of
> the task list later in copy_process(), after it is linked onto the task
> list while the tasklist_lock is held for write.
> 
> Removing a resource group moves all of its tasks to another group by
> walking the task list while holding the tasklist_lock for read, and then
> frees the CLOSID and RMID of the removed group. A task that copies its
> parent's CLOSID and RMID before the walk reaches the parent is missed by
> the walk: it is not on the task list yet, and it cannot get there while
> the walk holds the tasklist_lock. By the time it is added to the task list
> the CLOSID and RMID it was initialized with have been freed.
> 
>      CPU0                                CPU1
>      ====                                ====
> 
>    fork()
>      copy_process()
>        dup_task_struct()
>          /*
>           * New task inherits the
>           * parent's CLOSID and RMID.
>           */
>                                      rdtgroup_rmdir_{ctrl,mon}()
>                                        rdt_move_group_tasks()
>                                          read_lock(&tasklist_lock)
>                                          for_each_process_thread()
>                                            /*
>                                             * Parent is moved out of
>                                             * the group. New task is
>                                             * not on the task list
>                                             * and is not moved.
>                                             */
>        write_lock_irq(&tasklist_lock)
>          /* Waits for the walk. */
>                                          read_unlock(&tasklist_lock)
>        /* Lock acquired. */
>        list_add_tail_rcu(&p->tasks, ...)
>        write_unlock_irq(&tasklist_lock)
>                                        free_rmid()
>                                        closid_free() /* ctrl only */
> 
>      New task and every task it creates use the freed CLOSID and RMID.
>      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> 
> The new task and every task it goes on to create keep using a CLOSID
> and RMID that resctrl believes are unused. Once those identifiers are
> handed to a resource group created later, the strays appear in that
> group's tasks file, their memory accesses are counted in its monitoring
> data, and they are subject to its allocation policy, while the group
> intended for them does not control or monitor them.
> 
> Introduce resctrl_copy_process() to copy the parent's CLOSID and RMID
> into the new task from copy_process(), while the tasklist_lock is held
> for write. The walk holds the same lock for read for its full duration,
> so the new task is either already on the task list and assigned by the
> walk, or the copy happens after the walk completed and observes the
> parent's new resource group.
> 
> resctrl_copy_process() reads two values that some architectures store
> separately. __rdtgroup_move_task() assigns them with two stores while
> holding only rdtgroup_mutex, which resctrl_copy_process() cannot take,
> so those reads can fall between the two stores and leave the new task
> with the CLOSID of one resource group and the RMID of another. Assign
> them from __rdtgroup_move_task() while holding tasklist_lock for read
> as well, so that resctrl_copy_process() observes both as intended.
> 
> Add an architecture call to perform the copy because CLOSID and RMID are
> stored per architecture and cannot be read and written as independent
> values on all of them.
> 
> Fixes: f3cbeacaa06e ("x86/intel_rdt/cqm: Add rmdir support")
> Reported-by: Jedrzej Wasiukiewicz <jedrzej.wasiukiewicz@intel.com>
> Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
> Tested-by: Chen Yu <yu.c.chen@intel.com>
> ---
> Changes since RFC:
> - Make the MPAM resctrl_arch_copy_closid_rmid() a static inline in
>    include/linux/arm_mpam.h instead of an out-of-line function in
>    drivers/resctrl/mpam_resctrl.c. (Ben)
> - Drop the note to MPAM maintainers.
> - Add Chenyu's Tested-by tag.
> ---
>   arch/arm64/include/asm/mpam.h  |  6 ++++++
>   arch/x86/include/asm/resctrl.h |  7 +++++++
>   fs/resctrl/rdtgroup.c          | 21 +++++++++++++++++++++
>   include/linux/arm_mpam.h       |  8 ++++++++
>   include/linux/resctrl.h        | 28 ++++++++++++++++++++++++++++
>   kernel/fork.c                  |  3 +++
>   6 files changed, 73 insertions(+)
> 
> diff --git a/arch/arm64/include/asm/mpam.h b/arch/arm64/include/asm/mpam.h
> index 05aa71200f61..65b4677bd6fe 100644
> --- a/arch/arm64/include/asm/mpam.h
> +++ b/arch/arm64/include/asm/mpam.h
> @@ -62,6 +62,12 @@ static inline void mpam_set_task_partid_pmg(struct task_struct *tsk,
>   	WRITE_ONCE(task_thread_info(tsk)->mpam_partid_pmg, regval);
>   }
>   
> +static inline void mpam_copy_task_partid_pmg(struct task_struct *dst,
> +					     struct task_struct *src)
> +{
> +	WRITE_ONCE(task_thread_info(dst)->mpam_partid_pmg, mpam_get_regval(src));
> +}
> +
>   static inline void mpam_thread_switch(struct task_struct *tsk)
>   {
>   	u64 oldregval;
> diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
> index 8f6edcdcfd87..199ca9af0089 100644
> --- a/arch/x86/include/asm/resctrl.h
> +++ b/arch/x86/include/asm/resctrl.h
> @@ -153,6 +153,13 @@ static inline void resctrl_arch_set_closid_rmid(struct task_struct *tsk,
>   	WRITE_ONCE(tsk->rmid, rmid);
>   }
>   
> +static inline void resctrl_arch_copy_closid_rmid(struct task_struct *dst,
> +						 struct task_struct *src)
> +{
> +	WRITE_ONCE(dst->closid, READ_ONCE(src->closid));
> +	WRITE_ONCE(dst->rmid, READ_ONCE(src->rmid));
Is there a reason not to call resctrl_arch_set_closid_rmid() here?
	resctrl_arch_set_closid_rmid(dst, READ_ONCE(src->closid),
				     READ_ONCE(src->rmid));

Thanks.

-Fenghua

[SNIP]

