Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56C79606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QFQGh7SD
Received: by kanga.kvack.org (Postfix)
	id 1CC636B00EF; Mon, 14 Dec 2026 12:01:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 17DFD6B05B6; Mon, 14 Dec 2026 12:01:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01DC86B05B7; Mon, 14 Dec 2026 12:01:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BCA226B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:01:13 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C590E1C408B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:01:10 +0000 (UTC)
X-FDA: 85543203900.18.B4D8BD3
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011018.outbound.protection.outlook.com [52.101.52.18])
	by imf24.hostedemail.com (Postfix) with ESMTP id B2969180012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:01:07 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=QFQGh7SD;
	spf=pass (imf24.hostedemail.com: domain of Nathan.Lynch@amd.com designates 52.101.52.18 as permitted sender) smtp.mailfrom=Nathan.Lynch@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797267668;
	b=NT3ZwuPphaoQsoemoDBwM9XgqhJEVwC0vLJp2h0VuXTflqF+NnWokU4W45piAltXhUZFe2
	Xrz19kj96yOj7X77114tRmQngAubiyHw9JnfhbqCJZB9xzt4jGznhczbhRJxsmlP0xvAwh
	DS0mMxL06JmMT0uEFMSOr/P+bjXOBhc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797267668;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=boZyvP++xaqJhVr9/Y6HzMjCxvm8kfgwEon7SpvD1As=;
	b=oebpfV/gJEtHsOHH/4CZvXdHPso4D390u9w904EDnbY5cJLllZ4BB2khEoAnYkh8AvADkn
	sBoBZ+3DH9kw7awU/1iccJ68/c6W83bcDAjU2+oIhxspfKFcfl6flePKWKWGvFSuHm3/Dd
	S05kN9gqA/7I2I7itRHmMC5dpRFXa3c=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=QFQGh7SD;
	spf=pass (imf24.hostedemail.com: domain of Nathan.Lynch@amd.com designates 52.101.52.18 as permitted sender) smtp.mailfrom=Nathan.Lynch@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j9FAczKxdaSICDA/AuUlDQga9Hhqax5Awn/2mWC9VkhQGuKonxqWd/KPR7hkHAyeUMIvcRi7DpUybnvk25m2qCDycmH3ioyB2jFhAr7Q9QzTay7H/ML4/0VyEaGPL4jNJ2r4g+KKYjENE55a7zhr8q7lcKrN2BDhUWGbIEFV0PvFntzE9WbHh827ZfHg3ZYaAg87wD/ZNDIQF209nAkzEZaBGAj0ALfiWrIBqJYWOfdDYSYIH9GaDm1BCzGXpXuBVCJdxtkWrq53qfYT7XGn2AxGQxwOj/IK58M3QVWbdjygEl9g01KPPgkWEiCxqlQaDRyh022Nm6VxW6seLeO5KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=boZyvP++xaqJhVr9/Y6HzMjCxvm8kfgwEon7SpvD1As=;
 b=e13zYWxqar9s+tf1kL9mL8nJKULE2H//4ElZlL8MgAXJyKkJL7xAmos+/WNtulKokrXeiaK6+k4ZsIAYzcEH1pGh8YEvsC9VR575xpjoMkDW/0FTj5NMNsyP7GZ7Gjhn6BFpi/0AmH3YkUVbWNpav0WvMAojRbTQylDOcAw7yLHla824Y8Xhypi170ZH6QVFQp48P9E+PostVGQchcnPrFzGs/X08eEtie3nSDCDboXS3mmQI+bCGDjeEVCmoyR+Q3gg2l2c8v3UV8qVM4PQoKmhisPX7chAz497+NXEDk3Bu2OOSSxWfXsQm5M9dp2/s7Uy2oKqTi+WwOCPMsJKTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=boZyvP++xaqJhVr9/Y6HzMjCxvm8kfgwEon7SpvD1As=;
 b=QFQGh7SDS7alKegN8qwwIJbFA4MAdWG9hmbXndLRR9eZYWuyCOA+826wwQhJqz3JVmFM4x8kXQN4Za8yDI+LKr8CZA6HNC94LKOlUDfcWwVHMBqMSyaphBuciGDfjzeP1sLFZJv3ZGmfAsF2IMsd1owdKkkXVgnTBy2KWm4hh3w=
