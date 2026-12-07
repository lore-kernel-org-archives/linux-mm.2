Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2651606A336
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MAMGm3VU;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MAMGm3VU
Received: by kanga.kvack.org (Postfix)
	id 0A6F76B05D4; Mon,  7 Dec 2026 09:44:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 057F96B05D5; Mon,  7 Dec 2026 09:44:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E89096B05D6; Mon,  7 Dec 2026 09:44:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C09996B05D4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:44:33 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5F7591609B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:44:33 +0000 (UTC)
X-FDA: 85517458026.28.5F5FC0D
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010059.outbound.protection.outlook.com [52.101.84.59])
	by imf24.hostedemail.com (Postfix) with ESMTP id 15A83180010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:44:28 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=selector1 header.b=MAMGm3VU;
	dkim=pass header.d=arm.com header.s=selector1 header.b=MAMGm3VU;
	arc=pass ("microsoft.com:s=arcselector10001:i=2");
	spf=pass (imf24.hostedemail.com: domain of Usama.Anjum@arm.com designates 52.101.84.59 as permitted sender) smtp.mailfrom=Usama.Anjum@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=3; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796654669;
	b=4xi4/+t6SDX7oIDn7q5olmwonjY4DeE6FyokSNw+hC//oqCYa9+2ITN8zqcWLZoHyFnO5b
	bmRg12ZxMdvCVwT7nkinHrXd5GRJq4A7I9IVVCH3h1iC9qxzaNohw2BZ6scWxRs0TQ/22c
	eszNB2kOqWvXbQM0r9lVvw3Yur63CR8=
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654669;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1DUlr2qN0T0EqCD0VDEYn3JANUXCJvDHqd4ul4/mcwU=;
	b=WPFCHYWZcKv8Eie5zUuaX7KZ2Zn6JObvkEDKCKTXGlGK1ixj9dVBLMZQyTvYEwQw10nCmO
	G9kbMyxYCbCoeQX3xF8cwqVNwC9bKf7XXcOXx6dBvUtuvWmVKxobm21hMQ/eFAUTvO0HyD
	7xJXl+Hn4g2czR2JNtp4JaM3wZP2Znc=
ARC-Authentication-Results: i=3;
	imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=selector1 header.b=MAMGm3VU;
	dkim=pass header.d=arm.com header.s=selector1 header.b=MAMGm3VU;
	arc=pass ("microsoft.com:s=arcselector10001:i=2");
	spf=pass (imf24.hostedemail.com: domain of Usama.Anjum@arm.com designates 52.101.84.59 as permitted sender) smtp.mailfrom=Usama.Anjum@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=uH7hqkcfwcgV1J8YkMKQs/S1X0cSI/jIkcXmEwlYuzteguLTbq1Cjh4GjLjKn455SI3e1knNQuIZuMbhqSsnYmOOMzmI1Vx+NmssmlwNiB1wo9m4eTD5HterhhNvIwEldUznBEvNXHU0/QTF4r1MfqldvWlhC89su5y1cCTefP2lCva+CPebDPO4LhvzUTYpnfQX6R4X/C9jdcTotwYm4byCRoRVlNTwGKYojfBXSrFwI5eHjXXD4Z2oD74tPXNlun27yd3FPdC+u2b/BFI7yvcag3zeJ6r+aSZ33hfrd9WKI0UQQ6sOzhoVCVMOf7tDKSAQVdYbRTd5Pyy5eVD4Kg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1DUlr2qN0T0EqCD0VDEYn3JANUXCJvDHqd4ul4/mcwU=;
 b=JGsdKEMpkRLC2avyVKW3623O+7mhMC1GKpEePAExbB3rR5w/SUI5GyJ2KFEBjdakSPUrmMtLMTZf3rfLxEMgGOUdXe4f3iL3ICB/wJ7CT1y43/gg0LQwlwS1xd2EtNVWUchtQIFfydyzhcb7YdUylCNie/I0ZTJ8F0cDCx/WDXDlmOQoLsJojMuH67wda8KizyTe0rHY5TWcc9xTLPktmWRX8u46lljsxknsGezq2uR6gY8bNVyaXNF1hghkRYYKCaIBnp+9VOOmjFB7VacfyUYeErYnnLHzno6BryNVfaqiB7OeCb4AzUt3mTHoDrg+FPM23AeC3dUvSO8Tz9fT/A==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=linux-foundation.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1DUlr2qN0T0EqCD0VDEYn3JANUXCJvDHqd4ul4/mcwU=;
 b=MAMGm3VU503ySwKrOe9i/LK7uoPVMWgPGAeUSQxgkuij7imo9NpPytCUtf+mDWyieN/fiJkRGhRPjKdnMT9TZ2GLDRRUXgo9aXz8NadvDxOLP2YIuLvzwvyeIIokMmNTVEIOAdRyh6R+UTKC0RyxDE0ULj1SeMfuHPPvhKpEC5g=
