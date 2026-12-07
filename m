Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBBF3606A338
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j4vdsDG1
Received: by kanga.kvack.org (Postfix)
	id 5FBB36B05BD; Mon,  7 Dec 2026 16:39:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D3696B05BE; Mon,  7 Dec 2026 16:39:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C2A06B05BF; Mon,  7 Dec 2026 16:39:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 17D1F6B05BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:39:06 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 815181A0982
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:39:00 +0000 (UTC)
X-FDA: 85518502440.23.75FAF94
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013004.outbound.protection.outlook.com [40.107.201.4])
	by imf15.hostedemail.com (Postfix) with ESMTP id BC391A0013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:57 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=j4vdsDG1;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.4 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679537;
	b=PDHyULj5hFb4VV8nV6BQv292n0jMT1myBtcxVBKymr/q0SiKWLzzbX3uQ7tpkpPkLxyShq
	v7fZ9dH5YfdNN6dcysJnzBPqLSrJ/JLQJ5iJ01pQyKC0mWOiRAJyVpf9JRVB6QrITsZZiY
	LMVMcQGmeC16wa249SZmYxR2dCYEzgc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679537;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4d1ETeEcLK0kNOm0Hpa6C+GwIwFN3Sca7e1v81+KUOA=;
	b=aOFB1GVCxSaNbwOjWMl+N51FQTZBPKwFWw/u7o9n7H2Nv7AOSfhPvD6wIpNKOhydenDQg6
	IO1CXGwa1yr/UW9XxczdtKM41kY61IxHlexcWvAFYETBZM6r8VePGh4QEUw86J2WADEeRY
	oDHdsAM1QSvkdynQuMSp9VEW9IJH2i4=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=j4vdsDG1;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.4 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XAdM43GTnW3eusrewLLHBl07uVYN7ROCEpp62hv44Zf8gQBrf6XCKdEgoVb6Z+fNs2/aD2iutjcUW42/EUIKGWfIIlM6aU2cEW5ff1C+afbAHMA0DMicoem1vDiVkMWmEDih4sBNNy+A/y4inCs5WHIP0CA2bvjbivlHGi02fRMgUmdW0Atgi3YzJOyn/YVFknY/i+GT0sNnjT7XtZ9rdTZoheuDBmd8q2R4ZaE3dfoPE6VSU8Zx3/DMKjMya7u4CGkg+nyAgXeH+iQNoBxDAl4WLNqYzQ+NwRLEQaNf8P5Amr/1KFusKKG1migQvOO3rfMxSMS4E2T1r+olT0dWXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4d1ETeEcLK0kNOm0Hpa6C+GwIwFN3Sca7e1v81+KUOA=;
 b=h/mHQHDUoBxFaqmKvyf409n4nzsauKv47pSp62j3fgW+ndtGpjUJvSUhUjFcWSaN9M+ZFFL7NH3/jnXd9+31ZEf42QjIsBa8rz+217Hb/ECjiDEIsAbrZnqwV8FMSRSzPwHZc6UbBYRo4FK4+SU73armU6haUwc3DLXBD1dzYh4yT4f9Ih/rZVk0iuMvG9RgA66WVXt7A0DtE4V4DSObGLV4mwvwYhD2m7D/wxNgn01zFVThzOeHKwE8eoXWI04MkXLIUtCIFPYbW5QFlfMWIXzvo2CyHEqyNeVEl/UVFzGk78BFBjhl7JMhykZYzcaOYei5ClG5fYJmNu7/CK1GIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4d1ETeEcLK0kNOm0Hpa6C+GwIwFN3Sca7e1v81+KUOA=;
 b=j4vdsDG1b910ZIICNuBuJr7Cb2G6NKD1ir7Qy+UtHXBQLTzLJl5paFztoxR9ffbtnJZT8t7zdgeA8EXSXTTuSuu885N2qZWSFgtja4EaOwgasAzZxhri8mMrwpiVxe9KhMWuz+d1CK3RW/wNDVN1SCtV9wnVuWZR4mv86BnMDNK3BnWjIBumyIyLx9Y6OyGRYqjwlyZ2fukJ0zV+468EGubvQWitEqnJhdBdWa4joWAWFogyGqnlpa/K8+/8YH9AUkEG4EE8SrHghp5ZMUZmmTj9QQpC4k0L2qNoZNj21xzvxV9svCmJoqIZB4+jgqn6n6hpzoaJwB3utsCWnd3VYw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:39 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:39 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Mon, 07 Dec 2026 16:38:09 -0500
