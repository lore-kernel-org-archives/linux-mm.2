Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CC3D606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HcMJaKaF
Received: by kanga.kvack.org (Postfix)
	id 545856B06CA; Wed,  9 Dec 2026 23:46:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 51CA46B06CB; Wed,  9 Dec 2026 23:46:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40BF26B06CC; Wed,  9 Dec 2026 23:46:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 156A76B06CA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:46:29 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9ECB3A80BA
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:28 +0000 (UTC)
X-FDA: 85526837256.15.FA4B3A6
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012071.outbound.protection.outlook.com [52.101.43.71])
	by imf31.hostedemail.com (Postfix) with ESMTP id C0C9920005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:25 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=HcMJaKaF;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.43.71 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796877986;
	b=1WV6fIlamPtFf4tMkajE/gA3DnpbBVi8PG+mq7RI3FH1MMowX2iYqxKjam/xeMf4E/2J+A
	17j2EpV6T5rtyl2seQhmDFjc1O6ZHfM7akMNBuHW4JTELvIv4PdOoASmeukYaAsF3atTOm
	lOAFgdKo40isnBHkGwcHZPLkL1LAt+M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796877986;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GrUtw7noppu9uixViB6HGVD6hEMBfcWqeh9KsHYAyos=;
	b=Srl31s3t/McrS1DufoGqgs8Y50BdB6MNK4Uo5Ccs5evLYvJ2unaR0Akz5Ui23fptCRb3Bp
	l4qF2hXJs6K6Yb+vg1N0O4+lRZgc6RHwzvXxiigi6GAuPiWCcj3UrwrZ7H7+4VveVmBrXA
	qKDUYXi6hc47GEUA/JAGmLIcrzea2iw=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=HcMJaKaF;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of xinmengs@nvidia.com designates 52.101.43.71 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CaiCjOvKJGlXl+Cxej674zbl9NUXLIkDQ4P0AX6G5QcVnFEngGwJCWRvjrQv5zxKndneke2Kf7oVBPZyuF7s1P+r5HuVy6HVlsfN+q3XjkPUngh1JxXUG9yM7cl6mRfpYQUsv8k/kUk9MGx0X0I/gtb0zh901CggXd3+u08qCSD9gaFCnnla1qdG2gozmaHmW8xlmtF8i9hF19K9vOG3dYRgDQ/yrubLkwALRoNLBK9OhBAa8ZrmJfEt+INVzViFJtiNLnfYun8R/DNT7w5ER2fACFlRysPVVxYup6IQaeLWgLwMse0qyIeF8okQg6nipt1JdQAw4vyDPBJ2dKvWZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GrUtw7noppu9uixViB6HGVD6hEMBfcWqeh9KsHYAyos=;
 b=hIA7eU7oGEMT0ubYBZIMlDG/4r/UAI+BTCfsoZZ75waWFIBcpncND2en18LPuw2Xzg4O5wpgCD6eOCVz1gI1wwL80ycDCbvxVtZu2C6cQQsVC3GCPblf+KdFXbyaFcsyR+7l0Xt0p/o5/+DRkXVyNXeZHqEM7bM1EB2Q5YYNtv23sMNHjcB67SdcY3T1wRfheJvhMqPfhKsO2CgORWbmg5y/86AnnOQRGt0KCJaWLWE+eKuc8uwKl0ZpQtJOF036QhikM9K8Jb34ZVeUtlIBljCnp47m504NCCdy1pgKS+FZch8lIu3f/bO3vhsn+WnkrGUJ+z94VCp3WENs6PUJnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GrUtw7noppu9uixViB6HGVD6hEMBfcWqeh9KsHYAyos=;
 b=HcMJaKaFUGFfUsInozo5msBti7ad6UHdg/JEnUw1WcEsLyESV+V4rlTwqUiKlkuG2x2B07izy5xObNBEtBxPGoBI320l/VoJ0Ki+PsINH1tq9NG8RIojROCt8jO/Tr/hn+hErfnF7JNm6Wo92rvJJiY9/ZytTDT1KoWFBOcPHWGY10lE73bqnlhofcz4f0hGymOKXCfI6DWFVgUC0YR4CfcLIwIlkgFTxH6MOAUoGLtrd01XV4ip0JXeELFdDvFfj8V+bH/ViQxbT4sOucSlVKnh2u5aeU9CLaQP6VRvbz+di4VE1vGO9sXfD3bTmEuotfQGfP/IxbpA/Msa4nQw1w==
