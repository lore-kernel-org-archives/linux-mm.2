Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F7DE606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AhgtOtML
Received: by kanga.kvack.org (Postfix)
	id 769146B05B5; Mon,  7 Dec 2026 12:59:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7409D6B05B7; Mon,  7 Dec 2026 12:59:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 609A26B05B8; Mon,  7 Dec 2026 12:59:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 329DB6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:59:28 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A330BC0A75
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:59:27 +0000 (UTC)
X-FDA: 85517949174.20.14C166F
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011017.outbound.protection.outlook.com [52.101.57.17])
	by imf25.hostedemail.com (Postfix) with ESMTP id A3952A000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:59:24 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=AhgtOtML;
	spf=pass (imf25.hostedemail.com: domain of csoto@nvidia.com designates 52.101.57.17 as permitted sender) smtp.mailfrom=csoto@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796666364;
	b=ULS/tZ60nvKxN8KczdR/2MYXDv8dN9V4zIWzDrTOSDyi3uTcOZWH0INAdW4/uSbHXCnJmI
	MFhZC+1YVokAyyFLFwjWv8C2W1oBLYda0Nc679d0L52BlbFVeOE6VMy4TD1IcVziqv1BMx
	Wgp366ye8x1rD32hRNB8TydQrVGBUYI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796666364;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=do6raV5C/AQ0cAkvpLY7b0FnXw2t7H2VnMrm6TftfrM=;
	b=6a9V/tS2DkMWQy5TKKZo8BGwKQNB021BR/k7kpYqt3uLBUGYO1ga7sOyAlv3+nNwEQf4dm
	p1VZuoQ+dcnvGNnK75pilkuoMQUuPF2hE/tyrGRnOvT/k9CmT0oqHXf0PNo2giObKVeGH2
	CXeFVVahA9Jq7NeTzAKJQcKKX2eEHj4=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=AhgtOtML;
	spf=pass (imf25.hostedemail.com: domain of csoto@nvidia.com designates 52.101.57.17 as permitted sender) smtp.mailfrom=csoto@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wJyr2/X2dmivDnnrlucSVZqfPPAG1x2gNtRF0I6fQm1wFUhDmKwBGLRyRo35RfyIuVnlyswLKkzC/zUKyonwfCIwcEIdT78lDz7z2+58wDBAxXdGYytHO6XblYXJ6xaxM5vxEByhcMQqgDPyvjOqNASrVdLqdPzy9vJgUBgtE/cGTBddFrnJu1T+dunReqHStXHnzKIxj13oT8njSbCLPa8HNcxI1iTqh/afn+UemXvs+sKqAgL6gIPT2gS+xInVyWQkXaCfoLE6caGXPrA7YSdrw6QmslGDpYBhdYludz0grGmnYPfBx+GCQebMQVznmQklDsVb/gpUR43xSl6sTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=do6raV5C/AQ0cAkvpLY7b0FnXw2t7H2VnMrm6TftfrM=;
 b=PaIu4UXP60qy/fQvOVYNKrIVyozPcb9QNcFje0lCa/0e7SR/ZMCqyFF0I19M96oEzT3LO8r3i5oXv8PzX++Oo8ZHjvkutbj5em8uwOyHzmepQbvDkPspbM1PD7sru0/yR2gjQYW+MvbH4Qw62qK6ymUsFmeDZbKBCvHBuVd2z39+l7Dr1b5BYj0i/TbqUUQWUkp/1iqbWBCdiR4+gPH0yiYpzkFMzAFCWfX+GoVzmGuRwXlkR/vSgUaC4fFdrJFyYUBWx+oRJP8SJWOxLk9l7WaIEMAMWcy+kaWsw0bE+pAXPh8zwiYbbPWKm5ZH7WqhaxFVjV+e/RpDQNw8fxdDGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=do6raV5C/AQ0cAkvpLY7b0FnXw2t7H2VnMrm6TftfrM=;
 b=AhgtOtMLNJiOpQM/U32ZEnvBjNQhLFFQgG9Z0K+JunYCsVUG9hC2M4ZKEDNEGBs38SyuG6TDTf913si2im0qBjw2ps+FYkH1pUw3Qi+EkRts1aAFuw828Q1Ju5f1fj4nE7WvCBgEkKcOForqA4AYjjz3KnzoaT9VeURYh6m4CNx6VRllEVECEVF3V/01HNKn1J9L2P49treo2KIrt2l4A5GNbDT+ui8366XqCUDldf2ZZF2YcGulOrnP3GwMoaPH3Hg9N7UkxMYO+Z7GBIZydGeY7d1w0ltegLYK+job2qU5cvmRl5WCFJA8egBZT9mo8D6qV9Es/q/59ysttr54AA==
