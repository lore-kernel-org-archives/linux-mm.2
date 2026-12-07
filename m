Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEC2A606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iTRsvawZ
Received: by kanga.kvack.org (Postfix)
	id EA1126B05B5; Mon,  7 Dec 2026 13:39:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E784F6B05B7; Mon,  7 Dec 2026 13:39:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D8E3A6B05B8; Mon,  7 Dec 2026 13:39:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B1A796B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:39:51 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A33D640AD8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:39:47 +0000 (UTC)
X-FDA: 85518050814.06.B888294
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012036.outbound.protection.outlook.com [52.101.53.36])
	by imf12.hostedemail.com (Postfix) with ESMTP id B718A40012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:39:44 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=iTRsvawZ;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796668785;
	b=cGM7Nnnuw4jwcJRZY98M1dzCIru49AzgrGfj75UpXY8ILn86P2jR4LSSZS9c/3Sb72Hlmo
	0TVoMFhcKHsIJtIhQRYroOT+9OJ9dVYAeObGZ/ajyaPEVuFDBCQGUEpHH7y1j34JGnf+Z0
	De0sQKbWe7HF1r1BxzXimgvgBAn+s7o=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796668785;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p802kb51+xlyvcgQPSZEUBsZHUnDJPMHbtRf3aZbfS0=;
	b=YA9U+tBP3MJo7UqGZH6TLX8mf//n1cCnDBz64TeCHDYkHoiglcnZ5IbuwFRTvrLLSLTJ/w
	Li1Lt93c4NYX4BhNz5F1pi+Xh3/pXz0x30omR1DT0BCOBtoooVsrX1hA8y0ZQtu0DFYHfm
	4QszPNfa1FUjUK5kv6HvULTifZvzRCM=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=iTRsvawZ;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.36 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DkhlL/NkJU08UAN7kq+SDhnxnkJyswnMprGB/U01ZPdoiswfnMxHtIlHPnKPLugHx5wwVOW50JKsjxINOv1YFv+XYhi4KoH7hIk0IIiG+m0e6F9UxR5vEyoFDkbOWgpmmjqgahKJi6/qFR83nrWbduus0yCIfw1kBy9o1dQT0RWka2uBFyl7HrB6S7Lby+NbMeSLkdJ+SfSeo1tG18JV5QKGeCTnIJdMvhhzGTGih5kEpLxWsR9DaS8Z2ijZXPcs4ikaZ3WDe54Ch0u0ITXvWAS1b6+aUKT3ZFSI/zu/POtnLwDVOYWOEUPL3VbSw6j2Vq7DrNCPTGVeiHykR01HFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p802kb51+xlyvcgQPSZEUBsZHUnDJPMHbtRf3aZbfS0=;
 b=TNb3TBwRDqSkTCyOHB/b5HM5X//+W1KaqbMdzGWf99RjacAtwhc0S5uke3rBHLKCepUk5GpmjjVNi8iT+1TQWH0x6t/TSmjfTNsYc7lLDmAxeKeCHzhUm26GoSJLUczGojzyToXlf2brigdCgOnftdkmAgt5tltArRmwmI0e8mgqqhijX6N8UnwxBrMgyjLGgxaoFs5YR/5iimDfeHvFdXcYFLTXP7cIZJVcqKZ1CivWT2MeTrkd6SLxX+KPoDq4pzhj9gYMeDh5jPKJqMfoQkH8K2QdzbT4DUUQhrhO5sim19ot6NzPh2hlgMj35tOHHtVxWKQLdLD1ZW6KT4iRVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p802kb51+xlyvcgQPSZEUBsZHUnDJPMHbtRf3aZbfS0=;
 b=iTRsvawZKBDtYaiT5KX+v6pMiDdawZFIKbEVLbLeH3R2hUGwpIzurzrHxhjLOzO8+SSDs+7YS4vc55juMUsr9UnX6IHewPSU/ZhQ4deGhsvq8OC7mHruwvNcD4f3fBNQ4nvRZzdHkZO4pAb8poFeXNSsAGMiWo4sJbOOZYyiIaPwRuqMiCANH+4qYLq9kw+0pJ/JaiftEhuG0Bz+IeJX6yk8CJJXLOXijeJw69NEcsvohKNTZ7saBlS5xvIIQkHDpfmjBMMj72jYS95NZF6mpbsU86EcTEcD6jcgX3bEw2jpTUbx28NCWBgOTjQU/sVF6laLqZFlC8W6jbkFq7OKEw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA1PR12MB6948.namprd12.prod.outlook.com (2603:10b6:806:24f::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:39:35 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:39:35 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Kyle Zeng <kylebot@openai.com>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v2 7/9] mm/huge_memory: avoid transient none PMDs during
 lazyfree reclaim
