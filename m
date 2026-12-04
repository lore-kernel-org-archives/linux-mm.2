Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79FD5606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 18:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=HI7rNMBw;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=HI7rNMBw
Received: by kanga.kvack.org (Postfix)
	id 85DDE6B05B2; Fri,  4 Dec 2026 13:38:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 80EE46B05B3; Fri,  4 Dec 2026 13:38:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AF8A6B05B4; Fri,  4 Dec 2026 13:38:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 82AB86B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:38:34 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B235F801F6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:38:33 +0000 (UTC)
X-FDA: 85507161306.12.CF86AD8
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010025.outbound.protection.outlook.com [52.101.69.25])
	by imf18.hostedemail.com (Postfix) with ESMTP id 35F561C000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 18:38:29 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=selector1 header.b=HI7rNMBw;
	dkim=pass header.d=arm.com header.s=selector1 header.b=HI7rNMBw;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of RamaKrishna.Katta@arm.com designates 52.101.69.25 as permitted sender) smtp.mailfrom=RamaKrishna.Katta@arm.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=2")
ARC-Seal: i=3; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796409510;
	b=jmGcGzzGSgMFSqEpwdu/hGlPm8qH+OptkK6H3tzmaNlEbhoVJWGhJogDreYGkXy8UkCXTO
	6deKzSlbFEzK7y2mcjXpmL7+0jfBTq92NSDe6HmDctj3X3+drCJKkJYx4HpdLpzOr0TreJ
	3WkuUl2FO8kGXpwRXj0YUOhdHAuOc+Y=
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796409510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZVn7h1i1Aj2GuITuwlAbuSo4GKnkMEa0EQgUFx0GHHM=;
	b=qTtOEit5P7r4X31vbF8DHPqxRJcqPXlnu8V63+6TsyWQfGScCklRgfxjRdaKoK+2vsXbrP
	OlpdITynA3ymHTneJjS7jvG0LKcbMtiEap6MskkebrRl++F3PNhrxqWGXNBg9iugYQ9aSv
	ApAzoZ5nBdfOSy5eP1d3aH288/P5CcY=
ARC-Authentication-Results: i=3;
	imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=selector1 header.b=HI7rNMBw;
	dkim=pass header.d=arm.com header.s=selector1 header.b=HI7rNMBw;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of RamaKrishna.Katta@arm.com designates 52.101.69.25 as permitted sender) smtp.mailfrom=RamaKrishna.Katta@arm.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=2")
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=YfFX69cCVOCPZqC1U9xbVXg/cETwR31H8djRYvN4omxeSoH3DpSPQamSHGKnWsrqVBZ8lOUIPbD0+uQ0oilVbWv/L/puXnrecY2frxNLV7MOofyxyKiAXwmRJv1dUpFwvM5Dt55hBiY+mhlPu8JqDKl/xoJtywgu3JszjmR8cxUdDoKcnFHenijOZmJAcww0xaTknWzyDVoZ/R1dztYb7+daxilkN3o/md1/0YswqbdamKqcD98J7M/HH45oyAERQqZ4VJJsBF5HLLJ0ykgnH0QyCMp+YEzh9UabWqMfcxOizpMeTWn8HfiIyPNxYP9j6Rvi0COKqvMOo0qWqVUktw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZVn7h1i1Aj2GuITuwlAbuSo4GKnkMEa0EQgUFx0GHHM=;
 b=vhjzSmowLzrg6FMVSrrRVt32Du6kw7ZJb8H4+S9eJUd8YQ/0FttnoCHl37j8qUdCsnEBmUaGnkbaG0yP7aBr+s+xXFkD0OFpOlaHYs9z+PCqkphCo577OwziqezjqjTO64EMlj6FuP5PfCB8GPrXt690lOJSoyTMm4OGMBA8bOV2DhwGy/sdoHlvnQ1IuKhfZXH1WEU1pavmSYk0oWzjYZ/LF4fk4lHoRdcaw5tkln3OOmt2gnVmQP3YTwTDZBa+c5/51rrpyznfkh9jhy0nk3A86ON1pAf0pd9uTqXj/dwnv4E6c+cXLhqEDKO2af3Y4J6cFIjXWwFc6QzriwNd/w==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZVn7h1i1Aj2GuITuwlAbuSo4GKnkMEa0EQgUFx0GHHM=;
 b=HI7rNMBwyRiICg9yuB+EQ0BeKlKraLT1RKf6WcvIwXandxB0pinLR+j/N57F0JmywBo8omAK968VUhK/UG4dBXiyk5U/fPm36BmzYf9fy3rzHcd+WSVXwPck174s8NIhclo2qQMvagbXExy7oBpqJtfREzMHPxR93kuTZn3Adj0=
