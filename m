Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E04BC606A33E
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=p8BErmiz
Received: by kanga.kvack.org (Postfix)
	id E66E76B05B0; Mon,  7 Dec 2026 15:11:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E169A6B05B4; Mon,  7 Dec 2026 15:11:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D05C96B05BD; Mon,  7 Dec 2026 15:11:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A5F696B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:11 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3EB1740AC7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:11:11 +0000 (UTC)
X-FDA: 85518281142.13.F0A4647
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011032.outbound.protection.outlook.com [52.101.57.32])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4B98580010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:11:08 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=p8BErmiz;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf02.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.32 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796674268;
	b=uvx5Xs5+i+25y3RPINePfgPOQF4zLjIMYak2ocqHVbqktQWZDBVj5qv79SbEcjl9fA64Hf
	2fvQZp006yQJxb9ZxjqubIlSXZanwBya4FcbiOH+CDEgpTs1IDUx9hTOduvcqvpPmvHkrt
	CPdQMVqF601RYJx51vLo//S2A+mPN14=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796674268;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MuKezms1PWxPROp/PmYHnkPArO+3Bxg6sLBZzsA92p8=;
	b=w0hF/WspFECaDVu+tvox8FkR+3L7gMrdEJA+Y2Q/yD3Z9gk3/ii66H/ZfjfhyYbaSAah4n
	W3sgbnXGZ+WaP9uSfRSGQJfEdWT0HgWstMEjwQaDE2Cryze7VX4XUhJrR+jJQh2h44MOMF
	E6VqOK7cO+s6Inyd782bZOoOgkHsbUA=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=p8BErmiz;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf02.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.32 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Niqq4VK7C6aC1T2iRbfch+RKe0taTQofqKpNgFCgVslHsk8CBnwfZDWyEmNrAfbK+7YGx4bahi3T3bXpDqudaJtKqMVrRqDbtDgc96RXwMpR0kt8Z1JdLLG7iwJH7on6nRjU6JUlbfDfHp3ZtB8KA0VOLfi8rrOBs/r/U2e9F9kbpMCAQA3FM3I5FnulsGJltdSNbrBUAR8stfOBSIUmzZ47UHh9lit2k62AnijDo2gM/RUv8+hji7Ay4/bkOmv/Pukoh0YvpotjvyWM5qMu8kyVSZ/qFpt2e7OLrUroZpOb5g5OML3EmveK+RID0FENuXjuBx4djtavLUEsvddc5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MuKezms1PWxPROp/PmYHnkPArO+3Bxg6sLBZzsA92p8=;
 b=lAwQhSzwV/+KveJvnr0T/ErRQ5pe/ZYAiPQKgF1OKepPsMLQcC5EVVKeBJsJK0D84iT6QHhLe0PxME4q7AnYNTGeW/tehiy62z24WkFC+QRZ+AP/AeRXGkAS8WVb6psZtrZ9x/a/rm+H/lIkbUMomCY0Haps91yuN7lHkQL5eGW1BHxYjNwsgUBfffE17fkMrmrqv3S130clYSGWTIgBN/c98ClM2WL3io7le3zir6bPgd9vddeMN2vMlMFS9Im/0STr7xkf9Sd6ZnmEbN4y6SyixGWAcdRwVownmzS4Ufw3/JGCNZYnqORd3RUW0AUwGU4Nz4V45CZiJcrwCpRINA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MuKezms1PWxPROp/PmYHnkPArO+3Bxg6sLBZzsA92p8=;
 b=p8BErmizly6ba0jEGMHB51wPu8EQMnIiSkzaA/5bYktx7Jv0zT/8OinPZBhlY1qR7EzlJG5uyozebHLp3SaLzBWRyAqOCi0Se1DRtnqprsAwjYZgPbJJrxx3KVi/q6q1qwf+xMMoCSnplnwESTtmNwg6kRWO0olb7X62OJGaiqI0dGncWTqJsOslVmfn+G2PpI3FvM8k/kXTmZutqO12PY1OqV+SSPBG8XktLUZ79LhXNBCOJwT/fbUMdV8fjY+lmGLBVjpb65aK+BArRHUlEDFLqYICgzzsu80yjAyY4iVuwnjYCjE94fC2tpscjVpWCMvDyH7Pil+vIKI/P5gV3Q==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CYYPR12MB8656.namprd12.prod.outlook.com (2603:10b6:930:c3::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:11:04 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:11:04 +0000
From: Zi Yan <ziy@nvidia.com>
To: Lance Yang <lance.yang@linux.dev>
Cc: david@kernel.org, baolin.wang@linux.alibaba.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org,
 riel@surriel.com, vbabka@kernel.org, harry@kernel.org, jannh@google.com,
 kylebot@openai.com, akpm@linux-foundation.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, balbirs@nvidia.com,
 apopple@nvidia.com
Subject: Re: [PATCH v2 1/9] mm/migrate: do not clear device private entry in
 set_pmd_migration_entry()
Date: Mon, 07 Dec 2026 15:11:01 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <8A856865-FED1-46A5-9F78-2D81BCE23975@nvidia.com>
In-Reply-To: <20261205040642.59485-1-lance.yang@linux.dev>
References: <20261203-anon_vma_uaf_fix-v2-1-3d4c746e8839@nvidia.com>
 <20261205040642.59485-1-lance.yang@linux.dev>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR16CA0055.namprd16.prod.outlook.com
 (2603:10b6:208:234::24) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CYYPR12MB8656:EE_
X-MS-Office365-Filtering-Correlation-Id: 842707f1-2d11-4a14-cd39-08df549e381f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261021135927099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	CY7z3rhL3K84RvDJsYfTyhWlVxgi43wEQeB59rV/RnqPrgLfhSzPKDejyuQ23kO+9Fs9n8ivrYqs4HJzhWkOwgsHYl+3MXs4DGMfdOEoF22QUrpkzAvWM1DYudxP+6c7xr45dkBrz5DAWqzx+cH0g3eEO/Dtc7ZOxfxOaUo3I3dO9fLE9cnCJwiTWCBDny3lngSlAmBEQMs0KjoxukZgikAlx37mrsMfDyCvjhIP7xRn1D4gA8p4vgdLY0271Gc/n1uYCvgqUXhMvmMxxdqCnGxFBQt+ppqr7OMRB7vaZHPFghgwuL1YhCUyqBHWdB5vBcVbt7O51/pt7MUAnQoKtMC86jklXfbMTSEY2Idx/rjt3vp2dFzkbw0R8mUxcZsWWlQHOARcPkY6oCAmm3xJmnmIzMseVvAuWYmyFS5aucVIlNbXCq7CrEoLGOwBePt4xm665Pi3c3O55oZeLMMIf/0MFLYiYi0jSDsh8vWzrtSDiKRsV8owQTAlk+luXBverixup7OrJ6jE0q3wFEausGw5sULAbp0XYTzcv16h/PzyWOrmo5S/EbD2f32SY1/xRoD0Em00bJ2UVkY9Udf2l3Ax6d5z7onFDOEK0YXIZtZuorvTclXr9cuk9m18pFs230tzqA5MrKQTqBO1t879Yta4U803+P9wumK3St9Dthk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021135927099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oYbBGHoHb9Lgf5/ufVF6aC9WQY0w+vAEwoIKyWz8wBBxy0Ky57sYnVXwVlyk?=
 =?us-ascii?Q?99vvxuwDv4Jc/Jj3z9OulDvGrXrZGB8lOIX0+5T+Siz+fuJY0r4zjPZiTT/t?=
 =?us-ascii?Q?J87FxeHFwZ9OMht7IRuhUAjqEXd60HVPbEHOy51JgEN/Gzw17sph/GTnJ87r?=
 =?us-ascii?Q?pUDU5LyMlAPdHxCpr5zoXuz28PpvOumV2jyMo6kRnz1bvP9Mk/93h+lQaYhF?=
 =?us-ascii?Q?5fKxtNtUU6mqiYDxgoSufHyWS13QzzFoF55O9NlsN/cS/qabup+4O0PALVW3?=
 =?us-ascii?Q?Hq0aJhHdtO7hMiUe3dJ35yb36BpgNgCsx5ajqTKKdmiYE3RmowkCU147pfjm?=
 =?us-ascii?Q?BZsrfQYz02oME8YmAzn+GylRKwkL0G9hKgWucFvSQ/CvIlJArmnEUq/X0Gbc?=
 =?us-ascii?Q?M6ReUJDGo0k41uF6NUeQ3A1AaWc6gw9aU7WyRC+fesiTeWc0464HjA41BGpa?=
 =?us-ascii?Q?F+8fNqvU76BvOdcm3XTUYma8lK9L5j7pN5UGc8bqycAC1zr3CnTrkos8EH6s?=
 =?us-ascii?Q?h1wLjtBsOiTal62wMrBNX3dD2HqbZGoakyaEGnIy53XOTg1dCG0nruuyBh/Y?=
 =?us-ascii?Q?qxnd+GDEhkAOSdUBKpdS3myN6VPgPkFXG/MlOvEE0MhcUSvPYlu0RaMkOoJt?=
 =?us-ascii?Q?ME1sd8CugyW0D6Csc9uwxb2OJeULjqz8H548XjYcC8n0m2aMbgtePKo6b4Tr?=
 =?us-ascii?Q?WDYpVaFBhwgk0oaKb8LpRN9ZTKvFvtfb/ZWHCE+11Xm4B7mfJAaaDE9Cyhcm?=
 =?us-ascii?Q?g9bxueOcM/zVcojBcIsKyWEOMOpyJE5EYRCz2wP4Cev8JHKFdZ1/E2HMy8rC?=
 =?us-ascii?Q?fE7uQvy2KHhps4ED4/fyWPcBczwbMtDOxeYMf7rr5p0X5tHX2zYpHDCL1xwE?=
 =?us-ascii?Q?aZxd+hDJL+3was93bmyO5GoP6z7cGyJ9Jair8I9hFJkEF6+hb3t8TdDdwiN9?=
 =?us-ascii?Q?GmuzO+p0cmclRG/8I3DTEtjiYGgH3aX1/T04U4cAXAHIAjaaoLRfbZu/9mxi?=
 =?us-ascii?Q?OVBk747MtVunqODiAGDdpY7L/pAbPNYyOKY8THbgF+hUIaUuo41rICABDVdb?=
 =?us-ascii?Q?Uz6JmWN9SJdCBJASZlji+b3tE7LKyrjBY/1YBvxfsFYGWcsGnLBXvX93V/xJ?=
 =?us-ascii?Q?SUPhUtLJuxKoTOQ9w5zjWhd6hpvvtzAunlG8hnz78ZV1Y+zsrsOlEZ90+1Xy?=
 =?us-ascii?Q?0rh7kBC6w8u7OQwTbMq2U41iOHtK6LmkuEKMhwXctSOjtL/EChzYFo694loP?=
 =?us-ascii?Q?aoAIDhDTdv0qA3wafT8SHsvgyCE8xrGqEQWxvQG/CvfeFuZtJ2fhRRDY34Ry?=
 =?us-ascii?Q?V026sk2Cf2/HOER04A3Jb31IZ520gRULgDhGeyOmauF6qzVyMaK58oiw3Nsy?=
 =?us-ascii?Q?Su4EH9BGkgKEYk0AjEccQZyTa36wHTRhK+usNWkOdbkN9pPW6q9gJ33CXEQy?=
 =?us-ascii?Q?ES7EvjNtRUfUnDm9XqrYzjVa174F/U3ynyHQZce2OHMf2lWQV62Vf631mPfe?=
 =?us-ascii?Q?44HKR6zeukhodk0lRep4IGXNhuiE/Wt4eO+gAYX+QP77SPUoBsMoyU+hfh7D?=
 =?us-ascii?Q?aFnmXyQKP5rzn2/umhivkNyfDyq/bpoAiAqqfWiJ6Udtn5vkfSQC/E0kzrhw?=
 =?us-ascii?Q?/astl+TVDus1O0XeYt0yknIcGG8AGskyl2QEyUgHZZgwI4dQzKGxX5fUl+a0?=
 =?us-ascii?Q?7emLI/QDWTDmZg8OyJ0jf/3tZLZRQjdpprhUjFTclLZccPhYhgd0YhrWxabW?=
 =?us-ascii?Q?btnDjbpevA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 842707f1-2d11-4a14-cd39-08df549e381f
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:11:03.4003
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GSQrf6b467WPo2F4dLs8puYtmrV6YPyGKsN41s2MezwGHHHG+8sy2ImZQMbBHudn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8656
X-Stat-Signature: kjd46tahectd39cz8994psxji4c9wera
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4B98580010
X-HE-Tag: 1796674268-625871
X-HE-Meta: U2FsdGVkX1/s2J5b4kFdzwlWep5R9LXgKhppHy364abEZUGk67Kwg76RSrE7EqLFKItSN1iAgtYFFhPGeHqD9GYWLEpqVS/LAngM2es0JbWex9sQtqz6Z9w4+FhhtOTFdtq+2+j3/XszMkJ/6zJl/C50d634bgFkiaKrPD/1FfhoL394UfBHtNoK7jT98CoDHShZqUUfHI8n/f3k4gs55ZzMUlIKxJcIhQIl6iKKjwbT0bzwRF1rTBQsJOf6ixxo1JxbmY7S3nvfagN3cB5oZqNemk4MQS4CSer3Dyt4Q+wT2aQtIgKxECusN8ZTuv0XPmpM+C5gEDXZwjY64oLNdS35wBg8GbDqCfZGlVh1faAgAEd4uJ6X8uaO7Rn5RHVM4m+w2lltV+2r8YDQtEiEjBWNqRXY6TMVN7EUWZt3elvIZrTPa0uMC2QFiwHypx1KBpMri2QF243J27C21B5mKfbfd48NSUHIIz5/b4uVyscc/KOK54Ow8eZPjz5Kk+FR134QrPtaXNyJKjuSk6ScbrL8Qfm4oxGbfQgdbakrflbZ2ylWCLOaTHWlMoFMep4JZWwKC7hPDvk2ePV8UgskC3ESwR7Sq6FB+cuyFKUIdGpaP+ihWgCL4kV1NxXHo3ZI5TCGadHST6TZJ6BlI4igUayMi1+dqbj8Ggb+P95VxqgFhoOsmcrILV8VpEiO7KItFbIbR0uSY9Acm2HOH6eTT4TVRahMIk4DHFr2zYa9fFZPN4r/4z03OhNFoyUEMHZg73VEHmh27d5+o6PaaPsJKfXQ1xB3OWWGTG17OWDiliO+HPYPk2hn42cjO6lVhp/anTjnIN127iHtHCvBS5Czh/DeMru+RPxf2uB/NAxCKT6FgQpRuHfSzOsvHKTl01EreyqYU6UineGrtz+s0WsUsooYyAS++Ehy15TYEG1xbo6sSPrJY/iSFq9Wm7K+79OT79N9nRrpMiL2hFv8CfL
 bwyqTDMe
 iT3gRBG5Afzbxy3urDbkalNBkevwyEETo4f/tf4TDBTXjJEoOXlv1t/3t/gsuDU+5nnpdBRD1r3LBoJqBIHFWnwZgbc+XeMALoQA+FICIIn6HBQmG/fcOe7uVTX0jfeyrVoX8gVstG25gooVX5r0HqdWZWOPDB3FmLOOd3//0nDsgSia/dt18h2g5el5SexCua60ihPm2kCFsCdMOTu85FcNPLgK/S46pER66BAECUNrNbCJGzmPAmJb2tVTpDBnxauBLmXmAXVW6HwT+WU4+J0N9+JsIVuc+mpdsolFj119nM1GE0w2d0o/Hklv9Y7/GHFRe6AOat1FFcRhiHgEK5+ukeFpEOcrlys9COGqjxTd1dObmXlBysj3OkHQy+DMOblA4EFWOUCmebI5dfuKLpqI3YDQS/Rdfc93GUOIeEKEvcwSkafZd1CjLC9/eU7jMjulUaFugHO4CSidVh6w3tKyPYhD9B7662HInWKaVyYM5eiPKf48nHDstpJUg7TidEZVgl5th4EA5M+og3XvpQhePwhBXHyQmjc15Jp2+Lkd9rfKwMbUTDDvre1eGhnFGsu4CF+2zGuSyw4E2iw71Ijben9nNzgAgBfRBa7FwVCwBNHyHwLyj3V2tfMdmmN2qhEKEcqQ2ouPOVkloc1Pu3QIIGD3yGO6v0k8sIVpTIZFpEZfE4oV+/lVDTvITTyjV2H/27ABySIItiV+YbWNPLQkpt7bQVqVXU/Rd+OpGWKem3rvzyJBqHULtA61ND/ADnFsilN0joN7gCIKNhCrv96BO+5KhGoMTONkTWgpSmQd9ncsH0zr5QfJwg3d3mcJLm6bSsH56uvMO7t1AZK1MwN1hP4Gx2RHFx4n0jPT4gIHOatsojnnzdGddPAqvMcQIqRc6emZhLhYofmoLdKghP4NaS0q4WAlRWkm8R0QWW17Tn3EjCWBz61zawGKf/t84HgihYNjA0x8dXRGTEae1qmLThJsn
 Yu1RfVSA
 boHpD4xEvIGdacMkg9eZxEthjzFo9+596bcRNNH5n4trZBDe1xi8AA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4 Dec 2026, at 23:06, Lance Yang wrote:

> On Thu, Dec 03, 2026 at 11:17:49PM -0500, Zi Yan wrote:
>> A device private entry is never followed by GUP-fast, so there is no n=
eed
>> to clear the entry to avoid it. Furthermore, clearing the entry create=
s a
>> none PMD and a concurrent zap skips it. set_pmd_migration_entry() migh=
t not
>
> Nit: maybe "a concurrent zap or mremap" here :)