Received: from MI1PEPF000015BF.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::64a)
 by MI9PR08MB881213.eurprd08.prod.outlook.com (2603:10a6:290:bd::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:44:21 +0000
Received: from MI3PEPF0000848A.eurprd02.prod.outlook.com (2603:10a6:298:1::49)
 by MI1PEPF000015BF.outlook.office365.com (2603:10a6:298:1::64a) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.688.15 via Frontend Transport; Mon, 7 Dec 2026 14:44:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000848A.mail.protection.outlook.com (10.167.240.137) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 14:44:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KhFDn982sUynFXNWpwxai7u7uAyaH2vnpylP7jNUAswulqukePw2EpLZTzTjSzsYCQyZUFjxez/Ps2ROhK8T9CmeVJDjUH/de7b/SY7/fQ/KY1hTafAWSh9TtVRrrEo6FpxWlwDC/nLBU43FLvnXBcVsyvv3U9HhFfGaqhZZTo2o3RBEDhQnp9J3VWcuaNtmfwnvmNAgVAhy9aNCl7Szlj2GVIoHZ4+ZTNGaf3EUSd1T4RlA9D6tSCdk57cyUQ6JHkb6uXeUrrAbUQsSDpkLzNW9BDPzFtw4RIvVgLV9lYLArZbOzoWlsE0K5Xa/d6vi79hoNb484wxyepqnxXooGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1DUlr2qN0T0EqCD0VDEYn3JANUXCJvDHqd4ul4/mcwU=;
 b=sjbqQb7oJqKPNSVnVLwpx/A3t+j4eO0UjDq1C+8MxKMUZVwzg6v20N5aiG/MtjCsb8oJVVCRkqy0DzF/wqAqrT0cdLDM+TMu77qDluazIyk/DfcpxkuPGjbJuo6RpbRR2gEjzH2sE64bLO7qFkRTNjlUEq3bnXKrTDuoTnNYS8qor1msB4/MSqMBfuvQYb5ELXmO+9al4IJ9NcV5mpJ+1VRrwpMvfME3MuH04h3ii/yHWuBbLFcM54S+YftIdM2TP6Ox3/eZp42O649Xek6sjuEMtBGIyNT9Q7sZKQ3HDuyQ/qWgKjh8XRY77uLPJrKzcJBcSwN9xSYuVBkvFuOiSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1DUlr2qN0T0EqCD0VDEYn3JANUXCJvDHqd4ul4/mcwU=;
 b=MAMGm3VU503ySwKrOe9i/LK7uoPVMWgPGAeUSQxgkuij7imo9NpPytCUtf+mDWyieN/fiJkRGhRPjKdnMT9TZ2GLDRRUXgo9aXz8NadvDxOLP2YIuLvzwvyeIIokMmNTVEIOAdRyh6R+UTKC0RyxDE0ULj1SeMfuHPPvhKpEC5g=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from DB4PR08MB9214.eurprd08.prod.outlook.com (2603:10a6:10:3fa::12)
 by FRWPR08MB11616.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 14:43:46 +0000
Received: from DB4PR08MB9214.eurprd08.prod.outlook.com
 ([fe80::92b8:ca99:9d64:9921]) by DB4PR08MB9214.eurprd08.prod.outlook.com
 ([fe80::92b8:ca99:9d64:9921%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:43:45 +0000
Message-ID: <a979ee95-5cbb-44f9-b6c2-b86a0a350abb@arm.com>
Date: Mon, 7 Dec 2026 14:43:44 +0000
User-Agent: Mozilla Thunderbird
Cc: usama.anjum@arm.com, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>, Zi Yan <ziy@nvidia.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Samuel Holland <samuel.holland@sifive.com>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] mm: distinguish HW PTE pointers from SW PTE value
 pointers
To: Catalin Marinas <catalin.marinas@arm.com>
References: <20260922-pte0-v3-0-5670b8cb9059@arm.com>
 <avtAQCkvRr1xkxMF@arm.com> <959a843d-f579-4aa7-8299-c6e9c5d03812@arm.com>
 <awB57BlYzicAJzqr@arm.com>
From: Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Language: en-US
In-Reply-To: <awB57BlYzicAJzqr@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LN2PEPF0002027C.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::559) To DB4PR08MB9214.eurprd08.prod.outlook.com
 (2603:10a6:10:3fa::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	DB4PR08MB9214:EE_|FRWPR08MB11616:EE_|MI3PEPF0000848A:EE_|MI9PR08MB881213:EE_
client-request-id: ffc00a8b-ce7a-4655-af04-8f371676c787
request-id: 76be8200-8649-4cf0-1407-08df54707edd
X-MS-Office365-Filtering-Correlation-Id: 1508f68d-a118-46ef-25b6-08df5470947c
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|11063799006|4143699003|6133799003|261009223027099003|8126099003|261021123027099003|261021135927099003|261021121427099003|261021130227099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022115727099003|261026121527099003|261026130827099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 MUzWGC8eCqc4YD/Wk3dQ3XW8+UyQqOESFwURJOE07wvTL9+wI4QbkjbIEAtV/tqNWQn3wyxNjEGFhWwWUw0iJPuOPluv+lWYM+Lm0NFirOr52qCqVN5+57BIq8TFDzH8mnfTDRbRhKqeaeRtnwf2XyUE06qG/cAK6OILOyiPYEHCbBBx4L3T2UH5lFJ2HBM0cwEeojmiO0QoAB1aZTx5ZIGUlu9OKQN05k8OrogBpVx4UcoxTH64BHjiiYLYnSNWAJ6gHX4aQOl4zqzJfObAZ1e+rsMEouGpJ0NGUluW3SLe3mVcthiHokTxPr31R6nqYg0FdpdOZHZtFrAsFLIUCZg0LTmxHeW8FKItlu0YLmbmGWskf5Hx0FKnYxv8z1LaQpF+SJaMCYw1t8OjohZx4j+JhMsj69aOJIQ0mlXVxeuCjaahsZ4+CsIgH6NuCrtnKcH9301YLkXNXkh5RgjcmAhiPW/KmSxe80+ADqzpUokK+7sJ5GkyEqE662wAdN2aPJe0wyOlbAG3MyOKCadY392JZpwLdnD+RrWYBU4qFzbekMR3Ww3nUNcNCWWcU48xQopHK5gPEMI7/ue8wHuXyUi4oumT6K7DSoqPAWQuWiTjnMzXogXd3GBylTcVBGa8
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(8126099003)(261021123027099003)(261021135927099003)(261021121427099003)(261021130227099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022115727099003)(261026121527099003)(261026130827099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 clc4AILc/o9glVceKSbGBW0b1qH0POkuH8BVczfjUpI5j3JSjHuMm8uAXiDYDY1dxaQrpAGmsSFRPHXsKvc+/OzwoJZ5K9qt1avFHPzWxAtPtkfoHrvzbf7BWKQ7n0beBjgc55kTiYtmpM13jsYqaBjvpCNn1YqPcNsdjezLWhLfE472lZgVdicSXuFR+M6l+Ft9xIHQX8ZGw7acoYZ1h90NohALx2iZnt3DZEfRhV5lTsiHNLl37T3pOG7JQprAmnGFwVn8MAc+Ge3HNqAGXbJJjEoTMgjhNNGJvxZ7Ar4Zy31a810SeGV+Ehv6ElZOd++xCIONOya8JLLCd/5l6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR08MB11616
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF0000848A.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	76be8200-8649-4cf0-1407-08df54707edd
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|23010399003|35042699022|1800799024|36860700016|14060799003|4143699003|11063799006|6133799003|261009223027099003|8126099003|261021121427099003|261021130227099003|261021123027099003|261021135927099003|22082099003|18002099003|13003099007|56012099006|261102123227099003|261026130827099003|261022115727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/52ePMLQo+n1uxL+qrVxIAkaRytPuuwvbKIq8VxHvhL/Hc0/1wWcahDaE8alGadjW0A+8ajo7GlBOeIZ9r4fu8hirdeuXXhbJrd7wttG7I3GF2WWN+jkB/MDzBYZYGzZIDcS6ll8TWY4+0t+oWDbMtFtxTJtenVk6EVGSlk5iksL84Fs9DCJxA/6UnImejdcX5T+bM+EvqNMPgy/GWdrILhmI8rFrSbghmwt7csHlZ7eRg4QAGSD9LBqc3L2AcXmASg1bGG2siCerKBOxQJXfNlHon322wkWUkCLnTc1h9W8hT5u9zFe+Lsv3ySB63dwLGfRulDfE7/4Uq3SpQVGa7sY18fKCgGBbeX2dttCee23mndKDnco3cfT0nUi9JPuBnFOmoKP2LdWALSuERVE9omGKj3/U8qawHxbtl31pe9OJxCS8MnojC5kq1TrP30PZH0bhNiKTwzoDqpioEB89ijiPdj6yLgU+gnnHfTSS97GylXhOMcebTmdyvfmHIsI2+XCjDEzw/OCcbyO5g3/pUcN3zZ8SA+8y3E+RTUk5oYJKOORPKdwCd4g5WWmnzdAkJXSd2VGsUjZOmPJZv8ikMzTna1bR4yODmp364TWv7fOkXZZB+KzcEfKmHqgG1iGADhucR1DdA19QedKRgbdAyeUemteoQ5eCLJE0nN1Kno=
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(23010399003)(35042699022)(1800799024)(36860700016)(14060799003)(4143699003)(11063799006)(6133799003)(261009223027099003)(8126099003)(261021121427099003)(261021130227099003)(261021123027099003)(261021135927099003)(22082099003)(18002099003)(13003099007)(56012099006)(261102123227099003)(261026130827099003)(261022115727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1136rEXTWgXuDWxDnUSdfz5rr4tSOFsukmh1KYzabt4ULw+a1j6jUDEBAAfX4qCHhXWXcSQXxyYmS5pIOEDIxY3VvqZ9pffHuQhoas+UaupmAAQt01+VcW1Ip7f+QkA9FSLHr10IsuZI27a59884eeQCVGXgHJpXFT2XBKY7lgikuKaMtHuMm2zYWZhjgDtr5I1lTdkFWHbpiE69xC9jYEWSir2JLcxSwSFqH9RW1bI43wrxPWQrKr2DIoeLPajYZZL4l5MHy4L/L0kbvqDAq4W1g/d1uCF3zv415/u3QpLKMtQNVpG3GWzHvzsbVBl5ThkD93kM1zaEqboIttJ2Drk/15/wtGPiVEfiLpQ/H7iKnMPvYEtk/i/i4MJMNn2mHSaQp5Egwnxjr/ecFBeu63v7pnmMioIb99S50KmmgF5n6nEfy883wE0/refhxasC
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:44:21.2160
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1508f68d-a118-46ef-25b6-08df5470947c
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB881213
X-Stat-Signature: mfs8ce8qnj9pwmhmkijinot4o6cszm8q
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 15A83180010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796654668-958566
X-HE-Meta: U2FsdGVkX1+IjEGpONvVfNStk6yB03seW1cD5p+QiwzwcBDlCeasdb8vgD3ZMOe0egPbDw+9/oQu6yX+hbWpY5W47qva3lqtEdiixMpxIkSKzM3AGI3tYgrggVwrvFP5/B2So6A7xG6XltfQwSuWdC6OYGHUGB8hvTTWQ71wk2KRFxzOMZceLWsf+Df8vUbXglRmGxHLUGmPg26A6pkZ2B+F3y35ntWQCEZCG+DI8ZBINQ4R/eLTS06foAha/Zvxk/Q6YXBBpqq/Vh1FeJYqSB3txVYTgOYqwi2vQ30S4t4JosrU3XwZHB8+PL2smMz4eE7AqU+7mb0n7fXf6/a5jBwG53+2x3NbBHMmwb4Khf0EPI4iAC5GVITrN6kCq4yA8NMC5KTPCE9YZRqNdcXSd6j4wnd8afOMDvp91aHjhfkx4aBe41is6QEqemDRQJDu/HSDoaXtXj4Qh98FTJp00YI0JyK3OCWMg0IsbpXNfI5Y9sj1rrNNGSflbzIrra0lsCgM6OIm1+lY3QOcEnck3wTEROu61zV6ggckhjTkUaj9zbqC9V/rcoFXQzyhszUE6YV1brAjokK2dB8XC0ZeBJhxRC9Ws4FwTT65mpTPRSnmux/drMOlUtha9HluXwD/WFvAXfARjHoeu0Y2vOT0FOehFL3gA5DTeuIhpSy11YnWyhiDR1Jy0hd5KdD0rpG90T4x4IJae5ShKqP8DV3UGYbKSX3X1rS8TjFPRgOsIEthqLGQksDJnppW9XhJhD15T4W0SpIuUfk2t/u4E9Nq+A9HnnuFJSaNkUQjrsyPSY3yENKNxML/B7Ky6aXBqduhf/I9593rYsCU/Aw3xQ7W8/Ng3AmdvCZA1n7NpjMlZ3SEZEZTbiG/svii/F6vL6iVzWP+Q8pysInoQ6g/tdmArh/yaUAENxu6g96MIEXancgpfS96AInCOUa274eECLog9xwGlApYa/HtMBsdXmr
 42MIkNby
 gHqYt/tQgdqyJwUK3vdHHkCQDJT5WFwcUtTpfBCHD3ZcJr0f+8JZIOJNBizUHtHgZnVfQl9A/RaCJixnW5aHJ7KVGF6M7Rj/MD/0r9fH/3jK0AEtpTiVBhtZg1d5RnvvIXADpXNUj8jB+/Hyz649U9Px0TjtZ9U9I1EkKXgJa9Dj9GMkCcfypuM7TuPwFZalwIEMwIkuB8OGbG6PvCO2YJ7iNfbDH6T9cjiiL8QbEfNLo0LsdTL0j0+mPRl1s117XA+3rtujrcaK17pKPM0N31xPVYlZjr9N51Kk4xM9qUva3rBodogOELe57DaOSMTexZQsy+9c7+o3R0Eu+jBugstilNvWsgZrX85no6bWuXmQqUcwFhV59eIuK9l05ODf1iNcBNJ+SoKN5qwM2Ej+xb2ehuZzjazINTwpRQVIGe/KAN7hMm9brNc/1AIO956C2QnObdO20s9Ni1MC732oFEwtycjewaqSGadg0Fj2ya2xnHV2KBhIXPZHCkIrhV92sbnN0VsQ1NS3ScA8xNlrfAjdK3x3wqo+LOJxi6odl6fY/QxL2AlwSkjKB/Op9KVqewIE0pcWXzxNkesllIdOJ6OXpQzKt8ddrfYQBxxies8SgxW72/+EvQIARUkDaub5mpxEbrofwbaZNhDe/roIRthMFOvtFY1AwBI9kpyn+RL9rMu6JEzaK0OYwkg2RcmtYvixIB2wG+Kd99Ox5MB1z5PuXiae9qgY5io5EDZIS5Y5Ru7CRaXO1mFEStViMu/zVV60UMIq5ioKUgsLDZEE5mdXMxP9gDm0Oj+sXEDFQFUGD5mv/5pbIgn+RJi3JbAvPjmpoy5Ougbx+DQwWQTuIfwEAu4uvWUSNNaVgwZy8A9XdWhE5JrHI66xiPNs3c0qHvEp5zZip2ctSalcBuYZhBHvnBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20/11/2026 4:48 pm, Catalin Marinas wrote:
> On Wed, Nov 18, 2026 at 09:41:41PM +0000, Muhammad Usama Anjum wrote:
>> On 16/11/2026 5:41 pm, Catalin Marinas wrote:
>>> On Tue, Sep 22, 2026 at 06:12:28PM +0100, Muhammad Usama Anjum wrote:
>>>> PMD, PUD, P4D and PGD storage are deliberately out of scope. They can be
>>>> converted in later series after the PTE boundary is agreed, avoiding the
>>>> PMD-specific cases that made an all-level conversion difficult to
>>>> review.
> 
> [...]
> 
>>> First, I'd like to see all such on-stack p*d pointers addressed as a
>>> prerequisite (e.g. fix pmd_populate() in __split_huge_zero_page_pmd()).
>>> If for some reason we deem pmd not fixable, I don't like half (or
>>> quarter) baked solutions just addressing the pte.
>>
>> Only pmd pointers conversions may require careful review and some discussion.
>> Other remaining p*d would be straight forward again. I think if I convert
>> everything, we'll have 30-35 patches for generic side only. It would a little
>> time consuming to rebase that again and again.
>>
>> I think, a simpler plan can be to post the pmd pointer conversion series
>> as well  in the open to get better acceptance of this overall effort.
> 
> I didn't ask for the full pmdp conversion but only to see if we can
> remove the on-stack uses first. At a quick grep, there are only a few:
> pmd_populate() on a local pmd_t in __split_huge_zero_page_pmd(),
> __split_huge_pmd_locked() and vmemmap_split_pmd().
> 
>>> Second, we could add a run-time page table check, at least for pmd/pte.
>>> Something like below, gated by CONFIG_PAGE_TABLE_CHECK or
>>> CONFIG_DEBUG_VM (untested and not entirely sure about using
>>> PageTable()):
>>>
>>> static inline void pgtable_ptr_check(struct mm_struct *mm, const void *p)
>>> {
>>> 	if (object_is_on_stack(p)) {
>>> 		WARN_ON_ONCE(1);
>>> 		return;
>>> 	}
>>> 	if (mm != &init_mm && virt_addr_valid(p))
>>> 		WARN_ON_ONCE(!PageTable(virt_to_page(p)));
>>> }
>>
>> s390 already has CONFIG_STRICT_MM_TYPECHECKS, but that only provides type
>> checking for page-table values. It cannot distinguish a pointer to
>> page-table storage from a pointer to a copied value. Consequently, direct
>> dereferences still appear in generic code and can bypass s390’s
>> architecture-specific handling. They have been trying to fix [1] differently.
>>
>> RISC-V has independently encountered the same problem. Some RISC-V
>> platforms must transform page-table entries whenever they are read from
>> or written to hardware page tables, so generic code must consistently
>> use the architecture accessors. They were trying to fix it [2].
> 
> I thought these were about direct dereference of the pointer to pte. We
> could use some sparse annotations like __ptent (already proposed). The
> run-time check is about valid pointer accesses but when the PTE is on
> stack.
> 
>>> You already have some coccinelle patches to make the conversion. Could
>>> we turn them into a coccicheck to detect new uses? With LLM reviews like
>>> Sashiko, we can probably catch new uses violating the requirement (we
>>> need to document it).
>>
>> Coccinelle can identify common syntax, but cannot reliably distinguish the     
>> meaning of two pointers when both are pte_t *.
> 
> No, that's what we'd use a runtime check for. The incomplete types probably
> help, though you can't fully prevent explicit casting.
> 
>>> LLMs and coccicheck won't catch all abuses nor does this series prevent
>>> one from declaring hw_pte_t on the stack.
>>
>> By using Coccinelle and LLMs we can still get regressions which arch-es
>> have been doing over the year.
>>
>> hw_pte_t * makes accidental violations compilation errors in every build.
>> Deliberately declaring hw_pte_t on the stack remains possible, but is explicit
>> and reviewable. (RFC of this series has info on why we aren't using opaque
>> objects.)
> 
> I'm not sure what the conclusion was on opaque hw_pte_t. IIRC Lorenzo
> also proposed a non-opaque type that Ryan agreed to some time ago. IIUC,
> if we take that route, we'd need to go again through all type changes in
> this series. On arm64, some of the functions proposed like hw_pte_val(),
> __pte_from_hw() would need converting again.

I'm forgetting about the exact history. I'd started from the following
opaque type: 

// ptep_t: new opaque type that can't be dereferenced.
struct __ptep_t;
typedef struct __ptep_t *ptep_t;

But people didn't like that this type would hide a pointer inside a
non-pointer looking variable. Also some reviewers thought that it'll
be too much to convert all usages of APIs and even the pte++ at the
same time.

So me and reviewers (including David) had decided that we'll convert
the types first to following (in this series):

typedef struct __hw_pte_t { pte_t __pte; } hw_pte_t;

Then we'll make it opaque. We have a better way to make it opaque now [2].

[1] https://lore.kernel.org/all/a063f6c5-2785-4a9f-8079-25edb3e54cef@arm.com/
[2] https://lore.kernel.org/all/2a84fa4f-655d-4c4d-b6ad-b2ee9d37d972@arm.com 

> 
> IOW, I'm trying to understand the road to get there, like ptep_advance()
> instead of ptep++ and so on.

[2] shows how we'll make the hw_pte_t opaque. It seems straight path after
current series.

> Once we are clear, maybe without a full
> patchset, we can go ahead in steps but at the moment it's not clear to
> me you won't post another conversion like this soon after.

So this seems to be the only disagreement right now. You want that opaque
part should become part of the initial series? While we were thinking
that we'll convert all levels first and then turn them opaque in another series.

> 
> Anyway, that's not my code, so if the mm folk are happy, please go ahead
> with the generic series. I may wait enabling it on arm64 until the
> opaque pte type discussion is settled.

The arm64 is going to be the first user and then others would follow. Generic
side maintainers are happy with the current step by step approach but they
want the arch user first. We are in a deadlock right now.

> 
>>> Once the above are in place, I'd look again at these patches and see
>>> whether they improve code clarity and are worth the churn.
>>>
>>> Maybe an argument in favour of these patchsets is future dynamic support
>>> for FEAT_D128, we'd need to separate the software representation of a
>>> pte from the hardware one but we've done this before (arm32 non-LPAE has
>>> different representations).
>>
>> Yes, that's also the big motivation of this work. We don't want to depend on
>> the config options to turn on/off features. Arch should be able to turn on/off
>> code based on the cpu features.
> 
> It's a lot more work than the pte size here. PTRS_PER_* have different
> values, ptep_advance() would be more dynamic. It's doable but it's a lot
> more involved and I think the types are the least of our problems. I'm
> also waiting to see how many CPUs implement D128 before committing to
> supporting it upstream (it doesn't buy us much anyway).
> 
> Thanks.
> 


-- 
Thanks,
Usama