Date: Mon, 07 Dec 2026 13:39:33 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <1860F856-F780-478E-8BEF-D1B3C4058A1C@nvidia.com>
In-Reply-To: <axK4JpigOca73bxS@gremlin>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-7-3d4c746e8839@nvidia.com>
 <axK4JpigOca73bxS@gremlin>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR05CA0038.namprd05.prod.outlook.com
 (2603:10b6:208:236::7) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA1PR12MB6948:EE_
X-MS-Office365-Filtering-Correlation-Id: 76b5779c-1f03-439c-d794-08df549170e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	LBjfQ8lhbun7ECdbGWxXKWtDv2OGbIbUHfvZR99VjPwJ1Q9o54ilC5b1Wo+hsuU+awiVvd1bhqdIzFzf+JOyQQ9Yw7W4t8xM0Tiarm78c+Zn1ZgdEFNLqiaLaoC3ohtkke+25aeR7/O3L6gB/K36/Qh5I9ArD7PALKQbKZiVX/VoD661gk5MTi4JaVNq1QIK/0VqUmfhhtuvOyo8zgWNAMzgmYQU1/yUJuKlzU/S2bVNTwByV2c0gzkaXS6kVQ5HT0HuaJ4Z8bjukVzMBPCLy1FicL2EgvQ2dTFUnd3f/NCPCGmSVi+xUpMTwlC5VWco1MpAEYT6/CJq25G7TNYwV7HO8vYLKHsPhsv+pIZUd+SigZOCylbFY+ll8hS3e7riBH1jcrHyJRnHT4crOn03hj5YLNMTy36zBUfzl6EPLjFUtBW9ChMMokYeIBta2mh/IXNOkg14//5aSRFexB+3PCCMEAPM7QIILOixtfrrcfRKrrrw828mGVvONBnXP9Tt09lN8oDNYNS5L8prxfE0H3SFRjo/n+t7qWiOYWvGEEPmxoK1sWROtzgh3oI2xRdzaHJJgagKbuQGhJ2I91clqPMm2z01GM+EatJrVjTjrXjbIruNG0hGhUE+a/jED2Y7CRANmmE567s50J7GypwJHaaeTnjn/Y37QYfP2hg7Myw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IDBXYZ3IC6TTrvapXR9ANcE/elIgxXMZ7T7vLAhMhyMbtxo33n9rUF2Zv4eP?=
 =?us-ascii?Q?eCC+espW64JspJHeUd56ztZzBRvDgngVXojN6/Rs58oos8J6hn3+b6D7wNjS?=
 =?us-ascii?Q?LYqqF6imakzCT1cXeNhf4OuRcFCjTomNAk+mePooVgPNAuZDu02TcolqoWGW?=
 =?us-ascii?Q?SDOl+lQkmCWId2WBZvRnhOWZWG6gk6BlBO6CfZrQ8UGMXJt6+triH/Ft9kzQ?=
 =?us-ascii?Q?H+ySYVLXsbPrE/alqX3/g9A+EXSZWqOa5Y+2xZo86o7Dbffp+QxnG4DleHsp?=
 =?us-ascii?Q?6esmIcWfZ0PUxUAwEZ+hlBXEEpwqyUNx/46ypJBMAqIqjlY1nEIVW7C66baH?=
 =?us-ascii?Q?GCeS14ftKNvzW3xagRKRNMZsQdat1NDmm6TrX7gXtEUIO9mKmqQuJ41q7ZS4?=
 =?us-ascii?Q?XzaKKQLQ9r5Lr8fI4Z14Jjpjts/gzvzJSoA07UTPpL/igP9ydyDQ71jXz+iW?=
 =?us-ascii?Q?iBjrefTcnrqU3Bl9I+tkHJ4p7Ou3z+nV+Bjg+rlsQkeOKyiwJFjo62XnvT9h?=
 =?us-ascii?Q?5ydLW3p8uGB0prmQFarNW2M3Aq+SwQeFET36k1idXpj5zRqqD8tlCWvDRmhM?=
 =?us-ascii?Q?aNIe6omusZP5JMT9DOt187Jjyj+6CyTcVmrWznVOykwbDAtexUAjRBGd78ps?=
 =?us-ascii?Q?iLT8T4DrAqycn8/MhfDdD+4O+PDGy2OHp8ToN7FytklwjbDGpN/KH0EkqLrg?=
 =?us-ascii?Q?ZtgiGx4Xi+8G4rIligut9BLpYBuziu6Ac+6gS0NqudQ3BM3QFV4KyDhcAEp5?=
 =?us-ascii?Q?T8zhv7DTy+36XNzKCQRkNFp24rqZ5klrurH+dZo0nAO/FLGy1blnNll0bJ/9?=
 =?us-ascii?Q?XlggNchBbHjc0PyXqeeyb5Alh2OCs0wMhLb8oW4RIBGDGpq9uNieZ3AsEVSc?=
 =?us-ascii?Q?MQhPUr3GcQW/HxPKo3n0Vs+eSbvRsC/QOhg48XbMXWPYPL6LT4HUSgObtioL?=
 =?us-ascii?Q?S6+YLdrrPFXhdt6JeqkGbdlw1iQhMNP/H9vQ0yo3ZhN362v2gWJ5UadymX2/?=
 =?us-ascii?Q?j0VBHimWSUhpEhnpaytCNFQyDZCB90OjSXBiYRnjrHfcgyz72eUetxj4jcdM?=
 =?us-ascii?Q?IZ2sKTevgd9j8Qh2OGckNo+LvKGDICUMHt9ZqiBBlQs98UArdWqOYRmdYAac?=
 =?us-ascii?Q?zj0eNsCJ+H08qI7o0gcFvMtreZz/qihREzMaYrDLtyAxQUR+4wJFhFK1HokN?=
 =?us-ascii?Q?pynWUMDVNbWcbF75BRPXk/+n4zeIxKBmX8AbeSbrJpAyIwkPvSZYls8NttPs?=
 =?us-ascii?Q?j/zHzAz9Es9MqNo00QgYkPrHZIaYoxjUemNNrtQhFyOnE7mYxhvoDbcaffJh?=
 =?us-ascii?Q?Ld/UsTU6mpM6QltW+OVaGQg7Nmt/wuof3xRHCUP8nqJFQ0pOoK40whSp//5F?=
 =?us-ascii?Q?gAJqKGBh04boGJYd5enNfNRLyBUT6spnkpqJwjBDB5T4Fu5DK8l6onevxnzy?=
 =?us-ascii?Q?D/+H8fnmrhfyclefJrT9k530A6T+M9EFnlygNQA7K1WroXk4OX/xsZ/TYK1l?=
 =?us-ascii?Q?9HSUN3McxkmJT3T4nZ031Q3Gb9Vs+a5y7pCAJ9WO/1CnWno1S+HPFqFMV7iK?=
 =?us-ascii?Q?D+JgJRoQhINB+lWfE6ip1DYy9IbUhFpW1xqvWJu/MpfkYXw4u96/FZQkXyL1?=
 =?us-ascii?Q?SeX7Xij1UqvPwLccQ+MAKorIXdAGPiok9CbNu16Y7RcR6tO9PKPN+VrZnyFp?=
 =?us-ascii?Q?kmgdCYyjESRAmQ/QEuprIa49xIkrwdmROR8KNFiAK2zy9ohw?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76b5779c-1f03-439c-d794-08df549170e8
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:39:35.3939
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eyvqC12Ue3TgVQKKehBdCfWBV75sS/maZBKh/dp9JZamoG5e0vNkXKBwGRTBjRKZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6948
X-Stat-Signature: t37onpnd7sinehfmqxqs9b7nr18z5wj9
X-Rspam-User:
X-Rspamd-Queue-Id: B718A40012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796668784-796585
X-HE-Meta: U2FsdGVkX1/LVenn0fZBHZlzRD1SrEEbB53bQEHmDOSY2XncmZHDHmS18NEaDWScUzJFDCv56cQDbLaVf/ecmqbSUXlxOk08VOkxwFRVulrzn4l7DaD4rFVL5ksDR3MrAAmsOPBlWZI1fp9gk1ZwdnZtp/2ZD3tRn0s+2RFSV0hDBJbNfE2gORNT49EuQnkOWdJ5QSFNB8R6I25u2frryeoovYGTQc2APHxee/tyaG/c3MkG/emcVKrk/trjYd/RJHvKOx02oInt1jVLl/0QcYF1CBvAHKfgLpIOxFQ4BRDezozxhsghvaBKa7KGK10Q3n0XVV+pUFoJblXKtdxoMzNfVDLpxPr4BmVsUzVmOMDTKLKTO2lNCZ/rGe9Nzo8MUbrNO8pXpqQ69xX9BDUcgGdiwmGrtHUF/q+oMgsdK2UkyNFZRj9rGnXTAiQx/MUpE3rqPVTDaEo0pnX+R9oQqJ0liQga/AOgIghk78qcSW4aIYNxLurXyPOX+EUH7isQx79YZfDTnQJRgus6HUESJTRE205pXS5AYjow2dYpZ5TVT8UmW2YkKmthpgdgpO4B+xwBpKq7Bfu+GvF0V2sBHrVjeKPr9msTH5COE+VVNDTsGVN47vNFSt5xgWwMxO4Lvmo6FPG1ZfuALIDus5CUkQOPOkJuszPMvXekhELjPmkUW5O8j2DXI/98xJA5/DcLDJaBhnD987acYvjFl35DVfzuwoWPJZYaPLzh1vN6zo3+wkHMtUMBX/Fthksr+9zMEbP66C8P+Er4qsp+CiMSVdMNCCkZR/3qjaRdGboaVpmzgYw+OtHGHZtQH9m/tZkG3ICqIjv4zTtO49Suh82LhVhXJ2EJNeXJmp6HvkgZ0Jiv/0jHSouQNB2gSOJ9UC4ynfrSgWRRiPMp3CRFQe3TVof0i6wszT4B9SYEor8IHuRSStzT0ZkDN2m8415LRPaTpxp3Q6oE8/SxjHgYRo0
 msIdtbjB
 B8BEW0HSrRWkLGQfSdTIoUw1Boc6Iu4CP3r6eAT1aWdvBW55Jy3XuvMVdksoDBTTGA2tc7bSoh2hfsfnt4Au3ZNBMB90+C9EVtisVyMfxE0Z7sgRMvdzcT5VpQNWQcF99sei/uHx1XNelSzNBEFBjem0x8zyEXWfGUfq1kQgk5jnUJeX3Ai8dxt8Xbzc2f1I2jbmwUuWMHNE8bhinfhVIU/daxI9P2swp6beYvU5EiYVPNin8UK0tVcNSwdhloEFNmsoU/VoI3b729i8Mjttr30vaqHn2nSFv1izVOu27pIgeNUvN+3lLWXXYA1TBIXrCVu4AyMDfe6FyTtvyHkAsQBtQoNP7BVET7N01mSDaXLJZ6xThbKtX1JKivnPVpIW1iA7ULPbdy80zIORSxqHDkpVtoFkjuITOrnsQ69i3HlvrTI1iuDSrp+/OK4SonRt+6LDvEEP+aantY3/cYa2JAlS8egI5pvcc5IvBcIK6lN3dv8tYHTkwnN3rNlK0uCYhtExDabIy6bBCBRit3Bx89jPW2KGAb/0N3vJz5vtNnAEsSQ/EZX0Ya0mlDB9My9ePFEVlnNQOKKYQ58rKOEkmg8fKPiqGe0tzbAeuyoIUTxgGDM+rLx1aA5vuh97GNHtz+vLBBpoMZGQMlNFZXl0jRijr+GHEOpd07Xz03i1azkhTADCUKkG/7sYc1Ve6XdWjIC+U+Zr5RQ2tZtPWGPRS3AxTo38rfc5ift2MH6Yh5TXr5vjCED5JKupNWY1mqG+NTKxEo9A18l6jpXJ0By3L/8gCb33EmOLjYZDJFFTC2Ar6XLK9asTrdxbn6SuzFExV3BKXtn9akP7YKt0BWPt35kT16oMjzbnlyCGA0k1U5EpK+WgFqkyk9MXi0SJ3yAphHRbzTw85har/uIMBYYJ9opxCR3UbbQYAMCgttcTI0vM1/Io5Y859Q2ViiwVjRJk/IBHUA1YViFEZtcwk8Y8Vc5Rl3jJ1
 dNWO65n3
 inhWNq58n2lXHK/LCJzq27Ff9FWnvTVmQZ7lCCy1M+5HVPofqGA9qHJtQ8fLRkj90fVClnr4Q3+PY30K8sqIAkDAl1URf0+bwQV/Yoi7vl8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4 Dec 2026, at 8:23, Lorenzo Stoakes (ARM) wrote:

> On Thu, Dec 03, 2026 at 11:17:55PM -0500, Zi Yan wrote:
>> From: Kyle Zeng <kylebot@openai.com>
>>
>> __discard_anon_folio_pmd_locked() clears and flushes a huge PMD before=

>> checking whether the folio can be discarded. If the folio was redirtie=
d
>> or has unexpected references, it restores the original PMD. Reclaim ho=
lds
>> the PMD lock and the anon_vma read lock, but not the owning mmap_lock.=

>>
>> Both zap_pmd_range() and mremap's get_old_pmd() can skip a none PMD
>> without taking its lock. A concurrent munmap() or whole-VMA
>> MREMAP_DONTUNMAP can therefore miss the PMD and later unlink the sourc=
e
>> VMA from its anon_vma, leaving a restored mapping behind. The anon_vma=

>> write lock taken by unlink_anon_vmas() waits for reclaim to finish, bu=
t
>> does not repeat the skipped page-table walk. Once the remaining VMA
>> links are removed, the folio's positive mapcount no longer guarantees =
a
>> live anon_vma. Racing lazyfree reclaim against MREMAP_DONTUNMAP as an
>> unprivileged user reproduces a KASAN use-after-free in
>> folio_lock_anon_vma_read().
>
> As usual, have to say that MREMAP_DONTUNMAP was probably a mistake :))

