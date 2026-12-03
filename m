Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A77BC606A68B
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=pOCh3CDR;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=hgU/IHyV
Received: by kanga.kvack.org (Postfix)
	id C0F6E6B05B5; Thu,  3 Dec 2026 14:29:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE6176B05B7; Thu,  3 Dec 2026 14:29:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAE0F6B05B8; Thu,  3 Dec 2026 14:29:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 81FA66B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:29:58 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DB8B012011D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:29:57 +0000 (UTC)
X-FDA: 85503662034.20.E17F91B
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	by imf18.hostedemail.com (Postfix) with ESMTP id D5A901C0011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:29:53 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=ti.com header.s=proofpoint-05-2026 header.b=pOCh3CDR;
	dkim=pass header.d=ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b="hgU/IHyV";
	dmarc=pass (policy=quarantine) header.from=ti.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf18.hostedemail.com: domain of b-padhi@ti.com designates 148.163.154.28 as permitted sender) smtp.mailfrom=b-padhi@ti.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796326194;
	b=dfWPOsc3hoaSlPFAgaFSwifAgJKE+XoQSaawqX9nN+myQ3yujbbGFehTWb8jncmfwwhRPj
	lh3DsPBeroz/etRHIcdq8t1C6dKOKutV0TjBfD6thEpMySlgp/pwo1mdUe+6L5F9Nbe+P+
	3A0kN0sAzy8PzYDcmzzQIzjH+43b0qg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796326194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=nuBqQchW5P+n8PmfH8qI2fJFrp+pYYqoVcrD2YpWyLo=;
	b=0Oy3fgc6INC95gEpPjj1aZe/IjojoG/j1sItssJYm233rH9MUxWTkhjBG5RB5Lk0FGXCRC
	3opOsJ9alYFsd5AltFOKmKZLMjdiuh7sqvAP3Vj4JsTHIO/gIBJXJhFmnUx0HgAUr3w84x
	vEExbBk/snltPk52m3I9nCxyByQcxTI=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=ti.com header.s=proofpoint-05-2026 header.b=pOCh3CDR;
	dkim=pass header.d=ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b="hgU/IHyV";
	dmarc=pass (policy=quarantine) header.from=ti.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf18.hostedemail.com: domain of b-padhi@ti.com designates 148.163.154.28 as permitted sender) smtp.mailfrom=b-padhi@ti.com
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3JK7DW2140320;
	Thu, 3 Dec 2026 13:29:40 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=nuBqQchW5P+n8
	PmfH8qI2fJFrp+pYYqoVcrD2YpWyLo=; b=pOCh3CDRT6OwoNm1tFDfTwoKq/eTg
	mbHlFE1hJ++jYNQZbEexqtYnOQ1BnxZL8z2xIr7DdqjXpAqpFSi8uqzNNXU+jAwb
	lk4go1xL35W1R5eIQiHmunsJsCZXwNTWt8VstyefuFnc0KVTPlrzIGSBvhMZnTWJ
	O5fcVV2sRWmzw58uoCXW02snilI4rF7CAtHqd4rU7ge2s2G7h5irIAPx/8shUrnY
	kaoWmJf0y5T0gmy7IK2+7mOP/HZ3y10lIxg2wnQOTn6dyubMVeYBo8SgWsGDetDi
	ytz5hIUNvn2zdh9vTrtFJH81vebr5H9ASEC5ztuoU7+MPBKZVlujg5WVw==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010025.outbound.protection.outlook.com [52.101.46.25])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jbby9h1eh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 13:29:40 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QaN6jIZBeX/9kVv94u2BlSto+/k2/K6ism4dBCN1HKdHycOja7B/qrOEg1JWvk3XUkPRHBiLSsFRp9MoEn5RUwFIEHWcza2vIE48rNemyWOE3rTZE940vTlU2PNvwWfsirj4rpdYcXjdqre8PPG2nyboB/ZlN1xEBlF2F9XHaVAV8/tbq1DYJGk7Y858gWxTNH/Z5V/OrYJVIZyTFGsGfETqKs8i30LPTXp8EJ1vj0TNW5N6WKZ7zvVluNPTblpvUQuAorJozt5Pze2tdSQ0mHKhy4zdytVC7T3kawjXsSOemAPSHfVkogsRYVm/Aacjoe2ieafSHIAOkQEaav7pZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nuBqQchW5P+n8PmfH8qI2fJFrp+pYYqoVcrD2YpWyLo=;
 b=hVlnLujLqTR63S16CS+6OJ4bWTo1ConqVp08+gCotrMwlHWBYIzL8OCi2qQSO5MPuyN+3RSsSXFTUUqW3E9K7bdYy+pOXHFvkKjp1gE5zXzzMDeo/TXOiTOK+jV5H9tWMwLBPsSQX5nWAbXdmqeudZcJZhQ3x6/V0rV3m4+9DTBjt4bC/FT9DL0jqnjdNKmm1jRxBUqoUh12HuUQEJEJ76fWrVk5MGmBFyYuNe6dzdT5iWHjfm8iUyk+L4hbZ88YzpYfDSr6XdXDQAMfbOA1jetROKEAutKp59jyJM5XO+9q+Z9+IT4A9YWDTaJ2k19R+FqDFPVJjpjClee49kQTwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nuBqQchW5P+n8PmfH8qI2fJFrp+pYYqoVcrD2YpWyLo=;
 b=hgU/IHyVOwhtejj+aBP98evlDGEiAbHMBBiVoJpXi6/AID/m8/zL4x5FX1g7H68xQ5Cqn9qjIX7tlktiGQygqDtDbnV3UN1B7xbl9aQnrvnkzC45T4dyw+JZpZ7zWIHcSZFRK25v9aIEI81PeuXvhU97vwr0Yna5gs6NVYaQOW0=
