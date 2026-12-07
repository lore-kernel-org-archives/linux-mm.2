Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3B77606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tSGCNb/U
Received: by kanga.kvack.org (Postfix)
	id 943856B00EF; Mon,  7 Dec 2026 14:27:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F3BD6B05B5; Mon,  7 Dec 2026 14:27:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80AAE6B05B8; Mon,  7 Dec 2026 14:27:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3F0FA6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:27:04 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B96A2C0AB1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:27:03 +0000 (UTC)
X-FDA: 85518169926.25.61913DD
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010041.outbound.protection.outlook.com [52.101.56.41])
	by imf25.hostedemail.com (Postfix) with ESMTP id BF5FEA0018
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:27:00 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="tSGCNb/U";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf25.hostedemail.com: domain of csoto@nvidia.com designates 52.101.56.41 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796671621;
	b=gtXPq63g0lb4hdFfeOaq0+YONNSPzEGGVmt+YxDmwfUjx74FalOKpbuCpb5L7aNO5ppl9D
	bOrmYwMkDXJlZLHln9fjhFEfWRZUL01/3P3/d4mZAMvulRlEaQgxEHUKjm13/05fSv7a5G
	Lh+QuDb0Z+Tm0hjvVBqVrCiBLi2e3Vs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796671621;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k0SrYnWeBqnAKD33YrgQr9zvmUKKbpeT5xpFdbtlZ74=;
	b=MTVXLgUO+Ng1GcNgdtSmdQUqN/1UqZzzChttmUuCfo2/TGLe9jVG8o6Gqo0zl7HagtqMfg
	w8Un2zsmDjTxm6Xsk8NaL6OQxl8nXbX5PvS8peoKqSABVnLCgT/CWdzw0K1cGnuJTuk/uq
	lsNgzYCxis/iBUaoMABqDsN8rP8V7ZA=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="tSGCNb/U";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf25.hostedemail.com: domain of csoto@nvidia.com designates 52.101.56.41 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T5U4bgW/glJEAPAc5JlFoJGClZJ3jFr0OkhVK0W9OCc/Ufywq1uBW9TOwxBq5I0gB5WaJQ7KQAebELTNr71rVTaaXKfNmLn1qArWxzbvToI5ubKBxUNkYD1jZWilvYqi2LLlTvt9QOsWKV1zR44+oU04HowZz3c8AO0tk72QKwjsHXRTE3aFSVghjcFD1Ln6O/jSQ01qau5HfztqSTZGe6YFPoOG6My5CO7cKKQGoYCgQZReDc4BJUirdJ94XYjXXsb468G6CCUdYzKe1xykQJ7Uhm00/5T+1pVuExXIsBpz4oLNYr6urxRHhRxPuZTe2j47p6JMIdadW8hnZelFsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k0SrYnWeBqnAKD33YrgQr9zvmUKKbpeT5xpFdbtlZ74=;
 b=d9HpX04Ls7uKe0P+JeQELeFSXITfzcz/F3CNJ5Tu4IjhfZgRH0rpASFjI75HMp0dAtK2un2nmaQbkvB3yAKvMr/H029fyFMMtyougxg/Uf2gpyTwiNMcaiAa6KDNBdrs5qI7bQQxi5q7zwQSY1cvUn+t3jJNju69MrOFqC2sHMNW6VYbI39THcClR/IHOnlVdswwbCKnZd4/ZZTXhK1J1M7TZHBRfXx30PrvJcLyUNaQKoUIkU180Y31C25l8mbrT9HV03obyoWzLP7m+lJJcsHMIheI+5voiKr65cjo4Bc2A39dsrSZzsfS1mgaWhW1xqdEHvPCLFLtrFy6b+owlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k0SrYnWeBqnAKD33YrgQr9zvmUKKbpeT5xpFdbtlZ74=;
 b=tSGCNb/UKtmiOjUl898VefoagdKenmpEa0SpGTERtV0EBpqfdYMeRNhGFxCgkDu1HsNnfWJkygaH9zymqqsPtBw+YWIgX3Y9HfA8lbgyLgyH7NNRbkWyAuMGz8zWWbxBlVEB9+sadGT7jKZ33Y9b16ke11ooGg8SIq/z1kzwFjNQzpoFnq+yaXj5VnLgRxs4kSASLykY4w5IsH/TKykqnz86oTKEYifcN9tHlWopNN0kLw9nWyl7Ca8vHmPzIyEwDb68GoEhwn0nt1yKw3tmdcwQeJ1mWFnTk/AiEPap47h+pJEM7IuL9xQYad7SGZHG3GNl9giDP+I9jXVSvg0QNQ==
