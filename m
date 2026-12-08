Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9889606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pjI+MVwc
Received: by kanga.kvack.org (Postfix)
	id 4AA9E6B05C3; Mon,  7 Dec 2026 22:56:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45AD66B05C4; Mon,  7 Dec 2026 22:56:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 323A36B05C5; Mon,  7 Dec 2026 22:56:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A15966B05C3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:56:23 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 360E940B19
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:56:23 +0000 (UTC)
X-FDA: 85519453446.12.C9F9D8B
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011019.outbound.protection.outlook.com [52.101.57.19])
	by imf02.hostedemail.com (Postfix) with ESMTP id 487A480007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:56:20 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=pjI+MVwc;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf02.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.19 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796702180;
	b=iGdKSTyDz5fx3MgN78gp4TuVdtKDeQY9qEEDiJS+1PcGnwPIOQtCMAe4wGOpO2aiMx/hUr
	StlgVHAvJWFagJpJ0PFG8avby5ooFHtfqlbeEwKRYBQo98w+dMJoAcBlNgehbyzbTR2kqv
	ESmqrdWMippgz5ksbYiODv5x+DLxpUQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796702180;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3AQRNb06oJmY6YoDUXGY/ryOy9M/UhALzJCGVVGsJVA=;
	b=O4F1TU54XmL8txy8Ep8oDRxMG0TJBCddUUFZLZLPCegCpVc3hZE9VsaM2H59GFQiqEvYGx
	eRUVz8i2tbJMXZkx9LlJI8TgIFuj0j+ZGiv2FgdBSRRwQCly8+BMbqEH80kudr6E4vFgCQ
	JxAakRGn4vF6HThQmn656lWbHdpN3lc=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=pjI+MVwc;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf02.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.19 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N0cp8eNCXgdp0rS1CivDAJ5UY4nDu8aGqt8Nz/5bBSaWhTEimwCCLYeQrVEbfytYz3xKWuc1QZ7UkVuffFOmyOCkXWd0gdLf5pFMX4qPdTQjw/NsAe9yMm82bnJk+OKpWEtnd8D+EFVZVL1IH9PgDTxTKnHQaFrKCi/9OTCiwxWPc6y1GqAjfOqDIBcjGCKIPL1pmz5Kl1MRNV3u3wzLSlpW3Y+ad12LtAYm/JnozdaxmC2v2AJbxQNEqGOmgcUp7DHc0gBxjoUnWZWmNMgNLdQp9nRMI135hOF2kUx9qXPQvXrdDD/ZjmVPBIQULfw341j5opOuu5FT5imMQaQ5aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3AQRNb06oJmY6YoDUXGY/ryOy9M/UhALzJCGVVGsJVA=;
 b=eJRqm5zS3B+x55516Pr+6PiC5WnHK9tDk6v5nVfsaaQYd3anXcW8TEEmkiscKvs/QQG87j2AOMKj/4kcuA/XB1k+uekkrYjJO4rws+AMZfh2roY+vzjrET9OxqoU0RM+8W12t7vG5qVo8niN7vAJwSLd6KALZFy7CZ0KfBfz+rgxvbxm2gCDg2vnYHV1abncmyrDKrkesgPtPO21xX74bfHOt0V1ksUGdvlCp1DDDScizj/zM+YeHLsnm4EhMI9swDgDQOfbGa7Dz7hNK3GV3TUJL8IE8xJ+Q7L17bT6ttMt1x6gjRF6L0Jfw5dvdBTBVsD1N8GBkPPoD0lJ35NFLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3AQRNb06oJmY6YoDUXGY/ryOy9M/UhALzJCGVVGsJVA=;
 b=pjI+MVwcCoqe68qUSIHSnFpItAsQtEGRkM1Cjlo3S2hS9dG2b79kZNCGiKUlJ3ejgyahkJiNtO/BNUTu9R068zJFSrGbBrRZ2JvAHKePI9fEoIpvFsZpFwU8oncIxOd75zuej6Nn4tneLSUau9R0ZeRrejR32mkmFbuha4H9RFl1ALxcG4bGygqwz76iRVuAYKDe4S3n9FPl8jtrP0Xkh2M9bIY5zYUlSFiTPHEMd7cJsh1IPSrxKT4K1mmSQpl/GNyaOf8CexFRvPXhCBlpQVkrUQuSNYqGLQLRdJBzUgMt4oQN/jsBCVRbQH5ARYlBv6wSkay2LBPVbZAxtnn9Ag==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS0PR12MB7656.namprd12.prod.outlook.com (2603:10b6:8:11f::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:56:13 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:56:13 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 22:56:11 -0500
Message-Id: <DNF1RJ3Z9LKZ.2L0C2CYEUEMTY@nvidia.com>
Subject: Re: [PATCH v8] mm/migrate: don't batch the TLB flush when there is
 nothing to batch
Cc: "Ying Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost"
 <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>,
 "Byungchul Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>,
 "Alistair Popple" <apopple@nvidia.com>, "Xin Hao" <xhao@linux.alibaba.com>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, "Yuan Zhong"
 <zhongyuan@hygon.cn>, "Shifei Ge" <geshifei@hygon.cn>, "Jianyong Wu"
 <wujianyong@hygon.cn>, "Shijie Huang" <huangsj@hygon.cn>, "Yibin Liu"
 <liuyibin@hygon.cn>, "Fengyu Wang" <wangfengyu@hygon.cn>,
 <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
To: "Zhiteng Qiu" <qiuzhiteng@hygon.cn>, "Andrew Morton"
 <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
In-Reply-To: <20261208034810.2845727-1-qiuzhiteng@hygon.cn>
X-ClientProxiedBy: YQZPR01CA0059.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:88::23) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS0PR12MB7656:EE_
X-MS-Office365-Filtering-Correlation-Id: 100bda56-a844-4b92-6998-08df54df33df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	KYvYFKqsdIoTK+CyZISV96jrylCIrRH/ukFS4ElpphtpA1yf4nkTj90ArJi1GkN/ZxrBew57HkqRy5wQj2/WCd8EEymgTEY/2z+5tl8YmG9/QZ+pUGyBd2E8cVQ5MlsoGdBOzxW0XQQDChEs4wApJ1szBqlP8es4dQxKb5u/b4ywCQRCyfDFQs7OULIMo9gzQoKERRX/Q3Fe8mJDey0dQTKkdjemi9KT856cnLeOfsMn/VTY/+3xTZbwwfzEglfjUYFeRRt7gF/DvtFr0B1tPTQiUkNPDlzDUDf26lb1kOp/2ugJ5zwnEZXNEPTP/9WT41SBV9TYVYz08+PloinAt5giQ0XIyl01TkI5C99hO84L4AUrCaeR3pPWiZHEIUC0U9lFVLatSV0CibfV3k8AjltMHOcK61vpY+lqHUgHur4G8dTPhHfTM7ldnqYv8TMEW/zddIPeuqCYLJrI1F7fxMW495u54ENn7LEs7QzOwaZ3RTxV41HLBy8FcOISEjKhjUCnWK/Ob4Ja8HgC8vAhWPNWicAI/ITRLYVvn2wipfoFqPX8PzuQJJ4pdTa6eybxDKQBJuZpd0iDmVuEpNKqZpYPJxawX2lj4WrvdpvXLci04Pm0YYnAq8FK8KQjUwAwtbSutHDMKn2wpEV7SLpJpk02df/AP001iPhT/OSS9dk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Yis0YmNhQXQvcDVOcGpkVzFGOVZjMGFDY2lqbGJDaGk0NFM2OVBZSUJ1L2h1?=
 =?utf-8?B?MDFvNkdSMlkrSnVhM3hSd1hGK2RKTkJjMXRwWDQvakhIVFN5elhkVDNLT1Fq?=
 =?utf-8?B?WFhiU3VVdWdET3daSGRid0YrUFlnUTk4V2tjSUszTzdlb1E1Ty9YYzdudG5O?=
 =?utf-8?B?ajVxUTV2L0ZtbXViRndpWlpsSFdhaTF2VTJySGYvNHFVbFRsTFc2aDNXNW1a?=
 =?utf-8?B?RDQxc1pJVnJPWVBTbjdackg1V2N4bE1obUh5MTFsalVudDRKd2tnaGpSNlJZ?=
 =?utf-8?B?eG1uS3BXY3ZIU3JvRzRnM3dPR2ErNU9xZkRrVDdMYlFRWlBEbk5mM3J2OUM1?=
 =?utf-8?B?TU5lYXZveGpFY2tJVFcwMkZ0T3M2LzJOSkNXbFM0cDJFY1RFb2FYZXRGdkdq?=
 =?utf-8?B?eHdIOGpFbnNXT3ZBNEIzcS9VbFhvSS96d1RJSGJhVHdCNlpublJhTDNYdGVN?=
 =?utf-8?B?TGhqTzU3Ky9YSjRWTE1ONi9EWnNSV3FJaUo5UnoyUFgrOVZhdWVnVERFemlL?=
 =?utf-8?B?dFZSQlhRMUNFdkJCN0Rndnk4eUlXSXBTdUFnaHVNSWQrR2haaVFHZitlQ1FD?=
 =?utf-8?B?N3ovbkMwWmZ6cGZqVlcwVVpld1dTU1NNWU4vUE45cENJdTJIVTFkRVhaUlgv?=
 =?utf-8?B?Tzc1Wm9YUXMrN3hHdUJvQzFKSnpGcmNNZnNvUzFybmx4a0hPU2p0Uy9odEFw?=
 =?utf-8?B?OE5MMDR4SnF6MWN5YklwajhhVHgvOUl2SEE3ZDNpS0dKQlBNdGxOSFNZTTVs?=
 =?utf-8?B?NUdtUlg3eWF3THY2bjVVQ1BQVkZkS0FiM2lHWitmOFBsY1llS0xNUU1ydTg4?=
 =?utf-8?B?SU5CQlNMckdiU0xnTGJUUzFCOVdUa05wa3F4UE9MNXFWSXBueXFVK1hEVktW?=
 =?utf-8?B?dlVTK21RNnNtVHlWbVV3VzkzNUdyNU43S3B4ZG9YR0dLM3ViR0Noc0Z4Z1oy?=
 =?utf-8?B?clpnRHZBTjJQYlhVSzFBcmYzK25RMkczaHVFK0EwZHYyNmdJTUhMb0ZBc3FX?=
 =?utf-8?B?VjFIaU5LTzlIMlByOUc5NFhkeUMrRUg3RzJJNU5ZWmp1SEFMZ3hXTHhVMFNv?=
 =?utf-8?B?UThtdmZJOE9NS0hDOTlTcURMaThDSm5kaCtSL2dUQWFPL1pMQm9YMnVEdDk2?=
 =?utf-8?B?NHhBeXFDOGViNnhDWFd5T2ljV1RxMWxMdDJzZFlzRENReEt3YzZLR2lacjJL?=
 =?utf-8?B?ZEtUMHNJcFI4VXdKa2twOHlpQ09qYUF1UUJRSWg5dktzZlk3M2xIYWZ6a0E2?=
 =?utf-8?B?TGtFajVuNlFxWUIvbTVacVRkdTNUdHJneU1jRE5VVjZENXFLUVpkQ3NRNy81?=
 =?utf-8?B?R2s5dmVQcjBja2RrY24vUmFuY2JyUldNczVRaks4ZDZrd1QxNHpPTG9kVWRr?=
 =?utf-8?B?Zi9Cb3hMV3BhSHhMZitQSzI0YkpnaHJjRnd0NTJ2dllIdTFRRkNhSDJGMmRI?=
 =?utf-8?B?ZXU0QWJTZGpSZmRUdkZ0dnZtWFZUS0JndFJsNmtDQnNSZDJHQ3NIZ3VRaE1C?=
 =?utf-8?B?R2lyMFg4WTN3RDJ2L25FRjFSYzhCMEVSdDVQWjVIcGRpdHo0N1UvNjhsbkpH?=
 =?utf-8?B?YkZoeDQzNDlpdUsveDdkS0phVVIrWkJpeDRUdDVMajJ5eStXWlVOTU5ISCtC?=
 =?utf-8?B?ZkFjaXBKL21yZUpUMHNHb20zTnFGM0Y5NEQwakNWWHI1anNuaHI2ODdVR1BP?=
 =?utf-8?B?T3RTd1FmK0FvcGJJQnVOUnluK1BNdERpajdsOW9vL3FxRXN1MVI3MmdhQUtF?=
 =?utf-8?B?NmF2aGw5a2NETTU2a3gvcmE0Y3podVVkQzdWelZGVFhFa0lkdEhmc2NENFZB?=
 =?utf-8?B?NXh6djA5ekxkUERmejB4VXAvMDVsTG5iMWxFamYwa09YZDdNTS9BS1hFbUZo?=
 =?utf-8?B?YkZIdkNoT2prT2w3MDFBSUwvRVUxdURNd0JGZy91SWxOVEdDYzNHMFFjYld6?=
 =?utf-8?B?d0szZ0d6a3pQWEUzL0RmdG56dG52YnlGeDhnWDNPL3k2bUlmaHk2YU5ia2h3?=
 =?utf-8?B?N0hSQ2prajBTekVnRHNGWGN2cVN3NFY5MmIxd29McCtRSGJMN2ZEZkkrYjJz?=
 =?utf-8?B?RkRteDZIeFlzaWluS0t1NjE0VDNJREFQL1BtbGtUMW1odlpma2w0RnpxTTk0?=
 =?utf-8?B?L3RHYzh0ejg1SDZSMWYzVDQ4WEl0MUl0Y2FLS2pIaGdMaVMyNWdMZkJzckpn?=
 =?utf-8?B?VDhkQWNHbFhGd3RJVHRtYVluVlV2V0Z4UG9PUWxTc3VRNzdUWTVnTm5zZ2kw?=
 =?utf-8?B?Um84cU8wTDFYMHpWUkhxcXNhZ0JHZitIZVNyUVhOS3lkK3YrMDAwL0syMVgz?=
 =?utf-8?Q?oV3cUBIzxuvh7shmId?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 100bda56-a844-4b92-6998-08df54df33df
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:56:13.6020
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /4OrzROvZrwAWVLSBve60YqtYZtBbXvd++X3F3qbNA2TUP8EuVMrSiy03XHoRzXt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7656
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 487A480007
X-Stat-Signature: mm9wt7yzywc65zjxoh37gnwp6i9h1f84
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796702180-360922
X-HE-Meta: U2FsdGVkX191PkHIPX14QHK506OboxaQVSSoexDDqIOnBvpN9BxUKMJNZl+MsZtolF6kfLe52ChsC4achB86gJT7ICA7W1q+qpsV+0WA+ec63CsIJ1dzmVmtnnCxULLZiYuKLJTGdPSJMcmMu/eKDMAjIgpHVs34u/R9mpbBJnJGnj3DhC28Owk4IZIrGQdPh8xGiPkzoy3GVyeFJDC6WLm+gbhVx9yQgzvJ6KweRHVk9xzd8+v2UIL+XL8Bh+LiiapkvhlPeviIpgT5v6eHXBFY1N+ou3HwZxgHE6wi937TaFw5X8hKu4dZk7Gy5/NEZbxhDq1Tp1rOEFUMxOzJWW4yfhdjgHA1a8MwSxD0nA1RghhJhTKaNbRLHMUzFol8kvtag8TnS8RtOyYjohxi4AQzcrY7zslgJK09vuyeG6qOmhPPYS3VajU9ltVeJ9Nb5pZlhkni6FVTtwVcA6KYI7rqsHWnd2WnzLdAYOVZTqYnFfsAeX7FuFFbt8+X1K06wkLZ4I91JYHAp5P+FfZY5TRZQGpyK40A6r2cnJxSAJM8pqVYBGF5UmapZvTSdLeL0CsatXByxmg3YAWEbfgR5eZYPExkD9SdSIDdE6MzBbgAhiHWTmstIDNp4qfW6ynA13QGfUM/UleS/6Mb2sVkS/Lsw6gwmP7E87NR8lwobNuMCqPBJLeNaOJ9/nqSTRwE0ihKVdIv6PrBpp3/OR9gOvf85fYMh1suxe0f8RzNGmgWTerYKDga7fls7FyKeGbCOZkWuVoM8G/hpUDMnWHSpp+LuqfhBteVMFPpSuPzhg2908oK6OBGCtvmXhMiBa4k9RcgP6A3F6p+RVkJhCNCfO5uBoSecu7AjQEMw2iScugTrWR1KC4D9BVo/SrJZsz5lE1DbTYHOKLhAPGPp2yGOxeffS1kjadvWZY5mArCPFkIds+FW1BGYXiceO7sw2gnPJVa85Pi0vOhPUbjpmR
 RZWZfvgq
 qG1pCJ6BKGBBGMAKqNpchUxiUMN6BACZmn3DtAqA/bKkB2310WreEEonr6RDpo+rDuEjN1brdcHyud93t3+psEQUndeCMz0b1YggkaW6TFhjrM1DZBhomwiZIFI2VHr7VNVOX20pvTY/mKZZzji158fkSHSGb+ptSlV0dME0TTI5uWFCBOMkglbRPXM1bSBkuwNrz27FjAxH9Ml0SaJVaL5LzwCRJ7oSF3MYdfPUBMZvMBxVRkK4kCaDA/PnjW7KxpsFBKkcpw+RINXNLx8D/f0zRrd+x6BX/PJsS3wUTp6Lab7sZG0dhRrZiIQxu0bELPw+5tYUuVWwOZX83GMALACXVIRR4IkTO+cQaGZa40bdp0ddYssAHwumqeABBrpmUFei+3A2Q2lEMc9SnhqXhIdMSakB4vrnDbndK2HPD4uxKahK/GC5c3GZxxdpixdOBSfU2uTCaj4bulJw3DzY5yE0HBv9VJR+lSOK0nDdo6iiVENREkDl6Ox0WjtOrZXDVpC6LpJUaOKnzy62CIjf4HeyzFLg01WTerchsDVJ7VPk+hAsS6ax4IbP3Nu+la6kstFhJjx175Or05JfXswgt4ccEGqVCJQi70tI4T3usOvzFgIMYjRxE2JhBVuwSxkxjbD2u52KmwLqfvmRiZl18orIat/mjeWdQs1cyJgfdAm5sU30q3sAhetOcatoAxK+U9oxsVRkBe0YOHeJONqciKRl+8YW2ZLvhl0jMzyUVA7NJfosR+vraK0GU9w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 10:48 PM EST, Zhiteng Qiu wrote:
