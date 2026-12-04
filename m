Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88C2D606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QQmFwr6k
Received: by kanga.kvack.org (Postfix)
	id ABC9F6B05B5; Fri,  4 Dec 2026 08:14:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6CC76B05B6; Fri,  4 Dec 2026 08:14:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 934FB6B05B8; Fri,  4 Dec 2026 08:14:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2B36C6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:14:30 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BF5C4A7DE2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:14:29 +0000 (UTC)
X-FDA: 85506344658.20.DFA817E
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013071.outbound.protection.outlook.com [40.93.196.71])
	by imf28.hostedemail.com (Postfix) with ESMTP id C4AF6C0002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:14:26 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=QQmFwr6k;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf28.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.196.71 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796390067;
	b=UH/sQ9SYyk9RhHh5TxhoEpheugoUUHyDD0Ebp/DbFM8Ogwgdwsu5lmgWSJbLGrZ1ghChyd
	X/yJXv5mZjZi/5XJmrTBhGjBTvG3qgv04r1A/q9wrFbrHZ93ztpMv+TcfIIfWzuHroXgrx
	3Z/zwZXTddcQU3IzcC+8fMYcJSqZ5bI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796390067;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kptLLmM7/FMnaOBYzoZWhj+kxSbi89rAsHK74vkHNq8=;
	b=zaIhSw4id+WSiI5MEHRsVxcllUax4qcSPl3jYaQ3bp5XmEV1jvUE4x1e4xNU7vyvEhV9uC
	doGZU92p8r9Riae/LCqkhYmODAsCAyEZn/b75SwaVHSDu4BXV1QlKdIvKX4YqAVVikB3Qg
	H0kfEwHFLNhj07uzYYz82XG82Mxbc8s=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=QQmFwr6k;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf28.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.93.196.71 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uLq/gPTVt4RH4Na7e55fCtggMyN0fsS0RFK9EaMmJoMhYqoAlKRiJtZpSEhiZKl0UJl8rzlwjFmybs92BPtEnfdF5S4uwUtdwJALtWdSJVxxvvCEoj1XMGtjxzaHVlxYVUulTvqQ6lgXxORE/EpU9Zws4C3hk/s8YMSUT6tjhjecCPgbBE0mQUS5TIuyOhc5qs+aBly3ye9vDEKnNZTCagV8bzlbhqpgFbPawhup024NqRxf2OjyaPKlG+tiiX/gsOriNtOxmOXEP0xBMl7NSrakQRnmxBeMS/qbm3gRazBPQZLZxzjNmzo7c0DR3lb7I4R9g0bC6xde0AxxQTVx4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kptLLmM7/FMnaOBYzoZWhj+kxSbi89rAsHK74vkHNq8=;
 b=BSCOxZknMkP5tEqanOaOCPpNZRmbYe7snlhD9xPrZUUH3q2LGOge7n4+cr8pYGMmyW6jXV0qaaEt/877KEOcoYCUlp6EIypzZKrFgkw7jOAKz/eiS6j1cpkUc/Jaa4aCpyFpDGdwh+TzTDJZ8y7j4TDHsIVCAO6iEfPCgQMB/eW36tUHEh6/aJXCvJOkQO/eHExcUUjF9vj4ClOT/+FCApYIuX12g6ltq2HJFagkhmYbn+j8Yvg5l9HqFM/bEeycHuAgjV9HyAlr5c6SA+rLiWJ4wNBJ6dbjMOtGVfZgxQ4lPhxiotlbiSYUf4FTkBYCkuYEnQQufmWAPcaiDCT1ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kptLLmM7/FMnaOBYzoZWhj+kxSbi89rAsHK74vkHNq8=;
 b=QQmFwr6kT1fDif7Ks73tgjFBDP5Ee6upKGhwRpTUgzUITKW9K3bAMnO9/mPfr9gxAlK5ChQNoJQMCmCm7MCfytkO9wGJbts5Ozl002JV6jGkQG/eMNizK2FJRASK2iOCeR/ljpCOwSw1T15qgfNWcsh+dcd6NCnlYmEM+R2wJvM=
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by CY1PR12MB9582.namprd12.prod.outlook.com
 (2603:10b6:930:fe::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:14:20 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 13:14:20 +0000
Message-ID: <764ca500-d9d9-45d7-98da-f3d751a523e4@amd.com>
Date: Fri, 4 Dec 2026 14:14:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] mm/page_alloc: fix lazy memory acceptance before
 watermarks are set
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, Farrah Chen <farrah.chen@intel.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 pankaj.gupta.linux@gmail.com
References: <20261130172641.237214-1-pankaj.gupta@amd.com>
 <axIk68m_nFeAKFij@shutemov.name>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <axIk68m_nFeAKFij@shutemov.name>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0063.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::10) To IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|CY1PR12MB9582:EE_
