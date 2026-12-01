Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0135F606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=chLxfQlA
Received: by kanga.kvack.org (Postfix)
	id 0B2C16B0637; Tue,  1 Dec 2026 16:21:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08A736B0640; Tue,  1 Dec 2026 16:21:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBACC6B0647; Tue,  1 Dec 2026 16:21:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CA1C16B0637
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:21:16 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 65DB0C0128
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:21:16 +0000 (UTC)
X-FDA: 85496684952.05.89E28FF
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011062.outbound.protection.outlook.com [40.93.194.62])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6DFA9C000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:21:13 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=chLxfQlA;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf22.hostedemail.com: domain of csoto@nvidia.com designates 40.93.194.62 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796160073;
	b=uoo9TByFzmMM6P5kYSvSp3rErFp6e1qDVwAUAmriKhCItqlIC3/YdKTB/yIjVkllzuOEOH
	2u+pOH8n6IqWoIUPTHAA0OjOhqTj46FiCOHfAINUEZyYVAkGGEBKjnpLqRY3rz6jbUkkgK
	n8sUtRaxW/IAUB0uKlp6Md/hOdprhuI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796160073;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JFXEBC0JPJrqY+93ohTojfmcdl4gOGM9hooGo7QuodM=;
	b=8aha6mlN74C9O71KHqyPgvTUxBrDKqBqGFP210Y2xtcWTJAN3FPS+pxePAgbhE/9JyZOSA
	PfeHI1kpQJONsRmyPbRokX/j41zaXqUUdHVb47rmJNjeiiJw5GAUjASNvMrzfp/sxJOMsq
	WHpaxnJ4/e/b75vORbOl2EJmJkfQlr4=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=chLxfQlA;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf22.hostedemail.com: domain of csoto@nvidia.com designates 40.93.194.62 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tcv571EUS6XfAHGRde2VAGr5vY1cc1HGRLLHkQ9xUzCeEfVzqBKa3tPQVyl3tBwjco0pm8p8uUwTkmgOnijRN1T7Txe/y8C0XjYIIzZr5+lhp/6r+ME9aGsJmCyH0XYRBgYQCcf3OWFbwgQQz6or28S1kBtOb7/NNSsXtMSVg7xeOOaHZBw+F1Ng7Hl3V+8XktiWmYkMGLv+YEjtN2vHgoQUVxsIRYZeVytYDY2ycWlycaS5lubpl97apzFgq7n2hF971jmZKJOMpOFt+TVIGBFCWPUywqk/tQecKp2kdzQYrq0WPE6dqHpIqKZvvDdG2GM6zu8Wk/1fpioIxK6kiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JFXEBC0JPJrqY+93ohTojfmcdl4gOGM9hooGo7QuodM=;
 b=wlF7w8QxRrUiQDptGV/deZ2WdNsAT21gR67bBzLUJTl8gf5ZiPkIo5XJKh76BYpc7kd6rGg0mGRRz6yVA4Mhq5r6CIEorwiY88Qj0A3z2eOOi5IbrdTsXxVuzz07CTJ/qLNxl9lJneWwNPUDlyOcocW7A4W7oKorzCsQEANs9fV7zCzMXbi3v8anLfTxMARfq+fv8wXJYrPkjPnLn7PzWj9KeGLiqsgRp4DO0gTb9wrvgR/HFQSJqcXMjGBrWmQgpGWhQDjjHsn46Tuq1L+3Yn7owOT8ELjqt39QykQLocn2wpUgt1Yvl9Pki5yrtYdSEeZegjbnv2ew+n/jsXBnzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JFXEBC0JPJrqY+93ohTojfmcdl4gOGM9hooGo7QuodM=;
 b=chLxfQlAgw4P/2AI46o1ssISLfv8KKxhBixZgoesRvkkTPH+PIIqVt7TPjbgvmWEDpsdp0as8e3qBJGB4EMkSdS+Xjkk4vGFcbm942Avrk+7QVHp9zZSh/I1hN0OfPuo7aQcWUK/G9QeqQocPf1qWW6bN1SBkdSqp65vkHwPUTTV3jdADlTgvP4Bxbp6M5GflAhYY9LihaVA3wlyJjzGJrU2zTN9I6tnDuw1CyfXMTalqZem6qHUyBwXHDOip1H7CfGqwkT7Tx8FG+YfBnyE+0KJ4OiXT3TbIkQoTvABNv0Qog/Kme0eqrR1fJHoQRvD9FLbE8m06qbsB4avsI4teg==
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7) by PH7PR12MB6395.namprd12.prod.outlook.com
 (2603:10b6:510:1fd::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 21:21:08 +0000
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07]) by IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:21:08 +0000
Message-ID: <f7afae51-2f4e-4696-8375-e33b5e3825b6@nvidia.com>
Date: Tue, 1 Dec 2026 15:21:05 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks below
 EOF are uptodate
