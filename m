Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FF53606A333
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=aXmdjWQ0
Received: by kanga.kvack.org (Postfix)
	id B37696B05B0; Mon,  7 Dec 2026 16:38:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B04266B05BC; Mon,  7 Dec 2026 16:38:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 891B96B05BD; Mon,  7 Dec 2026 16:38:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 47BBF6B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:38:58 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AFF5AA887B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:57 +0000 (UTC)
X-FDA: 85518502314.08.498EF93
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013004.outbound.protection.outlook.com [40.107.201.4])
	by imf15.hostedemail.com (Postfix) with ESMTP id E12BBA0012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:54 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=aXmdjWQ0;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.4 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679535;
	b=dNhpAypFJS+zhUN55uaKAnjHp6W/uiCI0PvU4cg8R2ItvpDh85F04qGGhLisE+s6lJQbzq
	+4MBrFk2YRiu1FE4T0LJyofTw5i8zgxqGXVao9OE7HWwfJ92Gq7mPb6uc545Gf1IE2sZL0
	C5Re8RRq9sUb61xepP+HWcxBECD7oZo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fYRF9zaaIo6YPKvACAe1PDDTy2r1rqPI6VprWB0npA8=;
	b=tonLyAapMNoWJpS0sOBRKIY0sk5V7rngmyr46jfkXNfgNBsCXu2n83OW0EM7JzlqMr5/3F
	wt18D0J3Yh6WhHBh4gSTEd4QOoI//AopbOT/1wEtN1QS8Vrs1cyS/p2Dp/N9y6H4TogjCS
	kBbOiMnjNJRN/XkrguBLRCO1QSEyqzQ=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=aXmdjWQ0;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.4 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Crn6lcwTaEH7TeNmyEcm3W01BrSbrTlTO2CuDv3prfJ1NRyYZJpVHv4E9TBrhnRZNlef6U99K+rada92QdOBw4d8fHcIhujNVNZGoBZVEzJqycTDQywBly9/0FWn+TR/3Irrgy+aHRgiysNU8ggALbH9dKcsOXz1UlAJnmvvLvTBtAbgLslSttcj5meAoWnGQcqat/ArpuKYuRDnHmp2NxG8rD/7wKOQF1thJAGQ6Pd5ZeAxpxWeSC06Gf0h0X+jBePP06igrXKyBvIhyEQeQtJWgSXuYqtdE0FRhjVFms1CIq1qVLMZNuquUheSVXlPm0sXoh9pilOrHczh91uXGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fYRF9zaaIo6YPKvACAe1PDDTy2r1rqPI6VprWB0npA8=;
 b=hKP8B+bYEwN5zdQzA15xpo7H6fLrxAGCyUBixCNKLMphErG2DmWkKV3osN2vTQZogU8/LpM0HACpvRt9Z4LD1CROHwrcgMBPFLof/xP45BTa/NIr0JlURoguZjUo6zJs2VMgEpKCVikIod2hjaPRg5v573zUPU3TZ/RtvlUA62z+Vt77cpn1MWyd+06s0toRnH5Af2Vs0z3nFcgv+E4R6Dba5pqntsSKD+gXV61IDLqGdc7aPzZQAj7IV5j5VH0MmLUYwQn5tWq7gKlWLf5moX3p95rqVkW/cg12Y4BVYjejR1ZkHX7QkkDsc8IxQmJShiTdz9CMyBgYrhRBiNiXIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fYRF9zaaIo6YPKvACAe1PDDTy2r1rqPI6VprWB0npA8=;
 b=aXmdjWQ0j26o9pOYc0YArP8dqcLmprOXqAnycJ9ZwBhNNHjGy3BkgaLmjJXFgHbmsnx8gWz9iU1yw67ZnVaasYD2LrhHCHmbh6V2cJKQFzRH8D+C83jMIWqiCf+3v5j01VXsiJ/I7bElCwywkPc/m9WmIqf6SH5tdu+AGKlD2Kn10HLqgLel2fPZkQVrl5fxKGHbamykScQEs+k9pYmrbfpH+jOQktjn8db58rA+Qitcl/xPCPv1EW/D1DKNFyuBfBmxiJfWQikiClQk+QZSUUxKv5bukAC6JuMBKd2xZaSygaZiwPE4cgJRA7fSoeR6sK2AjAE8mdHPJUfbMFLpyw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:38 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:38 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Mon, 07 Dec 2026 16:38:08 -0500
