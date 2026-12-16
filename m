Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51B93606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 23:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=lyHeR/cf;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=xP1zpdG6
Received: by kanga.kvack.org (Postfix)
	id DB81F6B00EF; Wed, 16 Dec 2026 18:57:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D695A6B05B1; Wed, 16 Dec 2026 18:57:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0A4D6B05B2; Wed, 16 Dec 2026 18:57:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 860126B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:57:17 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E7D4D1A0161
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:57:16 +0000 (UTC)
X-FDA: 85551510072.27.DF200C5
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	by imf12.hostedemail.com (Postfix) with ESMTP id 286314000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:57:12 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b="lyHeR/cf";
	dkim=pass header.d=oracle.onmicrosoft.com header.s=selector2-oracle-onmicrosoft-com header.b=xP1zpdG6;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf12.hostedemail.com: domain of michael.christie@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=michael.christie@oracle.com;
	dmarc=pass (policy=reject) header.from=oracle.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797465433;
	b=HJ2BckoDVqr8+MlqG3aDLoyCeFO1hHWMtmYAUCIyduvdBrPVYyebmDbRZtgDMQMZ0uE+Mw
	d0vSdeM2Cx9kfovHPBWpEtO92Bd1t09WUTXTOy9rjXrW1/0iSx6R2ktGigyJOZBYAYh2V8
	AeEqTS4DcZ98VYelHh20FxLELVjGjUA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797465433;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7E4h194Rff5Njbe0IeXpAYWl4nMrkS1R4OvclY9894E=;
	b=6AfTn+ITaLODkNMB35S47tjQUGqwef6DUx35qjIgXk/0QTpqIAvng9tle8T/c6xCWgy+2n
	FkKxFte55LkY7uuVTG3sEiuVvkbrhAW7QR66DQzY8RpUtKx4C/Cwxj3xqUau3HeiE0yHed
	dSj4qROtwyNsKOAc8eIaXco7Nz3Tb2w=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b="lyHeR/cf";
	dkim=pass header.d=oracle.onmicrosoft.com header.s=selector2-oracle-onmicrosoft-com header.b=xP1zpdG6;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf12.hostedemail.com: domain of michael.christie@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=michael.christie@oracle.com;
	dmarc=pass (policy=reject) header.from=oracle.com
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNK4SZ2236454;
	Wed, 16 Dec 2026 23:57:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=7E4h194Rff5Njbe0IeXpAYWl4nMrkS1R4OvclY9894E=; b=
	lyHeR/cflCriYi1PpgKbhdlVo7pXuGXv+uAfDT12sCCFCscwp+H0/aHDha5gxF27
	z7+6InSDW3Wb/Bd3bhB33ZKvju+ArH756yZWGkPBKlUYGgGU/BV45LZGgK1dBdgm
	4rBYizz3jvbOCteAt+mA1+bhuPGrMlYbw91j+4Ki+Orm016b5lBPxtM6C0rMGmyx
	UUY97q3Se9e+GiwEqjTs4yMpo04aBqQQJN7WvNzKpvBYyE0AC/9g8OukBIqGM1z9
	ll6rScofFzZHRFBm68XnKgb6F/Ca6YIqz9HWavjXxHUbGROW2GMr76TRiOQtWU3d
	v5q4bdC0H3D4MPQRc/3B4A==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhbq936-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 23:57:10 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNsg4J2127393;
	Wed, 16 Dec 2026 23:57:09 GMT
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012004.outbound.protection.outlook.com [52.101.48.4])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jm2fmkrwr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 23:57:09 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VTc0EFodmvLfKJFCm9FRb98ErW+vIMEkGU+a4PwkVWTc3CRoohIuY86DXY8vv0ZEjRzsZLEpslilrDlrdqgod52Lv/+oIzyEMjsDBfK9623T2/Dv5pcFyW1o2kid+jrUj0yh3n8dw42WcKxyMaXtsX7iTwdOhMH0saGsoaryVmex30yuy7/PL0196ss+HtCyPzjCEv3UB1rLQoS8m+GkErqaWKbkRwYgZN+roN4zImJZIIbj0FU+7gQ4KgrdxkykLo3BdNhXDuJult6OcY7x/F0qAYT+GT1xg0QIJGDzvyP7kq6HH5sZp2HEoHEQVvwtiayuq9YV9lygFQ8lRr4MfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7E4h194Rff5Njbe0IeXpAYWl4nMrkS1R4OvclY9894E=;
 b=kou30RGEg+Sz2EJFbM8ZIxIhbguc2CTdjFW8og4t0DLttrxZhg9Hwn4Ygnv6i/HgN/VcAOmje2jJAYfZChPNTfN2tSeeCgv+bkvFJwoE5kI7mB+ygNNs4JiLHsTeMoJw0Xrw+Df7v6znuG5mCAR8GPySQd/pVJKN+uiO+XiBNESEdc6CnPqcva8irtjEqL3cepmEgZkQkdZtywuXlg0SX5DAz1BnkqANKPiGZKz2FSv5Hl2CXg2a9775S2k+atkXbsCKG9sFakFHhHdanSyRZXieRJQMR0JM269S8ltPesXpPn2rhE6VfyE7AalWQ3wzZg7QNvmNJNB+yaHCu3iitw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7E4h194Rff5Njbe0IeXpAYWl4nMrkS1R4OvclY9894E=;
 b=xP1zpdG6BrvgGbcsCwUHSUCIIcVI6LscVfkGYTeOMx9/qWCrTOXa1R+n039rh7TO0LyptevccgXs19J+G5VM4aujGgBor2kze35njIo/zcVW9UDWeX6r7e5sElMTOBYs9FulLrPkeHXUAqk3VZ+CkwyJbCw3XloDjiTT5pyODMM=
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c37) by LY0PR10MB202953.namprd10.prod.outlook.com
 (2603:10b6:404:22e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 23:57:07 +0000
Received: from DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645]) by DM3PPF905D77450.namprd10.prod.outlook.com
 ([fe80::11f0:5557:25a3:6645%7]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 23:57:07 +0000
Message-ID: <be762f60-09b6-40be-8718-fa83e7d8e6c9@oracle.com>
Date: Wed, 16 Dec 2026 17:57:05 -0600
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
 <d5046f1c-6a04-45dd-b46d-47e21cefd6d3@oracle.com>
 <ad84020b-eb2c-4707-ad3f-264e1fe1d27c@linux.dev>
Content-Language: en-US
From: Mike Christie <michael.christie@oracle.com>
In-Reply-To: <ad84020b-eb2c-4707-ad3f-264e1fe1d27c@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DS7PR06CA0020.namprd06.prod.outlook.com
 (2603:10b6:8:2a::21) To DM3PPF905D77450.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c37)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PPF905D77450:EE_|LY0PR10MB202953:EE_
