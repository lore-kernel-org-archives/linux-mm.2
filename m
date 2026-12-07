Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFF7E606A334
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uo2Gn1tQ
Received: by kanga.kvack.org (Postfix)
	id 69C006B00EF; Mon,  7 Dec 2026 16:40:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 674846B05C6; Mon,  7 Dec 2026 16:40:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 589436B05C7; Mon,  7 Dec 2026 16:40:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E197C6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:40:55 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5D61C1C45D0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:40:55 +0000 (UTC)
X-FDA: 85518507270.23.87E9FE0
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012035.outbound.protection.outlook.com [52.101.53.35])
	by imf31.hostedemail.com (Postfix) with ESMTP id 8702320007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:40:52 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=uo2Gn1tQ;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf31.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.35 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679652;
	b=bjh2Y4pQooOvG/Q3VGqW/cuDGcphjj8PAQ7qQDCeKk/zgrHIBxMvFti6c/kdkOmAsIowW1
	iEDojut/ZZ5646huwnqUlgRle+U5sUAymhsky11fsXYJx/8HeI9JIfGY8BBYefpLGW9fDw
	MrrmszgzbTRlLM8AlEw3VsYOLDMaBBo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ltZDOpPrLcV9mGoKvua/CDFmjxff+m5m4mSnUO6IPp0=;
	b=r2JS0JoQhb/cSA58hCHftudsnocqOlNlTBuZdItmBRzaALyNYA/eR7H7Ay0L9zGgRrez6z
	Vb2j+ZMld+nBdcNuJtshU2fn7xgdykcZOlyKkTfjtlfyyGEvcZPs9WmOEeNLjNRNEhy1ed
	/ZBVhKUFWk8TqviBiuStKm+/e/JI8eM=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=uo2Gn1tQ;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf31.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.35 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Aa/QTgbY93RII4Lj/ulLn6opdqM+RRgna47IsnWBCHwuu9MWhvHdl4o/yaS0qctx0xy6Nv79akPEJu9KRuQpD0xl8Isj+3EF2MefjUD1nB1aF13UoyDzdIRCRwkyCMQEequ6LquMiDMKMZcRSONhnRta/k1NM8S9Qn6AKtBKcons7tLgd4r2ZjFjMWNODCQhmiLVQ7JH5lXyP6U0+nDBnBUHOLvsztnEYvdfVeyKusnMYlHjcF+oHNOipJq6vzWfzQ+FHGZvDJjw/lw1IAl1kt9MsB9dLrsSZGvnVWcb/IzcrZlmhMUKopVfmZozNV9E8K2jPovveOvHmcVyJey9Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ltZDOpPrLcV9mGoKvua/CDFmjxff+m5m4mSnUO6IPp0=;
 b=Ph069PybXRzE+WCg/h0D/Jqv/riQvc9+20xkjlN15fQp6y3aIWeWx6QcjjVmpPLKPgC4FndRlEA7tex9AHUw8XxmI33oN9n/bLRg9pnadg/gyySM17+ZWhErWGkzg0fS0KB1byJuXEORMH+oDRsdJy8enyEW7NWVS3LGRqf9ooBZDME421iuL405qgixJ/QaT5lx4T4DCufBFg+Ru4UwRT7f+hGTdhZIRiqlSD8GBswnar5GtxqsJgLdQQvzqwHU84sPVp0XoYHGZEnpoHFljBUM4NBvstAorFxzjcwDTKexe54qkaCDBMx0dtrM/ibD6HrCH1BD6yZGAkzfb5EFXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ltZDOpPrLcV9mGoKvua/CDFmjxff+m5m4mSnUO6IPp0=;
 b=uo2Gn1tQJlSa6zyMSJZKmjCbFdgmbcWaYhvlyVJ0js4PGvWQQzfxTQH/OMNsgbaUMkNhMkVstaLjlo+iUeYZlBLZc8R8+Ka3RFcFGSrG/+SM+dnIowa3jyB5IX4Y92O5z+wZLzxhWQSlTJQg4JlbhkkcGb64gf7vB+zFkm3RqH9omuBsGyN6jmcanUjEOQPCQ9Z2hiG+8oMYKdq2uaO7rWOjCElRMlBPDotd1WNNf2muFeWO0/1+9n/sYs8k04QDg/I+sFLBBmHtLB85AJrX2hPZuowVyft1JHgwyfN+n0XsFJhVk6ixpq+AH+yk4XFfLpqIvbDMHc0AmEDf01pKmg==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:40:46 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:40:46 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Dev Jain <dev.jain@arm.com>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/4] mm: page_alloc: do not capture HIGHATOMIC pages