Received: from DB3PR08CA0034.eurprd08.prod.outlook.com (2603:10a6:8::42) by
 PAXPR08MB7317.eurprd08.prod.outlook.com (2603:10a6:102:230::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.11; Fri, 4 Dec 2026 18:38:23 +0000
Received: from DU2PEPF00028D03.eurprd03.prod.outlook.com
 (2603:10a6:8:0:cafe::75) by DB3PR08CA0034.outlook.office365.com
 (2603:10a6:8::42) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:38:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D03.mail.protection.outlook.com (10.167.242.187) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 18:38:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lyD+nm3WC8mOYnFPzjSA/t10+4wIUYEhtyZFNbLHffsM6I8k8Opjghd9/wbxlaxkfYPSGX5zoTlE6rXZkUKwiN7ak116yP32lc1AylWUifrQaHIqqTHsfC4c5tVftF5hQzrm8N0rT/iW1PgX7YmP9lhnT6chtsWlq4wLBIX/kEYqgEHZuCqYHV3i9IROh+nW8+2ZH364jTyXuvcknurUfIxZtrbG5IdqeEnKPtNBtqJEYxj8asPxzeXRnGnCzhKYGzLgM1W9OKfb+OZhkHdUSK+snaxys56V9rRaRbhcVKqQ+kb5YYmuGXW8BqHiQmC+KYafdNXUrSAG0Jq1HGG/FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZVn7h1i1Aj2GuITuwlAbuSo4GKnkMEa0EQgUFx0GHHM=;
 b=ovHHjCb+mH1is8KJlLBdIARjfJUAl607iMPHyM9kIxzGpmJftsZy4ncJSJB08ZR3AyFnaMZeg3sm8RGhYuSUpM+CaUf4DSYUadLTH0wInLNlmkmbAy9UOYdXt5mYy9RaL+vPvB4V/kX0Fd4iu0W3N8DVdUQJPrxrLMDZ/7vvuQKKd3S6bkZy3+9NQ01pL4K1BfyWDCYGiEIqF5t8KMmbmdGKiZvOim8Iyqo9Vx4QfMBC7475QQZPuEKGihPpVsN5ICP75NENiKXn897y9QZErpnbvtDx3YyAx6PT4Bb4s2qtdzKoEcfb2hDnRzv9N58m/s+LbPGt7JZzEejAAjllnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZVn7h1i1Aj2GuITuwlAbuSo4GKnkMEa0EQgUFx0GHHM=;
 b=HI7rNMBwyRiICg9yuB+EQ0BeKlKraLT1RKf6WcvIwXandxB0pinLR+j/N57F0JmywBo8omAK968VUhK/UG4dBXiyk5U/fPm36BmzYf9fy3rzHcd+WSVXwPck174s8NIhclo2qQMvagbXExy7oBpqJtfREzMHPxR93kuTZn3Adj0=
Received: from AS8PR08MB6790.eurprd08.prod.outlook.com (2603:10a6:20b:397::23)
 by WAWPR08MB865742.eurprd08.prod.outlook.com (2603:10a6:1d0:48::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:37:49 +0000
Received: from AS8PR08MB6790.eurprd08.prod.outlook.com
 ([fe80::bcec:323:f310:31c8]) by AS8PR08MB6790.eurprd08.prod.outlook.com
 ([fe80::bcec:323:f310:31c8%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:37:49 +0000
From: Rama Krishna Katta <RamaKrishna.Katta@arm.com>
To: "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: Annam Sai Manisha <Annam.SaiManisha@arm.com>, David Hildenbrand
	<david@kernel.org>, Oscar Salvador <osalvador@suse.de>, Shuah Khan
	<shuah@kernel.org>, "linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH] selftests/mm: improve memory hotplug test reliability
Thread-Topic: [PATCH] selftests/mm: improve memory hotplug test reliability
Thread-Index: AQHdgQ9k0I9l4PrW3UCS3wDoPst54LdNOspa
Date: Fri, 4 Dec 2026 18:37:49 +0000
Message-ID:
 <AS8PR08MB6790F00C047FD832A39D1035F54A2@AS8PR08MB6790.eurprd08.prod.outlook.com>
References: <20261129211101.3568096-1-ramakrishna.katta@arm.com>
 <sashiko-outbox-241977@kernel.org>
In-Reply-To: <sashiko-outbox-241977@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS8PR08MB6790:EE_|WAWPR08MB865742:EE_|DU2PEPF00028D03:EE_|PAXPR08MB7317:EE_
X-MS-Office365-Filtering-Correlation-Id: fde6a291-c53f-4213-d350-08df5235c668
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|261009223027099003|8096899003|3023799007|13003099007|22082099003|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original:
 Ku4yOOp+D6MB/0KnKnOsgJsUG8N1uxzNX954HVfOhrjqOji4BkT+PSIONe2Il0E7V+Oa1Cgq7Xy1vZNFDqvF4Q+kkar3G6456ZG2zrFWTSEPKLE2//A1IQ+7GAk3Go+q44OwArUnqNgV1+40nZ4pxhC/OrXNDprRBdu8gZY7meIC2oh4C1HhyW4O86AYZ5U409j2ReIw4kWSup/W3cfW9KEV/ETAarsCtXtAFj845n1g5olQ3yoQpcbLgwEWV8hkroKgOCjnUzg4PavQJBgyo2TIKVra8Z72p0RKQ5JyummgjBGeohQeJbfFoRTvIzlOV3Pta/en5pyhrXrKgUUOWkYPXRyOs9efqSklXgHS3gEJrstzmxCAubkk95ERMKWGMXljwLIY4aK8j8arY8cVXNA0exNMwFTbqLCXbTGqpslhZW7T8oWJH8W1nuLg8O8oqxixRl4FNwGzrXmxPgQYIHwWyqDr+ih7masQslZcQEpSNTYYt8pUPEKIUBIjCSrGBWIFCPhtfPoySQYcHSjnOM1La8WeemVxXqm6ztIl0vQrAdsdXhd7WNZNlkqNMkeMBvCXobwNKom3JsNqpucANlNfQzNr55CS930BktDKfWF3oCYKnGnPS+Ry1PWwtZgk1eCPanWbNM+mtgnOeSRyfdrw3Y2hcVsHUspvbT8FKKw=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR08MB6790.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(8096899003)(3023799007)(13003099007)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
Content-Type: multipart/alternative;
	boundary="_000_AS8PR08MB6790F00C047FD832A39D1035F54A2AS8PR08MB6790eurp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 LzkbNy4VB8+avhc3TJeIkSkH2aDpgyikln0LwsryVe58K0Cse//mZSHhO2KXGjJhB6H3TEBM8pSHQ80e4scUnMfo+HDUSLs67VbTbXdtzowkHRaciqoNezerDt6qVxaNJJ32lECGLnLiLOvr3lcKrT9kE/pklwPFSfijxhj9HgCu9aO6nGLR1FxR6v2tSmooMNixk5sLfRp65YFTeOzLfrT1EC7RcOecX6ERZE6Za2boqOE1fw9Zo44o5E+FDHCzu6hM9bZBK2+LVSMDIMrooKTfvZTDCmSs1aJ9dux59GRB8JCBkQsiaq+jONDtCCg+uXJkSVuIBlDhXyVxokdNqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WAWPR08MB865742
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	6908685f-0907-4d56-7313-08df5235b28d
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|82310400026|1800799024|376014|35042699022|36860700016|23010399003|11063799006|4143699003|6133799003|22082099003|18002099003|3023799007|13003099007|8096899003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261009223027099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	CFtbYlM6a/Qqm0qHIRFXGIuD+R30WBdu4VDyplkEzlHCOHrKSRamwdDb2swWyheKzZsdHEQXimh85cxsgAFq48kCX1RdmqfLM9ixEDhKmoes4hvIq+6FJeLxgvCeH8B2Yo9EDWZH99lxCdFU9dfWQSwy6gW0TtsuNuQENng5GgXMd7/6QwgWihi17gate+6RAkiqUadFnQQxKWwUm93Tev5thXLsNFpwB0cE1HM/IaN3Ct6cfVVzhSsZlIS320HhhNmRuqx9n2e0Fa+FM7SkiRuobbGaE66oxCNfssk74Oh6Oo0nYKsdSqPcLYLtc6eJBXiz1ELCSKGLXHbyYAoypJGU+yWotqs75ZtBnQvY6rIUf5IBp8yw4EF3W9MWECboDHuepMuhrFI4gXGd0nJ7tyb3hxDKbA2dLNrYJ1SM0QDDYIv55hABMvOK5GxSDrLo89yhZOsJdXrQVZ54BKUyo0twxt9okjUrn3dogSLb8w6YTmvjmXQ+WAx1tnLEHYf/bdPVX0rzmiGGGL5u6dbyJ2E70guv2H6JlDnX8/gmbFL/vEohQ3qHVSXG2itjtuE3jL5x3/WDkCkCy8dnqpCFTXEUislooc07yM9Co+lqAWrDwrEiWqOZU7JfsdL/gKBjdiRWWEUhoeKSsOrC4TvFDg==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(14060799003)(82310400026)(1800799024)(376014)(35042699022)(36860700016)(23010399003)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(3023799007)(13003099007)(8096899003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	M4XF4MIxWwndj4qOzLjGD3vEalshNHLcXcJufR84WrTPm0t7o23ujcAcHTsczwVwnGlCGUcFOFZaVabxrwcg28Nf8xuEMJrDADwvlb5Z1j+HqIuefNgBgVDDrlNjvrvxNPK2lw5l/4LABUN+9tHFYg6pSfw9va+UEoiF+HDRJj5UnLdbaXA838yidv5WXXaSV79wJfVXVngjN5gy4S1+Owwg63nWXnlUjo7WMtc20r6TSJdnkuRm7vX75R53oi2rojDgOXjEO9MqtqpEYfL5ElG2Fde8CNKHYCmzT231bJM9n7PGkY/Sda/f/shI2/otf19FdgfbfP4RFCCO83EEVcNxq2vXrKPu9M9GXGb7mq4npLDjWXOYBIV4psIzLAMl4kY6L+fVjByTCjXddOnuu3DWF3vZ8LOgxc5lAnV8nhovQ/NcS3qfJATuDFVF4OcS
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:38:22.4261
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fde6a291-c53f-4213-d350-08df5235c668
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB7317
X-Stat-Signature: ftndusj93wjm46xsdnz5t558obngc5dc
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DIET_1,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 35F561C000E
X-HE-Tag: 1796409509-677654
X-HE-Meta: U2FsdGVkX19bx2/Js5hSxpjJfj4qFH90XHvEjGx2q1mXXTPKtjpeF7nQX8MBLoiHK9zzB2yjn2EgHDVsS6IAActUbXuHDbOKCEs2dkC6F9hKyK/OBy8HNC1mhU1Pk3aEqySSNv2kHi2T0j5vOdIK6eG59D7dK+ZWILXU1rS6/gW6TVd1vnY2maTF07ouliHTTCR98g6sMUGPa5rW0aj6WZZhJSO7zOkp8n9coETKtSBIIF+JOmY4az/mEfWaUsqofQwkb8WeBSxAusRVLWLMW6yirNzhGz5uYPvfce9L8KZqqa7nFv7tQKMQ4oKttKRp1bV/njbx6rDBz6TLMgm9Wqh+FBvaFJvJtQV+WLjBRhmCk39A98DZjelbLItkXoy4prm06RGoqgpZt6yAupAWUnfajO6uHAyg9W4/TsFjAB45EYUIpfALScTpVHnt/ieB8l56jlrFUsMLn9JrXThiygLwmIexQUQpE8kQcm2lm6JCBBB0qp5EgtqMu7K1lHFuQ/yoKXqYNlzJ/DdfH+OtaTtBWFFfa5JjYqVPAdpSHKW0LJ9BcZdSa4IWJt8MwWpDmlloZ2Rmr0BocUrsCtOLa9X4wPRNA1MDoVoOkHzeaqE+iLkqRD4WAbmuVil9j2IvhTk5shxtFvwodGlh7+lsPuJ5iNcCqepMYKgFhTcoOxmpYm/j632Y9+nfZXdr0iWDxD22TevW/wUosVcc1DEm9VvpQfrNm/nRPOmXrCTSlefYQHsqx0fJv5ab25u88x/kRkc8dGzFJcpyXY+33jfAZms+dxzc0npmxsgZDVUTY0++YdFawYk7OZfrEft1VgAFNg8CL2pR91FFArpXKln57JRcGGChd/v7r9oJBg1SyxumnBSAVPj23V8sNaiXotVHroPvD37AKP3ikxFvUQx93HJoH2Ji7KceqqQcbBNA4NHHhb74Gs4NGsvgOcYZL0yAyzjpmucXSvE7FiGbUdw
 ukbi3AwH
 xZnulP65Zvq2XM9PSgag1mIVteF8kZfO0e4iN2XNGE5/TEJl/oReojD8Sqh6q4aXxtz5HDPCp/fKzveK/kVvJqQmccqoKF5QjJPwIopR5KC5ax6Pt/I9x9+B+34Oi9Rg+uM+y5STOHyh1/p67er1RBwdXaQvqF5YC8GEkTGMK8B/HiL41YwkyQY6OMq7/Nuyn/5XuRIHn8qQkUDDSaRr4R4s95bLuNoImhle+71muCPeuyfDvrWGoA3BBuBkzbzPktIn1X/FiiriMiWsr2DkamKamaBPxDBpyBQzftg2Py+mNZhMc++mxCQSRa/ahfZYpE8xSmnyvQXFSKr1/tIoHkVrzjFL9RQZG/xVGlSdlaHiWtBL5VVYnD5CNhCCb1wT46JsuvxYigE+Od2w1FAvPrPmxHsqLSBElm21VM7HuPJze7HdYiIj398A9DI7SQP56ld6VjWKjjl+LKw4uzvVyA+HtLjr6eZwKxkxBU1IwkXD1iVyvwNJYz6S4yzHWu34261HNDMSB3Q/qgzk4zGTiMLaJrBmCdl6eBxp+ivr1fpbDdLXXsMGo7ivn8B9aMvIIwo07lX50VTQWV2eOnRf9In6FHz4YN165a+mwFCfCPfu0tIVWKrw+arZ/Xy48osEqamCf12WFuHhzP4zjl3IhhYAAPOBohKYy4ZaHn0U7gEcm+bwHymYGEzzUF1M2UR4GHYNTQrE3DthVVY22BL+Xrd86luMjOv88GtgVEVk81qw28yWRlgnLR9yoR8at2cJKPrJg08WbORxvLFom4hfE0e+3xMih7cZxW/EoVwz7msgi3xYzhel2bZQsEhFI6lef75++GbrrLgXUEsWFqHTcx7WlNw8uCrGSOXnimvVXAusP4hpmBUx6jcJY1H7iv+Q1rDDF15KYN4YfaaWfcIi7kkRTZAi+LHf5HoR3BhGTEOu6PQmlb8sJTR2otZ+2uXZwrv6YtNcoXQAlvYcy/QTZqHiJpmYc
 ZiMEnUwG
 jHyJKnbluQ3Qza7MTmA79hZU4aWgq7JBBbeHtAy4FWLkrnr3rbwcOKHReBTmBz1BviK9DyS9x9Yw+9luhiCjLJZEa8buCxaVsWFrPCtb8eCTF+4UOpFwIemFRPXK/xM/An7uZV5a3etHIgq4TY7aIh31fNNNL2kwAGjmY1EvNYYem832ATqrIOixvPJCSTp1YDOiPtBdSfZhN8AzSBgRpEF2aBEqCfep0UKF1KnAXms=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_AS8PR08MB6790F00C047FD832A39D1035F54A2AS8PR08MB6790eurp_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Hi David,
I checked both findings on V2.
For DMA32, the blocks I tried could not be offlined, so I couldn=92t exerci=
se the restoration path or reproduce a zone change. As you suggested, I=92l=
l leave block selection as-is for now. If we observe a restoration failure,=
 we can limit offlining probes to Normal and Movable.
For run_hotplug, I tested with a fresh KBUILD_OUTPUT=3D directory. The runn=
er picked up timeout=3D360 and launched mem-on-off-test.sh. The test report=
ed SKIP because it couldn=92t select a memory block. The reported staging f=
ailure didn=92t reproduce on my checkout, so I=92ll leave run_full_test unc=
hanged for now.
Thanks,
Rama

________________________________
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Monday, November 30, 2026 9:11 PM
To: Rama Krishna Katta <RamaKrishna.Katta@arm.com>; linux-mm@kvack.org <lin=
ux-mm@kvack.org>
Cc: Annam Sai Manisha <Annam.SaiManisha@arm.com>; David Hildenbrand <david@=
kernel.org>; Oscar Salvador <osalvador@suse.de>; Shuah Khan <shuah@kernel.o=
rg>; linux-cxl@vger.kernel.org <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH] selftests/mm: improve memory hotplug test reliability

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/mm: late EXIT trap registration leaks module and
  offlined state
- [Medium] selftests/mm: restore_memory_blocks() fails to restore
  initial memory zone
- [Medium] selftests/mm: find_test_memory_blocks() loop exceeds 45s
  kselftest timeout
- [Low] selftests/mm: unchecked online_memory_blocks() setup before
  offline test
--

commit d0716524d2006fd022c5934bf01a1bab082cc05c
Author: Rama Krishna Katta <ramakrishna.katta@arm.com>

selftests/mm: improve memory hotplug test reliability

This commit converts mem-on-off-test.sh to KTAP output, selects up to four
memory blocks by attempting to offline them with a 10-second timeout,
exercises notifier error injection and ZONE_MOVABLE onlining, and registers
the script in TEST_PROGS.

> diff --git a/tools/testing/selftests/memory-hotplug/Makefile b/tools/test=
ing/selftests/memory-hotplug/Makefile
> index e0a625e34f400..1cda8845977d3 100644
> --- a/tools/testing/selftests/memory-hotplug/Makefile
> +++ b/tools/testing/selftests/memory-hotplug/Makefile
> @@ -1,11 +1,8 @@
>  # SPDX-License-Identifier: GPL-2.0
> -all:
> -
> -include ../lib.mk
>
>  TEST_PROGS :=3D mem-on-off-test.sh
>
> -run_full_test:
> -     @/bin/bash ./mem-on-off-test.sh -r 10 && echo "memory-hotplug selft=
ests: [PASS]" || echo "memory-hotplug selftests: [FAIL]"
> +include ../lib.mk
>
> -clean:
> +.PHONY: run_full_test
> +run_full_test: run_tests
> diff --git a/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh b/=
tools/testing/selftests/memory-hotplug/mem-on-off-test.sh
> index 611be86eaf3de..78e802587772e 100755
> --- a/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh
> +++ b/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh

[ ... ]

> +offline_memory()
> +{
> +     timeout --foreground 10s sh -c 'echo offline > "$1"' sh \
> +             "$SYSFS/devices/system/memory/memory$1/state"
> +}

[ ... ]

> +find_test_memory_blocks()
> +{
> +     local -a candidates
> +     local cur_block path
> +     local -n blocks=3D$1
> +     local target
>
> +     for path in "$SYSFS"/devices/system/memory/memory[0-9]*; do
> +             candidates+=3D("${path##*/memory}")
> +     done
> +     target=3D$(((${#candidates[@]} + 1) / 2))
> +     [ "$target" -gt "$MAX_BLOCKS" ] && target=3D$MAX_BLOCKS
> +     blocks=3D()
> +     ktap_print_msg "Trying to offline up to $target memory block(s):"
> +
> +     for cur_block in "${candidates[@]}"; do
> +             [ "${#blocks[@]}" -ge "$target" ] && break
> +             if memory_is_offline "$cur_block"; then
> +                     ktap_print_msg "$cur_block is already offline"
> +                     INITIAL_STATE[$cur_block]=3Doffline
> +                     blocks+=3D("$cur_block")
>                fi
> +     done
> +     for cur_block in "${candidates[@]}"; do
> +             [ "${#blocks[@]}" -ge "$target" ] && break
> +             memory_is_offline "$cur_block" && continue
> +             memory_is_online "$cur_block" || continue
> +             if offline_memory_blocks cur_block 0 &>/dev/null; then
> +                     ktap_print_msg "Offlining $cur_block succeeded"
> +                     INITIAL_STATE[$cur_block]=3Donline
> +                     blocks+=3D("$cur_block")
>                fi
>        done
> +     [ "${#blocks[@]}" -gt 0 ]
> +}

[Severity: Medium]
Can find_test_memory_blocks() exceed the default 45-second kselftest runner
timeout when scanning online candidates?

Adding mem-on-off-test.sh to TEST_PROGS without a settings file runs the
script under kselftest's 45-second timeout, while each failed
offline_memory() attempt in this loop can take 10 seconds if offline_pages(=
)
is retrying page migration on a busy block.  If five early candidates time
out before $target blocks are collected, runner.sh kills the script with
TIMEOUT instead of letting it complete or skip.

> +restore_memory_blocks()
> +{
> +     local block ret=3D0
> +     for block in "${test_memory[@]}"; do
> +             if [ "${INITIAL_STATE[$block]}" =3D offline ]; then
> +                     memory_is_offline "$block" || offline_memory "$bloc=
k" || ret=3D1
>                else
> +                     memory_is_online "$block" || online_memory "$block"=
 kernel || ret=3D1
>                fi
>        done
> +     return $ret
> +}

[Severity: Medium]
Does restore_memory_blocks() place initially-Movable blocks into a kernel
zone and leave blocks onlined into ZONE_MOVABLE during the test in the wron=
g
zone?

find_test_memory_blocks() only records "online" in INITIAL_STATE rather tha=
n
whether the block was originally in ZONE_MOVABLE or a kernel zone.  When
restore_memory_blocks() runs at the end of the test, online_memory "$block"
kernel writes online_kernel, forcing blocks that were originally in
ZONE_MOVABLE into a kernel zone where unmovable allocations can prevent
future offlining.  Conversely, if cleanup() runs while an initially
kernel-zone block is online in ZONE_MOVABLE, memory_is_online "$block"
succeeds and leaves it in ZONE_MOVABLE.

> +cleanup()
>  {
> +     if [ -n "$NOTIFIER_ERR_INJECT_DIR" ]; then
> +             echo 0 > "$NOTIFIER_ERR_INJECT_DIR/actions/MEM_GOING_OFFLIN=
E/error" 2>/dev/null
> +             echo 0 > "$NOTIFIER_ERR_INJECT_DIR/actions/MEM_GOING_ONLINE=
/error" 2>/dev/null
> +             /sbin/modprobe -q -r memory-notifier-error-inject
>        fi
> +     restore_memory_blocks >/dev/null 2>&1
>  }
>
> +ktap_print_header
> +prerequisite
> +find_test_memory_blocks test_memory
> +if [ "${#test_memory[@]}" -eq 0 ]; then
> +     ktap_skip_all "unable to offline any memory"
> +     exit "$KSFT_SKIP"
> +fi
>
> +trap cleanup EXIT

[Severity: Medium]
Should trap cleanup EXIT be installed before prerequisite() and
find_test_memory_blocks()?

prerequisite() loads the memory-notifier-error-inject module via
prepare_error_inject(), and find_test_memory_blocks() offlines up to
MAX_BLOCKS memory blocks.  If no blocks can be offlined and the script exit=
s
with $KSFT_SKIP, cleanup() never runs and memory-notifier-error-inject is
left loaded; if the script is interrupted or times out during
find_test_memory_blocks() after offlining some blocks, those blocks are lef=
t
offline.

> +if [ -n "$NOTIFIER_ERR_INJECT_DIR" ]; then
> +     ktap_set_plan 7
> +else
> +     ktap_set_plan 3
> +fi
> +ktap_print_msg "Test scope: ${#test_memory[@]} memory block(s)"
> +
> +ktap_test_result "Online memory to ZONE_MOVABLE" \
> +     online_memory_blocks test_memory movable 0
> +ktap_test_result "Offline memory" \
> +     offline_memory_blocks test_memory 0
> +
> +if [ -n "$NOTIFIER_ERR_INJECT_DIR" ]; then
> +     online_memory_blocks test_memory movable 0
> +     echo $ERR_INJECT_ERRNO > "$NOTIFIER_ERR_INJECT_DIR/actions/MEM_GOIN=
G_OFFLINE/error"
> +     ktap_test_result "Offline memory with error injection" \
> +             offline_memory_blocks test_memory 1

[Severity: Low]
What happens if the setup call to online_memory_blocks test_memory movable =
0
fails before "Offline memory with error injection"?

Its return value is not checked, so any block that failed to re-online stay=
s
offline when offline_memory_blocks test_memory 1 runs; writing offline to a=
n
already-offline block fails with -EINVAL without exercising the
MEM_GOING_OFFLINE notifier, and offline_memory_blocks() then fails with the
misleading message "Memory block $block was offlined unexpectedly".

--
Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261129211101.3568096=
-1-ramakrishna.katta@arm.com?part=3D1
IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose, or store or copy the information in =
any medium. Thank you.

--_000_AS8PR08MB6790F00C047FD832A39D1035F54A2AS8PR08MB6790eurp_
Content-Type: text/html; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DWindows-1=
252">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Hi David,</div>
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
I checked both findings on V2.</div>
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
For DMA32, the blocks I tried could not be offlined, so I couldn=92t exerci=
se the restoration path or reproduce a zone change. As you suggested, I=92l=
l leave block selection as-is for now. If we observe a restoration failure,=
 we can limit offlining probes to
<code>Normal</code> and <code>Movable</code>.</div>
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
For <code>run_hotplug</code>, I tested with a fresh <code>KBUILD_OUTPUT=3D<=
/code> directory. The runner picked up
<code>timeout=3D360</code> and launched <code>mem-on-off-test.sh</code>. Th=
e test reported SKIP because it couldn=92t select a memory block. The repor=
ted staging failure didn=92t reproduce on my checkout, so I=92ll leave
<code>run_full_test</code> unchanged for now.</div>
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Thanks,<br>
Rama</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> sashiko-bot@kernel.or=
g &lt;sashiko-bot@kernel.org&gt;<br>
<b>Sent:</b> Monday, November 30, 2026 9:11 PM<br>
<b>To:</b> Rama Krishna Katta &lt;RamaKrishna.Katta@arm.com&gt;; linux-mm@k=
vack.org &lt;linux-mm@kvack.org&gt;<br>
<b>Cc:</b> Annam Sai Manisha &lt;Annam.SaiManisha@arm.com&gt;; David Hilden=
brand &lt;david@kernel.org&gt;; Oscar Salvador &lt;osalvador@suse.de&gt;; S=
huah Khan &lt;shuah@kernel.org&gt;; linux-cxl@vger.kernel.org &lt;linux-cxl=
@vger.kernel.org&gt;<br>
<b>Subject:</b> Re: [PATCH] selftests/mm: improve memory hotplug test relia=
bility</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">Thank you for your contribution! Sashiko AI review=
 found 4 potential<br>
issues to consider:<br>
- [Medium] selftests/mm: late EXIT trap registration leaks module and<br>
&nbsp; offlined state<br>
- [Medium] selftests/mm: restore_memory_blocks() fails to restore<br>
&nbsp; initial memory zone<br>
- [Medium] selftests/mm: find_test_memory_blocks() loop exceeds 45s<br>
&nbsp; kselftest timeout<br>
- [Low] selftests/mm: unchecked online_memory_blocks() setup before<br>
&nbsp; offline test<br>
--<br>
<br>
commit d0716524d2006fd022c5934bf01a1bab082cc05c<br>
Author: Rama Krishna Katta &lt;ramakrishna.katta@arm.com&gt;<br>
<br>
selftests/mm: improve memory hotplug test reliability<br>
<br>
This commit converts mem-on-off-test.sh to KTAP output, selects up to four<=
br>
memory blocks by attempting to offline them with a 10-second timeout,<br>
exercises notifier error injection and ZONE_MOVABLE onlining, and registers=
<br>
the script in TEST_PROGS.<br>
<br>
&gt; diff --git a/tools/testing/selftests/memory-hotplug/Makefile b/tools/t=
esting/selftests/memory-hotplug/Makefile<br>
&gt; index e0a625e34f400..1cda8845977d3 100644<br>
&gt; --- a/tools/testing/selftests/memory-hotplug/Makefile<br>
&gt; +++ b/tools/testing/selftests/memory-hotplug/Makefile<br>
&gt; @@ -1,11 +1,8 @@<br>
&gt;&nbsp; # SPDX-License-Identifier: GPL-2.0<br>
&gt; -all:<br>
&gt; -<br>
&gt; -include ../lib.mk<br>
&gt;&nbsp; <br>
&gt;&nbsp; TEST_PROGS :=3D mem-on-off-test.sh<br>
&gt;&nbsp; <br>
&gt; -run_full_test:<br>
&gt; -&nbsp;&nbsp;&nbsp;&nbsp; @/bin/bash ./mem-on-off-test.sh -r 10 &amp;&=
amp; echo &quot;memory-hotplug selftests: [PASS]&quot; || echo &quot;memory=
-hotplug selftests: [FAIL]&quot;<br>
&gt; +include ../lib.mk<br>
&gt;&nbsp; <br>
&gt; -clean:<br>
&gt; +.PHONY: run_full_test<br>
&gt; +run_full_test: run_tests<br>
&gt; diff --git a/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh=
 b/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh<br>
&gt; index 611be86eaf3de..78e802587772e 100755<br>
&gt; --- a/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh<br>
&gt; +++ b/tools/testing/selftests/memory-hotplug/mem-on-off-test.sh<br>
<br>
[ ... ]<br>
<br>
&gt; +offline_memory()<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; timeout --foreground 10s sh -c 'echo offline=
 &gt; &quot;$1&quot;' sh \<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; &quot;$SYSFS/devices/system/memory/memory$1/state&quot;<br>
&gt; +}<br>
<br>
[ ... ]<br>
<br>
&gt; +find_test_memory_blocks()<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; local -a candidates<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; local cur_block path<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; local -n blocks=3D$1<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; local target<br>
&gt;&nbsp; <br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for path in &quot;$SYSFS&quot;/devices/syste=
m/memory/memory[0-9]*; do<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; candidates+=3D(&quot;${path##*/memory}&quot;)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; done<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; target=3D$(((${#candidates[@]} + 1) / 2))<br=
>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; [ &quot;$target&quot; -gt &quot;$MAX_BLOCKS&=
quot; ] &amp;&amp; target=3D$MAX_BLOCKS<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; blocks=3D()<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ktap_print_msg &quot;Trying to offline up to=
 $target memory block(s):&quot;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for cur_block in &quot;${candidates[@]}&quot=
;; do<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; [ &quot;${#blocks[@]}&quot; -ge &quot;$target&quot; ] &amp;&amp; break<=
br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if memory_is_offline &quot;$cur_block&quot;; then<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ktap_print_msg &quot;$c=
ur_block is already offline&quot;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; INITIAL_STATE[$cur_bloc=
k]=3Doffline<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; blocks+=3D(&quot;$cur_b=
lock&quot;)<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; fi<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; done<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for cur_block in &quot;${candidates[@]}&quot=
;; do<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; [ &quot;${#blocks[@]}&quot; -ge &quot;$target&quot; ] &amp;&amp; break<=
br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; memory_is_offline &quot;$cur_block&quot; &amp;&amp; continue<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; memory_is_online &quot;$cur_block&quot; || continue<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if offline_memory_blocks cur_block 0 &amp;&gt;/dev/null; then<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ktap_print_msg &quot;Of=
flining $cur_block succeeded&quot;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; INITIAL_STATE[$cur_bloc=
k]=3Donline<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; blocks+=3D(&quot;$cur_b=
lock&quot;)<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; fi<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; done<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; [ &quot;${#blocks[@]}&quot; -gt 0 ]<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Can find_test_memory_blocks() exceed the default 45-second kselftest runner=
<br>
timeout when scanning online candidates?<br>
<br>
Adding mem-on-off-test.sh to TEST_PROGS without a settings file runs the<br=
>
script under kselftest's 45-second timeout, while each failed<br>
offline_memory() attempt in this loop can take 10 seconds if offline_pages(=
)<br>
is retrying page migration on a busy block.&nbsp; If five early candidates =
time<br>
out before $target blocks are collected, runner.sh kills the script with<br=
>
TIMEOUT instead of letting it complete or skip.<br>
<br>
&gt; +restore_memory_blocks()<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; local block ret=3D0<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for block in &quot;${test_memory[@]}&quot;; =
do<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if [ &quot;${INITIAL_STATE[$block]}&quot; =3D offline ]; then<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; memory_is_offline &quot=
;$block&quot; || offline_memory &quot;$block&quot; || ret=3D1<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; else<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; memory_is_online &quot;=
$block&quot; || online_memory &quot;$block&quot; kernel || ret=3D1<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; fi<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; done<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; return $ret<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Does restore_memory_blocks() place initially-Movable blocks into a kernel<b=
r>
zone and leave blocks onlined into ZONE_MOVABLE during the test in the wron=
g<br>
zone?<br>
<br>
find_test_memory_blocks() only records &quot;online&quot; in INITIAL_STATE =
rather than<br>
whether the block was originally in ZONE_MOVABLE or a kernel zone.&nbsp; Wh=
en<br>
restore_memory_blocks() runs at the end of the test, online_memory &quot;$b=
lock&quot;<br>
kernel writes online_kernel, forcing blocks that were originally in<br>
ZONE_MOVABLE into a kernel zone where unmovable allocations can prevent<br>
future offlining.&nbsp; Conversely, if cleanup() runs while an initially<br=
>
kernel-zone block is online in ZONE_MOVABLE, memory_is_online &quot;$block&=
quot;<br>
succeeds and leaves it in ZONE_MOVABLE.<br>
<br>
&gt; +cleanup()<br>
&gt;&nbsp; {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if [ -n &quot;$NOTIFIER_ERR_INJECT_DIR&quot;=
 ]; then<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; echo 0 &gt; &quot;$NOTIFIER_ERR_INJECT_DIR/actions/MEM_GOING_OFFLINE/er=
ror&quot; 2&gt;/dev/null<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; echo 0 &gt; &quot;$NOTIFIER_ERR_INJECT_DIR/actions/MEM_GOING_ONLINE/err=
or&quot; 2&gt;/dev/null<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; /sbin/modprobe -q -r memory-notifier-error-inject<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; fi<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; restore_memory_blocks &gt;/dev/null 2&gt;&am=
p;1<br>
&gt;&nbsp; }<br>
&gt;&nbsp; <br>
&gt; +ktap_print_header<br>
&gt; +prerequisite<br>
&gt; +find_test_memory_blocks test_memory<br>
&gt; +if [ &quot;${#test_memory[@]}&quot; -eq 0 ]; then<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ktap_skip_all &quot;unable to offline any me=
mory&quot;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; exit &quot;$KSFT_SKIP&quot;<br>
&gt; +fi<br>
&gt;&nbsp; <br>
&gt; +trap cleanup EXIT<br>
<br>
[Severity: Medium]<br>
Should trap cleanup EXIT be installed before prerequisite() and<br>
find_test_memory_blocks()?<br>
<br>
prerequisite() loads the memory-notifier-error-inject module via<br>
prepare_error_inject(), and find_test_memory_blocks() offlines up to<br>
MAX_BLOCKS memory blocks.&nbsp; If no blocks can be offlined and the script=
 exits<br>
with $KSFT_SKIP, cleanup() never runs and memory-notifier-error-inject is<b=
r>
left loaded; if the script is interrupted or times out during<br>
find_test_memory_blocks() after offlining some blocks, those blocks are lef=
t<br>
offline.<br>
<br>
&gt; +if [ -n &quot;$NOTIFIER_ERR_INJECT_DIR&quot; ]; then<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ktap_set_plan 7<br>
&gt; +else<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ktap_set_plan 3<br>
&gt; +fi<br>
&gt; +ktap_print_msg &quot;Test scope: ${#test_memory[@]} memory block(s)&q=
uot;<br>
&gt; +<br>
&gt; +ktap_test_result &quot;Online memory to ZONE_MOVABLE&quot; \<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; online_memory_blocks test_memory movable 0<b=
r>
&gt; +ktap_test_result &quot;Offline memory&quot; \<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; offline_memory_blocks test_memory 0<br>
&gt; +<br>
&gt; +if [ -n &quot;$NOTIFIER_ERR_INJECT_DIR&quot; ]; then<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; online_memory_blocks test_memory movable 0<b=
r>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; echo $ERR_INJECT_ERRNO &gt; &quot;$NOTIFIER_=
ERR_INJECT_DIR/actions/MEM_GOING_OFFLINE/error&quot;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; ktap_test_result &quot;Offline memory with e=
rror injection&quot; \<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; offline_memory_blocks test_memory 1<br>
<br>
[Severity: Low]<br>
What happens if the setup call to online_memory_blocks test_memory movable =
0<br>
fails before &quot;Offline memory with error injection&quot;?<br>
<br>
Its return value is not checked, so any block that failed to re-online stay=
s<br>
offline when offline_memory_blocks test_memory 1 runs; writing offline to a=
n<br>
already-offline block fails with -EINVAL without exercising the<br>
MEM_GOING_OFFLINE notifier, and offline_memory_blocks() then fails with the=
<br>
misleading message &quot;Memory block $block was offlined unexpectedly&quot=
;.<br>
<br>
-- <br>
Sashiko AI review =B7 <a href=3D"https://sashiko.dev/#/patchset/20261129211=
101.3568096-1-ramakrishna.katta@arm.com?part=3D1">
https://sashiko.dev/#/patchset/20261129211101.3568096-1-ramakrishna.katta@a=
rm.com?part=3D1</a><br>
</div>
</span></font></div>
IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose,
 or store or copy the information in any medium. Thank you.
</body>
</html>

--_000_AS8PR08MB6790F00C047FD832A39D1035F54A2AS8PR08MB6790eurp_--