X-MS-Office365-Filtering-Correlation-Id: f359827b-acf9-468e-d1b4-08df5bd04a54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|4143699003|56012099006|261009223027099003|6133799003|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	t3k9v1vjCtBDB/sV5Vvba7fGXX0B/cISwHkPyEQCCGYYYOIy0Ieis66fzxPDg0LHB/NmC9XyIFLodv7j73BFJRPG/tD8vbci4zKhU1YM6w8uWIlEawu1WphmJYN1rd7S2Lv+9dk9GqyflkTAIQ7pXfCQ6JwhYOGwcRL0R386PaFHBh7/PG3gDSM/x/bhBOupWYRyAwWRhqejrSOnkD4yezsguV+h9vkFNXTM7TCJGFHIxhcDYFe9OsxrIaqQvXTJ5kcN129zeTM9Yq2W3BhjagvWwi/n8hOeXqvtGJ86afPb8harqMQ5qkJMFAbB27Eo1bpHhbBn/muk+RSzhDuQM5E1SIaQzLpEuEd0APBbqkNQ5yjssxiIvWWKPCX0W7wyq1lga/5iThRSM1hn5gw4Tdt9crdpGT3JjTS89k0SBw6hiWIjhe3XPGEN/xzphozWwCzeZC0FwCdqOixl+e0DFtpw0D3oezfKd57pZ9ytbimfT7ACK7Dc47gMllcJZpe6/IDjQLCwiNS6dkz9Ti4OEu0o8AvMu1mCstybdbhfM9wHl8QtTrAtx9bY7YKy2apdiNTiBlK0kvhpDZVO0cvLjdP8CLIVWlXMtO61AEiFfIL+V+XQA2eZ5tILf82gOHulC7ym8Xv+cKesFoBPv2YNMeydJs/qBa0zhSipAvZapeQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF905D77450.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(4143699003)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MExodUQ5c0ZGRWRMTVZsNHJqTjh1YkxjZ28xMW1NdURJVU10Qjc1Y3p1Q1ZQ?=
 =?utf-8?B?clE0OGUvWTFTTmcyUDI5cmFxUnJRRmFIVDQ0VkgyN2pDR0s5SVFxZVh3cDYr?=
 =?utf-8?B?MmEyM2pFbUNxeUIzVkJ2blF3cVRaUUhFVnNWY1M4V0JTN3U3ZWdqYm4xTHBG?=
 =?utf-8?B?WVQwd1pkK1ZjSG1sUDY5Q0l6QWhHTFZUcjkxK0FSUlhUem4wRjJJVFk3Tmlh?=
 =?utf-8?B?NVNoUHFHZ2ZWcm9lVFNjSk5Vc0N5cDFYeEVJWGFYLzBEblB4RituT1FvN3Rm?=
 =?utf-8?B?TG9lcDJVVmFncDNhN0dtOUh5NnYyMFNMSjgya3d0YVFQL1NoQW5ka1IzNjZR?=
 =?utf-8?B?QXUrelduZzcrWkFvRE00S2V3ZUZmUHVaVTIvOFVMZ1hYY3p4T0lORldsUDBw?=
 =?utf-8?B?QVEwS0FRZ3lvSHd1ZW9nZkZvelQ3ZVBJU3grZmJ4VE1YOHNzM05NTENIclJa?=
 =?utf-8?B?TkRGaVZPRkZQNUh0d0FSa2psYjNXNzFvNnREQW9sTHByNE9wdmVWTDNreDZS?=
 =?utf-8?B?bDBwUTBtRUZuWXhJV3FkODRhaDBXNFZMNXBkSlJDV25CeG5xTEhBZ08yQTUx?=
 =?utf-8?B?M1pFV1JrRm1BSXZNbCs1YjZuOGRRRVpFcjdNZGNYSUZ0YURFQXY1dDB3QjZW?=
 =?utf-8?B?T0F1RkZ0ZGxOYUJUSzhLVVhxdWN6ZDB6b2c0Z3VjdFVqZjY5ZUpZVUVlOGhu?=
 =?utf-8?B?cXJ0Q2ZjdzdVZitaZWcyNGJXcEJSYmNWNWZEN2c0QzVwUUJESnRBMitZWVFp?=
 =?utf-8?B?YkE1UGtBYXRNdTEyNGRlTjBpd3hJNnRiM0g2TlpHdnV0NHJGUjRkRVJTcFVT?=
 =?utf-8?B?NUJvUnIxSFR1dzJ2QzRIbDJZNVgwYkdid2JKbGczcHhlSTVydFVuMWZpN0Vj?=
 =?utf-8?B?TUFZc2tlMUpveEZHR3lwNFBObEpwU29CblJUUi9QaEFFYk10VHA3am5FMHhG?=
 =?utf-8?B?eXhmOWRQRWI1OE0wQllGeDRSSHp1aEJDSytMb0hhMGx0UVFRVWJacjZOUDI2?=
 =?utf-8?B?ZWwzS0F2NUZJNnNOU2J3K2JJS0g3ODF2M2ZVNTNQM2ZRY3Fobk5lbEpCQlZo?=
 =?utf-8?B?U1RuS3NSZFRGTFhMK3QvZjNEYmdwMXZXUHFMUEVyeGJBWDNXTWNCZU1yZndR?=
 =?utf-8?B?a05yREN3dDlIaVJ0TFNaTmlwTm12Q0UxN1ZMYWdLaFlSUUdVcDVFb2tmL2Vp?=
 =?utf-8?B?WEw3OVZEamNOUEwzT2g0cXFlMnNjMGYwOEZDR2RNc3hsd1I2OFJXaWorQ3RK?=
 =?utf-8?B?b1NTbTlRTm5EcmpaYW5MdnVONjBQUGxDWExjUFhLWG1Na01FaG9Hdmkwcnha?=
 =?utf-8?B?V0NvRVBUeDBPVXVlaTNHSndiaU5hd2pTbEF1MjFYOVlYMDFrNTJQRkJLclRy?=
 =?utf-8?B?SlQwWXpGY0o0MXJOZW9WUlBtT2xpTkRGWmk0TmRDVXF1TzNyeWRXTmhNSk9B?=
 =?utf-8?B?Q3prV293SHFTVU5GVFR6RFpQbHRzTGZDZmFSYkxvRExGdGY5QWp3alg1enJp?=
 =?utf-8?B?ekx1QkUyRjErL09qYmMwRjNmV0kyTGVGb0ZScmlTckhpT0VRa2QydzVNcWsz?=
 =?utf-8?B?SjBxZEtWS0hLNUlCQTYwa1BoVzQrSTdVSEd4bnB6Rkg3ZXZKNHdjcjlHK3ZK?=
 =?utf-8?B?cmluODZvMUZlMENVRThUbkRVT2JJMmUzTEZZNTQ2MzFTNFpFTUVBK1dSY0p6?=
 =?utf-8?B?WGpOK0crcjdFa1JuTVM5TDVYbkJQOExkemY3VzY0ZlZZUjFzOGVWQ3RubCtB?=
 =?utf-8?B?Z3Azam43TUptdmxhRCs4dlhZakVaSUpqMHlOeitKOE8yclhNdlUyMzhWVGdO?=
 =?utf-8?B?VUhmSWg0cUFzTU9aVURZYnpCR3BpS3pLeEhUMUNKOExvWVBKbE5LbWo5Mm5v?=
 =?utf-8?B?VUpMWWFvbkEvMU50QnZFMmoxNXhCNCt6YzBQTUZvbVBycDFSa3dzcTdiaU1u?=
 =?utf-8?B?b2J2aGo1VHF3ZkIwdjdVK0tTdGFVU0tRWmdjcFhja1AyVUZhWElxUmwxN29Y?=
 =?utf-8?B?aXlKTUNQY2ZtcDRZN2V0aDY1U1IvNitYMEJRUHc2REVUUHE4MXFubkphbk1y?=
 =?utf-8?B?a0kyWTVFV2xSRmsyaHNWNllLUG1CWnBtZzNXYXRHSmlDNlVyTUFEc1phK1FC?=
 =?utf-8?B?UkF0bHhFODVCdEh3SU5qTmlpMUljeFduQ0txQnVvK3dYRlJBTXJrSVY1TkU2?=
 =?utf-8?B?Rkt2SVE0b0hBb2UzVGxCeXlrSDdnTHJ3STluNUZmcGVicGZmdkp1VW1GWkEv?=
 =?utf-8?B?M1F4VVd5bTk2bUJHUDQxSWJFcmgvankyckRBU09wRndndEFvOHRyeGd6bkUx?=
 =?utf-8?B?alZycEpweGM5U085aVNTQ0ZOVElVZkRBWlAxNG9uYkRFRUY2Y21XZ3RROGVz?=
 =?utf-8?Q?+97Rs6G13UU60s/4=3D?=
