Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0536606A331
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dY/REmn3
Received: by kanga.kvack.org (Postfix)
	id D68086B0601; Tue,  1 Dec 2026 19:01:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3ED36B0603; Tue,  1 Dec 2026 19:01:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2EAF6B0607; Tue,  1 Dec 2026 19:01:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8F44F6B0601
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:01:50 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 16112A6BC0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:01:50 +0000 (UTC)
X-FDA: 85497089580.21.FF3E77E
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013038.outbound.protection.outlook.com [40.93.201.38])
	by imf21.hostedemail.com (Postfix) with ESMTP id 11DE51C0008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:01:46 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="dY/REmn3";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf21.hostedemail.com: domain of ynorov@nvidia.com designates 40.93.201.38 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796169707;
	b=YvoUzVrNDTJbN2gF2KX5KCkkFKaFF5hxOvreUOQhI8NuWo0CiSOodIcjWqnbm58GGihkHK
	Yy/hLVG00fUSAf9gLwyFOaIYR3x1CJeT6MuAijB7ThmFw/4/JdiTTDeM3gOT858lTF4i/b
	d0z4/u9iD+mOWuTIZJ7UamOlbZhExds=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796169707;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DWXADvGW7cBL/1SyD4lXaTccD3zm+nLwOwvLmoky0gc=;
	b=qGvyW4P1N487/tNdp/s8mr+51kmdlsOzgzDzWeUTmzKV7vomK0nFNhnmM/hayoca9tx8cr
	l5OU4TyNBufvbV/+8Obg2y9nmrGUs9Cdyef12Z85ujAAZ3zcwQ3dZl61ifdEANVspak+UC
	wVmbZDh/ze43R5snYgIQNTw3p1xsbDU=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="dY/REmn3";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf21.hostedemail.com: domain of ynorov@nvidia.com designates 40.93.201.38 as permitted sender) smtp.mailfrom=ynorov@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GyWANMA7IPSoDiCQIHe6B5Qyfq3rL+EMLGbscdZhAUBE2pifJcD4BwOykXD3rvEqyHWpo2erBavvhoqwDj1+FR0cfUB5MDFbKu5mIsCxGVR+KhosuZr5ZZln+TE9tQKjNOoxVYWuk7IcgJgkR2xwlWOSYUgboqLGnK7cUD7Ao904WJStH5rwFI2IgBHv4O1PRoKZA/8KbIld90P+VpLnck013NaH55N/T4U3qnk/OBozjxHBNuKwu390mG8RF7tdmTKS6qw5aCJM2Rk2APDvzzn2OyAk6h3u1EBwpV3Yt61DsKRdUzx4oYDB/kKhOBsPxPrGg0z0k4QQ3VtiwpaNgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DWXADvGW7cBL/1SyD4lXaTccD3zm+nLwOwvLmoky0gc=;
 b=va9qgkqiW9q2DYSLZ49qgRFAV9VST9vwkXqDBCDVObuZkKvaZNLQFaNQvauPODZDnbSjlIZlYZVtemOi7ku5nRFcP+iR2O3hZNrbKuvTNzYKZBMDNiisMSSbMJRBBU3YIatBIgXyTLHd0XUBluO+mIp0V3aLCf39aeRRfGp+DnWqW98bZW37PpdWEUqDsOkHcBfkqo2oOv3gEwgA3q3HfojrXq3kyJ01E9qPPmbJqFS8Qk/QOJyeFthzDof63smVQBzR5lAcagHYKem882QWVabXypaPULQvSxH3jGATfSwUcdMsPxrbRCyes5+ZGT7GV3CGrA6Prxc5r6oalsquMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DWXADvGW7cBL/1SyD4lXaTccD3zm+nLwOwvLmoky0gc=;
 b=dY/REmn3v94/XpR1/8OdcO9rNeknC6fmtHy0gZ4x+oP0CYhEFsr4n0xnPbyzQm8CV48/ndQVtggZqlTpBD8p+fgIE0xSKFyD3k0eDJlFzrhbw2rn1j0Qha82Yf0ozAR3GF4Bb73f2mfsIFoR5cDoLrOm0QolET0C/R1t9SsyU+EXfuATkpAui/dZ+L6ETAG2uM2I3CjF/WlVQsPgH0elZj7AazS+a+sGoKERyG54hb29hYSFNymgR6sMt+O1Wyi5fkoPgry2YYyn8T9ukIMPiNgN9maxSgLFMB0bwnoFEEDLCf+JQQQMTs/Vkk/6I6yi2qrAJhhtgkk8R/7sBPmIMg==
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by PH7PR12MB8778.namprd12.prod.outlook.com (2603:10b6:510:26b::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 00:01:37 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 00:01:36 +0000
Date: Tue, 1 Dec 2026 19:01:32 -0500
From: Yury Norov <ynorov@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Peter Zijlstra <peterz@infradead.org>, Mel Gorman <mgorman@suse.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	"Liam R. Howlett" <liam@infradead.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Yury Norov <yury.norov@gmail.com>
Subject: Re: [PATCH 11/11] nodemask: add cpumask-style operation size bounds
Message-ID: <aw9f3BAkEtF3-4TF@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-12-ynorov@nvidia.com>
 <179606877701.412063.14508847057119050581.b4-reply@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179606877701.412063.14508847057119050581.b4-reply@b4>
X-ClientProxiedBy: SJ0PR03CA0146.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::31) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|PH7PR12MB8778:EE_
X-MS-Office365-Filtering-Correlation-Id: 142b0190-2001-4f13-0fd0-08df50076e70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|7416014|10070799003|1800799024|56012099006|10067099003|11063799006|5023799004|261021123027099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261022075727099003|261102130727099003|261102123227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	xwnu+JIcdPIV/Uvh4SoN/W2OSFFhSepknLMP91d9mFs+almnjL7a31yP7GSns0X4yFbZKBaFTaZOSafpxHaCpsbZ+SZBSNcWDZAVa5BLT2WRQPUM9o9NHG1+nbG4QX1b/LU8e0ZM42zryzatX0iXoFhBwnUup2zwIMdGDShRiYu0rI3uC7ZGbedC7IRIeoRt2rmrSEsFRWM8UaKyId3B78uZU9VQIhKO9e/uR4mc/eufLiHJOCURr24vQLp/duIDHf/6da+KUd6Zxr9g8H94B5S0kLkro6PuRmuHIu7SM4HypSx1D9VQO2a8Nyu2o6ruuiLKZT9j3p1NObfRP6ifFBUbGxjJmOI99Sf1ydabcJPS8lIt96bl5Vxn5OVqdwrHeScvk0rdlPaDKaTwqsNWwCRs7fqBOGvqhfTWE1dUuvie1kkNdce8ILJzUbxoOGqlUAgGuD3yURA8PvAqJKCiVP9vdrEKdQz9KeHU7RIjUN3DAQ18hfjfo+5hJ5uHgZ9q0S1rbtQmOMtiZ0AmVqMncq81SOW23NpVSz2JlALT+HFhQ8nAQu52zDMGhhFRKcm/Vx+yvRWEbfD//HLVprABLHz+vV3PjtkVJTLVJs6Bt+zrAtmLW7yxEbPzs8Zpaf5BryxezqQfQAHgCdyvkV7kgGjlRHVaBM77BewIv4iSEXw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(7416014)(10070799003)(1800799024)(56012099006)(10067099003)(11063799006)(5023799004)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261102130727099003)(261102123227099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DxWG2o0gZgP1T7OcLVAbnx4wLZjeszFjkUgnjDnHUer26muqVCMwRrqYqj74?=
 =?us-ascii?Q?vAxe3rL9lYDb+5d7SRHcDroRsfSAXHSruL2tgGA6k0YIVJqUIY58NWIF0wHT?=
 =?us-ascii?Q?n3pafCDgbKVRXFAJPG0SkL7m07OMqjZ1sj4wl5csdBoCksvQG6Qym98Us0Jt?=
 =?us-ascii?Q?8kf6BKpDynuE7DTjRWb9ciXGm8pF6NPQKtwBwJyEKyL8YULMLBYjU3InM33x?=
 =?us-ascii?Q?CSMkURO2mJ43kn/sh+ZAEOmp9DHbVOadRATRP5mUkP02EOq7zykOLI+sqh3F?=
 =?us-ascii?Q?+23z0uoH+KDSwJfuRKiMVFAgkZZ0Kh91sQjNsu25K6d7XbV3abnbYJ6mZFV/?=
 =?us-ascii?Q?o2/P9aH3nBzoiCeHUqD/IsNOT8hjMagBTDDtgN8SaGcHeXxyeDdKlhzP5z4l?=
 =?us-ascii?Q?++S5c6AFcqVmxNH7AB66NZ6sRWztNFUKuQQWK8JT29fup2Et7VKiIpl5UZVO?=
 =?us-ascii?Q?/0gkjnm0UyrsBqIWvFxv2jprocZmJLm+eTIFe/djxKRsamNKwj+OzAkZ+83Z?=
 =?us-ascii?Q?qFd8EL878jW7HbeSoyyHHGFEmvzrrj6fXIoy1Do8DywAGTyQcQ69bf+RTtMu?=
 =?us-ascii?Q?/tiJ/XJwI6JY9ue3xyEHMCLJCOD/2XYweY9toSi2ol/epEnvoeL2S8Q3ngCS?=
 =?us-ascii?Q?3iHGiRKoqvltLuT2oQT9gYMo0jJEod0RmtXMVzscOhUrSNmG/8PwrDeeBSyG?=
 =?us-ascii?Q?K6o3Im/nEt+jViNcT+5a9NuyokHq0sOo9zQ2RyZwJTvOVmYBadSkphq+9uNk?=
 =?us-ascii?Q?AoE6f4dJLQboLGGJ94BjHonHl2zbUalefM7AikBjWUgpz7HR439/tZdU+kTR?=
 =?us-ascii?Q?0gcvtIDqc/CB0QUPUMvOMZAANFtj0Ut8H4yvkkUlq9n9BRqM9qvyws94UVE+?=
 =?us-ascii?Q?7TLiqeo+hdKMeBfvkhY3FrPuZn3sr88gq3kp7Dkmv171Os0+4DritRnhiL09?=
 =?us-ascii?Q?FXgoGJwi4XNVUHIicN5hvrykcahBTdwbh5QHZML4XqhM9FefaS7YSN+yUHww?=
 =?us-ascii?Q?8brp0ggECWRV1Ei7agiWN6OuCFIwd97APywpJU86Vvi03sv1gzcuLkiNc2B3?=
 =?us-ascii?Q?xiqvJuGznEXKMAoBlDur3kq1RBvhb5HekS3X55dxKpkaiDJLROLwiAEIJbPn?=
 =?us-ascii?Q?rCHXVZzk5JSE6VD9MhBY8uEgsRsEQCThQtb/VEeN+THSMG5gSJlXCwE8KeEA?=
 =?us-ascii?Q?4a++7o5tEVr/aLCbgUL1nXrjmkSz/Tvrwtkvba4j210o7yyGpw+zO7fKYIrW?=
 =?us-ascii?Q?Fy7IP+HFeaZsiMC7JAQVLwcxgRPeNgjPT8w2x8UQfz0+Hhuxt6PybMROj2rd?=
 =?us-ascii?Q?q/0fOrTruAFsap5rp2yMo7SaMtJ23YLHGYalSfSYhLN24pqwHnzWPHg2zJW8?=
 =?us-ascii?Q?79DI3GmqBAbJZB+mP7lHHZjw1VEM8ePoNyykV3KlKcbpBVju7Hjb6hS6mCTV?=
 =?us-ascii?Q?qFgMFR5t1bsYlnFfwRVOY4s3BqMnAgeXZktK1Pp45VDLupaypiYbKfv5Dj9+?=
 =?us-ascii?Q?bifw4kA8oxsh0IrQ4mnxIiZfa5CA+rDwGM9Wj0XEvzeuwqqz/15zSM+Dsdlo?=
 =?us-ascii?Q?aMkpextgLf0+q+JvvhGWBW7B4xpfpql4cyQdmv8ZLczvMJsM+k+RsHHKh7h6?=
 =?us-ascii?Q?9g3uv52aKye2i7/frmUmvf1/vudg5lcl1VXK1/q4vIPa8R5yp0gZsjcpQm9f?=
 =?us-ascii?Q?wO8aNe7i0eIku6YL6cXamXmboOPeeIt4tQ2gUQ7w9/Xs0IzSNQF/LG1//ieV?=
 =?us-ascii?Q?lDPpJkNr1Q/wj200B8vL8MA2qmdYuV1/t2TacqEqkkmGVT9UGIn9?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 142b0190-2001-4f13-0fd0-08df50076e70
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 00:01:35.9904
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vp67WxWzDpggVU4BEGF5WSnEN/tGmaTtAqYwjqBDOVzAqfhl06un2uCG0mj1LCbANuwGmHRgA4UOt2hL3LOzSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8778
X-Stat-Signature: wzdtkf4xdheezboxryjo6oaq15b97wrs
X-Rspam-User:
X-Rspamd-Queue-Id: 11DE51C0008
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796169706-779613
X-HE-Meta: U2FsdGVkX1/9CcYj+CFpwuWlDsxli7dLjrFHmgZ9BNGdzF4kFXWjJbwQpCoG2C2wu0xJXdS1n50+yXyJoeefn8K9mqFY7hooXt8h8G6l7pBj80657eRujW1TD7mP86VbAIyXtp6+sYyv6ejq4+nPzRIG1a6vjxCCQ+Pt0bSCaNpcmBs+Tcx+GArF5IDtzineY8AFeBeGVTT7IbvlfzPTDcw78seBDUL0K5ZbWbn5mLvFLJlQQcEA+m9lQPnK0tTCkpp32vVjTZBzh2Zm+cmZvrJHM+/Gxq0ArfMhRG1WVPQgaNVMmmLeAieQFXHTJZt5nNg10NdLPhBail5PS7VNNxela18DZXqIpHnQHq+bgHuVLFnlcomCtHzpDbqIDLzN9LYfOD4d/S3MrkGJtE2O938qWW6eFAfoAXK0p7ds0pHbcQMmEOsjZq8GBOPImgxiAp4tjLJViSBTHavyVLgiD+Mix7b2psS1jFte9q0/NLL78fJRqFexRfUlsEILUj4aI3u1uViOq6li9Jv3d3TyZHwbpdNrVMeAentx1HAad9adzHsQqZEiscfu4HUft1+0+2y4blIR/Y2kSidC166BN8YMW3nuBkfTYKoSrY4BwxepIdj7prfGj4S/xoXvBYUKfL+rv6gSxj/ANNyuU5JjKK3A4pmOTrJ9eaFri6GjfEsIGnjbBlc1lq5lMGOSv+6r//9NuI5++oNZkBJMO8OqyojCJIWIq+n2aZKAEDDe4ePSibOTP1u4yrQLGsaox97C5mjG4g1JDm9x0LSK66DtzwrIE0tpAtWVDGkD/hl/efBXknfsh9ZexwwDmqOdvqtMHWorvvKr5W5aQjS9d3hnm8EkizScNWNlfqYoBT/4R27Tiu6ha5+AhV1ITZyssVnUZsUmTSz4HnfL0Rpuv19Uc9ljUghZpbNYR4biPJB9wBoDcf6wyDoOJjjJDiHUV8SUkWrpQByGMxlKi+9H+Oy
 MY1bBGz2
 ReEKUMk7vysDOvDdvs8zBY4qS8YWxIsvwrZsfkldj3dFIw0/ZYlTz76mB9yeM6htKlrQLvheLeAhfWkl9dPDgegujksOqP3tSl1qHHUhv8Ez/6YxpmN2ace/jPuq4RhQBUbSygcJ6rfHEgfhhgFuOoLZJmIgpU18/C2EzgLvwzDTM4tpCm/Znm1iQ5hjTegb7NKKI0w7TkH+UiD90nBARhpLWehnXEMZSBLo4rXPUvYGXdqa3IU0QbBg73c0wrMzf6lZlUz/+QeEhTU+aun1opT2xqsXHq+7+BHFA4lHeAerVeDZ2ji21XxKC0PL45FHZG/TOU5PmGto2f7xWPKkVuqJeOimYq+5GHn3JpK3xXo62mvrsNvxGzEPb3ioI/tcPAiHorlmRq18EqWX1xW6eDZ4iyMpzZMS63dblGwENwpCRY81qqvPBM2cwaoEwL0W+n7JiqCGT7iK8ag9GeV9oJrHyQxo2Oaa56h8s+PcMQ0KLM6wrqsDakayqdlmHTqx4u2FCpG/WyYPPLZGdt2uS/+GsCBmfr3AjUkBQhap1KMIsUH3XIwCBpPgLQOc3xo+nk5mJSKbj4MWMBrU2Dt3gAN4bQ8WfarQrHfVFBS5IeIfxOndNFXIgJ+stUXPxx3eWmnG36eqUzxvKqZaiMpmEJiuvl925kN7/WuP13aHU7I0Z+hS98osT6ZglNK5l1ofUlDYk/XFFK2/jMznsZWGsQ4H+uFdjYVB0r6JFCFzYkBsP9D8MXV4dpIMZhxku84WAUonnAws8Y8dm+aLK4b2V1L+5bb0OaGFRv+qigxDecz97IwcCwtGyHYXCCga7SiRG8KJw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 02:59:37PM -0500, Gregory Price (Meta) wrote:
