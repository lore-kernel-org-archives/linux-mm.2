Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34999606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NRIHXMVB
Received: by kanga.kvack.org (Postfix)
	id 3A7F56B05B4; Wed,  9 Dec 2026 10:48:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 358416B05B6; Wed,  9 Dec 2026 10:48:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 220C96B05B7; Wed,  9 Dec 2026 10:48:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E80946B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:48:46 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8EFBE1A044E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:48:46 +0000 (UTC)
X-FDA: 85524877452.30.1BE3741
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011070.outbound.protection.outlook.com [52.101.57.70])
	by imf19.hostedemail.com (Postfix) with ESMTP id B25621A0012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:48:43 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=NRIHXMVB;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf19.hostedemail.com: domain of arighi@nvidia.com designates 52.101.57.70 as permitted sender) smtp.mailfrom=arighi@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796831324;
	b=i2tmaQLMXHZDgmPp7PhG6PDi0WcSekH6A9AltYp6/BqLBRfX1HqH5fJ1UIlhStAPN99lVF
	jOlOLxdv6AfIwSJQIWvZzQPmyBJhvJ9BNK+rnADVmao2DWZ5nO+HQdM5j2oFGPbawdrXMq
	nfpG9MubHr3mVV7yRRKbNGCM4CTXlWs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796831324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rBGYnOVgvzQywEggk283FKhVsle8TxPXBIVE465wYIQ=;
	b=7gm9DcbtRyek/7yspHYzqE8Dqhibb442xNqLm6jE3jKj5PksOPLiXMJbpYtkL61JH9svOO
	SDWSOHQ8KCFBUxXy+tH6qrKw6VxfQsY2t3CmnPu9rLx2VPhXCbQ7/a/MKIZzPsjaIy/ABY
	lTqPwu5Ggz3RcXdVWpeX+RLb2EvOD+A=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=NRIHXMVB;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf19.hostedemail.com: domain of arighi@nvidia.com designates 52.101.57.70 as permitted sender) smtp.mailfrom=arighi@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iOjCKDx+tR0PTLIuni2MPAyS1bH9Uc5U5mwRzg32pxFsfwbv4awaJQr6saTqDiUixyBiJrwRe6JF/5qFkzqcTYQKrHxuiVDIcuF9ar8pFQ1P+6mn0UyoAVr/Fl5TYFI9y7T/4tRE7HwuLaDAMPnEgCT/GH7odMarSP1WH6LZktzcp8XbOsSMxovUgqX9s8eGm+iRFWQGsKa+CmJDEdusgMHancfFA1MG72xX/HQEPgimE1jjVg6cIM6d9DzqZ8S0r3k+Mg1dy64OFs8AHVcT/v464aemRVTC9fOtBVHjyOKxC94Tg6eWsl2hckZ5SHE79BU880B5vBmxWK4KelJkBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rBGYnOVgvzQywEggk283FKhVsle8TxPXBIVE465wYIQ=;
 b=DByAELLT+8LFJOOdCYxJLKB4Xlll1ym4pbCUkC5nmUUGRX8KUNrQaOhAgHq8sf2Ke/J1DmxseRnshdH52h4kU3jPZAIXWdHCgO8xMIoZ197AF7On9fnaMl4Ro66S3JlC1FyZM6pXhNCRqQQZLEWGXKqARlWhBC7uDtFR6vRLH6AUdFq3zM0RShfBK5NlJR1DR5zMwatAqOLoEMlZvjLoTMQC85s8GJRLxzPnwA7jhy68iqJwJL4Uc1im8P4XN1xNFLpkXB2+mCnXEr93j58Mk5gtz+CM3VykcVz7qVu4DzQNbWOH8buGTJ3Ky/0V4n6+ll12Z70aMP0dWb6V6/0O/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rBGYnOVgvzQywEggk283FKhVsle8TxPXBIVE465wYIQ=;
 b=NRIHXMVB8Af8+iBFZv0XBzVkCU+p1Id6zE74Pf+RF1ryRnqvJe4FrTOozUri0PIQ7jHcH7jBzb/0Yb1stc7uLNvfOm7addyear15HDyTC1pUEXNJyBu9BfrdnA9qYTYsGzavkUhOBkO/5b25PEk0aJRKXrwqifNjGN3Ur+Ccb75tpO3/5cV0iM9Ru+ufrJ9HPeuc/WGce9j9ABTzUhFhhwSpad2aLSM6kT2dMlaLymxf0vQpKOiDWRC2tWsa/4zJGYZOTp7XK4Km1FvkK7sDgZxFiGjyVr9Wt8l69hrjVNjH+nMhmoVgyTrSk6rRr5HpOqrePD+k2T25G3NZ6Lf14g==
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by SA3PR12MB214768.namprd12.prod.outlook.com (2603:10b6:806:53d::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 9 Dec
 2026 15:48:39 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 15:48:39 +0000
Date: Wed, 9 Dec 2026 16:48:26 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>, sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <axl4ShrTL0u6GhJg@gpd4>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209223202.G67ae@cchengyang.duckdns.org>
X-ClientProxiedBy: MI1P293CA0014.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:2::17) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|SA3PR12MB214768:EE_
X-MS-Office365-Filtering-Correlation-Id: b4e9b0db-e0f5-4bb6-24ff-08df560be4b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|11063799006|4143699003|6133799003|261009223027099003|261102123227099003|10067099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	YxLAEAOWySkzLTukc8unZ02VBW75qYXdPMRTdUuip+Fke8EBqw+wjaSHIk+sDgVI9+HBaducQ+lco9rYo1s5vMCQdrOItnclfz8fLbRnlZetlIJRG/5fFffngj72ZDogWxhU3RZueWtp17gl2+W6jYtfOZLdWVZTeG70B9/kDJW11CaVoPhs8VYGcxSCtVPjMT0fqsNuz5cSmAA3KL+t55eA2coPXsLg6h1BJmvb5LitLiMLwxc2dl6IsAE+dVxgIIohTpkia4WQ1q2l6m2y5a2hipydNMYutGz0w4k4XXOdHJm8mC7dlnbtQZ5+B9hv2zZuaYs1/b75P5Dwp7Tjf0b7IFA2J7rxeiV5R2gKaAcvkjxMkBUA2YLbxcTvxfypcG+qbSCS1CRxq12a4Z79NHPGt0XxdkfeEMmwmbtWtVsTwOhvDGoZc+VeAA7iTvWWNCB9xvX8ZMhRqm+TQtzPkWg1Ej+zpbYcEwp2TrdNuHXy1jTKfPqo15k6R0Y1MWJ8gDK35Wr/dNpJ550CUTTDgjAlT2I0uszSUvSFwuRR7qZ7PIazBfi0Y7nstyTOXN2VMvmMQQZcpknYWwnV3HHD6Q/qi3gv9Ju/mpceBFqS4LIUPUrKgkssKjkNDevEaEipViWZshAwY2pKcW/yfkJgEeH0BFuUERt5YP3ZRF9nO9U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(261102123227099003)(10067099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?W/2+YbyX+Iqte6NWTdVSsz1hgg5hoa3CXQ32cdSbwqNRd71v9z12QUoUD8jH?=
 =?us-ascii?Q?+AVprO2fGoE6mPwHcoDy2D9+eFmFsv6m2Cy4D+JZDG1UEAbjuFIzxNPNZLyF?=
 =?us-ascii?Q?i0oSv8MUDkjG1Bi8W6+oVB8rPsVx26moQITB1wfeUVCr/ymkcjGxUar0BBGK?=
 =?us-ascii?Q?c42fEYMMGbjz+8JvfCVrktVl/54HSXoQeuKdDqNWDgq7N8wSx6HvyyPMR0R8?=
 =?us-ascii?Q?tpHSbzAQFDMMIizE5o/4kMkkQ8RMLI9V9PzT4mVEpx9KGXAGusZBIutTFD/3?=
 =?us-ascii?Q?6esU5f7Ub52ZXHTTadaq5rewafPTnl7kEuCto+BMROit965zkmguvfsy2ucn?=
 =?us-ascii?Q?0iBExzvpijZm+CmeG8POmDtaaqz7GzRFoAMdfsuJrvTy3nPspnOFfFq1LMRy?=
 =?us-ascii?Q?bVR46Cx/HIADlQeTnsrlwse6a+hjfYcejt0yFCQObRSUE3L9zOOMfmTcF92G?=
 =?us-ascii?Q?4IJU38F1hALnrtkLHgFerb9kO20G1YOj0XzZCOjuqBDzgX6ZSgYA8hsa1AGc?=
 =?us-ascii?Q?iLNOOWNjouxBvRjpb3VSCfLEWWFsA+h5Yx4y8OvdNERG0BxL74/38Poij5PT?=
 =?us-ascii?Q?1wkkcKT1z4iaEFdoPsg0ETZ1YCfp1FZ5O4CvFYNxTi0xCKDig8XR3AOWbA17?=
 =?us-ascii?Q?jS/Vue03wn/vCQSxsTAbLTs3ZuNvIn2xmv75Djb3/4tbuEoacOkuw06o5tE3?=
 =?us-ascii?Q?1oToMJ92OXKa4eJ6l3T4jr6UM3ton+anauGZF3XydWfG6KPLo/4rs3vGUCtX?=
 =?us-ascii?Q?6QevkdpNeKW0kaEMQtIq+kIzK4YvEdoExfiKU1u22def5OgXd0Pj5Cg0Xd9K?=
 =?us-ascii?Q?X75dBXHCA8Xt7VDHTrpaZh/o8D+f/dgWFX161lJQx07s10Wkhgrsz09iyeXi?=
 =?us-ascii?Q?V5S5JECJMcqrn4VHp8aykZVuIjPoSMdXl20S/VL8vFEelXSRciXdFDmBFx8l?=
 =?us-ascii?Q?pPxpcqzk/MORrvywfs0f535aJNLxYOfX4YQGVJ5rHOb2bXRdR7V1AMWy55EN?=
 =?us-ascii?Q?s5OBEhcFLgpRT2Cf/82S2rlitixktnkY6rdqidxMgyec9kgDJ8k/aOTOOKde?=
 =?us-ascii?Q?9MgRi2zvbOteArj120v7qYxQSxj9moiiVlPu0DItaEdAxfYAC3WGvi65eRUY?=
 =?us-ascii?Q?FwYzLFd78J7iV4e1wUzJNjuEryzLaWqj99YQKZtIAOr/KQxH/MS7DmWjOX6R?=
 =?us-ascii?Q?5r4IS+JNMKtaxYKfi+FssG+v2pTyb1wpCBHXAkb7z5y6WSFq9gG1AA0l3NAv?=
 =?us-ascii?Q?r9J7H+qbOa9gKepFTUuNg28ShCqcop69Dbi7PWTj+t3T4rwZ5jPBugm+QSxv?=
 =?us-ascii?Q?uolaGCQaY3ykrtP0kI9SwisXSzZeLGmqmAbmmoJZatBaluvzTnCe4OEkQR03?=
 =?us-ascii?Q?vRNzR2oNWw+68wkE/KD+aABo9+mHS77G3F918Ea3PqFUr407zQg94yxiYMnp?=
 =?us-ascii?Q?ppYLulQq/1v9D+RuHwpSfzeshSbBrTqc+ows/HUDoZAbRPr4IdJLjX1WmHTo?=
 =?us-ascii?Q?ZWytlwIsazhY7ZoIXE/FPTmYIAJy2pPxVKY/gdEAGrsdNz8h/5/HOiVmE+k0?=
 =?us-ascii?Q?comTvPgrDwjrX36vwZkRHyHBx2V4QVQELYzDYscHhfqoa9K4tgyfqlBL26D1?=
 =?us-ascii?Q?eno6Ky47P8aoVxTKjtukW5knflKsvilkp5neBxMtnF58TtlHgvAPPR6MhWMu?=
 =?us-ascii?Q?WrC9TPnZ1KrPfABSdv4iSQvz3vSAdR3/bvqN/VkuiDxOAnL5ZCsxFxFY+jSi?=
 =?us-ascii?Q?xO+jolWDlQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4e9b0db-e0f5-4bb6-24ff-08df560be4b4
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:48:39.4179
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tBCdYTbkmd5BDMUfNa7/Acn/GBfwH07f11Fs6UNLvVdgTe/C2kCr+fgIT6GZ8LznbJUcHe8+VxO0OFqrHh8sqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB214768
X-Rspam-User:
X-Rspamd-Queue-Id: B25621A0012
X-Rspamd-Server: rspam03
X-Stat-Signature: 81btibu86hfsrmxppgseoporr3xfgftc
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796831323-826045
X-HE-Meta: U2FsdGVkX1+zSFQzz7DzRrZMgMrkr/o35JyuWdKPVm5sVm+3y+qItohYRSMHjz0wml55vZqXtqydkVMUiB8ofUsUcMKuFMPcZOX6wJLzUrfjwXgV0x8l6SbLNe5PEZ1y3LlCFuFwQIbq0WBq8dYz+M65GbjKyrGE9Qmn244cYoLMVtG0aw6IYuMjrB/etFdPc1yeKrghxq0McWQE/9JwDgAXn/zFqn7MwUmb/5og741lZYzUzaRDsWSJ+iu/SVLmxSXOG/hD2Se/WI+nayBxvI9UgFwpEmPE2GaRy1qrBrhJ3qizGoSSZMspsafu9+tAgtK6p9mBxPvUH1nUfelb+A5eO5xuY8wOvLg0s8H2uv4kj9QLhEZ7SmcgL6hdQ+/9v9nU+RKUA23P9auJ80HU2rNst0wW0izjpxUqoG0IcK/X5Uuka4uCiK0O4NUsieqtVvuqD4ifTG7zJzINcIq9JdboK7EsrTW5lu5y+QWsRWizllsXue/dVA62XUMG28/dN/7aqJXPwVddK9U18UNtX88PBu4XEV5qg7lTLsUV9cQN2aRhTlvb6LNWt0P2+tu/ljhLZMgf6Od+9roOjm9naWKPkQNJovb3Ph4lpbNjXPMQsWa3sjsLC4b8GFkBUDtx8+Wws6Qkwo1/m0chYeT3VnTwetpACPkhCuh2AyOg2WosuPH0tQvrojHb5lZC6ehxYQ0bRF+sneQ79WLDWR5k5BYzvFKUWqU07RzTuhPsGKN8YuPLFyU1gGc2zusbSwMGAb8Bx3UKq2XXAtF6VU2HQ3YSsv8wLAhDnWtEiRIR4f0f6EVsvn+kfjDtoUd+Nd6OWYM3AwXk+NBteFxFL5ehgNeAZvG4TTgy2RlgYNIwygy+I8yrg0GDzM1a4Vi2Bb7J2to3yHh5VMrK7N0I9QytNh5HqysyLEWmreq/SbYzobPDYMOTFCoaZCE0lPLqYQxRLqYILpVikHO9Y5XSu+s
 Wl9UX+B9
 lWk3SfcVaoA1IR6Ysj9SWvjDCigEKyTteBMQU6tkRHVqdJAkvwZhOZhf5oqP2SmkmH25iAsT59nPO4rjCylRjtIkB2p85dEedJd0fn8ooXk1ll2K+o9uK3bZFk8ChHpl4fyGboHSdi5jD3iXzAyPyH3+2dxvUfP1rBN3Rkft+1Xvt8zrRdva/xyZVpFl0zMIUNLaKO+Fdm1m1PW7z3ZYXGIVOBr9teacC1i4vgQJMTaP/nNiL0kCim8Sv30MFWE/SFmtsW1gI1p4P6yxqWLO9Myd8IH9/g5phf87/6eXfP7ibntWndp/pgxVPQRMAgvhLU7ZTpG0SboP7gdkEyANrGEJP+Eng1LBeqIg7x2MOqCzgZbYCbH1bjz40tnd/roFLIUg9jP6qVNIkBHbl7s6tdrTYayUG8URkRF2w7lAsXGWIQPG6sUQlHdrwTso8jKN/wnBof6cMi3WtdtzxwmhCtreY+XROEXvC4X8i6iGBEr4N77ifqqNUwpF/XXd7dAwJN13RbLZ/ci8hK/B0J/oVOa4AgpkOgwy5Ck/NG0rXe2iEvz2fkpRBVgZEQGS/XaXQTZTdrsoESJ31/Nc13SSvPJt2P8YmBJVv4Eh8C5J5BPYmTLYY1XcX3Vd5oBny9tjv3HyUrQYEb9kAQ5JZHsNBp2O0WiPLTsvHX3X3g+bhII9s4O2F8/NUSaD1Oy9uFch7QIcLmAQ7GeKuFSCmgwrRU8A4q+P9wGmTqExj5oLzL534J7r3BE7zvzu/gpGqbGks3vXJqY4CJJL8MtsBnAbg1Q8P43zJ4wJiPcGevfXFTk9+rHuZn2bZJtCSzpRNAI8LHdwuCgQ9mjEx86Zgzahr6ynXOu3SldAHbd+qcTcpskVRwF1Kpzwy/0Ye9g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cheng-Yang,

On Wed, Dec 09, 2026 at 10:58:02PM +0800, Cheng-Yang Chou wrote:
> Hi Mike,
> 
> On Wed, Dec 09, 2026 at 11:52:37AM +0200, Mike Rapoport wrote:
> > Hi Cheng-Yang,
> > 
> > On Sun, Dec 06, 2026 at 01:36:15PM +0800, Cheng-Yang Chou wrote:
> > > On Tue, Dec 01, 2026 at 05:18:02PM +0800, Cheng-Yang Chou wrote:
> > > > With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> > > > emulated node on its physical node, while cpu_to_node() returns only
> > > > one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
> > > > eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
> > > > for every CPU.
> > > > 
> > > > No real topology puts a CPU in more than one node, and code that walks
> > > > N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> > > > For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> > > > other nodes can never have an idle CPU even though N_CPU says they
> > > > have CPUs.
> > > > 
> > > > Set a CPU only in the cpumask of its own node, the same as without
> > > > emulation. The other emulated nodes on the same physical node become
> > > > memory-only nodes. Also drop the code this leaves unused.
> > 
> > This is a significant change to the behaviour of numa emulation.
> > I don't see an actual problem with it and I like the diffstat, but it
> > should be called out more explicitly in the changelog.
> 
> Will do in v3.
> 
> >  
> > > > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > > > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > > > memory over all eight nodes.
> > > > 
> > > > Suggested-by: Tejun Heo <tj@kernel.org>
> > > > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> > > 
> > > Hi Andrea and Mike, any thoughs on this patch?
> > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > 
> > fake-numa is a debug feature. Could be that the real problem is actually
> > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> >
> 
> I found this patch [0], which explains it right at the beginning:
> 
>   "Obvious question is why? Short answer - it can bring a significant
>   performance uplift on Raspberry Pi 5."
> 
> So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> which the firmware passes as well.
> 
> [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/

Honestly, I'd drop this patch. The fake-node CPU masks expose the CPUs
local to each node's backing memory. With 1/2, node 1's CPU mask would
be empty on the Pi, so numactl --cpunodebind=1 would fail with EINVAL.

Let's also keep in mind that per-node idle masks are opt-in. If the
extra scan matters for a scheduler on the Pi, I'd handle it in its BPF
policy or userspace loader. Leaving SCX_OPS_BUILTIN_IDLE_PER_NODE unset
uses the global idle mask, which already gave 135 ns per selection on
the unpatched Pi.

Thanks,
-Andrea