Date: Mon, 07 Dec 2026 16:40:44 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <288DEFD2-6524-4B18-9C88-8ABB70A07F31@nvidia.com>
In-Reply-To: <20261207182441.2810512-2-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-2-kas@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR06CA0018.namprd06.prod.outlook.com
 (2603:10b6:208:23d::23) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: a929af8c-657a-4544-fe44-08df54aac0d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|4143699003|11063799006|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mHcbkmLUBpSpgst8/4HVqlekv1OnVHwof0Ul11pwRMncvqdbR4esDpytVynxh4eYktn5ZXAry/U6zLlFwLXm3d01MQ+YHXeCdnlP1JIqmL5+ywRZ3xWuS+LWA+wih/x7JSIZhKWE15eeDST+WIeJY9mul4zlLI3FG128EENIaQNrJyj7qxnrPI4Ld2/UD8vAhWFvftaI0xdOgzVTu3dXikxTM2jz+2bWEJ71bkT9SKLq/vgz3kkQNRpFmofe1Tl/m+y2JNN5lKhoCfCI7EesLbllHS5bG5RpLIa/+LQEdSLXtFc4PYdhpYbsLTZaEpyx0xerLnVfAgsCS5xemvUNhkss9UKCUWer5GYTNboIulgQJsj9Z4jo2ShmKwVQ9hGv6NbXz7cbakRo9Wh0cmR8Yc6cUKUZfXgb55xJbtS7Ef/Y8FOznqe6wfiZYmSXiEOoEQhjOVuiUAzt5nXWb/jD8jWgUGhjx16jSPhjBI52t2h/eFokdQ6Ba+vi1PGYzwuC27LeDiS3slmu6AfW9fOftIG7GQo26WQNW4Rm3tcayiolsgOgGRZL7iUU8BKjjYHaxR2AOPBQyu8/7cFqM/7/V7Pp2ZBM22CaIPiRU6D8263cxG/L2Ro4k3AAN2fxosS0xuJUFURfVUyF00pege4J79fCkmSgAVAOFT4tphU6sEg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BeQJztePgv1hFYUwfhRMNvCYVJryBxKBnGot3Cjb1k0RWTtNqWAH0a03uoz4?=
 =?us-ascii?Q?Sh9ApaCUTvkkXdrGaz4DyjBfpKY8DGEE9Rer9bHqX6MQ7Ii4wLbyCN+QpDhB?=
 =?us-ascii?Q?gtHx2yHzIq7xOqRRILZiPcKPmRiki+z9qHLELoBFehzgqP9UoX2MV78Ytbur?=
 =?us-ascii?Q?qUtJvnvzwgM6daq4B3R5R9R9J1IsDa5HdjMiuQcTiTIJzC0T432slExErbH0?=
 =?us-ascii?Q?+KJRG6lKHAbiW7kLxPCA1Lbw/0+F0/YV4gM3i/XkyF/P1JhqqqvJAVWbMpZg?=
 =?us-ascii?Q?m4FfjB3lIAwp40VbzpYatnEJ8jzXlZKjgt/fo1s9z9OkH9ouQVZ0JBVMueG5?=
 =?us-ascii?Q?NptUhWD4PdP7dBa2I9vytPj+6DM3D+vTB+mo+/eB6dHqfFO9uJynXJMm/51U?=
 =?us-ascii?Q?XWjRQVsCeDthisKbAUbwWoToH/DtNqVK+5muA0D4I49Xw2FZaxD1NuwFmBf8?=
 =?us-ascii?Q?lg9OZgVCXlaQo4Jn+UVwpjDM77+kQ1bh5M3rhJvw4t6w92cM87Qdby2rMTVV?=
 =?us-ascii?Q?qCBwy3DA0Wtf7HLkjB3QExl1PQpGP+MXqpQ1LjqMpmN1gbGZMMFdznfENIvR?=
 =?us-ascii?Q?2HM/5+jtSCglnT4R2m0dpdTHo0C/mrrjSTY3CQNfXuz1oqoOxTPorZ2GMrF0?=
 =?us-ascii?Q?ACVWAOBNXxkJbHzqPKxSh9V4hEhJil0vv/V0GX/8wjUS9P42qMcw0RoCF//p?=
 =?us-ascii?Q?4Rc+4PhGjj5BuxIDsw5YEl39MVMuFo3LmMyd3SuyyoO6uhOFey3gUlfPigWH?=
 =?us-ascii?Q?as3ok+eM9kazjV7OP27EYU7LTrb2XxGFmkt8lZP8e1sqaoR3Kt4RkS+8W+NM?=
 =?us-ascii?Q?GC997XHF3/B0p6v39Y1vuu/ax/h4yg/qmMbfJKE2BTBSaGshCR6XsdwQOqDb?=
 =?us-ascii?Q?UZ8YX+grkf2dxeRttBo58xNiU+Xk+ZHceKe2jTujNTYJpOC/8/qYNKiwqLI1?=
 =?us-ascii?Q?BTawsAdv1KwH6IAYOheWjXHeh/mw2iN1pbhAyuk73l9V13QbgJZa/3W6aXp+?=
 =?us-ascii?Q?oKi+hEZUEi15M8myLPuO/AAEM45ZHzvep2m8ClszR1LBsjjS2esZ+GAaM81Y?=
 =?us-ascii?Q?Z/0fpP8EFtHVqlMBHJanbG/8eChgfh4OvHsUY8+tP0AkP+uVnUj31lG6YCj9?=
 =?us-ascii?Q?NQ6TGX6ZSxJLP2ub4Rzk827ZRaZ7e9GZRJ19ZfXUc4DQHa+PNtzu1y9JcBF1?=
 =?us-ascii?Q?S8A8LmgKCRwvNmwlG1itgdSFVoGH+eEWdHpJ/4S7XhvE72e8Jw/pv2arnbRm?=
 =?us-ascii?Q?zlfE3Nd77dNNrOLsnfgB7e/FrUaDpLoZGKEFL2M3Unkr9i8op3Mu0W8ZDLj5?=
 =?us-ascii?Q?xZ4aerpLtG2ICuW3LfhtLSEQ3TX0va0SVohSqb2bxWKqgSmaXjUQRfP5w46K?=
 =?us-ascii?Q?mYjH80AiJg5lwJnO/tJ2UYlJgXH1RAVntUHiXseJEhbog5lGNxnLYihMalIl?=
 =?us-ascii?Q?YiyPXbGq5qXvNPwD9dZV4ztqhw7eolI4tM2R79WTSR7LMlQEYuGjscnvHhal?=
 =?us-ascii?Q?j+StLJJQ5vgXjyOJUjL0XDrnKGeD9eHM97dG0HpIkpR4NfDiMk1bZz5x+Krk?=
 =?us-ascii?Q?EIsgsvhdlVuLDFzQF6+JhqzeZr+DxBerbHeWs688s8V17jftEuzzrLU5B2TF?=
 =?us-ascii?Q?MGrufV0+3whjKTAdKr2fy/qjmyjdwVs8imtMjNc1sM73rWBZS7fS1HWbsci3?=
 =?us-ascii?Q?o+aS5sLmiCC6Z7UBgvSrZB63CqlmTqCEbFb8myGQaQaA1vErbqMpdt+dyk2v?=
 =?us-ascii?Q?BHfccUvl+A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a929af8c-657a-4544-fe44-08df54aac0d0
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:40:46.7040
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pnN75H8BtSQV/uHfJvTT+DGaRqiZ2BcOPkABBHNeR/Xksemaetf2bllRubjtdp0y
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Rspam-User:
X-Rspamd-Queue-Id: 8702320007
X-Rspamd-Server: rspam03
X-Stat-Signature: yt481rnae3zpifgro3htis76iiwk7uoo
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796679652-839410
X-HE-Meta: U2FsdGVkX19unUu0tR1gkIwePCQQWtxTudG91wpjrWOo1hdIKQJhmG7M/X6J39TRKikAqOoKkDY/gfIBivYxKGfZjayVx0eVjDNX7HV4CbiwGNI7FqIv0ljmXTAvEbYrZQ8jGAMuCMCOZMVihMtoRW+bnh5rx/fQXsl6BicR+4ZuQ64vNRcb2jG7/dqxelZY5gGQxbfp5igOCdStMs2FdGfGEMz7oqdOrOLy1DjTkCW7sSOy7406j4nXhHnD8PNlV3jEWmKZxI8sR42Q3agoyh9DqhpYGZom/TxbNqKVsVF9wKuAY1N/rdiEgg3u31Hg8T7EI4zzHAJ8AQG9VEDPv81U2OpXeCyGwKvGHuD1aTfqihDz+74vbtu5VH4Qaz6yndc8iFogMz1Aq8UyhUJFop/eHn57P8C/2GlGtX9HgOvQ0FxzRjuoB+zABk+Y79+ocNjXMMmfwmt4jLNbZU5RAlq7tj1N1JvXz0PSJ7dO6MzmmqeMUcbl0145mLPrlNokB8+nFGRBeN+xL2BIZwHs9hVgQ05FKx2itPuQUjeJvb1xIuNnVydHSrqHPG5tqQ9bKNtB4a38hohuDb9b9CMQOID32h9MQCdO0guspY/MdbZiEx7nFEVV6/fqXxDYTAmmQVNwpfj8cPolZlcdQOmcpsg6/D9xTqWxuIi5saLgShzZG7SWF9I9r+vyXLfJYgSgbml6a5mlvtk0krXSrwDfLfBS0bxVS7y8852MsYzYM/4WwpogyiePlV/7DsvySxs64E+9Sx+ggBIW6hQU3M/P0S9ITtpqiYbRhfCTNw/YHm0Dc65ps6PwDTtpX7q1HH68E/SDQEQlZx4DVmfbDO17AL+bXWzjizHDscPJe/A8MhNMQnF17WC8fVT3X4pMq0LVo+wFVZbNtpUKBMMVmlLsbfB1UQe9RgmPhVhvWn9vD7KhYexZ/+QlZSZHrKPBhsPpGJtVxTcS/vzoZKtu3vL
 sCre+mP1
 IBEd6fDUI7Wz4LshbffoKLW4IO33T1N6Ln92+hrdiadfPu5Rgqzn0JKnJ8Pq9+5DpFO8WNj/CzuvYcYIVJ/4XcWhskSblqWfP/pTQ0UzzW/hWJewj/A8LCPH52+w0I5qz1Sc3aNoCGtJYEbS1JiSMm5JA5HY5B7oAGuYv7OjtVwMX+XQxNgYKFaiZYaCDQD+UsXaibca2VVWWVqp9nUwnEqEox2uf2eJd/qgqmkTkYUQo/PSYcfQYpmCajFaufDsa6nEiY1om/1KZW0iC5UrUEoO+VowSMSvCwBqa2/8I2abh1AWphq9Mxe6/1oH48mC/gms7aPqX26hkkTS1osyR4bxRA8Fl27O/XGvlyFOFG7bqgTqqC44bi1Gd8nw0lfS1v+yNMhBbbxVZMxRSpFBNBuHacH7T1AftWVtbhbX8//5K0wPPoyFXapYMZqsaAdxRRz2BlVtC7hR7k+DasEkGSfusoZcUVFazsmAi0Su7eHiHIwfuNLHVtE2Bd22Oa06wqTXXPh6MvMxJh3NixUdBEQU9M1lFWxsShADHRVbD2V2zaAVH4XrXRZbB/kFyKNvIWwChoclaN+SIJGXVMx9KWx6n+USv7TRopXPzmubw+6/D7ZSlHX2KRgruNppydnYa2Vi3ntjx4UhMOTWGnKM/UILbz3sf/tNJOl5xySPC3xc77U8mh/qkAZDrlhvSNl5ewtTGm3qFDTWgEZAIEGsSXsmAy56kYXbC9QL+hfNg3b9Z3eHsVNmDQutqsZLSiBXMrElIrSrseAIIGMv2GOiMTkeQsotQ6rmD9CHh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7 Dec 2026, at 13:24, Kiryl Shutsemau (Meta) wrote:

> From: Qi Wu <shijing.wuqi@linux.alibaba.com>
>
> compaction_capture() filters CMA and isolated pages but not
> MIGRATE_HIGHATOMIC. A captured page bypasses the buddy freelists, so it
> escapes the ALLOC_HIGHATOMIC check in rmqueue_buddy() and the
> nr_free_highatomic watermark accounting: a plain blocking allocation
> can consume a page reserved for atomic allocations. HIGHATOMIC pages
> reach the hook through PCP drains, which re-read the pageblock type
> before calling __free_one_page().
>
> The gap has existed since capture was introduced; commit 7e8756d7ad22
> ("mm: page_alloc: fix non-movable reclaim storm in defrag_mode")
> widened it by sending non-movable order-0 allocations through direct
> compaction when defrag_mode is enabled.
>
> Refuse HIGHATOMIC pages like CMA. The page then enters the freelists
> and the allocation falls back to get_page_from_freelist(), where the
> reserve checks apply.
>
> Found and drafted with AI assistance (Qoder). Reproduced on 7.3.7 with
> defrag_mode: order-0 GFP_KERNEL allocations in direct compaction captured
> 18 HIGHATOMIC pages, freed from a hardirq timer, in 300 seconds. None are
> captured with HIGHATOMIC refused.
>
> Fixes: 5e1f0f098b46 ("mm, compaction: capture a page under direct compaction")
> Cc: stable@vger.kernel.org
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
> [kas: replace "build-tested only" with Qi's reproduction]
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---
>  mm/page_alloc.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