Subject: [PATCH v3 08/10] mm/rmap: re-enable discarding lazyfree THPs at
 PMD level
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-8-1f2bc85c5583@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN0PR03CA0018.namprd03.prod.outlook.com
 (2603:10b6:208:52f::20) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: a9a15381-74a5-4a53-03b9-08df54aa7286
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	DuAV0hIFxlmwa3DFHoc65Va6+Itls6MhLDzef/BJ3POm5ntzAouallrgvg9UR60IZ8Y/tDqoshWHP+0ZNcMD3dOG2NVibOFrTwHaloXtdRfTG1WfRx2vbQjM6r26+ufFr+x+z22c4f2g6fvS+mvtiuT9dm/URYomThrqZQuppDiL+ppLkHW+e2Gj2+eemthiufB2DxSALJEqOQi8nKYoJDYVUhcvIN63B/x+O3Vm6tgjw1zP3T25eDji8mH8jxDXiOwZauAttjiArLwMHSo0Q60f/7v72wgdii28/Rzp2tSAwYC2Qe8zws7Gqol/3vt74NWwNCn+FMgeAkQnv2S09jGL2izme5aBO9A1C1XrCKeAZ46zooUFladPvLVNW5VEqWjJETIGgyIH0WRPEDeHpe9Dsub05+7x4MvrtbVqSUXT2by9nr3syzAGwShoi2HvpU6mehWryO6xIsPDHe2LbTr7/qTQAyjJ8vwXzMP/xmDpsSXgt+KEy3XyhZOQCVZL6fXRDyf+W2Ku0d2ZTDZraMrIMvbf5hlc9eK8CL33y1VuxlTRAJe3wSHYbUyNp0Dz20Fb9kQL3zM/rTiM46R2fYdHZi7GhpWXIL81anJbfVxvsSjXEKSCJT2BCP33akidcPf4vDCpHHUC9kfi0gMOXzyE6Z79uMcpD5ycL7Eqg0kCKOcqIV9TDiIhhjMAnL22sZ8uYpDsXrNw9lAIfDth4w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MkplelNETWhLNDl6MUtKclFEdnkxN2tYUWhSS0lMNEJBV0I0MklxZ0NncFA0?=
 =?utf-8?B?QnNBYXlzYSt0M3JvUnk5K3lTczlNNTRxQjlHSENMSy9xcFVWeWI0Z0JkaFRv?=
 =?utf-8?B?WDVNbzkyV1pySVFLUEdHMGpLR3Y1UHI3QUwyU1FQMFVrd3NsSEN0cTZiY2dl?=
 =?utf-8?B?ZFpLdTdpMWRiWHRxazR0d1F6UE1kVTUxRjVrZVc1cnpYUG1JN1RlajAwWkZr?=
 =?utf-8?B?MlFrcjJlUnlXdDdzaDRWN2h1aVVIeDZRZHEyVzZ1YXlXTEJPUFdORjRDL0Fr?=
 =?utf-8?B?NWNRZHpQVlNPcEJPU1I3azdaeFgxTy9sL3FBMzViR0dZT1hJZlhPOVdQR2tv?=
 =?utf-8?B?NlVPdnNmb0pSVHQrRDNFU3IyVGhWSE94SkRsUnZCeG56aXFzU202ajVkV2lh?=
 =?utf-8?B?SlU3ZG5aTEdRK1pCVkxmcXBBeXhtUitOQkE2d2hHRFNWMUdyMEpXcVFFaVdU?=
 =?utf-8?B?Um9JYW5sRDByMWpMUzdsQkRYWVhJVWdVanI0ZjdYb3lIQ2NwZ2FBRnpIL3VP?=
 =?utf-8?B?OFdVaWpUTlU1V2o5TTZCaUkrWnFGWmpPNFlBN0k3ZUVEcUdGVkFaOG1VZGNC?=
 =?utf-8?B?QVpFeE52cnNZRVBCQzlPdjJhd1dld0JJZmxlWGdrUW9yUmVmY3ExbTV4V1Rx?=
 =?utf-8?B?ME1Vbm1tZXVUUWIwcjZ1NEgwRThRUTVUQ1FSMi9jSTRIUXRDTWtpWWsyaDcr?=
 =?utf-8?B?c3RFa1pZZGRoTVZwVUR1OERzMGM5a0gyRlBTU1M1WXRUdkxGREdxdTB3UlVB?=
 =?utf-8?B?SDhOTG9iQzQrdzJZZ1RDNGJZUnoxdVpPcEpOK2pmZmtKVTZ3a0Vkd0tnT2lz?=
 =?utf-8?B?QUl2ZFRZRmdWZEl4Q1BJak9NVmVRbnFEcDBhNHJWdjFSeVpjTWxBSHM3VnM0?=
 =?utf-8?B?MDNVWW5ZVlpRTG54YmhlbjJJUTMrNGN2RmpPNGZSQm5yVmEyNWhiQnlRQVVo?=
 =?utf-8?B?T1huektOTUxlOW5LYUcrRmJubkFZTjB5eEYyS0JZNkVnSUx0QzFQWDRIRTFF?=
 =?utf-8?B?VHlZVW1nVEdTR2Q4T3YvMzQyNFk5VnZRZU9hYzhibGtmdUFMUUpoSUUyRW1L?=
 =?utf-8?B?THl0L3VJZjN6OVRjNzJtckV3RExpRnp3aHZNTmNCbk9nZVkvb25UYTRDYitL?=
 =?utf-8?B?Vi93MzVtUkd5cWwxV0NXUUU1eXZoVjdYZlpiTXlMRFozTCsxZDlDN1QwbXY5?=
 =?utf-8?B?YzVXVkVlcUowSUJBSHgveVk0ZHVnSytYZ0Q2TXpod1lURytPZkpuTisyZmxC?=
 =?utf-8?B?QjdMblZRNDFMVjJ1TSt6bzI3U3RTNzJIdlNTRFJWK0gxTWIzUGVOZWN0elFo?=
 =?utf-8?B?RGNReU9aZUo4WTZpU3EyMERCdE12b0ZtNXJ1QkpTN2JQUDNSdzlxbzhRWElx?=
 =?utf-8?B?VTJJODkvU2xpZTh3RmFnZFJNQ2hGS25wSFBKWUh3cHJYR2ZBS3FtTk9YeWVC?=
 =?utf-8?B?OVFBVlg5Y2NVeVFQY0svUDhRQmlST3FwTzRqc09nN0d0eTFMU0ZCdG9UZWJk?=
 =?utf-8?B?V2IvMlB0Z3luRVdYUW5KNmszemc1TW9pN3kvKzJyVlRpdnhoNUxjL0pyMmp2?=
 =?utf-8?B?RWxGOEJkZm5JcVhZT25xOW1wamhPMEoyVG0zbFpPSTA2bUVOc2RxbjFvdGRL?=
 =?utf-8?B?UmZPWEwzUW9yVHhhTVZZNE44cHdWS2o4L0xYWHF5L1Z2bklBVlZQY3dlL1Bx?=
 =?utf-8?B?eUV4YmNGUERqNFBWMVpxb2NHQllKZXhnZ1ZSMTNCcXpUMU5SZUM2amowd2Fj?=
 =?utf-8?B?NEh4eGx2SHNQd2RmUDUwcURRN0M5M2RMek1SNnVaM3F6UG1WbkYxd0t1VlRO?=
 =?utf-8?B?RWNCOEgrMm9zcXQzRnl4Qit2OUJyOUhUeWJRanNnQTRrOEVMNGg3T1ZxYzdI?=
 =?utf-8?B?ejlvaDRQYWYwZmdzQzNJNmM3R3VMN3JIb1N4YzJEK2JBM1pVMDVRdEM1NWVU?=
 =?utf-8?B?YUlFSTlpUmJHSXJaVWlSVGxVcFFLc2ZyZ3hKQWRqQXBpUE5iMzhCdGEzTThw?=
 =?utf-8?B?R3FTenJzVXBDUTFmWUo3eEFRLy9oN1FHTmhxbVdsb1JiQmlzOTloK2c4cVFK?=
 =?utf-8?B?anNCNS8vY2NWeG1IYitrdERBckg3MzJsYUpLN2NXcjg3a2QwRm5IZ1d4V1Bt?=
 =?utf-8?B?TDFaZjlrMWx6ZlNSYTRuc1NyM2RDeHAralNvbXBZcGZkR3lXRmpwQVh0dTlQ?=
 =?utf-8?B?ODlYNHhqaS83bWN4anN3V3g2NmhobU8wNWlkWGFvUGE2Nk4valZMOUZhRFds?=
 =?utf-8?B?ZENPcHB6VFNhdGVNRlJsSGdWWmlHWjVzS09rb0V0cmdNZmRPWWo2V2dyVlpu?=
 =?utf-8?Q?VYMbpPwo4n34UvtXYM?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9a15381-74a5-4a53-03b9-08df54aa7286
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:35.3253
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DaMJWmSz+aorK9Zg7AHqI90PdX09ELLWj7t5PMGvZqVl0wGkQ6/Xl2WaN6QF5oDm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BC391A0013
X-Rspam-User:
X-Stat-Signature: tm3kutnggtyztoq7o1hyjeue7zumjary
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796679537-111261
X-HE-Meta: U2FsdGVkX198onouqpkprpsZdBXVwoqXjFoMzvWaF/vVSUL4gJyyxX82nIJNlKUEzx+HWnlpKm45nKryoyOago+Sp2/XklnJFiZIN4s3u2+kbjAkJeFnzAfC1Qek9etTnkJrgQiuwR11sMszcQE9JNWKlel7FyXy4O1TGTUAhmq84n74ti2Kv6EsRlfqkGmD3VLoVgEwkT0SG2d9CH9TWHrLY5WYFwKjpvqE9S3o8HgJ78vQadeFFU3X2dxDSQYM81Ku4oKzg9CKAMHjjNnvM9xjJQ52bvLbY2X3viEiWSQ/Av/g0JMDuB64GtpmxiHVQotYlM8rtj0Nm2bBPbs65MqVgh1MN99N8UHVI20q/nD7ACzd6My3loLp0oTh1tMxwXL46XAtjdfctjFcUwwiHFO2OfPWSS+0GavF48o/d7L4xFxRZbbWRGOxDMMw0ubl/LTDGVQnQSZVpesVXbjMAAXo6PcB9IL0aexxRYrl+7nGu1HyqjMwqaqVAu3J4YgL7PVnzInDZ73UU/LSrUiWgq8hCnr7qDpEpOnsT5C11fQnTsfv7/V43keGRFwoBX+y588EzCG4/g8qhthGB5VTa80HROYkki1FrRX5hr/y/fk857eQ1UiVd8e3dN3fO+BotetiCuApc/tKt7HgBJJtUQjT3QNkf7ueHeYoILpqtYoTkMcHHrU9nyoFo05jE9PzEdBX+Gizz9HPBOeZuchZ5XmMh6oXgKNYNYfovWeq3Wa+K9+NZdG1ADkH/ELo6T+JFbi6UpLHnnhwiLxC3PV85MRA68BW/OC1oqFBk95/Z7FWTIkt0KZIal/LfLhwpi85zSLl3St0SQO29JZScw0b0LnJ9Gm4wsP1A7StosNffO3vqIlRn1wd98qjqVHfpZar4n52lJZ3SR+DKYu8Jher4vXKE/iWBdyK7tPsR80swssM6inYE2/r3pxSU78MDokivvcG4sxJ340RCa++wY2
 7mO+ZAJs
 /3unsaF2HJHfOsfFkQKpAT43I1pkDTRSzl722w5FKiujWAExBTw3HLIoOyXCudeDDNy9JQAUpy14Ka0sDW+X2ylwDigbKzE+A6wi38MHFklXhoYcKu33iJGLYu5XRIstKre8n0WxU5X0/4NC6JSR1Ga1AHj+FqnCnSgOOOqU/up4iKLvF4LyUAgUppkGgfy23RvurH4994qBYdf3gpsEGzG14IhNuw0WQ1+epkyAZrizwWRCyt6UyevSyzj5hHxW2Lx70+i4I/PuRf2GQ511oJuvPSwSb0rpsug19cTvj30ZURVYjG3gOVHvs92Oku9yqkZvRlUW43napMhSgBxeT/h7+Gr7F2hPs0GVpK/NfjvSQd8ihy/orrZVXHvOtOFyWNstD09WNmXXgDXeQD+o1HSHTWZodZbnH7kUemroVJtglpfVd2hhpjKok4M3zlxodMycLhq1J6eMG1Uk5ZfB74NFoZ+0eavOVth4h7YDPVnPwo6C1mMB/X2+AAMo8+Xrbl/dHO2qAuQPuERUc6OTWdvCIOmEfk7tGKfbc2I3AeAtzBxa2l2JjyBfCZ4vTBtgYNBSkVpXky0U3m/3VFKS6fI5g6RImFFEx6Ajqmb8vvl5BEtVT7N4io03n8UIsiEJxWQqk911Zab2lqjphZgg7CCZmF6UlVlPzLJI7k1vtek9USQUHAUmcDtEUzZm1leCM/OG+TgS7wRJo9OzPlnqr2y23r58SfxpwB/Is9ZXBHQRsHleHAoNkqYdz/JBAWcF2g8UqcHHqDZgygOd7s2fuh5bBnwKvU0AvCzATsNFBQ6bQssTiDI2QJiB6/bX9RN5JKW7EdXW1HOoiGi88KrwluoWwkPJFc3+fDohqxty4W4+0KmZl0dIa/pOsoeL+jyDx1ncgCPeUc6XhqUBPh5kfSFd6HehBRA2stzB4NNZMqU8buYWbQOdBFXMmp1q1zI/vyp0NJTQFLOx1QHELunwSZQ2KGmV9
 bB5mCgxb
 okQshR1skvAv6OhLTdRZW0+fIxgOjA6VSv43m4C0IzYJsLyoN/tzfVY0dXq7qu1Hy3rE35DDhnPO8GsiKF57CPSI1CnJ9nAEXKFQmS/IX5cJ3b8p+eBbqTnobCgQUzko
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 984c0700854e ("mm/rmap: don't discard lazyfree THPs at PMD level")
disabled the PMD-level discard, because it cleared the PMD before checking
whether the folio could be discarded, and munmap() or mremap() could skip
that transiently none PMD.

