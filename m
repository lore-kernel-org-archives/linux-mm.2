Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6557A606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 12:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ANFe/+74
Received: by kanga.kvack.org (Postfix)
	id 7AA166B05B0; Wed, 23 Dec 2026 07:59:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75AC46B05B2; Wed, 23 Dec 2026 07:59:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 622B76B05B3; Wed, 23 Dec 2026 07:59:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F38C36B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:59:13 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 74127A921A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:59:13 +0000 (UTC)
X-FDA: 85575253386.22.1D5AAA5
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010051.outbound.protection.outlook.com [52.101.56.51])
	by imf31.hostedemail.com (Postfix) with ESMTP id 9F15320011
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:59:10 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="ANFe/+74";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of jgg@nvidia.com designates 52.101.56.51 as permitted sender) smtp.mailfrom=jgg@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798030750;
	b=MhP3teditbnM/NU0sqgAiW5OR6U3aYvDcjVu72YqXG34v+vAvZP4CzKA2eeKl70rPXxZ4P
	Ts4sv7x6kTuRoOWAUyctaMIAlBn1QY7qfgNYPavaPDbCk/ukNU1QRlPrtrIYKlooRQZjxl
	yHpjHZTpQ0QwTeQU+MV9zBsrUJZv+64=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798030750;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NCtWwmKtfRVJSzXrz69TTFBYb8gULG93+4NC6Nt7EZk=;
	b=t53yxCzamUqJf8kIzIXuDeKwaW1qYRUkDOAyi1G4JBLj/Qb1wcDFHBQMaYB92ym9a+gBv1
	oB2PftcFBBWz9Dofx0zZfhuMqOlZoUG5BVCv/wmkX/sw4DoV8LBpNStMKl2BewOjJnu1hc
	0mqJ18HX5ZMP8xlygotXyB1GbN9pX0U=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="ANFe/+74";
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of jgg@nvidia.com designates 52.101.56.51 as permitted sender) smtp.mailfrom=jgg@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kSechc7pNNdKil0kfCmxVCh4G3YoE60nRjBxWWK7x9eF4Yl63h+OyDbFkA+6kpLHdP4hGicPh4sJypo+X8TCak5p/K0ss3EA0E6oES6zh5WmEj58a+X6N6PekLbS0OUeSN8lxBJMtRSWVIr1t6giAyH+ReZQjCkJAMcIgjoyF4LffmjxbOWV2TsIa0e1jzgFj11Mp5TY/OPlchFXFYo4nZ1IUdsNhACcM0qJVVe+l2Jq4juAqpQZ9vFZsJGGDqSSiZKQyBnJF3gJskj/uoJwKOAacu865GwRO3tMl/0CjRERktx+gGxSFuf3K9HMUY5rH+aXEOf0PUmblqXvioCzXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NCtWwmKtfRVJSzXrz69TTFBYb8gULG93+4NC6Nt7EZk=;
 b=CfrtomFSyz5DGLsWT1FiYnQzFLjLcAkWKsvIjbOjwhEllvAQknpvKU4LuYFWfLerhPiLXDYQUxnLU81UuoD2aweFOe5hVKWj14tE4BXtgMnCSVX2FG9psFJME08xW/f1GJRk7CuFYSrbM0sgkLo0qCEKZHefdyFpP3evQBdcBHFj5rie3rBRntQioKBRfZ0G/zAzZwRYOizR4Pqj6bP29xoeonnrJgbfSH0TXekVfHwi6KdEDRsmMD/EeJa+8gKOPjnFMEQDn7P2U+NN3BTGbV3rl+y0i8SXnmovK20rfS4ZvYAI2HlW1HYA4/9jy/DLSMalGbNQxnlO4HV5Rq9TAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NCtWwmKtfRVJSzXrz69TTFBYb8gULG93+4NC6Nt7EZk=;
 b=ANFe/+74upjXezLnqfzzjQR+VCECbowr0Uv7yJIn5kalgmRDDrH1Ih8enFJU/rx7pPh3+1zenEp9PXPio7sg9sFnlgwDswUikyk2JUS5DoIeHd9NJKU2kLVSTPua9chK0ioHQTjDUfDcHmjHY/k5dDlWCGmTCjT4opQBdxZnGs0EyO/9SZZ6oqZpJGqNAZ0efMITKsztiBvFK0ECktyue6wa0MX7tMUwyvIHianxrp1MEv47NDZ4NkFiQgNOTrTspM4ER5spvzhOQxRNnAFHo23z9lYoyYrqdqtPStts06WzhDw8dObN2tudbFi2gPc0nBHNLq7hVki26doDZl0JFw==
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS2PR12MB9661.namprd12.prod.outlook.com
 (2603:10b6:8:27b::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 12:59:05 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 12:59:05 +0000
Date: Wed, 23 Dec 2026 08:59:04 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	"Reshetova, Elena" <elena.reshetova@intel.com>,
	Alexey Kardashevskiy <aik@amd.com>,
	"Hansen, Dave" <dave.hansen@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, "Cui, Dexuan" <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	"x86@kernel.org" <x86@kernel.org>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261223125904.GB407842@nvidia.com>
References: <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
 <20261221151744.GD130723@nvidia.com>
 <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
 <921fd4ef-4241-4fb3-965f-0ef70bac35e5@arm.com>
 <yq5awlp1k1f2.fsf@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5awlp1k1f2.fsf@kernel.org>
X-ClientProxiedBy: YT4PR01CA0219.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:eb::24) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS2PR12MB9661:EE_
X-MS-Office365-Filtering-Correlation-Id: 51fbc4ea-6617-4625-730f-08df60f48625
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|261102123227099003|10067099003|4143699003|56012099006|11063799006|261026121527099003|261021121427099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	63VdRVDXOMY3A0smBqFpBiWyULWWC8ERkn2kK11JfZ3wbzdIAvNR0SGEk1HgnVuwkFvYEfIoDM3YFvviQeW02yC6sft3TZlsTzRxwi1ABsaycW+ZbAkiCGuu8CblQj3ptgYkOi8JIksL/gKVehDTxhTEji4BWOS8c+RELCEuK67U+Fu4BwKK2tbi55n8lpM1yo5pdofVbYXztSg/7l4B4mg+vl2qJFbtDEXiy1SnBFCiriX0NF601fI0Nqv9/haM/RV0tpufiEQvSEoMDrOS420zi/EzIpCFCInz+r4VL2wdH3U9pNquRlKSNnmlaL7/6YzoXRUOw2hW0MqHUXzVghRvcamcYRp19bz+2uIpZGantCPUOGhzMm80FZkbJBOfA6JYnLKX71uLM/ha0U6Ay16r7jcxkEPQ2w78oM/fk2Bb+0ZHI9a7xcWGbLNYG/H4J7NhIsh3H1JKLi0oHRNNMD12aNRztOFEC2g2UR0rnuO0TraxEJixTsLsXqP6vJNIExz674VMu4WX8z8gYahRWBASTWuXI4GDZceXF51ZwBru7SvQxP/KMjuK5kpqu84cEw5nK6fhriEmCUqWUECTJ2EPhVwoZG1NR+eKqRbOFJIMd7Y9pdURmfXRkefSwAsCbUl6P1p7W9cKvvnvL5aQdT9Zy1F5yF/jty5P4LZJcrE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(261102123227099003)(10067099003)(4143699003)(56012099006)(11063799006)(261026121527099003)(261021121427099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?j9dD0qenYRnDWgXQZeYyZ20jy1RHEfA7pfKOLBf/4OJE4gHEEoYxojPG9O9F?=
 =?us-ascii?Q?FsM0qh6+UKQAqPJAKlNk8dC5CYLO3Jzq2GghGZwKz4kU6oUxEKlsczViZsaW?=
 =?us-ascii?Q?BchUrmEH2PrwVtca+JUTDD9otMYofRIOf2GYwfmIdEt0XalmI3cN2ITNcsw3?=
 =?us-ascii?Q?IgU+5OpPnjZTR1guhWPNgUXKw1I0pqib3c4kKvVJ4ff0OEOdarVn9+TeykcS?=
 =?us-ascii?Q?AC/PUEaTFvgzHiv7KeXblbxbTQSSSK7s0Ql30yOm3v8SjdeuWItZR4nwTj86?=
 =?us-ascii?Q?j4Qo0GVPA+i36HV7h9RMKSGWy8BzOef4LPbaALyEpt+Df3rZeFPGd+uGR3sj?=
 =?us-ascii?Q?qMfhwZtCoxRwGtCc5uqwOfhXevdwMMs/fmiGPyUiD/gGCR9cKEVm53Tj1wYW?=
 =?us-ascii?Q?zw9aO9d+w9vMrUCIaqas9hcpODDMuplfH8XjL1eqfJklMmla7A/Kt6/aC26r?=
 =?us-ascii?Q?P7u7ka57k0BJ1JjzkS3D4UnBTFEpBdmpBZ2Bk6jRpSy4yfUs43mxTWEAy7Vc?=
 =?us-ascii?Q?8PnkF9xNrXquanOo15PqpWJn8u+Vr/wRkYsEZvo6nmVouMt9MwqUi2va3b4y?=
 =?us-ascii?Q?wP6G6tdK5xn1OWoalDrr7Rz79j//yW6OsP853niVANBJ2B+uvgNHl7crh7U3?=
 =?us-ascii?Q?mphoTJz1cSf3sZmptX3grXkMNsAYoBd6ts0ziDN0enlfb7HJH9ySNahDoi1z?=
 =?us-ascii?Q?8L4wjDNQiKhI5WOgN0s4WbvrM+KA95tAK2Lr2xQb9mXgDOQBQyo3zXAhBLhi?=
 =?us-ascii?Q?s7ziCptTd7zrskmr3DZCHe7wzp/uyH/2mvZYg9PyHkg/KiBSGq5oqBVfWZaI?=
 =?us-ascii?Q?rL6nXt4FYsj7Fy9PuAYINYubTj5ePWjLY/dZmDjALZW79ol2bFgYqgC7oVVu?=
 =?us-ascii?Q?QjcA5SxBIxGuMHytHvVK8/gfaZB3I/NcdGu7cnUnm/c1M8P0JHE1yjCW6kG0?=
 =?us-ascii?Q?aGhkQBPjr+emYrbtRo+RhRpSSTPFb1vKzZQbiNnPmCOyNOziztWlXJihOpXi?=
 =?us-ascii?Q?R2Jm4C5WFXPkzwxfMnWO2c/Ar1Kdi656klQhDoMr+RcAHuKKjaHPusAqlU2o?=
 =?us-ascii?Q?PHm8CS9MGB5YebYu/fC1gvvUtD7VL98H/ouymnOF0gF3vGCUCABANyW6+aeQ?=
 =?us-ascii?Q?7XAIYumDX9PjlhOsLejY2lSDb33eTtfDNlRiz+6iaQHNZUQf+gKufyx/rd2g?=
 =?us-ascii?Q?fTiLfkDW92df8FZO3t3Qdv5eddP+zgfWVwu+0XHsZXfs17GBHX4RTmxwTR91?=
 =?us-ascii?Q?cXGswrmMBDNTLyhsf39LqUQ2f+MlxrvlsW1F6gvZtp8/XMPEvdQPiRUYWVFC?=
 =?us-ascii?Q?qTLskz673Erg5Jzjzdjg/zkN2GpOLw9kS5oA/IHUA/Gjlu9+Bpn6Afst9ngz?=
 =?us-ascii?Q?0mImdKrx7gRDpeSlXf5cSHV9A88KVoE/HTB7QZXQ3kHk4lau9F80/eXTy811?=
 =?us-ascii?Q?cdTz9p2dnQcU9tDjMQtVMOE/ptwKKoDhMULUgq7sdPxtGhUtQnNqSqlx1j2w?=
 =?us-ascii?Q?c7gfdYmEuovLNroi8jWZY8tf7w5vl5SI7pLR7Ot2pupkfdRw5fo4eGp56qGN?=
 =?us-ascii?Q?t/Rie6Q84zcantYpjOw2nL+sn/iXUkV9ek2ifbCwfRzej+mNey+bRp7/VmYH?=
 =?us-ascii?Q?08sRRxqCJum7awxtF8vWCJuXS0sKGOx2M/0M2U70mB03Vza+evwLQwHxWUOl?=
 =?us-ascii?Q?9ZiH4qDiNVOhj9HCQk0QIbZ6R70vIXAurYTLdkvIKyz5f+BH?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51fbc4ea-6617-4625-730f-08df60f48625
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:59:05.0050
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +4ij7F7EQQxpsCiwe6A+WYoCqQNElzxKkJ9fpBdVJf2cOOofvvHGC/L1/8itmkkG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9661
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ofsf6hz3sg1zmpursi7t756o8ih89f9x
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9F15320011
X-HE-Tag: 1798030750-719977
X-HE-Meta: U2FsdGVkX1+p8NCmf9njGQZB7BcZruv0Y0L5TUbH6UHDfsBLFK3mse4jB7PCBuSjwKA5cvD2qDT1eLxqdl/3TbplFP1zTD1XuWJku1lbeDfdUA3F1on6HiDECg8lLuU7921gtzYBBZ03yfboW4tYM5NDlaxugh0TneVuha3dqB5LR1aYG9DhytoWP0qizLBlGKcS/sQ0D6jht7dnjoXawDvlCQBFud2xIu7Qnqt9cXlQ1pJJmmm289kX7u2sL67pj5kVBz4NoEiXYsvihqGy55BX869Srq9nBIsgoYtd+oGGuPWj6rjCAtGmoIPrh3eus0L1rxxbCpANed0R1xPtLhfjXNOeQdblcOU9nRzS0TVmlv9KC/cKNSjhZj4dEKnd2FkpXcNV/1WqqaqbzfLGFg8DNILaV2FpUcjQxMoWTZZEdinK2UKHXaFuuZnJMbdt4FGvzvRbwg++AxgBNrVqYDcsZNMWhhkBg60qAvsqhmf2lDaxZhtBmuzO8D19pJe7u+aR1+qPs7+7t/F+mF77oDvXWjfCgKyHPRBPlMBVdiQq9RfssA8uopJnRZsvaVFtT82CfeQqfj5s1eP1GP2MSeD6vHAA/IRAy/IIJNPVHCCfs48r8w518eaSZYS+ul5PPJ3lxn+YchQJXp8Sriq7gH2br5YRhQA/odVo9j1iAVZXLIgB3IM3zpLBsd2ShMT86SD6MDkrAh8ttc40329MgW663V/YHjFxBv3sUxzqMWE27pEu6s8j4xs3Z8GbOjFteZJrPk9gjsgtFRW0TDE7pmiLO2LN2DCOQlrVCrUeqgZpDiEWikoN7Dn3FZ7UgSPD9vTselKpa1VY+0LzLYGNj6APze10kcalRjoRtlxDjick0r/5mr2UFh3VGRQrbcBcNALlPXSQXUWq8c/GqeW7X9dT1Y6yntZEBhOmZM6zyKYq1Pj8w0yQmRUv/EJuD7E5aMgSPiwQPEuXrNrEutc
 nW0hxt+6
 EDSUfykgmyIBG+mioN0xysuiqMF4wQ+4pyNoBWzDZgEeqlBkw9kq5Cs9PELhbb6VXj7ti3wDaAUENsrOOhMhtor2IR2lXPyTyR2sUNg4kIpCnvXeVztkgscHSglc/aAcwsvj9e3AwMvwuWtj+vU0vll28FipGCaQyUCyK8R6vn4aF1oorkLO300jxmI2EBphiFwWIXbBoj7K6uby8+KLs010t9yKBVJpa+b4DXwZMMftITYJBX4Dp+n2+drSEogoNy54GSp/zQU+OXg8Rl8FEbaIpjq1dLIIWwO7HIsUPXHUvILYfnXLcE+nHyZTl33dICXFByz1O2J87rIKM0ZGtN6yn0IkA8ixVNzSGK/e/HGHMVuUubduXz6gGVe+dzZe315yYPJB+HdCLQI/RbETCl4GLWXFw9MJP7j65Wg6ACsOXDIUCziq5ulNmqhsx//8jxPF/8LvZfclchLP3Au+C8FlqgcwTNDX7hCcr5OurRBVKTLlvw2RcQNUDfHUiKUiUiXbLl6BBlvqQEJs8rVEOfENekJTcmAdHbGBvdgrl6yvkupALlAPOXIeSOpCQ8px9tgB8kRPr7/G3aRYRfhQCaXPjbbyU3MtD3OQx9sxTfAw5TaRluwffQnV2WVjS6o9YhX0nt5Aa1DmffpdMPi9o+zqQmZZpGGS1NckLDDFCirPBCR2sa8cRNnI0h5HpQ5SgqVh6LiSNIYvCAlTPc0m1T+XIfh45VX2EEH1ulhJcCmZ80tM9iiKbd3KpDyXLy6za9GUPkZZ2WHLA7us=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 04:49:45PM +0530, Aneesh Kumar K.V wrote:

> In the free path, shared-to-private conversion restores pages to private
> memory before returning them to the buddy allocator. That path does not
> require zeroed contents, so an explicit memset() is unnecessary there. A
> subsequent allocation requesting __GFP_ZERO will zero the pages.

My concern was the VM crashes if it touches the newly private memory
if it hasn't also filled it with something. eg because some crypto
doesn't validate or something like that.

If so we need to make it non-crashing before returning it to the buddy
allocator.

Jason

