Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44B31606A32D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PMdMwzj+
Received: by kanga.kvack.org (Postfix)
	id 711AC6B05B7; Mon,  7 Dec 2026 15:10:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C8616B05BC; Mon,  7 Dec 2026 15:10:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B17D6B05BD; Mon,  7 Dec 2026 15:10:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2FB9B6B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:10:24 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 08C121C459D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:10:23 +0000 (UTC)
X-FDA: 85518279126.09.7FFFB0C
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013065.outbound.protection.outlook.com [40.107.201.65])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0D92B40008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:10:19 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=PMdMwzj+;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf17.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.65 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796674220;
	b=tXs3VONXnbRNtHfwWZhs6+De1zMusil2ISpP4ugBe0DUwF9CSOVNuMi0cRL2b6+wHbWRTx
	hzdPEEg4qQw3zBWp3KVv8ySK+1+kipTfWEvI3zExCcQuzeHoAvp1a7adSNVaPWnnLfSeoi
	pQph9K4QbLZgBUYHicgPYJmRaFszNb8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796674220;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oPBX14hYJjZNgHjhuK6O7CvWFFXxWumptr3aw4mO7Xw=;
	b=46100+9g/Euz8cDLrksSB0LS6e+6LotHCpRI296LTCqnkv7Ljadl6fKdmO8K8gjTnw61jh
	8WWuXo0j8n2onvM7GELv5Ny2XtOoHEBRDjxg3JqG8XS9GaCYgHj3kvr2FUV6iqy4dnMbhe
	nWexosniaZYx1yio0EJvUXyHzagInzE=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=PMdMwzj+;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf17.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.65 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vR+xymfjTReHazHmIjCv28idyV8/30X2KAh5V/G3F1H7Ou013JdlqHPrHVaT4dZxkEZQUtzcMsfMORRGxhCkrSIuBZoiIqWeD/a/8Lrmodhb0Cu8ZkKE9hOiN+TgflnefemhgkChdBgMAqExqc+gxF/QhXVXoia/pJEJSqGYS7HrlN8bAfKzptMu9QxDJtHqSkWBLy8P28U+5gXUzbS1Liqjd4ChwVRXqDmjiEkbgxMqCIJk+sOcN3kp3F90A2uGfm6ZUNk+mjxp/rxewYJxPq2lPcC+mofMpT+XSkWbPwp82G5s7q6j+OImahTmLmJ8jUcfe0xxRF0pTxbwVuf8Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oPBX14hYJjZNgHjhuK6O7CvWFFXxWumptr3aw4mO7Xw=;
 b=oqWNbBHR6MUcxvizEMLoU3Uwaw16nJp19I7JKN+GwqHUYrBDM5SRCGvFp5/Q9nMNwZaOa36tq9FaJg+JN+DIZCqiyp+2g0ubQyQHVwlrbLGfbib6ZP3tz9yofa5lAgFCk1DeUQMUFtOrABJ+PNjTJQXbzLi6dtPSA7k7bpfawpe512NzyypWObk8FypaViT9K/8CsJXNMWKi5lQNc2/6P7I9uI8nkn77Bnoj6t5wORvXq2bVjqpvJNOPoFpZ47ld4w+JVHVwrvnyQL48TbzfnN4P0wUaN+rKLmoXWVOqgviQzfeNPmzs8EEVT1gQ1bTkqHJJ52ciqrc0GrvuQxJexw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oPBX14hYJjZNgHjhuK6O7CvWFFXxWumptr3aw4mO7Xw=;
 b=PMdMwzj+0EGvww0qR1Vipntlv00N53iTXerBUk5Douq+1lr8mbNLvVMNY57xlo5VLf5lWY6MKGSW+pOh7IkmOfsd6Iinl2mxcuCM0WCDs1deUs2vNQvWHT1bkTovXb94P+TK2OMESz1AI2v/09TEYgZqaoydLCkLvRwaJzD6usFObfmsOnfj0h4rDSNKgdM8PZfhEAe/CTofjCy7Hm13SrLAsZn5zfElW4L+pD2Ym4tMNypj6gcTiyI+5lGHkBrJj0cvd1krfl6Lhv11LYlHKDUY6cdK7LinLYOvqnoBj+ioGMZldFaKQ2taCVzYNjIR6o5BHC956tmQi4OZ7ph6kA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS5PR12MB106944.namprd12.prod.outlook.com (2603:10b6:8:47c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:10:15 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:10:15 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Liam R. Howlett" <liam@infradead.org>
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Kyle Zeng <kylebot@openai.com>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at PMD
 level
Date: Mon, 07 Dec 2026 15:10:13 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <BDDECC2C-B5E2-468E-93DC-C5C5040BB1B1@nvidia.com>
In-Reply-To: <6wujuk2xzxfjguvf2bzgro5ueq5an2ygxnzptymwwb5mdnjt54@xq5xdocvqmqd>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
 <6wujuk2xzxfjguvf2bzgro5ueq5an2ygxnzptymwwb5mdnjt54@xq5xdocvqmqd>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN0PR04CA0077.namprd04.prod.outlook.com
 (2603:10b6:408:ea::22) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS5PR12MB106944:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f38ba5d-be05-4996-2e53-08df549e1b9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xCPy34e4xmAISjmahd0366heCYTWFDa/5oHHw4r8kApbQJxLOle/LF/wlT2KwgIOGDUDgzVUIU/wzuoaymK/k31KfTSY8c8u8lL00gXU4Pr+xf2LL0M1xA2ECv3z5vWoWUUtSQqqan/rFkTt4M3Z+EPJPqUl2Q/De+WVkRPvIh6yr5YmNEDmWOZPMAsLGEWvPa78GIrORtnDtp2zoa+eX1yUEwqLsRQAaDXNUQsoxfBuzIjGhqSJdkOa2RxaEAVSg9R5qYsuEBEZmRx+I9Sj0p0vfrHik80zzKN1jUT18F9FbmvX6SrQytXaBA+YbMYhlG0TyMCI/dax/FdNNlNHhqO5zukIsmOSzMxuXMg7LcjDT9WZmLS32IZIia4DcORit6arhvgzcZmot0xuF7L5T61GSlxcyuEI2yjnxoPwrTTJwDAF8OmXvvySGhuM7nl2W5P3n/s+MW7+PbaanFedGoVUdingBB0Ri54pOL0vgtc9o/W60kaJGOyDFfFvqjjMBm2PyzwKarVV0p6myevM8xE53AT9Osi/473GQJTZ5rM8mlXYDHjhXvZ+LkGsd6fyfwPzSDDW+lVOtvVhZ08tGDmpkJoMLC6ziToapLvGmfDn/4dgnjkQwHkclfVAt8iBkH9k0gGCWSOHLQpttuLLFyiPajKaTyxE1oO04Gt6pgw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VuYWIGRDzBkFjuVLt5xsVg2yE8GfkOeF7alv5qAIhp5+TBjpnFT88R12oBJb?=
 =?us-ascii?Q?MFR482rwEDEH1kr94zHeNpJGLx/pmPyhGVJSkfYXBDKorgb30hBSXv0T9r68?=
 =?us-ascii?Q?QM1LHWwX2zcNea9lYSXDHfzwMvVfoCGD+HmLMgOPu/f7RdHyaHgyS36a/4Ys?=
 =?us-ascii?Q?oGL4124V1yBsbAAdvNB7eHldUMLJ8b0n/oOlAgyARK65kQQtySboe1TIZo8O?=
 =?us-ascii?Q?VC4kZmwf3vU6SPdtE7+k1CLmQbb0FNvM/WxNkNzKkLvTy1CNw3NTK69WdYTy?=
 =?us-ascii?Q?lpoTEpByYFbz9sz+45PjdV2P/UpuHWvPGwteFJH1wpf8R0iiUa9AeyKRXZei?=
 =?us-ascii?Q?gLK9Lfj4Sq8WuKHUbPjVCQ8CTYF2bVe8xfGsJz5uA0JajT4n6ToVrmTYg9r4?=
 =?us-ascii?Q?bsSgRK8dum0zKJOGWIHYMcIP1ffs3G8gwmNjtMeXJeTjsRmrz3kaPemgmuzx?=
 =?us-ascii?Q?32QN3qFu7vdz7t0ItOYsQC6UaxqNjbAEhJF1sxBZXwpvpm9+1TSYmH5JBF9R?=
 =?us-ascii?Q?BuHOGTDaFUwGzOZ4+SUgLgIKwhsw8MiX+9JJ39Dt4sJO7r6zy9mdI0GXvNYl?=
 =?us-ascii?Q?QZ8p1VbyMUF33mmetm2cYH/VvtD1+dUzB+VkvsG8+MZ3saa0zehyWp1i1Vun?=
 =?us-ascii?Q?3jghLMtW7L+kz5X25aZ0I2g01kCfD3uWyIjZyZxI4JDZoOqrWEhf70+ZxWAD?=
 =?us-ascii?Q?d2eYng50uPDaAfKBLuF2W4yy/KgO+92C+qM4iUkfocrq/UhSPiZn0KwjoPoq?=
 =?us-ascii?Q?rfLJkT9giDwOxlcYVSBbZdZBP6OEgTfgFyOMICSXbEdtAc0558Ad8wZSUE4n?=
 =?us-ascii?Q?BiFUwX16OW18bj1PEA1Mt9i5+etrhDun6n/2RH1SlrtUcIM9jkGnJtZlbmHJ?=
 =?us-ascii?Q?kbIhMf4gjgqEqzExUk4tiSKiCj+NUHIws+KOg/k6YIv963rjlfQ+/JMfRkHM?=
 =?us-ascii?Q?1eKjJtNoSHGehMlrRAgFdkqsaHXh9p8rOTWr8SUXUo1lpwFIiLsZcBI8p3xq?=
 =?us-ascii?Q?Mz/kHJVE/BZuEqV1CNE10ViQ9Gnul3838ZVzpklq7eRO82LK6P70Iyj5S9sk?=
 =?us-ascii?Q?8C4lxgY992fIZB43bAf5GePhRUAVqH+UKBr4WJ4tyKF8o52oBrPR5F8bWJp1?=
 =?us-ascii?Q?i7SS6Kr18uozmrr7UEXpNaToM7YgFLecByH0ic3fM2ES9nGE6xMmOp8kwZUe?=
 =?us-ascii?Q?jozHFIHlLD/094PBvm1kNkOVqudiSdHOVBPuFaehcVSCb/giE7z6qVOomODX?=
 =?us-ascii?Q?/otM45tpApdPU48PBVpqPMaRtvnm8hB93pQKyJPg3Q58gcbwz0fXh47tgf/5?=
 =?us-ascii?Q?iy9V43aSxRz8rME+laHhA1TsMGWpOWUOvwtbz4lnUQQlZsoQvyJb9ahj53Vn?=
 =?us-ascii?Q?syJXS+HSZxF+pSWHI04OQxTYq02c4f+aHFzNtxG1xUHU/kRoJm7w6Z9gWAu2?=
 =?us-ascii?Q?NV5jXMGjm+XBHRmRBNsSS7lLFS9/GyUNn+S27bA6SYY+N/KT2VqMIVZPezbw?=
 =?us-ascii?Q?aRB6a5UnN/0ZQB4VIUQoUsC10/Vb5ieux5B1U+TNHcxSEk9ebTh2rs1hcJkV?=
 =?us-ascii?Q?1HADoDj/D2OTsOSfVoJn5GGRl5XndwoSNsk4cGGhvlWLXVovIWoQjrZl30lK?=
 =?us-ascii?Q?KifQdiIEgotHoH4OGBMsJ9PSffnd9uE7H9hwAFRBAigTVES7LcV3Yu5eglJh?=
 =?us-ascii?Q?7AqBXxeH3Y/Ydpzy/+N2j72lsMWRW7yw23ixnXr7WJGxohbi?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f38ba5d-be05-4996-2e53-08df549e1b9a
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:10:15.5687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PcblTtnffHFTrjf15V0ax/dg7iOZ4z7D+73ubTSiV3GyGF9XaZ7fVEBCY423dIai
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB106944
X-Stat-Signature: rdyh4cw34e4xzujd48et996np8ebo7t5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0D92B40008
X-HE-Tag: 1796674219-710822
X-HE-Meta: U2FsdGVkX19tlJIOpwkWBpAFsWF93BwEL6PYP30DIZaVTYDHRy6wMYkfpOtC45rLVmgg5EM8isXwFZK8nACOBMfU+axr25+pzbJjsrTOUPBK0q36j58oQVhuMGYL57++Mg+F1Oc2ySqQdPHoofHrS6FtQKjhV8/MAkwVTj30/Jb47cM3GRaJwoK6gwOIT7jU8L2l8fCoxDDBkGSkh1yvalI+gEZigtIzqtIK/peWMuNAAgcrZSqokdM4+YaTaAnwYzDT2oqIJUO2ldZ6Yh2yPa2VozZxIx9TAWBOKgLmjfFNDJOMZry4yHWDDKey+YcpIAjAQNqT6qD92fMPq+OtzSTr5BKqZ2gDU56cD7aSdQInQEkSqPe6MR2HGBllgg42RvmtznbuppxPWDa/U7piQqygjXp2kO6rakeNO0UBQkvcKnvwyzsHd7uRu+FTCdyL48Ny9lCto7QloOkcR0+keoyZi8ayqHykNcGYK6mjFMUXf3nyjPBwFDc0KbojqewmnQBlza8xvXCA/tARKeSJzTfRRUcNBaljCXNaxYiKr4Ir0SnVGG5q0Q004K+3t1Jo/A+AVuHBSbwxH80kIQKi48wJ03S9E5T2Tp+HgTXCFdWHCIwdRjYjcmTg2mn5Ekvb+4sMxuQ1bAMVt+LkxzPq5rtvNte3+S1XahED3Em0uI/JyMAaboeyt718haDexvlWweYEtvC6E3GUmG9CL6J/w+He/gSF/x1bAEt2jd4BEe32pTbuDrplmdBpQvNKl8XfD9VZz097Fwg1xOBldbWvB9yicsu/ZtRTSfSGXQe0HsRSUhMjM1AJ7N21wwQhQY7nX6NsHJwDca4npUbKIwPDe/ltN9T95N3PNMs1nmEAVBXP3UWkxcMN/aek7dC4uS7YTwYkA+RwAN9TtYNt6nDGrvOIWKWjN62E1eZF7wd/nX1lDemBiufbJzr+EB/qp/Daul2DQhtcj0+2BcC4diJ
 JxvIz79P
 gQPJQ5vhkxOiHDuPubm0f3K1hUDryw47hM1V4BmP+/kShqKUskA2qdZtqUv3j3jxCkJJnqnMTi0QLcF+4FInLb5t8W455aH5bG4Iw6h+2Ho67Lm5SzBfTvdxyRAdbI9yBFLSvUFgTWh/3klinrwimgs+5I333nvzjRwBW+l3nv0m8b7MlK6mpsq+XTJhpISI26yIsN2WJfM/Sq15uAFhLBKkxeO5bYBOaz7uhpYBzodwFBt9yZ+GrrPHCI4OtiHoNeehTaCax+zg93x+FM8XeLmPU6p9g+00/n8qbF9hFbNLQ7nm68UAAlNNp5QwP8RrjpmND4zKP41LwerY+eYhr+azE5FlbDqIV8AEEtKGelWpjuEHVXWhuShlOD+CeXYk+EfwtZbZ6eVc3aKcC9GzxwNwodrAHXp8PVRFD+lOGn24b8LC1SUudeSnmJ6BOCVwaKshzT2EX7iSnDudRnln2q7BWvMjq5cvqbUTAyobvVAIcX67j4NRiWNQh9SsKqRMrnO0fxl/nujxF3yVpUGZOXKDh4OJXD/x/FVPqRzmimxzdMBd8BVHiA++isPU2j+HapobTsQXT7yzk+lN/J2txLnqomdHTU7zqSHPVZY5pTAL14uQnoP5ixe8XSWCjckEfRkIQwoOyXTz5j5Wljckkoqb7jLQaUMgU2p1Resz9RFrC8pqtlJJvmuUQLVDoH+PJamdM5DmA2oLujYQX44WTgvG+znN6sB3LhtDxPIBEGuUGOv8aQwgZCzYHR6TSD15X8mrSmutmfCGD36Vb/ElWVaKMU/G0QSs+q3KhIysngiyMBsxZROg/p2EtqhtJQp8IFD5swD0NpE2Lwg9nyr0XRkpJYYd9cCnxBz0X39KBW47hNQWQ62CBRh4e/E0K578oaDwCPFHlN+p28Jv8iKHNyU+5lXmRqH6a0Hhy2u3eOJpmwndMtz6hI+EzGH9tCZfHn2dtfbuJH8YviubYsNj5ddtIM8ok
 bhDBR84q
 xQjy0bfmp2aaClQjWByHlwNe2cVcOyBHaWkTLsLNFui8H2ppdl8guBOl4hm7T46PuMlLe3rzRS00Xyq+bwyR0PHEgBx/pU/a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 3 Dec 2026, at 23:37, Liam R. Howlett wrote:

> On 26/12/03 11:17PM, Zi Yan wrote:
>> The patch "mm/rmap: don't discard lazyfree THPs at PMD level" disabled=

>
> Nit, the hash for the disabling patch would be useful here.

Will add it.

>
>> the PMD-level discard, because it cleared the PMD before checking whet=
her
>> the folio could be discarded, and munmap() or mremap() could skip that=

>> transiently none PMD.
>>
>> __discard_anon_folio_pmd_locked() now keeps the PMD invalidated, not
>> cleared, until the discard is committed, GUP-fast no longer follows an=

>> invalidated PMD on any architecture, powerpc page table check no longe=
r
>> counts an invalidated PMD as mapped, and sparc64 keeps thp_pte_count
>> balanced when an invalidated PMD is set again or cleared. Discard lazy=
free
>> THPs at PMD level again.
>>
>> Also call update_hiwater_rss() before unmap_huge_pmd_locked(), as the
>> PTE path does before lowering RSS. The PMD path has skipped it since t=
he
>> PMD-level discard was added in commit 735ecdfaf4e8 ("mm/vmscan: avoid
>> split lazyfree THP during shrink_folio_list()"), so a discard could lo=
wer
>> RSS without recording the high watermark first, and VmHWM could be
>> under-reported.
>>
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Closes: https://sashiko.dev/#/patchset/20261015-anon_vma_uaf_fix-v1-0-=
7b977303b42b%40nvidia.com?part=3D7
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>> To: Andrew Morton <akpm@linux-foundation.org>
>> To: David Hildenbrand <david@kernel.org>
>> To: Lorenzo Stoakes <ljs@kernel.org>
>> Cc: Rik van Riel <riel@surriel.com>
>> Cc: "Liam R. Howlett" <liam@infradead.org>
>> Cc: Vlastimil Babka <vbabka@kernel.org>
>> Cc: Harry Yoo <harry@kernel.org>
>> Cc: Jann Horn <jannh@google.com>
>> Cc: Lance Yang <lance.yang@linux.dev>
>> Cc: Kyle Zeng <kylebot@openai.com>
>> Cc: linux-mm@kvack.org
>> Cc: linux-kernel@vger.kernel.org
>
>
> Acked-by: Liam R. Howlett (Google) <liam@infradead.org>

Thanks.



Best Regards,
Yan, Zi