;)

>
>>
>> Use pmdp_invalidate() to keep a recognizable, non-none huge PMD while
>> the discard can still fail. Concurrent unmap and move operations then
>> have to synchronize on the PMD lock instead of skipping the mapping.
>> Clear the invalidated PMD only after the dirty and reference checks ha=
ve
>> succeeded, before removing the rmap and withdrawing the deposited page=

>> table. The full invalidation retains the TLB flush required for the
>> dirty and GUP-fast checks.
>>
>> Signed-off-by: Kyle Zeng <kylebot@openai.com>
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>
> LGTM so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
>> To: Andrew Morton <akpm@linux-foundation.org>
>> To: David Hildenbrand <david@kernel.org>
>> To: Lance Yang <lance.yang@linux.dev>
>> Cc: Zi Yan <ziy@nvidia.com>
>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>> Cc: "Liam R. Howlett" <liam@infradead.org>
>> Cc: Nico Pache <nico.pache@linux.dev>
>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>> Cc: Dev Jain <dev.jain@arm.com>
>> Cc: Barry Song <baohua@kernel.org>
>> Cc: Usama Arif <usama.arif@linux.dev>
>> Cc: Kiryl Shutsemau <kas@kernel.org>
>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>> Cc: John Hubbard <jhubbard@nvidia.com>
>> Cc: Peter Xu <peterx@redhat.com>
>> Cc: linux-mm@kvack.org
>> Cc: linux-kernel@vger.kernel.org
>> ---
>>  mm/huge_memory.c | 5 +++--
>>  1 file changed, 3 insertions(+), 2 deletions(-)
>>
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 716bcf6873656..72322bb86ff4f 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -3660,11 +3660,11 @@ static bool __discard_anon_folio_pmd_locked(st=
ruct vm_area_struct *vma,
>>  		return false;
>>  	}
>>
>> -	orig_pmd =3D pmdp_huge_clear_flush(vma, addr, pmdp);
>> +	orig_pmd =3D pmdp_invalidate(vma, addr, pmdp);
>>
>>  	/*
>>  	 * Syncing against concurrent GUP-fast:
>> -	 * - clear PMD; barrier; read refcount
>> +	 * - invalidate PMD; barrier; read refcount
>>  	 * - inc refcount; barrier; read PMD
>>  	 */
>
> Similar to comment on other patch, could we have a 'paired with' and
> ref. to the GUP-fast function to keep with memory barrier convention? I=

> think in try_grab_folio_fast().

Will add it.

>
>>  	smp_mb();
>> @@ -3699,6 +3699,7 @@ static bool __discard_anon_folio_pmd_locked(stru=
ct vm_area_struct *vma,
>>  		return false;
>>  	}
>>
>> +	pmdp_huge_get_and_clear(mm, addr, pmdp);
>>  	folio_remove_rmap_pmd(folio, pmd_page(orig_pmd), vma);
>>  	zap_deposited_table(mm, pmdp);
>>  	add_mm_counter(mm, MM_ANONPAGES, -HPAGE_PMD_NR);
>>
>> --
>> 2.53.0
>>
>
> --
> Cheers, Lorenzo


Best Regards,
Yan, Zi

