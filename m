Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 222E2606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 15:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Isvqo3oh
Received: by kanga.kvack.org (Postfix)
	id 3D8116B05B8; Wed,  9 Dec 2026 10:35:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3AF7E6B05B9; Wed,  9 Dec 2026 10:35:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 277EE6B05BF; Wed,  9 Dec 2026 10:35:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DDF5F6B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:35:56 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 24DB2A0447
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:35:55 +0000 (UTC)
X-FDA: 85524845070.16.277492F
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012015.outbound.protection.outlook.com [52.101.53.15])
	by imf30.hostedemail.com (Postfix) with ESMTP id 19ACA80002
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:35:51 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Isvqo3oh;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf30.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.15 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796830552;
	b=5ySPVmdCyMEPxYPFUYACTtLMbA+qumXtFmZXucUlX3GmKB17wi6uloOGRgA++6y5pqpSC5
	ZoyxJKU9gYIfKjIP5IQOM9P5MstsenNXFA4QIj8uu3vzGvjllU5Z1upk+rblXeQL0DlO1Y
	yjM0zG0ykl6CHBFPy5gROBRuiCPoaOI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796830552;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NXQxXcwKYldf5C7IXjf4a0ZCuRNwe0Mi1MRtUCHKXUs=;
	b=mC0tLPFv6nPBjdaVI1XFpg/KwEK57jWm+ptr6w7UdNx6hNp8mJSf9i4bjDbDvXnAuOoyuj
	FoiEtvLY0366QuZd2y2SvbgYYrrOL9/ZsBeAsP3IXIQaH7Ge5L1+qORKemqw0fOjFD1pfH
	7bKE7YfbBSkXHrn7eCfQjRb8SVy0Gkk=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Isvqo3oh;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf30.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.15 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aODAHN7OTmgPW/ETgm/ZwE/pv8DjlgpScH6ODNDuM861Aq7WPCRYL5RwNEtxfT5PDZLY8lmk3303CAMC09wedrAVh6+aqJCrDr3nw5UmElcdS9QB2ukxudZnycpX5UNyxPushTDznlpLFNjOmhoF6HGBN9Gf6uMa2v5urilZ8jexRpzxyzqZLvFcHGFXY1r6vMhj1y1kpmdROtelADDclA8HPJDwhZ94C+lhUiAg0of7Y9/ttqwQ1uWRS+zt3oD7PkUeTw7QAjX1PFpnYLYnd8HiqNGoUxa05vMQxxYb7OkK74eL8+kqxwkjdNWooawQNLQJiPEI3fvIif+i14xB9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NXQxXcwKYldf5C7IXjf4a0ZCuRNwe0Mi1MRtUCHKXUs=;
 b=JgXSRQNgcoZQuJNtWqwbjonL3NNWlgMZZDV0UAh4vhgo6g5x0Ka1TodBeLe1+mfa/OPWqGhXL0F96EtlaC+TZLKabc+ItRujRNwop5xUp5Pr12jO9ecCUPkhjcy1IBoDAlfX3qrcj/pRuneNl81YWxOCtuLla+WlNdPQwH3E5cd8cgbLO2PV6ek7M7eLghDi8jIXM+kLmIGKHGAppsip9aIzr14pnc7so/8y/1wzEvMPwsRlchkEkXAIk7neF4EZ3YjMyvDzWiqVMOXxQyV18QN7MAI7Bh1bjjWyWghzvZXZOJbjl6ARJtHHUQEDEyuBZNXa8ZrpawdrvBV5ueo0Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NXQxXcwKYldf5C7IXjf4a0ZCuRNwe0Mi1MRtUCHKXUs=;
 b=Isvqo3ohx3J1Kl0nsyJyAq+AsT2IVSd6YMr2aTzvwPKmXvF6J47K+L8ElSshKI5ItHhmoMZV5XXYQXQqUMe+4RUcxt92o440/3VtFK71Wu/Ax5cfrAqzGa5ZKoW0aKeR496Rn277W01mf7DsDVjuzOrch41octMiNDq+aCf47Mls03uynOuTVDkJ7LROgig4JW8LQdgoxbM7mOSnZ3C5s8+O92ADmYpozArzRD+TT4IIBqVEiTPQGlD804UYArrqnstg02bd4Xu6Byw3WAHHLoBjw1oqJEfIfmXHYt+yfPJtsZLGWuBNTAvYhKml0Ime6ARMGPfY///cuTCB9WGNKA==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 IA4PR12MB9834.namprd12.prod.outlook.com (2603:10b6:208:5d3::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:35:45 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 15:35:45 +0000
