Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30F47606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d1dZOYWb
Received: by kanga.kvack.org (Postfix)
	id 50DE56B08E0; Thu, 10 Dec 2026 12:19:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BE3D6B08E1; Thu, 10 Dec 2026 12:19:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 384856B08E2; Thu, 10 Dec 2026 12:19:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 038E76B08E0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:19:39 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BBEDF1A0784
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:19:38 +0000 (UTC)
X-FDA: 85528735236.16.1043595
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010071.outbound.protection.outlook.com [52.101.46.71])
	by imf14.hostedemail.com (Postfix) with ESMTP id B5B25100011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:19:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=d1dZOYWb;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf14.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.71 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796923176;
	b=snCgKZsItQNwzacZaXAHUe0aKxKBK/rm9hb8nn2zKcVMf+NGn0gGYe3VrdoKUFMhvH7pSh
	MTg8P6P2yfuwA8NOzE39yd0AvcdMwOxb2frH9OBf/pi4z/GAJQlQQEwLZem+nsoWiC2OOT
	IIEWBx2VzpbSOdny33XXCrIlRAwPVQQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796923176;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MYvgQrwTfWgA4Z7l3R2il5eKc3bQ3SwXm0/I/4xddTI=;
	b=12PpeTQXM3lpGy8b/IL7uYmDDbg9PlogNbtypjS9OLWMuRUUrIqSZviTt0yyrmzfzEF6kN
	eJZcestNoi8ySUlzXqW2ytKfSwKYJ1Sy5f/KRFB+YVTNPs7yuTY9T0CFMhkfxf08yjL8pZ
	uvmcRIBx7IahA0D0WLeXXvWbGjMjSgQ=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=d1dZOYWb;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf14.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.71 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u26MbrHIFvR5TbBLtbao7j7mzC3rWmdcd2k9WQesxXJAmyLS+rydab5zt8pJHojVurSRZ2rkmQmpk2/6AiBFv2obg2bNqzeKUJUpUFjFHdPeReaMxhvqeLwQK/VIstcKjXnM2qeApV/UYhCA5LeUbuHmw8bTABNpf4r0IBpaRv05bPudJF85+MtDL6nB21bT6Vdu0LJ8cIG3/jh5M/5r5UzP9tKSlbqXT2ccwf8A0Rf3t0H3w4OpyBSwg7L36aXNRK9MYNc9/2qdktblPt8Htds7PHWvPGS6PeZ6sSH9uR2RmZsDwttx2XskivqY5XImHPvcVagikHz5i7wDRgHdUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MYvgQrwTfWgA4Z7l3R2il5eKc3bQ3SwXm0/I/4xddTI=;
 b=HurQy+DRYwz2Z8YNQ7gcM+b7o2hHacuq4wsQiEzscuw9Lg1UtPPLvAT0XaRzlE+b6nGsBuePxF63UVn8EqaiOEfsuEYN6tDmY2CbR3qJTV48xBBge/a/sfK3SXyoJNaDSBd8FfACSS3gl4ZxSPRfEg6uBMEIje2NB8D78p6A0mY5IRcuOiqOWpDkyyUsrbZrs5ipVGxMymFuSDmg4A3WZzUFruHxaxHDKvIdEO47Jh+b4VWMEeJ0nwo5FJlAZ8qYN3MF1TWe4UA6AtWb2vcJdnkWSDvnLP3X3GRUum84WUbKMM2dEFHMV+NPWqcWdZvXLFhXuWBCGZ37UMff2feyEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MYvgQrwTfWgA4Z7l3R2il5eKc3bQ3SwXm0/I/4xddTI=;
 b=d1dZOYWbwfEFQimRoEuAJdbKfYCk8+nXRqjJE4SjiwwTdopX76ESUiXyfHXiD6PtLK/A6rv57rasXsAmUxwM8jhCet5x9sL4LNdgsiRvyO8TPD3joh7XsowON4yndQ8Mq6P0IPoVvDAQnUpURN9UA1dLSCDsvi9NU5n0ynSdyL7o45Vga8IUtSfqL+X+Rs/vdBEs12GmQh9q/d0duJuokaIjifW5eDlQGZSSc5gGWhzIznoK+oKU18onxMpTEUALHTK0tEeCToML2wSbBC6lsW+u6nk7mUjqfm/ErgxL3bpT9dB8VcBfx/uWFSgop+O1/xwFUUvzeyNgv2z6emEPeQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB8474.namprd12.prod.outlook.com (2603:10b6:8:181::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 17:19:23 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 17:19:23 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:19:21 -0500
Message-Id: <DNH83K426X9I.33KS6PN9IK5VO@nvidia.com>
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, "Ying Huang"
 <ying.huang@linux.alibaba.com>, "Dave Hansen"
 <dave.hansen@linux.intel.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Gregory Price" <gourry@gourry.net>,
 "Rakie Kim" <rakie.kim@sk.com>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>,
 "Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>,
 <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <kernel-team@meta.com>
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <065F777D-EA6E-4583-A673-00F562584988@nvidia.com>
 <20261210163132.3155944-18-joshua.hahnjy@gmail.com>
In-Reply-To: <20261210163132.3155944-18-joshua.hahnjy@gmail.com>
X-ClientProxiedBy: YQBPR0101CA0148.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:e::21) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB8474:EE_
X-MS-Office365-Filtering-Correlation-Id: 9cda8364-7bcb-4c40-0108-08df56e1bbc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|4143699003|11063799006|5023799004|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	PJynOXqZjO1bhnUnV+MFQJERpNwTKVbALb8BJI8C+So0v/8RnfTlnVHeAzwD56x+BcQdIeImfaxEFnGdCofq75wH4eHuAeuAhk/QJ4lsbyh9yNHVNxtG9ZoaWt1fjMg7v6Ka0+D69cRUvVUz3brGpjbazxY2kdQWUAcH0p/HgVKrps5Vu3X5EHLYPpwPi1CgxA0W5iq19fmXe0q0J805h70o0aE5mK3FzACUn65Jr2Y84zZD5BBmdBALmypz85k5eCe6HWBYQ4kntuCEyyMamsbtWbjN7JPp4RaKs2AJouoDWwsEiSKt59QTHbj/uNxnZcADXpl6smy3w7H9RKhalsG/t8QECvSBVtUtMsGRfAQ2EOXuzvUPo4haxFxGoMDXC/V2Jzxt5jBltyDxiIV8Q/27y/T8OH8im+l77PR432qfKotXCDQB2NpaKbEMZkDVSCE7rmkcq0+dir0WRbxD8ONnNCh8gsgIK/ILwwUNklSy/DDMVH5RQSPLVjJJOfstq21pWaEC+bIvdNSe3vtU6KclnObL6HC5EH+w6+uWS4ioRK/P0J0AW2oBZVeNusQKsFEVKe/Kj9nrUTFusBhg81usBfdJMxD6I+4jAwi/1axN2BRDm5KzroY57YToaLTj1Mdm/5b+8aqz5OZgh9NFWseg8EOVuuF2keaaeS/qOTc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(4143699003)(11063799006)(5023799004)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RjB4WmN4VU50R1MwQytnL3FxYW1BMTVoM1ZSbTYza3hFRjhZUXNpd3ZtQ3RL?=
 =?utf-8?B?cnR4K2VhemxjeVNwSnZ0aGRjY3JwelhUWkxGK29GRTM0d01jZmlWcGRXQ20x?=
 =?utf-8?B?bU8vOFI4Qm00YWNqRS9FUlNpNytBT0xobkp5RjM0aTQxKzdzUVlBZnFtdktq?=
 =?utf-8?B?WERxRy9CV0J0M1paU000alNaZ2s5bjVLRFNWRG05U0xPUXh2RU1Na1RXUkE5?=
 =?utf-8?B?dHY1L1Arb0t1ek9UT0U0SS9sQk4zSWJZbWdEbm4rVVQ2Tkp4MmhOSlJ1S2ln?=
 =?utf-8?B?NldFOHZOLzQweXZtNnZ0V1ZoNFJHUTUrY0tWbTNDZ0YxMlpUWFB3NS9GYlh1?=
 =?utf-8?B?ekRHNjZXNnlVZmhrTFVuc2N6eUVuanFoWDlEVmhRMndVcXQzMVN3bDNzME9Q?=
 =?utf-8?B?d2cxYlRJWnhmY252cmJta21IOVRnYTk5Y21vYkxDUFhMWi9CZDZ3UjF5Umxi?=
 =?utf-8?B?OXhRRmhIdHVGK1lzRUtWa2Fyc3o3QkNvZ091NnlVUXBJZ0t5VU5rUlg4QlFt?=
 =?utf-8?B?eHovMjVQUVR6RTlqcU1xRTFPbktRemZJTWtLeVVyd3B5U0Vza3JFRzFpb2RK?=
 =?utf-8?B?S1A2TThlc0xJcXJ1U3JoSThpRmd0MVBjMC9Rd0ZRa3VoaEk2cFRIQ2FZU0h3?=
 =?utf-8?B?TkJHcDVPK1IrQUY3RzIyL3ZOZ0NvS3FVRFJwNy9xenFzK2VlM1FHU2NETUcv?=
 =?utf-8?B?L2o3dW92VTZLVWsyZk43aFEzc2RNaHByZHlQTnRtV0xsOUtDbTFMMXFlaXJB?=
 =?utf-8?B?TmtCTTcvVnV1ZHg5MVpsSy9wTGRVYWNpckJqVFpLTlVMdG5odlo4bElua0Rs?=
 =?utf-8?B?S2tOaEJSWUljZHM2UkFqcmw5YW1uVTBpYUxTYm9tdDBOeG10NjNOWncrL2tD?=
 =?utf-8?B?MDJaWC9lNFBnTEd1QW9UdUhYYWpteDgvNzUvQWhNQi9qTklkL2ZzTnFKdlNx?=
 =?utf-8?B?b2ZjNWpWSGp3V2tIR2FGOTYvM3R1a1VCNThBV1psTThtVUxnMVFZNnpWaGRH?=
 =?utf-8?B?cU1YcDdsNzNzRVZmMHp5TWh3dHZob3p1blNSN0ZmejhJRFdGQjlocGIrYjJt?=
 =?utf-8?B?YlhTbktmZnE1Vnc0cmlDY1ovT2FpOCtWZTRCRkVFTVZOczJiS3NTV0p1a1BR?=
 =?utf-8?B?cTNXN2JyNkdQTFAwbGFEWVd2ZHl3K2RMOVpHd043L1Q0WjRudDI2WWovY0ts?=
 =?utf-8?B?NFIvVExnTnFZeTgxVGtBMTdxQ0tLNkZmYkZqT09OcllDeWFCczh0cDFyU2RM?=
 =?utf-8?B?VFlyaG9DOHUxVUpUblZ4ajlmWWRSc3llRUQ4eGJ4VzgxVzY4MDY4NSs4a0NG?=
 =?utf-8?B?Z3BzaDFpR3gvaVRaclNKbk5KTDNNZlg4MG0yMWxTZlI5N29rTUF3dmcyWHdp?=
 =?utf-8?B?K2tQakFIVW1MNnBralprcHlpUkdkZ2IzMklPenlOeHlLb1J4MjZEWFE2STl2?=
 =?utf-8?B?WG1QNkVqTzljYmVJVG5DVC9HRTgzSXVnYThlYkE3SG1DcVozb0swT1NEV1Ev?=
 =?utf-8?B?V2dWZG1OUDdCUTl6V3drd2o5U2RLbzZGdHdqN0xTaHlETFBPb3VLQytya1Bh?=
 =?utf-8?B?RmltUzVSZ291UU1UU2R1SjlhRmdpaTdPWjl5UjB6YUlaaXQ1aldLSTU0ZS9C?=
 =?utf-8?B?cWZlL0N1cmVYeWdNZ3YvbEJ4U1FSUXFyeGNlUWk1T2xUbjFBTVJZenVJOHZL?=
 =?utf-8?B?MWZrT2NXMm1qYXNTbE40N29JUXM3ZGN1U1lVL3FaTzU1eldjTDRLNHZ3MU5q?=
 =?utf-8?B?WXU3R2pWQ1ZWb2pnaDBIN0Npa0pKc2tQTksvR0RsTyt2dTI5U01GWEo3bnV1?=
 =?utf-8?B?TVo0WXZLV0ZnTGVVb05MSnZySUllZG1nK0huSFIyMlRXR0dPakdrWEVIQkx2?=
 =?utf-8?B?dExoeXdIZXBMbFpCck8rTUtVdzFla1RMZUUvcldTby9aamxhTXZlQmJnS3hC?=
 =?utf-8?B?V21BQ1N5L3hZa1hjbUtkaG1BVjJHSVVjZ0dxNXZlSFNRL1lhSklSZ1QxVU9u?=
 =?utf-8?B?K1ZtZy9BSE9GWngycEhORWYxU2Z0WGxleFJ0WklrYXBEMlRQVDVvUlR4RnZh?=
 =?utf-8?B?Tmdla3V6eGdZRCtndFZoOTRYdUFKRDBvVEl5YVZPakJxSWxiZ1ZKQkxLNUtm?=
 =?utf-8?B?bFJtNDBTRTNxN1dURHpqbU95WGpVZmt5OXk0VW55ZTZHR085MlFQYlhMUkdX?=
 =?utf-8?B?aXdtZDlzMG94S0dmd0JuTmFaaTBwdTJVR1l0NXdTNk51S3A1SHlxK054S1g5?=
 =?utf-8?B?UFc4N0NVVlZxSWJ6bUhQVmVaWEFhTSs3YnJkbkRHVW9sczFMQjZYc2JuT1Zn?=
 =?utf-8?Q?lcjtZc27u43zY8gtZD?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cda8364-7bcb-4c40-0108-08df56e1bbc8
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:19:22.9322
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sxc1b7QGQcjNOwiWWIbcepGgfIGWY2xTz7fs70oqlfCJEfVL8mTNRK7X59nawkNb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8474
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 39974gt5oabykm78d8hutwyuisfywrtk
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B5B25100011
X-HE-Tag: 1796923175-700195
X-HE-Meta: U2FsdGVkX19J/puREQuF9ZXsLxfuiuvyO/8FyNVfuQNyG9yREGH+d3Nif6zBqTsB3dpD/AkmgHrfMU7c+EFzp+/P0NHVLOk4oKURF62SJMSLmmhXX95zO6YWAlGlW+wZCNj3jIxysjL6HBZ4pYPPTcCkqQmz2NHOpH6GfwvYdLPyP523INrTgwm0dOCXLdlas6KXqDMRtX5BqXHjDGp0Knok12mcCCyapT43h7UsJXHGdi7w3iEk6ujpw2zMZ8NnaQ2vxebN2q6R6aUtaMpJOY6VrGtGKWTtKEsp9vPXEka6wCizEu6lHC+S/VHUtHXjkTQrOJTot+yLNcZ25V1hTCTSLEE5KIzoj5sLeJVk/Or7LTPMtPHByz38Af+u18z0iX/JDa9uLc38n9H6Qud+6t86p1IO/HTbeG6EuQyEYROo28xKR7GUCD32NdjXgpHMZQtcq31Vo32a4y1UFi5v9yjoU62ywzogcFRzkj2EDDMfeRmjOKx1OqFQmdOFqqTR3WZknJyu4lVDilYefwVVYH6nQUMyCWoOEp0Yx4K4pILFpXON7nuT922vNMkYhv6+2N0EaBNvoHx80yXi/82xld54EN8bpMwFxnPNmcGnsNHmbFAzVagIviJCaYcUBeWCVgUK8jB76P9iONjVGw/+thiAnAu9NVr6FHs+QY2g8hUvgX99iAMpX44dXfBkmztNVd4OhQE3KaFbOJPk5ECeXUaFkuUK7C0VBlGQuKbChTXp2H5pnXYOFtGoKG1KaIB6w0hKrRBRm7i42np4bdWMpm8aqEXLMe5vjk2xxsC1ZRgrkGJgeqTpjNpnLG6/QSpKZ4BYQKgxhC7Txn6N0sQL0scLtZMGebgvKQD+9qdXFehMUSOvgERvYO77ckcg6kIMxOHwOogyx7fG/yvIL0TNLCY+EHNWxZUPS+n5+N/6bp0sNaDLM7z1Qokuw/kDSBDW/N+/OGCHwZrPL931Ksd
 2PHFrFqD
 BZDh1JMlxrsryzoH+EgErBLHcO1+98UeadnGAH+eUMnRHqVaw2EfEwg2sflU7UKCfEL/AfFdL7jHpSBj5WiDNQreg6Mv8uPWD7iHwzq/KoNegB7JxbAV8GLY8ZYQ8K1kP3N5fL7rDTD/kQbhfGLIz6YeBfT8Zy42D5aY2Dt+hTqcLVPGOrPqr10m3XAj07wh1s2ERlRxId3dACI2qfULqLrSYMUcFvdhSxWJYtxy5ZE2LmJWOuXkhxmUqzrD5OM7BRfjEcdLCmzV9KdybSaxLtgSprDyimuzGHlxvZF0lQdZkrx4DkMBkNDquzhibxvLaxXIybTt66Ww9KjPlEheYpMtJHPJR7A/2djfMsfncmAQjxQK5ObG8cgS4a7H9ALNThrQiX+rKBB101El6uNvpHdqSwdH9GfuM8n4lWs38/IoflW87XHz8lkzv0UtctN/v5CcasUU+sMzrdJkPbqwdqaR43Fwz4z7nVE4xxGIPNQcUBEYtYnDiM8VGulNc2+p3GezoP0mFBAyMWcVm+AO/eIM1tovfgTOW/1fm6DgiLuSaOp6v+nYCF4otefqaCEcAZ+dxVYu5X33qA1z/Ccg8ePfWLNTtAZC5gBDSrZX7NHYqzGBgFYg9FSVfaGzGzJJtJ2jezpkdj5qM7aw2aU0AUopXjRC/q4+Uc1kWcffQf6BuS0Tg9PcL98tBWFlejUNS64gsvv8f2x6aUMKHH6yu1KcXuihNH5WsXIaBqkaJBZFi2FeYGqkdmoj6u2+HQ9jbVs+Xuc8wFDq3usSqrKTNnzGY+nDljhQJxDAblyOXvtoG+lQ/Z6AG8y9iZN51hHD8lRsY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 11:46 AM EST, Joshua Hahn wrote:
> On Thu, Dec 10, 2026 at 11:11:16AM -0500, Zi Yan wrote:
>> On 8 Dec 2026, at 7:14, Joshua Hahn wrote:
>>=20
>> > When a memcg hits a memory limit, reclaim demotes folios from toptier
>> > nodes and only swaps out the ones it fails to demote. This is so that
>> > limit reclaim participates in the cross-node LRU aging process.
>> >
>> > But demoted folios still stay charged, so it does not bring the memcg
>> > closer to the limit. It still counts towards reclaim progress though:
>> > - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
>> >   the pages are not swapped out.
>> > - try_charge_memcg(): Demoted pages count towards progress, so retries
>> >   are not used up.
>> >
>> > When toptier nodes have room, this is the undercommit case that commit
>> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
>> > describes at the end. A memcg at its limit keeps demoting its own memo=
ry
>> > to the lower tier with no bound, as long as demotion target nodes have
>> > capacity to take the demotions. This leads to memcg-limit bound
>> > workloads on otherwise empty machines to run mostly out of the lower
>> > tier. If NUMA balancing tiering mode is on, the demotions constantly
>> > churn against promotion that then brings those pages back to DRAM.
>> >
>> > This has been observed in Meta production workloads, where we see
>> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwid=
th
>> > continuously being hammered while DRAM still has 60% of its memory fre=
e.
>> >
>> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
>> > node whose free pages are above WMARK_PROMO plus a watermark step, as
>> > long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming i=
n
>> > tiering mode. The extra step keeps a node that kswapd has just balance=
d
>> > from immediately counting as having room.
>> >
>> > The tradeoff is that while the toptier node has room, cold pages that
>> > the memcg already has on the lower tier (e.g. from proactive reclaim
>> > or earlier pressure on the node) can stay resident while warmer toptie=
r
>> > pages get swapped out first.
>>=20
>> This approach looks like a hack to me. A proper solution should make
>> memcg memory tiering aware and use a proper policy, e.g., counting
>> lower tier memory usage as N% of the actual memory size. With that,
>> demoting actually reducing the memory usage below the memory limit.
>
> Hi Zi, thanks for your feedback!
>
> Hmm, are you suggesting that we have a weighted charging system where
> a gigabyte of real memory footprint usage in a lower tier is only
> charged a fraction of the memory footprint?

