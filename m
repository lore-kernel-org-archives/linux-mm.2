Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D623D606A6AB
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rIvslfDx
Received: by kanga.kvack.org (Postfix)
	id 147006B05BD; Thu,  3 Dec 2026 23:18:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 11FAF6B05BE; Thu,  3 Dec 2026 23:18:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 035BD6B05BF; Thu,  3 Dec 2026 23:18:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6C34B6B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:18:41 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EE0F116024E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:40 +0000 (UTC)
X-FDA: 85504994400.23.9DA444F
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010006.outbound.protection.outlook.com [52.101.46.6])
	by imf02.hostedemail.com (Postfix) with ESMTP id 144908000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:37 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=rIvslfDx;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf02.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.6 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796357918;
	b=u7L81rdd0J4V3VdqSNhHsAa592SgqUscA4yYHFdc6+r5G1yImBrS5eM7cTFCscTYsHhldK
	0Yh3R1r+50Q7g9xI/3r3pyghLzyRklaUobm8gvc345n6MD5gK33UGQNBe+GhLIwmQRZzQK
	X4TnxW14XiXYDWjZFRfikoXmch8SXK0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796357918;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MPB9/lxhZhYSz1c1qbjfDnxxBxuwSAtgRjmkMdqE2Yo=;
	b=FKMf4ra6cJhjHabRLoa7tWUduoKQgC4mnR2FEdqzaJ4z7BZzIqUxFq3YjnlsjeETup/l4i
	cUWYT8IXtGSsEmaVS3VWH95RM+LOo1Uz4YXQk9sKLrP0A6DvsDg6n3b6bYQaEEfTHVLr55
	tWp6uDItIj7L/kx0kENzzkd7n2AglGI=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=rIvslfDx;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf02.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.6 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nZDUHntjHWwzHJDQon7yaennVFvninq1MUhNfJ/fOOpOz5ghHOGoURa3mwSyuQy3Q/gwib+vKzLNmKwD87LMMNelnYP6ioQ/U5+NDebT6sx+4uw5DPVoLp/06s5iOm8cNW4achSdb87cuL7SK75onWNKAu5p97nJqmm5r3AX6xHh3ZjQ9ggta5T2Yl5Ee3425+VD/vvGpUlLrlksDj7ia+Fc0lVGfDWTPWxBF2RztCTWaJaD38XKhA14MBdZzOYUOlYRbYWKKUDSflye64we3Tl4LBvI9x6rbfHjDweNZ5clFpe5O5LBTaK+BCs39PLnqfJ5+O3zbQUG+VResoApHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MPB9/lxhZhYSz1c1qbjfDnxxBxuwSAtgRjmkMdqE2Yo=;
 b=ZInImdYIu7OnRPEQXzsxuctGIcjsb1f001yX2HHmCzvA/a61akBgABF0Pzcehcoh+wJ202vQT+W4cDmHDYFYsAeGVP7v5duuzRjQFKB7EQ3CL4WIqlLi0xYYBOX0z57Q3KUevSDZd5hpLQlvOvos2/yUx1OIEP2axDs84Nmn478Cy2hklnNxA0+mewsVrcqMionpfe0EXlLaUOgWCBdPgd8B0ixKd46h11iZjA/1DhJtJlWjC85U3ZR0dtyH0X5Tf9i1BJdAGM6rI3kiZ7Im3tvFosQNrhzKBcy5EB5pvv4RCmQf8q/alKBkPatkGIYueI7cXjQSoiXGKovqD21c2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MPB9/lxhZhYSz1c1qbjfDnxxBxuwSAtgRjmkMdqE2Yo=;
 b=rIvslfDxkGBbj4CXcMCqTWdJAmniTmWC4TnCc+hcJP7AsS8TV1w6WmGGQb4wDRyXAk3H8Frye0YBmANV/kbqv5ZZIvdtBGNZWKxlcdYLfWgv90mMiSsRTAcYHlNMpTA3uY2WHqK68yzXlU2Hx+mTk9zhqDf0XXifPlsSGbs3uQH+Vmnd4bXqygfx7UawZh5KKCVRYLJuM6WgGC0hY7b5ICuqaN1TQ18tkjKU9XUqsPMc3yDnbuPUXWt++onchHciReFe1humQByX8q/XlcNvFhADaI4zKOprSdckwk0U6HW1RSpbqMl9Wj2beD+uMsYplOZRoR1k+5ebIhxPLqy2Og==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SJ5PPF0AEDE5C3D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::989) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:18:25 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:18:25 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Thu, 03 Dec 2026 23:17:57 -0500