From: Zi Yan <ziy@nvidia.com>
To: YinFengwei <fengwei_yin@linux.alibaba.com>
Cc: daejun7.park@samsung.com, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Matthew Wilcox <willy@infradead.org>,
 Kiryl Shutsemau <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Harry Yoo <harry@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
Date: Wed, 09 Dec 2026 10:35:41 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <EAAC4E07-1C9E-408E-891E-00002B85A290@nvidia.com>
In-Reply-To: <axkFPXFc1YYA_nbR@U-V2QX163P-2032.local>
References: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
 <DNF1PAIBRXU5.3EZ9EUFDLVFMO@nvidia.com>
 <axkFPXFc1YYA_nbR@U-V2QX163P-2032.local>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0856.namprd03.prod.outlook.com
 (2603:10b6:408:13d::21) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|IA4PR12MB9834:EE_
X-MS-Office365-Filtering-Correlation-Id: f3170821-906f-49bf-b640-08df560a1769
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|261028144727099003|56012099006|261026121527099003|261021121427099003|261026140227099003|261021123027099003|261102123227099003|10067099003|261022105027099003|261009223027099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	KbNuNWJugKVAUdZA9wuc5yfrc8AQbVrSFOj6+fpDMsXsSpdnoHJOhYd1yCRoHNt6J9sJGlSd6xGdFlYgzZBFMfMogj82jTEMt/OSL+dN6ZIFlt/ump5E0PArZgYTIvawB92uQEcPeZbxgfW+gM9PIB6okdOWIcA8F4SC+75o2B24kQl1JXnT1q4qaAG3lvPvo6/BlBef4FjaC0gzBRSuaLQynxkkjFMlUPXCXHTdCf1Ne35bxKdSTgFg0srzTDKnRTbHqRdy3iFV90tqJWBY7HwWVgdgPPsxKLXQV23XZ91mY88JzrVaNgbaG7R5j6MSKGaka3qYDaqvXCv3remNtCasQvHEZd7fGhHVyY8dNc5WgNAwthwBhl/cjvHLPGBxTU9e2sswnYQf3DvE8zro0vV/iYcb8XlVdIbrPqqyRvGWpHcbUFzadFKH1pAbL5z5v0L4/NZ9oOreJbUIiEdpA7+qhhW2u1U6YnRxRpdb1b00Qb2Lxvs8Ec2Is0pVt92cbWesg8cBSq4IeBBRIK0Vvz6QfjOp92Ucclq/q/4Afxu455h2hHtMA9zGyrk4YNqMkzXQnrG8qLl4CATOy+p7mF30I1Yz8mhdYiehqJG+63n97EvZnKXWN9V/Gg63xP56SDTDmnprl9U7XkAJuQoKPO29l2D4DbRpNB3iiLHKzJU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(261028144727099003)(56012099006)(261026121527099003)(261021121427099003)(261026140227099003)(261021123027099003)(261102123227099003)(10067099003)(261022105027099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EkHmD3LMb+oBqUhUFrWLbaAACcNjIzJ/xfAudPBI2l3+Y6aoZnfnQChwPtza?=
 =?us-ascii?Q?FQiiF774i7WTl1Y/mPGckxIzshUFFcOdOxS0QQ3qB+pl4y/MBWP02GorVX8q?=
 =?us-ascii?Q?mzMmsNOSbqYoiKNp1a06FrdJ2AOBh/aMYJU3Z7HBtMgWW3baEv5z4Dv2CG7a?=
 =?us-ascii?Q?NPjy/j8by4G+sYe7ZGvnMrgw0utmIobEFfIVkRBwFBPnG0oLQV5gnAEeKv76?=
 =?us-ascii?Q?NELIFfr71xZ6k5jX6Ay4Bd+TB7EZJa1baxRb7QmMBerHwgwW9K674LjZdxxf?=
 =?us-ascii?Q?rVpSMvIIW4cL0pfzDVRlYmquh3IV0lK0NqMM24cnyESU2Xgsbn4LME7y/ina?=
 =?us-ascii?Q?703PHPUiVmbHpdSCVckDSzkLt09PE2k9LffBJA6LqEz2lW0sdFtKQdjvUMZF?=
 =?us-ascii?Q?ACTG62hQVF11l+J5buQ9xHAR61v9KyGvRsIURNvdVwKX33ckOmg0Mh4FFIsE?=
 =?us-ascii?Q?1wE3wj+e0wZhCCdWMUaSZz0/Liof7TxezcG5DSH2uJNZYrKexGaJxSAIQ0Ff?=
 =?us-ascii?Q?8qd6KtGf0TshllRrN/dIZ6UMBgJRjRnKxZNcXH/yNElx6x6ZcTZdXh9FohN+?=
 =?us-ascii?Q?AAK2KrPCpjl4g3YJhjXaLw77O+djNVMrvyqAiOHQsirKDO4U7KHs1o4v7IH+?=
 =?us-ascii?Q?DiY9LLj3R37cjnzwbkTHkkHGqpYuQt9efBiRiQ4lLZijvM14/3iwrgnW/fkK?=
 =?us-ascii?Q?sSBRkSyHHJf1Z51eUulletSeQJ8pzbL4jeAE6GUtnuwtxSm0QyeCX7TlqRGM?=
 =?us-ascii?Q?B+NBHQAGbYoGrHeVZhB/qCZ1cRHtUmgMDAuZWmd9gZcacgRW2iLCfCxr52UO?=
 =?us-ascii?Q?PfOR/KtYPvRBJVx4h+0sCV1NwNRyQOSCXpq+aACEq8XCyanK2Z5XcHh9GDLU?=
 =?us-ascii?Q?PtFJLvt4o5kCS8S3DayCVib+eA73N4Gd/FQ/Yr719kdWcIR69XoD/oEBb++n?=
 =?us-ascii?Q?r9A4NShoArBS3NhzyVgfIDWciPtgPKUNIesjqAnpZGIQBHyE5CWc2N7XxS1Z?=
 =?us-ascii?Q?UT1/pZGZ7VcyVMQlkRLlIxT54OHUX5g6zzGTaBXM8ddTKh4VD2ZQ2t6FoL8k?=
 =?us-ascii?Q?3kBPnodqWDXlsJHrnXvJ+MYUmw+JHfSJjlJVB8i766KZqWWjSYW6+YqxdRyU?=
 =?us-ascii?Q?W7BzkaASIsWFBbQ0un9Z3yKtCovk298W6R7LtRS3mJqL1aLJpSTL/JDwepTS?=
 =?us-ascii?Q?ttAyhmfsUQg+pOXzbCkab/bvGg1MhHlyPqLy2UzPxCWCbYq1rk131kFVabbQ?=
 =?us-ascii?Q?n1VMi6ubH36xQXb1NlSh/5P8WAyKNnYeVJJhMaBq4c3zQ0S/MVVY014fvRgQ?=
 =?us-ascii?Q?GShcuMpi1vbWOeAOfUgWcf4cbHUx8K5bU+Cj7R+fOxEWmccQQ6Dc68E6X7ik?=
 =?us-ascii?Q?7CyX+mm7VZIoe+qxGlg5hVYBAfYEyJGM0yjtt/M2i98+nJ2j0tRJu8qIeSy8?=
 =?us-ascii?Q?xFjZHjY+tgdExSXmnw7aWQb15AJjOpAIlV1yPJ7KnBeYQ/vD26JfRRWEyuf3?=
 =?us-ascii?Q?6HNAUz/dgnuUryaXo2tsAgaXsfOgqITRRM/Ran/26xDr+dSe5NnC6Rdvldp9?=
 =?us-ascii?Q?IAFR/sKvrQfavn+ToK6EezHiXW5sXzkPRB5cf1jqs0eID2roxb1nmX8iJNlc?=
 =?us-ascii?Q?SPXp+u9OaXIM3YJX9b40PzFwZQoyDqrImlbC2IvYEcxMPHE3qPQ2xFwOGTGQ?=
 =?us-ascii?Q?ctrrq09FYpvRou1J+/+nFJMc7Wk+d6lohoiqoVG5UmN7LZND?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3170821-906f-49bf-b640-08df560a1769
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:35:45.4327
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 24VOniNeOufB6n9TsHKieZpE83WXrVYR+V0a179Qq+c1u1t/DIKcZ2M4n94dzScE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9834
X-Stat-Signature: c8pzuhd334z69j1hx7k36d7x4ppb1d7w
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 19ACA80002
X-HE-Tag: 1796830551-252667
X-HE-Meta: U2FsdGVkX18yXXKUVaijT1c//JyefgW+26QJ7cwzmdhk90QEblIc7Go1epnN9R8Gh9NEUBWXVNSrIWY9qJxEcihbqCl1QZmu4StTwIOjnHfnDgNjJ1Lh/JYk9gpIRudrE+9HWztB1hth7RdZU8V566zyVBd2G0fVZCt1J0aFkhW4QRNRIfNVTLNB1uG/OwQFV3uS2zcI2P8FV9VTAwIuiCIcoST1L5QTxLpYkp+q5HZ73LhZgktesi0dELh97r2mahNiNR0LOt9TkQRpHoY9L+piJMRtAYi+K2BZd013cduJPFpiyTnZKe/RStN8myv4qwUlBlGjYAWlcGuusFYdFxmVY1BANrMHB11pjX7nM6k24+KYhiAwWs5xcnWn97QY5SBp8vRSaXAB356zpzTqwdgpRwnXAlD+wwaMQxd8x/piLceaZN7ayXgdWhyJlf9w+Ptgs274y5GUC9vkUpqApLzAmxDKZ7TuSFb7jIUV3U7J+JtlUGcwVRd1n26E8Gd4yi7L0STwcOALhHpt23Nsivt1KNMYcdsHzGnT4RorhHL42wM0E8F76LwFK0cKm0y4r4iADbcxqhbM/IS9Jc6cm3VmcNsVDDwzTc9oNVQLw2zbqktSB+b5El9rMS3EBZi8Z6AHIq+DroyR8Ad8F2wzu5O6YxUfnEl8/XV3VGJQGcBPR8vPxq+BB3BgvO4lxbHbgaNxL3gFJxT1KtyH47NpjMMlCTmtpccxuLOhA2/Y8QbN55CivnLDTVmz72OrKu+L7ik57ViPWNtJ/ovW61eRfgXS4kwF1rf4QIVdJHVJQis9dauCQsNmE7WOTjthXis+aWAI9YGmioG/DbNCQx0Z1NNyHE5tPEBb2TnXFVE6vcpKdhIoP4GdC9/2M3XgL37zC7dHVQnma4x/SzztRhu1il7xn4qBZzMnzvQVh7Cn2evLNaG9955NqkUxbhi09gYZEYeCe92YxyfXD1nk2Rr
 1ijVCTKn
 AM3e5V4vEvzaxF3Tmll7WHNoMQ+8GOp/KuOwh5f7QY0dUTYF/FS241q/FbkBHnlqxByKXjP9Q6J1vmoreX+Zvqt8osfC1oJWKkKvjaReGLeuRLre4k0Cv9aU+bp74gRoatwfQdABooJ2CwY8yyG3Fw/gA9PdR0TuBUsrXhRldqNGO3JZS7XuitqRVcKUfQrUFtnhwlTaPI1TQe7A/Q6GPmMRlrKEXNUwlO4qAHmds3gPRfPZkK3+lBonKIOCHKX5Da2UywHq/K4Lx04HlI2qRLfsqXp0s04cJWxtrwCGCXOpHLqzH88GDWjoVLPlDTZ668Xj6aMAZVhgcTYkaf2psSkQR5CJx/gN8ZrgQ5aspiPEMWKF1QoXb5/c3jbor0L8IRHoYL7/cO0vcJLBtVfFu7nRht59vnM3hCnV3NLDs1irnaGydmxWcSzYduhix15xqDFOhKLuWqgXxnEoIs45cpogOWgOTaiyPWUOQERHH5eFq/7YUuOfoaZKtE7VZvzSqzLSchrjxI6GYnvBaDQ8oe75JUd0ITDfFvjWOU7H7jKdnaIoSNv/p6SutN6pRx5L7o00GswkVl9K0ArZCrI88NpQpo8QoTRTTHxeF6o64h7RG0JUi7tKTeZFF88ATPttJfW+1ZBB5mlrCubisOcJFyKgr+OPYFkpWTAKGaf/F+8zN7XZNSE2bC0QTBQtiyI6wgcDm4Ig5bN+pgDG7pKCOeknzJPg5yDF8SyaKa0hY99Bn/CPDWHOUH5I0T4KWQn84oWch7d2LtNPGNYim3IZ08/OiHA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9 Dec 2026, at 2:37, YinFengwei wrote:

> On Mon, Dec 07, 2026 at 10:53:16PM -0500, Zi Yan wrote:
>> On Mon Dec 7, 2026 at 8:11 PM EST, Daejun Park via B4 Relay wrote:
>>> From: Daejun Park <daejun7.park@samsung.com>
>>>
>>> page_cgroup_ino() can see a free page as a folio and then load its
>>> memcg_data after prep_compound_page() made it a first tail page. Ther=
e
>>> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
>>> objcg pointer. Reading /proc/kpagecgroup as root then oopses.
>>> print_page_owner_memcg() can oops the same way.
>>>
>>> A PageTail() recheck after the load misses a folio that is freed
>>> again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
>>> instead, so the reader gets no memcg. Make _nr_pages an unsigned long=

>>> to keep the bit in bit 0 of memcg_data on 64-bit big endian.
>>> page_owner tests the same bit to print "Slab cache page", so also
>>> check PageSlab() there.
>>
>> Alternatively, can we limit the changes at reader side? I am not sure =
we
>> want to make setting _nr_pages complicated because of reference-less a=
nd
>> lockless readers.
>>
>> I asked LLMs to come up with a reader-only fix. Since the overlaid
>> _nr_pages is always a power of two and no larger than
>> MAX_FOLIO_NR_PAGES:
>>
>> 1. 1 << order on 64-bit little endian and 32-bit,
>> 2. (1 << order) << 32 on 64-bit big endian (the other half is 0, since=

>>    memcg_data is 0 when a page enters the allocator).
>>
>> the reader rejects memcg_data if it matches either value above. A fals=
e
>> positive is only possible on 64-bit big endian, for an objcg sitting
>> exactly at such a power of two, and then the folio just reads as
>> uncharged.
>>
>> The patch is below (the comments need a cleanup). A test on arm64
>> similar to Daejun's has shown that oops is eliminated after the patch =
is
>> applied. Two udelay(200)s are used in two separate runs, one in
>> page_cgroup_ino() between page_folio() and the memcg_data load, the
>> other in __split_folio_to_order() right after clear_compound_head() of=

>> head + 1.
>>
>>
>> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
>> index 80a24aad35de1..a85952c977824 100644
>> --- a/include/linux/memcontrol.h
>> +++ b/include/linux/memcontrol.h
>> @@ -15,6 +15,7 @@
>>  #include <linux/hardirq.h>
>>  #include <linux/jump_label.h>
>>  #include <linux/kernel.h>
>> +#include <linux/log2.h>
>>  #include <linux/page_counter.h>
>>  #include <linux/vmpressure.h>
>>  #include <linux/eventfd.h>
>> @@ -24,6 +25,7 @@
>>  #include <linux/page-flags.h>
>>  #include <linux/shrinker.h>
>>  #include <linux/irq_work_types.h>
>> +#include <asm/byteorder.h>
>>
>>  struct mem_cgroup;
>>  struct obj_cgroup;
>> @@ -508,6 +510,50 @@ static inline struct mem_cgroup *folio_memcg_chec=
k(const struct folio *folio)
>>  	return obj_cgroup_memcg(objcg);
>>  }
>>
>> +/* Where folio->_nr_pages sits in the memcg_data word it overlays */
>> +#if defined(CONFIG_64BIT) && defined(__BIG_ENDIAN)
>> +#define MEMCG_DATA_NR_PAGES_SHIFT	32
>> +#else
>> +#define MEMCG_DATA_NR_PAGES_SHIFT	0
>> +#endif
>> +
>> +/**
>> + * memcg_data_lockless_objcg - decode memcg_data loaded without a ref=
erence
>> + * @memcg_data: page->memcg_data, loaded with READ_ONCE()
>> + *
>> + * A PFN walker that holds no folio reference can take the first tail=
 page
>> + * of a large folio for a folio, and that page's memcg_data overlays
>> + * folio->_nr_pages. Rechecking PageTail() or similar after the load =
does
>> + * not help: the page can become a tail and stop being one again befo=
re the
>> + * recheck, and a split makes it stop being a tail without any free.
>> + *
>> + * Decide from the loaded value instead. Read through memcg_data, _nr=
_pages
>> + * is a power of two no larger than MAX_FOLIO_NR_PAGES, shifted into =
the
>> + * upper half on 64-bit big endian. A real memcg_data is 0, has
>> + * MEMCG_DATA_OBJEXTS set, or holds an object cgroup pointer, which i=
s a
>> + * kernel address and so lies above that range on 32-bit and 64-bit l=
ittle
>> + * endian. Should a pointer ever fall into it, the folio is only repo=
rted
>> + * as uncharged. This needs nothing from the paths that allocate, fre=
e or
>> + * split folios.
>> + *
>> + * The caller must hold the RCU read lock until it is done with the r=
esult.
>> + *
>> + * Return: the object cgroup @memcg_data points to, or NULL.
>> + */
>> +static inline struct obj_cgroup *
>> +memcg_data_lockless_objcg(unsigned long memcg_data)
>> +{
>> +	if (memcg_data & MEMCG_DATA_OBJEXTS)
>> +		return NULL;
>> +
>> +	/* The overlaid folio->_nr_pages of a first tail page */
>> +	if (is_power_of_2(memcg_data) &&
>> +	    memcg_data <=3D MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)=

>> +		return NULL;
> I wonder whether we can use memcg_data < PAGE_OFFSET here without carin=
g
> ENDIAN and 64/32 bit?

Are you assuming all kernel memory pointers are at or above PAGE_OFFSET?
BTW, I happen to find that on s390 PAGE_OFFSET can be 0. That alone
makes the check useless. I guess PAGE_OFFSET does not work all the time.


Best Regards,
Yan, Zi

