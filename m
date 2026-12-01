Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07F6A606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UFJCeMEW
Received: by kanga.kvack.org (Postfix)
	id 348946B05CD; Tue,  1 Dec 2026 14:51:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3207A6B0643; Tue,  1 Dec 2026 14:51:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 210086B0661; Tue,  1 Dec 2026 14:51:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E681D6B05CD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:51:36 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 71320A8EC0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:51:36 +0000 (UTC)
X-FDA: 85496458992.02.2E20C06
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011008.outbound.protection.outlook.com [52.101.70.8])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7A14A140002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:51:33 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=nxp1.onmicrosoft.com header.s=selector1-NXP1-onmicrosoft-com header.b=UFJCeMEW;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=nxp.com;
	spf=pass (imf23.hostedemail.com: domain of frank.li@oss.nxp.com designates 52.101.70.8 as permitted sender) smtp.mailfrom=frank.li@oss.nxp.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796154693;
	b=1fUhxzT2fewVLC0vbCgXKKR8txWSfEsmVVBx8vpRwInAD2sY7mcfsAhS9TKIoeCr8hOQCG
	LjS2OGrtUBEvhUvjTzRQgIE7k19xv7neNa2MzkyAN48s8vHp1eTPMwhOuudULMUXYd5aD9
	e/kmqSYx5T23dBsFhq1wz8w7uY99H9c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796154693;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/zpMcAdve3RDPMETAaOqQtflXCbpDC6RD+lnpxUTmrs=;
	b=xJehlTbyZhzCgsj2kpyQtXqlZbpuIchLrXj51Y1ioGfvzHVf7BotWqfK2wGdT0FsCqV6+v
	orr4hjS6hKbqqZ72KEsAm9Z/1Kzf1k/iriPyEwWHMMGpcxpu25BteKPLoaVgHXTNBCEZEl
	dPH9xa7ZTZtRstV/kUu9tcKauM7CefQ=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=nxp1.onmicrosoft.com header.s=selector1-NXP1-onmicrosoft-com header.b=UFJCeMEW;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=none) header.from=nxp.com;
	spf=pass (imf23.hostedemail.com: domain of frank.li@oss.nxp.com designates 52.101.70.8 as permitted sender) smtp.mailfrom=frank.li@oss.nxp.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QAFZREp7/bllqMqMqOYVMQ32zfC3x6RIJQWPBMf9iOCBN5vIwYWsGTWEk7tEEniRTF/jlyce0YWJmugnqVxlQtOhFLWi8CXdTykUngkIvbQrWsA4FjXKdbRcts1FKSPuGqqP9U6Vnc/mJMmEwucBr7ornTUq15Dpyge+RfOGi3u9Z6LQ3dDj7CMkJulT7KpqHCCTjUBA9B73pE0cKWpzXVxq0868T56qa8bzndE1OX/Ry58UuftL5kyPIBe9/R0ZFS1m3i1EppJ6UUnQZ8zUa2B7fFz+o3YcG94L/WUC9SXx9cTfVPS2CFCyKLFg7zQE+cGXckByUBHvfrdbNwEE1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/zpMcAdve3RDPMETAaOqQtflXCbpDC6RD+lnpxUTmrs=;
 b=e2wqtaStFvGrisdyW0A6C0f/1b3qrtDEi9Hw9ROjAD7MVDxF1Nv6gzcRjPTtT/HyMZhuzD/JVHSYw2KUGh61eahPXjFcfNw4q5RaU31GX0TkMr7qcc2h2HSJv7IJJ/m+/jbCb8i3sKNnm+Ediu4veWn5KgcCa7t7VNtvRWgQmXc6LC+ai88edqyAsWf+uEDJj3VMU+eBV01jsxOmO4ZtS+oXaXXOcGjUzsKVPKhoQEY06Vx9kmJT329rOJjAkiuIU9bKnrMpDBBAbxunFxsz8LG4OBN7q8XAk+NAp4er9wpHpzeVAwVNliGVLG11F0KpB1U35BK4vNmhC8XKCGUK6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/zpMcAdve3RDPMETAaOqQtflXCbpDC6RD+lnpxUTmrs=;
 b=UFJCeMEWYjvxHcKed/rRUa7oGEcNUKvMit40MkM64QOgz7/+iOX+p4ywnzrF1bQ/djRI7p+m1XPpOWTAWRucja9kP0QMXDQAdK+TPdSVUs4Jk+RoOEIKgQbG3TWap/AIKspcLwykResiFXhfEu7nXQbiJq0OxS98s6iJxoEoQDcvHO1lEQrSK3cwMVBuNugAQHVoSR/M+uCG40j53+k8mDrH/k5P59a8JvvcfJ8Cx2XqZ7PPGliI5pYsxe8mNW0R5MkK0DzjAuu2DRaet4Kk9wrefflhksZ+m/W07m/ejCjvQfxvm1vzLki5ZtKzX2wrj9ZLI30X+P1xq3oyivSQ9w==
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10525.eurprd04.prod.outlook.com (2603:10a6:102:444::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 19:51:27 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 19:51:27 +0000
Date: Tue, 1 Dec 2026 13:51:13 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Shivank Garg <shivankg@amd.com>,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Karim Manaouil <kmanaouil.dev@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Teja Vojjala <tejavojjala@google.com>,
	Pravin Tamkhane <pravintamkhane@google.com>,
	Kinsey Ho <kinseyho@google.com>, Wei Xu <weixugc@google.com>,
	Matthew Wilcox <willy@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Vinod Koul <vkoul@kernel.org>,
	Bharata B Rao <bharata@amd.com>, SeongJae Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Dave Hansen <dave.hansen@intel.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Rik van Riel <riel@surriel.com>,
	Shakeel Butt <shakeel.butt@linux.dev>, Tejun Heo <tj@kernel.org>,
	Fan Ni <nifan.cxl@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Nathan Lynch <nathan.lynch@amd.com>, Frank Li <Frank.li@nxp.com>,
	Dan Williams <djbw@kernel.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, Mike Day <michael.day@amd.com>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>, Dave Jiang <dave.jiang@intel.com>
Subject: Re: [RFC PATCH 08/10] dmaengine: reintroduce DMA_MEMCPY_SG
Message-ID: <aw8lMdRzFU54KtSy@SMW015318>
References: <20261201141259.2124188-1-daniel1.byrne@intel.com>
 <20261201141259.2124188-9-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201141259.2124188-9-daniel1.byrne@intel.com>
X-ClientProxiedBy: CPAP307CA0003.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::7)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10525:EE_
X-MS-Office365-Filtering-Correlation-Id: 12ba7f5e-3708-49bc-83c8-08df4fe47c73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|56012099006|261021135927099003|11063799006|5023799004|261022105027099003|10067099003|261021130227099003|261022115727099003|261026135527099003|261026130827099003|261026140227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261022075727099003|261021133027099003|261022113327099003|261102123227099003|261009223027099003|6133799003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	lcauUOSytXcf0rLixA1pyx79NeTogl9HcwIDiyouo28NFUEVHzmP6GafV3a6HnTW4+dM9wu0POoauCDCKfiK3LQ+cBmhWhWzqm829tKjbSI+loe4x4qvHu12EDMlieoybvSm0K4yuR0PE/It4i1GyQJqeGtrZPbbqOjOacP8BzMWrl2O95l3ZAzIxTDT56H2Glmkw/4hd8NV5fI5j2NUkZUQ2tasTE3T9NeDhRn0QbO5KV8nTkLKiyVtISEPxBjJzcPZCMFThnjaEsQroUaLfL+TyB75SB4lh04o/ppmTwPH1oh1TjSVvEU1QjrURs8OQJf2UFic+M18GIYGMeLd/SnycZaGd+39iURcFr9sQ0jYgBDpBCNTIKsSTCDNDbcHWjlYGcbrl2pQQMg+UGfRCb05UK/J9AHj6z73YSjsiOf+P/rT0FfLpGuhSxNI0MsDU2HWOwNvwQnAlNNvw5tR8mNMFHLm7+u+WDpCa1xh8rgjgUSfDNt3cRo3SG7hebJrsQb6evocR2uJfG9pdarodi96sQ43eub+jH4x58TEXxPtIHzaT0MGppg/UgE2NN0RiSFRvcnIAB/j5cU5czn9Cn0vEflxuAvin1nvZLpLfQUqNwOjXUrtazaAwkyc5eXvyelwBonhxkHXLBAEYXd9Nxpu10suj//wodKkYJUp0Cg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(56012099006)(261021135927099003)(11063799006)(5023799004)(261022105027099003)(10067099003)(261021130227099003)(261022115727099003)(261026135527099003)(261026130827099003)(261026140227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021133027099003)(261022113327099003)(261102123227099003)(261009223027099003)(6133799003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pCjuaJAzfb6K40KGqZ90JMiARXkW+eYd4MrZ6IXblpwI0ODwuheGRZS8V06O?=
 =?us-ascii?Q?1UWVQmJNBrhDBz1xVZ25m72F58dkg9w2CsfaA29YsLActan2ujmGsa8b77Th?=
 =?us-ascii?Q?puJgcz6azRe/qdaczOTFFbPt+eloIK9gjMXsUcgVr4hNTjKgvWBeOkkvt+bX?=
 =?us-ascii?Q?CLsuUSFqNlLskCqPplaxlMbKnsGVsDQEnpvB3ha2MjZLTTW7UusdfCawUdDT?=
 =?us-ascii?Q?GeILAGVBQw8HcOYUSEarQTvzCHAJf853TelqDWYZI2lvaGBZNY0lcANljquM?=
 =?us-ascii?Q?cEjlFSrS4DfXCzZXwCUFoDJCOD9xYpxCUS2E5J4K77gAetYDoox2JMEiK4CZ?=
 =?us-ascii?Q?dGEsUa/4kx9qa4euuR4w9Rvk0N6Y6Hm3oy14lxJJZprIZoeiAbDd2wUIBiIA?=
 =?us-ascii?Q?eCrINNOXNWsEun9SIqP7hdMrNeqzmpFxnlAVG8f1oeZ43W15OzcHDvKPHkn5?=
 =?us-ascii?Q?jkWjcHJKQCD1Lg2xbkCsugRghelzJu8PjdTIgZKYKEV1pWWvVB43C94uvBpQ?=
 =?us-ascii?Q?SmpciWrlONr+TKSq0XEnWp7eQrmrY1JsbZd0AhydtKbLYul2YYcgQNQG9LX7?=
 =?us-ascii?Q?90QV5HPEv56xbleedr0IrpNlyJcyw1U+Cvd9p8vWYG2Ha3WxC69SHtOiZFxy?=
 =?us-ascii?Q?codHYAni8a3dHg+gYauR7RrFzitDPVf5KvarlyfZ1bnjibRTPWbQgZFvWnLh?=
 =?us-ascii?Q?sfpJvxqBO0/3EPk00DyP2su03oEM6Wtzkxux+cnNg6UgIqAL/opXBizDwUFu?=
 =?us-ascii?Q?G4JTdXj0m9iDGmISxrKFpYT+7omzztUFG7sHH+ifFubZL+x9i1TpwNcVxRCT?=
 =?us-ascii?Q?P+D0lqF8+oWn/GFHLCa9UzWheiBELPh5p4Rk3eVOJcVIJQFLCXnOjAaHqMVz?=
 =?us-ascii?Q?FgNhUPGT+jlSr5GbUVMZm/evEceTgJNzmJld4To5u0A570dTLpS6TNitRruY?=
 =?us-ascii?Q?AOhfmOPy6zk7YmBm+ae/yE0fL7KKrxwekNTQprK6O0QqnximX0+wr32KiqL4?=
 =?us-ascii?Q?Or4J8VChfupZ7IlYoYiveNDINuyIi4lxEcFtJc9l++BpwhWdvFKyyKvQDC6R?=
 =?us-ascii?Q?glpxjzMBd2bt7bbgbBR20lETTWdhEiJd2uP6LZ0sE5DIhe/bTz0GmsqdpQbR?=
 =?us-ascii?Q?Htv1P0Mc4hcaQLxyoRCXtFmTJG+SKuRA1elMtXMLFPAOSz3i7BeUGFCWdQIy?=
 =?us-ascii?Q?tA8qtTt4A/KkFanuXztRGtsp5quZgN8eXNqFfbXEkUxWmHtdVJ8NqJAiLtbG?=
 =?us-ascii?Q?739WpFYaK86BZaSgKzgUA8JPhjkTMebmfoI09U51StVs7eM7W9vZms/sYNqQ?=
 =?us-ascii?Q?Jer62yTp0bn7ksXOkUdpXNHXrqAi60IxQodhN2GE7rTR4c3uL5Ci/9qFto9k?=
 =?us-ascii?Q?mzjDSjuufLKePq9uYlUX1R/pzLla0SYRyF8Blm/KLxtzotYBm6dn/E2m0y/j?=
 =?us-ascii?Q?rOkS4FbmGZVo79T4JtFf2vT51ARdXvVG/T62B7Jtet9K1r2oKpDX37I/GBb5?=
 =?us-ascii?Q?2+/vd5N3+2JcjvGpl3q7+MFfXSr5LAE8mRos0yT+q7u6F0kTElmDiu7MkMc9?=
 =?us-ascii?Q?kGDsPUo2hpCkHjwHaSFyTxo8fHnt4GIjA2U4NbukWEGCu0y1/Vkhji6XT6j7?=
 =?us-ascii?Q?s/IwB7cziaG/0EEm3WE74DqM2NOMZVjPaQ4wPhUu410eBa10/4HlYFsFIuEY?=
 =?us-ascii?Q?1oHtKnW7uHlZcoc9Xt8OaNq6IKLJkZxwG313gjt1Chg1kfkfhEgWeRyLSgGO?=
 =?us-ascii?Q?kTVNTW/ta7GwBq4pYYZBlIg6mCDMnyZ4A2pJX5AAOou787l6hzJv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12ba7f5e-3708-49bc-83c8-08df4fe47c73
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 19:51:27.1291
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vtBs4Ym3FIp4DMhdH4bbQkhThVKWP79XXP/LzDCEBxx9jtfOcMTDYaIakAT3K6Pk7nkFNQz5gK2sx8Z1Ta+X5ty/pnO5jsfYEP3HnckmMifLl3SXkCuJFHNaL4v3WGly
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10525
X-Rspamd-Queue-Id: 7A14A140002
X-Stat-Signature: gbbnncbxz133brtz7uxg98ncpddq354t
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796154693-952907
X-HE-Meta: U2FsdGVkX18VdF8GEISSz1vTRWtW1bEDprpDXY6izCr9bM46QP5kLaseZLv2HMOHZGNiIsdHXqZIfGqBQ0Ho5mc2k/H6ikTe0DtUQb9ldQdrrRZXKJoZ8/lw9Hok9mzR52lJ+B3bv1nua7gRVtO/QZ7bJT2yCilUbk+BtXSLfyJe4aF31aG8m6MRqdrbzqAiK8s9OVfgheEUj/T4u5ezIQE/2GXIUnojdJ5Ik/XmTneyKZKHn4cdOVK9YnAw2F/PoCxIXJAoPFAuZJBJwig9puDaLsr9BMUGKcWiY5QbwAwXmwVtg668mMrpl1iGMgnUlfX8WDjDCJiGpUdXCHlDNnd0UWjXqabKCGBRDBidTC5dhUfMhA9KT6rSmp1swb7cObU+xzRgv2aFulTacitFm+QNd4RzOiDEfMM6ZyZcvQrIxARn+lUn/k5leGRfLwBcY3MVHwEHEy904q/0l/XMlajJO6kQtTUJtuSlJwF2IniyPPmeIZC7SzkaKuS6GhlfImsUdexF1KvqAIqd5MgCjLgcBuLJhAr6kF92Xfkg+zyfGVO9TGb9FQprjktvhNxGVyaEinZH1EG3nRqvWgMeJsgPda0gYpcwOotsv49qxc7XCPrVbuM9MWAcjTWXngVwT9XY4Pjp3BqGvWDXxZtgAjSYrCrHEqJ+GyjQmhUM/gfTofb3EzajmRXYnZVv7VE8lYw/hH9B+nNRhn63PsOsLRZz2XYL31E/ozOp2Byea/vHdeEnbHBgcdJWorKBeiLtUDPx9tmrDaZ+dGBoKwcbQHBLUdEKfA7d4Uv+pNvvAKdnr5Z+rochaRqsDR9xDYXB+M0DST5wfODGM+cVmR0K6LP1579kVBVEztO+Fy1VVESNth3K63Js3p34R+a86hiqBaEwbbffL4/Wf6PEcXfWntG7knle6kz3UpuQwQsINsgn14e9n8c8mrI+DsQ/Y1di2ugcgHBJaFD6TnArEP6
 6bsyCaBs
 nnOE9NAvv9Bc6NIPtfAkpRlbB6tNWeQqw9MPn2T0ITXVKy45u0NuSVL67QaRcWFcXZE8CuM6l2krp/wLq0cw/mNh8In8Qv3QrISb4Y0FnFy5q7vNuluHTjI1o4KaWXu9Z98YJ0WllU1VWM49oT3lPno/QXR65qS/YzLlxn+KYsf1nmK5QLM7/3ezBKWmbOi5JrYhPFGLG/1DHcvdAeP7jDJNuiHkqlN3Y8foZEQhLzWVXXuC81+a+Y4D2W2IEQWCipJHWmwottBEk34K6WZMMH+IX4vYjlxP02owb9M1CeV01gU7Vh4wM0Do/WVDVxZxX1/BWi0rPtVMzfu7OpZy4DBQMPbfzVNRWVfiqiyVE2egyxBb4xnddNQrqN0Z7JrB3qCScpcHnTRb4IBm1gQzYrcSfMz5MExE0yuBIuSEYZIe9Xmn9btDEX9eKsr/1Mc/2+xeKUapaJHeoIwfobis02DlR2rOA1lugVIl8T7Y921pRBIqKeOryiq9sBZ0Aj/5HEtoKcJ0K3DYIARAvxl5bFU7cAUBp1+rXOc9SeaH6HT4Hlt/a1LlS8GI9yX9lELdtO/Mg1HckLsWXn3+ewAq/p5idK8l47rT+5dKaC/eQWDDLa0nvXEZ01/JWW+uZUSIAeiZUHeOkbELqHWzcwtXc+6GNQjS2A0636dW34VFBMURB+UZP1oj1R82kBIrStpFRFHYToVzQdvvTuS6WPhC6bzv4foQXq2Rnrm2nmFXiBEtEGBMMyArGzUaaIAAL2XIy2VHKQErOJUcdfbsgvTa8jhAGi4fYio9aS3Qhh2Z/LX3n+0qBdhao+hxA2kv9x8hxLveSgKSugrJ82n1IVZ5kj2GyU8goSdOD9TI4QRwSKZptts8TOKjNm8RtvLhU1PFHob91NmJ4hadOL0YObxIF4Ia6QA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:12:57AM -0800, Daniel Byrne wrote:
> Reintroduce the DMA_MEMCPY_SG transaction type and
> device_prep_dma_memcpy_sg(), removed by commit 0cae04373b77 ("dmaengine:
> remove DMA_MEMCPY_SG once again") when the last in-tree user went away.
> The migration copy offload added later in this series is the new
> user. It hands the provider a scatter/gather memcpy in one call so
> that batch-capable engines such as DSA can turn the operation into a
> single hardware batch descriptor. The transfer copies min(src, dst)
> total bytes.
>
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---
> The cover letter of RFC v6 lists this hook as a follow-up. This is the
> dmaengine core part. No provider implements it in this series.
>
>  .../driver-api/dmaengine/provider.rst         | 10 ++++++++++
>  drivers/dma/dmaengine.c                       |  1 +
>  include/linux/dmaengine.h                     | 20 +++++++++++++++++++
>  3 files changed, 31 insertions(+)
>
> diff --git a/Documentation/driver-api/dmaengine/provider.rst b/Documentation/driver-api/dmaengine/provider.rst
> index be47852e5a0f..e844c7c0fce0 100644
> --- a/Documentation/driver-api/dmaengine/provider.rst
> +++ b/Documentation/driver-api/dmaengine/provider.rst
> @@ -162,6 +162,16 @@ Currently, the types available are:
>
>    - The device is able to do memory to memory copies
>
> +- DMA_MEMCPY_SG
> +
> +  - The device supports memory to memory scatter-gather transfers.
> +
> +  - Even though a plain memcpy can look like a particular case of a
> +    scatter-gather transfer, with a single chunk to copy, it's a distinct
> +    transaction type in the mem2mem transfer case. This is because some very
> +    simple devices might be able to do contiguous single-chunk memory copies,
> +    but have no support for more complex SG transfers.
> +
>    - No matter what the overall size of the combined chunks for source and
>      destination is, only as many bytes as the smallest of the two will be
>      transmitted. That means the number and size of the scatter-gather buffers in
> diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
> index 34be53487a21..bed2a80cb538 100644
> --- a/drivers/dma/dmaengine.c
> +++ b/drivers/dma/dmaengine.c
> @@ -1219,6 +1219,7 @@ int dma_async_device_register(struct dma_device *device)
>  }
>
>  	CHECK_CAP(dma_memcpy,      DMA_MEMCPY);
> +	CHECK_CAP(dma_memcpy_sg,   DMA_MEMCPY_SG);
>  	CHECK_CAP(dma_xor,         DMA_XOR);
>  	CHECK_CAP(dma_xor_val,     DMA_XOR_VAL);
>  	CHECK_CAP(dma_pq,          DMA_PQ);
> diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
> index 805668fbe437..5df4bfc000a6 100644
> --- a/include/linux/dmaengine.h
> +++ b/include/linux/dmaengine.h
> @@ -50,6 +50,7 @@ enum dma_status {
>   */
>  enum dma_transaction_type {
>  	DMA_MEMCPY,
> +	DMA_MEMCPY_SG,
>  	DMA_XOR,
>  	DMA_PQ,
>  	DMA_XOR_VAL,
> @@ -860,6 +861,7 @@ struct dma_filter {
>   * @device_router_config: optional callback for DMA router configuration
>   * @device_free_chan_resources: release DMA channel's resources
>   * @device_prep_dma_memcpy: prepares a memcpy operation
> + * @device_prep_dma_memcpy_sg: prepares a memcpy_sg operation
>   * @device_prep_dma_xor: prepares a xor operation
>   * @device_prep_dma_xor_val: prepares a xor validation operation
>   * @device_prep_dma_pq: prepares a pq operation
> @@ -940,6 +942,11 @@ struct dma_device {
>  	struct dma_async_tx_descriptor *(*device_prep_dma_memcpy)(
>  		struct dma_chan *chan, dma_addr_t dst, dma_addr_t src,
>  		size_t len, unsigned long flags);
> +	struct dma_async_tx_descriptor *(*device_prep_dma_memcpy_sg)(
> +		struct dma_chan *chan,
> +		struct scatterlist *dst_sg, unsigned int dst_nents,
> +		struct scatterlist *src_sg, unsigned int src_nents,
> +		unsigned long flags);
>  	struct dma_async_tx_descriptor *(*device_prep_dma_xor)(
>  		struct dma_chan *chan, dma_addr_t dst, dma_addr_t *src,
>  		unsigned int src_cnt, size_t len, unsigned long flags);
> @@ -1246,6 +1253,19 @@ static inline struct dma_async_tx_descriptor *dmaengine_prep_dma_memcpy(
>  						    len, flags);
>  }
>
> +static inline struct dma_async_tx_descriptor *dmaengine_prep_dma_memcpy_sg(
> +		struct dma_chan *chan,
> +		struct scatterlist *dst_sg, unsigned int dst_nents,
> +		struct scatterlist *src_sg, unsigned int src_nents,
> +		unsigned long flags)
> +{
> +	if (!chan || !chan->device || !chan->device->device_prep_dma_memcpy_sg)
> +		return NULL;
> +
> +	return chan->device->device_prep_dma_memcpy_sg(chan, dst_sg, dst_nents,
> +						       src_sg, src_nents, flags);

The key is how resolve src_nents != dst_ndents case. and each sg is miss
matched, for example:

	0x04..0xfff		0x14..0x1fff
	0x1000..0x3fff		0x1000..0x1fff
				0x4000..0x4fff
				0x6000..0x5fff
	0x4000..0x5ffB		0x6000..0x6fEB

Frank

> +}
> +
>  /**
>   * dmaengine_get_max_xor - get the maximum number of XOR sources for a channel
>   * @chan: DMA channel
> --
> 2.43.0
>

