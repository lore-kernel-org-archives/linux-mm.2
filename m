Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 974A9606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hHlOeUiI
Received: by kanga.kvack.org (Postfix)
	id C14656B05BA; Mon,  7 Dec 2026 14:02:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC5BB6B05BB; Mon,  7 Dec 2026 14:02:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8D026B05BC; Mon,  7 Dec 2026 14:02:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 82DBF6B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:02:20 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 16B2C1C456A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:02:20 +0000 (UTC)
X-FDA: 85518107640.10.B1239C8
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012065.outbound.protection.outlook.com [40.107.200.65])
	by imf28.hostedemail.com (Postfix) with ESMTP id 33EE6C0015
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:02:16 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=hHlOeUiI;
	spf=pass (imf28.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.65 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796670137;
	b=UBFKWqF8SdS7yIsqc1YkPR1bR6hID2iro6TqJWquss8kqhPe16ArLA0G+Fy+nHan3Ory7J
	oNx2gUe29+DXLwEmilx+MrZBrR6DOhz9I9duGytgGVbsGLveJf0YCY3wF8YnEYqtyDJVdO
	X7fN1PtNB36nBfqn2TfHiSruZieL0+c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DphHtgr+XK/Mzez80GmXMnDsdtvEO1iXfVywfbkQu8Q=;
	b=NXnTpuESSUnIt0KBp81JpTRSTi4X83og6ZaXS1fj4dCYE1C2RfOrGaenCmEKe9Wwkc1n47
	Q8bFHpLeZGe9hkrca6QqvWf/pGdImG91lEwwxxwvE6sZfwK9XpUcpvsPu+OVfQCUM6sBd0
	+v5s8/gU9RoQLgw/SrB+UnBZT45nxKU=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=hHlOeUiI;
	spf=pass (imf28.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.65 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ry7L92e6QSSm0VTzKGoAUTk6ZOwQgYMF9D11ZD8lxkq7nMQ5IvwWVCi6m9mMoLej++uWT1nsGc5nfZPk54FQzNWRPKyirqnDLeKM/U80CGYA1aIXRqzNiSUdBxAUkVE61DMp0604quY5UyoqQMu4Ik3v6A2D3/hkcmTe9aCqUq/B+npeCRT/xCEP6nAUB1EzMlj+GDbQyzP2OZMRuY0OpPOZ3qTihOcZWesv5ns1DrjDDm2RcoRHpanCDOWeFC3Wy2YA5kbI/2GNgnrNSOgyQkM0KmztFsrZO5lsgG1/caUm0pizkHdyXQh0g1c634l+nfaNST16YtfNGydwNXckkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DphHtgr+XK/Mzez80GmXMnDsdtvEO1iXfVywfbkQu8Q=;
 b=da5sk2fI9vLC4Ep0kYE21Jwf6RfVbtyX7I7Yuj7A957HsJuXMfPBAp68f/QBf0sFB5SXxfzkF9sf53wMJ9L9HvJGpjnWjhnl0eqLvdp2LwjORiIkIdSvv0FA0oAKArdKuQwxm1aH+JbWCl7Yvtjhneqq5hrCM9eSh9td/5wAbWFCh/OI28lA2lWRNuQKVPGul4J6kAWTVicR88Z5hQoSez0xxNSnxOdpyVLgrARFDtUKaC+cPE6GgNZP7KdMAWxNYhPkLa0dAnc0bzcrnb85G8RcoF+rdsgdHbu9fG4p5wl5XKdyZE4pO19huyVURrcC9c4vZpCk83c7Y/88/RwR4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DphHtgr+XK/Mzez80GmXMnDsdtvEO1iXfVywfbkQu8Q=;
 b=hHlOeUiIum4VhjlWHz0J7dRgMLx25YMMeN09n9/BeO/qcwqBdaT3NNiB5F3WUcxCQb1sp8HV7RtdOHETl2IGnta7y9mnX8B3Y3Du8H7EOPIUzXdhEtCEo10kDLwj4bXTnCL4e1/ao2kueMZmxa9CobGWhRdpF2roQvMft8rfjzOxOu9ntrxQjaesR+upb+r9ldisIQE19aQYrHx5RGKPlpSuj+sUG9dMt/I5gZM8YZlpZPGrmYV5pAxS0ItD0L8gc7/Lq8enkS9284IA4AyVGWmQc4fjY4MAZEufGLIyOmE/4Of92s8x7P2cHLGUiNW137sCA9nmiqzU0IhhzhDjcA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by AT6PR12MB496850.namprd12.prod.outlook.com (2603:10b6:170:116::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:02:10 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:02:10 +0000
From: Zi Yan <ziy@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Andrea Arcangeli <aarcange@redhat.com>,
 Suren Baghdasaryan <surenb@google.com>, Peter Xu <peterx@redhat.com>
Subject: Re: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during
 UFFDIO_MOVE
Date: Mon, 07 Dec 2026 14:02:08 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <06CCB737-19E9-49E2-8F8C-5C732E12B437@nvidia.com>
In-Reply-To: <sashiko-outbox-251077@kernel.org>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
 <sashiko-outbox-251077@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR01CA0041.prod.exchangelabs.com (2603:10b6:208:23f::10)
 To IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|AT6PR12MB496850:EE_
X-MS-Office365-Filtering-Correlation-Id: 73d7a852-b3f2-4b82-883c-08df5494987d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|4143699003|261021121427099003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	S66WpU3hhzmM5P2BmPyOlJTKERNXg8Cm9kMhUXHa4sRlQF4EMS7/oejhEoWBAGgFzkX88Gjw0DkqnwaIW8CmNxOEK1Dc80C1PAEchtCAolGt6gomxPZloJRZOuisgCSs6d9dqkYA981fYqN4pJawKvhkVw95Lln9rGKOtnq8Ter30x4IAI9UzwUqXv6aKcTRvQiY1/uBRbNQ2dM8ZqlK8i7jHJGrQMN6g+aeiQiG8bMNrhMU5qpoowzP3CMQB0y+NW2fw/BRA2mhFeO0HTtaV08GWoczMIx4NvO6yG/ZXigDJvZWXcNW+ahATVGfIPR7zGMyFbPvu9Ix/lEEXg6zXbdDBErltVYkBFwjr3b9W1jNYxtNwbZgf4Jzl9fgTBPRlmk+p2P0WT8g/VWQ2RUijoYnoAFFHUrqRp19RHwri4oWTczexXYCYfiQep/93YcuFE7iTH5K7i8Um8p532j+3QgAInrVw7fQrrDOPNuhU0K384rw0LLOyz2tH5v2jXVFghrOdXA/McQwwxRcWX5t67FNo0xeNYkuZERGICajJ6Fb40Hjror1q8qV8x0lNl4FqDYKETDNyRUPjzH499GjmpsLaKvNoP0RHzjIoIXM9Isd9sJGESHEKUT48tniKVE7nPxL/gJUSu+upquB9vchTPt/lPE1+23HKfKlCETT0l8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(4143699003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SFBDeWhmL2MrNzcxbzN2SzBnR2FtT1EreFFJVXpDeE82cHpMOEU2c0JGMUly?=
 =?utf-8?B?em9HUS9UUm9pRnJ0THNNNFZJbnNYNGs4TEZkQkN1UU5BMFQxSnJXeFdUYzQ1?=
 =?utf-8?B?WVhoM3kveVhJWmxzb1dseSt2N2RuQXp1UGdiSE1YcTV6SmRvUnFia2RKYzQ3?=
 =?utf-8?B?UjdRSjRWRnNwUkFPdUhJNE90dFhjd0hIN3g5dWlNVkZUTS9xNUFSTkY4bFFm?=
 =?utf-8?B?NER5bTZpWC93YXgvTFB3T21VRjYydzd3aWRIWi9keXZOekZTTXI2QXBiWTRs?=
 =?utf-8?B?YlJEalYwUWpBbmU5TzJUTXpKYldJUk9xS2gvY0lET3Q1RDQ3WUtXemRSZG1z?=
 =?utf-8?B?eU1Qbk5wNk5tT1JxVW53WGxQaTZ0RW1YeVVDQ0thV003TUhtSE14N09oYzJQ?=
 =?utf-8?B?WnVpNHM5SmV1T3p2SEJQVjkyazVZTWdSTGpUSTFSVG5YUyszcThqNzVnSisy?=
 =?utf-8?B?aEt3V3daNCtzYTYwSmY1dHQyK2VVYnVwWno2MjFqaXVHSkRuZkpQRUxobFlE?=
 =?utf-8?B?dXQ4Ry83RzdZc290UzJrRHhraUl4ZHp0L1RPbVI3THljKzE3QkxOQXRiWkgw?=
 =?utf-8?B?emNRd0pENkRNVTJCbVdJb3NXSFFGVDYwS3lteEp0Z29FQnk3UzhhUmhwbkNv?=
 =?utf-8?B?dXhkLzQ3TEY1SVBCRWxhYnErNnNEWUJoODdMVGY2YWljUmJuVFBkT2xTMFNx?=
 =?utf-8?B?UnhjZU5mVHNjd2pXdm9teHZjRTNYZFh3aFFXQXh5V1VWV1RDcCt6Y3BRVkp3?=
 =?utf-8?B?M3lpc0dXV01waUhmdXhvTXA5YkhUY05PVXlodFZMakpqMVg1N1dibzU0K25R?=
 =?utf-8?B?a1NLSlNqS1VKQUtvTFdleVhIdHZQUXk2eUJIa0RvcVZpeXR0eFV5MWZyOGJY?=
 =?utf-8?B?bzRjZFJES29sL0d2UzhRYUN6MWhhYm5mVVZ2MEl3ZEpZTXF4VWlqVUIxREdz?=
 =?utf-8?B?VFMyb3crSXhscHcyS3FFNnZPY1RYREZvbC9FcTFVaTJHbEthckJlOFAxNFB5?=
 =?utf-8?B?Z0VTREpKd01vd3hTMGhiU01YbjBlWXlWbUlTZ0JHNzRNdnA1TkpOSTJCSzN3?=
 =?utf-8?B?QXRZMjQzQytlbFozeGF0aWRPOCtBU292Z0FDemZsc1FIRlVLRVczL2NTS1JE?=
 =?utf-8?B?bGVwQTFpV25BTXNaa1QyL1BrN2k1S1ZxNkRtUzBPVEd6OFFMaGU4L0k1R1Jj?=
 =?utf-8?B?amgrUGk1V01IcG1xL1kzam5rcWNnL1pTMjVVSmhVYmlpZ2NPZEJLcGNteVU0?=
 =?utf-8?B?Y25taFYxc25nbUF0eHE2dTE5TjVjV2JvMStVQnREWkRQS0taeWk1U0YxbUFh?=
 =?utf-8?B?MnVVRG82Z25kWTJHTUEwMFZ0L1M3dGhzVHlQRjYvV25BSlk4b3NJcjdRY3Zq?=
 =?utf-8?B?MjMweTdSWHo5MWZialNRZmFuMzlhTHo2MjQ1ZGpWUTMxc1JJT1c1SnQwSVEv?=
 =?utf-8?B?eFFXdzZwUG9TNjJXWEd3YVluVVUzUWVBWG83cTl3ZW41dG5waWtkeURlT3FO?=
 =?utf-8?B?WmEyUnVSZlR2VHkzeW84U0lHU1htMDcvTGJQU0NSMmFhSmg1d2RiMFdtck5z?=
 =?utf-8?B?QXBWMVhRQTFsajQwVUtValc1UmJ5elJZazFCNytUcGdxcjhzU1VRN0IvZCtG?=
 =?utf-8?B?TGJBeW41cHVzc0l6eTA1bXJlcUpqZ2FaNmlxNzFyajFjdEt3S0tHZUhjTHZR?=
 =?utf-8?B?YnhaekEwS3h4VFlENUJyNmNaTVd2a09ZbXlSeUxjU3RLL2FMbHo2YWNmbUEv?=
 =?utf-8?B?aElTRFB5SFZLWnhXUXdDSzlDdHovT1B5Ykg1bmZzTXg3TDg0cDdnRlRGVnNj?=
 =?utf-8?B?ODFrOTR0YkpyRDNLT0szanlNT24yYm4wU3k2WW5HdFpsdEhPL1hVQ3BxeGNJ?=
 =?utf-8?B?SmJWaWRwbzhSczBWZEFCbDFjV01mVWpzV0xOTGtmbDJ5THJSWkp3UHZwQldN?=
 =?utf-8?B?SlpiZzJ6N0wrMTI0dXVsUFBNTlFOTUZLenZ0R29QdXNHQXZ5UzBnaTYrTnIv?=
 =?utf-8?B?d1hhZnZ4M0RKUWZUaVp1amUyeGE5RHRjL1NtNU1CUHZmZkFrNU5WNXVsZXd1?=
 =?utf-8?B?V212UjVhVWQraUJjdDdZZ3lxSUJDRWpEa25WbUppL0tmVC9ZaWhlNnVWdjda?=
 =?utf-8?B?N0VUTktOQXVkRmQrczJyNjZBVTFOTjVDY2x4Q0lUb2RqSXRjNlVGTGMvL3hx?=
 =?utf-8?B?c1VkOFJ6dWlxMGdOZDZFOEowY1BtVHNVWHErUmpkekNlSEJYeTE4cWZRSGkr?=
 =?utf-8?B?MEcrbEUzVTF3d2xCMnNLSWljclVqeG9EblJYemhEMlJZcVNIbVhJalV2eHNH?=
 =?utf-8?Q?wkgVNNX6nPls1vF9za?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73d7a852-b3f2-4b82-883c-08df5494987d
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:02:10.1386
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kU6Q9G3bTg4k2ETAPetB3PMWj5Hvmu0pnJX6lF5dou6NLeiOCRAKy7mNFP9q4eVC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR12MB496850
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 33EE6C0015
X-Stat-Signature: dcdzdhw7pk5sti7whjgruug9xr8finjh
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796670136-887911
X-HE-Meta: U2FsdGVkX19yTRdv7IVI3ijc+9GlNTwLzYJriY+xTgezgI3mABwL5XV77KGdMICcfKaRjuTcGh12QUSWhklPASCRQRaH7C1DcdAYu/qTVHY0XMku/Zykc9jAOvOVmsIibnt8TYFxQXPv+rzuAwuOKwPXsi0QBldUY8NOj80vnrKERiaKjnlB6Oi+9b+/Z/WA51XVwT3ASVcofJ8Gm9tVe9hnVf4R/Hw2JAc0wo3y9RW6s4vpMhD6B0lK2x/5UxGfH7vzNHRFiL0DWQ6WVuQo2FH7ZIsUqRHoZstf2DJlOFzAopaW/PxtGnKF+hbCPqN8yeeX8KZTuh1wAnvH8WG+0DTyZ/JYTZGYmDjCPRZ7Q5b9XqGQ+kk6MSM9iFAqv5H0YkPlgvE8WBFu74I+JMGkW9d0IkXHPic4FWRG5JaiZisGaAxqSRXyTOHnazIr2Srh5saDO+E0+gXVkMf4vI2GX5/prr0WSyH1nh5RfKJrDU2M6/fIsGfDoMvCYmC2ZZaNGdcqtzSkmPZ3FNTQA8N6dmqk6KluF17tFc0xnpXDojoZ8fH7ImzIUgkkAqPddsDbv7UMUT5FTtwbGERybqScaw9uofEDQvvK1A6ZPBuKef/qQOMuBG3NaSuK+G7yEt/xL5XBIlXxpv+u2pMVDY16/3r6hWvhsAnfC2rEbc2Ar2Bj3hiDDSqB9QXFMmZJTi2+2rD55f/lLXvSkEF0UQ4oFwhhiDOoXMkKtODkbrqA9DFGTY198O0vDOQgQCtseqVtURhBb4eMgJ+KrPkOoTMNiwAFVb+nyR4Bf9AoyDjvlctgOkeTfnvzgaGtbss0IRNGwgAObDFGi7tGdhEk2Z2J5TwKEwo+T6ULC04bWuEKNFXGTCbHr/YXHABZU2wEdoNAdjgQ0XHVhIwTk27Ve/VCe6tUsM13m9J88jQnOpYrx0PYl5wLiyCb5IuYRPmMXKhB/azInVAHzvZcH9QP/RF
 fwbRWcEB
 2xWxWFJvY8JcD/Sbq+zlav4juu3d8XQbES9c3MAqJNAOtG/+bLFakPo7tck8Qu6pw+YJE54304/X58pFpIVaYjtcf5l8+ykqswr6cw6XNGM8A4t77YjS2F8USclZ7gsAHMEZHSMjuzuhvEgHXffwH9eBCHxMCWbpnnoWJ8weCkildsY+CABmXvRW8Tjhz9ovU8AnmwlwpAJWD5ow4jh5aYHtsw3yh9K5u8Xmb4nJLkYZOUIZ6oBVBiZFa89zJfqn52b9h6aR7S2qZOgt/UkfRgu/gWm6U3CAIEfbWvxnAljgcF0iv6Xr4IBk3qwZU9crcp5NSyFeS3LnpV26GVczNMUYzvV7UXBTJAP7f3+As5WxJEsQciPGmgt00f8EuVlcipC0WPsXJH7qxHq9EdUTPI0pIzj+sMkRlFN7Y0r3S+XMLuBKiqwO2aPjH6EapiaCWfSOc4u1UFcNd1moRs6fCKlr4Dvn1xg7lKlX1ueIgOM4Nh3lKcTpaOw7VHbOujp6Iv5OKSDcB45auTI92TynGujYsUC/OnQ4nUNHXPYbxguriW0WC57m1SiFFaOYp2x0sq2iolTVLknoXD07T2nyClz/4oJ/LH9Zcmv6JlWGMt79huEdtlNDTImZ1hSCJB6BgjDGJ8OoDlOs/+E9Wwd9x1/cDxNbzI3yhjid4J6SJh49w3ZGu5HMR8b69j1WOIMPUxcp1HRAhAfOi0SevfZvlGrj2JPnZlLZnQyOHuCJil9m6QsYnRN2ir7rC1AwzZ37DCPA4ZIXgOlQVckeQhs80uf4JYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4 Dec 2026, at 23:19, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mm: move_pages_huge_pmd() lets 32-bit MIPS GUP-fast pin
>   invalidated PMDs
> - [Medium] mm: double HPTE/TLB flush in move_pages_huge_pmd() on powerpc
>   hash MMU
> - [Medium] mm: redundant sparc64 TLB/TSB IPI shootdowns in
>   move_pages_huge_pmd()
> --

The answers are the same as the ones I gave to Patch 7 reports[1].

[1] https://lore.kernel.org/all/B6DC246E-E385-4B15-9B37-EAF6DFFCA5D3@nvidia=
.com/

>
> commit 620660dab391564b04de30b5d319a5382bec8aeb
> Author: Zi Yan <ziy@nvidia.com>
>
> userfaultfd: avoid transient none PMDs during UFFDIO_MOVE
>
> This commit changes move_pages_huge_pmd() to invalidate the source PMD
> with pmdp_invalidate() and an smp_mb() before checking
> folio_maybe_dma_pinned(), deferring pmdp_huge_get_and_clear() until after
> the pin check so concurrent zaps do not skip a transiently cleared PMD.
>
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 72322bb86ff4f..6a9635c7e0b48 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd=
_t *dst_pmd, pmd_t *src_pmd, pm
>>  			goto unlock_ptls;
>>  		}
>>
>> -		src_pmdval =3D pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
>> +		/*
>> +		 * Invalidate the PMD so that a concurrent zap does not skip it
>> +		 * in case a restore is needed afterwards.
>> +		 */
>> +		src_pmdval =3D pmdp_invalidate(src_vma, src_addr, src_pmd);
>> +		/*
>> +		 * Syncing against concurrent GUP-fast:
>> +		 * - invalidate PMD; barrier; read pincount
>> +		 * - inc pincount; barrier; read PMD
>> +		 */
>> +		smp_mb();
>>  		/* Folio got pinned from under us. Put it back and fail the move. */
>>  		if (folio_maybe_dma_pinned(src_folio)) {
>>  			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
>
> [Severity: High]
> Can 32-bit MIPS GUP-fast still pin src_folio through the invalidated PMD
> before pmdp_huge_get_and_clear() runs?
>
> On MIPS, pmd_mkinvalid() clears _PAGE_PRESENT, _PAGE_VALID, and
> _PAGE_DIRTY while leaving _PAGE_HUGE, _PAGE_WRITE, and the PFN intact.
> Unlike 64-bit MIPS, 32-bit MIPS pmd_present() in
> arch/mips/include/asm/pgtable-32.h only checks against invalid_pte_table.
>
> As a result, pmd_present() and the generic pmd_access_permitted() both
> return true for an invalidated huge PMD, allowing a concurrent
> pin_user_pages_fast() (such as O_DIRECT) to race with
> move_pages_huge_pmd():
>
> CPU0                                   CPU1
> move_pages_huge_pmd()
>   pmdp_invalidate(..., src_pmd)
>   smp_mb()
>   folio_maybe_dma_pinned(src_folio)
>     -> false
>                                        gup_fast_pmd_leaf()
>                                          pmd_present(orig) -> true
>                                          pmd_access_permitted() -> true
>                                          try_grab_folio_fast() <-- pins f=
olio
>                                          pmd_val(orig) =3D=3D *src_pmd ->=
 ok
>   folio_move_anon_rmap()
>   pmdp_huge_get_and_clear(..., src_pmd)
>
> UFFDIO_MOVE then unmaps src_folio from src_addr and remaps it at dst_addr
> with a new anon_vma and index while DMA holds a pin on it, risking silent
> memory corruption.  Checking _PAGE_PRESENT for _PAGE_HUGE entries in
> 32-bit MIPS pmd_present() (matching arch/mips/include/asm/pgtable-64.h)
> would close this race.
>
>> @@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_=
t *dst_pmd, pmd_t *src_pmd, pm
>>  		folio_move_anon_rmap(src_folio, dst_vma);
>>  		src_folio->index =3D linear_anon_page_index(dst_vma, dst_addr);
>>
>> +		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);
>
> [Severity: Medium]
> Does calling pmdp_huge_get_and_clear() after pmdp_invalidate() perform a
> redundant hash page table flush on PowerPC Book3S64 Hash MMU?
>
> On PowerPC Book3S64 Hash MMU, pmdp_invalidate() runs
> hash__pmd_hugepage_update() to clear _PAGE_PRESENT and set _PAGE_INVALID,
> which calls hpte_do_hugepage_flush() while leaving H_PAGE_HASHPTE set in
> *src_pmd and the valid bits set in hpte_slot_array.
>
> When the success path reaches pmdp_huge_get_and_clear(), pmd_present() is
> still true because it checks _PAGE_INVALID, so hash__pmd_hugepage_update(=
)
> sees H_PAGE_HASHPTE still set and runs hpte_do_hugepage_flush() a second
> time before zeroing hpte_slot_array.
>
> Every successful huge-PMD UFFDIO_MOVE therefore doubles the IRQ-off
> tlbie() broadcasts on bare metal or batched hypercalls on pSeries LPARs.
> Skipping hpte_do_hugepage_flush() in hash__pmd_hugepage_update() when
> _PAGE_INVALID is already set would avoid the extra flush.
>
> [Severity: Medium]
> Will this also double TSB and SMP TLB shootdowns on sparc64?
>
> On sparc64, pmdp_invalidate() clears _PAGE_VALID while leaving
> _PAGE_PMD_HUGE set and calls __set_pmd_acct().  Because lazy_mmu_mode is
> not active in move_pages_huge_pmd(), tlb_batch_add_one() immediately
> issues two synchronous flush_tsb_user_page() and smp_flush_tlb_page() IPI=
s.
>
> When pmdp_huge_get_and_clear() (or set_pmd_at() on the DMA-pinned restore
> path) then overwrites the invalidated PMD, __set_pmd_acct() in
> arch/sparc/mm/tlb.c checks !pmd_none(orig) and pmd_trans_huge(orig)
> without testing _PAGE_VALID, issuing two more redundant TSB and TLB IPIs.
>
> Checking pmd_val(orig) & _PAGE_VALID before calling tlb_batch_add_one() i=
n
> __set_pmd_acct() would avoid doubling the shootdowns per moved THP.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-anon_vma=
_uaf_fix-v2-0-3d4c746e8839@nvidia.com?part=3D9


Best Regards,
Yan, Zi