Received: from DSAPR12MB473869.namprd12.prod.outlook.com (2603:10b6:8:518::24)
 by CY8PR12MB7612.namprd12.prod.outlook.com (2603:10b6:930:9c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:26:54 +0000
Received: from DSAPR12MB473869.namprd12.prod.outlook.com
 ([fe80::6b5f:de45:4a:330c]) by DSAPR12MB473869.namprd12.prod.outlook.com
 ([fe80::6b5f:de45:4a:330c%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:26:54 +0000
Message-ID: <cda86b75-dcd8-4958-8f8b-af89d0fe8133@nvidia.com>
Date: Mon, 7 Dec 2026 13:26:51 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks below
 EOF are uptodate
To: Matthew Wilcox <willy@infradead.org>
Cc: jack@suse.cz, akpm@linux-foundation.org, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 John Hubbard <jhubbard@nvidia.com>
References: <20261201212140.1168851-1-csoto@nvidia.com>
 <axGf1SvDeY8TGboC@casper.infradead.org>
Content-Language: en-US
From: Carol Soto <csoto@nvidia.com>
In-Reply-To: <axGf1SvDeY8TGboC@casper.infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0254.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::19) To DSAPR12MB473869.namprd12.prod.outlook.com
 (2603:10b6:8:518::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSAPR12MB473869:EE_|CY8PR12MB7612:EE_
X-MS-Office365-Filtering-Correlation-Id: 911799ac-1594-4806-a2f0-08df54980d22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	faLVFnxjYu8U2m1JpVegmw6Ux4MjoPNbOWjTqrE3Roc+wkNmwE9mkCV6/CvSiueERDqy5jE01I/FHIOA1s3SKc/bmiFJSAyFPxMZUsjjzRl24FGE5FC+fhx/c0sYQ3oOIByt0ME5UVVMVRiBDBfa1wdTnozkkxusdtA0FVH15yyea0Y8m87H+iEQXeIp6hgPPjLf6mR7gAS2NY34BKvrU3dsRsbOZwNlKisHpaNFZ3EarVTbke5PZ1P2H7yQliRWDjLiUmz+85ddlyQaD/ShT4Z3WaVgn7RVC8kCUSOM2Er/vOVbzSlog8nOMBtXkTZ8oAumRPVuf15UUxU4ZuUF9S7rYEFv1U2IPpfSLpYEntneHt2Iya4782lp90sd8/J/duusm4P1vh0aD/bZ5nlwPbzYjYYZX20supWGAj+K2vFiNNGIIaehjAtKgFklzTmgvqcSk4YWdoIaOhv8qFe+Yu63eJC/hMGbFYKB4m9RgVebJ4l3aujAYG1bw2EEVVc2DH4Q6dMG9J6SK8cIm5Fxx2MkRvwOBidEd5pcsQmvhxF9Z1Fb1MydRWWDiCW/15I/mhSb82Jy7XcwSK3VXHrWngCLtE8MX4zcbHPUMaIC6/EZk92c1qj5saU1oqd+DTRVtPlUICd0R3z6XxNNrCBTJ5vXS9TfutHtlfW2z4HBzRI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSAPR12MB473869.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Tm9QdUFpcGdPbk9jK3dSNEIzdGlLelJOWVNieTlKaWFEalR6M2hFY3pEZEt1?=
 =?utf-8?B?MXl3enFzeTNvcGVwTUpCWGFrZUorV21Db2p0RFZiUituaHAzdEhIQWFJSU5C?=
 =?utf-8?B?eXVxWk5MZkorMUtIbDJVdmNraXVkS01BMm5sSmdVVDFjNDNzNTVJUFpPdFU5?=
 =?utf-8?B?ZnVxVmFsZTQrQWorOTN4YzhtTE5GQkVMeXN5RENsTWJjWkpWc0xhTlNEL3F2?=
 =?utf-8?B?K3JlV1RqM3l4R3FKcko1aDdEazVkNzlGV0pRbmdweGc5V0F2RThwNEZNSE40?=
 =?utf-8?B?QUFEaHNkWk5YYXVXVHpUdjdtajZpd3NFaHBYdTY0ZTFMcnFvSU5Pc1pESHVR?=
 =?utf-8?B?bEJLY01DVXlmVHJta2U4YmlPMUQybEIxbDNuMzFEbDBvaVZKcG11aDJ1a3Ux?=
 =?utf-8?B?UkJIRHVJeG9EcTZuTXVIWGFTalFyWnloeEJJTHBFQjl0TXR6eDN1N3NqeTFu?=
 =?utf-8?B?bjlHWDM5VGowMUpURTJSeU9VanBnUTlXYUhjSk1IaVBZQnFWNVBRbEJkbzho?=
 =?utf-8?B?Zkc2S3AxYWxLUUJDK0tDeS95MFVlTGRjQ3BjdGtNSTJ0TE5EV0czb002SVBs?=
 =?utf-8?B?d2pXdkRwTWRtaVRCc0tsMS9LUy92SnpWZmlMaVNBRHZJL0crVURFTndaVjQv?=
 =?utf-8?B?V2lUeVdsUkphMDJoWVVYbE0zUDdkQUV5U2NVOEFtZllMcWZxREdxYjhlQ1hy?=
 =?utf-8?B?OTNqckdVajFHY0xpdnRIMkFSUjltWnhMNlQ5aUphVWhiQlpGTzc2aGE0NFhx?=
 =?utf-8?B?TkkxMDdEUHpkdHExN00rS2RwNzlNaTRxajRSd0NzT1E4WGJCemw4NGVkYkpq?=
 =?utf-8?B?S3lRcm1OMlAyZGpJUDdBRVlWV1B4LzZ6YUNCMFN5MHFWb0VQbWlnVmpmNXZm?=
 =?utf-8?B?VVB2VitsSmsycnkwbU1NaFFCNnJxVDlZM2lOVnN6ZkVPaTZ1ZkxLUytCOHp6?=
 =?utf-8?B?L1lhLytRMlBGYkNCOHRnRGNxZXhmR3hvcngzdUpnK0JuSlpGNnVoS1owTUdx?=
 =?utf-8?B?dTlmWkhYQ1JBMzZWZnNOWEtvK0o5OFRmbkFsUkxqdWR0RnhmaVNIZ3RrRTBi?=
 =?utf-8?B?Ri9CT3huMlZSeFNsc2NTZk1Ka3FKRjRaREdKb0VOcXRDVWNieFAyb1lwYStr?=
 =?utf-8?B?ajVQMFFTVTNvTXZKZlZLZ1hEMlVjNXU1MHQzWWdJY0hSNXVIMnVNZVdVT2p3?=
 =?utf-8?B?ZWxFaVBaeTgrTHMwVnRRYjh3aTc5RTVkdXRvbUJUWlcreW1LTVlKeENjb3E4?=
 =?utf-8?B?b0xlV2hVRmdkcEorNDB6MjJkVlpVbXNOQTlVVkEwaC8rcXdCZUU5STZldFp1?=
 =?utf-8?B?Z3pxVGFabVJLK2IvWlRhQzZzY3NLTnA5aXA0aTVZL2hVdG1jTmZvSFZVVlMr?=
 =?utf-8?B?T3N5bTRhQllyUHhzVFRCSjliUTdkNDFQdklGMEFaZFppUktxL3M5U0ZhYjdG?=
 =?utf-8?B?VVd1Z09jeEljYXhESEtxRlVrczJCaEp1YnlJK0hsOTR6SHk5Z2V3YmtQc2ly?=
 =?utf-8?B?alZna2NNVzRXV1lLcDFTeWFKMGNNejA1VWc2T3pTQlNYemMzOTVtdlRSRDl5?=
 =?utf-8?B?cElIa01kSDZhejNpdG9nUmFreGdaaVlIR3laMys4Ly9BejlSMGJmVG1jOUlp?=
 =?utf-8?B?VnlhZUxvYnBKWVpUNFowaEI4dGk0Q3IzN0pXY3J1b3BHRFZuRnhROXpjM0pK?=
 =?utf-8?B?Rlp2dE1iK2pzbDJqcEFqUXZGa1NOZW96bndtSmwvRWZIeHlZMjllUjgweGFn?=
 =?utf-8?B?R1NHOXFHeU53bFJpa0Fna2JSem4ySWJKclBOdXg4eHNiZ1cvVjdrK0kzYWJ0?=
 =?utf-8?B?RXdNcGRZRDJieTRXTnpGOWxvd2d3M0UwaDY5NCtaRmNoL0wrNTFLWU1OU0ZH?=
 =?utf-8?B?RWoyd1Q3eTIvZmNNOVpIUTFCYlFzNXJKaHhhUU82UEpDeHhMOHlwSUFsaDdG?=
 =?utf-8?B?MjNIZXZ2UXFvUVVlbVZJMHdpWkVhR2ZSdGVXUUlXSk96NWJlbDhGeHZ1c29Q?=
 =?utf-8?B?QUc5Vmp6dkg1NlNDaDBpdXVXaWk0SmJhaEhHVkFzV053eGNiMWNFN0xreDVx?=
 =?utf-8?B?ZGxmR1VxSFBEL1FzMG5PTzRNODFlZDAwSmJGUExleUp2SW9WT3Npek93Ykwv?=
 =?utf-8?B?ejZqSXNWcGtwTklUSVZVOHBZT09KOUJQeXE3N2JSeWFDQVBlOUVYZ3ZSaHRK?=
 =?utf-8?B?bTFNQW9IZ0xWeS9la0ljb1FPVmFtQm54Y2t1aE1mQkJ6dHB6OG9xT2NzbXB5?=
 =?utf-8?B?RDZyZnZ1bmRUbWN6cSsxYVFsOUU5NHRFcjVlK0FEWHhlWWlObzhMQUNuVDBH?=
 =?utf-8?B?UCt2U1VPL2Z0WXpnTlZ1MldhcUlQRFBubFpLa05hYUlLMUo0L2MyQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 911799ac-1594-4806-a2f0-08df54980d22
X-MS-Exchange-CrossTenant-AuthSource: DSAPR12MB473869.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:26:54.3293
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5v5tFo8Kli0kFd8AuuJAU396XEb+qBJqmJP6htvoOmAYZV7Vz4eqN7JyyJZDBcHRmSx0BDDuB5eWb5kH/BtM3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7612
X-Stat-Signature: rqgxaqimojkgm8ejzd81gppi6d4ctjg5
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BF5FEA0018
X-Rspamd-Server: rspam07
X-HE-Tag: 1796671620-243307
X-HE-Meta: U2FsdGVkX19Fe1cIagUO+rAmvM5emQ6NEkEUvpAHLtI/i41tcQAPp2msnFbYIRRoelnhILgggGuJ6bplxAXvkV16Ae7j5RaoW/76aEU3rXEHrZi6mW5vchVH3eSQe/FAFi6ySsppXNJMxP/cINw1kP8dzxLoQ+MoebGmd1CcNYyR5LWOCvu87gu6uZ/9zb0hyK9JqpDtOCV1ePMGcYBehTYtUFp+M9xlLFeat0OTRvhuFS/Wk7ipsQU0aJFURFJbtF5ofHfje7zm9sFd38kszay7Q2bEq02+Cy+wVl7Wz1VrAE0HxljsKn3UcOwDou6513h/lfv3tWJpxEpP0meHTM3wvWBKe7hXMcz8qVCiWUrp86Ie2yvG8KpEM8XPjae+PpAqIWkEuroO0JBNOctUV3C1zf9MjFdtyzJA5wFWGkai1BFNRNQTcH7iCP1ZkZN1S5lK8XPAUpQT6eoYW4L14GZO54pj94H9cJy8r5+NAnAuSCGpU8Id29ro7HlmyMAWsZ3fm7nQl/rxf9zH+cHCPyrV/Ws6JPU/plB7fwYvBI+uZA9GRWBi7hAp57E5oJGHPmS6S093+fdiuc6iRiwhPkLbSRgTf1q9wm+PmUTckEF/ygkX0ebXMwkmGfUfl7fBw2kn1LbVX+Sk39/EWDJqnh2bzb4KpturOkywASr4TOUaYxIe4x3OLcAbchA9iVWd3A3kqlhKUPFbg3ePBxvtI126QPpXDR5p7N6M6qfgrvY2kKJrNlH2BPao80T4AlTtBbrMM6LoVYADfPYOl00DyzygJRJMRiWANLIGJd46hrAMYjNyS15EBq53IhHxkAslSAEOMr3pjr1CUBbY6YbJ+FQ5r4m3JvTcAtNoD4mUHI9dE7s/XiFSiAxJiSGuZD9h+IiICUnh8zz04mWYCntd6zuBLVz7uMoleoQUAOVYpkVvInxJHva5YAre/N35cXR4vVZUnGhYhHIWylsplOP
 oJBsQo+z
 /leTJ4mxx2tHRAV/OWYOf00HtyWT/qhlmw38xgDs6C1r8HI2Pe+5yJEJ2kNJJVc651G8u7h2564ecMFYSDd6Aq4RspyO4MV+J92G8a1mm4qlAwfTz/1iNzv4bI9k4ximQFTa5HD3IemUYbpioDJHMYRsgNdPW3YUumQisxJVkN51N+LUQs/kbnsT3LWgvx8WuetKdqMIxHWdaFnFuOo0GTEpiq134NIhtwZJIzOKUQVwVwrkzIJkCkeP8CMHkXiWG1CUHFwqwqJEgm0yg6f/uaZIOaEO+bh6Kj5tLq1jXH7wm0PXpnJmy4CSB0cDZv7eICe8neAIN1j5lF3C6GZEtqxK1nw5Q8iyD/NC3rPmbD+a86nFRLJ2cDtyXI4bYtGJn57UcS4MV/r4GEDAihxzhgKlt8bKj3HtbOFxtqqh9h20KhOcyE1kRR8w8yMkq+emog+SmfdtayeObaohYP6cR7NVt/JupeFAUOCgsM9DODvAsQ1IXYuuKERu4M4J7Wtv63VnVkCasDvcHetgcnrEJ1A8Imk2a7kWxPVIOZC5gvjfWZPL/W8/TK6aXrXIfsM7OJuMUFd/fAMrea9nQP6MvWL+ZIX96jVWymgjOI/qWyzjs5wkXTJzPlkHvzYUc7hqiFsD3Dc4FhyARLTeOEFylRXFhyMq84I9Yfi5L3mnZVFgBywhV9nQXXrF/M7Fd5QXjJCQyuC0w0ymi3mGSgQz3ZuHS1xMqyziXdHLrmbp53fA5ZosrAAPDa1XxjIRCwV/t/6m4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/3/26 10:59 AM, Matthew Wilcox wrote:
> On Tue, Dec 01, 2026 at 01:21:40PM -0800, Carol L Soto wrote:
>> When a filesystem block is smaller than a folio, a write that ends
>> before the last block of a new folio leaves the folio partially
>> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
>> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
>> file is such a write.
> Thanks, Carol.  This is a really interesting corner case, and it's a
> legitimate performance prblem that's worth fixing.
>
> I don't like the particular solution you've chosen, partly because I don't
> like spreading the 'may_read' information into the helper, but also because
> callers that set one of these flags are supposed to have a fallback.  eg,
> io_uring will use a helper thread to do the read_folio() call.  So if
> nginx switches to use io_uring, it's going to see the same contention
> on the folio lock because it'll always take the partially uptodate path.
>
> A solutioon that might be worth investigating is marking the folio uptodate
> in write_begin for the special case of an extending write.  We'll need to
> make sure we always zero the post-EOF tail of a page before it's mmaped,
> but we already do some of that to handle shared mmap writes beyond EOF.

Hi Matthew,

   Thanks for the suggestion. I tested an unposted read-side v3 following Jan’s approach, then a separate ext4 write-side prototype. V3 retains the nginx benefit but leaves the slowdown in the buffered io_uring test.

   The write-side prototype initializes unused tail buffers for writes starting a fresh folio at or beyond EOF, leaving folio promotion to the existing write-completion path.

   Results on arm64 with 64 KiB pages and ext4 with 4 KiB blocks, using rc5-based kernels:

                                 Unpatched   Read-side v3   Write-side
   io_uring short-create (M/s)       1.970        1.746         6.355
   Short-write call (us)             1.862        1.753         2.303
   File lifecycle (kops/s)         113.463      117.391       110.302

   These are medians of three runs. The io_uring test uses 32 threads reading the same 1280-byte file. File lifecycle includes create/write/close/unlink; the write-only measurements perform no reads or fsyncs.

   The prototype improves io_uring short-create throughput by 3.23x over unpatched, at the cost of approximately 24% more time in the short-write call and 2.8% lower file-lifecycle throughput.

   All 80 targeted correctness checks passed, including short/failed writes, extension and mmap cases. A separate probe found the EOF folio uptodate before the first read in all 30 fresh-write cases.

   The prototype is deliberately narrow and excludes existing buffered folios, encrypted/verity files and data journalling. Would you recommend pursuing this direction? I can share the prototype for review.

   Thanks,
   Carol