X-Exchange-RoutingPolicyChecked:
	f00zcH/K4vXx67112vmDtDAzW+H8pUrRERKvvpyHGPLLx/UtafHI2pLSWg0hF/7xrTnIIjY36Mgv9JdcKLIbQ2yq5pJlXGPZHTx5/peUJvFOmBfVMKh0vUOuDAFQ3t4vCUiECRI6zAzyYQDU/phZ3KgrhQxftcEVqNl94YiKBuDTrB+BWAawB6k63Rf8LjS8LARsq0t+cFWN5jRcGGx3rRTahD1W9Ke8j1dn0zUD4aSZZ32ZuzAlqcEuy02+QbmoXaHbS1hiNCrPvfSyGj/CXUpzSOw4jPuAepupti8wB8yQGN6dthHyjuM63joBWISc90Ri49GTX7Gxa7O4B5Ucpg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	oBhqT8gqXHhyi8uOQe/U23WhGQbeFDPGNDzLUs+KiWA7G0isqheEAF6Sz+gGWou0Ua87W83WdLCgXQvTsHifkWZ6kQecnOA9+6pkhS96gVPAH6sj64S+22FAuWi1SyKOKAvz+sCGPzFbcFLf6HM3U0Zqhzl3t07d2nEFjiPI/sONkd5v80WOxIlo9Qn4TPPi3ehLFNjVSaZwllc6p8AaxMNoVSCuT3K3f0Y+8h731KBVQLBDMrgG3zi1vfuBMN5leWFw8wjFbxaZWV9mNP6ocvyanhCjaRF1XBOd5QV8ZSqjSLJZQCKG/VpPsP3Ynt8HpYbe7xMjTJuTBz8CiM0BdEtKTYeiX2DpvvxUws1B0HEvvN2M7Zi8h1UDo8dYzMFeYHNRXPHvOgsvyYu8PzRdswonKmILDFOiPvZPyF4dwIwECwcM9dW4fpG1hDIUEuLyOBF2Q23uMc4Hf73GKRT9133aWzJbcrsmQTrcI/GmuPzC1tVKBS7B0PhsIp1CYZOXdBx5rV8753Nz9F7za/IH7FZjWLtI3g7VxAQpftv0y0KTHNK8uRLXqvvzZFFNyUUIHerH36YNupXMdIYUFwvrKhZt6RS4BN14n4QPaBsoBoI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f359827b-acf9-468e-d1b4-08df5bd04a54
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF905D77450.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:57:07.0505
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y6L39sWSy8fk7xvuugf+pjZYYItSEeFnMuE1/gvZRuaBr02BrPTRAsAzfiP715C+LQgYziZkD/ciHYyBz0sIV/Ts6xg0A5ktmFMnRGbw94U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR10MB202953
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 malwarescore=0 mlxlogscore=999
 suspectscore=0 adultscore=0 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612160095