To: John Hubbard <jhubbard@nvidia.com>, willy@infradead.org, jack@suse.cz
Cc: akpm@linux-foundation.org, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261130181703.836051-1-csoto@nvidia.com>
 <20261201164332.1108544-1-csoto@nvidia.com>
 <423144f4-2673-4289-9bfb-be7cb684a2a7@nvidia.com>
Content-Language: en-US
From: Carol Soto <csoto@nvidia.com>
In-Reply-To: <423144f4-2673-4289-9bfb-be7cb684a2a7@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0283.namprd03.prod.outlook.com
 (2603:10b6:303:b5::18) To IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR12MB246477:EE_|PH7PR12MB6395:EE_
X-MS-Office365-Filtering-Correlation-Id: e37289ee-eb2c-4aca-3cae-08df4ff103cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|261026140227099003|261028144727099003|261022105027099003|4143699003|11063799006|56012099006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	/fo3UFQUGsll1dcs1rceT5D8Mqg24HjpULn2eFxmRv/cMsHLOZuqc6SqGD+X3c1z+Ti5rF7Qux9teEpIfQ0LYAl8ZH7piPSZ6n10KQnLeCTPywnNXazvzm+2g1hfSjyIJaIvPGLRiiM64/Qiadwaz86jMTdt7MGR/v8BaH1iP+RHDs1E9+N3iOnaOW098e/aejgGr4WHmIB1V6i0HAxbRlVYJuptLwWN90LDzJ44R9J+fZADSaAKZgeEglAr/LOjZJYCfkPgJdy2z1wA/zIriWylhHlWfEzu6jwVRIrgXEuc1OIMmTGAuttbPcmgo94OjcIL8MSZL1MbCvnkEDqniJ/CESG8aJEHgM6TX//Kt+5YLbPV8p4FweJznPTmf9AYEFSxSXO8QZ2EcFJ3g4bikCi93wyQgbJ3pGa+XdgcC0RnJ1GbNmwQidwwCJJTfBaXxzrvEhL/Xj529t3dB2E0694DLv04uWriDgBpvt825LPzW9lSU4tyzDRf3oi7QNWmo5NJeUe1v9+Z3ylx/NstZQqkTRgH/Djrb3FTmylkXKhXAZmjq9PRyQh17vZZ1JZUupTjXV3gqFXFXp8IoX92iBFnDkH81eqlb7/KEmOjn41ahe3WVRki4DRURoxfB/2fkSAMDv1g71J662ATSvjmqSjeIsKFqBPsRRup5TQyp90=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR12MB246477.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(261026140227099003)(261028144727099003)(261022105027099003)(4143699003)(11063799006)(56012099006)(10067099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NGZrRWVJUnNxeXVZWHJvZnNld3NpdVpNdnNURXJCemRtQXE2S2M0bWZVb0N5?=
 =?utf-8?B?NUhXSVM0R3VadHBXSEwyY200ekFMQ1h3Z1Fab2cwYnV6bWRlTVJGTjR1QlFP?=
 =?utf-8?B?NDZmWXA5bHFPUkxqb2hoa0wrY3grblBLcFMyemR0L1h0TG12SXp1ZjdURTha?=
 =?utf-8?B?dFVXVmxPT0N3NmMwZEtMZGhnQTVNMXlNSXZHcnQzU09mdVhZRkhMSEREL3Zm?=
 =?utf-8?B?dDlMNEhqd2tLZCtBcXo2aGVCZXpNT1lHQWFFT3duS0dBVmNjbGlKZzIxc1RN?=
 =?utf-8?B?S3YxdUdJM3ZUeVkyaXhoTWNWR2FkTUNwN21jZ01QZFdRNEtaVjgxcFBRSlJF?=
 =?utf-8?B?bStBVUpQOHNOOXhRc3pueTlaSXBCLytrQjZFbUZLYVpNMnllVHRHVGZqZUpT?=
 =?utf-8?B?RGxReWRobVJ0aVZNcG1YbXRMYTlQbFVDZjNYTUxOTmYwQnZwaGVqaEZhZnVQ?=
 =?utf-8?B?UXgxeWdMTGlsU0xmVkMzcEcvN3oza3lFMEUwVHplMEZsOVAvZEMvYnQ4S1Rs?=
 =?utf-8?B?OVB6RjNwZnVrcjR6ZmFta1VkeXdOcEFhQ1RYVTNoak42TEFmVWxqWWM4SDVC?=
 =?utf-8?B?cUQ5QWlkeFI2Yy82MEloQUc3bVJlK25RT25TTXJob0l0dGMvaTFJU3h0akV4?=
 =?utf-8?B?TEZSc1JrYXFocVhESmxRejFyM2FrdGtaemVOZCtwb1dRL1ZjZEljVm9OczRn?=
 =?utf-8?B?K1haL0xaQmVUUFA2Z3BhVHBLem1sQi8vMk9nNjVmWVlvaEdBbmpNc2xQZVUv?=
 =?utf-8?B?YXFnNmpvS3RYbmFIMm43aDdMYzduTlE3K29BUVRWa3NwZTN5cWlWblovblFR?=
 =?utf-8?B?enc1YTdUTGlHTm1UVmY4OHltZ0p2TVBkN2dzSSs1VHEzVmdaSlAwVTV5R3Zt?=
 =?utf-8?B?dUZUVXR3U1hBSWdCMTNsWkRHZ3k1NXF3VkhWd0UvaUprOWZ5V3BEYWh1RzRw?=
 =?utf-8?B?dVRvWko4K29xQStuTEExcnljcmMyNTZlVTNLZ1F6UlZsaVRJaDN0bUF6NTl1?=
 =?utf-8?B?a2s0aXBLb1kwVzZBSGw4Um1VUHIyYmRCdHRRUVdvSmpneFBJeVQreUk4dFVl?=
 =?utf-8?B?RElCVkgzaFYzaXpXdzRvTUtEYXVHYUFoTENGV0hIK2Y5YXNhUEh2SnVGa1lz?=
 =?utf-8?B?QVZJemRXRVRSdTc1OCtNaDBTOE1LNkhoTGFncjZXT0l4VEppbUJwK0JvNmtH?=
 =?utf-8?B?WlVUYXB1dFNwK0xwVzJVMEdWbXdrbU81TmdYLzNIeEV1d3VBbUNCSjZFaEJ3?=
 =?utf-8?B?d2FJTFN5cHhsdG1hYjF3RmtJVnhzTXdTVHdCSC9PL2tpdzNwOXNsR0dPZGtW?=
 =?utf-8?B?eERrZjl5aXQyNFRCSGJma2dQU1RVYU9INmxRNTRsS2JzcmFlTytVOXdJU2Ja?=
 =?utf-8?B?NExJQW5JdU4zemxMRWYzRTUxMDFGMmZzVmo2U0pYQXU3RVBGSDNZSU5ZNXVU?=
 =?utf-8?B?czRwTS9iODVROFVPRnlMNHJaTllSZmJSb1ViUVV1dHE1YnBKbmJ3ZEh2dXU4?=
 =?utf-8?B?S3FSYWNZSldoQnlNRmR6ZFNXWmRpNFo1ejlCWXQvZjN2RXhJRDNnMkRiWGlK?=
 =?utf-8?B?N2hBMWNxVjBxUWJzWEVkSWRESC8xVnlMV01EQXhFeEdXZDh5dlpsTFJVS1Va?=
 =?utf-8?B?SUx0cWl0RUpmTkJ4eWRnQnlRWFdZSzJmeGkyYSs1WXhYcitZdDhibGVXVXo2?=
 =?utf-8?B?RUdSWld6Ly82ZEtPYzZrWFRZcjMzUWd1aTBjWVFFbFVKQ3pWYlJlQllMdm9q?=
 =?utf-8?B?bzlPME4yQzc3cGgzWE11eXRyZWZwM2FqaVU4RGt2SXpJUS9WOW5abUcycFk5?=
 =?utf-8?B?WXJ1dU1HY05iWXNCSXlVQmsxdG5HeDB2YXlzVlhpQ3FCS09tVjNlb1hTanFa?=
 =?utf-8?B?N3pvTFZqbzZ3U3NSRDZBK1VCbUZoMzY0aDFicjZ6TzRTbElPZXE1aGdtaFRw?=
 =?utf-8?B?QTN1c2lTY3dIODNpVTYxOEZDRWdHYVVHODcrS2lnQk1aRU1paFhZbFYwWEdo?=
 =?utf-8?B?L2FwSGRyY0ZPSHlxNUpxc2hiZDM4UGhSZ1IwWVc2ZzMzeDlUSEcyYytRRU1m?=
 =?utf-8?B?OCtmRnpMUjMzeUhETVkxbFdHeWFTSUdTSHVUSHBMSWFMaFNDQnMyOHRseDFq?=
 =?utf-8?B?WDZGV3JWTW1lZ052NWQ3Z1UzOVM1ZXdiNjNkTWpwSWxwclJKNHNYcjJldkhB?=
 =?utf-8?B?THNBMGlyQUVHeWRqMWZFT201c3dVZjltUkJ5REgvMUFKZFBYZzFVRzltSkd0?=
 =?utf-8?B?eUtwSHl3LzNSYTY0QTVQVUVhNmhkb0F3YTR0ZCsrQUhrV1ZPK3ZlRTFJcmlR?=
 =?utf-8?B?eFJXdHlmR2M5ckNRVllPSHU0ZVNRekhESkxPelJxMGRzUHd0ckNLUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e37289ee-eb2c-4aca-3cae-08df4ff103cd