> On 2026-11-27 18:01 -0500, Yury Norov wrote:
> > Nodemasks have a compile-time capacity of MAX_NUMNODES, and
> > nr_node_ids describes the runtime node ID usage.
> > 
> > Modern distros like Ubuntu default MAX_NUMNODES to 1024, while the
> > actual number of nodes is typically smaller. All nodemask operations
> > currently refer to the MAX_NUMNODES, which adds a substantial overhead
> > on every traversing operation.
> > 
> > Simple switch to the runtime nr_node_ids might hurt users configuring
> > their MAX_NUMNODES to reasonable small values because the runtime value
> > breaks compile-time optimizations in the underlying bitmap API.
> > 
> > Thus, switch to using small_nodemask_bits, large_nodemask_bits, or
> > the precise nr_node_ids, as appropriate.
> > 
> > Bloat-o-meter reports 1-8KB decrease of .text, depending on NR_CPUS
> > and MAX_NUMNODES. With nr_node_ids == 2 and MAX_NUMNODES == 1024, basic
> > operations like nodes_copy() are ~4x faster
> > 
> > Signed-off-by: Yury Norov <ynorov@nvidia.com>
> 
> This breaks cpuset.mems :
> 
> 2 node host - {0,1}
> 
> echo 0-3:1/4 > cpuset.mems 
> before: succeeds - result: {0}
> now: ERANGE

