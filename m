Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67DD5606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dKhXKWB4
Received: by kanga.kvack.org (Postfix)
	id 063106B05DA; Mon, 14 Dec 2026 22:06:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 012996B05DC; Mon, 14 Dec 2026 22:06:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E6AAB6B05DD; Mon, 14 Dec 2026 22:06:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B52A96B05DA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:06:35 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2C769404C3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:06:35 +0000 (UTC)
X-FDA: 85544729550.14.AF2938B
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010067.outbound.protection.outlook.com [52.101.201.67])
	by imf19.hostedemail.com (Postfix) with ESMTP id 354FD1A0017
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:06:32 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=dKhXKWB4;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf19.hostedemail.com: domain of jhubbard@nvidia.com designates 52.101.201.67 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797303992;
	b=nq+laBuSw6//Q7QoZcajyu4hyIuHC++E4LzWsSjEnfcR9hDWGXtpWmF5Wx6xjk38yHqBoK
	keIs/fSXFHMk0bm6BU6OLcuRouJ8QQJl41/fg/6JD45wMMhmRLZhGEC015QhEkUJNKkBEa
	8OxN2Vz/eoP7tInkza6CdOVvwRLoHVI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303992;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VJRThDo8FKsHj69o/TEsYHfDotxgGHyDwtsJ1ja1u9g=;
	b=k5s6E3eCN4CDLQqg8eiPEjuH4CehkCYN3rUEJMSiGrtaMCxbrpw9XX3DyjLsL0OCdma8g2
	8zNWzzBFMw5ts2Y4kS2B25bKZC1WW3bYpDTE65nLQFxzU2QB95JnMH6eCXxOEHyuYehKYs
	6EjFGa0JMhWzvPyAVYKb7Ug/o0q74Bc=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=dKhXKWB4;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf19.hostedemail.com: domain of jhubbard@nvidia.com designates 52.101.201.67 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UQs9jmTf95B77VPC33HFoMI2rCGdN+u7hptTgEw/b7rjPwUkP0jSq65Ch1rWXPX/sLbrhyY0WrT8JyZJ2qb+lI83KEe57e3tkbV6BtTj7XlbYsLOUZAhSPJIjgiRSVsJ1+W+CjQwpJxliONkiiixOJFXoCz873S/K/l74oSUBc8NjYwOzrJMZaQdINtd3SQiDFebdbM4KPBMl3+lBFxpz1KMmIeAxsEtc8bOnwvpfT9hxEqkG/xXGmneUTVDSgz1yh000xXMBjodS8H2/0MgGrDiRLfOgB9Oavb0jcl9EMVf/FJpVLBPWbWrk2AXgRqT9QI+r0Dmjx2Y4neNI3W9Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VJRThDo8FKsHj69o/TEsYHfDotxgGHyDwtsJ1ja1u9g=;
 b=p/lKhkM2Pbz9FO6/qkUiGIbPBf+oNCr48MzHa0Fp/Ub97XbE0sImxq5TaHtVZft9YSQj9PaajP/OYYrBgPOV8LN+wI9MdyTvRAbz8ijY7DjJ+PsrBSYMDQ05OhRh0c9V4LvWA4ud07JCastyaGxQyi0tRSEwOqlAoMThyxdCIJ4g29UxDug8rhfAgl337BApbxPYIGDOOu14lotKmK2KdVsxXNi8ZgsksHMqOYXOxTgzrx6bpfpAHQASBpPTIx8v9USiO0P1qrOtc15rcJLHUgqua9VznwyabyxUFi3Ptf6Hr5pESkkkDwOGcgAhUaFciJcbj+fyxHgS+9d7m7W0Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VJRThDo8FKsHj69o/TEsYHfDotxgGHyDwtsJ1ja1u9g=;
 b=dKhXKWB4Um0Y6rj0V8CodHonlx+pLX9676KcUAS26yfPq03Mh1kLEIca+6vvzWETYS4FCBoiEcART8hcY/juIXgx0jpHrupTQ4ITOwFlNg6Ks7+ld/IFxbFqDiysQGV9tfkTMh9YFI+f2ujd9bU7BoDDErOUgZVPbGGQv1tI+NN2C/CbBHTh5oVWEmfsMEsrYCgh/nvS27i+q6uTtXxRmOCr17dATKL2Bk8Rs33iJ5ayAWFmDLrcHhvqUD+bcd1GQCsKI0/yBYTXAaFzM3ntznNLAjZ8Q6DlGqVclLn57CWNVzOrn58pQh2FX7OwnxAkh9lxqklE10VZSC+QWM5yXQ==
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by BL3PR12MB6641.namprd12.prod.outlook.com (2603:10b6:208:38d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 03:06:27 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 03:06:27 +0000
Message-ID: <20ddf528-eb7a-48d2-b854-dac6d245fafb@nvidia.com>
Date: Mon, 14 Dec 2026 19:06:26 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
To: Chris Mason <mason@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>,
 Dave Chinner <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
 Jason Gunthorpe <jgg@ziepe.ca>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
 <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
 <1797277056.1.20537.0@kernel.org>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <1797277056.1.20537.0@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR04CA0008.namprd04.prod.outlook.com
 (2603:10b6:a03:217::13) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|BL3PR12MB6641:EE_
X-MS-Office365-Filtering-Correlation-Id: 883028f2-f594-4ae0-7860-08df5a58690f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|22082099003|18002099003|261026121527099003|10067099003|261026140227099003|261028144727099003|261022105027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	DoSCfRUKGPQJpBvEDAo7xXgVwLpL7S0aHw9HLTxhXVZdn0ru0lojRoFKi7I2Eqrzk6llMtfSFPt1sl8WSc7SEtaQKbNwM6xZebcRGM1hKqHe+JhATRwvMT2vKuKT3m2MuxC8XrYAlfQ66PM4HKBR14iNZrV1e4pYs7XfAKIyAbwITRUykH164BKtS5k+RzntbCehyRV/LkejeOCvRAzLBog9LwfGOu4jPfqH8fLCSCSy4w0Ms+4NdWBvC2b9aLbEmrti6+dKxOV5Pr9wwS5NSLF+EltswhYBvaYfCMVxyC5a/QppCOcANBAOcBGB9BLgsg5twRG33FfBt1qYD4cZmkkxQyr19YUqPoW2Zr04t7usZ2H+9sJIICEyr5DYkmsdVEmMzy/yvp3XnfbYEmCznVAlmhrtBNIdZ+EjaKnp9WuJptBP/Ugb5sO2aRGZqHpHcmp8tfP5LPUB6H2U9p6RorKzZoa5Bko/W7zh5g7DseCrdlC8T346Hksu/xiH5TMfmoZycQeLHInMz4OzQm1DiV/mPb/Fx0e3Y2ioBcic4QqKKRW1i7usexGLJ8Vm471TcXrJ/Ed/a+3WD7a9pxUv8l73gxPDvJI1RjjsvZuUXXgdCGWlH8q6MXLxP5jwGuRiuCpX2clQfvx6/yWAB4lMm6A9QX08lnmFgczRWCq5BGk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(22082099003)(18002099003)(261026121527099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K2xIUTdqRll5VXE4d0xFWlFONEtrRWlTUmNka1JSdjFkc0FyQWx3eEU0K1Bn?=
 =?utf-8?B?R3J1VFdBeHZLbzhnUjZjdHNnUE5NNE1VRHllMFhaOEw3V0lOWlM5ZHMwL2FW?=
 =?utf-8?B?KzhMcmxCb09XWjRqaXZuZlVzbzJFSDBYSEtpUG1NSmtCSm4rblBOMVZvUGxn?=
 =?utf-8?B?Uk5aemVrUzZYNXF5QWRNMHZweS9neFhqemZJWW9IMTNuK2hyS0F2ZzNiS0d1?=
 =?utf-8?B?YzVhMndOQm1uZUgxRWU2bjFGb0QyTko4S2poRXJVT1FtbGl2dGwzeTcvUDFw?=
 =?utf-8?B?ZllLSkhGQ2ExVWEwNGFIanVqOUFIditaaHZ2OGlTU2hYaTIzLzkrZlFCN3JP?=
 =?utf-8?B?djR1OGVHcUx3YVRGSXRDZUw1cytTNXNOQ1lTdHluTkprWm54ODNWNHY4WG1P?=
 =?utf-8?B?NTJmSlFROVArZHVxOUNOSGc5SXpDZ0ZYR1FvYXNCY3pMMEJ3OFd6YXpSWVpY?=
 =?utf-8?B?Q0JUSWJDWkZPS1hJZGR5eFVZZU1vN1p1V3laUVlzKzA0MmNlMzdJbkVJSzJ2?=
 =?utf-8?B?ZkFld2IwajBWNklJNEYydzZBaHo5Ly9iS0dwbm92TTNsaHhMbEdTV0doQ01i?=
 =?utf-8?B?bEswQ1NGNzN4UUM0OVBxaVZKYXIvTzFvSEF1dmxUUXhDZXBVZ1JibkNsRnA0?=
 =?utf-8?B?Wm9tNVpOSmRLUVFBek5BRncrd0dRT2wzdzRvbzhsb3g0YzlRbE9tYXhYRTRt?=
 =?utf-8?B?MUpVT2d0ckxwRGNBM2J2czRRK2hRa2dTaktQc2pVNzIvZkdTZzZQRGZTbDRh?=
 =?utf-8?B?dTdXSzhQQlpLVlVmdEV0dVdZK0N1a0Y3VURhcUVOa0lHOW5OQi9IRURxVHA0?=
 =?utf-8?B?R1piOWZ1b3F6TDlMdU5wMlJYTnpRRHhia2FJTHdqRzZ1aWEyQm1BMGxFNDJo?=
 =?utf-8?B?M0FsdFc4ZlViOXRWKzArOUpKS0Q5SGdGTDdZQk4rbEdqT0tvTWNPWFBRWGNx?=
 =?utf-8?B?UkdWWWF0T3R1Zk9BRnBWYVlqNEpmWmxueStDMTJicGVjUmZkcHdjUlJrVzhy?=
 =?utf-8?B?OGdRSFBBWE5hd29rb2NuYzJmQk4vdGhsc2FwVzV4VElCeW4vL3grWk1rNFUz?=
 =?utf-8?B?QUZNeFVEN0ZrTnczTFkzUzZ3TWNUbVdsa0ZuQW5pRllMNTFTRlhGSWkrUnlU?=
 =?utf-8?B?eU1udEgvV0ZDcU5URTVMekcwT3JQSlpYRHY3QmFCK0Z5Zkk0OTg0dnNka3dr?=
 =?utf-8?B?L2dwTTVtblhFMUpRTkV2UWpnR24wSXhVS1BKNjAxeE05M29zQ1lVY2tLR21a?=
 =?utf-8?B?cVEwZTJ3UkdaVXRjcUN1U0NhbWcweEREdnNDSnZXaXNqanJDOWwyenBVVW1j?=
 =?utf-8?B?S3c0Tk9yc1BtZjgxMUV3YkQwUG9MRDA5ZmEvcmNJVlllbVBLemR6RHFaWjJ0?=
 =?utf-8?B?ZjFkMXBzNW5ERHBCYWM1RUhVYk5RNFM2cExDVHpPWjhuUlZSZzAzWjdwNWhW?=
 =?utf-8?B?M241azBSS0JJZko1S2t0RzQxb0xBaDJzdGVtTWsvZ29zc3BYajFaTlBsUW83?=
 =?utf-8?B?L01lSldHZEhXMEswdExJUTdjS0lYK2ZQbWwxbG4xWVdKL2N2aTZacVhQQjNt?=
 =?utf-8?B?T0l0ek1TU2VjN3NRcjBrTGdRbm9ub1REMm9IZWhMQTRXZXBQRHFZUWxkdW5M?=
 =?utf-8?B?Wkd2NUVGeUdMWkRlMHN2ODZpKzdUaFJDNXhwdkMxTXVMNTgwTmRHYnR5cFdp?=
 =?utf-8?B?YW8yaHoyVTNYUHlmNC9qNU9BaVErTUpYU01IYXhVWi94NkRKcFZCbk1nTEVv?=
 =?utf-8?B?ZU5HeVEvS3dPcU9TV0VrM1pOVm1UN1lEUklxQ3NwVmw1YlQxY0pncTdjeVJy?=
 =?utf-8?B?Q3dlbERhemY0NTE2eDcwVzNsbjcwdnBWNWRlZEpQQXlQR0llcWV3VWVJN2VX?=
 =?utf-8?B?NVRZemFKZjhwck5nYk1jOHdnM1d5OXBPZ2RKUWM3dXpZQko2aC9qWmlvRFZy?=
 =?utf-8?B?U1k1U3Y1Y29zOEM0WHV2OElyNDZESEhxcWlzMVlMNE1ZbFgxZWM2K3dlaGJS?=
 =?utf-8?B?cDc1ZE9iK0thV2xaMlpYNlpzRzMrdGVFQnZibXJPeTZaMGlOYUpsRzJ6T2J5?=
 =?utf-8?B?WHJIZnptM2owRG9KNU42VUYzemxOOUx4dVdTUDQ0QldLazhKV3pYNXJDZFp5?=
 =?utf-8?B?SmM1bnIzWWZSN3h4OEUrUFg3azgwbW1tQzVMY3doMU1SN0prV09xQ05wdnh5?=
 =?utf-8?B?clo3VEpoT3djckMvYklyc0dlS2NVVVhTVzF1bjVxVEx4V3BLVXltRXBTQTAw?=
 =?utf-8?B?UEJLNE9MakZUNVVPc2dycU9mYUJveFFTQ295OHplTTJJQVI5Y0FVWTh0UEt6?=
 =?utf-8?B?WXQ0cU4wcXR3SjhMWWROanIvQWlaK2dsQWQ2a2JSMDlYYVV5MEFKQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 883028f2-f594-4ae0-7860-08df5a58690f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 03:06:27.7244
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0c+2P2lYPqFHB5ZLPn3lgclWaUL37n5+PlJHXAvEbDeMz22AiJ99Sbb4PG5DDGw14e43Jd4tmFn2bdzydyo6Dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6641
X-Stat-Signature: a5cqfn9kb7ox8fhsgw39y5p3bdtu6ggh
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 354FD1A0017
X-HE-Tag: 1797303992-527950
X-HE-Meta: U2FsdGVkX18TqpNOwl97iHJdwQ51ADFa+/JDFTehT3AgwecUyBYUz1A7vtJh8tHSMpT82pUwGHDCXeBDIn4/gM/N7L8ohKpPp4B/u8v6tsth73J4Vkd+5tFJyc5XvpWsEWe3CPoZe0rCcfJH0aDIfyKktC0P7X2LsTn1ygXXvUWXM0Jk/rUImrSDhz3otUEbMr4q3wBIxSDi76altKey59sFMT0HA3l4m6VuIfEBLQ8XcT8AqfnYqdlvkgvVW8wijRolaBlMUmZq+tSag/tXLIDYqXg1koVYEnWyGzK3z1jOl5ar6oRoBc7tOhucxqNUr7BWWou+WYW+esqVwtbCK+Wk3VN0lxS6t29mn9NeQC0lgTSvnIqIAGJSVubqlPXRK+vCINnc8LpclB/2M3L0ZtauLeS1D+3j2wq1kudsFAELtF5cCADuWx3PqT1RWB8K2sfhpXvLUpEFH0UfprrZQGcqNVuVgDj1gnPWS5LpvsGKQ5+OU521FmzJ9J25o04fdpsQJBpkAa7fA/+Nr36WYX8IYT1bpiEhZAfQSGj/XdR89QBgfgZlOHDjq5sKUeluHXzo0s+0+T+08pHG6MEYWTyfYTqtF93ned50VVT8rtRlWRrLAWk0F4BHamwNeULBTSpwjCGHQY9ZyKOjw6X4yWnd08qnX5EUHlSw4zKINwsbmGtUCtcLwaPUDjbDi/F74pEedafxF1H0NkJjg+E1tEZ2Fm1C5H2fC8qGF1E0+4++/0a9xNg+UWcgEcqrE0jAITfhBUTo21a/9aT+gWqtmgedXeuHtIHYiyWeBhDJOA5kOz0i1cK0+sWS1VruzzNms3jC/qlTrzeX3KG01a4veF+UQYPR11Nc/8dgGtFt5JsDvi1hJblXYWSr8zoTPdT5wRZkJCeVkCs+cG93yK9xhgpPHOeC7I08HSSVAQGSHZ0e9jdpQ+5Y8k/QxA1tBL4yllwxqyxtSbk+2QQXdZd
 kgXyVwL2
 YiJKb8CYj9ge5pmiNDEpuniTi8RhDGcHwW4cdTEwP+TIVDV0qL6pfya3ehuIx/ENWv77kVGYXkOGQykk3gpUMyPxucWmg5+lHQZWNXFI/p/cWk5XNWn2Acl9KS4AjXhgUbmtis0+eWv322NYm85o+VsJuQ+gQK5FGd5A1GfWViJg4hBHAC+aYX+s6NbIkrta+Xn4hU0hyUeUpIwe20alR5+eU2sf8fIuwMusniK5vt4erD9E1qgAm1KkNwowQENu0x1wfk5Lu0/sA0MmA1axByorNufpQCEVD0zQmyOUEamEVUUOuv58rKRRfmUXH8oGeggWCuu9WJgDW6XDr4Q75upf1HaawFtK0Bh6/fy2cnzzi0ymJtX0k7knSIIOlRLjlBmiKjnNjFQvuzCq4Wt3nLEqNxi+7GL2rJRwLJO9rjrvAV2HiPmJs+M2+XWsAtgoElDoxghTcWoI101Rbt7DjVkNDSMHF+cSLxfErD3RlXJhgXgNxgUEnYLBpLYwN5GZbpgLGuoXlanFBVMT0UXokWE0vEFJUZ4YpDRhxYL0ErHB4Ny5E2faz8Tl/fyuBDFhlfTynky1XqdX4ngUcWVzXgsJcQyKwAnWMTv/NtdesDQKbJ8gE7UqclfLZya+xdVcJfrwZLOW+FzgCeG/Rhr2xNkh9O1Z2RGFR0+2tdgfSPdZMPsEa/E5DTvt48A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 12:05 PM, Chris Mason wrote:
> On Fri, Dec 11, 2026, at 9:17 PM, John Hubbard wrote:
>> In other words, something like this seems like the right thing to do:
>>
>> diff --git a/mm/gup.c b/mm/gup.c
>> index 7d43ce717b24..4dab311c9607 100644
>> --- a/mm/gup.c
>> +++ b/mm/gup.c
>> @@ -1664,8 +1664,9 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>>          * lock must be released when this returns.
>>          */
>>         if (!*locked) {
>> -               if (mmap_read_lock_killable(mm))
>> -                       return -EAGAIN;
>> +               ret = mmap_read_lock_killable(mm);
>> +               if (ret)
>> +                       return ret;
>>                 must_unlock = true;
>>                 *locked = 1;
>>         }
>> @@ -1998,8 +1999,9 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
>>          * lock must be released when this returns.
>>          */
>>         if (!*locked) {
>> -               if (mmap_read_lock_killable(mm))
>> -                       return -EAGAIN;
>> +               ret = mmap_read_lock_killable(mm);
>> +               if (ret)
>> +                       return ret;
>>                 must_unlock = true;
>>                 *locked = 1;
>>         }
> 
> Thanks John, if you want to go this way:
> 
> Reviewed-by: Chris Mason <mason@kernel.org>
> 
> -chris

Yes, great. Although, how would you like to proceed? I had kind of
assumed you'd just post a v2 of your "mm/gup: don't return -EAGAIN
to a killed task"[1], with the above diffs. But if you want me to post
something, let me know.

[1] https://lore.kernel.org/20261214091555.2661-1-mason@kernel.org

thanks,
-- 
John Hubbard