X-MS-Exchange-CrossTenant-AuthSource: IA3PR12MB246477.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:21:08.0063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T3UW7gxczIDGgLrHtqYsaiOrz0nodNdHA3oBzq+MupVI4+m0olaZMcdLVEFe4rRQmSb080U9cGLjfVNNKrhOXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6395
X-Stat-Signature: 1gemc9c9urt3pz797uogz6odt7iuu3fu
X-Rspamd-Queue-Id: 6DFA9C000C
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796160073-128728
X-HE-Meta: U2FsdGVkX18WgQzd+tN2Mf2prKAR+CVtyEF64EOWrwsVzIZpkzOpTS3KEdOo1AV+5rYB92KS3gSvAgZpINmWyXBiExxIiqJhKfkbqUwfF+jMZc/3rtxfIh7fMRTv7i1WgM/twNIqDp35YzN59gH20NsBvjREUL5lFUv+3ALXIwQbDhO1CduaiCusqL8blpX+8zPCaACJpyzgtXSmlsf3laFg2m8E5cGTo4lDYPsVni+4HkmPlwc0LbMFEU9tK2ENsC9HQp3U0JCS92HJfXtfaKQiYs873S6DxQHKUSo9VZn+O1nZ5/LNIIKO0liUEG+7+2cFpKbptLLDelZlt5DS0Bd9E2cmI17VQeXWZHZAJJnTOdHQeEzMMgYNMGjbNeQC2gzNzrpFWOt6Q5w/BZcmPS5WyxVk5fdSRh1+7skrY0mjqcEraXN6d/8CF4s47RI1D/024LX9o8FrmhvPINxBJ3hATAueJ43ft5a8LP86ss6azSNkg2tnMiN2Q7O1YInKsngaRTQa5IJorIO1I/2VhLgpVQpBbX9wo7QnNRil6M/OfVls38SXQnKBncvvljn5N8SHKLeSWokTC5ifA2LRMS7bMvwjQuH6CPwKTrS/5h9C9BNLeK5M3kegHaV/XTLfEdN9gqheRiJRHS2HA6XzEfMTXDxU9kh0/jZ2fijUl+oU0V5qlguIqB454hP/ImM2gMJ3FhpR4pEfjv8jVFlILM6Vo5RzZi6C/nULPJdvtChg1TViO2vcng82Qe6nztM7+PI3Vfkyt+TRzzxv/axDdiltV4d/2kSq1bZoOF81bZ91Nrtkc3/TZyKurbqbxECIH58gPUROt4mqsdsAH7w6VEv4MUD42PwEbyXciiqM17Zi4w7mJWcp9JhdYdFYJfl/P1Q/PfvDX055lUnptgmVTd1Fxf9e5xhhLw8nh3weqEpkKR3dJUrfxB4GR5s3/UpoEDMbQsM+miGB1sXbVxS
 jPtkSF6j
 MP471MLvfXxHRYPHYEqaNxQI4YvwvruBj9QmKU8EIZLw7Lb8DsNI8/2f7EpT1RkMKWBffBGynfihnJp9GiNg3vhiIcZw06R2XB4EhUwZivmoRDsuQAbzjliir/kkVoqbDj54eIwYIxgCkV2hkMICMU7+qlgXFvaSyZECmVO6hhC2Zjk+RLXt8fDaNEdaHZdeH8FJR3cB620JUdwJUB2PAdoE324Silbx4fKxMGl4eTRl9hT+Ma40PdrZhncMynUJl4chT9XKtJsmYyDz0QbB/n6r35h3mRdlipSgUi+JE0At0R/81zMmJDnoSM3Vi1oE+GO8WsLhEZilDPLLfI4DNphpb5ZLgXrm94GZqfqWPtf0cnrAlZiSicQD9F9i4Af8HKiF2mrtWt3bGwPp2trESYVlGgWD7dR3BWRhjjR2wvdUpIUJi5Z8Az4SU5aY/RZGdAbHiVw67evzcU0516GzJ1APtGbiwOySgiyRO2sRJiCtETc6yr1MV8kZZEgrmHWGljmRZneOhwJ4xdduAQWU9IdKBvysY4lnRyOPgEEWs5W8NmXMZysNgdtoI5qJsDhER6fOmnq3Q3iU9gg05UrF4ba1pZZsavXx8/wBA3RY/UZDzqPc1t/d3TFjnbcuYQKIVIxFqZ3/QB3N78De62DHrDk3s4JZuqt7MvLIVF3Kb9+/sHalJIk4nx7uPvlTAlSa9ERtAdoOWgSUDPnKmASDzFvP1miU3JiJ8WMtj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/1/26 2:41 PM, John Hubbard wrote:
> On 12/1/26 8:43 AM, Carol L Soto wrote:
>> When a filesystem block is smaller than a folio, a write that ends
>> before the last block of a new folio leaves the folio partially
>> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
>> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
>> file is such a write.
> Hi Carol,
>
> A tiny admin note: a new version of a Linux kernel patchset should be
> sent as its own, new email, not in reply to anything.
>
> Kernel reviewers expect each new patchset version to start a new set of
> review threads, and so they may overlook a new version if it is buried
> in a previous version's reply threads.
>
> thanks,

Thanks John, will resend soon.


