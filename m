Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B776606A33D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U5eiI7Eq
Received: by kanga.kvack.org (Postfix)
	id 978426B00EF; Tue, 15 Dec 2026 16:14:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 929776B05B1; Tue, 15 Dec 2026 16:14:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7F1036B05B6; Tue, 15 Dec 2026 16:14:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4B1606B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:14:15 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D6DFC1406C1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:14:14 +0000 (UTC)
X-FDA: 85547470428.02.461F8B2
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011049.outbound.protection.outlook.com [40.93.194.49])
	by imf13.hostedemail.com (Postfix) with ESMTP id D12D720013
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:14:11 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=U5eiI7Eq;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf13.hostedemail.com: domain of ziy@nvidia.com designates 40.93.194.49 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797369252;
	b=gJHrFriAflKffHNsEXShy7a//DGSTQcyW8m3wF+Y5ba5YB9nYZkOGnWewShcWwSKmW3aUm
	UplzRZ3CroclgVSzE/wNsCUY/QZUJx1BPGqcakDzo7Ok9ZyUuT40Fgi95VrbbyN42cD6Sv
	pANrsLzyCfC32gIKQ8YJE2MDgHvEG+8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797369252;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=js4gw7vcEOotPVkoUYzT6PE/fIoQrcbIyFnpZDmDYzs=;
	b=deEuZavxolkZlNdjODzyk2xJ2sx3BSnJZK6f5HcgjQFQYeG57P1NdDCudtf+JgTVRFJa+l
	7iXUUCqEBAwiwCCZLxE2qesOxyAlLOmQh2IoNYlKVexX6DkfT7KseTk9aa88+VxlPI71cJ
	dhpBUmI1uQOpMjAVGMsfCHxowMkcfks=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=U5eiI7Eq;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf13.hostedemail.com: domain of ziy@nvidia.com designates 40.93.194.49 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nmX+nGMFGYPB5omPDoOgVS4+PmyJ8747J+HguNDpTkaZGcPpWv34/OJ3rZeOyczFwyGFgxlBk13HFJRJZhqq+NCHNVdbHCtMQ+OR6VXi4oC+E2ow3EjfRedtNbLPY8+06u213Wn55a7BF6VGTU3ePsj+Amp4YRp41BKBuz48Gt0h5iR0opDw6WqCH6pA64gaTKiLZEqvPaO1T+pTb8PF3Spe6N0wugflnlv2hYEXXkApPZkEAVTEPP/Ebll9/FZEv5QU+v47ImewkJlu9+dLxGyGPTtPUGSu2vl5SXtsAikjjf6AtXIZ8IMLdStMAQE/FPEkGTcIC401RljCSS/51A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=js4gw7vcEOotPVkoUYzT6PE/fIoQrcbIyFnpZDmDYzs=;
 b=Mbt2zHXAoLBJY8i73ImI51xQiNE5+y7EZ0sIzQwAnBDN0ZEJSFx0EjbajJpTbcK6usZDXw3j2/WJEi6hAHPGDiKW8p2A7UM0kufqW8apdz+Z+qT2iuYhfNbLw5SQ6gn9aiak81nddqDZfJtgCRm3L+SqzLZBW5/kL4qBzdmdZR9VkB4nDTi9nlz1Y+QmjRxURhtkVbcQfuJE9WVzvqMqlcwrserHP7rDE1YQENMaLg4cFVgqV0mc+Juy3xyWrJcGhci+lhMeE6Jk3mQkVgor3p6dn37TF52CptO9wr5NVgLhZFw7cZ8P5q02IWxZBFERvREZlQN6IGxVED2Lf5ljcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=js4gw7vcEOotPVkoUYzT6PE/fIoQrcbIyFnpZDmDYzs=;
 b=U5eiI7EqllmsPjo09LS1qqrq4Y8wRhG0OtnJh8oq13JbHxHUvSb8rKqbhe2YZpPayt779I15HwpQXU8C6R1335aIAFMFLTBa6qZWb7riuxsTFeFxafXRQ+JpgXKnLmhaCJ+LiS43OKTD43nkISsYndu5maf7FugZFE84sVfSq5fMvKNnZHbNEZJ3ee+O7N9Olfo3LqVF7vyXI0m4Wir5T54BOBExEFl6iu6A4QykuW4H33AMOle1OK+oLf/sJyDkhQu4IsVspAiWlxS+k0TeqZhTvMfex6cqnaB98u0NQblo2vwP2jgBNUfo27QGQdgqECLXy1Poj5dkS2lTsmbKBQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by MN0PR12MB6078.namprd12.prod.outlook.com (2603:10b6:208:3ca::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 21:13:57 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 21:13:57 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Chris Mason <mason@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Kairui Song <kasong@tencent.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Date: Tue, 15 Dec 2026 16:13:55 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <081E2BD1-81A2-4A66-86D9-6B6A4BAD683D@nvidia.com>
In-Reply-To: <e0db93c3-9b96-49d0-bd82-f25af90c9066@kernel.org>
References: <20261215141331.35341-1-mason@kernel.org>
 <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
 <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
 <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
 <DA1A5DD9-00D8-4A7B-A6FF-928E77E12B0D@nvidia.com>
 <e0db93c3-9b96-49d0-bd82-f25af90c9066@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: MN0P221CA0003.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:208:52a::6) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|MN0PR12MB6078:EE_
