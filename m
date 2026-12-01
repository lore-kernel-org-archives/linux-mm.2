Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CEA7606A685
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=T+02DCpr
Received: by kanga.kvack.org (Postfix)
	id 7DE326B05B3; Tue,  1 Dec 2026 11:08:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B58E6B060C; Tue,  1 Dec 2026 11:08:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67D516B060D; Tue,  1 Dec 2026 11:08:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 413EF6B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:08:29 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BC2751606D2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:08:28 +0000 (UTC)
X-FDA: 85495896696.11.9CE5A60
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011003.outbound.protection.outlook.com [40.93.194.3])
	by imf27.hostedemail.com (Postfix) with ESMTP id 2D2E14000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:08:25 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=T+02DCpr;
	spf=pass (imf27.hostedemail.com: domain of csoto@nvidia.com designates 40.93.194.3 as permitted sender) smtp.mailfrom=csoto@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796141305;
	b=1rQbU+u0oxqyAG6TScugH4+oFjHTgGokmzsWbF4DPa2Roho1wU77Xg+eb0oU4upawjbubC
	eQzwIyRBdEu8YNgzS0t7uh3gJwtizcYd6RMEtekLrLSDFQ2Hguuh2pKXhfEXIafqBZdMr3
	NvIctBKKiixZyTF6bWupV1NahkbfrNE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796141305;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+UBV4o84GyFvrpc1EdbLKtC9+OikWPChymj8dXu6cqY=;
	b=cm8ihoaILRaMwHYqoR/fMl7DxS4RYuzlJ8VTNDghqrKMkrelLdnLS+SgGqvLNMkmefe/t+
	UfX4avyJm1JwS1DQObW+v3hqjMent2HCtqXpWX+4FQAFT+rvfnLHAOYpsmDdlBFWUXrMHC
	S/rQjZwc040dk5XYLPuw1C+DS15m3Ho=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=T+02DCpr;
	spf=pass (imf27.hostedemail.com: domain of csoto@nvidia.com designates 40.93.194.3 as permitted sender) smtp.mailfrom=csoto@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z1I0o+hP8CCZnuZY+5xHVE788PyypluMAbVqkrbQJN6IWu+4VJZwidsonY2yVkpxjbXYVlQhfHiihPvUA0JuKeOp5rIdsbwoyh1sFI5SEkhh6885N0mYlkFDY0X6SNJP5gy9ekfGnJSKu70vyQl5UaJevHqhnFkA5+Twltq2UfAvE87jn4DWNzn2xa+oQVrSk9mlmPcJHQU1NUhPL3S5+F2lVVB5ZSYnmj5mDAgR8URh1vVlKugQ80NscdNom1u2MB23Yps7UtHA9RuwWUhqKgYZqhJvL3x9KXNprue3/CBf/+XLqPxiy0Z0RCZpGOnD3dx2KC2SLJc01vnBd13ySw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+UBV4o84GyFvrpc1EdbLKtC9+OikWPChymj8dXu6cqY=;
 b=Wwq1a8NreQCcnUm3I17kZMFnkfbWjwOpPIOPMM5yKLvC7j8R8vXCK8gLLtDAWIkVjsx4JnbZF/kinuInoWyvTbE8qlYhsm4NClFtXJXNFswyD/OM/UdUcVNFZYWTlUfz/dtg+UeOxwy3leJD8JsZKr55RqmZmFAcUjL268iNsUqQyUR6PupNtUFX6NfW35gRPjrBprfWQIuJnJBKSndsyQK9O3d3KHscBzd/2fKuTNdtpFuZ+bnoOhbeLt4QeKb/WohtphK3SwKYeynnkxZjqVWQTlQAkoFZ9JObQAqAx6ja+cwGtvCL3lTdfyU02fQTfzjX952opP5N7ONwM4YB4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+UBV4o84GyFvrpc1EdbLKtC9+OikWPChymj8dXu6cqY=;
 b=T+02DCprRgfVnLu20tWFQcjYzmTguKVX+3q6IXVqBkRX1YkNOWZ2SXvT2AzIPrvGwfu/cYCbaz8pQaen5YOi6rOIlvJf6XY3d4VRDMpLQrWlSocHNVsZ/8Ej9N24qHqSFdbpCJus4HhsZVMPn0L8TyV0xgUAqCtOTjxzsiaf03MgHDreleOsc2jxPo/u08orN3oO5yXf2qFHRDJhSqF0Om9kk45MVSZJdoRNbSK63MPQjw+Pdug2AosFJ01y/GMAY7VVOayHAnlMMEr17/3Bqz/jKk+pTFyABG3nR5rs1tOBZXBDzWeY6A0DOKy9njerPKLaXkqqnSIic62KOkE5mg==
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7) by SN7PR12MB6714.namprd12.prod.outlook.com
 (2603:10b6:806:272::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 16:08:17 +0000
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07]) by IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:08:17 +0000
Message-ID: <f493a40b-4202-4d81-8a29-49d528adaf19@nvidia.com>
Date: Tue, 1 Dec 2026 10:08:14 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/filemap: bring a folio uptodate if all blocks below
 EOF are uptodate