Here user explicitly refers non-existing nodes 2 and 3. So, as for the
patch #3, it's unclear, do we erroneously accept the invalid input? 

Any example with explicit boundaries is vulnerable. The above 0-3:1/4
would work fine for 2-node machine with MAX_NUMNODES == 1024. But if I
will recompile my kernel with MAX_NUMNODES == 2, it will return ERANGE.
It already happens on master, and nobody complains. 

> echo 0-1:1/_ > cpuset.mems
> before: succeeds - result: {0}
> now: {0,1}

Did you mean 0-1:1/N? 

I'm one of those who invented that N notation, and I'm pretty
confident that "2 nodes and 0-1:1/N" simply means all node".

> i think nodelist_parse probably still needs to use MAX_NUMNODES or the
> cpuset code needs a change as well.

The current state of things is simply inconsistent. Cpumasks use the
runtime nr_cpu_ids, which totally make sense to me, but nodemasks use
some random number from distro config, absolutely non-relevant to your
particular machine. It's not even exported to user, but we rely on it
to check for requests correctness

> But this also has me concerned there are other non-obvious, silent
> changes this patch produces.

I asked AI to find an example of using N in the group part of nodelist
description, and it found nothing deployed. I asked to check all distros
and major apps that would immediately observe this switch to runtime
nr_node_ids, and it found nothing again.

Are you aware of any specific example? If not, I think we're safe to
switch to nr_node_ids for good.

Thanks,
Yury

PS: Please check c4f392a35c4f39ebb2c ("nodemask: reduce bitmap width
to nr_node_ids in __nodemask_pr_numnodes()"). It changed the ABI, and
didn't break anything so far.