X-Proofpoint-ORIG-GUID: idsG3ypD0IhTDnQ9P2fTTlTtPL66fChH
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b232556 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=7Gl3-_t3PgB9XO-mQDs3:22 a=yPCof4ZbAAAA:8
 a=7ZFnxk9iAxfMiVXNwB4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12091
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5NSBTYWx0ZWRfX6XBp78JP1o6m
 7Dydj786ePUiQa5/+NZNJI6dOL3AK5VNvQUQHDRDvNUKvufKxDS3VLgiP6qWX+qfXEIh9eGsRNk
 2vfwGlMGthGbZbGO55/hl7ySJoqgD2dcc70izYYbu7K1oPxoKIwi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5NSBTYWx0ZWRfX7kZIZMw88gq7
 KhGxzr4+BRScHbOKPewsiZ5KKidPnrEHsBab3Ppj+k4Wx0zie+69Q5d3ibgVcWw0zhQl43j6+CM
 0BgHsHbJ1itlR+WJTfA8QNMrEjlPqgh3661dfYJqnbpho098g/B3JHzz3xjMHKrLodqMWXUhe66
 rjv+gqSksdAmWDBhybWi2poU9RFL98lsxiU2ToBPcmw93YBrgGYWMUOVbPrylETfk9GDrJWjMgh
 XCKeMpd+ThtDK7NMmE9MFBvurE0XoPMc1EEgv0OZuMt3jI0PKsNr4eFGEEFrFCXNcY2g4CAHfqu
 CFRXnl3umfZ10ghuRdU2+2cA2WT4iy1YXL3uWu3aYcy27wncDWThnH5JUQg8mVSDTGw2J4nwDGj
 2T4ThJgBtvc5WOrzRvye4xcQQ45qkkXKDk7hVytPXm9LHI8ZAsGH/09U/9+q3n43iV8ywgGzS81
 rw6LOeRUO/yWtoJ0deNmYFiqdb6x/glyrjNN+8HM=