X-MS-Office365-Filtering-Correlation-Id: 6eb9949b-7bb4-49c7-a938-08df520881e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	rbJE1brWl9aBp6pQDfB1lx7rbL4mJQnLgJnjOV50DqdUYDOHHuJhbsEsPEJWaEmztIV8AdYKztelz7ZA6jSYEZF/SIrpkmfHgBI5YZz64+MCYsPwnR2mc/rcRo/ES+9/qfRGflQPCnDOrn2xFSi5jAnMO7K3wbaQEeiNMIpVDG0dpIsp7NtTDZb6YVOW292+9W6lfhd9dZHYzoxAadnSEWqZh/pAY9EVLd6um7Wba9QtEKf8GVrGcn800kzhDH0MoJ62QLNoyvzoI+Y1xWMpT7Aj5Dt4Cj4wwg3tOLq2dUEhGGm6pt8nzPOIZMix0PhybNAxoRcRfZw0w/k1feqAEa98xwgvHNZkG4aiaxosJoK0yqrm7fe8Pae2oHwvgZdluHVTif9i6lZgfb6w41ECDnxZg+O/bPMSABNYudLMrpLV3ahU4Y10VOkwg2BInS/+1P5M12BG1wTBCUPz7bYWuO+iPT/ff+rAcMaSC7c+e7nLSdjldwehZKNpnuOT8F6OhTaMDBatkAP66MC0ll/3yDYWyNsKkSMpQCv6RXbDOdmbK1IAZppuEyyIoEdGkRv61VmPRtby9QdEcteGWgipRApKj498J0QWx0o7Sf40ZxxeyMP7qAZQgvXXpHbtheWZv1pQTHS0rN8y7h4nsCD4xb4buZjdJvJ5bLR09H7KQvc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bXlFV09XVlYvU0p0TVpTdHF4ZjJoM0RvU2lVMzl2aW14d2RRclVaVDU2YzdJ?=
 =?utf-8?B?SFBjUkdHMlc1TGlkUlJkaFV1SjNkdk9yVSs3dFlmWVdveWMvMk9EVWdGVjBQ?=
 =?utf-8?B?MmJFS1dneWtydzc2bzZUZzdCOEM1cnFIbG1NRUF4dEhJTytoQkRBV2VLTkdw?=
 =?utf-8?B?VHZwR28zR0RGblFFVERBaHRXait4MUJySmczb2FUaEoyZE81aVNSeVZORzFO?=
 =?utf-8?B?c1ZaNW5FWXorSDNrOEdiT25pdklWQ2FHaFNOdnltNTFkNFpGZ3pqYjNUL3h0?=
 =?utf-8?B?UU0waVJtUVVST01xazNyK29OelA0VWVhWDNkZkNzekg3MURRa3pRVklvV2o2?=
 =?utf-8?B?Q3BNQUFFVHdtdGxteURNTUN4ZklPYkt5M0xsOVBCaG8vZFcyUGFaUXhMblpM?=
 =?utf-8?B?dFduZEZ1Sis1RkljWUZqQTEvZGEwdzRpWmJEQ0NVc1ZEMFdIRFJySGNaSy9W?=
 =?utf-8?B?MXgvaTg2WkhuSk9iM0s4YXFzV1lmRkhuK3NLeUhsYTVTVnZaT2JuNlF2STZG?=
 =?utf-8?B?UjJKN2hpR3F6ZExvTmpUNXFFMFEyb1VabjNkemMySUQvcHRKZ21Ja2VrZFJJ?=
 =?utf-8?B?TmdXalhCdEZTYVpodG5PNnZPZW1VYXRmbjdXYVZJN0FhR1ErYjhzUHpPcDRx?=
 =?utf-8?B?dG5QZk1FTmJ6cUREU21oQ1IxNThNQ21sRjMxUGdnem8zZGRydWc0VWFDeHM3?=
 =?utf-8?B?MWtpUmRvdi9GMWJsUER2RW4yQW04T2lpVnlHRWd0aEZHK1lKNllkTkNEWUVt?=
 =?utf-8?B?QlA1c3JELzMwZkJiQk51SnlnT2ZMRTJ5STJycnJnVWNWcytyeWRBUTg2cTJP?=
 =?utf-8?B?Y1o2dGRqTk4vY3RKTThmWklWUkNHYnlSaXFaemVTLytOc09rUG1MZjJMOFlj?=
 =?utf-8?B?RURRbzF3Q0cyK2NPeG55SnVUSmJjYUhQdnVBekFUZXpMazg1enN4d0szKzkx?=
 =?utf-8?B?Zzc3SGNXbGh0V2dLL3V3b2lyQ1p6YUVYR2xDS2U2aDFqR1JMR0U2cVFyb0tJ?=
 =?utf-8?B?c0V4WkRXeEgwSmxTK0NXMzJwOHA3WE5leVcwdTNNSG1FQ0FCbDNEOFdNNmJW?=
 =?utf-8?B?VzNsdE9nMlFzVXdDM1dTMzhRQzJwQ25wU2pmYU5neWZSaC94amUzQmpOdmdt?=
 =?utf-8?B?c00rWlgyN2J1cGRweTc1aVVJbVdHUFVkYnRDQmtPNjdFSVdkcjFIbXFCcjBl?=
 =?utf-8?B?VkhIdDBzWG9JMVlRUC92bVNzcEpwS2xVdlZKV0VCcU1ucHdZV0JPUlZEZXkw?=
 =?utf-8?B?NGlNYXFJNWl1WDBLSTRmZ2RkaUJQMnpLVXhHQVpYUGwvWTgrMmJVdTVlUndV?=
 =?utf-8?B?ZGQvSXhyOWVTUGdtdXN6RUNkTHFEaGFLZEdic3NoMVIzNXFabWtrNVhVZGl3?=
 =?utf-8?B?SjkrVThVdCtFcUw4N3kyS2Y2NkduTEtJeGJVTWpXR0FTYnZNb1ZYcDh4d21U?=
 =?utf-8?B?YzhUMjM4YU05WUl3ZmcwelZPZWY4Y3I2OENXc3pZbGk2bUJJdnhuVG1NZElv?=
 =?utf-8?B?UjJvMjZ4NnViT2RUSUJMaU85QXJSWkJiRnFScVlVNXQ4c2x5aTRLYnkvR3lo?=
 =?utf-8?B?Rzgxdjg2RjVWOHM1alpVSXRvenRNbmlibm0vNWg1L0ZrWVNWUjA4ZlUwdnc3?=
 =?utf-8?B?VG8wSkpHMUZXQzNwb3hIUk9KSlJLbnFISU52eTI0Sy84MnVoejREa2FDcjcy?=
 =?utf-8?B?bzlRcmp4aWhhdFd6M0tnNUJ0Z05mS2psNHZvMmhVOE85eGZFZDZ0NjVEUVFK?=
 =?utf-8?B?a1NaL2pZMlNQeFFCa1BoQTBPVkdOYzU4NlFGWWxIZ05BTjExdUlUZGZPY0hu?=
 =?utf-8?B?eWJRdFU1cGN5cDN0clJ1aE5xK0xybXJmRFVxanJ0U0svTEpzTlFkMXVhY3Fu?=
 =?utf-8?B?elh6dGU2NURYY0JxRS9lT3NiQUZIdGE4S0tPdU1jMGpjdzRHcGlpc3N3QXZB?=
 =?utf-8?B?c3ZTQ0hYdC9jY3ZVeWVSNEJKSFpINU9CTUdudHkyczVrQ1Y2UUw1dk8vakZv?=
 =?utf-8?B?UFgzamZIc093YXJqT0JMeGxVUnVEZXdBV1ZJQ2hrenZLRmZpWjhoK3hnSGVZ?=
 =?utf-8?B?NndRSlJZUEk1MTNJZ1MybytzTVFqM21mL0RqVFlPN1JzVEsrYTk1Um1tVmZF?=
 =?utf-8?B?WVZKWVBQMHVkTGdlNTBFWUhmSVNzdllCMmVBRG0ya2F0c2JmaC9KMkswRE5p?=
 =?utf-8?B?a0tXU2NSYmM2aEduUmkwRE84aHgxYUV0RVRTc0U1bk1yVjA3ZmlvTTZRbkJX?=
 =?utf-8?B?ZWZUVWM1eUt0N2lQUTJjTDZmdDdheXdkS1plUmZZZkVkZDIwalZvbGlIRTln?=
 =?utf-8?Q?RJL+JBgDEna8HYt5IR?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6eb9949b-7bb4-49c7-a938-08df520881e6
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:14:20.3202
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TXK4/zicJu4T/P6xFSndlTe7rlzVWxAqmsq3nCOTLP0aefBXx1l9LTzwpF0fGIst749s9YhVSCqJHwuH4F/+rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9582
X-Rspam-User:
X-Rspamd-Queue-Id: C4AF6C0002
X-Rspamd-Server: rspam03
X-Stat-Signature: gg95hug94o15xxdcogbof36ot9i3a4ty
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796390066-771513
X-HE-Meta: U2FsdGVkX1+mrbYqJa8LQDRRBxh2+vFLHIDloYwFHvqgSWs9tMv+B+w8HR8Aep6oFf/tr+mBnemrEBWK0sXEghCLDe37ZNKTciqmNVBJi4CnnR9VjU7PPOIySUc2Sr3L0PL2jmmwsoah2Z0JlgJBKQU2iN22diIasSc5QASUw3RMa9Q6CO6xGCJtTM6tpaSpbFfhS1PD4mltH2RmLjSuDNW3Ug92EQJWTakrkmWq4nPIDlxr9DNP8I1nxVbCMWiPPnbiLgd5mn/lIP8HJ9nF4tO49kAiZsKio+X8tl/W5tAdxq3+VgsFiR49JkRtKRiPEtYR6YN3DVYe23r6SlolNTD3gz1Ikg1LoDyP+cSh0/OHmQCV7p7y+/MOYs7PAtvJISu5UA3JMU46S4N8bO3k1TaqCMkSr++GaPpH56qCuCbKa9XRt9D2/mh0+RFeuMflFRJEhxI2qiKpg2vMwNwRXf3Ki08Yotw2iXMPD16p0gICsAPXjiwy56H6E3P1CAcHphSMVsUz0AvNm5ZjlGo4rMJAYY9YibwwFy19eqPAXHfBkQ7BhAGbgt04ll+NDikWX43oj47IWkYtQO9WXLUT1eJERmqtDp0SfnQsD8x5i6IcLaYfK+BFy3RukSOY0c318JDkUaCiFju7y87fUqkfHSjzXe2VfDdqi1HOYJzZ6IVxD6j+TTENoANFvqAucF8g2uH/bDlaOGZ6d+4gZDXaWiU1Y7JJKEZg4LdtTr47XwSWT/M2QRwdsyIiEMwEXGKcaFBzG6mnzbYSP1frvE+xzg5pyI4ZV72WvKxelwAKjcEe8zxCf4ah+vkTc4oobRpzzXpKvBIeuHqd0yb78jBJDeUQQxIgRIwgTasHvyGdmr0wONd9gSCWvvQ+OKQaDU7mo/LzK2RuawA7AfzzB7eRkILowfgxYNwyqawImRZMBwaHHRgXMlhYU7sVyqU5bMqBQpSBmGTqj3gpF5H9ZkZ
 ufL7Qz+y
 on9BxBfdDwL1Tb8IB4lj5q+kmHk4iXfq4Mcmj5xLwJskkfSUtFDaV8VNgA2WYqWwnabD4sCjCjI+zDNF17yBCPEK/m4MRE5x9lnDBhtOD6h/46is86IFf7s5fUsywRPB7ksmIQQmGea0TprcminE+w901ldvFnYQTe9RheL4JuoJCkNDwhoQ575PCsPCLdZjxvJ/fhulPj39zc+h97FaeQ7U4USo+UnxkO0g33bf0BD6XXaGSTRclt+5TAu5GBA7p6vaBVk7HFSTInOBYh/Pa20MkbdiNifXe3pQfzWSg3URfF483+eweJ5X3BZuHGlQsIh9KO403jBq85KrFaWHYwNb5Qp3VdEq5No9qWoE/VaiVe8A+lauSGV0hiHnj79UyUpaUZgSRQ8EOk1G9uhUYDwyF1XJEPTTnDDd9d7c+wZRk4nxIQhcRZWgSQPSy4X7cKSr60tS7IXij1wko8SCfGJPuW1GSMoP39k9LamE1rtBzvGav09z/PII9AdkxN7efM/dFpCV3kzXrTwF+LYi8JYbOCD7x3D9gY2I3XsvTjX5SZG7UKbJp8On3PKiCAsTCwFyYNbEnjIKIbcqIElmn5BZuYJ04Khur0iHnLWlqCx5mFFDwGYjcKGjZ9tkMPk6gso7oP5FhdRxoslJ2e9rSJYfwfkYzVT/oqm7b1N909kMN0+knaicC12MU3abqlq2i4k/Z1p1Jm8niQw7zNcyRJi+7FRIt7DEs8X9m4TCEwVJLu2xO4ZsYg6pYJpumb4byvvfX8urJIdbSG3X9g4Ntlutf20M1hMjb/bx4CsBG4JByZIbOYxQOV4iLIeLFaswaGVkxWMZkgtRf5ZMln+QZbOd85Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kiryl,