To: Andrew Morton <akpm@linux-foundation.org>
Cc: willy@infradead.org, jack@suse.cz, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 John Hubbard <jhubbard@nvidia.com>
References: <20261130181703.836051-1-csoto@nvidia.com>
 <20261130152437.b31acd84e6baabe58d23eb9e@linux-foundation.org>
Content-Language: en-US
From: Carol Soto <csoto@nvidia.com>
In-Reply-To: <20261130152437.b31acd84e6baabe58d23eb9e@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0275.namprd03.prod.outlook.com
 (2603:10b6:303:b5::10) To IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR12MB246477:EE_|SN7PR12MB6714:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f4cb5ae-d24a-48ee-c6a5-08df4fc54f8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|261022113327099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	S9KnU6y1MEo0GEnn7cNGBeXckVe7VCfoTX2uxrmwaZekpQJlK0f4LV4DNX8zSBBbehdumxDnou5FIsfK+2BC6/Ty8UcUXgx9ToDffwl/BvJYa++Eh0BJBgkL0rtj8zPQqJT0qXFmPUpRKpoEYlRxJUQMgy8tkcutC94rvyI1im5gj27wCWMXDSgLgtPuE2z4JAaIQw5PrQf2ldPR+tbTOCPQWkv2bDzMQC4WIZd4uwpBjQjsdT6fpZwvX8D4FRhHPBkQJa7GOmFjSJATqWL6z7R+hvJod8+6W8MPnznzxpBdV8hneNz9qDQZFWez/GzSK/d0Q+bc2M71IrnJTmDv4a69YCtHh7pAbHV16BE3pCxID14rKWXBTScfIWdiYncsjLn2c24k5UZmxWtaIakJ20qC73Ifms9oEkgfyWbfeg2qm721kP/R9T2hw7DaCB03kqMlYDRs2ZmdmRaNJPeyLePd/QqmYd4gr/u1t58puNl0ESZ4Nq1GjxbIj6/AwDjgKq8+DqFmnHES+8G7F+PQIE8YxWJFcUX5F9eTjjohJGZnlOgA0ZdNnrOVLoL18SmFSIbOE+GMJ7r19tPTGAF2N5kq+RHCLnQdOpg+BYlC0X6rSgsEtmxfOUvcupuyoBamOG2E8Zg+crZnV8T9AlCdx0Jn8+FNuCTn3liEYGsJCII=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR12MB246477.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261022113327099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d1dCOFEybHJUeWVoV2FrMmZOY0tFK1VQN2I3U3AwaTMyQklHMlNWcHFoR1NP?=
 =?utf-8?B?TG0yRnAvUWR1elByYWJrTjdzNlU4bTI1OEczclFDUEhhRnE0VmRIc056RGtB?=
 =?utf-8?B?RXM1WjV4NENueVFvTktsTm05dHBRZlRtTHR5bk5KMTNZcnZPV1JIWmc2U1Vl?=
 =?utf-8?B?cHp3Yk5SSDZPVVlYMFJsOVJOV1ZYT0ZPdlFpZ2ZRSFBnNlNyaWU3b3cxYW5n?=
 =?utf-8?B?VXhRbFRmaG9TbVZBZjZ3VTRMeEhDaDViSW54aVU3MzFOSDVJVXBsUm4wMER2?=
 =?utf-8?B?RTZhM2MvZktNdGw0SXVvVUpRc3FjR0ovR0h0VXliQzhXOHZpMXJucTNDTDhz?=
 =?utf-8?B?MVpESVp1K0Z2ZTBDb1ZIVXQrQWFKbWZWZTZDeU5zT3ZMc3lVNzYvVmlXaVkx?=
 =?utf-8?B?UU5KaXhxd0p6OUVwNHVGazVCTVR0c1Ewd1lLUDhwVE80aDRMRnRzeU9xZUJW?=
 =?utf-8?B?Q0RhTzlORUR4NC95aWNDRi84bHdSUHEzSmMrSUZkbWMzYmNaK1UyT3JGSThW?=
 =?utf-8?B?R2wweTU1cTJWRGtSL1RaZGhCLzNXZlA5Mk1RWU8xTFhuNWNnOURQQW55blhw?=
 =?utf-8?B?VE1BNjNOSUlYdWNSZDJ4L3h1MHRQZThPalZ1RTJ5Y1NpV25VRkduMkNQMVhz?=
 =?utf-8?B?NG0vb1FWeCtId01pM05pL1BCR1NMbUxDZTdjay8wZlBQbFZyNlNHczJQZzQ4?=
 =?utf-8?B?RnRTZm16VWRaOWhIdGJjaEx1UW4rWDNiMDZaMWpONFE0ZFJPUFRZVzhjdk05?=
 =?utf-8?B?aU1DUXhyWWdQMEdpekI3dWFFZjNpM0VXL1dDTE40TnNTY2NybXZjSmhrMWlH?=
 =?utf-8?B?d1VDbnpDQnZXeS9iWThMaHowTlVESy9PaVg3VXcrTFk4RlRJVXNXSzBXZGFD?=
 =?utf-8?B?Yy9nL1p5ME1YM21mWDkwckF5VEFuZHFFVk81WWtzYnBsbWw1VXZGZHZaQUVz?=
 =?utf-8?B?UzZoQ3VuekdIc3VCZTRiS2cvdGw1RFp3STBJdEhTUmJhMlJ1c2RmNXNKWEVh?=
 =?utf-8?B?bFVVQlpLM25paFlMM3NhSU52b1lsUXdyc0RKaVN2VFZQQk9makE1T0dJcG1q?=
 =?utf-8?B?UExrNll3TlBHb3FrU2dKOEpVd1UwNHltRE9rMzc1aUtZemwycDU0eTlIc0x3?=
 =?utf-8?B?cW9HWHVYdHMvdlFSQ3VYdHhIVFpIRFhONW1SclErSmZvZzJEMGFOMGM2WHls?=
 =?utf-8?B?MlU1aXdKRTJEaC8zcU5hRUFSUGZ2ME01RG5PeWlsbnZvMVFlRUpoVXE2U2NI?=
 =?utf-8?B?dkFWVEhWdFdhK0FRSXNMVTVocHdmRk84QkR3Rk01YWhYS2lkTm85ZGRFNVJ6?=
 =?utf-8?B?Y3ZJcGhhQ2ZERVlEWXhSTWZrTmJQd0UzOStuSm1SMlZPMmUydDFjMW9zVUNr?=
 =?utf-8?B?UVRqSWZJT25na2VxUFBCcVVKODFvZmd4U3Rid2VqK3M1S05QeXE2Ym56NzM4?=
 =?utf-8?B?ZlA4bVVHWGFHdkhiWUl5RVJYcTZiU2lXVEh4anllNmV4SFo2aGg3dElKWE82?=
 =?utf-8?B?eVhXenNlK1FlNXhHeXo0YUZoNWFFTEg3Sm40UEFTeTdPa29INlNDL0k4Vk8y?=
 =?utf-8?B?YXRhWFBWNmVnRnAvbkdSQ2lzVFp5R3JxR083VFY1YysyWnlnenpxelRtMG1N?=
 =?utf-8?B?dGF0b0xIZThoY3hlTEVNVHJZZVJSK2FwN0pwb0xobjZOT1E0UmRLTFh4RTVJ?=
 =?utf-8?B?OXFSMG1jTW1qTXA2VkMxK09uSlV5S2oySHBXNTJjajJ4WWRkK3NMVEJzaith?=
 =?utf-8?B?bUNDNWtLL2xkSDhKL045WmxDclBjK1ovdG5TeG13RENyeU5lbnpKUi91NDFD?=
 =?utf-8?B?QnQrY2tZTVNoblN2cTA3UWc5UlhPbUhMeWhzb0RoYkhWcHZIS1VkWTE4N3VW?=
 =?utf-8?B?YWNvSVV5UlNkL2VIb2NSYkx1N1FKS2RJUnAxYTlLRXZJWnJnWCtVNHdrTEM2?=
 =?utf-8?B?NTAyOFB3b3hIaFFsZVpEK2w0Ym9zOS82L1ZoVWUwV3RYV3hERTJ5RFd4Y1hE?=
 =?utf-8?B?dDIyVmtGVmlxNEVncHZBQitrQVJjaVJmU3hCL0Q5U005V1JOSnh3MmlIdHFG?=
 =?utf-8?B?OHhmYk1SZnJKZ1pxa0w1Ynh1c3ZUc1RXdUN6cE9iVWp3ekhjSlFFVE9WYjhG?=
 =?utf-8?B?OENjeUlTa3pQNERIKzYwdEk0TDhwVVRUSmdTdlhEQ3pKMC82RzRER3I2MFB3?=
 =?utf-8?B?TmRoa1I2eVFSblpQazNpSm56WXEybHpOREtkZUNnZlEzUWloYXhveXp4R2pE?=
 =?utf-8?B?WVoxV3RKWVpob3ZNcG5tdXNIWW45VFFWZFpkTStUajhmUXlPV3BJQWtVbWE5?=
 =?utf-8?B?RGdWWFhjbEFGUzZiV09xSlBFM0twait2OEk1dnhNZFY3c3VOTUczUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f4cb5ae-d24a-48ee-c6a5-08df4fc54f8c