X-Proofpoint-GUID: idsG3ypD0IhTDnQ9P2fTTlTtPL66fChH
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 286314000F
X-Rspam-User:
X-Stat-Signature: z3zccj6cu7bjux375unipjdxzdubb5xc
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797465432-47936
X-HE-Meta: U2FsdGVkX19RoaZWqxNNAqAzZWs6jlk4WyXPlBRG0k3pOXfEFMaYbJoQF8kuvILI2LRkcgdYdPHkiaPE+aGbmUII1hjRqWNmrhi5SxGhw6zExFyYhzAXRIJvZOZJavvDB38T7Be1h4bNsBAa0+9/qOWQQ8ccviYj3EhQXRh0RFRWhQoQzTop/itiwaxdATbW+KnrUKiXbt0pxeEzKIkAmUXqfrS0I3qzlQDjj3jigTrrcLgPqhOTdZmFU2vKsNCk7qzHEuBzzX3U02mMdHaqoyuW5OFnedv5Krl4sj3dcga9RcmgHxt9kDRrwcFfGWCG6e6auGqMcIQxoLJapPKRZ6dbgtZG7v8voQt5xFtg6oo2YwNfLDigZVerANEziUo8Td1F0t7i75fMOvb7dcGGMTWQOGxoguGWN+98KpWRD2AY6noeY7WP3R8irsKTnB/rYgSV8pgfzJEdshGN795n+bRmZWYhMFPMZ97dk9CfV0iG6WmITaUfaLlwPWTUypCdl6quS2KJXcby3WqImjrSH+jrkG1NqB3Z5s8M/hXmer+cpB7PzBEsbSgpomU2+uNeMvTu/OwVjRN/Wfp4EGHuULlHN7qjOZqltX98kjTS8BsBGfEFyHs/qwpFqiFEgDUVN9YPLi4J5HFzgUY14JXpsMFVDLb0S5/Ry9iwo72Ld2Y89C4+agn6vaURwEZ73a80rElwjc4lcKqlR5mkCmxmS/l9rnwuLy8CjxH4bWHeliKUdzlL5FlrNfxkQU7VwdTYZ1pXd30G5BivR7421QWrSnktLEAr64IJHtCqivSyXYwjQVK2QIzbH1hQ7vOukEv1PxRB/BbUjlHCvF9y+3/UQ/Q4MGHYKNogCSKLlqCDTHP7O2mnYGiTn64H+kulLKwJx86XwBp33se+Ebei0vStojoeRykuvYKzy4nnAON75uqDDgHb2N0AH1whwDb1bf6TqxZ+DVe9AnmweW80Iwe
 0JHMMhYK
 Vqp0PKOlR9KnDAJex3UJFnEvhMYEv4mmigr05Q2QPxWl0OXF7b5kLvbZiagBiQzCQknQSxokFzXvRVP89//4AOSxAAXHuJFjzc9hHtoRSP8XgWf5j91I1YzNuUWaUmxIVVTlMNnsRJtk75ZP8tByg6HSj201LBTLS2kuZKa2iwy5xY+K+XOST9eMCz3yzDMAvBTFevI+9fkNQXwm0MYpWgxcWeln4FNClnU59l45SAbMhWxdAgI6j01sqi4N8BTg+JOsFs3cJAfL4F495UwmlXqUfENFYQvsBunxR5qevVT3j6SkhaO3jLNctkyka6U/AcRum6nOTlVvYfNd8skjaltydf+zNEOAN3wZmv+YamAuWG+GulLvMC7MjKyZ5P1HB/mfECrboSg3IVBZn8VSciAns8rTCYKVuON37B8a4lHDCa7hojvlpSIA35SlQw2RcNqJU1/EfXANjhLX7wBv/pD3BY4yrV3RB6DTEJdl7d1jBrLTvJW2phyfHGlCvda22aHz7eG0sg/Ii8QoZ0h8DhDavk0qZKrJBXyYBEo/yTYKAPBhPQxORK+yCh4HIcDLOFa7+TzVZg5yazEmBnKnfM3k64LTNXoO4k9Pe8FC5ro6h3hfrVFd5Qt5RSdYUQdcA095CbefCN94gEFRkNf0JMtf+evZj0tG9OkXdZsm4u0Gr3TadIZ8xtZotwwprl4iqMyb20iugD7WPtkQgxxjPTn6sJNQGY2HOd823CYKCqnzrkr9UwXOO/blvNejMOUXpYuOXErIM/bZo8jHQBDpRxrLEpHi7IOZVl22Yn+F9QIGL6St/SUBQy+X6PpSlTQEM7Y4X91ZgDaMzls8MZx/nPq2G/GD10oLAphibfZgL5PIerWb2kQFHHJ9/2oranLlrqTqilVq2MdZHWNhcrWf+/N3JfHixpSqNNn+06An8RdUC0Paxeh8fVw+edQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 7:09 AM, Tao Cui wrote:
> Hello, Mike,
> 
> 在 2026/12/4 06:11, Mike Christie 写道:
>> On 12/3/26 6:45 AM, Tao Cui wrote:
>>> From: Tao Cui <cuitao@kylinos.cn>
>>>
>>> Everything except the worker struct is allocated with plain GFP:
>>> the per-vq iovec and log arrays at VHOST_SET_OWNER, the memory table
>>> at VHOST_SET_MEM_TABLE whose size follows the user supplied region
>>> count, the pending message nodes, the vhost_net/vhost_vsock device
>>> structs with their fallback to vmalloc, the vhost-scsi device struct
>>> and its vq arrays at open, the per-vq tag bitmap and command pools
>>> sized by max_cmds and inline_sg_cnt, the target array at
>>> VHOST_SCSI_SET_ENDPOINT, the vhost-vdpa device struct and vq array,
>>> the per-asid allocations, the mapping file, and the GET_CONFIG buffer
>>> sized by config.len.  The worker has been accounted since the
>>> vhost_task conversion.
>>>
>>> A container that can open /dev/vhost-net, /dev/vhost-vsock,
>>> /dev/vhost-scsi or /dev/vhost-vdpa, which device plugins hand out
>>> with passthrough, holds roughly 150KB of resident kernel memory per
>>> device after SET_OWNER, and a vhost-scsi device holds a few hundred
>>> KB more once its per-vq command pools are built.  Charge the rest the
>>> same way the worker already is.  Per-command allocations in the
>>> request path, the per-entry IOTLB map nodes, and vhost_iotlb_alloc(),
>>> which drivers/vdpa also calls, stay uncharged.
>>>
>> Why aren't some of the IO path allocations changed? For example for
>> vhost-scsi vhost_scsi_copy_iov_to_sgl()'s alloc_page? If that uses
>> GFP_KERNEL_ACCOUNT will it be charged to the cgroup the vhost task
>> thread is in?
> 
> Yes, I think the vhost task is created by the device owner at SET_OWNER and inherits their cgroup, so an ACCOUNT charge from the worker would land in the opener's memcg.
> 
> The I/O path allocations I left out on purpose: the copy_iov_to_sgl() bounce pages are transient (freed when the command completes) and they only hold a kernel copy of data that is already accounted on the user side, so charging them would roughly double-count a command's footprint while it is in flight. This patch was really about the buffers that stay behind per device.
> 
> Please correct me if I got the reasoning wrong. And if you'd rather see the payload side accounted too, a small follow-up is easy enough.

I fine with the vhost-scsi parts as is. I can add a patch to cover our
IO paths. It will require changes to some other code so don't worry about
it.

Reviewed-by: Mike Christie <michael.christie@oracle.com>

