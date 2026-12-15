Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B3D4606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 18:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ge4pCyIu
Received: by kanga.kvack.org (Postfix)
	id 6C9FF6B00EF; Tue, 15 Dec 2026 13:58:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 673606B05B1; Tue, 15 Dec 2026 13:58:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53AF76B05B4; Tue, 15 Dec 2026 13:58:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2879E6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:58:32 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AE831120742
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:58:31 +0000 (UTC)
X-FDA: 85547128422.30.BB902B7
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010011.outbound.protection.outlook.com [52.101.56.11])
	by imf31.hostedemail.com (Postfix) with ESMTP id B4C062000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:58:28 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ge4pCyIu;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of ziy@nvidia.com designates 52.101.56.11 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797361109;
	b=tDguGfknc22VGWS3pqOnpQZrrkTppGSrJHFFZ8fp0NqmZ9mhJviaBBMb++MbqYe3IxIsBG
	DXzYMUnevnarLPsTettNSP1WTR1KtEv8DWUTevUI15SJUgZqQs7VTkD3j7p670Z5Eulyvd
	mx246vfwjhuyUWejS4SZtqn9Q+q4pdM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797361108;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kwGaR8jIBwONoT7kH5pDecPfYFZ5mKGbvgUEn3GfCDQ=;
	b=7qH7k2LXJcTwSaow3kHk9/SEv8MycGiz/zDHhpvCnBrHAVTp7dDwbkMcih50Sr8u3OOuyF
	zwx+G4LZ6WMlxYOrFuc7WHpyOAx/Xw7EWCr64E8mjBGTonzrKw4iRQL0+AQF27UBZ/5QgW
	GY8TdF/6SqToyUU4llIkaXhNwv3cP+8=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ge4pCyIu;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of ziy@nvidia.com designates 52.101.56.11 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S8qwe8GQHSHKJ9RAhklGcSna63fAzjhroiwrietxUGj5pH+5J0EoPEhc/V/mEw5GUDaMmNyxbIY6lWF1iO3MA1ZmITLfFNkLO+90kNnj5T0X+FyLrcl460AGz5VsdhLC6aW2uRnF3/6gx8rFPJ4wyYdmm9meei0VpBRy3VpKQyBoVTa/DxfN64Lb3qGSSKoiTEgUlmC+cpJEW7iVH+GaQAuDrvAgtxzqU0XkHv/FsVwNNEIZsrOEQsTugxlAX5BmoUXU94lCS9tW1GkTkkdBOpJLHBhlUf0fcyLZOz3CWAtgvAFY+wt6xNM9KFPqzci/MQIOPVVROkB63RrgzOMhRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kwGaR8jIBwONoT7kH5pDecPfYFZ5mKGbvgUEn3GfCDQ=;
 b=lI7qagJrKnos7UqRsOfO4HZmpCD+7yd5z+q2nTNPJNrcHYjVnIeCtr6Xx5hbRnkklNiIVrH5Ni/l4CTG9GWPk6nnNvI5FUZFfVzuQn9OJKTF+9lto0vm+WqoQYIExvDN0+xWemqwv3nl2vrDWgX7eTaCW/K7HGAGkkv2MdJvsq++UaEy+/pYEnYdF7awl06m0kGszTPPpzWAux/PMD3GOBM96u5dYVy4oHkRn6roO7BPV8+f4yJNPOO5PHgT+e4Nvf3sY192baEjRPeGFx9D8cdRyuOrfERvedUSRPswx2b7MQlB6SX2UxmlIipKklSJ+jQC0wqHgY44a+NVoCkahA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kwGaR8jIBwONoT7kH5pDecPfYFZ5mKGbvgUEn3GfCDQ=;
 b=ge4pCyIujxwGcDpn7vHqEw+HUM6uLtAcjoN07jzRDqGV7PruqirZg04UykSzmzpMR75xD8ORl7mTH1gNiasZcFJjcUpFctzjoi6RgXbdZzt+xpuIYkGsRQeOc67UrbG4DC85L3sLC6SrxXEnb1HmnZO7eYWXdIMTq0SQYsx5QWLRu7AjEvMnN21/qxaDiR+XLwaeLgfEz2kDsiM5gzhzhf1g2RMPppab4hnrZB4fknZKaU3xvujCR945HBzwBIqlO4DgrrHwNhgagdCuN7g0Jouv3l7EP0Ed4y5u0qcG8an5RvGDaE7wNn+Vwm2KoJ528E7lee4JszNGohIE+ZXmLA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SN7PR12MB7180.namprd12.prod.outlook.com (2603:10b6:806:2a8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 18:58:20 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 18:58:19 +0000
From: Zi Yan <ziy@nvidia.com>
To: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Kairui Song <kasong@tencent.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Date: Tue, 15 Dec 2026 13:58:17 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <C1EEB0AA-4A31-45E2-87AE-8819DD5C0A3B@nvidia.com>
In-Reply-To: <20261215141331.35341-1-mason@kernel.org>
References: <20261215141331.35341-1-mason@kernel.org>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR13CA0364.namprd13.prod.outlook.com
 (2603:10b6:208:2c0::9) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SN7PR12MB7180:EE_
X-MS-Office365-Filtering-Correlation-Id: b32d55d9-d58c-4464-020f-08df5add6274
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|7416014|366016|11063799006|5023799004|56012099006|22082099003|18002099003|10067099003|261021121427099003|261028144727099003|261021123027099003|261009223027099003|261026140227099003|261009221227099003|261102123227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	HHm1oRXTHmLlaGnR+k9TuOekHi2De9lPRHlGoO0PUtCAKAPNGTbT9WmLT2cwiLWZ2VHNv/B3XjUvXOhn/U7oJyG0EdgEjFDw8l7cA7ApKohbR82O93MvQn/WwUiihcBSwkOZ09LIFqm8M/j4XQRC8qndjw0p/p6wCuWX2s29SN96XYCbqUafa2Rp+3TEs9PLx4VyZ1X2uDwjx2T4cj2qDHGI2L5T5Tte6ws5n0sNbG8qjxedLRcQawfOOiSbkeB01kh7x2YEf3Hy9Ax7qOoBL8IP5EMNDSco/m3G9c32apnPwc3lN5vz5ln099frFA+pEhvCy1sNoISi/3Oidc4nL0uDU5axXChe78fAbjCThugEuAOvmRViZSL/eFwHVKkoJqeZ6eeQRmYp4VNpoY5kuacgbHF8qwyXEv8+T+Ki9QYv/UKQnwUhuSWyOc1RYCXVQsqygSoIlz2SsnipKFMo/fTduMfbkB/00dBgFCHa6W2a70BuMbp1W08vAt6DztLZK8YZb86oIgW1PEdgHYfiFCayAILYE0ppX9Hl3sDIbkl7P3lWpZyJOWUWNFlyS3RveHuoylhYjBYogkISKB0/jF+CRAbeQH4bPVXzK55GeoKrCHqoaLKAiVuoj6LVoxgr92IdTJy9D1guppGUaomPSbAU+CYhKTkjVzJsAVTaKZ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(7416014)(366016)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(261021123027099003)(261009223027099003)(261026140227099003)(261009221227099003)(261102123227099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fkQjRH0Djfix5rO4+JOgNSWPMm38AGm6aKRy2Z79VgFfoMVTc7aDeEFXwj9p?=
 =?us-ascii?Q?KclKXk1h2um1N9aFDSWtMtkV0ov6BRBV9Mw+wf4ZUQAaiwW68SyR2C9VGI1k?=
 =?us-ascii?Q?FAXiTQqR7+QCwyrDru5rv+fZ0Sa0Hav6PA/V/hthNVuWWNnBifLmMJbul9DX?=
 =?us-ascii?Q?BKi2oewanzLzXuDO1fneMelySD5sVjnjW6KsrbAIgVRLntCZkdAq2meSDSbP?=
 =?us-ascii?Q?J57PmF7cWeYsdtRNGNw5yfITGdtHb1MkeS3VyevvGpsa5tYVprWXVcDIYAGV?=
 =?us-ascii?Q?vRTptpYFGWmR3IqTGtRBJ7DEJVh/a+Yh5QtP1h7jjLMiimlwINzeYo1sbOhN?=
 =?us-ascii?Q?NTmAWox6los7WAI22DJ386JlJ1QhhX4320v0tBTcUxDFcfWFZi2+N/7bcsgj?=
 =?us-ascii?Q?mxhxq/SWXS5A4N+03lcjTamCxHrrgshW51ZJR5dxkj7SOeeKV7X73UABmwP6?=
 =?us-ascii?Q?gH8cU+uL3jcEMqt5qKooJeqrLwORoxqk+TqXE0dGiA+bXtOmo4rWu/vdcuMc?=
 =?us-ascii?Q?RBeQcaVLAdEXf08rrxy41PFitR/2ufagOgVM8Tg+gaWGM+H8Ohh7FlOcmlTl?=
 =?us-ascii?Q?W8t8Y+MYUzmiTdSMv4OJkVNtJTKzcpIcqHw+HEkx/2ksOAMCtkjZ1h+Qxkj8?=
 =?us-ascii?Q?eizsmHLbbLWlMrTgsZJFWwHm9mcBofQn5ACmhiswSqOSI4uzBA79tV6uf+y/?=
 =?us-ascii?Q?i2sQ8yi0e8tAtE3NG6/Zdh2I7FgbZBzOC1DskA2lp0lRPFd2upnEVYJefmND?=
 =?us-ascii?Q?wmvQ+HnA/PIxAFpkMmcBZH2KGIFphMZS3RRxVNIdlZRlR8s1j5SbiZfguv1S?=
 =?us-ascii?Q?h7x1O3PZSroUlfDAuWGvJ53h81YtpOURxPV0mkR609d8ymIX0qUupB97u/Vq?=
 =?us-ascii?Q?UFCl57hgJaHa2eXbBDl+ev5XXp3b5sm400AWBRVONkjvANto0LppLqP+0+J1?=
 =?us-ascii?Q?iL05x2Y3yIEdhnM+K3rUOucI2jXrIXo2a/FMFeAbcWLC2GeACBmNLP/d3FPA?=
 =?us-ascii?Q?xXYwCBx20+NJSH+66OMbG2wLox7JzF/q/8zSarVd8/7Rslkr7zvX+6b2qRq9?=
 =?us-ascii?Q?W/UOEfhdf06IlNOkz3572n5ZWm08UThaj3bVd3RJWuVy9FdT1VJCb6bWhUUB?=
 =?us-ascii?Q?RQQ/jSjujRhJ/e81LYrB+bASxD3afZemHwQoYzIM0++PNkPrl5+r2mpCyjMS?=
 =?us-ascii?Q?WL3kHhouyzumJdwz/vgZlLMbzndfBx8XZil7hKoZZT7tywHYMdyUUrWBthNQ?=
 =?us-ascii?Q?m9VJB4/6PcQDA0zCSu25/MoKELUj7jDessTFvij1Mw4BQBDQzOE7W/pBBARz?=
 =?us-ascii?Q?2hV2mFVLRFmVBQzi4faSBnLkwnMucKZPOPZV9o3AVe5TavCVZILJ5yeZ7wD3?=
 =?us-ascii?Q?lOob3+LxZeN2ZMamY+8UZNO2jgqIQBq9Kk6t3mL8bnl7O5Vagg64IWSnDtr4?=
 =?us-ascii?Q?q4+JFQtjXHmBdIOVBmvEsJ64fNX8ExBXVQXqBKN2Nm5iylOyoXt6xKv+QPb7?=
 =?us-ascii?Q?0yygKyPCc1F96ZOcVkS7kjtYnr2uVtcIJO2AzVMQwEbbMCkbG2T5LemmJWZE?=
 =?us-ascii?Q?Po7ZSN5WsZJ1XskzxD7wOIXBA6XGPpQyju0nrNJTk105PyTgWNs3eSZoo4mp?=
 =?us-ascii?Q?SGjPHQmJNT66rcdwtW9Z4e0Fwk3twVCFUcVUZTO3GWE4PvpMYKYs4SshLHjP?=
 =?us-ascii?Q?Z4qUXsWg+YpqzvgvfViEBExPiLNeAgaFAbRu2DOGyL8YEIYQ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b32d55d9-d58c-4464-020f-08df5add6274
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:58:19.7767
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5UJwoctSJ6WTzG3c13HgVdcjWH1PsNsNjc/uXEvflEnu+ZK/A6bRiK71kBsn1oWK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7180
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B4C062000B
X-Stat-Signature: 9fzw1dio3rqxpfsnca6smfkdqh4uo1ii
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797361108-897475
X-HE-Meta: U2FsdGVkX1+az/byv7Pt9QwnycB9RWfGqZHH/pgkQLQS+ki8vCX5d4GEdVW25lJB+68NnlZMWvahh5HHizc79bgo8vRHrQohwU7tNIEboBIfcDnMZgPKjuUxQ9098fexf10/50yp/8Q5OrMbqbZafREqpm0ZTXyjgiGqC5ZteO6SOuheXRV+ik9nDgWAFMlKATuDnlIipMpOOzm6xI2/Hp5ga8MeKbuymHK9YZbQIgOBCQ08/F54Fntm5yNBnYBzl+qISihRRBcYnQ+37g2HqCgTfc4aKgP2Resikk8VWT/ISFRhbvN5NQs7xktw7am7sCUDEpQrWcVR3Dok/crLq7z4cbkwueSa1StUqBxf0usk7rxBbJwTD/pj8du/Cr8GXu8EMk7ZREyDwNXF8BOqMsK9F25PwTWX+WvtQYoWg3EaPiHUcVGPiYxyDDCwjRwgNl2VXFF9JtstaDDuBmkuOg6gArgfqc1GTGZUuhrwYVKKyXn9fuXCrXKKKSXpL6fa/LgST+5UHvp0Qx25teNp8KtNq9S7S+aR1fP7Dl0zl8+YsLm3uYPf/oLZXtzRf906DePgHUEEz7zV+2RyDLscbe+wsSOPNCLvId18iFGtSpIU5/hT5UmfKKO/pPP4nu20bR9yQwl0KKYWkMgslZaPgtVKprQzeKSOvkpq+Xp+3zZCFSDIfBtfAHlZ4ClUQmofZHikpkXlQsFUxV5r67F/gNWO+XZisv+0LIcxdj8YfgF6Bwi8QbO/0IDLeozwnnNjcjDJLvUfSnsktfsIiYUSAiJ1ntPkdB4ortgLpCi6FY8HlRatbt8iQx+HZ2AdT6Ez8yQCTOlqfp+y5QmNg3yc8FZ3qdOBbPdzjvpU3yFPgdtAQOftKxomr4e7isI+Ax6DxGK4AVpbCjCbTpMrZJ7dIl6V7SRCGiBIzrxG0e0ppMLy5FBuclj1nw1EdZsBqoAtnYkXQ6wjE+EzwU5eMc2
 BEL/eyvx
 zAO1l60jhJmUgCyZIe7ySfO/R+SD1XPRxHWmBFfHSxIUdkOgJUAlBo9FigQ5z4Mz0DC6PSc/BJ26PnvcYvdJHHqW/l3Rm1ACneA5iHRBbhLzOMuCWRSsGc+XChlu3ZXtZgXALlJRQJ6GQ9o49po0DylACwUfumSJP5DlhFX1bbyXN0JVX2vzLd0vAYSQh6W3oNovuY9/yk2IW5grk0xI+MiXp6W5bhcvqF5vdFiuZWAh3QHRsAsPIjpvYlJIMUqt7kgEoLiyexZ3OdmyynPWe+t2MV5e6tNW0hFV0YRNPv94wideeFptDFHoS4AGV7PaVqd6CYvP3E15mSA0Ov4OS1OqTTEINvOMCkIOJ3pkOaTDE5v01Do8Sl04L3W0Fn9ZqoIF5cibWQLLPnt7HHS+VUCbz4wCOGBft7vnSIhNWZx1HFjscFUNuQhP6GJKFmbK6HENOgPW0tEMsS/vElcxM/tW4x2OmQkqvQ07S0NqG97dBsjGENcKQJLrpf0us7E0S19cvs88eY1uzl1sf0Tg0wc1jCLaqOYXrUktdk+cvz/lzy3VePb1gIu5A+9QjShObFXLYO749VjA40Bd/Uu/7r3S22EWFBkkk0KVj/cL/PCXI36JJnexm9Rlj3QtzMuRRSuKJHSgz9tHADhM+Cue2Rht9VPEkcxJGiOua8vlKDmhSG/7WTz/nA8un3yXao7xoc5W6wekehySVG7Z/ddI8sDtn/Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15 Dec 2026, at 9:50, Chris Mason wrote:

> The deferred split shrinker oopses if it races with the migration of an=

> unmapped anonymous THP.
>
> A THP stays on the deferred split queue when it's isolated, unless
> migration manages to split it. If the process races in with an unmap,
> migration sees a refcount of 1, and drops the THP without putting it
> back on the LRU. A shrinker that grabs the THP in between is left
> with the last reference, and splits the THP as if it were on the LRU:
>
>   migrate_pages_batch()         deferred_split_scan()
>     folio_ref_count() =3D=3D 1
>                                   folio_try_get()
>     list_del(&folio->lru)
>     migrate_folio_done()
>       folio_put() // 2 -> 1
>                                   split_folio()
>                                     folio_ref_freeze() // succeeds
>                                     lru_add_split_folio()
>                                       // oops on poisoned folio->lru
>
> This race was harmless until commit fea0f0ed65e8 ("mm/huge_memory: move=

> anon_vma handling into the anon split helper") allowed splitting an
> unmapped anonymous THP.
>
> The fix used here is to test a large folio's refcount by freezing it,
> and to take the folio off the deferred split queue while it is frozen.
>
> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the a=
non split helper")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix for a regression in v7.4-rc1.
>
> I do have a repro for this one, happy to send if needed.
>
>  mm/migrate.c | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
>
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 7841968dd1f52..7a6d2115b1c53 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -1829,6 +1829,26 @@ static void migrate_folios_undo_unused(struct li=
st_head *pending_folios,
>  	list_splice(pending_folios, from);
>  }
>
> +/*
> + * Returns true if we hold the last reference to an isolated folio, an=
d may
> + * drop it without putting the folio back on the LRU.
> + *
> + * A large folio has to leave the deferred split queue for that. Other=
wise
> + * deferred_split_scan() could still take a reference, and split the f=
olio as
> + * if it were on the LRU.
> + */
> +static bool folio_unqueue_if_last_ref(struct folio *folio)
> +{
> +	if (!folio_test_large(folio))
> +		return folio_ref_count(folio) =3D=3D 1;
> +
> +	if (!folio_ref_freeze(folio, 1))
> +		return false;
> +	folio_unqueue_deferred_split(folio);
> +	folio_ref_unfreeze(folio, 1);

This freeze -> unfreeze -> folio_put() sequence still allows
speculative-gets after unfreeze, right?

> +	return true;
> +}
> +
>  /*
>   * migrate_pages_batch() first unmaps folios in the from list as many =
as
>   * possible, then move the unmapped folios.
> @@ -1943,7 +1963,7 @@ static int migrate_pages_batch(struct list_head *=
from,
>  			 * was freed from under us, so just drop our reference.
>  			 */
>  			if (likely(!page_has_movable_ops(&folio->page)) &&
> -			    folio_ref_count(folio) =3D=3D 1) {
> +			    folio_unqueue_if_last_ref(folio)) {

Is it better to freeze here and use __folio_put() on the frozen folio
directly? And we will need to handle MR_MEMORY_FAILURE differently.

>  				folio_clear_active(folio);
>  				folio_clear_unevictable(folio);
>  				list_del(&folio->lru);
>
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a


Best Regards,
Yan, Zi