Received: from DSAPR12MB473869.namprd12.prod.outlook.com (2603:10b6:8:518::24)
 by DS7PR12MB5959.namprd12.prod.outlook.com (2603:10b6:8:7e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:59:20 +0000
Received: from DSAPR12MB473869.namprd12.prod.outlook.com
 ([fe80::6b5f:de45:4a:330c]) by DSAPR12MB473869.namprd12.prod.outlook.com
 ([fe80::6b5f:de45:4a:330c%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:59:20 +0000
Message-ID: <b3551e8b-85d6-4595-a52a-e2077d7fa364@nvidia.com>
Date: Mon, 7 Dec 2026 11:59:18 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks below
 EOF are uptodate
To: mm-ci-bot@kernel.org
Cc: akpm@linux-foundation.org, david@kernel.org, rppt@kernel.org,
 vbabka@kernel.org, linux-mm@kvack.org
References: <20261201212140.1168851-1-csoto@nvidia.com>
 <50634d50b710df921eb20fdecd62abff3ad086f2f66d3ff5b1b59e783186fb2e@mail.kernel.org>
Content-Language: en-US
From: Carol Soto <csoto@nvidia.com>
In-Reply-To: <50634d50b710df921eb20fdecd62abff3ad086f2f66d3ff5b1b59e783186fb2e@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0208.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::33) To DSAPR12MB473869.namprd12.prod.outlook.com
 (2603:10b6:8:518::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSAPR12MB473869:EE_|DS7PR12MB5959:EE_
X-MS-Office365-Filtering-Correlation-Id: cdccae7a-248c-414c-c537-08df548bd19a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	f95Xgw2uRIZ7UkfW/gMjN3bv1WARMblvP/O23SIWfA4l9TuYUPUcPSUB/vyl19e5SjTJX9zCF7vy3luBtA/LCLDwG4+nYrSoVZ7mCTWaNIXE4luCM145c+ZcuTTs0d21Kei32TlEUu6yxVM7B7PzLv2LYfK7/84FnBM6K+BvNkYdaKoq622iHg+IhvHXgh/8MVhk3j3+PWvIatjJixwtLSuxTqsoyYt4eHncAoPGy3GrIRksdbFyc/eMBKCzgrWgCtoMtDGvnfD1PF5HKfLdn+tuO1w0C+Wlvf621PczrpucL6cowfaoRawN5G5Gzr2oQh5WRm3VD2Ue77liGHuzIOdec95MfOkUa2zJUaa8WSv9r2wD5fZaky4708WfQsG3VhIjLqubVJQiRrC4TvzXA+MLyb+7MYGPpMmNteYVsr6MZnSNQw+pQ6d4c0SSVFCOQzi9ZxQb656wHH8EVSYjQYBw3Et3NeXoCWXDEQE53pKGzD34PyBVn7RehKbm8q4EnGFUDqEZQMtnnkDshbwIWQsIq/yTeZoyziWG28bBg/YR+FATuxRpV3clHYFCdvyAIhYYskSNYfLbl8p4JuOBOQIvAJeuBv55a5C0ERCQb40uNcgq/iue+PzOX5VStKsr1GnCKF5vL8Kj3KFu6JJdKZCEnEfX9JMjkTIqdnrB9i8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSAPR12MB473869.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?czNZd1FheHRkTWVLclpQSS9sZDMrZXdjR1gycXhaYU9Fa01PVUZuaVo2Mmw0?=
 =?utf-8?B?NW96d3VkR3d2Sk5HeWppS1dxbTV3TkpCMmZvLzAyU3BHSUEvMjZKQllTQWlV?=
 =?utf-8?B?eGNpdGxhQnFXM2xVU2ZQamFiZnZoQ2dKSTdjODQzNUgxUUVpSXEvTVJjcWtI?=
 =?utf-8?B?YlVKVUhhYm9YN2dCSU5sKzZydmdiOUtETkE4MklnZFZJbmx6OGhZNXUyVlQ3?=
 =?utf-8?B?ZFRDaDc0UU00UUt0SVd6bGQ0NGZteFUrWGY1NnVJZXNhZGNNTFdpeno2dHFI?=
 =?utf-8?B?WGxvWDU5WFBocm56R3dDUGQ3TG5WTE1OLzc2ck5zMHpsalF1RjlCNkZDelcy?=
 =?utf-8?B?VExRVDhFdU1XejIwOFBUWDUzY3EzMFMyaXNwU1BseFB5U2ZOUVRhc0hyRFdr?=
 =?utf-8?B?cENqMnJONDFScUtnTC9SUU9wSTdTdCtkNzRzbDQ0aFBNbGQyMmc2VWpoQ0NM?=
 =?utf-8?B?UHNxcnAvd3RKSVl3Um5OK29kVkcxN1QvMnJFNzBuN1lrZDlBM3k5QXpFSG9i?=
 =?utf-8?B?UTF5K2xoRS9CMDI0WHBna3JBM2c3ZXBZTGhTQkRkUTJWRzEyMnBkVnRMb0pk?=
 =?utf-8?B?UmsyOFRZbDhPWVliSUF6ejVDMmZmd2dJQTlncFJjcCtCc2QyL0QyL1JFQXVH?=
 =?utf-8?B?NVJDbEo0ZUtvMnQvQm9sOURVYkVwcWk2LzdUNTE3aFRMS056UmRBV0V1TFZW?=
 =?utf-8?B?ZzRTZ1BPT3JUK3IwN25RTFhnUWFnWTdTbmVpd0NEV0pUNmNBL0ZIOE44b0dy?=
 =?utf-8?B?azM5ZFFoOVlOTTNXZThXRUs2MWNSYzM1blZ5WnZ4czduS2NkVTdzZmwrenRp?=
 =?utf-8?B?eU5oZnk4VnhVRmp0UFlMcFdXM2pEdEE0bnQ0UGZMSmwzby9ieUpFQ2lUYSs1?=
 =?utf-8?B?ancyYzhSOERnYmhJOEhIQ0xIR3JsM3lvMnlZQXZheWo2Z1JNMGs4LzVjSTd6?=
 =?utf-8?B?SXlGcjFnQ3Y0WmNBYU5XQUZBZXAxTi9UZ1JrLzBNV1hxS0R1T2c0RWRIN0xH?=
 =?utf-8?B?SUdUNEMxSTFlWkV0em1kNmlieHhqaXMzeFpLM3AwZXozYUlVU2lTdGZoNG1U?=
 =?utf-8?B?OWxCU1pHL1BPZG8zNEgrRGpMRDY2dVl4VnhkVnRNS29xQjZ4Y2VGajNEQkVk?=
 =?utf-8?B?Q1hYaUNqNWhpYitqTjBxOGlBUGhnM1pBcE5OTTl0UVlNTjU3YkZDbVErSFpB?=
 =?utf-8?B?WnNjQnZiaUZLM2dmZ011bnYxQ1JySTcvRVhSenVjanNzOFRYZTRST3A4N2hR?=
 =?utf-8?B?ZGpJSkpkMXFKRWhFaCtFbHBtbkpSeUZXelNsclJtWG5BdkpzZWl1ZmllRVhu?=
 =?utf-8?B?NWdZNlI2RE1MRUtLZWtreGhNMVNKeVhmc2thelUrQTR3cWt6eTdNZzY0TVV0?=
 =?utf-8?B?WDg3Q1d3cStSMWdTRTdTZ094Q3ZicGpDY2NoNkt2a080d3MrTjFRUHhYTUVH?=
 =?utf-8?B?ak5UYUR2T2o1ZmtZMHBMWVhWTG9DbU9lSC9VeWRlWjdjMnNZL0lmc3NITFRY?=
 =?utf-8?B?b3pmc1VKMHlHS3NscTRzTndzRHlKTm5CYUtMSXUrWGMrTW5EaXhWU2gyby9Y?=
 =?utf-8?B?ajJDNzNiOEt4Tkl3SXlsK2VwSGFUOFB0QlJITnJyZWZZMzF6ZHFQTGhpenNE?=
 =?utf-8?B?dTZETDdkQVJoZ2Z5cDlDTS84YVgybXlYTFIxMmlYWEZuMllIWVo2MTJtMCtG?=
 =?utf-8?B?TEJSTCtZbWpYNzBOU3RaaEFYTUN0Y2ZYUFpKcnhDRFZiMFZxcnBXK3N4dWpZ?=
 =?utf-8?B?Y09XdE1ETysvck53aXRkMUhHSG1lbUZ3SlNvTzdTNVFxUjBUbEd2WGxEVUJK?=
 =?utf-8?B?WHhqOUpud2dqRFdESm5TQXpxRHJnTCtXNHRIdFhRdy9OUW9kSzRHQWxQVXh1?=
 =?utf-8?B?Yk8yTGlsOTluU044UjJmOVIvYzdud0VRVHpXcytOd09PdUNlR1dUZEpMMWQ1?=
 =?utf-8?B?Nm9EUjdFZXdnT1I5YStJQ2graVc5VHhHbmtHRjE1MU1SV1pENjlPMU02Zklt?=
 =?utf-8?B?WlE2SXRwSjJ3aHc0NFlMcE56ZTBIOG1qSjV5c2kraS9mUFU4MW5hak5qMnp2?=
 =?utf-8?B?dXBXejY3a0cxN28zRkt5Y0UxWFpobDd4clpsWW1NVCtCY3dNRk1YZjRUK2E4?=
 =?utf-8?B?VEN5Z0dmUGN6Mks1dWEvUm9rYWRXVi9pb3BWYWVTT2xIYW9INVc3dHI0QUYv?=
 =?utf-8?B?Q0svSnpQR0NSSjZJMmJTb1ZEVEU5ZFRKQlZmWnlvbGxnbHA1bjVxUjYrQXBa?=
 =?utf-8?B?dzVsMG1lZ0pPNXVJalZ4WjRiL2x3SHJtWkQvKzgzZ3FxdXVKc0laWnk5ZHFZ?=
 =?utf-8?Q?tUMIVC5oHWWZXMV5y+?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdccae7a-248c-414c-c537-08df548bd19a
X-MS-Exchange-CrossTenant-AuthSource: DSAPR12MB473869.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:59:20.4774
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ueqElbZRFG95d0hfIBmQN+bmV5zyxcSernqyGFEZ/waFpmcv2EyGTumMoC/iKbQzF1OVC7kuFYv3NdaEQ3A27g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5959
X-Stat-Signature: 9wme7c4rnfhrq9fred9gunoa3zm8qd75
X-Rspam-User:
X-Rspamd-Queue-Id: A3952A000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796666364-686464
X-HE-Meta: U2FsdGVkX191iOSSVF3JulnQAe3CceW4BVNMWruZsGcQx+8UYCsRVkdTb5GVpqNHsf5B4+qkMOqdZ1AOiddvtcwCR/MxosB47q6GCqPJEwNDh2WHFZXMs/P75HMu0zuI4ObS4iQAxBkYC42qtqVRU/eKnRfZPyg5RcqQThOAW7xVpiCye7pBrUwy5RWWe4Z87Wc7HyytNSURtXuMuBSyMjoLp68G3olur51JnLxXGcw8NNgcpjFPr1IC2dAa8CKy1GQXoSC00nueWyccytIpMOmwYRPkXXvz8OSy980bjcN3SExz3uNsKPrsZNK1ZUcCgOc8rquBUtEzPcs/+ZeWdccTWVUa90oE2otcr6k9NER4P9zRSCqnAtKZmIt3rRaPQiSiIRAf5n3CmPJNhcKs48ysgxJmL/DbI2RX6cCK4GDVPCQrut9lrG4GYzXoeIIIBZGV4WaZR30IVSa47X1p9nOVTBJl2cBBJWMFJNye5r61ljZtmm5RMY2US/j7DqAFcaO49Xn+qRdegvUsFD1zAMSgGzGDL3zp83yOegS6xLdkLw7INz/nGyYiutZn/gteKylJV2m7NmB4NViOKKnqEI3uVaM3v1zT40pAF0hydpAw9h/4rY/9Fjn2w48gtIeDDygxAUjGR6EQdKEwbJuLvEilEfoJCfmLK+VNdnhA7QOoEtF5PQ3clCPoFmYBFKhTfKDXEFLInueXic/rgrz4wZf6W7G45vkN3ij/6KDM5Nmu53ogWAcExU7AGN/xK7lQ8pKiMVqdlnkZMHXZkO48L/AynSGiFbORM0FSBI6UX+RR0WQANK3yXQqQzp/Yh7W673G+pH5OoAhzygJJSovXtkMv1P8W5WTVFKlEljtc9gKgBRerl7orAZdpMTPLePSRy7f5AwO90zi2n7NFQjmYHSak6kzwdneJLrbWwNaTPRvBN/Ire2Hs2qSUGf15EGcQuOAtdQlPaK3YaR5AkUx
 JJ6omVK6
 7n3LsMuNySyTUduRINcStGDT3TcImPOvxnhPi7VFAh/dc/uvxuALtwdsYy/e/Fx0jNxujGOkQ/wV+jrDlfBGihgIrhanaP6lkrfhGSkMIFUsM+JmGtvozr+t95/bs63ZRB4uFVqtpb37uPT97f7PzpLoTWsMMgdE7Mml3FPFfPVT+emeqn2v3xoC5A6lpE+RboF1BKv9z1Gi0+1GBZblIBUdy4PDLM6RYyFPBbPeETlje2dgHdSPOyn1NIn5KfcWqphveidA9x7ri7V0onXKahu0UoIopWNSu/O0SzfZNwI3g/VKD455Cmunvzghvae6G6anHMg2bVrtoDZGdVpInsmnxDuAvr7P4l1WkCiKjVV4eqSJtx2yllvb+U9X3GdfhU5B69Zo1JcLE1ZC3o+jRFtDyTknySpbCv8KdxyLfwxtJQAHYlZNsHagqePXQFDo/7uyPXVQkhdYIqcdG8cDPy/n/J8QW9Q7SC+d+wN7rfLnlR2nNEBblc8Y5KwUncVJEfawgw9rCFFII/iliM65QdMp85/i8Gjgs9Iwpjr6N5gaFs0rO1BwZbD4QXX6OwS/6mTSQWi9IOsoHr8WS90EIJLE34bybQKtmBS9XXywMa+tpiT7WJuzv2UmDDJ/Q4cAFdcfgk3Xu6zH1nooFIVeQedXxtiWAkKwMAzk7hso3eK45tcvmrFEHMJY9Ajb2pA6mRG1RQk+GKmfG+RH162yuIaSkzEinz0OoiEOHv6PqHpoGVhCPR9dHNd3XgKUcKUqdY2Wi1j5DQHbZ/ziuHxjSiKl/pwJvQ3ror8fPIVOAAp/7R03xzDpZbOT1oiGvo3+AkEtH+vU1RWHSQL/9cIG/cOegcoXpbKzYldlKtxBrcIIJgfg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/4/26 9:06 AM, mm-ci-bot@kernel.org wrote:
> Dear patch submitter,
>
> CI has tested the following submission:
> Status:     FAILURE
> Name:       [v2] mm/filemap: bring a folio uptodate if all blocks below EOF are uptodate
> Patchwork:  https://patchwork.kernel.org/series/1228646/
> Matrix:     https://github.com/linux-mm/linux-mm/actions/runs/47349578774
>
> To check out the tested tree, run:
> git fetch https://github.com/linux-mm/linux-mm.git fa7142277f7c0d4ab4d02b5c98ff4430463e0b87
> git checkout FETCH_HEAD
>
> Failed jobs:
> VM tests: https://github.com/linux-mm/linux-mm/actions/runs/47349578774/job/145098144827
>
> Failure log for VM tests:
> Step 'bash .github/scripts/build-kernel.sh' failed:
> Building kernel with MM selftests configuration...
> mm/shmem.c: In function ‘shmem_swapin_folio’:
> mm/shmem.c:2583:21: error: implicit declaration of function ‘swap_entry_synchronous’ [-Wimplicit-function-declaration]
>   2583 |                 if (swap_entry_synchronous(si, swap)) {
>        |                     ^~~~~~~~~~~~~~~~~~~~~~
> make[3]: *** [scripts/Makefile.build:290: mm/shmem.o] Error 1
> make[3]: *** Waiting for unfinished jobs....
> make[2]: *** [scripts/Makefile.build:572: mm] Error 2
> make[2]: *** Waiting for unfinished jobs....
> make[1]: *** [/home/runner/actions-runner/_work/linux-mm/linux-mm/Makefile:2244: .] Error 2
> make: *** [Makefile:248: __sub-make] Error 2
> ✗ Kernel build failed
>
>
> Please note: this email is coming from an unmonitored mailbox. If you have
> questions or feedback, please reach out to the Linux MM community at
> linux-mm@kvack.org.

The build failure appears unrelated to this patch. The tested commit changes only mm/filemap.c; mm/shmem.c, including the failing swap_entry_synchronous() call, is unchanged from its parent.

- Carol