Received: from CHAPR12MB999249.namprd12.prod.outlook.com
 (2603:10b6:610:300::24) by LY0PR12MB335920.namprd12.prod.outlook.com
 (2603:10b6:404:22e::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 17:01:04 +0000
Received: from CHAPR12MB999249.namprd12.prod.outlook.com
 ([fe80::1cfd:535b:cec6:5077]) by CHAPR12MB999249.namprd12.prod.outlook.com
 ([fe80::1cfd:535b:cec6:5077%3]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 17:01:04 +0000
Message-ID: <cfc55ee0-f8a8-4f42-9a57-598607608289@amd.com>
Date: Mon, 14 Dec 2026 11:01:01 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 04/10] drivers/migrate_offload: add DMA batch copy
 driver (dcbm)
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
 Daniel Byrne <daniel1.byrne@intel.com>
Cc: Karim Manaouil <kmanaouil.dev@gmail.com>, Shivank Garg
 <shivankg@amd.com>, Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Dave Jiang <dave.jiang@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Wei Huang <wei.huang2@amd.com>, PradeepVineshReddy.Kodamati@amd.com
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
 <20261201141259.2124188-5-daniel1.byrne@intel.com>
 <o3xmy4vlnvij5zd7u3vbhnep5eiot3hwvsg5rgk4qxo376oiyc@ri4emqe6o2if>
 <20261209213855.246931-1-daniel1.byrne@intel.com>
 <20261212181903.34551-1-ravis.opensrc@gmail.com>
Content-Language: en-US
From: "Lynch, Nathan" <nathan.lynch@amd.com>
In-Reply-To: <20261212181903.34551-1-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CY8PR02CA0014.namprd02.prod.outlook.com
 (2603:10b6:930:4d::28) To CHAPR12MB999249.namprd12.prod.outlook.com
 (2603:10b6:610:300::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHAPR12MB999249:EE_|LY0PR12MB335920:EE_
X-MS-Office365-Filtering-Correlation-Id: baa0b214-a191-4486-2a48-08df5a03d6a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261021133027099003|261022113327099003|261021123027099003|261021130227099003|261021121427099003|261022115727099003|261021135927099003|261022105027099003|261026135527099003|261026130827099003|261022075727099003|261026140227099003|261026121527099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DCgzmd7JDWexcd3jqL+P4+ccglE8Tv4z/niVSURgHGJZPHzDCqpgmQ1twrbwF829CVkQIBo8VCL3QKWyA4TfkA6+lf6IxR8vpQzayU2WnHZiy85BRg6rLO+cXk/a7dfeUdc1ZdWlxgtsjJKhR7FhlWbXDGjTOSCC0VgsAsS8ZDFV0EcvwNWEp61GSUL9pKOvkQMtYsnGLWuP09ipHq66Gs3CUqfHfgLfZSOxPkgPtsE+pAMxvWvbY/vll5TqwxcVSxVqUDG291o+KFK8GLfDZ8xzrcSlJ8SL6vRucZPSlYdyiv1c+70t9boRKCCRzuImER2ht1ymJBJqfn2fTJrntf9Q6QIotdNN1F1+JM4+eWUtYGCdCnCte+ah+8+viFpfn6wetPx8rFafm8ROyvXXp+ayaL7Yqq5d1yqooyQvNgLtzZLcWEbT011ZDV5+eJ7hCgVuVuFfZxZjLd35Mzcp8WsH9MjC+LGrEL4UghwBfOtcFuT3PMfvGnhFFlaSnlrQsBmdFeiGPGR7uY2VjEFOo6C8D7rSSQ4iOcIlbUhct4vfF4fzTd2NG5M9aA7a2+SSzvPk+rgdzPis0n+SyidExsZM0U9yvu+sHKNWB8T9Wb1I1RMi+OnzD372giPHF81sNi92e8571yY3K6XoHzTSPoVp5kf5PT9WX2U3t3TRZ4o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999249.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261021133027099003)(261022113327099003)(261021123027099003)(261021130227099003)(261021121427099003)(261022115727099003)(261021135927099003)(261022105027099003)(261026135527099003)(261026130827099003)(261022075727099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UWR5cHI3UEFoOWppSmNzZTFsSDJSd0x2cmlnZlRVbytoNUd0NjQ4dUpES0RB?=
 =?utf-8?B?aDU5VVg1eWZVK0h5bVd3SkZEeEMwcDNTNmdOMVhic09URUVHMFlrbUdzV3lX?=
 =?utf-8?B?OUVkQUNoVFNGa0RYZ05jSWF0SlFBMkFZaEVqc2RidnFtdkRaM1lrMG5oTS9i?=
 =?utf-8?B?SGhTeENzcG5RS2ZZc0F1YWRJVTJHcm56SDAra3dBcVlZTmlkM1JBUEZ4UXpF?=
 =?utf-8?B?M3VvZzl2MlIrUHN4WGkvUXVPWG1XNWVobm0vU0lXTE5QcDZUalZ0Mnd1ajd6?=
 =?utf-8?B?b0FqNE9xWDFwOEE4cGVYN1JNN3hFTmdzS1NmWXptcHhLTjBYbnBjdWZPS1Fs?=
 =?utf-8?B?ZmkrMXZzdHgzaFFNYjlkSmhLUEtCakVwZVNMZFhOWWR6TmJlNHBVUlR1NDZK?=
 =?utf-8?B?bzB4MUpWdXArOGJubSt1N3I2Z2NHZTZkVXFjeGhGN1F3QVVJQjVJYkxaVk94?=
 =?utf-8?B?NFplTUR4MTV2SHU5ZGlUVVlHWkFoY2pmaDM0SVZSeHZuMUIyQlpLblBUWkoy?=
 =?utf-8?B?YlJMQlQzZW9DMHAvdW5LU0JndXlzTG0yY2VvWFUrVEVtb0d4S1NmRW1RTkph?=
 =?utf-8?B?TjhCSGhKNTNoS2FPczVBKzBwdVZ5Ry9jRWFTVXpqR1pJbnRFTzBpaVB5RER4?=
 =?utf-8?B?QkpGeUdjMGR4dEE5ekhQUWxVVlFlbC9XeGdIYnRiV0NBVnJLL1FrbFduWWR0?=
 =?utf-8?B?bW0xTjRMVVYwOS9nVEVLWGxVYUtIUUh0eGsvRWdlUmRXekw1YUZzY08xMFpj?=
 =?utf-8?B?dStqbUZCTzlrQWUrQlJFUmM4Ykx1ZGRkczh1UU9hVGI1UGFrcUR0UEpoTCtw?=
 =?utf-8?B?VnpCT1ZQZDl4N2xNUUlEU2thV3NxYzdJNGw3UjBmeWdLdzBLdmVQSCtEelJJ?=
 =?utf-8?B?c1g3MEVhNDlKKzRTekk3MlkzTnNRVk9pb0F1MTZEY1ljM0dDVkpFRERncmE5?=
 =?utf-8?B?eFNUYmo4c0pBWEUxMzEzUUhwb1RGMHFaNlU5aW1XSUNMS3djTHdHWElscHVO?=
 =?utf-8?B?ajBXdm1WZ2RWYlJnUUFEem5wTkFWUXBtLzhKRFpwQ2tPQ09oUWxFYWdpVkhH?=
 =?utf-8?B?NVpvdWgyeXNsWThibWM2QlVuUCsrL3M5YWFMRGZCemxkdldHdUE4K21ld2Y0?=
 =?utf-8?B?WDJjN3lFL2RPMFpUYnJ5V3M3RmlaTkNPUXhKblRoQmp4YWZ2Q0RiYzd5cm5V?=
 =?utf-8?B?SkE0Rm1ueWsvbmdDcHMxOGppd3RrK3c4R0NxSm0rT1BuZjliSmZnT0hnRzFO?=
 =?utf-8?B?MFVuTjJjYzVMa1ZCZUdTNitWR0k4WWlKb3R1eEFJMk5TUCsyc1lUalZLNzZn?=
 =?utf-8?B?VENaL3FRdG8wNXZDdDZYbFpuZG9zVXBMSTREVFhOMHczYnpKSUl1VUtIYjIw?=
 =?utf-8?B?NThYdlNaL1FVMTdLbnZud3RaVWI2VUoremcraHNBOHVFN3NjWVdqT0tVREdI?=
 =?utf-8?B?TEp1MFplWld6VFJFVUVmRUhiZXJMTmw3WTZVY2tjczZxRGhGTlo1UG5jaEY2?=
 =?utf-8?B?REV0b1NjcGJLZzcySklIS09PQlBTNG1yY0dqVUNseHFVZHk3Tm1GRTg2Rmtq?=
 =?utf-8?B?MXUzTWRndUdNUFA5bjl5QUtxckd3V0ZoLzNab2hQV0V0Q1BMOWlxc2Z4YkpV?=
 =?utf-8?B?S3R4dWRORkxMZkZGOCtwdEFKQnFhQ2tPTXRXMVZFSGVYSzhTdnhMaHZqeURk?=
 =?utf-8?B?TGpWdGlGODNXTWhJSWNuWkZ1UnlMUkNTU0FNZ1FkT20reWdMVHNRU2FZWWo0?=
 =?utf-8?B?b2FQVHA1Q0J1OFowZGFVaUI2VGQ4dTJ2MUlCbFQ4QWR6WjNwNFpmNGhTUHRC?=
 =?utf-8?B?Y0FDeHpDM2NtRnM0WmJaOTd4ZjVIZ09nblZrUmhzc2NkclVabW1ZOVFxR2Zv?=
 =?utf-8?B?K0dRZnViYkQxN1g1NWIvYjAzQi93VDlOL0JxQkRuN0t3K1dudWZiTEJIYXR5?=
 =?utf-8?B?MFEvUGIrUXlGV09LbXN5TDg3U3NWV1JrV243WFVoZ0hBK1ZTanpWVlZ1a05I?=
 =?utf-8?B?b2ZodnFYR3lZbGErY05RZ01DcHg1d0doa29zSDdOYm5CUldmelMyVE0rSE1r?=
 =?utf-8?B?RHpDa2prZzdVa25Xd2FSS3lCR1dvNEI2QlMyVUlOMGtRRjZaSEN0TzBJQkVk?=
 =?utf-8?B?eUEyNE42cHZGN0k1K1M4UE5WN2o3NHNlNnpBUEZ6UnhIZmJlTjhqZzh2MVY3?=
 =?utf-8?B?VjdkbjBpeVR5STF6MmUzRWhWQ1NsaDlOc2VEbVg5bUJEb21ESi8xaURUMnVP?=
 =?utf-8?B?dzRueU9GSTMwT2xIaThSeDlVOHJqM1VkU2V4djl4QXo1b083M3VYTmlTOFVC?=
 =?utf-8?Q?gwoJiQdI6g8gcbfIQ9?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: baa0b214-a191-4486-2a48-08df5a03d6a9
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999249.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:01:04.4101
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yu2xufPfQfhMvrzhtermMRxV6LrAT6fgjFnSck8X0RPpyq57HwgOOndQkv2T0D081xejPQbz+gC87Xq6Ejojqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB335920
X-Stat-Signature: kj976g35mzypstjanzyehzr89hd14uc4
X-Rspam-User:
X-Rspamd-Queue-Id: B2969180012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797267667-847196
X-HE-Meta: U2FsdGVkX1/rdKNWJJcFCMVQOFjbXtlW1ii9Bp2q/hRwGPwZj5CiIRC4VI38AdsfA7kyLH5WS8M07GWXsEWOppbzMlMObT+aI7gWsVpkypNdI1DFr7H/AhTvGIXXOBWa/Mbpx078a2+yt8aFXL0N3OHZQd1sbA8Qyuu0rdTYyr7X1nAt2/lRdeCt9fUF1ZKEH23kx4ISIV4Zo/nzmIZmULcOl8Pdd2D7vhMEvTQVo3HzJikVOcDgCrniP39wKAcuYs7w1wcMoZjzUgGWqGs+Wqih14YC6J0lqctk662wrPxSgvRWJlvyUGTovBll2ZbITiXAqI7fF2rj3tzeluh2CgpTKiZxQZEVwUbEoECpLpQj6wwbRxJ4C7GoUN1lpeaeaAvOk9wVeaqP3wcxnheq2aTdOB5UQ3aSblhSg5r7p9uJ5E0qcGYg/7Z53Jfr7yorbJeKjF8yAVLIEuUIqtuyMtxE3THdJ6vFPh8URbJQBjS69kIzqeynQz3xzo01rvrLWUdP74f1L/d+xSlYb8aiO4fqNA7eL8EnhbPdpNXnjGWzeA5/7LeC0E9t2XCgnfx9PUZ1+w8pc5N3n067ZqXDzE4YL+NV9TK60VZJPu1S4SnT1tIx8wTUGbMFcgoUhFeny3GLywN2SSF/jx68PKsUAF5ehN5lRDMQW65nNRneMg8HNG5Np2pDNxPK1lwwjKdvLJZjwD1XxdubRJp9Nw7OThXwbDwOohd/1zGQOHmz+H1TrLVfPWFNFaDRqEW8D67n45yEUpab/gOEVV4sP9HpqbX3TXhr1YmR8tG77gaZlv9UcV/4P0OLgktn6FbcqIzX3I7zcWf0NX5m3dAMDKOlvL0xN0Q63cfsC+CEwplnCbGCYN9jvR0abDBczefxxk7ROEjXi42Fh0qECvo/cGpxDnbj2IqLPb0IaYDgFVAapIAxKkFx1fxPPBStLha5uCzVDdvnUcspIVhNRzFDyXZ
 YMHzGFQZ
 emnbE1FJjcBRw/CYM/RbtQfO4GFkHI6orpyCWQQhcvZRTZoVKW+Aw8fBy7GHTArn9PVO41JpIeU4yv2pdvakJjAC4RxnBJ1qeXV8Lxc2lW223FHnJZSAO0cdTJ06ZQp8+pd/85cxElb+HjUT+JVq1tsmSVdnZB4H1sdFg+84tWTMVVqFmZyMWp2eti/qy8sAlD6WhIFuMPMx4xfu0poKzyotf5Z6/nT3S3+FAW+eAwyjlBIj+MynnHpWCD8l2Hk1BlVGvtAfrsgrL0Nz8zXdUAetnBgWBCp5kmnjboWIf6C3O0+Kby8x4BBGeKtwmJQQgZG1SNQnJ4Id+9mBWLdlo2YZ8sNAeXEGsz+oSNoxBYzYvkbBNyKiqzcb2WrPKsjHPaJTuVYjXsvWv9qjWaoR5kte4cbGPa6mr8BfxbVmX0r6UdBLda4sulsLwv0+koCB6RALFFh5vk78rZFM6lfD2ZrrI8c78ZzptCj1PE97UwNaDmQdU2dl8buO77QR6J8+3i5j1pY0FnJzmrxtKwQbzQTsX3RB11BBcRHe6nbH69WTwIb+CabeDs1EpuzNCvkf3ncWDav38jBy/eI6jB36H2wbSwaNTrQ+rniG5mDGuaevNY8JTg5O8RohXUvjBkqfBBC9vy/mKTwi0Fs7fQoJYK7OYZLYAALbX2HXTwRG3L9KOMzdNminHfs7a0u9Eqv2p8RXsTZBq7fmj1c0IhgDZK9shr5XlJ8ALxjFh0hj1gVaLGyq5GXuNOSEBh2lnVhMX7fI2NxZm5HTFmFm72fX4YQnnTWiRrLhEHumNbBfJgHHfDjo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/2026 12:19 PM, Ravi Jonnalagadda wrote:
> SDXI's DMA_MEMCPY_SG is not in Nathan's v4 [1] yet; the submit
> share above suggests it could move the 4 KiB numbers in the same
> direction, though an SG implementation may still do substantial
> per-segment prep. Not measured.

FWIW I am somewhat disinclined to implement memcpy_sg or memset_sg for SDXI.

I can see the potential for benefit just at the level of software
transaction overhead, but at the SDXI level I would not expect memcpy_sg
to result in much difference at the descriptor level compared to
independent memcpy transactions.

I would at least want to establish how to handle large transactions
without starving other clients, how/whether to communicate transaction
size limits to clients, and expected behavior for partially successful
transactions.