Subject: [PATCH v3 07/10] mm/huge_memory: avoid transient none PMDs during
 lazyfree reclaim
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-7-1f2bc85c5583@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BL1PR13CA0247.namprd13.prod.outlook.com
 (2603:10b6:208:2ba::12) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e2d2382-cf0e-41cf-c69f-08df54aa720c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026121527099003|261021123027099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Gnq35gGZn7l1oWu1oGi50c+3ntLboYlRtZiDt41xTHCCB393fmypIBuZaSW0pQ6bSBlxKz1eog7D5gh0YrzYqwzloC7NDMAsgLWfemyINeCuVmkVzmbOt43ZohCN1dQ04psRHy59Q8ZckuQLvsGVfWi/vzP++6VFEwiDnIHfWhxzqweNnoUCnRQ0IP/UX2vh0zpXuU4riJVvCfOP9Xme7LOgmiai451a8w/BTUR429ihPgYBTJAKsrLiysgSY6buQl+QZShvQhSl2rlyTK8l+yaVoBjKSxIyD3u87VOGQabzPYAfIecsF4hyGyatNmYA+Iwm95FK0SO/C1MRlTXIfbSVPeaDD6QpKXlWeXMs8UT6cETK/h6ID0IkHvpM46l5wNJeNcRdBegSQIOwys18C1aLG8oHXgHF5/t9qnYhvvfxeeeAf54T04CUQE2iOHgBJHDKTYPMYTcMTBlPpJ3V8QhscW50WxKERiqPpat7XmNWQexhaYmmWFn9wz6S6Wr1cEr6/fG3hAXLBskHXFUOT0jEWOz3wF84KB0rCIOr6EqcMb7wj1tdR+CdiwvGjYL3Akt4Da1UzMU+dzCe8hlKdvRINICTC/Xpu0wW3Wcm4K6acyVv+VvJR+wFYi+pJsYC3NkXQ/tAFKnb8JQRcH0Vt6IzFZ3d8Pt1qioEKRbR8J3CrNTYu8iDXxtXaD5vRiJ3j4YMPIBs7Jqr8G6dR4m9CA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021123027099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZzBRNHdzYnp5anZNak1DQzBzTmZjeWl0RktqWXFHaGsyODAxMHlVaXU3d3Uy?=
 =?utf-8?B?M2UyeExsbzdVeXhpeUN1dzJQcDBtdjMxRTY4MTJFcExJOHUrcXVmNkVUL3c0?=
 =?utf-8?B?cGxicW1Db0VIT3BHQkpXUmJ6N0pyOGhaV0UxWVR5VnNvU0hKcTBKVkdQYW9Q?=
 =?utf-8?B?WFlJYlozYjVCQnlCdUVKbTFJL1E0MFRrU3JNekpDY01tMTcxRW5KNUx3b1Ju?=
 =?utf-8?B?VWhMQ0M4UXp6enJSQmVnM3g5L0hzZ2ZyY1JxZWt6OEpaeGtaNUZzUWMraWVN?=
 =?utf-8?B?Zm9PaHYwSWczVlRUekpKTVZtUURRVFIrMmhLRmVNUmErc1JSWGRnNnMzaDli?=
 =?utf-8?B?SldCUlFFM1ZjSEp1N21nMlU4alVWSlJHM3Zuak1DcGZYSXdIRzEwVVBXZ3hY?=
 =?utf-8?B?VnlBTlg4TkI5OUZtaCtUMVlmazl3SkJZUkV3bk1ORVdNcDl1UU5HRUJBaFVa?=
 =?utf-8?B?RmhHQUFLL2lrVzJDMmNBS2ViUncySFRDWHovbHhyLzNXSDVkTG15MHFKdTNO?=
 =?utf-8?B?dmIzNjBsdXl5SGFHRDlmVSs3TTFZN1MyaUlab1oyZW1UK3dSbHpKYmxUSDFB?=
 =?utf-8?B?V2VQcGJpWGpCYXN3YmdqclJEcGlUWHdzWU42dmZuQWdCM3JsTmt3eEN2dU5P?=
 =?utf-8?B?ek1CV0pkckZLTmtXWGdSUWNWbDgxQlN4SXZoMlBWRG91dXFoTXZMWXFCYnZI?=
 =?utf-8?B?c3hNbCtvWEQ4MFd5SlhqOFNqZXNLYzVSTlhWNk51K0JZMU1XeXhqVllBby9v?=
 =?utf-8?B?bVd2akNOcnpjNnBWemxKeDhSakVqenY4Y2ZKVFd2aU15RE5oT0hxakFTK3Nw?=
 =?utf-8?B?N295MzQ1M0lHcU5vL2FXN0RpOVhlMFo4RmxmWHlQdGFLMnpkaWs2LzExcHI2?=
 =?utf-8?B?UnNuZHozUWx4ZHZraldFeForRGZIUmthdnh2aEwzU2R2YXZZNFBPeTRQZFln?=
 =?utf-8?B?eWpzb1JBKzloSkFtUEdBaUN3WDhZZHVoajMvUTFNbnFFVkxiR0JvVG55ODlo?=
 =?utf-8?B?WHZWVFp4bm5xSmVIbitoYU9kelBhS2xOU2dTMkZjbG1YUXZnT2VqNnByTXNo?=
 =?utf-8?B?MEYzWHdMV0hReXZnQnhPeFV1dDB0ZnR1NDhGT3NoMFBiOGI1ODFpcW9PMGxQ?=
 =?utf-8?B?WENFMmhGVWszRFB6K0ZGNzZoSzJRV25hUEdoSllKa1R5MCt5WUxYNUx0L3hQ?=
 =?utf-8?B?QTVVZ3pRM3hxanJVeU1WNnFVYnc5TWlMU2c3UGkxT2tyYTNqdDhUUmg1Qnln?=
 =?utf-8?B?K3BGdEd3R3VOTFB0bXoxRkF4SzY0eWtYM1ZRbUkvYUdDVFpQc2JKdjkraTFQ?=
 =?utf-8?B?NmdPSklUanZQUHpJLzZ4T1FnN0dsWlFjVDA2NlpkMWU2c0VuVElpNThKblpw?=
 =?utf-8?B?VmFzVzc1aVorZXlQZUVxY050S3l4S0NYalJ1aU96Qlk2NmgrWmlCV0NVVzBV?=
 =?utf-8?B?NkN5WHA4NmNiTnB6UXdJZUEwSnZnSnlCL0phQU1yN2U1UW54cU9MR3ljcyt4?=
 =?utf-8?B?d1c4Y2JPdnRFblRlTEdQRVkxVHlwZzdrQlk3QTdCTWl3SWVCZ2NGeHhESkdR?=
 =?utf-8?B?UFpKenhzNm05WXVlUGtGdHV6L0VEa1dHaUR4SHdubkt1U3hpbDRhNzAzTzBR?=
 =?utf-8?B?VEVzdGw3R2RPM3RSd29scFJubENzUEs2MlVJcjdnQmQ3MW5oZDk1RnVvVHRk?=
 =?utf-8?B?R2R6Y3hKVExZT1dLVE80eGpnTjhoWXI0Zm41aDYxMVZhdk52S2lwaFNGZnNl?=
 =?utf-8?B?c3ZTalN0Mk1TU3BwODVuc2NQSHE5OGQ4U0s1NnM2YmxFVGxWaUJHV2M5MDU4?=
 =?utf-8?B?TFk0MnArMld2YXVJNXlpTVlrQnNsZXJCVnR0ajlRYlI0SXlhRGpwZFMxNVFO?=
 =?utf-8?B?Qnk4T0xlTERST0VUdWg1NWZNK2xxeVg3YWw3TllOTkp0VmpLT0JSaXowakF1?=
 =?utf-8?B?Wm5sN1YvT01LbGFuMCtjQWluSDF4ZU80VUwweWhoMzBsSmt5WE1rTjdvWXV1?=
 =?utf-8?B?VTlFVUZyYS9pWmZaME5ta241ZUE2RWhvZXY4SGxFOG1RZ2dTV0duaWFSTFgx?=
 =?utf-8?B?MzM4UCtzS09lRjBCWmd1dXFxU1FkQm5KeU5zOHVJVUx6U0luSDdQQTN0aWZo?=
 =?utf-8?B?cHM0NEt5WUo2aE5iM0h5cEZ2ZUpiYjhvdy8vTGF4aHlKSUhINnVkQ055U2d3?=
 =?utf-8?B?TTFBWmw4ZlJ3Z2VsOXRRQkwydWg4OXhrc2N2ZkN2N3dvRWNWUHRGVitrS1BY?=
 =?utf-8?B?WVpxOEsyb1pWYlNSYXk0YnkvdEd5WkVoWjFPbXhwV3Fyd3Z4ckdZaHFYa0Rp?=
 =?utf-8?Q?hdy/+DcNFTT+5AbiNv?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e2d2382-cf0e-41cf-c69f-08df54aa720c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:34.5329
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 52p1kmTC3mWM63+DDVWM9wuoKdsyOM9KQH8QhRlx+/tf2Lv2QQ98vqcxHc/7BpX3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E12BBA0012
X-Rspam-User:
X-Stat-Signature: zua5ywig1r65ym35r5r94e67n4a37bus
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796679534-173014
X-HE-Meta: U2FsdGVkX18SnI5DlMecedVNp+XctupD+QU+Q8opxab9U1qRdi/ivj8rraCKISU2nmjSkKfFbPjDr2kX2imTCPb9oLKucl6qcd03HUXdU2LdeLcUPilu57wX35PGSt/v6KadOk4xxc4crT3zdMqTEc2zNS9Om/TswdSTgHVbZJAp1J4TFifmGBL3A8/V/tk7T1e9ljb/2zzEwZpTrpq09FIp1YRia17GciUfZiC/R6fvtLeANeXyAYPDtHKkwTXY0r24udVWEyU8o/QMA0sQ2kQeOj2fFGuXlg9A+Z+TpCrPtKivVjUF03/5G+ZRml3mvAhZjDEt5uKdig6E+G9fnPFJKstlqxNCzc/oc9lEKd3Fhf+jcWwR4tRM5z2QwgNJ1l/rnF4UsfFxDkdzRSst1NT1BLftBCh3UXWg83+VHU5se4q1/n9c7NjVTvGKrQsp59c12lfcSFWZapt0ZevgN1d7Or91IPZXWUxjsTgAjMXoKOC983HkWlVA2BngOIqR3Z/VT1eDViUftjshZlO6m3NVp3r8fNSgDxpo6gd7GBM7qZ40oSY5FGMIv/acfKbeQP5eY9Qgg5hTmhGLdFlo/Qxx82/3KQi1uZ2wZYYSCYljwCc2CggXB9Bc6P9HlXAjk2qCQHS/eRaOFnl705HF5zpAAN3XJJvsPLBZSQTqw8R+0XWoAPFsZAAIQEE9i6DYRO+tiDkbkPxslAynCYWWLIkp2jjbtQ2oBd9HObqgNsEiHT9t1rb2ka623okUexGC8oxW4qNvglUSZE4wGm3uzBymQ6vgJWb6LNO7KAJFmW6O+yN+AtC+qjZhjNzfclZsuT0K8KofHZ830mD9TYLm1Veyj4wSQagSHygQIVTjPcZMGb3Mh8QkMd++iIPJ5Aj+bKrUpYCOAR2zUqXvdg0DWZizBMxJwuYQvRCLgLZXTVucDWzwreUz2/rZwhNOCrAnNCZtZUVLkZpOGcANvG9
 Q5y5r9oB
 5eORzYqxN7h/veFFi1VnvoMFTpDSTveLqCOlllX+haNm0wzXiO9kUsgOBCh8MaK+0HQ1JrzQjRSoE+TcgHRp8I4BQrBBUNbJzfVYHLt8uV4tITcgglloNXYYsSqQIttPeiFKtrS+GDxQovxxjVYoZf3UjBS2XxxbJwSNoVJiRFuUme5fvvisjm2f2OWM07JEywxGob6LhIwX23Q0DpT4juTkg9Y8pTxtxLFu91vh/5hVfOBrfRPqf9AZ3/KmHntzMpfvUff/U4JCclXEGw8bj866+f3QOSnkmdA7++9w88IJZ6Ts+5TgAw8wv/XaWMivkwmU//Jeshuqkkdg+kptFuWp/rnlWYrMgIecU6VayDGZMROB4mS1CZfipfSrNMtTyk2texeINYkOWRqH8tmCvS4Jc6SfUhEsFhGzVBgMICwiAsRWrtclIo9TfkrycUTfSmAcRJKTwB0PHI/g4SYZPNBn2xI4nmR9Wd68P7/zCCslyC7GNlhwgaOsDq6Sofapqmux4P8e3TfFbIvUBBG6c8SM6m4s2WYYVbxOnkSqVPlVDFm1JJaXfatMow5u3GdY9rajwt6cy++pdT20OD4UiF9Hp7+zyuqRkii+qVmlVfT+dZoCoc+I+9G1BqCeFgJmzdY/8iXJYypZxpV4YH25W4EEjfMF9k1hP0GIA5gzbcApDCwX2aoQu3ZycWXUW+e1iuV16qMpzVp+NI2e4n2EC8ujxyVw/U/QN+hD2B2OKaKyxwFq8spwivQC/QcMLfmZvSnaXUF8xNC+BKweWpx/EQYLLySvSFkuMMcKe3lqumJgY+gcG04xRlM0tGW1864dHtejqAffnLkHX+EurmvttxsjRnl8CRl5hjG3KxOci20FhsolQ+WdXckbCTSLfauiygg+JMc70ynrRRB4XKpwvjDdmfA5UuD7dmYKfzDtH2jaqYhnCAVET32OdWnrofRAkLNqzZiXvOi7K1yBGz45TdgQCw6Oc
 p+8dklIp
 6zIbgODXVFE/L94Yw6ON7VxEP/pRDgv8KHAera+s5lbJDaYY9FPFAiXq0SP7YkACV1PW0enuSZSS5VbwhTKQAA6u1qL4xKhG2NcpOyB+1nOJHPPSc1hDKg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kyle Zeng <kylebot@openai.com>