>> Lazy memory acceptance should accept memory only when it is needed.
>> Since commit 800f1059c99e ("mm/page_alloc: fix memory accept before
>> watermarks gets initialized"), one MAX_PAGE_ORDER page is accepted on
>> every page allocation until the zone watermarks are set. On a 19 GiB
>> SEV-SNP guest this accepts about ~14 GiB during boot and hence reduce the
>> boot time.
>>
>> Patch 1 renames cond_accept_memory() to accept_memory_to_wmark().
>>
>> Patch 2 accepts memory before the watermarks are set only when an
>> allocation cannot be satisfied.
>>
>> SEV-SNP guest with 19 GiB of memory, memory left unaccepted after boot,
>> before and after this change:
>>
>>               before      after
>>    4 vCPUs    3.1 GiB     14.7 GiB
>>   64 vCPUs    2.8 GiB     13.9 GiB
>>
>> This also reduces the boot time of the guest.
> Numbers looks iffy to me.
>
> The table puts the difference at 11.6 GiB with 4 vCPUs. At 4 MiB per
> allocation, that is about 3000 page allocations before
> init_per_zone_wmark_min(). Where do they come from?

You are right about the numbers. I rechecked my data and found that I 
used 'maxcpus=255' in QEMU for both runs (-smp 4 and -smp 64), so the 
number of 'possible CPUs' was the same in each case. So, the noticeable 
change in unaccepted memory, I see with 'possible maxcpus=255'.

I will run additional tests and send more detailed numbers. Also, I am 
working on a v2.

Thanks,

Pankaj


