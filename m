Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 290D4606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oS2t07JV
Received: by kanga.kvack.org (Postfix)
	id C17976B05BD; Wed,  9 Dec 2026 16:25:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEEF26B05BE; Wed,  9 Dec 2026 16:25:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B04D76B05BF; Wed,  9 Dec 2026 16:25:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 864C96B05BD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:25:26 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 04C921A0540
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:25:25 +0000 (UTC)
X-FDA: 85525725852.14.A01DE52
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010048.outbound.protection.outlook.com [52.101.193.48])
	by imf18.hostedemail.com (Postfix) with ESMTP id 34C7F1C0012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:25:23 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=oS2t07JV;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf18.hostedemail.com: domain of ziy@nvidia.com designates 52.101.193.48 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796851523;
	b=sc5uQOjMZ6gcFP5GkE6Wmpp3xc8tKM5Vw3g1//NvGXjDtPK9KuyI7Vb0kKP2MQyjB0DY9T
	s90kvHU7rYDipZfuVv3F+89Yv5GUHnQx75gpK1tAh8nfrdOxSHsvMFIIKXbEX7Ntu1QGcq
	gUKWS+5P+fJrhPY0dkXExMW89biTbvY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796851523;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t1YCpUTha56873I46hyYEqHHSLNL4ZbroZX566kSaF4=;
	b=EUWUTPRwqdzv+RDLwiRq75NETHn/LBDb5ooy3HQzSbXoTmfphNoQZvKryDlWpyei+VStwU
	tBiKNc+Ki6sHalREZ2XiJLgMzcyLmf/my7INJdZqS1lUTWmVXTgE8FeRcHtwmWfDLhZ6AH
	Oz0caXaw9Be3qncK8S7F6bKqXYMRhe8=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=oS2t07JV;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf18.hostedemail.com: domain of ziy@nvidia.com designates 52.101.193.48 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BxV0nvdfsR3A+Zq/FC526Ggp3UH7rQZchsoLc3xNsmxhdSLt3DvJq3XmiZIsB014tpDsCtU4OT6hXZYutPkDQ0dr0jCGCaW0+WHHyaHWBum3L2/mSrxrmwpWesK7ve5eWUH5r4N8p9rUIcgSuDy5YYmw4os8M3A6CD2vFB9iLpsuAFoY+XvryDeyhLrqn82ovq7Xj1bxhO5xvdMWOJkhHpKsgBViDM1dsAM7mZKzaGFmXEsTf8NuUpugLK+JTzkf3brDIeZxxV+vbsmK6/E+Uqs0nB7IppQqlesmBRfIo8jCEA5XPKOBP2OQ1fw96+BCL6nKjnW8DItBIMSXfzqESw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t1YCpUTha56873I46hyYEqHHSLNL4ZbroZX566kSaF4=;
 b=l6BFekCb5XHQrtLXJK4ms7V7oGLUVIVhTMwiy6IxUGK9b/if8jdEf9PMjXb4CAPzTKV+gVp/PY6DqGE5F2MflVIJPUyNAx7hBuHYHfdI4xTcHQpJLVOEyga2BN8b6nWuX2UG2KIH5fVVliRY4fNP7Qf17FhsW7Qeu0JPP9MNn+9nd5pna/paJQQZaNJo6dDKEoPZNijAkPC8GnqYZ5DNAhjALRcd1McjfsU+uE+iHyU8K/xgdfQk8DET45Q8N7gZ7URsXccW6mDS5bAR5PP8jrC+V89iEj2XpQQYdFcyywj3vlQB1+X0H8fBqGbnCsX/epY9YYUju+OTpaVkSJ4j5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t1YCpUTha56873I46hyYEqHHSLNL4ZbroZX566kSaF4=;
 b=oS2t07JVIXfOfeWfufZGpCznXq9lEoeA9+zcRfL0akkLzJ+3IyiWFnofFJ5ZJy7Vs8bHpu4dc3YYZGuoCSoIF8QzqtlckOli9umWEHyvT4LmLyOb0Q+N7HeguDNCf3QPky8jbJDgULV2nYm30gkUoGDKwNhATkSxUfHcosSV32Ee0sZajPJf6UknlSUl3GSSEcEgBc1IxDxc2R7Gp80XZM1MXd9vpRiXeYj21vECuC5GP8j4hGeB/pUbsAxq2ASzfGiBbyZwbVOGu68nN0FM6zCSOtwbLFI5v6dC/fgBm9BGUYs/HxtqLePdbbCSgArlXbqH/HMu9KUOA2TOlLuOoQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA0PR12MB4382.namprd12.prod.outlook.com (2603:10b6:806:9a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 21:25:18 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 21:25:18 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 0/4] mm: only set the refcount after fully preparing pages