Received: from DS7PR05CA0083.namprd05.prod.outlook.com (2603:10b6:8:57::29) by
 IA3PR10MB562419.namprd10.prod.outlook.com (2603:10b6:208:70b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 19:29:37 +0000
Received: from DS4PEPF000001C3.namprd21.prod.outlook.com
 (2603:10b6:8:57:cafe::1d) by DS7PR05CA0083.outlook.office365.com
 (2603:10b6:8:57::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Thu, 3
 Dec 2026 19:29:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 DS4PEPF000001C3.mail.protection.outlook.com (10.167.23.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Thu, 3 Dec 2026 19:29:35 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 13:28:36 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 13:28:36 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 13:28:36 -0600
Received: from [10.249.144.74] ([10.249.144.74])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3JSVmP3224258;
	Thu, 3 Dec 2026 13:28:32 -0600
Message-ID: <b6c27681-f4c5-491a-82c0-7475e256f881@ti.com>
Date: Fri, 4 Dec 2026 00:58:30 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: "Padhi, Beleswar" <b-padhi@ti.com>
To: <m.szyprowski@samsung.com>
CC: <linux-mm@kvack.org>,
        "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        <rppt@kernel.org>, Rob Herring
	<robh@kernel.org>,
        <saravanak@kernel.org>, <oreoluwa.babatunde@oss.qualcomm.com>,
        <chenwandun1@gmail.com>, <akpm@linux-foundation.org>,
        <regressions@lists.linux.dev>, Nishanth Menon
	<nm@ti.com>,
        <b-padhi@ti.com>
Subject: [REGRESSION] of: reserved_mem: allocate and map the reserved_mem
 array early
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C3:EE_|IA3PR10MB562419:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e484035-99fc-4d5c-0076-08df5173c3b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|7416014|5023799004|261009223027099003|3023799007|18002099003|261026140227099003|56012099006|261021123027099003|10067099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	keZnieiIp2PKJ4Q0/wu3CRHfTD2+Q6sjM7J2GocDJwuB3at/1+c5pDCQVDzOzqZ8Ty3NyarX9/we6sUkUjyulDfrEYD672vFZUITmbd0gi6QDr10V4R4YplTXWwHNnhnagmtmy7sX2sgWZhh4glkjCu2+PBMK5L9P/OUpaL0xGJADtemWu/L81NlLNYBEt2cdRShkuGMJsUDRVcXW6q4N+uFh3OVG4g2QoxiTlhwDgNa2/Vj3+pqh+uBeeDX2xzsZKRsquSWcV5Mj/7uSL1nJvbd9RKMAbO+R2sygDNuB2m3p/RxZDbxZ2i7zvZufporuf58ZutsGfgIBvnu8OgVO0YiyWN5X+eYss92ayaQg63R35k3xgqHcRieLtS3GLTOUIkkUUZg9nfYk8d1utyye7/o6tGAcIV0bJVBuZ2SMbo5iEhoArFQ0GzD9IarAU3NYQVqPjzZh2S5Z6gwN9n31oVjEHReL2LKTveKMXOhQJS80FGbzLW9s6hct371Pwgbg2MMbTozAuo7Zk12thOl9MSNUpHQb6c+rON2+/KcusSllPOxgUVloi8INMDClNu2NKjXBO3Rzcx41ynfNGjjQmkIJko8A/iT5IOMxPE2UGrt/OzgFruj+fspu0Zv4JwLdqd+FdTvst1KkH9qwKlGOtJyzmSKylvevGGhNtM0iXpWiF7f/5qSbvlukk/rkTb4EFCqbXxtInYpgS4KXVmkPg==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(7416014)(5023799004)(261009223027099003)(3023799007)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W9MHf9jSBvt72LiIu/ispkBMzKaSHXhSL+jlh0QaZCerwWfyc8w8HXA21D2fuDz1yOHPyyUymxsB51k3UlitoMzSFiceOlHyf0+KSyzvhXJZOIAiLxB4vxpqCYcTFVspoHkv89Tey7Y8ZG2MwrIbSP2kz7dckl9HxY5tPqg6mNhjhCGI3JBTtAV1YDOdoh1HS40cs81ER2qJ8JlrUeZtX/W4/yMUIgY9o+j8tzPyKK3/IikmXVq3+GTVgFcMfZVsEdLoRHvUiZq73Bod52faPSEUeUArRiKjbeeyzY7l43mntYXL6pc0b0w7MDClY/8gx1rR62a8TM2+2mmSqS5gg7HSeT4XKQKtfWZnJkzbc4YvKXDXTVLQhJUnbMW+4hK3xqY98x/bLZn8vKskKjCAvUSYI+NAJoAOGXnDfDG4uVhc95WrStwkY/PgeLSlFAaI
X-Exchange-RoutingPolicyChecked:
	E3+rTKeUgSNIJrgbNDeaW4JhOLV89qZmhQOKpXve4G1cQy3zS7yqGv0F6jndpNhAdTVZ9Sus/8dCxHXhtthvu8KVw+9n/usNobLHnjHDa5gTwmC3CXABa+WHW8XdfW2jf8mIp1bwqJiq3biD0CM8+wnX3N/roWUvwX/LTG2wo0VUFkpf0Mw6B/Ie9xTTd+nhzEbcXV01yiqjK6WrfSTGKmpQtVZnMr9Iay2BG7F/AFVSZup70OvT2h7NXxyhs7LmCb5bOTo2RuaPI9u7a6A/U4F+t1CwuxzPrDqcrT1X/XVED5JUiY7J/tuq/1pr4RVEWWs45nkXaTv+95JbGvV9kg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 19:29:35.5393
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e484035-99fc-4d5c-0076-08df5173c3b4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C3.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB562419
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3NyBTYWx0ZWRfX/7dH2bJAfJqD
 DFbH2OFdr+nK4pvc+riGTKmyFlgOFVPt6W/MCve/I17Z/4n4NfgrBTvjJxH0mRv1+FjcN188O7e
 OS2K9oGurOiIbrgDZmbexIlbifSW7Hs=
X-Proofpoint-GUID: 0IPQgbcQDYVQIkoTImXE_kgenk9C9KoT
X-Authority-Analysis: v=2.4 cv=OoTaWC/t c=1 sm=1 tr=0 ts=6b11c324 cx=c_pps
 a=1s4lD5itHyb3CJ4oxNoLhg==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=fYtaCpb4xXGEEVd-Zk4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3NyBTYWx0ZWRfX2107ru+5wAy5
 J3IzjZ7VDMTiLpIJaSipBN4Mu1e8AXry0s8g93DF1oszbLZLPMb4gfS6Tq9gwfu3h0z8GjiEm27
 s6RHosffuyg79ixn2ADtRGdzYNR/sQ4AWgJEPr3GMJywzcvJYfTDrV3OJXj8XHm1K0cO8eMT73V
 ZYsadNo+Kxe5tuE+RXS62E/vrExy7FSzJ/WnV3mSg2xgJV1d4XpYai4NrH3NUE8HpCNGWwArssk
 ByIHVQtEgZ4YrBEnxggWp1jur4renIZ/vGKhMg3+kCDKYY3yW0JH7roSrkE3xPQles7ExUL02xi
 t8/kdczwkeTSC1rEntWllDZvRdeVkccC4Kp7rxS3NoLOFOXk2IW9Bts2GUCJdKKNOspv2c129Ce
 eaniuNMchGIcJjhRewPNye507v/W+igle7TeLuRcpgGXj2TLO8DMdPAJdiiohs5m8lzk22o4ldF
 gNYIu0PjirgTqbKSMWg==
X-Proofpoint-ORIG-GUID: 0IPQgbcQDYVQIkoTImXE_kgenk9C9KoT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 bulkscore=0 clxscore=1011 spamscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030077
X-Stat-Signature: onoantoi94ac6cjcddymjb4z1k55iwmq
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D5A901C0011
X-HE-Tag: 1796326193-123738
X-HE-Meta: U2FsdGVkX1+pkJHboY49oRRTWnVfZd4jgQbhjtjNqiOkSphwYKgYzI6+lAqJjDr0bgSPDYfwvN9fWFYtPTKcB4Nla+zRxXAcOpZ0D9ixrHtHyCKdxH8qA31eoHVsKhG+Fa+/07NUxjY+8FgFG/avaymXhuEDMGPZnB4dfKJ8Tc0qMdjOk6E6T6I6c0HW9bnHIGzVoHvzpvEFxMXozBcrlO+KkZSLqNYg4QrXzAF9YuS/1e+FlUOR+U0FeIYNssX5/C7/KU+2A0hND5MBne1VoBX952Ie8enL6+OeC2UmwccNv6YcCmI7kd8qcUFkASfJ2tggx3MFgLEVpr+qBbz79TWxEiCfzT8Pb2TY/U4dJuxt+mCrm+zpqYRA5DFqR+O+1R91yX8qc1as0tC+LzGRCH2GvTVC9s2lzG4wfxJHLa7HLNH5jqpzEu/RL7dl+yktIWmb4J20t5rbAr3K94iz2WORwg9f694ZszdQioi7D21wEWvG781UtFfEGoFSzo83pEGu7nx4Rswq7QCKVafn7i3DraF5dKnM1lNEfGFw9p8SmzgqbhipkVcEoW8RzUZNrPhyjUBmKOkvbSHfGhRZhj711tq0/O5yLrX/n2gXLKwZ7dJmx/OaePpuiurJbL0zHXvyARqReTtIcbHJYxYYzdO/RspfZIER5cHWI8OXPUC+YWBlGoxE1IGZkVH2j9cJxxowdEcqb1rZg31ibOwzao1xqDeO12lNDpOZQZM833MI9auqtrH6XECPmk0HhF+Cd0ZClmN2Kg7Fs/sHcXgqTOLDOcb7y8v9g99CdUok97DkBAYZie4+ECbalti+5siFTLbROImZvHv79LsK1QNXQ2zLjYTBvP4ftF484vvkCxwLm9DAvdCLRSynKq40X6QNyXoI6DB43YqQvXUwM8MWiLdD4Fo+SvJEIvi3K+7+Vfm8k4PDMZOvUs9/nUkwj8VMu3hghV0HJz1CoFsGBkw
 Rr5x/opc
 izV0hzPVFjABVEHL7uFy7hMtGe6KUQ+5Rmp4nnsS5rzX4whT9iLgaxo9LM3Y6vMiI9ORBdaredC+ru37Gxj4P7TpEXxfQQzf/fSQOcbjawN+OyDOuHJGANu2H7QKBjv58xfUAAVIb+9VwRt3NFGB3J1FfwndIdfScw0tRpp//zhjJhStYYttS9inD/Ic87yYFKvMS0BA1sMT0K9014mBYaoSOwHJWTrfD88x6Qxcd3RcPYXCwCoGJK+LmdBNY5wgV2kTbHDWYmy5LoE4BIoqZz57CteZRpU6Kaizh29LV9DhyJOatOWMZyHSf30wkl3x97BL82pqjhJKrBnpvaEgSEmB7z6c5daSMUgNlI9zRQ+bSffd9Aj0TPUGsmqE5f8xtMzHlwEg3GNAXWQAX94++RLSHyMPU39tWZXhwI09dAsy4f0J+196IgSBWbElktRIh/C7ADOJrIV2Ye09Mvi+ooqRbAjCEeiTfOwtvWcvlvnIgprSIhIf6samEyOhn+FD9rFnbHO9t03N2mZIU8d2hQnEHJeyK9D6eU9Ju6T+7Tzi5Uai5xoQCCGtgMSa+474F6dUbKlgqXKxT6OP7ogePRoFBS0c6lk17a0TeaI1crcxOzgrPmRByM5GHZHDsWlVtWymQmC9e+9EvZI4NvM82yyWy9E2Ko4iw8ZaPAug70NlQepB+6NSnPO/8uLjjOxhumdmQC7TxxO3Z5SNyt1GwZdDTVbBpBOJXtauetAXZDCpDqw083SsmkoJxeBGZ91uKqjPiktHl9iTTf+AisybP2U66ETMmndMuFKfmYs94frIw2hnf/pFPU5OWShHnru8tU5f2B5tThbh8qqY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

After commit aa05faf815836 ("of: reserved_mem: allocate and map
the reserved_mem array early"), the boot has been broken on TI K2G EVM
boards on keystone_defconfig.

1. On next-20261103 the board prints nothing after "Starting kernel ..."
Same can be verified by fetching data from KernelCI dashboard.

2. With earlycon enabled (the only change on top of next-20261103), the
log ends here:

```
[    0.000000] Booting Linux on physical CPU 0x0
[    0.000000] Linux version 7.4.0-rc1-next-20261103-00001-g1fac120bc25f 
(arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build 
arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build 
arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 23:21:13 IST 2026
[    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), 
cr=30c5387d
[    0.000000] CPU: div instructions available: patching division code
[    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction 
cache
[    0.000000] OF: fdt: Machine model: Texas Instruments K2G General 
Purpose EVM
[    0.000000] earlycon: ns16550a0 MMIO32:0x0000000002530c00 (options 
'115200n8')
[    0.000000] printk: legacy bootconsole [ns16550a0] enabled
[    0.000000] Memory policy: Data cache writealloc
[    0.000000] Switching physical address space to 0x800000000
   <hang>
```

3. Reverting only commit aa05faf81583 on next-20261103 makes the board
boot fine to userspace again:

```
[    0.000000] Booting Linux on physical CPU 0x0
[    0.000000] Linux version 7.4.0-rc1-next-20261103-00001-gddae9990d91d 
(arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build 
arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build 
arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 12:04:37 IST 2026
[    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), 
cr=30c5387d
[    0.000000] CPU: div instructions available: patching division code
[    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction 
cache
[    0.000000] OF: fdt: Machine model: Texas Instruments K2G General 
Purpose EVM
[    0.000000] Memory policy: Data cache writealloc
[    0.000000] Switching physical address space to 0x800000000
[    0.000000] cma: Reserved 16 MiB at 0x0000000801800000
[    0.000000] Reserved memory: created CMA memory pool at 
0x000000081f800000, size 8 MiB
[    0.000000] OF: reserved mem: initialized node 
dsp-common-memory@81f800000, compatible id shared-dma-pool
[    0.000000] OF: reserved mem: 0x000000081f800000..0x000000081fffffff 
(8192 KiB) map reusable dsp-common-memory@81f800000
[    0.000000] Zone ranges:
[    0.000000]   DMA      em 0x0000000800000000-0x000000082fffffff]
[    0.000000]   Normal   empty
[    0.000000]   HighMem  em 0x0000000830000000-0x000000087fffffff]
[    0.000000] Movable zone start for each node
[    0.000000] Early memory node ranges
[    0.000000]   node   0: em 0x0000000800000000-0x000000087fffffff]
[    0.000000] Initmem setup node 0 em 
0x0000000800000000-0x000000087fffffff]
[    0.000000] percpu: Embedded 16 pages/cpu s34252 r8192 d23092 u65536

<...>
```

4.The same holds on the latest tag next-20261202: reverting aa05faf81583
together with the two follow ups that depend on it: e4c9df05d81a ("of:
reserved_mem: Drop node_fixup, CMA can handle it internally again") and
c025fbcb8c91 ("of: reserved_mem: mark the early_memremap() array helpers
__init") also boots fine to userspace:

```
[    0.000000] Booting Linux on physical CPU 0x0
[    0.000000] Linux version 7.4.0-rc5-next-20261202-00003-g15aab7f330d7 
(arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 12.3.Rel1 (Build 
arm-12.35)) 12.3.1 20230626, GNU ld (Arm GNU Toolchain 12.3.Rel1 (Build 
arm-12.35)) 2.40.0.20230627) #1 SMP PREEMPT Thu Dec  3 20:47:32 IST 2026
[    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), 
cr=30c5387d
[    0.000000] CPU: div instructions available: patching division code
[    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction 
cache
[    0.000000] OF: fdt: Machine model: Texas Instruments K2G General 
Purpose EVM
[    0.000000] Memory policy: Data cache writealloc
[    0.000000] Switching physical address space to 0x800000000
[    0.000000] cma: Reserved 16 MiB at 0x0000000801800000
[    0.000000] Reserved memory: created CMA memory pool at 
0x000000081f800000, size 8 MiB
[    0.000000] OF: reserved mem: initialized node 
dsp-common-memory@81f800000, compatible id shared-dma-pool
[    0.000000] OF: reserved mem: 0x000000081f800000..0x000000081fffffff 
(8192 KiB) map reusable dsp-common-memory@81f800000
[    0.000000] Zone ranges:
[    0.000000]   DMA      em 0x0000000800000000-0x000000082fffffff]
[    0.000000]   Normal   empty
[    0.000000]   HighMem  em 0x0000000830000000-0x000000087fffffff]
[    0.000000] Movable zone start for each node
[    0.000000] Early memory node ranges
[    0.000000]   node   0: em 0x0000000800000000-0x000000087fffffff]
[    0.000000] Initmem setup node 0 em 
0x0000000800000000-0x000000087fffffff]
[    0.000000] percpu: Embedded 16 pages/cpu s34636 r8192 d22708 u65536
<...>

```

Board: TI K2G EVM (has Cortex-A15)
Defconfig: keystone_defconfig
Toolchain: Arm GNU Toolchain 12.3.Rel1

Do you possibly have any ideas as to what is breaking in the code? Happy
to run any experiments or provide more info if you need any.

#regzbot introduced: aa05faf815836

Thanks,
Beleswar