> NUMA balancing migrates one folio at a time. Since commit 7e12beb8ca2a
> ("migrate_pages: batch flushing TLB"), asynchronous migration has used
> TTU_BATCH_FLUSH even for these single-folio migrations. Deferring the
> flush can leave the mm with a pending batched unmap. The next
> change_pte_range() call in the NUMA scanner can then flush the whole mm
> through flush_tlb_batched_pending(). Concurrent migrations can set the
> pending state again as the scanner walks the page tables.
>
> Repeated full-mm flushes can prolong the scan, leaving
> mm->tlb_flush_pending raised for longer. On x86, pte_accessible() then
> treats PROT_NONE PTEs as accessible, so migration must flush those PTEs
> too. On the test system, which lacks INVLPGB, arch_tlbbatch_flush() does
> a full TLB flush.
>
> Choose the unmap flags in migrate_pages_batch(). For asynchronous
> migration, retain TTU_BATCH_FLUSH if the current task already has a
> batch to flush, even if it covers another mm. Query that state with
> try_to_unmap_flush_pending(). If no flush is pending and only one small
> folio remains, omit TTU_BATCH_FLUSH when folio_maybe_mapped_shared()
> is false. This lets try_to_migrate_one() flush a present PTE directly.
> Keep batching when more than one folio remains or the folio is large
> or possibly shared.
>
> The bare-metal results below compare the baseline with v5 on a two-socket
> Hygon 7447V (384 logical CPUs, 12 NUMA nodes).  Both kernels used the
> same v7.4-rc4-based mm-unstable tree and the same two Hygon die and LLC
> topology fixes.  The benchmark combined pointer chasing and allocations
> across 384 threads on a 120 GiB anonymous working set backed by 4 KiB
> pages.  For each seed, both kernels ran for 180 seconds with NUMA
> balancing on and 180 seconds with it off.
>
>              Throughput (million operations/s)       TLB IRQs/migrated pa=
ge
>              balancing on       balancing off           balancing on
>   seed       base        v5      base        v5          base        v5
>   1013      17.41     27.88     26.85     26.98         207.5      29.8
>   1019      18.46     29.12     26.60     27.08         199.7      26.1
>   1021      25.57     28.33     27.08     26.85         181.0      29.1
>
> With balancing on, throughput increased by 60.1%, 57.7% and 10.8%
> across the three seeds.  With balancing off, the changes were +0.5%,
> +1.8% and -0.8%.  The last two columns divide the system-wide increase
> in TLB interrupts (summed over CPUs in /proc/interrupts) by the increase
> in numa_pages_migrated in /proc/vmstat over the same run.
>
> Link: https://lore.kernel.org/r/20261122171706.9376E1F000C4@smtp.kernel.o=
rg
> Signed-off-by: Zhiteng Qiu <qiuzhiteng@hygon.cn>
> ---
> Changes in v8:
> - Rebase onto mm/core for-next-fixes at 23762a6174f7. As David
>   suggested, use try_to_unmap_flush_pending() in place of reading
>   current->tlb_ubc.flush_required directly. The helper provides the
>   disabled-config stub, so drop the local #ifdef.
>
> Built the x86-64 kernel and modules with batched unmap flushing enabled,
> and eight UML objects, including mm/migrate.o and mm/rmap.o, with it
> disabled. In a two-node KVM guest, the uninstrumented kernel migrated
> a single page to node 1 with its contents intact. Traces from the same
> guest configuration showed:
>
> - Writeback: in the initial async batch, the first folio returned -EBUSY
>   without queuing a flush. The second page's PTE was flushed directly.
>   The page reached node 1 intact and no flush was pending at batch end.
>   The verdict uses the initial batch because move_pages() can retry
>   the first folio synchronously.
> - Eight-page batch: an earlier folio queued a flush. The eighth page's
>   PTE flush was deferred, and the pending state cleared at batch end.
>   All eight pages reached node 1 with their contents intact.
>
> In a separate 192-vCPU KVM benchmark with a 60 GiB working set, v5
> throughput with NUMA balancing enabled changed by -6.6%, -0.1% and
> +5.5% across the same three seeds.
>
> David's review: https://lore.kernel.org/r/67d6514f-13c0-4dab-82b2-58fb2c0=
4d71e@kernel.org
> v7: https://lore.kernel.org/r/20261205103115.2552729-1-qiuzhiteng@hygon.c=
n
> v2-v6 changelog: https://lore.kernel.org/r/20261205062847.2517357-1-qiuzh=
iteng@hygon.cn
>
>  mm/migrate.c |   40 +++++++++++++++++++++++++++++++++++++---
>  1 file changed, 37 insertions(+), 3 deletions(-)
>
LGTM. Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

--=20
Best Regards,
Yan, Zi


