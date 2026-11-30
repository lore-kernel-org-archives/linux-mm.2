Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D42BF606A33D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HpUb5yCP
Received: by kanga.kvack.org (Postfix)
	id BDDE86B05B0; Mon, 30 Nov 2026 11:31:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB4AB6B05B5; Mon, 30 Nov 2026 11:31:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA3D66B05B6; Mon, 30 Nov 2026 11:31:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7DB706B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:31:32 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 03E6E120B69
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:31:31 +0000 (UTC)
X-FDA: 85492326024.10.7AC9C7D
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011048.outbound.protection.outlook.com [40.93.194.48])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8FE93C001A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:31:28 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=HpUb5yCP;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf10.hostedemail.com: domain of ziy@nvidia.com designates 40.93.194.48 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796056288;
	b=C5WbCnJ1M+mSm1MfimDh+al9fdiLgHRFQnuP1GNbP9k/No7dMGc+C1Qi6kIgKGLPCLR73o
	ZNod2KnxajXIAIKqJ1Q4MFQSK7w8BAWGqoFNmp501AEl+25sx2qTEPar+3+sK8rgzMMFpz
	oGWUE2+JNk/O8Y30xf7njJuo3EdwLzk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796056288;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=huqhmgTSIIqWMKfmckUijXhkFFo1lIFEC28a6W5JRfk=;
	b=LKrN5nBwDJ0NxqitSLcMr4mw1CN7d//EFaek4d74DuBxVMk7hPGY/uEjP6qlzNh218PcZl
	T/S2S+2gVVSPHFDE0WwnrMrD0SD0IaEOiIHwkUuBVkDlSYpfi1a16UoPjgQln+C0pZKkxt
	9ftBi878r6xd9w723unAzQWNnRrPPls=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=HpUb5yCP;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf10.hostedemail.com: domain of ziy@nvidia.com designates 40.93.194.48 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pbT7p5D1+y3TATOn6IerDl/1kx2+DgXWu8V/jSxRKA7dV+ej1teYBotiz/WYCuTdB8h2wWljgha9NEx2wmOyrzsGOetvWCbv+yniaPtZsKtWFW1rVsVohACQGAID6Cc8zaG250njO3jiYBnIHtUDqt9pjmU4AII3pQJaOmgLhkhoySIw/8MM8g+N6kNFg9SNm7VNGQ5gGTbGus8sDZczqz2/ulL7M6+C1vy0wpK4XjQQ1YJYgDYXIBhO2GzMW907KIasIS/PPRpj++jb/8GbUX15TxQt57VgsUZXHbW2Wyud96nd9QKS2DWWCnzBGCvKPe7AowVe3oGTPTYH2aCJnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=huqhmgTSIIqWMKfmckUijXhkFFo1lIFEC28a6W5JRfk=;
 b=J+FfVRUord9IwI4RrLuKZsRif50iBMEyIFVARwcefX7OpQ7j91saTA4vQy6jD9/x6J9wAQW0X5jAR5xZFaC3duhxEXE52IccKsvOGRnVdVbDBdYGCcWWxaGC1KEk2rAJcaGdwurFWR6okNgXx6oHixCq1wC9VXpUKZ6g79oVV/o6s8g3haS91cOAycvGC6bjV8EWEqjwOdWl/50zkq5IeN2RyQ7xLJRquVKAGYQmWnmu7SoQ0l5Llgfif+dfGAQPaYOOr7vOf+HnGqcmDHDAjL3ZNz050IPHad+yaXUytYJS+Whg7ka/p1ghu/vce7HWhF2zo1miacpN/IXC4bii3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=huqhmgTSIIqWMKfmckUijXhkFFo1lIFEC28a6W5JRfk=;
 b=HpUb5yCPrR08QANgJjI864wdC4rHYRvh5c6jqX5upW3oXHxgG73+OO1+45WP/DB72pNR75oiKEz2CTwDRECXGapCjFgcrmmP65fL+B9Tsq7U3MRHxrRDWmUDU2BzwQrjLodhDea4BA6yvQQpTPKByLdMS4HJrwEChyYIXCz2jClShJz06HrN92CE12hdz9Wl0266Yag7c3uhqCqFr1WHU5peo5GoDA18pQlb6K1LO2DT5NPd8ExvTQY4leBFK2vcGRyOfHE613U3iMKnCCLBEab80AHMuV7mQdprGQ2hAuTW4rchxrZcUbSMEnji6p3hngikDyxg7wLlNab4oODFxQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DSSPR12MB999214.namprd12.prod.outlook.com (2603:10b6:8:378::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:31:17 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:31:17 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Yang Shi <shy828301@gmail.com>, "Zach O'Keefe" <zokeefe@google.com>,
 Song Liu <song@kernel.org>, David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson <alex@shazbot.org>,
 Suren Baghdasaryan <surenb@google.com>, Dave Jiang <dave.jiang@intel.com>,
 Matthew Wilcox <willy@infradead.org>, Miaohe Lin <linmiaohe@huawei.com>,
 David Rientjes <rientjes@google.com>, Shakeel Butt <shakeel.butt@linux.dev>,
 Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>,
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
Date: Mon, 30 Nov 2026 11:31:13 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <94985707-4935-41DB-9E99-3C2728849513@nvidia.com>
In-Reply-To: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0912.namprd03.prod.outlook.com
 (2603:10b6:408:107::17) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DSSPR12MB999214:EE_
X-MS-Office365-Filtering-Correlation-Id: a997a189-400f-4f02-7480-08df4eff5b8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	4RiYixv6CkvBP/XQjRJrG8R9BWB8rzOz4MQcxVs8rvf8B+oRy8iXOzQ3Y2EuwDVrmJj42ebQ+WFvWBiByjuBN1X4grj1aAZvDMxKYqXjvq0pxVCLk+G9/qL8xe1PBho7VL72670sVsPCigNaZhTToX1x+xsKT34K3qFli1s3hbYQQu7nl6QGH1oYpqaZb3Y29oF8tM53RlAdNT4KAlj8kdnsBzpKvYKkSSrzxNnd7DBx+rkxzbJrm7zj9PqGNtI4Uk8ZUOKTuBaQlk0umFDZ9kdXQHmciJQZex5d9tigOr56qgxnTUWxtIJ3US/+IeDUKBXtFWDGS8dEZeNix56y2KTanehUaQaQTaptVsBIUIaPH6TmX88xoJ7uAKy5kASIvU7155839S5Ed7Whzn2CmHmiFrteeE7yG5sOtIFi137nqeS7AJKOBR4okreQnU7x1r0Tk4+6hIV+xcZIgY8mHJ3tAw+Y612dR7xIRykjwaNCppOg4vgITRXwdf4vX+OSrZF93zNzEAca0/3qkB3biL6gTE6+MBgPEVlhOvoM+XzM5lqASyVR2rJGX8Fs61QO8gexNMZX3K6ELaP7U1lC84azqMPAg/qnjJubL4ogxYHG1Y3J6DEPK4Vz8mxCeVnNhP2fJNTtMPKjxbHT77/Y1mA65/12J7mv5kRD2ndaA0Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?O6ipvYvzrE7C3ohi7C5B3fYTcgvrYoVIlR1XTP94Utbn5kA/T7dNZuLn4msZ?=
 =?us-ascii?Q?kyMxksCfINDA6AqSR3GfMKEmpCJVWI7fGHxqXln+cK8UTD4M8sRyZTslZuPx?=
 =?us-ascii?Q?m1WDYhenAbUVLgdB3LYp+uu/2hY0sixwpYrm4jFM2OVl7SBekBwTagiqy+l7?=
 =?us-ascii?Q?lW4LUlSodAInBSKxRfpSK8YDEvyZXZ0JZ15Se0WImKGa0ZxHx2RXBAwET9fL?=
 =?us-ascii?Q?bIOZrbI97uE07II7lupjbWF+M7znwBEsuqS5pRm4lUoWDIUIJRk0ofU6ztaH?=
 =?us-ascii?Q?fmbeaeDq8vBCIjmCZHunbypw3BqV/0bhU/FrwaF3o1n4FTVUv7iTijGvpkf2?=
 =?us-ascii?Q?dxp0iAkX1dSFHFhm5irKODBr8m8ZFl3epT768Lwx3ZYi48n6TEHqK0+c1dnu?=
 =?us-ascii?Q?d+uZR41W1qEpSdU1Cd5ToTfg589pnUcP8qYpgifKl4PL0IlrxjU9wJL1G1r9?=
 =?us-ascii?Q?wrzRFYOoqtMNIJULeShyiULCou5g1m9HzANFVbkR79b641JRLx9o28r3Drgy?=
 =?us-ascii?Q?oBSdVDFPy2ZyowDZ5Z/f41I4OVeR24KwGwbGXQSzIOGM49EajBr0X42RXBUA?=
 =?us-ascii?Q?7w2lPRbJmD8YFm1bWfIp+a3GAp9XGzJ3h42xVNBc67Z6Vrn/NdIv2X0DnokW?=
 =?us-ascii?Q?VGzAcF4a6Rq23wlGNjPpKqRM39sIBWXlls39tjJlFwfFskwCEurkSovy4w/N?=
 =?us-ascii?Q?7QVjhJCJfvHMG2kuwjxUYjIzuTaqdkNi8L314p4qcbZfku2Bm7/2v4N/VD8v?=
 =?us-ascii?Q?Cv5Wt6n3K4JCmVlnNzFCzbY9LCbIl53yMATYesNdJf92teNwE7++01vtWxVQ?=
 =?us-ascii?Q?7t/hq2ajhAqMrzATgDDYXKelSK42Ujn7CULMqtu0fRmo8+Fq0/tM83ed1tZf?=
 =?us-ascii?Q?JLMTe9L3GImgH6VKsxSGz5Fu6qEJeXkajMVYoamEffC4u1uhdpuMyDZZI+6f?=
 =?us-ascii?Q?/CYOGrn9AzrG5ADk6Du+KWnToACv/OBOleLy3NCnt0TQT4cImcgnkIFEC3Mv?=
 =?us-ascii?Q?2/dxj1uX3SCOkrfOCajZfE5ZU47R6I9h3y10OlbXCQAUzN8Tx9+rqgu31iCz?=
 =?us-ascii?Q?QF6sehW60C6XOl6xGKc+g5fITcsyUP1ysCzhKraiL/y4L3qpSC6CbMUmqYaB?=
 =?us-ascii?Q?uo40n9w63KO68XeFwURHVaBk2vCmxBK4LRZyq/psjESqIoQlorhfV95ZHpw9?=
 =?us-ascii?Q?vEH21U9t0RIdv+i5IrUsB7BfP79TqLTtybHG4XzNJnXy+W7+KPTqWRJ54zg6?=
 =?us-ascii?Q?csz53n99LMmQRP1BGnSWKK/usOBC0XBBXkMaCSHb7k17I+ryljkYj4qrB9kE?=
 =?us-ascii?Q?k1UuUiXEkbby3iqQxnZHeLAUzpSSPmw2On2kXHYBmH1oJaSi1fRv0A1IYpqx?=
 =?us-ascii?Q?6LgPvLb1vzgXW8YTzMblMlNJlcqOgla4VGTbbQ2YHyGcNr9FcjIEt4iVovCY?=
 =?us-ascii?Q?wihA4eD1wURCj2GfUMDKowWNQe3Wwr3frGIs/Vh+KgnS0NRD4iHXQapPf7pN?=
 =?us-ascii?Q?89bnLp/wmyA6bsKFQDGxL6+IFrAa9V9Dw17LrOOL8Fq0LyU4/z8hZn86B8DM?=
 =?us-ascii?Q?fSEn4n70Wv9tE6n7jvKlzDeePlCK6Y3uZMJ9BMFeyclklemCq4C4r2m8i8eV?=
 =?us-ascii?Q?e8+gM7crD7HVa4pjrTa1yAHPSiXv76DlN70Hw5OEZtobfDkxUcYoas+I52fN?=
 =?us-ascii?Q?3LbpcZ79ENf2z/uoCeWg7gLBQbkzdZG9mOL0LgOqNIQZS4aW?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a997a189-400f-4f02-7480-08df4eff5b8d
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:31:17.0577
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3VpX0qFWMlTAre/ABGwqwf/hBnTQmVWDu4fUurMr3HAmfBdI+XJrMBS2O9R8UQ1+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSSPR12MB999214
X-Rspamd-Queue-Id: 8FE93C001A
X-Stat-Signature: 3rwet1uznyr5m9nddajw4hr4unp39qzp
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796056288-157389
X-HE-Meta: U2FsdGVkX18AJpO/SrUwXOyXh6QosyeTFbRxWBZCgLfBFfaf2B917kmhNktm9OdGK2OHWs0rwbvXg4GaGOzXo28lahkSZ8oaZvCrygFmx387kEP1a53soVaQ1OvHmq7f6vK7v+TEJiiVscFZUTwUreKpXVsxom4N84kdU5JPI1jlhbKfdpSVqdmla2pZO0KbYIB3sXFVaqpqlktaG9Bjr15tjGUVhxpETzShCi0b9wdsSBO88tT4fmkM+1QQXlFocBEdqPWLDPM7f7wnqDtNePSfp3WmiPSc/d53qbClJp3X8z4Wyu6pvw7sWAYxl5GE+1JkbJTYTEVYQ9AjjFUdx0vnSL3II5DTLYAHWlt+DiaRTr0cUBKbNnPg+emB9medhbxP0aEL5nGfn0+BzJ8y9PFZnrpCwRRrGRWIFYuSGI/08HDv8UU4Wyh0SbW2EOy+vbFCt3m5M3vL3fOdyHaPbl8sPOhjaSCJ278vVUU5TDlflm36bw/nC5EiyUN9g704CXosTTtC+maw2ys4uLrPKGccWtD9py4hXQYbTG8mlvFY/VYIPWXU3CSoP+GJBu7mHvndY/V29vVCFyS3cg8gOknrGoP+Yw2SYNbKIkmQuE+0g/4WhMs4xSydgs1XqDX/MHZxrVTacTtj9PpezG2PNK4EnQqL9AW0wrGeVhbisI/AWXdco2aARxv39tu+Eg+xNyoqIjegJxcBHPTGLhsCsCtB+mcz1RaQNJvPo4cwDHaFMqeXyQbID1rI4WpBNesC5q1n/PgiHKFtOJ7vBtvYccw6AkGzjmkAGPqtb9JBvwOHm4mEtO36qnpeZR+FQRAvhm6Jn5dm2wHT1gOyBUN8TwrVA5yUovCq5jPyW2xKX/f93Q9YHc/IRAi4dppFo2j9q9Kgo/X+gCf1vtT5NOuOA4fz9vsXPMO1JbPInruXlSOgmmqM/rJerCWenzQtVf3BXCip3Oupqj5ISyASK4Z
 3LZ2Y3H2
 GG+gvHDWvmIi80FKjLF8oh7ftrkllAjS7H1CXC2CWLOH5+37pLf3DOXKLcPqG5TosGcMU2aQQuRA+7ww7TelPNYy8O1a/KT0cgIcXcl6nNcddp/aB0mESBHlMxt7W4l7DLBKRbMCyIr+M7U+tOjSEXAOAanzqRO6ve+ZsqYmSTBRPMEDdna8yJhi9saWuxTPNZnhrouu52zPW4e2OdNfKivIQrf9+z4D++P7m5SdVoXtREsUk0DDv0ZMzh5eYjdnmPgDBDfmv8+q77cu3LzsjtHH9ZvZBBmL91DPdM8C4DbZ5pM78co1RAmveqpCafyPrXvPe1OR7PDNZI2mdhOKzqrKVEKR64ofmK1DxJjv7RIfLXzeIt6OR4Wb3QkO2wkyqpI+TVBDkHDlAkim9gSk2SJHvrXPqsCzXP0rhf3+9GxFVrE+Qrq7pn0hfzAH11SeNO204B9CMIEopVhEAd2AcCDUVc6qdtS8b6EWqYdJHvGiyeSFDy5kRH8HULxn7B84DtbhhYiEz9OUV+kioIg6DLoZOpH7Qea4f9PAAF63fjtwTJtIfdFmbCccgeynSGmeCPsKieURRU7XnpOCx+fD8HAYpUb8yEgDnjGOY7WxKcCw3vvw0uo5coXNRoYpQumJ7CP7F8AS8ELIZ7zHosd+JUBO/vzuXdeNX+rAtXU80AXRnMZsBok6Y0Jl1q8t60/22r8nQtIIRpiwPBPxB8jxS3KFF7dK/GmxpNtmNsEM+XwFrOSY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29 Nov 2026, at 5:06, David Hildenbrand (Arm) wrote:

> MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA=

> through find_pmd_or_thp_or_none() before verifying that the VMA is stil=
l
> as expected.
>
> Calling find_pmd_or_thp_or_none() on a mapping with PUDs
> (hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry a=
s
> a pointer to a PMD table.
>
> Consequently, we can end up interpreting the memory mapped by a PUD lea=
f
> as a PMD table.
>
> Let's fix it by performing the thp_vma_allowable_order() check before
> the page table walk.
>
> Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
> by rejecting any pgd/p4d/pud leaves.
>
> This has high urgency, as unprivileged users can trigger it, although
> getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon=

> in most setups.
>
> Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed p=
te-mapped THPs by pmds")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/khugepaged.c | 10 +++++-----
>  mm/rmap.c       |  6 +++---
>  2 files changed, 8 insertions(+), 8 deletions(-)
>

LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