__discard_anon_folio_pmd_locked() now keeps the PMD invalidated, not
cleared, until the discard is committed, GUP-fast no longer follows an
invalidated PMD on any architecture, powerpc page table check no longer
counts an invalidated PMD as mapped, and sparc64 keeps thp_pte_count
balanced when an invalidated PMD is set again or cleared. Discard lazyfree
THPs at PMD level again.

Also call update_hiwater_rss() before unmap_huge_pmd_locked(), as the
PTE path does before lowering RSS. The PMD path has skipped it since the
PMD-level discard was added in commit 735ecdfaf4e8 ("mm/vmscan: avoid
split lazyfree THP during shrink_folio_list()"), so a discard could lower
RSS without recording the high watermark first, and VmHWM could be
under-reported.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261015-anon_vma_uaf_fix-v1-0-7b977303b42b%40nvidia.com?part=7
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: Rik van Riel <riel@surriel.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Kyle Zeng <kylebot@openai.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
Acked-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Signed-off-by: Zi Yan <ziy@nvidia.com>
---
 mm/rmap.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/mm/rmap.c b/mm/rmap.c
index f0c17d2e04847..32acae9efc313 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2285,6 +2285,19 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
 		}
 
 		if (!pvmw.pte) {
+			if (folio_test_lazyfree(folio)) {
+				/* Update high watermark before we lower rss */
+				update_hiwater_rss(mm);
+				if (unmap_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, folio))
+					goto walk_done;
+				/*
+				 * unmap_huge_pmd_locked has either already marked
+				 * the folio as swap-backed or decided to retain it
+				 * due to GUP or speculative references.
+				 */
+				goto walk_abort;
+			}
+
 			if (flags & TTU_SPLIT_HUGE_PMD) {
 				/*
 				 * We temporarily have to drop the PTL and

-- 
2.53.0