X-MS-Exchange-CrossTenant-AuthSource: IA3PR12MB246477.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:08:17.2522
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DtGZpy2Cy+OJil7r8vq0ny6ehtIkFHYqVeVkOLxyE4r+bOHlvkAiReDbcHyY15w0XkSKiSy/h5bmfG/tlObZWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6714
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 2D2E14000F
X-Stat-Signature: 6x4cw8s1pcz4rjtzjeormwpaz9dbnjnt
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796141305-454054
X-HE-Meta: U2FsdGVkX1+sZkHMF/GIXBtc4pjeH5tOwX/7p6JDIBn+U0Js9WBA7Ncj34EygYFGGrzvNwZeZHxqIPCqpm3c72Pbpak/9tDT3SAbfnoo6PavWzW2VUooZ3V6NpVNOVtIUwk8M1zyeoQRPjq2sAsHueE85qVIHrZ9QJGNKR1rX2vYx1tP+EQji+hv+a4UhscsK4mTjOVDdcqMonSytl400tvoL36OBL81rFlZRDxnazhOvdDxWa4CkldNUITFUpX0zTJQX06J/bVNNB+2cc5SZNi4vDcsUVf2NhBlZzHHS8J0irnHd+fu6DkyxeJdLJbqnzOuIR3VWnXST002WrEg15jVjKGbsuHMqSLG3aHPZR6+1DDunkLtpDQzuMRV1K6tavnSDZQoCJnPNsMuRfcAys6fQ9X89kqvr8vi+Ljwhjb/YAxKXUfixcUCVnUwXG/Fzq6GgLPpJBDSPIq7KMTkPZYedXT+T+l9640/ooaUbQXez6YfslFBPCZrO/diiG4HEkeeeig23UHlQkR8VrBEjoHa0TG9/m7NgfFIXe5MRzG0qHOhyqo73rcYojmKpOVsCSMEWA0sNvUrYX27NjGxIBpbMDAwO7nl7bi8KOpZGl8sjra8X6nIW3px8aG7hZ0j86LyZDxD7QPyl8U9ZIfs2N5UxUF3hPeugzPUdTAewSXhVkS21FjYqVixYDgcvybcb8fdRwgebPzvLxGv/TUwzrdhZwmpKdhb5aH9f2UpFihiRwhLr4kWmm5/gtyEgK+bJ7qugOUL6fXl/zC2NCO72IYQjMu7k1lYTh8LCXN7h9hlnq5ROjkOOFvaKUdd7Zgvo8Vv0VFv/CcOx/FP95D4qAqBjHopqWcEPKb60hWA5Ri7+su8XznnoaKQVyb5rVgmD64bSfe6b8vXoKybbU5mRZpjPvjx1vhJlyIr4gJdTDApNJa0UeTA8dxZbFMOvxTZmBMjHt0Pl6j2px2idOy
 FqtzZocI
 IhanVgOh1TNkZTUMTR8KbJJlJ6PXcjf2pv/yxlM3K9WIpW/hPUrnEOb+VHKJsQSZd+yBCCTypaoCQ0Z5tLQkTbvf+2GxsPZGttDXNc1fwSlAYllYApwFlaz/oC8FJtjjwEDggQ/JWXds/cCJZqEFeByJ6iqWUS4WQuUt77p0OlB9hBjoHhTGMl5OgHO7qwI7ZzziMNATcc34lkcDj5I0ers/o2okk/ey2Duc69nVnbtbbDuRZRsltzmpKl4EVpmH5rIFhz1tJ5NBRgdPBJ+OcaK8peKCrUW3piSfSsuD2IWYp3no4+mzp75189X4sXEJfvLgB4nMLUyH63exWuGBNVhq+v/vkSjz1g8eoV8aMFwzpBqwls+qosVaBOv6rH4Y9LmL9QbIjlKL3J4p16c0fv4pyqbXMdynmBv8HQkZGMUtzOFCyVEGJV9vagGxV1GhnuHLTwa/8PzM8Byi5CB8ylJ4Z1znnxMHyQpBc2lp07dCCvxr9RJmNZRzqMhAqqBHc3gr+9Kd6MHNZIs/kWX6zSDOJBfAA4ttxJQeBN1vrb4YXTH/3C9twy2jwVvEfnGOUgFje79QsJDOBQhrv/8nI0S+djaaReKaKn3iVDNgR8BUUM0KHBl+ZfgxlpYNQ5avuHCM+LxvjW7q9cKGqA37HCuPUUB/2esF3/+FkZ9jAE8kM9EJ+pePHs4ARz6aagWnw3uxIrgDkJHd2RDkszGJGDTH1erA+Vu6FVX2/W2upL5soPgAD/eszcfZyqa9YcyYBSb+T/+Rt1Bgu1Gjzne3xuGcb0g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/30/26 5:24 PM, Andrew Morton wrote:
> On Mon, 30 Nov 2026 10:17:03 -0800 Carol L Soto <csoto@nvidia.com> wrote:
>
>> When a filesystem block is smaller than a folio, a write that ends
>> before the last block of a new folio leaves the folio partially
>> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
>> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
>> file is such a write.
> So the write which makes all blocks which are inside EOF uptodate
> doesn't bring the whole folio uptodate because the parts which are
> outside EOF haven't been zeroed?
>
>> A read of that folio takes the folio lock and checks the blocks in the
>> range that the caller asked for. If one of those blocks is not uptodate,
>> the read calls ->read_folio(), which brings the whole folio uptodate.
>> If, on the other hand, all of those blocks are uptodate, then the read
>> copies its data and leaves PG_uptodate clear.
> But does that read zero out the outside-EOF page contents?  Seems not.
>
>> For the 1280-byte file, an
>> 8 KiB request is the first case and a 1280-byte request is the second.
>>
>> A reader whose requests are all in the second case never brings the
>> folio uptodate, so every one of its reads takes the folio lock.
>> Concurrent readers of a small, newly written file therefore end up being
>> serialized on the folio lock.
>>
>> Fix this by making a blocking read bring the folio uptodate in the
>> second case as well. If every block of the folio below EOF is uptodate,
>> the read calls ->read_folio(), as in the first case. The call does not
>> issue any I/O for the blocks below EOF, because they are already
>> uptodate. The filesystem zeroes each block beyond EOF,
> ah, there it is.
>
>> or reads a block
>> that holds fsverity metadata, and sets PG_uptodate. Every later read
>> then finds PG_uptodate set, so it does not take the folio lock.
>>
>> The read path calls ->read_folio() and does not zero the folio itself,
>> because only the filesystem knows whether a block beyond EOF is zero.
>> The filesystem also keeps an uptodate state for each block, and iomap
>> requires that state to agree with PG_uptodate.
>>
>> A read with IOCB_NOWAIT, IOCB_NOIO or IOCB_WAITQ set is not allowed to
>> start I/O and wait for it to complete. A ->read_folio() call may do
>> both, so the read path never makes that call for such a read. The fix
>> keeps that rule, so such a read still takes the folio lock, as before.
>>
>> The fix provides a 4.32x speed-up for the test case, which runs 48 nginx
>> workers on one 1280-byte file. The test ran on v7.4-rc1, on arm64 with
>> 64 KiB pages and ext4 with 4 KiB blocks: three nginx instances of 16
>> workers each served the file over HTTPS to 16 wrk threads per instance.
>> Each figure is the median of three 90-second runs, in million requests
>> per second:
>>
>>      How the file was created                Before    After
>>      1280-byte write                          1.255    5.417
>>      1280-byte write, fsync, FADV_DONTNEED    5.041    5.169
>>      64 KiB write, truncate to 1280 bytes     5.369    4.949
>>
>> In the last two rows, the reads never find a partially uptodate folio,
>> so the fix does not apply.
> OK.  Seems a rare case - is any real workload known to be affected?