__discard_anon_folio_pmd_locked() clears and flushes a huge PMD before
checking whether the folio can be discarded. If the folio was redirtied
or has unexpected references, it restores the original PMD. Reclaim holds
the PMD lock and the anon_vma read lock, but not the owning mmap_lock.

Both zap_pmd_range() and mremap's get_old_pmd() can skip a none PMD
without taking its lock. A concurrent munmap() or whole-VMA
MREMAP_DONTUNMAP can therefore miss the PMD and later unlink the source
VMA from its anon_vma, leaving a restored mapping behind. The anon_vma
write lock taken by unlink_anon_vmas() waits for reclaim to finish, but
does not repeat the skipped page-table walk. Once the remaining VMA
links are removed, the folio's positive mapcount no longer guarantees a
live anon_vma. Before commit 984c0700854e ("mm/rmap: don't discard lazyfree
THPs at PMD level"), racing lazyfree reclaim against MREMAP_DONTUNMAP as an
unprivileged user reproduced a KASAN use-after-free in
folio_lock_anon_vma_read().

Use pmdp_invalidate() to keep a recognizable, non-none huge PMD while
the discard can still fail. Concurrent unmap and move operations then
have to synchronize on the PMD lock instead of skipping the mapping.
Clear the invalidated PMD only after the dirty and reference checks have
succeeded, before removing the rmap and withdrawing the deposited page
table. The full invalidation retains the TLB flush required for the
dirty and GUP-fast checks.

Signed-off-by: Kyle Zeng <kylebot@openai.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: David Hildenbrand <david@kernel.org>
To: Lance Yang <lance.yang@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
Acked-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
[1. say that PMD-level lazyfree discard is currently disabled;
 2. add flush_cache_range() before pmdp_invalidate() for arch with cache
    aliasing;
 3. add comment on smp_mb() pairs with try_grab_folio_fast()]
Signed-off-by: Zi Yan <ziy@nvidia.com>
---
 mm/huge_memory.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 716bcf6873656..a4d4ac74ddee1 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3660,11 +3660,13 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
 		return false;
 	}
 
-	orig_pmd = pmdp_huge_clear_flush(vma, addr, pmdp);
+	flush_cache_range(vma, addr, addr + HPAGE_PMD_SIZE);
+	orig_pmd = pmdp_invalidate(vma, addr, pmdp);
 
 	/*
-	 * Syncing against concurrent GUP-fast:
-	 * - clear PMD; barrier; read refcount
+	 * Syncing against concurrent GUP-fast, paired with
+	 * try_grab_folio_fast():
+	 * - invalidate PMD; barrier; read refcount
 	 * - inc refcount; barrier; read PMD
 	 */
 	smp_mb();
@@ -3699,6 +3701,7 @@ static bool __discard_anon_folio_pmd_locked(struct vm_area_struct *vma,
 		return false;
 	}
 
+	pmdp_huge_get_and_clear(mm, addr, pmdp);
 	folio_remove_rmap_pmd(folio, pmd_page(orig_pmd), vma);
 	zap_deposited_table(mm, pmdp);
 	add_mm_counter(mm, MM_ANONPAGES, -HPAGE_PMD_NR);

-- 
2.53.0


