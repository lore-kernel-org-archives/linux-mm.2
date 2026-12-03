Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CF17606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=fb+SaAmw;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=KyMcGBUG
Received: by kanga.kvack.org (Postfix)
	id 7B40E6B05D5; Thu,  3 Dec 2026 17:11:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73CF26B05D8; Thu,  3 Dec 2026 17:11:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B7316B05D9; Thu,  3 Dec 2026 17:11:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1BABF6B05D5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:11:21 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F1B931A0172
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:11:19 +0000 (UTC)
X-FDA: 85504068678.02.7ABCCD3
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	by imf06.hostedemail.com (Postfix) with ESMTP id 54EB018000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:11:16 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=fb+SaAmw;
	dkim=pass header.d=oracle.onmicrosoft.com header.s=selector2-oracle-onmicrosoft-com header.b=KyMcGBUG;
	dmarc=pass (policy=reject) header.from=oracle.com;
	spf=pass (imf06.hostedemail.com: domain of michael.christie@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=michael.christie@oracle.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796335876;
	b=0XsG2eTUVy3DfBjan5ZsX6zRx942xjC4+azNT598S64WXj4knTVKWaNLJBRF+hAh6kwOb0
	XQ5ieB7QlGUyC77SLt8im6rttEFoi/cufy4HIpNRYHN1Y0RIFC6SZthba6oOQJPbWA8pmg
	C9Ha3DZp7YI/HydDKITHtY6MxQ6hEqc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335876;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZNKdLKt8jTPX/AYc840pmS2uzfaVMhJAkn3D1EVPnbw=;
	b=F+tY3FBv+q0aB6DWfkxASWsfZxToUawV5oLqLTSH+yZf1XjdP/Fz1adC8tn+Ee7WleWQMC
	KEHdh16+YWMRRcvrP8fREqsu63gj8Dxjyv3fOwXp9ZfNXI3RLJaK/q7aSUhl6IPZO0Gwpb
	KZE353zZiqmDnZem+dgwX8uZQyJbm2w=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=fb+SaAmw;
	dkim=pass header.d=oracle.onmicrosoft.com header.s=selector2-oracle-onmicrosoft-com header.b=KyMcGBUG;
	dmarc=pass (policy=reject) header.from=oracle.com;
	spf=pass (imf06.hostedemail.com: domain of michael.christie@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=michael.christie@oracle.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3LB5hE3786953;
	Thu, 3 Dec 2026 22:11:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=ZNKdLKt8jTPX/AYc840pmS2uzfaVMhJAkn3D1EVPnbw=; b=
	fb+SaAmw4d+fPp95Vverww01KI86BJXaiClcxKKtWkDnLMnc+HIPg2Q5HMrj/vMr
	Rl7+D/klfLkGf/pA16MmZ+pxeULmrnulAcx+Hc5WpnewrwhF/Y0ZyJul3gOEfq7o
	OUx9X/IU92Mp5F2r2JdhLZ6qQyRfhXgHBP56I/g/nFKJxj8NhvKunNnJEkdUFbqb
	B484fk3zXP/nzR8MWasr36FhoJbUXxDa7NKnCbzY23/uj0k2KSaJZuVvyomQr5a8
	iNRUfuTZRvShBkdkB053M5Ln/ArwG5Xao+77ruFTqn+6rRyWGqz9St4jKTSrg4Gs
	6hOPRKLe+VceuIPxXKXmLg==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jbg4102fa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 03 Dec 2026 22:11:14 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3LAi2q1316951;
	Thu, 3 Dec 2026 22:11:13 GMT
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011001.outbound.protection.outlook.com [52.101.57.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jbg3tj2ek-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 03 Dec 2026 22:11:13 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dcwbt4ZWVxkc2f6pDg7/cNPkZGAdFfwHODXxxy8O3adrpicCKXKtRFBKNYgyOPD6oicHQL4wpAaRS26qrXkRG6UqhZU4L+N19jn4AmhLxnz/GPuSIyeN+UVBGbikQx4lpjs3tSNS9uyD0LrqXgXHf8zux6ncRL3QNfwfwuXoTIrb7+Dx0D+c+uzrjtxcdGri5QfcCb6GAVUZYDnslAkO4FUADeBqMeqldOf9HZ1LlQN/8LpPvQSOo6Ax44GLZ4rU8vXJ0Qb16JmkqxII8ee7cKysBG1jLb1iRbbBk2Ky7oFIhkJjmk6RMHTt03rpELEc4tMpUwT2byfPIbFzgnj19g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZNKdLKt8jTPX/AYc840pmS2uzfaVMhJAkn3D1EVPnbw=;
 b=bagMcyDzPUcev6t8OqFasFLQmGKp2FYbsagrduqPVuXvOm1/KNWFCvpTDDOWwuoPaGi5V881cO21C6PQUpV4bYYTmjwmDW9LlJn56qODkKtSDFCvc3EogLXznM4mNW++yFqBVvnDMJlg7Vfn0y/DTTJ5WmLvsMpie5VlgY7tV0ooP5vbLMj42LkCg/RmRqn3CzvZ96Yl3Jm2Ca3Y00K/rfNB4meTpRBYjAyVdk4VA5qyNPonjkI8oNokHvLIC+chibNQkO90scN5s0aS2EkbiH9HwyAMo7busWvSpYKhaz/rz8lXoz4g2lCRC5n7meFLHx7e+IyZM09yQ8+sZd96Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZNKdLKt8jTPX/AYc840pmS2uzfaVMhJAkn3D1EVPnbw=;
 b=KyMcGBUGHoinkUkL/di2VB/dH+rUigsO9LipSeGyoq7A4v1LoVoKMPqZp0q/DjnhWVNtDd3Te+DCojBe7JvujIgG/F7fYoLQjMr1NLz0Cp/G+lf53o8pdxHlX6LzDlc0ofNTjubAdWosal6FrzYlSomku5+xuRudvBkH+/MqPRs=
Received: from PH3PPF8C8C3D129.namprd10.prod.outlook.com
 (2603:10b6:518:1::7b6) by BY5PR10MB4148.namprd10.prod.outlook.com
 (2603:10b6:a03:211::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 22:11:07 +0000
Received: from PH3PPF8C8C3D129.namprd10.prod.outlook.com
 ([fe80::bb58:602a:7b21:e318]) by PH3PPF8C8C3D129.namprd10.prod.outlook.com
 ([fe80::bb58:602a:7b21:e318%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 22:11:06 +0000
Message-ID: <d5046f1c-6a04-45dd-b46d-47e21cefd6d3@oracle.com>
Date: Thu, 3 Dec 2026 16:11:03 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] vhost: account the per-device kernel allocations to
 memcg
To: Tao Cui <cui.tao@linux.dev>, "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?=
 <eperezma@redhat.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Stefano Garzarella <sgarzare@redhat.com>,
        Bobby Eshleman <bobbyeshleman@meta.com>,
        virtualization@lists.linux.dev, kvm@vger.kernel.org,
        linux-mm@kvack.org, cuitao@kylinos.cn
References: <20261203120106.2607381-1-cui.tao@linux.dev>
 <20261203124505.2613641-1-cui.tao@linux.dev>
Content-Language: en-US
From: Mike Christie <michael.christie@oracle.com>
In-Reply-To: <20261203124505.2613641-1-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR20CA0029.namprd20.prod.outlook.com
 (2603:10b6:610:58::39) To PH3PPF8C8C3D129.namprd10.prod.outlook.com
 (2603:10b6:518:1::7b6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PPF8C8C3D129:EE_|BY5PR10MB4148:EE_
X-MS-Office365-Filtering-Correlation-Id: 7915441e-43ea-477d-b147-08df518a539a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	3PS1nq6VEv7lkbbShml7B2Y+HKxj+O8Tv0ClPcgcs9xNmSFjEUo21o5ZhWobP7b7Km9VbJxxt2Ct3pOK/LyQGQLLEgF7FfdHfLhH7aIGn+eSz8zh1VrBJ4gkXn2ihKUTo4tEOBlyLRvaFL3riy0/I5Y74bez3dXR4MQXqx3Q6udu3iEKlmlGkc44aa95GGm6aW47QXvj5/SxI6nKG4MqvfsD4ORQ4ZNzXhQkEo23d1Yh4LFqBEb0dMfAUrDLm6H0ZchwRUtCmfFIjXSDF+FUOMbwwWPCLGlNqo68oCU/dfD0v7qvRsBSs7E0GFUqGO8B8lUiDgUC8iKxcOxaH1seuLyexEE9DMY7bfG5NeQvurCTpR9bknsJsm0JMIDG2DHo0pQD5F/2ug2kgTbPesXjlkp3nyKnKdpkG4l9wl9kCXWfwddSeW/CfaFBIX6w1q5Ah4WV4y6HpyVX+4pCU/bXEpdb95tErmIJs391DmIZKGgcW2GTDpaqtkq2xtZYCqD5rj8g5pSa15MdsEG7P3rkiDpBAcTrhkFnHmJJ98VmbVihCOT4JDqIyRk0rEDplnKnY4rH9IqS/PpptsWlkL8WG/cCsdWt0CZ2jfpdlgYql16MvCXWyexPW9ifM5U92g7CH/3M6N8i5lZgpUC30PWP34DQIHB4s0TQ3m49oLJBmpU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH3PPF8C8C3D129.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K1ltWThPM29jZFZ0aWhXbU1sZWttSXVaMUFERDVsTkNUWXBpeGc1VmM1dG9v?=
 =?utf-8?B?Q3p2NVAxS3d6WTRaTFZDNXlLSW5nTHdRNTd3ekc0dEV6SEIxSC9sTkF6UFMv?=
 =?utf-8?B?ZER3YlJPU3VCWCtiNjJxS0R4NTYzZjBEZEttM3owaHVhQVV5eHRyY3ZOOHN4?=
 =?utf-8?B?Mm1lYVJIZXVXWmRzQWJoQ2lKWDR3eXpHenNuMDV6aVRTSFYrNW0vanBFbGxo?=
 =?utf-8?B?YkZyR296Q3ZwSk04TytOUG1aSGpraDFycWF0QTkwWXBHdW1ET3VVdU9YaDJp?=
 =?utf-8?B?Z2xSK0oyY1EwUEo2K25FZU5JeG5jZituRW5ZcHlORW1JbGtzZHlzS3d0Z1c0?=
 =?utf-8?B?ZjVDYk9BMmYxTjhjMnVVa2tNS2RPWHlDQURnYU02alFRYjNCVWozTUcvSUps?=
 =?utf-8?B?cDFzV2FPQ1FTSnR3ZmMzSVJLTW5xTmZoV3B1Tjdsall5UkRWNDdZNHNCTks0?=
 =?utf-8?B?MGNnMjMvT3NVd3dNVld4eGU4RW8wd0ZGSDZGanRTQjRjU215UTJTenZDY0dR?=
 =?utf-8?B?UFBlYlMyMnE5aXlnenF2RGxrSFA4Q0dRTzVZbjFjL0FMaGVmVkRUV0MzOWdF?=
 =?utf-8?B?eEZGSDRveFhscyt5cm1uT1ZZSTlySnRPc1Ztb0ZrM3Mxa1A0azc4ditvT1FN?=
 =?utf-8?B?RVkyZGFhMFM1NEplZXhLVzdOWGFHRWNEdUFlUHRIRDN6UTBCdWNsZkJvR0JH?=
 =?utf-8?B?azk0SUJSTUVmRUlrdzR6czhkejdIYzhRV2I4R1k5TXk3eC9qdjJzYlVTb2I2?=
 =?utf-8?B?WTI3MXdXem9jbVpGVlpmeTFnTERuMUEwQ21tUmxhL2NkTWh0emc4T0xCR2JH?=
 =?utf-8?B?d1QzUmtCdVpjRHljVXRiWkVBV3NmUGpqQWU1ZkRKSHIybUc5OXI0NXpnb3JI?=
 =?utf-8?B?clVNYkFFK0ltbExIUzV2eXhVMGg3ZXdhUTRLcmFyWlNqVEtZRlQydzFwRmpY?=
 =?utf-8?B?RU0vODBHbSs5MGxFbkZTTHNTNGY3Mk1ZZVlmUVR4dTh3QkhpSy9lbUFrUlFm?=
 =?utf-8?B?UDl2MUx3ZXZ1dXBld1ZhS2crK3p1WjF1RGVTVFZuOGhUT0ZhbHFOSEozSDY1?=
 =?utf-8?B?UzE5YTdOVHpUUFdDTmRVdlU3cUVQSXJWVVFyVVdyQktkMEhXRTRtVEZpSWdN?=
 =?utf-8?B?b3dJSExIZ01Mek15dDhYQTV1S3d1SkRJNkdFbzZoN2ZuNXFwSGFha0dTa0Nv?=
 =?utf-8?B?V0hERmIwTHVDNjNzdjN4MGpsdjhXdjVNaHErWGluTTdDaERwczhOclZNVGpu?=
 =?utf-8?B?SnZHTTlSaGp2NHpMMzBub2Fjd0kxS3I5OUZaeTBMUVVtYjlqcktzcU8vQlBN?=
 =?utf-8?B?K2Rabk4wWDFJaDljUEs0elBJbnpWTkpBRGdxMmVncjU0UGdnVDdQdUs2RFk4?=
 =?utf-8?B?ODZSMzFOUEF3cTY2cEdyM0k3cGNEVXYrS01QMC81YmcwOEJZTldUODBXTVBL?=
 =?utf-8?B?VTRHazZsSGxlVTVvL2pidGxFUGRydTJXMkViR0R1TnlUWVFmMFJXejRodmUy?=
 =?utf-8?B?dDlvOGNOcERVUG02SUR4ekVSVGxXSWJ2cGFKZGhGTXBpeDVmcElFUlFzaTZ0?=
 =?utf-8?B?WmRFRzNLck9qVjdnM1FYNnhCT21saXZKK2xOY0syTWhZSG45eHYwR2l6bDJm?=
 =?utf-8?B?d0ZKSExBQm9NT2VWUEY2SUhKU20wRU9zTEM1MU9xUDQ2TEtTUUM1dEx4RWo2?=
 =?utf-8?B?bk81bUp0eFAzUzdxMy91NHJBSW5LZ1JRZjh6M3Y3MFhLM2JmMzNVZWNHOVBT?=
 =?utf-8?B?aUhTNTNwM21BM2k4TUFycjBVbE14ZVlEQThva2svNTNqUytjengxMDMvQTg5?=
 =?utf-8?B?MC9LUUJRZ1ZJMEdDTXpsSFVQdVM1TmtybGovQ1R0Ym9wVnd3UE5KTVZuMHR3?=
 =?utf-8?B?NDFKSndZaVJwNi9MS2kxd3hoOC9sVXhrSmtKMmlUbWUzVW5CazRSQmhVUUdY?=
 =?utf-8?B?UFVGUW1mN1BYNnhPaUVGZXNIWFNjNE93eHkwVEYvODJMdlRHbTArZXVhOXFh?=
 =?utf-8?B?L2FTMVhPNW9nU2FpTDh5UTJ4QzJGZmk2bkNYZnUrTGs2bDlCcytlSkJrS0tZ?=
 =?utf-8?B?VXpsUVhYdVRzeXpYdXQ0L1J3c0hTSjhpSTdSU3JLWnAySWV5VEpUNGxYN2c3?=
 =?utf-8?B?b3REdlR4WDdiZ2MyZmd5WkdFMTBaNHJadEtOSGhvS082MGcvVGtNd0xydkZE?=
 =?utf-8?B?allzbG5jS2lmTVIrRGFNYnRhSnFqUDZ1MW5ySjNvSGtzKzZzVXpFMWdiWk5n?=
 =?utf-8?B?b0xGRjEwUDE2Nko1OEE4OG10OERkcitDNzNVakNUVVR2U3lyRFhpK3BjYno1?=
 =?utf-8?B?QWttZlNFSXRpcDZvOTBRZ2ZyYnhsOEQ5MW5QWHYyMW5kTWpOMEhrbVdhUVFi?=
 =?utf-8?Q?Duf1if6xSUVdGR60=3D?=
X-Exchange-RoutingPolicyChecked:
	V7P4BSxOAlvGvRxXl3ook6H8SF+mnR523F3l7xQcnzpDQ4HKDi2k74JJjVeYQnIbkld8cXQdfvozkbtV7egd8m07cRQ8KKpyABbXqeCqpfu/rzDMkTbfnrvZKu0kGGphxOvMdnqpDqTFXKCkAgLrJAXx10yM8AXYTZWNkwdHVi3b2Q5FFhRGWwIWwWHxMqja93GLZaf/KrZTNUjHf+LxjDB111/bIECjbnww7SpH9hHtQG2eMrNxYknDzeJDryDulINpXPEx6JfuXiMViqniwOOJV1zwIa7nOHdtSEMZjyxC2AjAoL3+cc60bKzgXx+2RCaX3Za4Q3SFJt+3R9Lg+Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	OK0t4VdB9dedbQQFaRwQUirNE1fjf+rkgHQHVzKSgf6HvjzdMaGyz/cF361dyIgmU28+cQTrNLFKjFVKsMwdo5vZYtt0vABUvB5bJkQB3+BXFppFBNN/WQS0a0M7jhiguft3+pWn4/Ak0WOnL9VLNZ5P2svNB21knPOsBzxacxM/+lCcWhRJHgShbjuSiMKvj+uOjA9t2x4PGimOhp8McedmUUzHDBJWhQUY2d9uKyh0mQ6odSA4eCN9j4vN74xuckKb1gb2cNQnSiCOUmYGR1l1mHMsIb92S5fAB7SwcxhBRo49SYYuRtDD4XWnQ74kBs3rrc8p1lVhN+s6ukiZbmb/pX5Gr9GW84RfHFqYsbeFZoffOeo++t74q4GVQsqy8Izvb73dEMwFZ02jbvdReF5GsR+MoPFyajHhZe8JBxpgVHESWN4V76a30ez2s383ef4TuH+8HnmNTUfWkoEkojo6bSg8jJ3J0H4ZC0L/RuBbE1uafRNQClPBt9mTMEgCiWKqPWf8m0Kk0SR61PGSexy+/908riIYulOBbLJgcStQU83VqCNqlfWwy7U2/I0n0HPdFdDtR3Bnbu8y+MVqmFlXEkXF3hVOGKlcuWgLpWg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7915441e-43ea-477d-b147-08df518a539a
X-MS-Exchange-CrossTenant-AuthSource: PH3PPF8C8C3D129.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 22:11:06.1545
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tahjYmrWWl6GoZ5qMUyZQAyHXonT9J6vmtw3FEnO2rGg03aYHnaH2G3qahseejd+CzAJFgPLY0Dmmx2C/TnAWJGttaH4mUourDxnzxTNUAs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR10MB4148
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0 bulkscore=0 mlxlogscore=999 spamscore=0 adultscore=0
 lowpriorityscore=0 phishscore=0 mlxscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030088
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4OCBTYWx0ZWRfX+HXiHped2D84
 6b5+DCO+mWICYhF9ip1+Ji5YLy6GvGyaCzKQLubnrQ5pdMu24oL+klxAiMNRrbT+M1n/mwBFNeN
 vsVqq5teGcK6Wfz7VaUBOPqykE9gpdXWnJD5/kg7G3O7ARF7BdVV
X-Proofpoint-GUID: 76YFzEbXiaYa7nFyNr8ydv1RH0oXsSTP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4OCBTYWx0ZWRfXxnE4zeGVuMAP
 LzhVTxHZT4SsHgU/5Hhjcvtt47v9plT572RjtiEUdg8v+LBsiRzJV8WYSYPboyjXrTt6OHFfvf4
 tqa4nwvdNb2Rd4IOgirr1gm6a6TmQVHkbQZDh4bgVILxZWW2mYdCdEJtUjRSSefIZGtCLfKYSKJ
 H2pVGhBCDYc3GZFzvJffJOhq+EYrkZfZZvYRxj+ELis+2TlrNSzTOENBo6AnVZVP/KLUposMbIh
 kvSj2RkLRx8iyuId4wZjWA1sx94bPIt5oYK9RX8mvRf7VAVxcLYaMtf18zLrjV8QzJU1XWe3VYc
 oKkwEgfzQubU9J9GOaNWzihRJfJd53oSDqtYSKSGuX5xYMwml0yuCYBQxGLgEpOvgbEd8I9rBsX
 K9amuT+xqE5E8fujELj92yi4X2s46VCITf6uG8KK9yVUNuYDKDmIlpBeq3FkY6IE46QkdrhqpXR
 wzaiuZODGsGGFsX8sBdRWU3cPU6ylfsw5vnDg6JA=
X-Proofpoint-ORIG-GUID: 76YFzEbXiaYa7nFyNr8ydv1RH0oXsSTP
X-Authority-Analysis: v=2.4 cv=If4Symqa c=1 sm=1 tr=0 ts=6b11e902 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22 a=j0dh-BCHfdbGg-KuzYAA:9
 a=QEXdDO2ut3YA:10 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf
 awl=host:12100
X-Stat-Signature: ip4misw8xi6cbhsh1qc5ix4ty9rymg5z
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 54EB018000E
X-HE-Tag: 1796335876-499412
X-HE-Meta: U2FsdGVkX183b1INcA6Ix1AsTBKf4fW+dHTXJNWQSPgI3rn5FxHOip7NAQZWDx/rLYlyUaGbhSj5+EksYoeJC5dwqX9BjyDhz7a0cU54VZQwiEINxdQdNhDqTkYP7HBF+HyhVrRr8mqu/6GrhVOS2ckJ7TTv2TXrY6Urpj6oZTahiTXRAItewc9YjmWcDDt1aM0bJy50H5dPlT0fUvg8BOn+tRSnpOPW9KXAH+mAU4XFhakT64id/SnsT3E5QjD6yG4Uw8yj2duPQwdT1RynyGh0YhAaW88273JGt8vzs3F3DxD4Ywan0zaXsovHT20BxG2f8x+fxKVc7G48WmaC+qF5l3K6PigzUwwJnxFo/+07hQ/xPwDXt8qoWZk4HPi5ofMp28tgIsrfvJmxfyHuLBy0A82r5tG5l1vTGgGJ+bkGyPricJs64rIOCYhg8IchXnF5nXLIh0cOWYQaLiwROXKn30ssypLKR06a3cDSyojyDusxrm5LX7lNhgAJq/u1YN3Cy6OgrGbhW+NgqGvYJPKFlMhferO6pd19IEjB0m48L/WS2qqbQdKSt3n924UInUdgrhpsVdDauySm+zmsSSiPjqAdUPOPvCOZmmkFAMdeQteL/QzYpbh2+m9XpbcPPHknCW1ndhuQdx0THrSgBJvC3lhwgh5D9sFB7Sv42P/OKUS0XRn3VDHCEZ1nt/yMga3fArLuxfhScQPYF7lTZXxoK5Dy/Dq0UB/qfniBpDDiMlHdb49/DNG+VcaVEGCrId7DXAw1mjXY0T8Wd8BujS7aNDqhjXLrtOLDTCjPug/ueRyLjiJYD9x7qHzg4gNL9ULsenozGSvr0rQCfc0alJY1mAwqu/JkKVhjrSYYqJOlXA0p0beeAsASpdPwq6MmPzirdhd6h6X/HvFQBAAvm2fP5y3jNdQASpCxwkL4FUoUCFTeY1+lEGUxy6OqAtgjTIYlR2J6eT/pAPHHCwT
 Q9ACfsCQ
 OcF3pIGKNMZNLAdaP19sNMTA+mWnb30ImYTYg8erAeGV665pIolBU8y64GgAvqCMC3JATV9Urpv8cUcxruhyQRdoTyUF7Bm/2eS0lzF1279H7kAZBBlyJAo0VpN98DWbrpx69x2BZLVpEtc4rwhoD1sFCYR5l8pRqfcQhPQh6yFcvInfjLhlnxJ0BRQ7iRY6uiArup8akQ/iKE9OFSiXdSqLFGpZCyWFQDlgcKQ939qNAYfhdsB2ZQOgEOTGVLNaL2R/vFYxOLOQ/bT1LwWYQOwhFkQVPjWqoWwc8CV2a6rxVrpagKpLSghTXYBkYV8zYFRm9LR5mQlHMMArcvlcv9HwKIw39MCumIY4iB0r+gUOkg8FjTPe2sctW+bHbZFLQub85DdUWOWEr61oqVgLXco0fo342K1RPcC3HSdCnhLIlF4YlTL8QAvxiZi0UYAt45vwu17z60Hq5CVdkfdeQ7wkoZGJ9zNOJAnWA3JLyVrnP9NS30xgOPhuxcGn/Cqw01GSS2KEm99nRmShK/uqvc7qdDUJ406JKEtw+VXjAYdXYFC/ue05VWNvm5T8LvFFLvY8dXaJ2OR1zclsjT9c5N40pzFp2PeEDz92UVnyfIgcCB52u/sRlNHFTHdWhCC4/VmhW8MF9b/ha/xW6kLPCwciqSWEDvzY49zOEd79yHSNEwyPycQ6UHg/8kjYcwkIuYDJ+Li015gP1Gyd1ZwlxIcTPJ0bPxB9JuCbSuPYJ7q4HXyzqpT3mg3tOBWhsDOVwFprfJjQ1fOI+RQGHwWsBrSQlRJYZTCpYf0MjOY8MSS1aqGrU8XXKL9t16c1WtU9A+9vMpuY2uNyAdNwivBPx1GBz602ILFetjlbKP9FVsODR0WnXk5E42hHKyhVC0O3GRzVR9rTyca93bEs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 6:45 AM, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> Everything except the worker struct is allocated with plain GFP:
> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table
> at VHOST_SET_MEM_TABLE whose size follows the user supplied region
> count, the pending message nodes, the vhost_net/vhost_vsock device
> structs with their fallback to vmalloc, the vhost-scsi device struct
> and its vq arrays at open, the per-vq tag bitmap and command pools
> sized by max_cmds and inline_sg_cnt, the target array at
> VHOST_SCSI_SET_ENDPOINT, the vhost-vdpa device struct and vq array,
> the per-asid allocations, the mapping file, and the GET_CONFIG buffer
> sized by config.len.  The worker has been accounted since the
> vhost_task conversion.
> 
> A container that can open /dev/vhost-net, /dev/vhost-vsock,
> /dev/vhost-scsi or /dev/vhost-vdpa, which device plugins hand out
> with passthrough, holds roughly 150KB of resident kernel memory per
> device after SET_OWNER, and a vhost-scsi device holds a few hundred
> KB more once its per-vq command pools are built.  Charge the rest the
> same way the worker already is.  Per-command allocations in the
> request path, the per-entry IOTLB map nodes, and vhost_iotlb_alloc(),
> which drivers/vdpa also calls, stay uncharged.
> 
Why aren't some of the IO path allocations changed? For example for
vhost-scsi vhost_scsi_copy_iov_to_sgl()'s alloc_page? If that uses
GFP_KERNEL_ACCOUNT will it be charged to the cgroup the vhost task
thread is in?