Received: from CY5PR12MB6549.namprd12.prod.outlook.com (2603:10b6:930:43::6)
 by BY5PR12MB4322.namprd12.prod.outlook.com (2603:10b6:a03:20a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 04:46:20 +0000
Received: from CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b]) by CY5PR12MB6549.namprd12.prod.outlook.com
 ([fe80::2cdd:a549:db13:202b%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 04:46:20 +0000
Message-ID: <da6e8cce-9759-48e0-9c05-9a803b0c1004@nvidia.com>
Date: Wed, 9 Dec 2026 23:46:12 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/4] rust: vfio: add PCI variant driver abstractions
To: Danilo Krummrich <dakr@kernel.org>
Cc: acourbot@nvidia.com, kvm@vger.kernel.org, rust-for-linux@vger.kernel.org,
 nova-gpu@lists.linux.dev, linux-pci@vger.kernel.org, alex@shazbot.org,
 jgg@nvidia.com, yishaih@nvidia.com, skolothumtho@nvidia.com,
 kevin.tian@intel.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 alex.gaynor@gmail.com, boqun.feng@gmail.com, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 aliceryhl@google.com, tmgross@umich.edu, jhubbard@nvidia.com,
 ecourtney@nvidia.com, cjia@nvidia.com, smitra@nvidia.com, kjaju@nvidia.com,
 alkumar@nvidia.com, ankita@nvidia.com, aniketa@nvidia.com,
 kwankhede@nvidia.com, targupta@nvidia.com, linux-kernel@vger.kernel.org,
 zhiwang@kernel.org, zhiw@nvidia.com, boqun@kernel.org,
 daniel.almeida@collabora.com, tamird@kernel.org, work@onurozkan.dev,
 jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org,
 dri-devel@lists.freedesktop.org, peter@colberg.org,
 "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
 <20261204041727.4021092-5-xinmengs@nvidia.com>
 <DNELSF4CEQ1J.QYFLGJI7NZE9@kernel.org>
Content-Language: en-US
From: Simon Song <xinmengs@nvidia.com>
In-Reply-To: <DNELSF4CEQ1J.QYFLGJI7NZE9@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0167.namprd03.prod.outlook.com
 (2603:10b6:a03:338::22) To CY5PR12MB6549.namprd12.prod.outlook.com
 (2603:10b6:930:43::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR12MB6549:EE_|BY5PR12MB4322:EE_
X-MS-Office365-Filtering-Correlation-Id: e69b40cd-c3db-47e7-1aec-08df56788882
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|4143699003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	4eb6YDxyJJsZUaF+V/3UFw0Qcv5hO+Sm8ORKnK1scyLLp/Xna6mhmh/B8f1sTQBoCgN4PSZ+hVFbd2Y1sdWQnC0fDbWrwv8OE7xmYyE47dFB731q/ZBWmfjj6chpbKmCPkghjXgiWCXBZ5NhhGhbg6CfMNWuYk+/FBqlRcdzCgwmGI5xInwZDSV5RUpWzDzo1jtdpOsbyO7yP+Zev+fCKkpIZojP75OcH0wx7Yi26SRZTiTBzzCXDwtS+QCHEHcdYotrEEAs8FBMPeOK1MpX2F1U+3FxJGNokmtnKvaBPAtwYrXQ8ZP/RQgImHl6jxRmvQAoKIumvDBh1GQiuj6/d1Kx5n8rOGaozKrMFd8y5qUsupAue/0Fkhhl1MIU4Br6LxzI5+VWc4YBmtmdhbXjEIq7XLPP+s7hTwkSd32y4JgrZG8a9k00/BvFLHDBus00gHqVr01D2E7lxY+XZ1sIktcCW0pEMg4uQ7gn2EosLx4GUy2dVE1RBf24DXN69q8fvVCUsr7hmoKlXzrjRBNEGv/0gOFjU6S/aB+LYDLfSN2az08JWHPjrbtN75/UghYT+dxRVyzeKTe1ceGozZhELVoCEn3/qFTMDyfg/YeU8CFo+/eUka22O/FYn/tDVhqM+RkZ2DdbcyWGZAIQZyNlXPhdD+DJ4EDI6jmIDN5zUi0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6549.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(4143699003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UXVPTWVibk5PNFNRUUp3YzZoRThHeCtLT21ESURYRmlzSFlybWVSdHEzcmh4?=
 =?utf-8?B?ZkhSVTRZQzlDMHZyUmd5c01FU0VjTWd5cDRmNGFsbE1Pcko2RmordVAvOFFE?=
 =?utf-8?B?Q2tkUDludmdSTHpmQkl1Uk9xVTFJM3JiYnFPWVdVaWNGVEE1SFZtZzJBQVJt?=
 =?utf-8?B?MXhXelc4ajdzYVBDZW5DbjJNZGZGa0ZHRlNCMm95TG5yK1dxQ1ZYb1BHTG82?=
 =?utf-8?B?RGJoZ0xLc3Njc3kzdit6b1Y3dkdEbVFMRnRnYnV2cTZjTjV1WUp2RnVtV05j?=
 =?utf-8?B?d1FNY0xxWlN0NFRzbFQ1Q2NmSUd5M2YrZlVTb3pVa1VJekM5eVp1Y1VlcWN5?=
 =?utf-8?B?YjZ6aXh6VlZOSWFqMmxsalp4SC90SjdUUFE0N2hMVUxzRk8yODB0clB1bm9r?=
 =?utf-8?B?MmIvZytnWnNLbUxUaGJZMXcyalY1cTFIWTJVTk9sY01HVXZ1UkgyamRSbWJZ?=
 =?utf-8?B?RlBmczR3bXA5RFFBTGRQS2VvUzlRWTA0cisyRDZQNDhSWDEzNDhIMXdEaERX?=
 =?utf-8?B?ekhrZlVWMVA3Tjc0QVlNcXplbE9XV2FCUms4K200S2s5M0ZPSEFRa0MraEFr?=
 =?utf-8?B?bGhYQmk4ZDFLL2V2S0wveDZzeExaNkNyL0Z5ZUVmd2Y5dDZaN3hwUmRsYUZQ?=
 =?utf-8?B?ZzhVUEZ6dmgyU0x2ejBhdnVDaWNML3FQcisvZnFJVjViSEtYK2pVVkZUQkt4?=
 =?utf-8?B?czBpMmc2eDVMWVFUOG14bGNiV2Z0eThrRENlTW5MaXh3MFRtMEN3QWtqdHNz?=
 =?utf-8?B?TlZpRzhxaHU4ZmhpdTdqQ052dmp2OEJUY3M1dWxMZmR3Um9vYWt6WHJxWS9S?=
 =?utf-8?B?Mk90ZG9meUwzZnl6MDkwSXc5TFNwRXlkc3l6eUJ1MXE0dTYyQzQxN1lrSFlX?=
 =?utf-8?B?b1A5WTFjdzlHaHg0UWtiUE5HK3RlbmlEVmpsSDAxR1RSaHY5STVEbzI1RWJo?=
 =?utf-8?B?REtEUzFrVWhiakF0MGQ5Z1YyWWg5MUUxQm1LakdwTnhKbGpGdDUyMi9NcjFC?=
 =?utf-8?B?d0tBR2IrWVBxa0l1ZEJaMkVtajlVTFlkVVM3SFRlSElsR1lWTVllK0FmVE9P?=
 =?utf-8?B?K3ZtZzI3MkU2UlRacXRvZnFMUHpNQ2w0VVBjb25sOW5yWGRWTHJ3cjZKNmJ0?=
 =?utf-8?B?emVxMU5hRENiRjF3WVhTYkd4Y2J5WTZmbVZhUDFyZWRtRUxYK29nQ3dKbUtC?=
 =?utf-8?B?NHRmU2dqQzQ0bDJ6TFNqMk4vdS9KazZWVHFjSHNTdWdLSDNIVjNPVUpZNHpR?=
 =?utf-8?B?VXZ2cnZxZlJTUjhHcnJmS2dZTGYzSExJaGJHb3RMS1lSZWs0SHNmNTUxNjhp?=
 =?utf-8?B?WmZCK05JZlpqZm5FVTRJTnJSK1ZzQnZ6ZUd2eWRTbXpPZ2RnMVdDWVpnSytE?=
 =?utf-8?B?SFVpZjc1WXVRUDYrS2QwQ01rWlBMWDcvZXQrTmVwaGhqNHRPMHcvOGtWbVFq?=
 =?utf-8?B?MDNtRWNtcytpNm11emJubXU5RkNyRXRZMlZsTlhZNjFLampQQkNlajVqSkZY?=
 =?utf-8?B?RHR2Tjd5N2VYWXFzM2JyVC9JZjRkSmNyRGRUOU51Z0dnMXpqZmRNUGZ0V1JQ?=
 =?utf-8?B?cncwM3BuZjN6V2x2ejVHOFZjR1c2T2krTnZGSFRSa1ZuNENFaWZkWGxRVVdL?=
 =?utf-8?B?QzVVdGZWaklqOE05MEU0UU1DYzlOMCtNT1phMkhFaGI5aGJ2RWJVaUk4eGtC?=
 =?utf-8?B?Zm52dGkzeDA3WXN4VXZCc0tncmltZkRmTi96VEZuNVFZWDV3V1lzbHFYR2JC?=
 =?utf-8?B?WDRvQUh0NW1FRzJJTEx2TjdmM25vVWhYQ2RVNCtsTGFyelQ1eFB2a0l6bTVB?=
 =?utf-8?B?dGdlNzJkUnBZU3c0L0xLK05yZUVySU9GeStmMzBKRHZQMHBjU2JiN3V1MW54?=
 =?utf-8?B?aGlNeXZKR1FFRmFsczFCKyswOGQ0VW82UGdES1ZpeC9HTUhIUnlsZkNFV3pV?=
 =?utf-8?B?TVJ0TjJJaFNueDhDTlNETWVoZ3BuUXBZcDNDS3RFQlJxL0wreFJnRWlwa0dJ?=
 =?utf-8?B?QlcwSGJHR1dPaFRqUDBTd3J6R0t5TzMxaXV6RFU2bllwMTM2aksrblM2dTYr?=
 =?utf-8?B?c3FzdlpEemZwZGtkSVRBbSszMTQ1bzVxVjU5aXJGUDJ3SEcyTmR2S2p6Ymlt?=
 =?utf-8?B?SmlOUzFrL1d6WlhIWkVwMkcvNmNvWWU1SEFoaWhWeVJiQmx0Rys3azUrYVhI?=
 =?utf-8?B?MzRpVU9OQU5jbFhDOUhCdk94SXJuR0ljS1g3cEdXWW4xVktYME5hc1hSVmpi?=
 =?utf-8?B?RjFVUm5jdWpTc3ZKaWRpcTZ5eEFGOXI2ZFA3M2JLZUtMYlBzYm5RM1JQVVds?=
 =?utf-8?B?dFdCdW9DWktYRXJPRlBHeUM3R3BSVXdPQzRoUzc1akJJRmZIL0FyZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e69b40cd-c3db-47e7-1aec-08df56788882
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6549.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:46:20.0545
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MAXbct80E5uglubTIgSNjYtWc0ZNyzm48CL8mX9y7o0+O9+Nt71Uw6duxc9Z2mWfLMtt0980gArZkYHQZA467A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4322
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8p6fq5ucm4yc3wtdgxp5z1yc1zeg4na1
X-Rspamd-Queue-Id: C0C9920005
X-HE-Tag: 1796877985-263372
X-HE-Meta: U2FsdGVkX18WoXZpHUESji/pV8bCYZ5cDrzfvNmdlxEh/kSDLYE9Nwm84d85pRr8RNFle23Es+3WSaG9kLqsxEzNWYZNes+I1nP09KGaIvzSlY8eN/OPbR1zmETURpm7ZxOVgsVClXVeofe5UZVl1VDx9flv02LNsUvairNBDq1VutJBjVpV394UgglicdcyGTtakZtQARdJb/jjKRJHXy3dpujGcCly+MHs547Rfdahf+QLmJJ9yBPMlEd8G9qyTR9ILXr11QefEEXMKvNDXjVDo/uqQ+jBH3mQDXPm9qzof3B8N5yrqgWrmJXw1uLyCdfmHWG0SxXKzCvSkfQXQhZoDyYH/di8ZDJJhNIVHbR4gm9qGa5DuuafiRkgcVNn/Z85SLMyf2j9rq0TE/of0WGObwPAV3T27Q6GWZ54KR49A0OLSkzy21FXi622Cg5/PUn+d5q+tcpf/a1NFa1fvNfLXtUghVEx/Vrr0P7SOqOzN9zuQKfL0IhPHNtqRetSx847+PzNufM7YTpVcrfIUGf4TD5mPp43oiA5I2lE3Yh1hYsHvSHqqETWkXZsZeQouVN/6m2MUwkpWttvQnm4Ew+UODyCvCxwpy6fyVc3nxwUAvnGKLQAjGWkSRY5bmw38GkT8/6k2uISriMO7wuDg1MlosIVhBmpseIbNagS/vm4+fJWAIEfoX88UBl+pqz86y4ZBXaCNn+N2apLMIdb3FrLag9xt773UQOB+xrBGXKxV/8A3iLhdTaY5Dip1CHNPxIxDXGfnTKlYMo0p66KQlAZRvD4HndeS928lbkEic3Omjq2Wep/BRBIC5yknhoZFYsXVEWKPAK+5lWeTSYB8cBtqFSMhytRkHxh44LVmGfZzaKsUkMSG6N27PemoeYIEVh4/KRSeFvRTjKIxHCt/rwidhNXJKncjmTS6vnDnt3OACe+rfIYCm8UlN7nsIjc/M+NPQFWWkcHmAGNie0
 Wbdnl6Xx
 fDi/mTAJXZlzKNCuMc7Ilqo/LWk5hRvIm4uvQZi1dpSFG4LAS3NmhtWqNfxPVno/iOvfRudCYxqgO9s+NFILwOGw+O84hzxIOn3DC3bXniWk6uemv1lmwe2+M3xBEZ1ksqDBJlj0kYKFg/Fk2fTXP8sEZ/0YRVdKrvbyuBNASX9GpXvUL7cz2o6UJG/wodUbthCWm1wCQFKuevcT729MlWfmcKCv3v7e24pGaf31BNBk7FzVU5WW1ozhwmvJ/BVxm6Ps6a/Gzbg6LwH3A6b/57ct0xe5TjtJ8sa6pNCAUlz4GN55dsplt7jr6f9Xb4cmX90T5C3BQsjDCgfRHYLdCIsw/q8pESP+QblE5JCOItpiV9yDOiX/Ap/qMEpuvsWKx1KXdhzy1Re1qn+b498U4Rd9JK5d3h5SLgV24oruTeJtP3DC1hwZCTC3khEz+kg0DPNQlEQ7Vowm8WdqQHWs/oNtkIny+gYpPoNxRa8yWQGc/gAJ1N5CgtiQEWgoUhYogu70kS/3IAxVYY5M1nRLfErS41u+xO0ekJYRTteXwK0T6HrXMTIuAB2YYeN/r7fXlX80Mymjjd8pYCRQTnZV1X+gnk0Rq7YeoonTltSKwO35Zdg3g2Q4SFDS9Yq7z0Hsd8JVr/i/sGPJc2OQ6ZLDK7FPPqLnKu4Rdzku/40czUd+d9eWX4UBn+6DwRPUmMwekI5d9jsQ84BpPLL/Ec3JjwVlPoYgkx09xHoJquoAyIuGr4eNC8JvM8DS0uJVFbsaDc4kENs7vYgbTNQJv4c1HrzhlZdNeH2VMyprzXtPVa2MMPjdgXfTO91ta/A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/2026 10:25 AM, Danilo Krummrich wrote:
> On Fri Dec 4, 2026 at 5:17 AM CET, Simon Song wrote:
>> diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
>> index 078da469d98a..ae701027b101 100644
>> --- a/rust/kernel/pci.rs
>> +++ b/rust/kernel/pci.rs
>> @@ -459,6 +459,19 @@ pub enum ErsResult {
>>  }
>>  
>>  impl ErsResult {
>> +    #[cfg_attr(not(CONFIG_VFIO_PCI_CORE = "y"), expect(dead_code))]
>> +    #[inline]
>> +    pub(crate) fn from_raw(result: bindings::pci_ers_result_t) -> Option<Self> {
>> +        match result {
>> +            bindings::pci_ers_result_PCI_ERS_RESULT_NONE => Some(Self::None),
>> +            bindings::pci_ers_result_PCI_ERS_RESULT_CAN_RECOVER => Some(Self::CanRecover),
>> +            bindings::pci_ers_result_PCI_ERS_RESULT_NEED_RESET => Some(Self::NeedReset),
>> +            bindings::pci_ers_result_PCI_ERS_RESULT_DISCONNECT => Some(Self::Disconnect),
>> +            bindings::pci_ers_result_PCI_ERS_RESULT_RECOVERED => Some(Self::Recovered),
>> +            _ => None,
>> +        }
>> +    }
>> +
> 
> This should be a separate patch.
> 
> Also, please just make the function public and document that it should only be
> used from PCI and VFIO core code. Once we have the new build system pub(crate)
> won't work for this anymore.
> 
>>      fn as_raw(self) -> bindings::pci_ers_result_t {
>>          match self {
>>              Self::None => bindings::pci_ers_result_PCI_ERS_RESULT_NONE,
>> @@ -813,6 +826,32 @@ pub fn domain_nr(&self) -> u32 {
>>          // handle.
>>          domain_nr as u32
>>      }
>> +
>> +    /// Returns whether the bound driver manages DMA ownership.
>> +    #[inline]
>> +    pub fn driver_has_managed_dma(&self) -> bool {
>> +        // SAFETY: The bound context keeps `dev.driver` valid and unchanged.
>> +        let driver = unsafe { (*self.as_ref().as_raw()).driver };
>> +
>> +        // SAFETY: The driver of a PCI device is embedded in a `struct pci_driver`.
>> +        let driver = unsafe { crate::container_of!(driver, bindings::pci_driver, driver) };
>> +
>> +        // SAFETY: `driver` is valid and `driver_managed_dma` is immutable while registered.
>> +        unsafe { (*driver).driver_managed_dma }
>> +    }
>> +
>> +    /// Returns whether the bound driver provides an SR-IOV configuration callback.
>> +    #[inline]
>> +    pub fn driver_has_sriov_configure(&self) -> bool {
>> +        // SAFETY: The bound context keeps `dev.driver` valid and unchanged.
>> +        let driver = unsafe { (*self.as_ref().as_raw()).driver };
>> +
>> +        // SAFETY: The driver of a PCI device is embedded in a `struct pci_driver`.
>> +        let driver = unsafe { crate::container_of!(driver, bindings::pci_driver, driver) };
>> +
>> +        // SAFETY: `driver` is valid and `sriov_configure` is immutable while registered.
>> +        unsafe { (*driver).sriov_configure }.is_some()
>> +    }
>>  }
> 
> This should also be a seaparet patch.

will do in v6

