Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A64E0606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 07:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=03ppim+j;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=QesfxOxG
Received: by kanga.kvack.org (Postfix)
	id 390156B05B0; Thu, 31 Dec 2026 02:15:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 340AA6B05B1; Thu, 31 Dec 2026 02:15:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E3246B05B2; Thu, 31 Dec 2026 02:15:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E9A896B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:15:32 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A6AF5140219
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:15:31 +0000 (UTC)
X-FDA: 85603417662.16.911CD3D
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	by imf04.hostedemail.com (Postfix) with ESMTP id C407B40007
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 07:15:27 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=03ppim+j;
	dkim=fail ("body hash did not verify") header.d=oracle.onmicrosoft.com header.s=selector2-oracle-onmicrosoft-com header.b=QesfxOxG;
	arc=reject ("signature check failed: fail, {[1] = sig:microsoft.com:reject}");
	spf=pass (imf04.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.177.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com;
	dmarc=pass (policy=reject) header.from=oracle.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=fail;
	t=1798701328;
	b=1hsqI9O/MDV/rdlup3qH/8L1emu4oBaSlHc1cU8Se7m1ImP7ZeTr31LFEWHfTo4hctozPv
	QMMJ7ku/QNkqoSVKcyfQEStnQPum2cS1sWHag67ej6jDKGPvWhD0+jJRynd3S9dtjClgOu
	UlqxzC94QO2FkCNwbOb3ZQjKQLLYmH0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798701328;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wmxc+pZVWqa/umNlbLm25K6HpPyD8QvuJ4Xj6+Yt9GM=;
	b=J4rIwWHNVR+HaevZemdbhfO5hxnX5D+zLtGJNN5TiOj7S9fbdq3J05CQ7EoRw0jXE7RNSX
	9snJztvffC4eUr8L7PY6HiAeOc6usbJ4AFfycbzLKjP5nMMlnRsYm1B9uzdmuZH2T323rb
	qiccaBLnG1MjII7Mk5enAKMlnof06oQ=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=03ppim+j;
	dkim=fail ("body hash did not verify") header.d=oracle.onmicrosoft.com header.s=selector2-oracle-onmicrosoft-com header.b=QesfxOxG;
	arc=reject ("signature check failed: fail, {[1] = sig:microsoft.com:reject}");
	spf=pass (imf04.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.177.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com;
	dmarc=pass (policy=reject) header.from=oracle.com
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV4Jbwr1467666;
	Thu, 31 Dec 2026 07:15:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=Wmxc+pZVWqa/umNlbLm25K6HpPyD8QvuJ4Xj6+Yt9GM=; b=
	03ppim+jYNg99srqxKdoYWU45P6Y5vxs0ToHkb44TmqI+HXPtM5QBGZdQNDHvv86
	Pr/5kcNOs9I4/P8pXP/usMVyO/pLjr1EGNqaj48fT1m5uGrqm/wWyxAXOwSKuBQX
	FQZl0GJOcK8Sx2Ta+6uvG4TUI2LsCxk0lcEuQdJAQzSQnKC6jvoMWSV+9D0mHvdR
	gQydbstnjj4/t+iG60BRNt4E54r5Pbk3mm9ZKiuMewE90aNTl2xR8P5YnJ/73sVT
	syZf3NGg3tTl7YFvu1xB41pWy/qdnvJJRia+J001p466F7pzXKa7TXOgVMC4ixmE
	PHnDAu0XdquP8WUZE2/AWw==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt4c1mbty-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 31 Dec 2026 07:15:15 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5wmuw2782983;
	Thu, 31 Dec 2026 07:15:15 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011061.outbound.protection.outlook.com [52.101.57.61])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jwcf6xveu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 31 Dec 2026 07:15:14 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IG8Hf3poNo2uAYgaNTEIyUp0ZRWBKS9NnU1LVWdJyNXlHTgr1Sn5C0hiQsIXOTCbHjeSwiJuLTM/SPS6k2f3ktTe8nqqAqAZbNfIJKgWLygzJ4xINDXCtO0O9syouMfTlSigD4/7yaQ+SD5Dk8xWpKv3BpvoSvaV/JsmqAZrzw/lpZ5M9xxUpTLzOpgaasHeeFPAQLKwpnjO93zRYc7fz5s9NGYnzEZmjL+7e/GeSWbRPPs/IzTeD6bPQj/9x5W7BMDkqqhottq2vLFiHIsrENV3GHJncy07WtGG94DjIRaKvODu9y+Kz2CqN+CrbBNMSwUkuV4FT5LiLNqSeL1ncg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xHabMbk+3pd2iCKSeiGWsbjrP3xv1KehWlzeY2sXxuo=;
 b=LlDVPY1dRg78px6de7A8VE2XWXshpD1l8zGdAWUbM+FD9r9ZP528H4+gO+gQJre1mc7JMEdVbYKAUNFOgNrnIiw4vvR1Dz1O3vFNixCcC91sumZXboLs8eGF94Qs7gPDuDND5e19+xAyeFIVbU+oGXiDMjY1nezvzBRcY9U50Ph98aaOst7jOKZMSVWDPOr8TA6movU/KqzlVZZnbd8jPvYpc1J0rBLoELN8bT3LvtM5yCtfGp7E5uWxCjFUKOyCl5QAcfVq0ywN/7hFJTrS6xhprGsgCO3xYJjqtmmEJS9CKdvA5Vg/4vBUF/Lejtnwrfk5ofOKraEuB/flds4Yag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xHabMbk+3pd2iCKSeiGWsbjrP3xv1KehWlzeY2sXxuo=;
 b=QesfxOxGWKCZXWNJoRpKdPrQ3cw5ONsSJ7rU4ej+37W4Th5itIW+7qxegNQ3tGYjyK4QaAKulLNOhxDXO6ku0scUFeUvLP/IH8ueMQ9w9JQ5FQL9OsLZBwV0E8LGNXjoSwJ1Dq5QgPb5q+iy+SLFNrelFrQ6saHIWiwFVaI6N9Q=
Received: from DS7PR10MB4990.namprd10.prod.outlook.com (2603:10b6:5:3a5::8) by
 BY5PR10MB4372.namprd10.prod.outlook.com (2603:10b6:a03:207::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9; Thu, 31 Dec 2026 07:15:10 +0000
Received: from DS7PR10MB4990.namprd10.prod.outlook.com
 ([fe80::48cd:32fd:985e:239e]) by DS7PR10MB4990.namprd10.prod.outlook.com
 ([fe80::48cd:32fd:985e:239e%2]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 07:15:09 +0000
Message-ID: <41fe1324-0a62-44f5-9177-23c485e405ce@oracle.com>
Date: Thu, 31 Dec 2026 12:44:59 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] ACPI: prevent memory onlining during dock undock
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>,
        Oscar Salvador <osalvador@suse.de>,
        Andrew Morton <akpm@linux-foundation.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@suse.cz>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        "linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
        "linux-mm@kvack.org" <linux-mm@kvack.org>,
        "linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261229063605.3697802-1-partha.satapathy@oracle.com>
 <8efaa3e2-e73a-44a9-a27f-d08128aba088@kernel.org>
 <DS7PR10MB49900CDE3540B09EF55FDE9BE020A@DS7PR10MB4990.namprd10.prod.outlook.com>
 <2026123053-research-refill-0939@gregkh>
Content-Language: en-US
From: Partha Satapathy <partha.satapathy@oracle.com>
Organization: Oracle Corporation
In-Reply-To: <2026123053-research-refill-0939@gregkh>
X-ClientProxiedBy: PNYP287CA0001.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:23d::6) To DS7PR10MB4990.namprd10.prod.outlook.com
 (2603:10b6:5:3a5::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR10MB4990:EE_|BY5PR10MB4372:EE_
X-MS-Office365-Filtering-Correlation-Id: 47ebb968-383d-4222-e615-08df670dcdc9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	MsYs+VUk3qfvsuQHFRNyIadOlIjBHxV+54Wwo+9q6+YmuVgwV7aZq/Lk+Rzw8PCAcnDFY+PLJ/639MXps6rL54Ra1Fe48Mcpha11gObLD85W0EPs6jkA0gn2fJ9XrM0eZKLbyPpRcPT6C1HTFgq11X1paRR6jWkCGnN1oQ73n2SfvcR+BILpM2wIBPLvlnadIoDuABZIlZIzZtr9iAIYSrM+SU7M1adW+lsGC4mId45vDhogA1fhN189U8fFgbLvi6k/j3bxkEfMsaA0RPLup8C+vbmS4pQmaAYDDSLe65coIhN9Y1yv1xI4rLxSgKKdxxc6kTxqzP93IzpRPp90PP4MM8JnfuXi4oRCxRHp9zIE1HiZsXRz+bkQDlmt5P9U+lw39XqUdQcAh4n8F1PIg22Jws4po7sOrspa5ndvwz4Nse4xDe342ZtnJpeBgDVI8vPYT2n+gpauUD5/Bxtmj9BLxV/zZRAeqX9PFsmGxhMQZYp3a/B+iVkp5ghZ2lxP+0Q0BdN3qHGQgAgo6JZPHqAzcvUFDyeXidOxZo7z+ZNwBbcC8XF0ENPTczvJIawBL4TJR4UknzPhnSBP4HtSULYophbj2UJ9CNx/kxEZIXKlw1Lg/t6I5TW8s29OwSb7
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR10MB4990.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q2JTWjZtMFE2R2F1L1NqQnBrbVArR1FKcC9hcVgrQlpQdTBlZ3NXWTFQVG1H?=
 =?utf-8?B?Y0hKdFQ3em5nQWUvVW0waTEwMXVZeGgwVUY2ZytMaHNVMEtIM1FpOWVYMWFs?=
 =?utf-8?B?SkVseDQ3ajY4TG5oWnBvTUN1dmxzZFdScDk0Y2VqU0tKRWVTSlVXdjVGT0xI?=
 =?utf-8?B?QTBiclBVYkJVUExZellrY1VjcGVKUGZjdDZISHlZRVNpMktnZHdwS1hYeTJN?=
 =?utf-8?B?d0x2ZUw4NFZ5NG80ZUdENmd5TDJNalBXLzVVVTZrdVRjcU5PWG5oTXFHK3JI?=
 =?utf-8?B?YnB6V0xsbVFQNjdrc0NoS1Byd2JhN3dQQnNETjh2bjJHUmQwWElGN1d3b2pM?=
 =?utf-8?B?YnFJNTRKVTNCZDZodXQ5Q3oxWml3ZTZURHZCcmZuNFowTzltTnVYVENKRXJy?=
 =?utf-8?B?Z05ocXNMcnduKzh1eTFqek04QzgyZHlEanJxT2hYdmI3MzZiMzlKVC8wZzRN?=
 =?utf-8?B?SVo5ekZVWW80QUZTeHZiRXd2ak5NNDliY0ZUUlk1RnE3V3BKQlBDS0M4Sk9N?=
 =?utf-8?B?RTRkK3I3djVSWjhYZzAxdXh2ZGVGL2EvMzlTSUZJU0liaFBwYm5jS3JrSHhC?=
 =?utf-8?B?YjlEQmNSTmFIYVV2QmVoRC9Qd2NhSkdSY0lyTE1oUjIydlhNVHBIVTlQYXRz?=
 =?utf-8?B?K2RlS0hRamZKRjRqeVhSd2U4RTlkQ3lGUk1CdWN6akVNVUczNVFvVERndys4?=
 =?utf-8?B?YmxVQllHRGJ3QU9TZmFXU3ZNNXU0U3FxMHFiWkpGNHdQeHpLOE9ZUWQyOWdq?=
 =?utf-8?B?U0pzeDBaR3VLelZnYkpCMTh2RHpyTFBxeXZ1d2JwalNTcFFyZE5lVGF5bmdF?=
 =?utf-8?B?cHI5eEFEWTFBRzloamFCdGswS0hib1lKaG9VOWU5L2oyNkJPMU1BSHByVDNm?=
 =?utf-8?B?dTM0RHZndVN4ZzR6THVWdFUxb0JHelAwN1RhNDhXT1NBaEdLNmZwa3hJU1VN?=
 =?utf-8?B?cHBZQ2dERHhQYzJpelZWOG1oOXQzL2R3TStNaUlSdVdFTiswaitQbTVUQ0Fm?=
 =?utf-8?B?ZWM5QkgvNURocW83aFBFOE1NaXRjUG9rc0l1OHNLVDhGOU82RmUwNFBJUDdj?=
 =?utf-8?B?cXpOSVFiL3hBQXFhN1d6bksreDE5WUlYS1pla0xyMndtb2VqRmdLVWxzQ0RI?=
 =?utf-8?B?N3ZGcVNURWZML0RkSkdtWUZna0xDeWtFZ2ZYVFdDREFFcitDKzBOSjhnUksv?=
 =?utf-8?B?YXZwR0RweWxKQVZqcGljaVVxaDZmaUFPZUltMTJoYWszcHdLSHh5dmd0TStS?=
 =?utf-8?B?T216Wm85VHF3cjM1Z200dTBWdXV3R0taU3VPWHlvQS9mT1RWZjUyajlNM0pz?=
 =?utf-8?B?cEtONUhTWG1CUFZFNHRnQkluVjZqYlFVRk51bXR5VUM1Mk5XeTNiME45S1o5?=
 =?utf-8?B?QzlZTW1idE5yVlBidGlUQUlQcUZteHN0NUNNUmdKNEkweDZOc2hta0NaNXNC?=
 =?utf-8?B?MjZpWlREMTdoazBSMXZPS3ZRUXV0OXl6bzdudWhmaDJ2RStDY3Y0dHF4NW4y?=
 =?utf-8?B?NFdhQ1dQU1ptT1V0MFV0a01UdjlrMzVacHUwN044dXhQNkduRWwrOG80MkZI?=
 =?utf-8?B?SUNCdTh2Rm1sVDlsMFlNNHZvS2xTUVVoUHpQeVAyNzhKN2FRTUhWbzRnUjVn?=
 =?utf-8?B?aVpsR3FTd1FqM2h2RWNObFFRcElxem5zZWk5d2orV09qT044UXhiU3lESXg5?=
 =?utf-8?B?YWVkbnRLQWxUZnc1YjFLZFJJYi9XY2NJUkUxdng1OGlpcyszbE5DdU5ZbG1p?=
 =?utf-8?B?RXBOdVNqOExKVzBsY2t0cUZiZjNyYWxWRWZaOU8vNjl2Z2lNRHZXODhkMFd3?=
 =?utf-8?B?UWk5WmExUDZ1RHJxN0toaDRacysyekFXdHJCZW5sUEhiTzBESGYvTWJjVVcy?=
 =?utf-8?B?TlZXWHM3TFdHRlhFYWkwSWJuZWprZ0NSYmtUUjJ4QUdVZnBLTEFySkw0RzdD?=
 =?utf-8?B?bE01TFlvYm5lL0VkL0RhdVRYdG0va2hlYmQzRmpncUZYcEhUYUlUdzlubkRH?=
 =?utf-8?B?cFhmZStMYSt6YUNjb3VSM0UvRWl3K0xkblhCR0JEaklWQXc2ZnNuZTBBZ091?=
 =?utf-8?B?U3daYkNpRldaMGx1aFkxaUdxcXpKZWh0a0xicFlCdWFvbHpaa0xIby9HaXNJ?=
 =?utf-8?B?QnA5WlNkQXFJMW05T2NTZE12b25GYUlhT29sVnVlNU1PL0hHMXRCVVFyRjN5?=
 =?utf-8?B?WUdnc1NPZHJsbjFqY3hSR3BzZ1FkWC9GdnVXVW5YL1B6ekdhRG9FNDlWUU9R?=
 =?utf-8?B?eWpyQVVJQkl3TU5PK3JsQUdNWEUrMExma3prbDJkSlMwV3ZETEtHaldxN3F6?=
 =?utf-8?B?cTZZZ2hzUFU3d0ttdUFURmt2V0c4bnNnaGhXUXJ4Q1lTZFgzSnZ4OVlQQ0ts?=
 =?utf-8?Q?Da0V7GPi7jywCC08=3D?=
X-Exchange-RoutingPolicyChecked:
	OzdWytAPtvOCC+B+zuCoucQS5B7AP209/LXfXxQ0plrvv8QLHB0uTVZ6j/yqdsys2mMp84bbUzRfRaE6/uBmLjfbU6jidwedDsk402YODB+RC+TmCmGX6xXvlkZNOwmz3ZxXeKGBA3uxsDPBfM+DR24G1Gl6YZ4gdk6OlOE3PjvOS1u0ODk6UY531r1HjY0Zf9lpyNsptWAto8MU3SXR8+sXuEFHlqHAebn6Q2QgDuBGuJtPSCNSRXKkMVGSD7XVvlfmG+NFGCrYQ/2IcOr0K48tvyFVHvhns3FuUa9v+pTGNx8yqDBZdYcU2arcQdEQhxEvtsLZq4gFKFb+yRPKIg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	VgZWZDj7uUe9dvsC0KzvJJjy3u+sY/4bMWMQ3SjKqdASI6BjkxyPPyg536o2QDFxUcbppq0BZS0roVLz/IS6RgBzvQ/a+YNKwBGo2Y/2llq67rWHOrEZrFkaVFH1c39BP6+yrTcPNXlQ+mbo6HcE6jBXplddDqe2rpwwSQKaRPrJ8iUk3yT6fEVgNk8zX4O/qh3DIlPR87qpCI/ZHA1rdZzP1sLe8HNfwADBaAjjFHFmgEK4h/i/Uv+8dNwXzd8Y+2O9sfbxlVHTRZDHNbg525//fSnd60QsrN0fbLZuMXbaObWjgzm8hF5lxa0VM48hbC3M9Bf2ulM9DfZnP8FOSg71Oe/xm3ou2HsuiXYlEooFEu6G2bem5uRkAahU33k3mGU/+wyU0H16PtoP8Ky731FYyrlGeIr9eKFDSH7K2q14aHdWZSszsiDgvdKKBfUAvEchL/8zxxQyBRcO2RF6tGrD2wbgLcZ0THJPEcolSp2yAUfrZvlPSYu2vFh4ULCVBw4zUSs+ItHC0fo67qM2qZTdL6dVVFT5XMdgOng4HhCO+SJG9B5Jx4TfrhF2zALc5qbz0MWnXFP2gQG49x41DrBlebGTPCmhSs03ni3Msjc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47ebb968-383d-4222-e615-08df670dcdc9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR10MB4990.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 07:15:09.8596
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v+4QivIpjgmbJtomcrXq3wP2t7eO7Y0UEQ6KjZcGR/10OW2l+nW9EJSFj4E2zUHOKv5HMJx36vUorpoJm5FdYM/uQaN8zW4iMFfMlGa/jLE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4372
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 mlxlogscore=923 adultscore=0 phishscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310028
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 0JWrvL54963x7mlnHo1TZ8MWryI-SFTR
X-Authority-Analysis: v=2.4 cv=KJTPn1Fo c=1 sm=1 tr=0 ts=6b360104 cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=o5oIOnhZENCTenyL_yNV:22 a=RpNjiQI2AAAA:8
 a=Mbukai_coZ4liPhMhugA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAyOCBTYWx0ZWRfX7EFMof/4JNZn
 TYVjabfgswVclNfvk+XBPlTtehp7mG5oWpMPDNtvGGFWBB01YY6vEAVhrreyQR+T5zrLrMCSPAo
 /8biPE2NidriGcu+1BMpHzjSCer51JpdQMwL0GtQeQSj5OtTgJ5B
X-Proofpoint-ORIG-GUID: 0JWrvL54963x7mlnHo1TZ8MWryI-SFTR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAyOCBTYWx0ZWRfX+6OJ7kL1Woqw
 dvydwrIjm6Ir+UFjQ3tQoau3oNaa4uzkEJNoRk7AuCpUE5o2WxCqzTLa6WNij6ZVYPSX9K04S12
 O8nvm8ELFUkG1dq96X9q3XD2Y9EzZ6MauXvoh2bxeieMrT87lffVrBw4rWbmH2dhY/3aBVuac6r
 p2bjqfg21MryqcQ7YeIXiG42jkeGwWgngO9d6xMelpBxFpbYuyLw52vOvUaN5/7/+s7mtedW9sa
 xtZDalJW8hDOcwbItvxaWzCB6wxw4spNrKbuMRSBABeGkQ5phOGxAZTDqyBhbzBfuIGyoztWq8a
 kE583Um0vzEeO2rhPMDV0nkwXzpgsDK735UMWXwFi5IZQFgpXHpH3AufcdmY13CsZ6oaAQLtNqt
 BUR9Ij7W/R1IAjVcBsDa/A0jTzq8jrh/OIjw4NdviH8zpaczVLqoy+/5myRVVowGK76NzIk3DMI
 af3sgRC+v109mf9OFQA==
X-Rspam-User:
X-Rspamd-Queue-Id: C407B40007
X-Rspamd-Server: rspam03
X-Stat-Signature: 9c6dn4n3hdhpdhb7fezzcdeyedktbmbk
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798701327-434196
X-HE-Meta: U2FsdGVkX1+vroTne7OGHR38thaeovEZp5yI1KbbuheN9vOO7Sz/DzYKVix6fuxOSoGps3MFbHF+aqc7q2EBnabhj4mnTPYZJPD57ySJ4hvjW13eGMfNcI7ZOGboOwS4orDsSTCtnQ3AtMHQg/Bm2VNaZup+0tWqrb3Venu53HhMuFqKU1YOT6ZbPOBqp322kNK3iflRrtY3R57mxZ4VOMl19WY+VhtiDPDC05T5M/Xq3cgEajvxGdOMqvlSjeHkJfoCIWhk8hbG8/aDzddB19iPHo5klIXbjVac6zxn4edFcZ4R4wBwBUV6zRpDxTY9XLzgCE9/t1vFg4xY68RrQubZhpmBpQowyj42jWYwdOGmnzDvxvVOTPubm4aCbJQFusGGHXHXI+1IARSXfbtaNBF9HA2Jegcmv8SF34I6HzqytqAciGhIHwm1l4z7Xkl9GzmiN1jVeccE4Ddn4EKr0I9rz+AcI+QldJW4KQHqtoBQu8RH24ziAcF9mt5VXhMQoMvwSV8SpoDST0d6TsO3qO3hnk4NxJzYrN95hT9PsnvwkCeZ996TpA5TpkTLCqJTfrT2Xi1oRZexZ71XJXBHSykEOykPEiRcb6Kq96bchRhTofJr6AwRl7hi0BPUkxGHRuzSxnaw8hIs+yoyfbdaAJTXmKU09KBJ595F4DQYP/3lFAWt3e8Po01qUlqClfRc4rqgamr+DSstiQGJJKDbmo3b0aar1Rx3Vmy5SASNS6KZTpyDVPdxh9iYLUvtXVYrmbie/nTHi7BT58eMruQkI5CGsmjgFV1OP4xBTGlucMlNKgJ83bPCtIbi9GZk5v/noYJUmZs+eX0oEafZNTf+bm0eFG+xrdUMCEIsbL1hBBm8O3VU+dXgWWy8vIVQeDERJAjBfOfkvusVAF8GSlXfQwEYBjTUtPGgNxr+WJYUF1/WaBs3pBDPVngj2CjFP5zeMGH1Ca5DKWOLhs2d3NF
 O421dVHj
 Jg4lKcQHonQCRO8JVFHSKjgocfKiVa60PHU1msy4P/T4vCsfD4c2Tp1c/DXjF15CRsNRJoNPOFPgK1YB9y/F5aUUUaUlAvIRfPLLwgv+pg23WneDLK/S5NFKH6WLcK9kCoIchL375qLvGv9HoDGPB6oZpYkIIKlLTefMmYDdFSEZCAm52oVvNop91ByL4rBCsqu+3InDrc7e0PReW2N6OAt79tvwsgKljp/VENdZvQddEjUZK+NCEcPqt9u4azX2Mb9G+InM6sr3IHDkza2FJKlyJfvUY/ZLicsi5BDLJzyTn4yXMm6MuXguAX8gmzkQ05nxDa8SH41vGOBLjvxM8I1nxdAeH6zWChsKFnmd8eKXBTS7KMVL+YbWjgXpPY2R8VyLuWhIWmKRpQCONcC6l0NLjAs4iRsjBCPM3WZXYuMmEC744LDzDuYp/qXTSxWAljlk5nUnJptDmK5HLiU03mApohCOBprRdxUN/Xkwne7cpijcOcdTZBQKyrd9aPUZK9EHYLGoeg53JM/2pF28z6U1MJJngbVu4bBM0xYwLn6KLfOzz995sziPGC9NUGGkFRSVmTsNLgrHwmhb8SR9dEUCHPtu5afDgWDoyHAqB4vggXbtkX3W03yArNZPMZsBooZ0vXeQ7Vhz9pJ5MEWsqRyYItO2xgM1J2+gUuvincoDeCLnT9JqKwmbLxm5uoolD1FvH4yi3ypC23BolGf/cVpbBQG/IV4syRqsgDsl0TdXr5EqJCYTTh+rtXDDJOC4PHHeiy5dC520bUynhDAVUjN75JCYFC6n2BDsreq5O5weFnGpN7BHGFk8i5CI5P43iDkHhWcHQp2gR0J0hDXZgomluEKvVLorqnkhBk/ER9w/2lNjAi2UGlfQ19WVscs/T5JbjyWaJzjGx8nm/hKB9cNnRXwBs0iN4CMwMXcOh0c67/D3t/c9WhQYtkVirbmMa4jlrb+VSHmebhe4+w8I9U86iz2z9
 ix87cR9P
 NelhoMylC3PWyo41zxAsaHmFG7S8neHWykSV/UIsdAWUWjUEyYr1MQiIYaQSAIdcE+q7vuVPN99JQz5mAHAkJ/IH3ytTOoLLKDkTSOp/wgeqe3YW1cUdSEvZODr/QQe6tqLdGZOwxhnprp/ND3XWOMw0altoVKNJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30-12-2026 18:49, Greg Kroah-Hartman wrote:
> On Wed, Dec 30, 2026 at 11:=E2=80=8A38:=E2=80=8A32AM +0000, Partha Satapa=
thy wrote: >
> Oracle Confidential No it's not :) Also, why top-post? confused, greg k-
> h =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =
=E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=
=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=
=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =
=E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D
> =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=
=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=
=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =
=E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=
=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D
> =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=
=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=
=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =E2=80=8D =
=E2=80=8D =E2=80=8D
>=20
>=20
> On Wed, Dec 30, 2026 at 11:38:32AM +0000, Partha Satapathy wrote:
>> Oracle Confidential
>=20
> No it's not :)
>=20
> Also, why top-post?
>=20
> confused,
>=20
> greg k-h
>=20
Hi Greg,

Sorry. The top post and some unintended automatic footer
from my mail client, and I should have replied below David's message. I
will avoid both going forward.

Thanks,
Partha