Subject: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during
 UFFDIO_MOVE
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Andrea Arcangeli <aarcange@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, Peter Xu <peterx@redhat.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN2PR05CA0064.namprd05.prod.outlook.com
 (2603:10b6:208:236::33) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SJ5PPF0AEDE5C3D:EE_
X-MS-Office365-Filtering-Correlation-Id: 46cc988f-eead-458b-776e-08df51bda428
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|22082099003|18002099003|921020|261026140227099003|261021135927099003|56012099006|10067099003|261028144727099003|11063799006|261021123027099003|261102123227099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	i8tNwf2oePeUIdEKKkKu6GAqHjlhtK8ys7lgbR8gJJlItF2JPvJFn3RKXjsoiEILlUMi+fo9XTrLbT6PSf/dwCuna6dhv5ACg1vrSiHtspkoAM0m+eJxZco0ssoIT/5RP8QUwUn+33LBVc0l/Id5gj6Kyo76XFewW0/4EKUJ31a27/gs/1Vpoctl/A1p0X+Y8sAD0cq3Q5JFCTe4eInOLdrdCH1LE9d4zgJZfPpcYEXNAtetCfOP3viAwhS9+NOEjQEElQI+ar7ezuy7aM2JoIEiK5a7uYnajXwx7XMu5AEhuPuID4HitGXBNKCl6eQUrzsn+qW/7xyPDVlXZO79rb79PxQwJxzYdUOltFXK0xUeFEcgoVEVTFfcMdicxBul3nGLypSCouH46BuS7udOWZXDkam7qI+GAHkxBwl6a132iXLlyMP/rl0vEZBX/YCzqQwSE6Qs6DulRipLvr4WPesJUf6b+cOMlYkeNYFBVS1tHWefvFp4XRkTr9cs9U9GLo3xIMGBfJkvkPZ/KUtrRlWRRww0LnQqTSoO7YY6mzJ6Y+1P/hFpdIRIhpNRFTG+EK11OJcvyY9biJ3yNxLedI1Z6nWdDH7FmjnA0ZI+FbCufT22CtxfeYAMAu4z6BaIjgjEaQM8GvP7X8WowdJ8TqiIv0YJcOAWAbn+GlQjNl0PKWhXwibHIa+RpwaaqH5MmnN4iNgOCs4bVYO3lFalAA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(921020)(261026140227099003)(261021135927099003)(56012099006)(10067099003)(261028144727099003)(11063799006)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U05VQ2lyVXdpRjI2eE43NS9aWUNiU0tBRTlURDc5ZU8yVXZKWVpoWVV5Y2VU?=
 =?utf-8?B?c3d0NzdZRGxDdTc4L1lsTjRrVjBEMGVHLzlpN1h3ZzRPbERTNTFBTnFObWx1?=
 =?utf-8?B?dXZHbHFLWXBMNWExa202dWxrNEVzblJHbTVPa0I3T2tnKzBLSVAxdktxQUkv?=
 =?utf-8?B?d3JhZzQ1dXp6STU0aDFja0g1ZWI1ZjlLNGRFdTBJWGV4ZXVzcGxKdmpFY3p0?=
 =?utf-8?B?ZTBNMnpNNXlncHR6L1B4UDgxT1F1djBXNWNQcmxYam41R2RwZFhJRWRCY0Mw?=
 =?utf-8?B?N2Q0T2p1UXJ0U0l3MEpiZ1NUVHYzcWM0WDZuMWliN3dMQnpKVmgwTnZ6N2hV?=
 =?utf-8?B?VFNKcDdMbnlxT2o0dEQveWxJTFZQdVhmSkhadFprbFBPQUdEaWQ3emExamhZ?=
 =?utf-8?B?azVCaXpXZHFGL2ZOVjJFcVdXYitDNkdzUVJiTkw5OHZlZW0rWFJwRndrTTQv?=
 =?utf-8?B?RVhIQ3l4ZlhzS2NmSkdCcjhsTkVUUndvSzI3amxpd1ZhdU5GZnUrUHZKNE9r?=
 =?utf-8?B?dFBsUi9hem9md2I5ckpyQUlmR1p2Q2ZFNVhzN2tJWVdNUkNyOWJOQXk3SCsw?=
 =?utf-8?B?NVUvWFBVWWVkcnp3MmdsekRNRml3WURkSjI0Qmw3bnY5aTdQenBaTHBHL0tI?=
 =?utf-8?B?djR3bWVoK20vVElDaU80QXJaTVlPOFlvMlhnRktWc0RLSk5rN2k3cGYyYzAw?=
 =?utf-8?B?RUtUc1RqSHVNUVdWZ0txbnpwcDNzTHJ2SEd6bHMwMFZla1ZlSmZPdmtpSk9D?=
 =?utf-8?B?YWcyU2ZYSWhkMG1tL2JLQ0xXYWMvZWM4WVJ1Q01GL0I3WXhTZkw3dlpYZkZy?=
 =?utf-8?B?TE9TUG83N25TSWZjYTJOaWtHS3pXV2FZM0RMWVd2cEwyUXhOSU40SHRWNndM?=
 =?utf-8?B?VCtidUpVNEJicXhKTEZOYjBYenUzbGYyRFdvS1BZd1JIWU1uWTFEOWNQOG5z?=
 =?utf-8?B?WFppVThpcURLTXJHOHlQUW05N1ZJbkNDa3Z4ZkVqOG5iR2U3U1RVaEg1WHhT?=
 =?utf-8?B?bUhBSk1uckdNQnNBSlBRakhuUlNRUlozaThHU0ZJQnh2L29Ua1VhY0dWZ0V3?=
 =?utf-8?B?QWdGTjlwTTRlb2NwcVRIT05ZNitvZ0J0MzhEamN0RURNdHM2clFobUVpV2tt?=
 =?utf-8?B?NUVJOWV1SXh4V2V2VjdGVS82dzdOR2srTVlZM3lDR1ZWSzZMUGNZQkRxbnRF?=
 =?utf-8?B?MTROd28yTGVySzc2K0dwZWo0eEVCbTc1WlFEOHd2ZXozTENPTGN0UzVSRG1X?=
 =?utf-8?B?TFNmdTNwMnRvb0thQ3dIdGVNdEVUQ3NhSXJVVFZSQlN2bUQ2V3RUd1NsdGd2?=
 =?utf-8?B?NDlTSHRBdTNsS2ZidE1oUDVmaTM2bmo1N1lQdkp3bytKSEtrT3A5Yk95Tith?=
 =?utf-8?B?SXNRc0xsUjZTNTNNR3h1QjJ4dWUvTkMrMmUrM29sSWhldUozeFNUUThIR1d3?=
 =?utf-8?B?T21QbHNOdGt5RmN1UFFWU1JGUUFLV1Y3S3Y3RUdDeWZiOFhJWk1idHhSOVZs?=
 =?utf-8?B?ZnV2WDhtWkRFbnVYUTNmZ01GZmVlZ2VzYnRqNTJSdHVxU1Z1YzZ3a2JoOTU5?=
 =?utf-8?B?ZGxQREhVYWtpblZORmlaRGxvQzltM3JucVBrSlNMdktKRUpNOUxIVGYvM1Mv?=
 =?utf-8?B?bm1Oem5ZbzhZYWo3OGd0Q0xlQkoxckpJc29rdDdSSG5NVnRiOHJUZmJOVjE0?=
 =?utf-8?B?M3dKNEJTWll6Uk9FejgyRmJsUE1vNnQ4RHA3ZDZka2xvMnhyaTN6alFOaVVn?=
 =?utf-8?B?YW5yeGhUdWttbmJwblovMDh5blZ0ZFhkMTlKUnZwQ0hBWWdYQjEzRjgxSERW?=
 =?utf-8?B?UjErSkhMUkUzc2Y3TDhScmlaRDkyWG4xVHA2K3BOZnlic0Fra0gxcjIxNWJ1?=
 =?utf-8?B?QU03bmExb1N0ZnpwV0ZHOE5hRFNyd0NwUmxnWjREOWRUbUNUcGgza3pwZGZU?=
 =?utf-8?B?Wk8xYzlXWFpic2lkOEkzczVjSUlIM1g2d3ZnNWtpUndWdWFURVhZTGp3aDUr?=
 =?utf-8?B?QzFIaTE3RG5vL0VMNVI1c1BKMFgrWVhsS2hpNjB6dXhLbTJRN05iaFY0YUx5?=
 =?utf-8?B?N1ZLanEweHdEZncvTUZoMVpYelIrRjVFMEUwSWNNR3JlMU80Zk1SQVhVcUhN?=
 =?utf-8?B?aW1lRHo2T0hJaEpFdG1pVGVUV3JTYnB4MTh6MlhVQkVrTkFCWGFkQVZ4RmFs?=
 =?utf-8?B?VTZBeG1pZS9VWkxhN0FOQmZMb1hUUGppZWFjcEVicStIK3JjbUlaTm9ucTBR?=
 =?utf-8?B?d1FyMEwyQ253THRvTW5udWRHWkhlZGtpU093dHhRbDNqRG0rS2h2eXFSQWZ4?=
 =?utf-8?Q?lLNGkn1MDML/P/j/GT?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46cc988f-eead-458b-776e-08df51bda428
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:25.6224
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HA7ztsYovQmakx5FiKnXSWxGvpLLtedlyj4fcin9+3TxfMgq7fsU6Xul3VX1qdTq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0AEDE5C3D
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ozuffmpnmh5jdgfykzerbp514qz5g8fh
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 144908000F
X-HE-Tag: 1796357917-108219
X-HE-Meta: U2FsdGVkX192U2eW5AII4KgCSMgJh870SoGmAjpXeJQ+L52+XmD9thPm5VNrwvGu6MWVBwxLkWbxGmQM8yPYDiStGOaJobBevI20ZIaWI1aTMc0RrSFwWdRvc48seOsobaRKWAsdBNg9hDhT+M8jq+j5QGmmzjUpRvyFuxugo/kduvH/OR72IrEezMxfglUklGvoqjrxCPU7v14slsBuipOxoSfUO8XODzBK4DFhIXxgkE9+iyGDLbAx2031Tkkhjw5woflJkTGSDBHzf9csQbWFEipVQoJwfUC4au6gUaNYOZ+PhIQ5fQoaLVLLFMxJGF8QNzmKPv7DjCX2rKYl3lEfD8ucwE8eZu+CRRMzCo9D1NPb6mt4McJ4Q0spy2QSu1Emdw/awtz2Ca6rh94X8yePAQtjZm2oAV0QXOTvJ5I6y2Bp4QT/QkE0A8d04hNHEetjCA/m2uCincfdvKmNbYog8/NPpqDQGdK2dqCcjXXXNwmWoyUVPB7C7ZwWUoMluESt584ARK99O+CoZhyyngLXIKZgSP6CAXglW7588le2FgN95PTxIn9QZul22rhowmswOOB/yNn5BSkfteyaqMm041n+hl/vmKmWmrhkfOyvUrlJNwqZWUAlUmt/RQ6+W+ny2Q2X3ju0y/cMtueIMEKHxgCkwgXnrszv+FtLDeqr3zHXCbtJtVTOzqbsO4dOHBGagOH+Ty3L6v5evnMX3tiirFfNsYxWF9MbWrS/hi6mfjg5EiWCBiT5kANax4RPkpP6SL6kqMnukiYedqpwzKM3jBJGFp3BErDHfKf3Y9nMIosrswdGPlDeByhFacBuJREe6IoKYTbLFNsMbmwT/9oBtCIPchvJrO5dicM/zJG8NzSarJiiWENiuwnTtdTfgD8YE8hWvDId0oh8uKmqBVkPESY7UVE5xR9oPJ7EqLNKDytP+R459SfhGxTJ+npgppxUECDGmDtE2vQfprH
 m7hvBWWh
 lvrL7zYPGPHoBftlzchm5gwHPrJCyGtoH9/4MA/gCZ1AleAby+OrQpxGIWuBxr+YTBPByB5ia9lfOSakNZKNZYRR9bLyt0J06nLhBjgmrThJMasTGUCbt9NGaUALj2LfBJTb++oPu3d9XYLtEKr4ueUjsiNCv2Y29HxaOQlpbKNOVMSWnPMwMp1lFDWCRwtkpjATrlRMpXzrQPBdcDs8yE1livdKUGDdzqvbl8kAoz2DBM7wAP5Z34chja02Q/7R4wchvmUirH5HZNvC5Aj+NhpAiQRLjeRmxpPOMb6GdsKJz2Pkhu8fUkvJ5cgllpvc6D3B4Q3Y0/hFZniZLA09DimKjbDFvyTjILmibl1tgtFiPxhF7wM65BU3/Pria3+XGkBdorWD0XpU0fDxN4eeTSoQ1hAcdEtTiQ30N2oku71UKkLXJho2JLWl0pdaltCmOgIiAiautB3Q+1i5QZZPDNc9eLLMuE+ZNUxb1GaDD1LYmzeOzYJsrT17h7LWYz0Xe8f9HW6lAS4QdTZucJqlqphr9BzW+/1W6tZdqiipXPLGe3C5VufkkcNwPZWTm0/Os+XLlGJMNpAN7FX4H7A/u9cIiR8iJP3gf9dUkwI5vsvpkKphORpxCX0u/TDabmyesmme4qatdQoP2bwVEr1ItbPfs6rDaEwHuuzaqKWTj4iUurFYGq05vL0Yvkzd3PadExlQm2s8NtWPl8hEDw/RCiFz7VvQ9I84J2EBnLkJ5AVBdOZqqG1Elk8LVh73wnTZyRP6qEXiRdUs+Vm+dNvrMnFwV6ohBuWiC8HOlZruzCHwz4J4Hf67aqi+UYg1CVIm0rmcKVFectNH+dTiVliotRdFEg9wCv+Hc6Ql0B7TgziIZN32pGnzfFVeFK2ALDqT7gU2paf6q0H+/H4iqIKf2d1dKd3Xg1ceYK8eKqzHaNuje/i1zq61gC4m53lTJw9Hg8EwhqspgbHv1fuD8FajXhti8EHwp
 8VBK5Oey
 CPx6hew7DPBr09elKDS9fxhYy3tDyeKrLL7YF1LAJMwTS893M+J2RIblpNhdfBGUppmR7Bk3uDrC0VWcu1NboJ8p6+Rt/hfHmqKSeZ3ZhMunYmOa2pQPrg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UFFDIO_MOVE under the page table lock clears a PMD, checks if the folio is