So far, we have observed this in the nginx benchmark described in the 
commit message; the reporter has not identified a separate production 
workload.

The reporter found it while profiling folio-access costs and 
investigating discrepancies between machines with different 
configurations. The affected pattern is a short buffered write that 
leaves a partially uptodate folio cached, followed by concurrent reads 
of valid ranges. Those reads repeatedly acquire the folio lock.

Other applications using that access pattern could encounter the same 
contention, but we do not currently have measurements beyond the 
benchmark. Evicting the file after fsync, or writing a full folio before 
truncating, avoids the slowdown in our tests.

I’ll also incorporate your suggested comment and declaration changes in v2.

>
>> --- a/mm/filemap.c
>> +++ b/mm/filemap.c
>> @@ -2535,8 +2535,10 @@ static int filemap_read_folio(struct file *file, filler_t filler,
>>   
>>   static bool filemap_range_uptodate(struct address_space *mapping,
>>   		loff_t pos, size_t count, struct folio *folio,
>> -		bool need_uptodate)
>> +		bool need_uptodate, bool can_read)
>>   {
>> +	loff_t isize;
>> +
>>   	if (folio_test_uptodate(folio))
>>   		return true;
>>   	/* pipes can't handle partially uptodate pages */
>> @@ -2557,6 +2559,18 @@ static bool filemap_range_uptodate(struct address_space *mapping,
>>   	if (pos == 0 && count >= folio_size(folio))
>>   		return false;
>>   
>> +	/*
>> +	 * If only blocks beyond i_size are not uptodate, have a caller that can
>> +	 * read the folio bring it uptodate, so that later reads do not have to
>> +	 * take the lock.
>> +	 */
> "a caller that can read the folio" is a head-scratcher.  How about
>
> /*
>   * If all blocks below i_size are uptodate, complete the folio now
>   * so later reads need not take the folio lock.
>   */
>
>> +	isize = i_size_read(mapping->host);
>> +	if (can_read && isize > folio_pos(folio) &&
>> +	    isize < folio_next_pos(folio) &&
>> +	    mapping->a_ops->is_partially_uptodate(folio, 0,
>> +						  isize - folio_pos(folio)))
>> +		return false;
>> +
>>   	return mapping->a_ops->is_partially_uptodate(folio, pos, count);
>>   }
>>   
>> @@ -2564,6 +2578,8 @@ static int filemap_update_page(struct kiocb *iocb,
>>   		struct address_space *mapping, size_t count,
>>   		struct folio *folio, bool need_uptodate)
>>   {
>> +	bool can_read = !(iocb->ki_flags &
>> +			  (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));
>>   	int error;
> nit:
>
> 	bool can_read;
> 	int error;
>
> 	can_read = !(iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));
>
> avoids the 80-col party tricks and creates a convenient place for adding
> an explanatory comment (not that I think one is needed in this case).
>
>>   	if (iocb->ki_flags & IOCB_NOWAIT) {
>> @@ -2597,11 +2613,11 @@ static int filemap_update_page(struct kiocb *iocb,
>>   
>>   	error = 0;
>>   	if (filemap_range_uptodate(mapping, iocb->ki_pos, count, folio,
>> -				   need_uptodate))
>> +				   need_uptodate, can_read))
>>   		goto unlock;
>>   
>>   	error = -EAGAIN;
>> -	if (iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ))
>> +	if (!can_read)
>>   		goto unlock;
>>   
>>   	error = filemap_read_folio(iocb->ki_filp, mapping->a_ops->read_folio,
>> -- 
>> 2.56.1