X-MS-Office365-Filtering-Correlation-Id: 72eed92d-40c3-4922-7110-08df5af054e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261026121527099003|261009223027099003|261022075727099003|261022113327099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Wt3bcXgtdWrgirxitGfPbgcJTQYwmEgJpzNDCg0JwhH4uVVvu7cY12IGX8XOefWRkj/ZA3Or5AdhV692aHXvabd+q9CP6yQFj4xF25zSYhYTgMvqDkV1jydQ0lUQ3+nY6xPkMtkKoVsYW+Xnfp8fd+j+Wp7eviIlZNtYmoEyK6/X0I8HSMsbP3ZNlddLmMBDBRSq57kwsrO5e57IGAm+2FI7qTGcjsvEEOIUHpSuW4oLUiYvU0xDlQz3i+sWuKwe+4gCT+fcYKjizPkFnGmOtkrpdNFMziFB1FOiWsbE5GutNZd+vq+Oa+y+4QcNiknfloAzDAkXRZe8wQstj3EtJwSZ5ZaZ9cXfMnvHe5g9W8tTA0zTVDgzRuPozhs2i1AvF+ux7yplN+2Ih78s/h4K1cghXuQhPYJ40SeOA3bvZmA3DlF+qF4EXE8FghlWZd5BPSBDTSJptFaDuU6ERy8R1+JUBXQ+kjB+WLdlhty+6ULfzxJ7RbfzcDX5R2NMu4hpJjpCY7bCAb7mhkIKRXpTD1my5eLff1/n1Z3CwANMbYAeBlHc86u8cijUNfpu9IdwbWOreDN64ljakpRdPwd4UQnqv/YIdjFVLG0qIk7cdawExeDAGKHSAwQWLJFfZ4KKv+OhYW8Q3VP1ZTqkyAGf1DLwk4sDRRj7Z7fyVQbcyIA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261026121527099003)(261009223027099003)(261022075727099003)(261022113327099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TlUrbFpDQzNyTEw1bXVNWWhFNEJ2ZGtkblU1NkNxbUprbW9tbGg4TEJtVEVj?=
 =?utf-8?B?UkdNaGY5NzYzeld0bEhVY0VOUVlyKy82M3RNUElUNHBQK2NPemZGZnozSHpo?=
 =?utf-8?B?L05QcG5tdk1mc0Q2QkhVR3c0Tk5JS3FLalI0UXV6bHhlTGROMXppQ0ZpRjd4?=
 =?utf-8?B?aGFNM3pEWXcySzRaSzRaVjhKaDZvM3ZOeWFEQ0ZQRjFtUDlodTdEdGV4WEp4?=
 =?utf-8?B?eHlhR3RsbTJvL3FWRGxNVmM3aVo1N3ZKTmt6MUZBaGZsZW92RFgxaTlBQXli?=
 =?utf-8?B?V0l4d3RuYktTZklWNTJScjRmZGJOMTlaNFE3ZHB4TWpwTHBDSFd2R0tYaVNr?=
 =?utf-8?B?Z2FkNkgwbmJ6cms1L3I5S1dRam5ySEZYdW1OVnQrS0x4blNoSkoybUtVdWYw?=
 =?utf-8?B?WU40cGp6QzZOV21VdHNRYjJta3pMYXM4K25JRVNPRmFkS3g5Q0lyVHljZFFs?=
 =?utf-8?B?bTluU2NrclJRQWhjUkdRYzRZRzBFUlpkZml1cWpjN1Z0SlM4a0Yzdzd2YnBJ?=
 =?utf-8?B?OERxcWtyM1g3alUvRVhZV1d2cUc3ZWYxNFNMYlBXVlcxSmJ5OXExcUxySjAr?=
 =?utf-8?B?WXRFU3diOW1kOTJlU1NZcHNNNTV1L2dnNTd6MjFOUjhPV1NHeStLbUdlNzd2?=
 =?utf-8?B?aEVzMnZWTGdiL3pjMGxjNTNPbzdLZGp0S1JFc3JUTWIzM3JpUDROTUszZXFU?=
 =?utf-8?B?OVdQMWoxWFRXemorNWROOERldGZQcFNYbzgwbHhIRlBhVTVOOEUrck5xMEtT?=
 =?utf-8?B?ZWpXd0xCNFpSaHhtVGFTVU9DU1FGMGZpS2ljdHdIR1RUandKWkpUOWNOTmtX?=
 =?utf-8?B?ZUdFNnhsdk5Ld1hCMHFQTVFIV0dtNWNld215VHhFWld0Y3Y2VWxNakhMS0gv?=
 =?utf-8?B?cHFqZTZ0UTRFUEVJN24zMzRoZXcwVUVTeXUrN3NvRFIySjBjV3luZTdaNVhy?=
 =?utf-8?B?UGN6V3VIQVBLUFhCN3o4NE9hOHkyNndjLzcxQmI5K1ZkTFJpVUxQMGRqZDlq?=
 =?utf-8?B?NzVtb3hZd2tOY09sWDgyVEtBZjJtWDRGbFhmUGdXaXc3K3RGWmZpQWl2VTNm?=
 =?utf-8?B?Q3VZa1BTUmljRHB0RWJFU3N3UDJTMlhQVUNjcUVFWGVSZEtaNUNaZ1E5NWhZ?=
 =?utf-8?B?RWVhK2IrenBqWTVlR0hpeDZnaXhyNU9vVm9KY3gvZWZ0d1h2eHE5TGJzaWpD?=
 =?utf-8?B?YmJFdkhWQ0FBMjU5bGlmU240UEpsS3FLaXcybUNkK2ZrdnNjQU1zRzJ5V09a?=
 =?utf-8?B?ODZMaGdLTkNNOFlFU1hMYndERFRxT3BBMG9sUXdZUHgwYWVGVTczaG9lSWVq?=
 =?utf-8?B?UHdyU1NwalNyTnYxU2xKTmNiOEpsc1Q5Y2UvZlZvQmlxenExUW9oUlA1M3Rr?=
 =?utf-8?B?M2pQUUlZRWdxYWNwRzFvNU1rUkpLbDJVTWVvbWszWVFwNmxVdVk5bjhtN3R4?=
 =?utf-8?B?aXRKcDFuVXNjUjIwOW94WW95WUw3UThkb1BRWWJWdGRFYTB4WXVsT2xMSHJm?=
 =?utf-8?B?Ky93TGl3T3l2cWNzWW1wOVBEcTB4Wm1zblZoODdHUkpZY1lFeXloMFhQVjAv?=
 =?utf-8?B?dXlwa1JZN3lzVVVHNWFYMFJ2bk9kVDViUlVZTnNTV2pVam1Ka0xYYWhteVRm?=
 =?utf-8?B?aEIwbFdWMHc2UmY1K3FGMzBDM3ZqV3BkblNHVFlKN0dBRzN2aCs4NDJrMWVp?=
 =?utf-8?B?WGdYWjIyR1lQbDdVVjdKRG9pQ1dHRTRxckFGWFdkQmp3QlI3NkppKzFGYld3?=
 =?utf-8?B?a3ZrRXlLQVd6dkxXUkJHMUl4VUUxM2RsQTBwaDhBRC85eFlMb1Vmd2RlQURz?=
 =?utf-8?B?bGJUOTRmVGZ2NmNudjNhY3dCVUZnTTB1emowaXhpemVRdGR5NElmUiswN0pV?=
 =?utf-8?B?UEkxbW10czVpTXZVcGFlaHVNN2Y2dDRCVmlBcU0rUzd3djlvSHpiUFA5aWZh?=
 =?utf-8?B?VlQ5WVh4US9OUEtjczNhdUhFSHV3NVA4S2VyQTFJcTdsZEl5Y3hCUmNWOC9x?=
 =?utf-8?B?R0Y4WVN6VFphTUFGbDV3OVhJak9ERTdsZ1FsYW80Rm1sZXRYN2xIekV5Q2lk?=
 =?utf-8?B?ODlRYVE3ZXo3bVA2c2tSNHdSYXRaUGZnZEx3Z0Noa2ZIT0Q1c0dkamgxV0tZ?=
 =?utf-8?B?K2lWL1UzOHdBRU0vcXVWcDYvSzQzOWRIMTN2a1ZjU0lzS1dOU1hualBFeEhZ?=
 =?utf-8?B?bHRER0FJUUJSUUduRitIajAyZ1U2WHg5SkUwK081aldQeTlSWTF0Q0c2UTFh?=
 =?utf-8?B?aG9OTzhzYzF3dFNvMzBvQUVLcmVQZnh3UjE5SFRHN1N1MW5HblpmTmxwS0Qy?=
 =?utf-8?Q?n5wY2p4lVbE2qySbed?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72eed92d-40c3-4922-7110-08df5af054e3
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:13:57.5772
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kazMaxZe60TaW0TIrh9hA1L+of6qe8CQX65Fers1OTD9imQSn5CeV/MpwC8rPWJu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6078
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D12D720013
X-Rspam-User:
X-Stat-Signature: d75sy7frzt46xzkf6s6jnbyuzgptjxf8
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797369251-681187
X-HE-Meta: U2FsdGVkX1/W6InTCwi44Ogssz6QzNuTIZ60wp7eXfPcZmcnou0nwtUfHPCCmVTZQm5f3T7AXZD0YWRgOuSE7TAnazIjIaRrNq4adDg8C6SGG6/fVUE9jEE4o9DXtXgOXE6EdHIuwRK5EoonTFxCpHUF6DkLDeBPetEb/SSf6kGcZluXnrw5DMZGXCa13uKBRvgm/QQ6CPyOhZ4EXMmoXd9dy8hpWwjmUW7kYNijSGJFu0/caOwzp/Jo5/O1ewS0w1jI9oBuGeTVIo8g2c08OyQ/pbxo7oOeuIqJY9Uz46t/VelAbsTzwxQ6lCiWelpCewu2+7fyESpZNyEof68wI2x2/f7Pbq/K4lDXDvxY5hGA58Y+llq945PfEw7uTEwQ79ZnckYHXvWdQLu7nUco/c9YnSOjBaDoqIxZthiD1/fEQYgUPmKRYkprxN5wIOxe589ND51/9vgYaAjNOobFpb/2oX7KlET9afXdCAmG1WCe8ddBFdty1/ZKmIv6QSVPyjIr1heGR4BRKiyMV7TloD7c2KpQY5Du5qrDUnoQAvvPneWyRC6oBggheH8shPEn2Cwj5YTjPpSlMCVVEZlIoHAImCVqzsg6Xp88ASZQmctNJTX5/CbFy0cS2s6eIKNnQ5eIJ+ZRG/zxK1ARxiOHCp1Z7t0mMweNaeSLCWu3VWXgzZ8Debvuv+7C7WiDbg6D55/HfcDqUZUiB7Cz8xJRndvr2zhNnUebLadjKAX59HNFzTjNOVS095HCDzgVza9HiBV4Or96edX6IDaXPXKE3yCOOzn5OhQeTu9yegF8znHyJwKvRSgk+tSlxKQOvEmmo2NJlLW2E2rLFHdbbAWbvgZ0Y1YnyXOvKKPjoO53/j6/pKmADsSMd2MKefGGql+44Oy0U2mze+QjJf4FX2Kih2n0Nr0eyutFwbCuyN4V1Ts92I5TifmTLqd6HAmMnErl5Enlj6jqpOX/jkd7Hyj
 e3fho155
 Orc6bEQJw1eavQtnbr/M/xO7KYgm6CCGsd5/gObEI6EQcPc71navWo33LeYxIk2Fxh2AHEyUr9ur8IE2ZCGnbPMw5UNkQ/l9FBozxp7Ns6xxAVELR8TSxdGm7rAlyEEFF5AuhNnjBlIMDuwgARIYzFUQra/sNIi+L4MWapa3eDYlbJ6ey8hFz+viySN2Qo24ERu5R+XLE+/UWo3hcPC7NogjxD4fxXUpz7Pj7qtFtolDCpY66sOwk1arhaSoSEiFu9zBKG2NvUlZMX2lMo6bPXo/5U2KdDNmt9QEDiVStvLxN5pSbKt8ce2S+75Vht9ovGWULrYj8TNVB9jKkMSyF1XRa9ncfklzuCwdFy8iTaPIfWsdDXgQoSunkcjnaI2QRIXHBlBJcJg10w8SLHS1JtYyXFmZwwB+C7Y+Qp2MpsEIhaSgE55v8K/1dKrtwrmTgcgE6pyizqmtKpEDHMO3Jv35bNDkv3IyazRAeQsG9K13nXmX5UYqtSATWdXSGO3YIRW59MfLGl+5Moqi5up72aQno8N2aJL94YRGR3OeebVhRpovzMsOpORWYM39tZ5yJdCLdVHZGA8D+nweACCiwk2ZRWSBgfoX1ESPx3uZxC3WfuCedTdHFc/YKNZf86KWJecalGABTJqANepJPhcIZEWpiSdiq+fo3DBnh3wHFrAdiYBi8EslWbAX3G1E5r3EHHveuv6SfjbTdMVVbb+BSEgOhLUalZdBfBCiWl6zhHqR8ZUL8i1B2wuz0239r4aOIUCaSaQ50VQsvA1UQ5sG+rVSApz4UabyXQQBzM3eJZGp6ZHjo8aszkr0V1FzeNRyDFSAQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15 Dec 2026, at 16:12, David Hildenbrand (Arm) wrote:

> On 12/15/26 22:06, Zi Yan wrote:
>> On 15 Dec 2026, at 15:34, David Hildenbrand (Arm) wrote:
>>
>>> On 12/15/26 21:16, Linus Torvalds wrote:
>>>>
>>>> Well, if the oops is reproducible, and there's a simple patch with a
>>>> fix, the answer seems obvious: apply the fix.
>>>
>>> Not that one, too shaky.
>>>
>>> We have two other alternatives in the meantime.
>>>
>>> I tend to prefer my simpler fix (don't split something that is getting freed
>>> already, doesn't make any sense to split in that case):
>>>
>>> https://lore.kernel.org/r/77eecaa6-1a67-4f0f-a738-3566164415cd@kernel.org
>>>
>>> Seems to restore the 7.3 behavior,
>>
>>
>> Right. The only caveat is that migration code can still leave a weird
>> folio with refcount == 1 not on LRU without PG_active/PG_unevictable
>> for speculative getters.
>
> That's a different, older issue, no? And the impact is very limited.
>
> I'd much rather fix the oops as simple as possible in 7.4 and then do what you
> have below separately on top to handle the older issue.
>
> Or am I missing something?

You are right. Let’s use your simple fix. Thanks.


Best Regards,
Yan, Zi