DMA pinned, and restores it if that is the case. A concurrent zap can skip
a none PMD without taking the page table lock. Since UFFDIO_MOVE holds the
VMA or mmap read lock, those taking the read lock can race with it, e.g.,
MADV_DONTNEED. In the MADV_DONTNEED case, the affected memory can be
neither discarded nor zeroed.

Fix it by invalidating the PMD with pmdp_invalidate() instead. Also add
smp_mb() between pmdp_invalidate() and reading folio pincount to pair with
GUP-fast.

Fixes: adef440691bab ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Andrea Arcangeli <aarcange@redhat.com>
To: Suren Baghdasaryan <surenb@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 mm/huge_memory.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 72322bb86ff4f..6a9635c7e0b48 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 			goto unlock_ptls;
 		}
 
-		src_pmdval = pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
+		/*
+		 * Invalidate the PMD so that a concurrent zap does not skip it
+		 * in case a restore is needed afterwards.
+		 */
+		src_pmdval = pmdp_invalidate(src_vma, src_addr, src_pmd);
+		/*
+		 * Syncing against concurrent GUP-fast:
+		 * - invalidate PMD; barrier; read pincount
+		 * - inc pincount; barrier; read PMD
+		 */
+		smp_mb();
 		/* Folio got pinned from under us. Put it back and fail the move. */
 		if (folio_maybe_dma_pinned(src_folio)) {
 			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
@@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		folio_move_anon_rmap(src_folio, dst_vma);
 		src_folio->index = linear_anon_page_index(dst_vma, dst_addr);
 
+		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);
 		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
 		/* Follow mremap() behavior and treat the entry dirty after the move */
 		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);

-- 
2.53.0