Date: Wed, 09 Dec 2026 16:25:16 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <EE9A725A-2C06-4872-BFE8-0BA7D905A616@nvidia.com>
In-Reply-To: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0745.namprd03.prod.outlook.com
 (2603:10b6:408:110::30) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA0PR12MB4382:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e1bb778-98cc-43a8-02b8-08df563aec7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|366016|23010399003|22082099003|261021123027099003|18002099003|261028144727099003|261022105027099003|261009223027099003|10067099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	NSub371jjNbAKq2Uz6/MnmVuIPv6sYTuJwiFoiFj4f9kct7el+nglfaoMaISUulKlYWp2uy8mbTAv3/EcMD8ivgoe9tWPme7uvyp1yeI0Pxed+lB0/y2ceFWTpXJhIv+txsRxsSzf1VNpU6o/wfW65vEMDGKF3K3l98qifrsdC3ZAPJUXb0s6m8rMmlV1J9u6eESOHpMejXI9r7jpzZ3W/01Eyu3VQCjczjpbCUlmkDH6zH/Y+gPx14VCjzbqQTb1wga964sa4/64c9CZiYyR/W1whFMefIZFjsx87OENgWuE4LuqQ86ZSxlEZxsaadXrKN7q9TAVrcpOuMjKtG/m4GpmLsRXIcxeOVPps4wPbnceNaylgp3JJos5M63S+LHZCsmRhKQkM1M0QU+g9S1yqp0p3AkTVhN5Pv+zUWarAzkR2/IjZQrEMCsTWnbkmkxMPdoYRdLfTAgKVxovr7poCw3X/p8RFDzR6kgfdwvkjQnr5Rq9qFMQ9wr0X/ExEs3F2Il0d8zBnpRaiXrl1yTcrurxPUW0rN2MRxQfa1lrS+llV8zb7x9Xbeq2cQ4bzEyuGbqIX+ELdUxoOPF8dvvfTqXx4+YO32QFt4f6nfFyCoF2i78KUm3Y4zq6u9mCqJMwZgnc8mAO9MbU7B/+EWljI2Cta+7MHWlGGf87mUDQEA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(366016)(23010399003)(22082099003)(261021123027099003)(18002099003)(261028144727099003)(261022105027099003)(261009223027099003)(10067099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kgXVwfkMj76HqfGUAj7xTO8MeIOLcxtNiDgyQFsA0MFjc0mesg3gpoTChM2M?=
 =?us-ascii?Q?/LL6+RygDIqXoqkuEppeI+HRcE09kp6XJcJ/BOId2PhoDesKFJPE0eMYy8Sq?=
 =?us-ascii?Q?Mte0i5RuF4U3U8ET0ZIpitxRDaIhaf0WOAoBnO+f238W8FGXAM8Xi/t3CvFb?=
 =?us-ascii?Q?FiwB/hG5rkLVrdNmQiwdp6mkrbatrXbTldIJRmiPLzQnxKiM50hjhxoN9BTk?=
 =?us-ascii?Q?WPE74w3R1vts8tmUpZK16DwfleSSzwVsdw+96uC10Le2PND+aO8C0sHmfXTa?=
 =?us-ascii?Q?zhYLljU9bD0WiNQEwWuQn+rur1gQBw5aWZH/ZU5LIMRC+v9M3eJYW/XvbNYy?=
 =?us-ascii?Q?xFK/fwgdVN4x2mFEFxNBy3+Gh6lcqhUUbycCAZptSANEuxm/zL8VUl7Lf2EP?=
 =?us-ascii?Q?byLDUfc96zkeaJeVa00g+5uDkQx9bcbLBM+jHIWRaa9GDw1atWaUp38nBGKb?=
 =?us-ascii?Q?TevvvttrKA3QrTCC9SqVjQV6896RKXpI80qdoeNufbePKb4ao/UvLLhWJVEl?=
 =?us-ascii?Q?B2tHyO1Z2xzrOnnSCdnwPOOoEiU6ktl1ZiBODRwsAB/4hATDPOYG3PnAKEuU?=
 =?us-ascii?Q?rpmm44kuSF5uA0UEAyLB68oozGaIid1k8tlW33g/4U+4xNIgJvQXxpJnI09Z?=
 =?us-ascii?Q?udhgV7cAady5E2WSaAK9Kiodix3xKsQ73I4TU7HkcOmgw5+4wyZDH927+mbz?=
 =?us-ascii?Q?a9sqIdtiR2gydrcC2k2ejXy0BYE+oqWa1Ie6ox6FYnFS5Wj7kaBME9Ojto0n?=
 =?us-ascii?Q?q1OL8rZGeXg/IbK8yKiUwne4x+YIgPMviKSXv1wyeDoh6s5JyJSZkjT/GhKp?=
 =?us-ascii?Q?DSmiio038H1cbWDtY3uvS+r8FH2ZibYLhQ17zupBHt+NQHoXSVPjlNbq2DFw?=
 =?us-ascii?Q?8Et30R8fUwbeuhR4JpyZw33ZXDMk31zxElETtnSDmRCzvAoSoEcuYe/HyGr5?=
 =?us-ascii?Q?XSUDM3XWvGobyq4rsVtDRkrsM/vaNT4OoHMs6jZf5vFHw7yKyfHsqxiaKn+/?=
 =?us-ascii?Q?oULzyarGQM7J2rCGyACyWDGp73D+yT54s9+u3d/ONZuW/sCdP860JdSsL1Bx?=
 =?us-ascii?Q?wH2jUIA+U0R+DULb4ZE9fZb3kL/h0R0uLodKfo8fWxGenWmHWK/wqWpGHsp3?=
 =?us-ascii?Q?ZVICbBnQRYux6xBnAHZ7a8GZvM2u7yhBIi/1ZpLn1lgqBqkxCak72I9y5E7I?=
 =?us-ascii?Q?Bmm4gEnfu7JvBY5mkZ+mCP+HRVQ62dLjf5cC+W/nrQy4fYc/Z93fhhMry7C+?=
 =?us-ascii?Q?2P1/UngC7WeTGqGKc7gWp+yHdUwnM9HDUxkmKLZsJiII1L/wESh7u41HbWmZ?=
 =?us-ascii?Q?0i+4uL76XaoyrO5W376yNqGjvefuBlbxjnD0i/ZqJ/WJGGMZagv015N8x1QM?=
 =?us-ascii?Q?USCT9NndIBxf5H5gdn5X9uadDVrp0BzRRl/ylPUcFF7qN0co8EbP7ROygCzA?=
 =?us-ascii?Q?m1Bj7VFP9s96ZQFieptLFbj0JvNt+23KuVrEI7dseAnuZndJU2vgC7q3M8YZ?=
 =?us-ascii?Q?tHtUE6lBNCnGvwNXz6E+PHjkkbbK91S9XtwR/X/WPa1CCtKd04kNrZJJUz2P?=
 =?us-ascii?Q?zldQIzesgNxts4RQ8bP9DmXnz5x5JiTnYZ+wwG73tImwhlBvLE4h+98PXF7r?=
 =?us-ascii?Q?umrt/mqK5aLkUoZfO8fUEFAao2Oaa3nleXxeqhieL1jieXFcGVblW0g/rume?=
 =?us-ascii?Q?ybH+k1l2xK0qu63tm9+4PVxdsqwx2LevUDcCveF/l2UsHFSq?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e1bb778-98cc-43a8-02b8-08df563aec7c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:25:18.6153
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h/pk/mp1Zhg8j9HpLBsqQLV+Woz/gQ+VZp68RDN9hB/CtMmNifLINRE62VYkTCkK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4382
X-Rspam-User:
X-Rspamd-Queue-Id: 34C7F1C0012
X-Rspamd-Server: rspam03
X-Stat-Signature: fusty975qajtq63dt4mx7ua3czjiraw5
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796851523-536755
X-HE-Meta: U2FsdGVkX1/+J39Rc5vMO7++a0uje4Yn3zAjHt21I4Og00HqzxN8kfElHvPW1+oBMBLTKb6h6Jezg1HfFxljQye0smXouyIA/CUFEjtWmM7ovnW8Z1ki3c5+zio0aUKMiFOYEIUpkHYHiWQt/WuPPLeSh+zmmd6C7vmPB5NgjKIf7bXEx0+5QSSMRQaU1svbKZMG7+9bo2NWMuYLozwt+T+sZh816eu8DcqXfxMmzouxqqxoXhU+sWRQe/QO9PnuHib3wLPG2omflq/6D23qAHfIocqyxV/0eBL6bhAmBWZrOagahHK5GFtOIgUChLM82ttN5JtvNev0aYCz34JAZJxfzYYOW62+ezxw/5kkaOzryhtQj75teg8g5csoFf+hVJyqkmlJyT22jxF52sDZTTRHrePu8yusswVPBFW/s0FGlznnQDQtJBu75GkzigjIwImkOWUz6CY6FpDEX/wt4lH1zIYftWXzKxSckq/uDT1symRghR3K4wkojVwIJT8KzmbDnRJdaNHkp3Yce/fux/gUKc7shocF+O2Jndq5b42rukp4fzRK9+WRqHbw/CKnHJF0OmRHGkJnqpX7ziyCquymvW5htLDK+Ma7vpb6zMRE/2KUQRw6yVaO0LuYqfBTHQUlBU6RX59CrhREHzvA39+hkhP50ZklZ0rsn1khnUfvr7RqU70+E7700rlLC2pioraqCv53vlEmMhuLd+6C42jv0rJxOKS1sQoM+gGPV8Rk5OUJcuYr1vtSc14PgoVb9T0Lr67BOgNZoc4NDhSMhfYaPvMVgdooBzfrlj6YSZ1TUvZ56WMMu8cI5qeeLytE+bP4W1NmiXSvpzPLRCEodiHVkob01Dz8dytkwwaMWSl4gG/E7yxihzmjrvuVS0oVzyJjFfm/NYaw+p6pOMLfIcCdp9SHnwys8nyr2h65i6tAW9TOe/apRL6/x3AI7hK0c0Zi00M74fELSjAF5Uq
 u6ffdSs2
 C05t+1xM/RPoO0Jntd7tr2ZkmZawxo2pxxGas6o+lzWVPVox9eEWuTiRza7S9JTfmZnM/KHrbqgvmdRNcm9nQJRghkGVuy1F99MoyG0Qfoy+8gXu7F3HtPKVU+U+EEyMK/yMJ7HXI7Kgxp25QDgeSvtcSiTWW2xqyCIcs9NO+kaeeR83pk5sd21TNaEtsMHAmTPxxK5qJqxC7uvyxovUag7oZOqnn7Jd8qkIed+D3DJdND60AP3hr0vSdAmZEgKKVS5APGMUzoGkgENBeB1mxqTrJ7i9UvRFQIQrPDabb7ZL5Q45C15MLpLQyzj0ADiLL+ACavRDDJk3BrVnE01kDIWk3x2ZadbOckb6NpVT2fOqPelaqFDWLQTJD4QDYUGAHlTBDecNYp7UIVp2yN0SvTtYuuhVj12blM4CfYQHTxXSlgvOCMlfL/i7NDPjCFHFioObUMuK8wkILUnkFSrE1aaCPMGA6gu84DUZSpIuF3fL1VaXGbqAW64Iyb12yy1391uGJwGYdyft7PFQ7yhu8s5MqU7E8ZkZncIhXmdLP8KqqIozMC1DAg54MltNQqFWa7dsfjmajsDi9u95HjH3HaHzzfTul5bXQkRtZkmxfdz/i2JwWN8emlgjjQiJWymdFjIeq6BvGO7pyTNNcWsAyPtEcmBbDfHjCnILKrlGzgMcmnfdCKcQwzQi0D00fPWqI+bIqdz6qtiwzMX8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9 Dec 2026, at 15:20, David Hildenbrand (Arm) wrote:

> Hi,
>
> the issue in #2 was reported by AI, but I concluded that we should do
> this properly and always initialize the (compound) page / folio before
> setting the refcount to 1 and allowing for speculative references.
>
> Patches #3 and #4 are consistency cleanups, not fixes.
>
> This should likely go through page_alloc.git.

Is this going to be landed in 7.5-rc1? I think my PG_folio series should
build on top of them.

>
> I am not touching kho_init_folio(), which also sets the refcount before
> prep_compound_page() (but the refcount is likely already 1 from
> memblock), and callers that call page_rmappable_folio() after
> set_page_refcounted() (nothing relevant should care about that flag for
> now).
>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Chris Mason (1):
>       mm/compaction: call set_page_refcounted() after preparing the new page
>
> David Hildenbrand (Arm) (3):
>       mm: use release semantics in set_page_refcounted()
>       mm/page_alloc: call set_page_refcounted() after preparing the split pages
>       mm/memremap: call set_page_refcounted() after preparing the new page
>
>  mm/compaction.c | 2 +-
>  mm/internal.h   | 9 ++++++---
>  mm/memremap.c   | 4 ++--
>  mm/page_alloc.c | 3 +--
>  4 files changed, 10 insertions(+), 8 deletions(-)
> ---
> base-commit: 19eb226df2a55785b9234d086fc69673fe31e671
> change-id: 20261208-set_page_refcounted-1d37f721510b
>
> Best regards,
> --
> David Hildenbrand (Arm) <david@kernel.org>


Best Regards,
Yan, Zi

