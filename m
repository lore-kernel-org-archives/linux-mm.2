Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69F96606A332
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SUcQN6mM
Received: by kanga.kvack.org (Postfix)
	id 70F6F6B05B6; Mon, 30 Nov 2026 11:22:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E6E66B05B9; Mon, 30 Nov 2026 11:22:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D6696B05BA; Mon, 30 Nov 2026 11:22:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DCD046B05B6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:22:24 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7E60A160B1A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:22:24 +0000 (UTC)
X-FDA: 85492303008.02.64F200C
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013063.outbound.protection.outlook.com [40.93.201.63])
	by imf18.hostedemail.com (Postfix) with ESMTP id 8DDB41C0010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:22:21 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=SUcQN6mM;
	spf=pass (imf18.hostedemail.com: domain of ziy@nvidia.com designates 40.93.201.63 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796055741;
	b=ZK+dlOndsKEBVtho5iUhVJRmtizoGckZwthUiGF3Qr9GoZ85qAhx8Mawv+vgoHAvA7MrSL
	2TWKmlk7AX19M1IMFsDuLz31OljaRPme39ztpUwI+kLLYyEeIB74L3uRvg7kMg0bq3Dv0k
	rs111KKsJOdrilra6ZdF5YSWZGidMJk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796055741;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JGKp1iVBFozIkfNboa/nXKiMAuMvuyB4T0jVbRhsQlg=;
	b=jJWLYVmqyivlvg2yLwoXOCTKT9xC87SOEidc7yysg7HhRejl8xWfJMAnyEMSNonX8cp4Q6
	6o9+fvZM9M+ffyII+097Ju1cG6Ckm6kVXIrAIdRRUIh9Thtavk+HROZp3wDcnOQvwK3q4F
	iKvRl4v3g5KcDXZsEPyMaVqZe43QILc=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=SUcQN6mM;
	spf=pass (imf18.hostedemail.com: domain of ziy@nvidia.com designates 40.93.201.63 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PkwhsEX57nj+AJ5PIDtj2uAS5YEusy+BmA0oQgwlTIG9uuFBCbVRX+qmjgQP/pggCJNw+9LEjZt0PL/MgNTjCrMAWQ9rOFSOPvRgrFhZgvvB6N9yE9YSE2Y3MJaZxX87NV0l6IH1wy/Ymbqrh9Tlhgx2SsrSo6yk6tALNgtPvPJa445+GRZHyntPldp2BHcC54x5a0bNA1eYPH2QO5qtByFwWAWEAHHRsm7UHBmVvAx6SrsaSGD0+Qu276WBOe79OFFKm8pS7Cs7DWhvmvRulKrFm0RnotMs9/397itb/RGqMQxDgTd5T4kFILf30IqlhVd/4L6xZSn4c8zNucYfmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JGKp1iVBFozIkfNboa/nXKiMAuMvuyB4T0jVbRhsQlg=;
 b=sFcWoqB04g44lV7ErYvGCmHzJ8g6lQjZ2LGMzo56sBJFoCH2Gyl9UP9cqO62y1rsdRyR+EUmRyt8im/ykD5N1mv6pJp4W8G8+bDVSpNPEn3z3q3o6KHAA57mEdADkBI9jMjFnoYoOIxQ9N7+S1FvUKSxRjiGM9HmI8JWxxs2n6rAJAZznLO9ZSL36dpa7zAo5EA1eL8zpPVUh1IMPxh61DWAgZa+17qtNkcXZe9qHFbze1/LUJ7XpX9gvFv2LhNEMu+lHuW+hd3vC5KhXBwCSXdnupYTqV3SX0q1XaxDHTso2ccz72iSgPhncVX+z4uZT+RxhJf9dw6Mil8wEArdXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JGKp1iVBFozIkfNboa/nXKiMAuMvuyB4T0jVbRhsQlg=;
 b=SUcQN6mMFZpqeIomkBHWDY47wgwc2aLF4dyDHFe4ENeXAgOde5MOpooHm8HtUoyFkHUHUYnv4pPmPC1iLg5sXLzG0GsPMxrO/x7TA5ZkL3m24/n0Jic/daD+wgQ72/YAkPxaw/MijuD6GbrJiIP1v1cBkhxdw8sh2peNNXZTL/ZJkiD8RUQa7phwMb9yOmlyZv36EeQlDb4998udPto0dd9Mw+rqzRnpwoRyeUP5r7UoslN1c7oJaxA3EoREUQ8C32rIaYUNGhXp8GCo6OlhJhq9uAk3cijroQK5jR7UtdY8NMoKG0acQyecTnoTe1vNyDT+zcwMLg4tnbi0CkJXGA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS4PR12MB9706.namprd12.prod.outlook.com (2603:10b6:8:277::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:22:16 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:22:16 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Zhenwen Liang <zhenwenliang@google.com>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
Date: Mon, 30 Nov 2026 11:22:14 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <2C5ADC6A-7530-4A27-BFB4-F1F10C30707B@nvidia.com>
In-Reply-To: <aw2eTbXIkgot0Q14@gremlin>
References: <20261130125301.211855-1-zhenwenliang@google.com>
 <aw2eTbXIkgot0Q14@gremlin>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR22CA0020.namprd22.prod.outlook.com
 (2603:10b6:208:238::25) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS4PR12MB9706:EE_
X-MS-Office365-Filtering-Correlation-Id: e410f898-c945-426c-b478-08df4efe194a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|366016|376014|23010399003|4143699003|22082099003|18002099003|11063799006|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	74nT//xqhAs+/EXYHMoT0DVcPITjI9w2dPbjyrc6ohq8xfnv+ZcGROKqAxG5Qd5Ohoi5UNFntz4eXLSjoiJfgGgU0A2OnhxUm/5TTAr2ZvTq7pN/AbqVEeRQonjf25xr+fDqCto0KYjptr2XIv8lSQX54PTI7gp9YpHiGBk8pOug0o7xRQhChZTkm0N0xSbKlEatUQrvFQ/edvK0C4OtKwl4QyCTF/iQnUzE4KVLssVz42OtomrjFFiNTSq+Z9QpotwsVAz7JxKeFxNhnEpKLcACFR/GJrtRRoWfXLDMhbvWcBZSOyduVMJCl7K4pXt4CD0/kIu/mj6MkxvISrWasUvL696vzWdLq8/XNymCU03Np/j+Uh27tzcps2liQGWZZ0x+ZkFmbDBSUGWaAyPOYV5OknUcRw9oYqteNhUnDEWYL0hiyZ1CCMsHSp1tg4a765CqIm4iJLUatNggrQXpGVWsAPfwmL5rqARiAQ6kLojjrNiEdkIQPhm125AusnRKTgjn25DCf+bGTmXWr4kd8MAjPLsqxE4YT+YDkI6DTka4KT1aWdMMGmsj0SNms8mivv3zO0k5k9Zy+IvJXxpnZEYCv73mts9ZpOuh7UZAGnEDuhqY34kYJVNNCiOpZ9+ASb80VA5FkwftnHrIx+t2clme6aUddGcj6rsjL//m0ow=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(376014)(23010399003)(4143699003)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Sa8U0r0iWHdkusnn4iRchVehIR6zeHFVGueTDHetQAnSOWh7dH3tDP1ls3lz?=
 =?us-ascii?Q?WNDRr06W1IhrR+RDA5KW3qLqKpcjLYnL/yaYYv1TnNXs86Wp8g48HdgYwm1/?=
 =?us-ascii?Q?41un5l3gbSxk7r4GetF1SG5AU7dl28bZmmBXWSo1qfm3F/f9O71jC2FEYG32?=
 =?us-ascii?Q?01tSrtd3Wt7+JWzJPfBVGC6dZWXy7l9SJ4xafGys2UItkCbQxiXwtqOwtyQM?=
 =?us-ascii?Q?UhV/QGVYZlAlQCT6agoBQG7hrdu29nfVX5N/G3bkKNFUbHi6+lvLNvhtSjT1?=
 =?us-ascii?Q?trd2NmCbWcWl6YmGBg3gUmaw04ttARm93nJRdi5EVwcDYs6USHkUPk/19fCC?=
 =?us-ascii?Q?b7/xXdEPQsWnqaz7BttW4ak1Y17bQrZDdKh/6gw9TF5IcLjsOKzmY4rHqFkR?=
 =?us-ascii?Q?W34c04fvc6vnentZ73LvZjWBxu+WzrUyVtMe59YbWCk3JEVUCNzoLAtbLQ8v?=
 =?us-ascii?Q?B0+cExdkA0QFgDc5em7L9507AMFt79jSI/U1k95O0euw37/+lx2uxKHEkap0?=
 =?us-ascii?Q?dS6yqwkPdB/yr0VwurN1m8+lDLaKTwZ0wmv4o4bSQANSaG6SCT1Y1075+BbB?=
 =?us-ascii?Q?2W3zEPtyKIOqTD2Me+xhZkBeHS1gtXAPLpPYYDYK3sG9YySeS14JJExlBrLt?=
 =?us-ascii?Q?rFDH5ngpIkGMD8hD8TAVJfXCgDovsgwFpAKstrcE2SbL1DtOQGwG/UwrAjzK?=
 =?us-ascii?Q?BgvY/TF4XZiHBcAVWWG1cy9Pmp+ZOREnIP02bnOM+Z88HsJR4v47Udrau8gi?=
 =?us-ascii?Q?jzsRL9T5CKMSHOGzcBekWOPk92LY+dHPaooQ4alcI7Sre6vuJU4rZLlyK+2+?=
 =?us-ascii?Q?HSBNrnpIoP20adstiIFm3HvwlNRYIiyFnhfMfVZlCQZFODS1zabOHjpqf1u2?=
 =?us-ascii?Q?FQ0PzR7VcpdsBLRFUC5h8IOahXPKOtsnrvEcP5cTWzYQ925x73qQKKOcxI/0?=
 =?us-ascii?Q?gb2kMqO22HGDyqvPWMNYqGGu1wLNhxb2Mt7It7wf3PDigd57vMiAZUq2fOO/?=
 =?us-ascii?Q?+H+OABxZcCkKtkvYp+vY1El0i1iGvXt3j/5c0yfZnHrvN+Jg1tgdDaa/Stgc?=
 =?us-ascii?Q?+qcZp8QxxdlFA7ivu7mHz7gcSBhblARC+ygGYLjNc5CBkhOWx/P/ihn96XlY?=
 =?us-ascii?Q?t9ZZ277Jp3OUNKhhhZh8KqCUMNQE/H2I0BkLdBJuihBP0SGftcJltT7fDE03?=
 =?us-ascii?Q?GJzrveXdqxdnbizRxi1utqv9Uar+8VKb9V1E23ipalUTntL+Qlr2beVIfWkI?=
 =?us-ascii?Q?bq0VExhCAsW8qSkQ0wAVvpj6pEjpVcKMI8NzbXRuVPARSWMFkdM5Js3kYy15?=
 =?us-ascii?Q?HukPgys8H7/g9MOBsfXMa+OpcYnp05L9pjmL7vaar5E1L6BEeV8n8egocDDf?=
 =?us-ascii?Q?yBagoVWG3xcgU9/MXXA78yULx5rbU7UkboKMyoV5ZzIDP4XStYTRknu1B480?=
 =?us-ascii?Q?gBg4lhEtgFuhuWmzE6K32UPM+vFtknBBCpyLUUEGzVlChczAYrdjE1YvmLDg?=
 =?us-ascii?Q?yVIPDGnis4iHeSy2BjwSCTMYS6Fg+tCb5MOSq+UaKjQUayZhNNyvaHUBOLpR?=
 =?us-ascii?Q?V+czS596kuygtt07gns9jjOrUXyoo58MtG1pnJUWdQ+1xGBRekoZPEhDKZpH?=
 =?us-ascii?Q?AaIMBRIxoZ9ZzHu4FmuGIIJ9MBJ7UyRZoc9C21XfwtXfX2UYpqp6nrYI4cqL?=
 =?us-ascii?Q?Ud2Zf2XGC+7MALbEHkjdKYHD/YHqG3xBEhjTbGdFJkPgUhK1?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e410f898-c945-426c-b478-08df4efe194a
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:22:16.3764
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZMAl7270/2c66AP7zVPha0GWd5NzWnJFzj3DGiJBy9WLjV7pmns//6PwvesZSFPU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9706
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 8DDB41C0010
X-Stat-Signature: xeno5wc6dup5wcgbwarn5cfk6mxkm9z3
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796055741-278226
X-HE-Meta: U2FsdGVkX1/L0mkZpZQo7XLIEG6tij7OySTABSbh3Hc0kKrRMaaBTngqNZNgHACmOhEUzgfh1U71gRLkZBx3vgelv9jLoF4KkNDVFaIJiWG8M46THqQDIK50hmIlHjl5FYbbIdw32rsQbxEO3Ar73t6/uYj/q8THtujoLheW6hVybklEIGBZOM3bAqt2TTxzoN4vdxXE0BXUx55jesHuG8+QmeUguliDEAyjjTs9V7BA4eEdLbkNOwoAkUJshTFNj7jnZ+FZUhDO0aXgpPh4Lj3hjKKSDJ+xT09KF/6MWGvWvi6xdsK1nxZJjtHEhYD8qdZa0nrMHq1IQpE3G/cQgd+l4xnx1AX2T/bVclP/mJcnykw6SLrOw73bvl6FkKXbVRHd2LAHptziM5jmD8y/f+p23d083nxuHAFHFybzx+AaV4hxYt7AFd226iH8oefLGV0Fb7npm8kP7xABftQx1gkUBpzQed598Mi+DA0b0RXvA8drwptssMBCqEhOe/YCOJy/9TxXmjd7xZ6iLGeG4w+LpQ+9Tp8XXpoxeol/U8zxYTCUPVkb8uwAFNjeH9jYkBH74RQCUTlgs7YpyM7LvM69nYJPfoNUjHJmtOlCLErBve/ycDrIMZPrpcwvnNyV+G2V3OTdTQ0AQF7jKfRubj1p+H4+wkeETAS1rO7Tdz/mgE/IROHQFC5MUnNLSWomjEtH/pFYWJbX2sK8LPvbiDHZll01SFD5A1WKPnLXxANU4Ngd6zO9nEVo2tbHBh32viSPS+su16sgf7Xhb9Ad3j5Tkj8HCCHro7+hYvlrJ8d6RtTIstOmkPUfY8TTOwIQtEj8xAz5IdANgfMvfhkCI58ZsYEEScgwBl1brRauVXnBnYidchP7jMi5i6b8EqdcM0ukvVc314BWRT9WECJwCsRCoRb/Mn7jkZ9793vxoR6S5kqSZnCzPphciL5uJ7ywUYz73HuvcT++zfotRZ9
 k6qEZAtm
 M8M6w5CUW7/le1aWCDFROhKMpbdwRhx/OERDGAvti2RH7wDEc8tsld/D2ZM66ObZl98prFxD1Ks53QoyKnKBz1pdd4cKr4+jRmHcd6KoDxWu3EXjDTINBbDNi8TY+yjLbUnny6epy81R9N5VRWaXBGgR2LsnoE0MZRKiPAa+Andp0xCYiDT4a2alC2vGE8ONg5erY/HDQ68jhrAssaTL+1WQTyCnTZ5yohR0kY1Qz2De0Xo74wKdsKfIR0RBq45S9wJmHcuGkCvbhwmfT/Q9ZmnjRJs4y44Up9au1pjmYP2yFOAStlyf26q66ZDXsv5ywLnfAphLDXWu4/4b62UmNb0QQHW9MTGdQG8xHHLQh78fEI94Gqxr1ZF1GB9ejcoLrfWPYa5nDfJJPm004q6cN3SKkfQ6yMHymVMSGQmKm+xlTCdUluDdrwAFHyerq+7JnI4N6iMAPpIkk+sauZYsiurXnO+Fu5f7kZZgIvlMv9LB5YSfA6Mbg062ZH9m4tEXeo77Frr1M+K7MgMd8LRLolUzFolb1qkN4PgbXAkqTIVfeKw5KHCA71Ly5FComo6Y7HTIof18aQ3ncr+kPmXzLeEOeC65wF5HPdOMbfN7DjAAgCH7GuFOU2iYxR1Q/jUU4KlAMW008+6lo4MNsUFJSnqxTBv++0bpqvwCMJG986+JeqmDZ/agEFt1TAw67ZtOPBArOYdMeC62uU9Mdq2e0Ap5Z1XuvkG+KS/4sZNQjxfmIu8A/irScuw+jP3BCL0ZJd7Fwy+ar2kDhp33CcAWMfHeFcg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30 Nov 2026, at 11:06, Lorenzo Stoakes (ARM) wrote:

> On Mon, Nov 30, 2026 at 12:53:01PM +0000, Zhenwen Liang wrote:
>> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=3Dn, mm_get_huge_zero_folio() t=
ests
>> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
>> huge_zero_folio, ordered only by a control dependency. A reader can se=
e
>> the flag set by another thread of the same mm and still load NULL; the=

>> fault then falls back to a normal page. Add mm_flags_test_acquire() an=
d
>> use it for this test; it pairs with the full barrier of
>> mm_flags_test_and_set().
>>
>> Compile-tested only.
>>
>> The problem was found, and this patch prepared, with the help of a
>> formal analysis tool we are developing that uses AI assistance; I have=

>> reviewed the analysis and the patch.
>>
>> Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic cou=
nter")
>> Cc: Lorenzo Stoakes <ljs@kernel.org>
>> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
>
> Little annoyed to have wasted my time replying to v2 only to see there'=
s a v3
> already, and also already taken, but anyway.
>
> FWIW:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
>> ---
>> v3: Use an acquire bit test instead of smp_rmb() (Baolin Wang, David
>>     Hildenbrand); document the pairing barrier (David Hildenbrand, Zi =
Yan).
>>     Dropped Zi Yan's Reviewed-by because the code changed.
>> v2: https://lore.kernel.org/r/20261129125223.1182465-1-zhenwenliang@go=
ogle.com/
>>
>>  include/linux/mm.h | 5 +++++
>>  mm/huge_memory.c   | 6 +++++-
>>  2 files changed, 10 insertions(+), 1 deletion(-)
>>

<snip>

>>  static inline bool mm_flags_test_and_set(int flag, struct mm_struct *=
mm)
>>  {
>>  	return test_and_set_bit(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags)=
);
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index d065b26a94df..139471a861ed 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -395,7 +395,11 @@ static void __init huge_zero_shrinker_exit(void)
>>
>>  struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
>>  {
>> -	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
>> +	/*
>> +	 * Paired with the full barrier of mm_flags_test_and_set().
>> +	 * The flag implies huge_zero_folio is visible.
>
> This line seems redundant. But not the end of the world given it's take=
n
> already...

I suggested it because when I looked at v2, it is not straightforward
to me why pairing smp_rmb() with mm_flags_test_and_set() would work
until I read get_huge_zero_folio(). Then I wonder why not atomically
read huge_zero_refcount to achieve the same effect, but that is
a costly global read. I just want to save another round of reasoning
when I see the code next time. :)

>
>> +	 */
>> +	if (mm_flags_test_acquire(MMF_HUGE_ZERO_FOLIO, mm))
>>  		return READ_ONCE(huge_zero_folio);
>>
>>  	if (!get_huge_zero_folio())
>> --
>> 2.56.1.839.g22a8290db9-goog
>>
>
> --
> Cheers, Lorenzo


Best Regards,
Yan, Zi

