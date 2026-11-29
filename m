Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 97919606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 13:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qoy+QTVV
Received: by kanga.kvack.org (Postfix)
	id 7523A6B05B0; Sun, 29 Nov 2026 08:35:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 703006B05B1; Sun, 29 Nov 2026 08:35:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F18E6B05B2; Sun, 29 Nov 2026 08:35:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E0F926B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 08:35:44 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4F433C0848
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:35:44 +0000 (UTC)
X-FDA: 85488254208.06.8CCE4F6
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012017.outbound.protection.outlook.com [52.101.43.17])
	by imf22.hostedemail.com (Postfix) with ESMTP id 5506AC000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:35:41 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=qoy+QTVV;
	spf=pass (imf22.hostedemail.com: domain of ziy@nvidia.com designates 52.101.43.17 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795959341;
	b=g9moaHvXtMOsfYEg9ByBrG6ehusiZcnMCiMVbbaA32P98BwNkKmavzALjGlFLJjIAo3J1z
	F9yr7POX6G9WpZaY0onhG2pJqtk1IwBbj6uR7QXefWIRHbEdAb+g0oFIZ8v+0ZO55SJ3qL
	fUl55cP0ZF0ha992DUNEqp7L1hB3lBk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795959341;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x7k+V5ogPozGcS/F3mLXQDTCTtzA9/4KqKoeasl4xwE=;
	b=P7sNyrxcG1DNGD9PxNti8qG0L6VhD/TXpu0OZ3+kVMtfhQJsq7FoExZVc+R8zQCuJW75rg
	lhN/LBQGncZhJEfh274r7qIQQ6na1vnhFu7xhC8UM0fwa1k8N7Njg9w2SSWKI8NG0jnmh7
	/1vbERSz3DdHnLItQ45BuUoquB3nGxU=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=qoy+QTVV;
	spf=pass (imf22.hostedemail.com: domain of ziy@nvidia.com designates 52.101.43.17 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=brOhEw4faBY6H0tRcvqQrdEgB4hJkrVCaYov0XmsGM0PLfUIW/EEWBMDy7Y+A+Gs9zxKB3Npm/n2RYiUkhjQyHc5YgHvgKPY3CnYLf+mcvG/Rsg8HrLG9J3UuoDklIvYL99UZJEzulufT0HWj+1jBtkbcf3saVfUdfGruufVY3gZtEF5C6kJ2sg9tDsyYpn3asRfwpW1O76buxlUXByOXCb2xApDvKtqb8jy/tROHgnK0kxCYEklzHJv6qLBBSOFLcxG3ONl9mY1PFKNz08TEH//urxh3xNP0XKbapw6Jl0SrQ/g7wzxkRRO6AC7YWkPWim4rVGGlKZIDkQQwK23Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x7k+V5ogPozGcS/F3mLXQDTCTtzA9/4KqKoeasl4xwE=;
 b=VUH2gomtvg/g21oAo8qg8CtcMgg39LuIRM9zl8BVy0V3vQ82YdoSB6DlT+6uFd8i4DbfOAawjNaTTHFtyZS3NBjdMXxf3OPj4wwsdkUOYU4hc4ABVZDzaVH61NTM0N1K68ukhxdyrNB817WVbF1Sn6nk+IvizCVrPyKO8U/rXQiI6uUdgNnNFJyuYbz2qR099hwYxw/W9epYDhZcrbVqIgGOLoHdy6B3h2VZ0qrCMiGKZz154d+p5cd7+ZuzJZgHMYMf/DM2hsAeo9TCLrXwU0SR9iduFUd1RuPlREnrindHpOiT39kB8iysVT6IvTUwb/06zs+8LC+iESLwHhpEyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x7k+V5ogPozGcS/F3mLXQDTCTtzA9/4KqKoeasl4xwE=;
 b=qoy+QTVVuCpDJ9PvqOtkzxX5kYd3M6A3dXhnxsKOOHFDWCAcpWvIkljIqWVm3TG1q9GJJ1LeB5UVx/gzzyGRNlT9rSPUzv0R6vjOHkTI+03B2qJ2kaz+rYTDrcnonk0Ztg0mgv/GKmR6GPZJ3f0TwHVYK9HoaqRo4dN0toXC+G79mejVUuDR8tgY5/22fMwiB9iNv+YuxXXUhL3TXUOVlIel0DfUrGtQNctL/MAifv7ZW1VywJd0YrAE3cLNBBGEs6opFVRPI/1rlJtbHGpUfR2pEXxcWMK5mhBzsTz/AG6jRiLTql9dI5GDolgKb/6QJms0HW6OiccizHvvGJxfeQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA3PR12MB8761.namprd12.prod.outlook.com (2603:10b6:806:312::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 13:35:36 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 13:35:36 +0000
From: Zi Yan <ziy@nvidia.com>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>
Subject: Re: [PATCH v2] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
Date: Sun, 29 Nov 2026 08:35:34 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <484B2AE9-BE47-4A81-8991-6E2C46E94E7A@nvidia.com>
In-Reply-To: <20261129125223.1182465-1-zhenwenliang@google.com>
References: <20261129125223.1182465-1-zhenwenliang@google.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR13CA0104.namprd13.prod.outlook.com
 (2603:10b6:208:2b9::19) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA3PR12MB8761:EE_
X-MS-Office365-Filtering-Correlation-Id: ac63717c-f6ee-4e71-8f4b-08df4e1da635
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|11063799006|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	uWMbff9la3cjLQ8qNHU35Ws3zj/JZ3Vez7eFLrEhNfAxgDP1dyVy1zga8UE04t5BbjAWubhb+2CwNPEbArcXKs77xrw3+JJAfNfW4Q+LaFfXKUUcBb9jMRKOOsmwob0FnbTqRE4ob/MOPR/4s7Pxej4Hj3DvjPwV8QNuwbKozDqfdMJpIO07biecB1StLPBUTjsg0yftmBUPRI1UP4MrUsIiAk+1FYkpVz9ZHKpW/EY26BXuhhQPP+7hx6dl7kvAmcZWm9l12euRxrV7bn+Dqz13ajBgdm9omsS7Tq9XcUGNGB2cOdmApM9Je/Kp9b1iCPYOp+SENdJT7PPAfjRCXSyeqPSDxdKJloooK9/bcalyl30aQFlMNL4oec5vVY3cQK/Y6lSFV87EfENxEAj/7+rWNQMawGM0vwq+q+4JIB6D1Wxf2V03YC1tYjaBmA7i5GocT/T2YtYeG6oCcDNgt3dlzqrUw9+IjfaxiB14emyuUJ9XpZL81UtddHGnLtsA19wHbLHJem49MEYbj5CzvAVm7wpL+jGeD4pbNVWZ/0/TsRUaJGQKwB0onMLyXI7WCDCZpdLy2QI0Ik9HWhpQ47eV0zT6qm+6HHAR7TKN2keQau5MzzOR7nXNjs9idSpn0XakH4Noi9uvCREwvofmwrHKBIT1AsFgSGwLSY5ydFo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ztEtVv9y+vmUiThg5E67CiE5znlZey7QnIPq7nK6U4ySWs8Wu283q3NnLv3n?=
 =?us-ascii?Q?6QAPhCtfHJPdI8qGb8hV0tgzwF7ZCd4z5kSdAvhheHh7yzvbp+bzKyw9OXFK?=
 =?us-ascii?Q?0aBS4Ad58e+uTBm+4RzJqVcj8viD++f7qfA/t/z8fkLcDhQpXE/7PdDvmvzj?=
 =?us-ascii?Q?4oeIP211lfT0FE+aEuEmKRnu1Y1H3/ML90NOic7yYmoF3Z/UJbyAt02IlPug?=
 =?us-ascii?Q?XTWeYubDGDWzWUriDhnEccISjKuRxGRqINAzbCB2pOkrSwlU0hcyZ5RYliXK?=
 =?us-ascii?Q?UK0+9FmQgospgnXE3jhjKDIftVPIXTOlIF9plxSJTJRTXTUEjFtREV5lVXYd?=
 =?us-ascii?Q?HZe2aWSwKc+vUucHkFo9UZ+95+coLVOTOs/tHyBus8SnUJN9G++lRbNef/m0?=
 =?us-ascii?Q?dHaMyncyptPCj/WF4TT137wKfijsVc0sOos7S7x2kuvDvLqFdpfBKCFs2ake?=
 =?us-ascii?Q?2vw4wYWKMtl2KzIwNHms+Sm29n44fE7Rexo8rV3d5Ha13E68Mk5AwttYK3Ub?=
 =?us-ascii?Q?/e11QyjjrSY7Inbyjm3e4aTBj/itivHZjhsWB+NMSkSv+fwOgeUdIscDSpvR?=
 =?us-ascii?Q?h7s/Rb2jvcvCbofM4O3mU7OowgR+kJneF2HZrZ3Lqd29zUlWN78BtT6Wc6t4?=
 =?us-ascii?Q?wBTWuYdp18HgsCDGns+QCMQ8CnEEkwSAhcj6yXRu9X5hi6IYpqdMM9e/jccP?=
 =?us-ascii?Q?84xvSyIvNFl6G3waJ3ELPXC8EkkXiKAP1gCnfiexZq/yXg+59KZ5yni19oKQ?=
 =?us-ascii?Q?WrbjvSp5paYBYRLxZeEkaWhKOJqz5X1gXCyIdrJX1GovHqeKSBWTAmA7Xy+L?=
 =?us-ascii?Q?srjTuhaRLnQcYxBUUcHyBqR2vxCKTD+E/ZDO9z0yigLAHmFZy6VFghgI0j7X?=
 =?us-ascii?Q?p4mULnO4RB95FXqfztxJMmSkSCZgOrHwTUEDLN6Ml/q9DoEGqQZXfcIANajA?=
 =?us-ascii?Q?KFIwaIlSaX1SsjkzPvKNq2OcY3BFaNNeBIuWmFapDlVjpvt91K9Hjuxkiev/?=
 =?us-ascii?Q?RIQ+TfkcudAH5xvVj3smd9Mr4xiZxbpsCKzNiwmlu8XICW/nwq1+vPY4pHfZ?=
 =?us-ascii?Q?kOsdBkolzqXWWQait7MGqVnK25+TvcW72xrgQfZDJNhh4+z8rAP05WXFXzU5?=
 =?us-ascii?Q?AzPb7d5bwgf5jM+SCT2lRq1T0hCBUX49AUXgQsa9eVDIaf2OdBoaS+a2AF0B?=
 =?us-ascii?Q?CyJ87tcr79wo6vx23qsydfF9z7iexHSEMJZHdCxr71TfXMoVAIYBVVwuaAII?=
 =?us-ascii?Q?OCpPLbVEZmhCNEugGYgs/AJYzDTayQcjdpkPmKz2nePPXqNtx5kTTiKaVukU?=
 =?us-ascii?Q?HlgN4RH91CR0mx4W5UDaz4P37414uhotGDcBn1OBXgyQ+/9hsNxPSeeECe8z?=
 =?us-ascii?Q?OWreXWaxh2yFt0Ase60PSf9nhtRGafRJpU+PIysyGMp0E2m1fC/mA83TpiBW?=
 =?us-ascii?Q?E6aCA2xUrG0pJ0Ax30oWn+A0LFUr/tgxjvuuwBITdLCbgo2CTOoX+/ELs5md?=
 =?us-ascii?Q?ZCpsTpNYuQawGPMX5W2PgHeEkaofW/H7I8pkrVl2uIeUxNKbNT+4SVU+rzGH?=
 =?us-ascii?Q?bXz+2hSjm0WFutgs/disQM6W9tJIsKYVzgHTNpV30lg1NHJ+sR4PLC7MSyaO?=
 =?us-ascii?Q?TNxLkaJYNd0ZleCr1mGQrHJ3Z3rDzYp7AwI+9ekZs1iwRO6jf9PilOMdinrU?=
 =?us-ascii?Q?I8UXhlcBIA/tzLh6wqzUM8kliv05HaZlF6it15Pbg0ROFXv5?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac63717c-f6ee-4e71-8f4b-08df4e1da635
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 13:35:36.0493
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q8XJpp++HxnJGq8Rbo59KaV2YGzlXHC1xB41HuA5E97zZToW8gaaM0mBe8N4PIWJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8761
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 5506AC000B
X-Stat-Signature: 1jhetociro511k43qsezgb8j6nfht3t9
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795959341-236936
X-HE-Meta: U2FsdGVkX181hnQrYtxkwJxiCNR973HJ9GLcBAb2xX4NOjBNIelT/t2Bphz4L88s6yJpLa+BuIHxfO6/dxhi9kirnyuCli6zrSftCjmMkRa9oOv9P7kg2+p5FCrFyNeSd53WpYv27sUUNykRsimySrnIFVLnUmThFXgxvlDsQhg8jMHJE01xLGEv1Zsg4YYYp4L71XseyfG+fA/zuJi6pnPrzTwgRlaAhRjSwDfSHmXAttXtUhJxD5lUSbAxvq/vNeYi1MplqCAx+ga1+VTlpVYxFp6ruCkVK0keASqJnXVJnYCFSC+rICXJRLvn4BpT4cEFphHEeW3tldpZxqeVDPlYLZGH+Nv9+gOep8z6ZXkcPfiobd8JoMpA45uH97C68BckIQbrAvL4beRJZaQfOA4Z1VnRNohLqn5+Oy5/IFCv0m4gAKLMVgXGLClEyfhakRUpW6Ff8cZmQu8cS+sxSpWZci9QL6SIIlWYfDSkDLx9/w8m9Vx1WV9xoSxRO9XgPX8JzBM2ywasTHmjqUD3LpCrg4fB/c3GCilErrIF0NKWWtvBUWMlySAAtt1VPZzb3y+Xzj5pq6unHUQbgPqnc0cyLP8TOU2yME+SpwqUPdbmVniyt65M05bIvYcnk04MuVLg1IN2FUDv30CV96+Fz90GXVgAujTVUSORuRC+H6kqIxdYPYwiJ4K6DPC+UWovjuRab5m00KPa99EyO/2eZY3IvcNY6P2UVr9Ykqep5K83Qtczk/VmlgMF3CkDaev7MztNUhrrHjdOKbiehdt3VsSqNEHgdoCSpqsqJ5ZLAv2IfG2mdfPcuMrOCR9PVmN4Psx1H9tyNDF0RarhMZEp8fC41bs2NS/s+54EsyZhAFwB0j+4P7gTKXIWtujqpXRQ8QRc6rkwZdzWv5i1x1i8wjqQUhjXKPAU3GyC3cTARe1OKlfDHx7xjAflviJHYL7w0n7bAJbloYEf69FwE3n
 lM5f6aVg
 mqRcFP58J00Av7D5Wi1tq9kD/m8y6C7N00mwhLfiwcx3MnPmF9gNM2DgqLUaV34S0LATuCxuEPrA245XzDRMTTpEbCx+Zm/3mSS8oyD82wvBKcYQ2JFOSP2SXJAuGlFRFs+c/OLsD2Wi05oaB6mzQ/soIMtYhdvfICsorFwNjWEm/9kG+6QMhUu3/shM6V3rD0+r0Bk0EmTP0WbGSxotYIPHHOTXuDiHpWC8oGHTfblElR4cHzxHWSv5qO+KvB6evcODyOiBbMvcKNDybmjTaEbzvceToqX4Rm4pJbaERdFWlu/FUkJQmsVSnh2VWTcQCfJ3UXXBWPj586q4G/JpzrY8HACxXzdCSM89jLvKFbEMyMbLUqLUIeBwWERyFDQc2swuZBxmD7THBXsV5J4h+XiUi4gN63cGf958dCFFExMbzsXHZ8NcbqI2pPHJUfyHCdOrrQgUnxK0Th4/vrnMJEK5JgNllZx/u1xH68+ZuGMvIRS+9PqgjL2naMLObVQ9vNyNFOPiNkKaCeHGX4Tw2TScxAWzRkzwKi/ou+jffWNZVm2Quf1qRveORBYgftzBXxj46KqcUOr3NPdMhPrpTRVMO7AgxxhxixdbL8C3WkNgQboO/UbIr4BpJys8dR9uyxVH4n0k/fd5YBuJ1+VJh/hRHHOE3nsBqBni0aA9F/ynSi2A7NFnyVVYzhGA9EToRH27mT9P8clpZ9ygUoQbTh/5o7URp+zov1pT7YUChbY8GKAHsHSZmQ7pkUk4yNuFxBijVeDZA/nY+JMXQB+jyRLqCj8C7J+r3miKthN82ioVrjbU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29 Nov 2026, at 7:52, Zhenwen Liang wrote:

> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
> huge_zero_folio, ordered only by a control dependency. A reader can see
> the flag set by another thread of the same mm and still load NULL; the
> fault then falls back to a normal page. Add smp_rmb(), paired with the
> full barrier of mm_flags_test_and_set().
>
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
>
> Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
> Cc: Lorenzo Stoakes <ljs@kernel.org>
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---
> v2: Shorten the changelog (David Hildenbrand). No code change.
> v1: https://lore.kernel.org/r/20261129024728.282267-1-zhenwenliang@google.com/
>
>  mm/huge_memory.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 75e8641bf9ff..c31fc1c7d01e 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -395,8 +395,11 @@ static void __init huge_zero_shrinker_exit(void)
>
>  struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
>  {
> -	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
> +	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm)) {
> +		/* Paired with the full barrier of mm_flags_test_and_set(). */

Maybe add below to the comment for clarification.

The flag implies huge_zero_folio is visible.

> +		smp_rmb();
>  		return READ_ONCE(huge_zero_folio);
> +	}
>
>  	if (!get_huge_zero_folio())
>  		return NULL;
> -- 
> 2.56.1.839.g22a8290db9-goog

Otherwise, LGTM. Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