Will use it.

>
>> hold a VMA lock nor a mmap lock. As a result:
>>
>> 1. When racing with munmap(), a "bad pmd" can appear, deposited page t=
able
>>   can be lost, and RSS stats can be off.
>> 2. When racing with mremap(), the PMD is not moved, so the new address=

>>   faults and sees zeros instead of the original data.
>>
>> Fix it by not clearing device private entry.
>
> Right. Going straight to the migration entry without that none PMD in
> between:
>
> before: device-private PMD -> none PMD -> migration PMD
> after:  device-private PMD -------------> migration PMD
>
> And, took a quick look at GUP-fast and folio_try_share_anon_rmap_pmd()
> too, and neither cares about keeping the entry around :D
>
>> Fixes: 65edfda6f3f2e ("mm/rmap: extend rmap and migration support devi=
ce-private entries")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>> To: David Hildenbrand <david@kernel.org>
>> To: Zi Yan <ziy@nvidia.com>
>> To: Andrew Morton <akpm@linux-foundation.org>
>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>> Cc: "Liam R. Howlett" <liam@infradead.org>
>> Cc: Nico Pache <nico.pache@linux.dev>
>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>> Cc: Dev Jain <dev.jain@arm.com>
>> Cc: Barry Song <baohua@kernel.org>
>> Cc: Lance Yang <lance.yang@linux.dev>
>> Cc: Usama Arif <usama.arif@linux.dev>
>> Cc: Kiryl Shutsemau <kas@kernel.org>
>> Cc: Balbir Singh <balbirs@nvidia.com>
>> Cc: Alistair Popple <apopple@nvidia.com>
>> Cc: linux-mm@kvack.org
>> Cc: linux-kernel@vger.kernel.org
>> ---
>> mm/huge_memory.c | 7 ++++++-
>> 1 file changed, 6 insertions(+), 1 deletion(-)
>>
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 6305b4e2a6b68..91f3c7e7a044a 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -5223,7 +5223,12 @@ int set_pmd_migration_entry(struct page_vma_map=
ped_walk *pvmw,
>> 	} else {
>> 		softleaf_t old_entry;
>>
>> -		pmdval =3D pmdp_huge_get_and_clear(vma->vm_mm, address, pvmw->pmd);=

>> +		/*
>> +		 * The device private entry stays as is since GUP-fast
>> +		 * never follows it and folio_try_share_anon_rmap_pmd()
>> +		 * below never fails for it.
>> +		 */
>> +		pmdval =3D pmdp_get(pvmw->pmd);
>
> LGTM!
>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.

Best Regards,
Yan, Zi