Yes.

>
> This to me seems like a pretty big change to a lot of things, most
> importantly interpretability for users in terms of their workload's
> total memory footprint, among other things.

I know, but with LLMs, a prototype is much easier than before. Based on
your patch, it is obvious that current memcg infrastructure can no
longer accommodate the memory tiering needs. Instead of adding a proper
support, it just tries to fix an incapable system.

>
>> Otherwise, someone in the future will come up with a patch trying to
>> work around this tradeoff and the code is going to be a mess.
>
> Obviously I am biased ; -) but I think the tradeoff here is bounded,
> since cold pages that are already in CXL get the same reclaim pressure
> as before (see my reply to Ying [2]) and what this patch does instead is
> just stops adding to them.

Like you said above, pages in a lower tier can be colder than the
swapped out pages. Are you sure you will not come back in several months
and present another patch that tries to squeeze more performance due to
this suboptimal choice? Why is WMARK_PROMO plus a step a good threshold?
Do you have before and after performance numbers to back it up?

Why not take a step back and think about a proper solution? The partial
charging idea might be a big change, how about adding a mechanism to
trigger swapping out pages from a lower tier when the memory limit is
reached?

I am not trying to block this, but since we have too many "I am special"
code in the kernel and that makes the code not maintainable, I just want
to reduce some of the new ones.

>
> What do you think? Thanks again for your review, I hope you have a great
> day Zi!
> Joshua
>
> [1] https://lore.kernel.org/all/20260807202059.2620949-1-joshua.hahnjy@gm=
ail.com/
> [2] https://lore.kernel.org/all/20261210133942.3155944-14-joshua.hahnjy@g=
mail.com/




--=20
Best Regards,
Yan, Zi


