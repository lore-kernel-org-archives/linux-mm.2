Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C388D606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=QipRQWZ9
Received: by kanga.kvack.org (Postfix)
	id 5BE4F6B05B2; Tue, 15 Dec 2026 10:37:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5702C6B05B3; Tue, 15 Dec 2026 10:37:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 436E56B05B4; Tue, 15 Dec 2026 10:37:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D85236B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:37:20 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 571E380783
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:37:20 +0000 (UTC)
X-FDA: 85546621440.20.9E8C059
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013040.outbound.protection.outlook.com [40.107.159.40])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2BCB5C0007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:37:17 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=QipRQWZ9;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf22.hostedemail.com: domain of stefan.wiehler@nokia.com designates 40.107.159.40 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com;
	dmarc=pass (policy=reject) header.from=nokia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797349037;
	b=3kS4D+z1/xFkJ81SMZtEoyM9+ocsHk7JFxjELiWLMVSuDVOuR2zYQ+TJ68xYReVr07sfrZ
	JL1ftMCaUoWSOeLqWwyKsWYeM9Anxj1GoX4xc1EL/KwD9k5CCFGMSm8Z9M2XRx6lfs2qY0
	Qw860r/6llwbMEm1pxFnJlRJmpu8A44=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797349037;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=gz9/IvjrhMVFe20Bnmvoh2P2aeO2PEvt2QIOnN2FSOw=;
	b=4mCReHcGK2kPB59hmM1VXUxtYlvQcWY5vKBDh/bSeESZC5tlQSfZ2dJAslePAdJ9O1/SPA
	AcIuvWp585L7i/wZu7H/1vRMeN0YJ20AhR38A7X/7MXWU6C7bzWIzmAvo/eKWTpEV1LrGR
	6qIW1fGVUzsZv2FgmMW4eBKzdptsM+w=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=nokia.com header.s=selector1 header.b=QipRQWZ9;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf22.hostedemail.com: domain of stefan.wiehler@nokia.com designates 40.107.159.40 as permitted sender) smtp.mailfrom=stefan.wiehler@nokia.com;
	dmarc=pass (policy=reject) header.from=nokia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UTAirEzk7ENRBFwReT5fr8i/ZRc8VGOpWCPbwR4dkdngye40Om1l1MRHT+kFjKxAFfaBPua0UZ7LihLvVgMlOQjYUVC7B2QIqNDpRMSXfmInjQplSGzVEKujVtn94sO3F6d3Yz2cdJeICqHpJ3ZX7NYGVjMdBkb1xiBIKh98fStagEo/pDeZml0aw9uj/qjoFLsPJtZtSr0lo5StV/HTIq3r7IprADlEvFC3Hu9HlA/BlSiVbHuPDsR/jeDnPmkZrt3gRgVkDCv0O1N6NyBjs6hxgPMSqEa6f3YRxEATz4EJ7IEQQycq/gUrzEfNMdaYfTWevHTdjQyPR+s4rJbYDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gz9/IvjrhMVFe20Bnmvoh2P2aeO2PEvt2QIOnN2FSOw=;
 b=YEe4RNirK3iqImm+cekxeRlqkpq5RHp7bJlUbpc+1xK4Rmt8uNNqr/m+yMJO4WBAfkF7JUsgTX3J0V4dUYlqHOkssjHnBTA1dl8DeGbNrBTJwaFeZQA08a8wnblhDN/sa/N93/ssBYXEcCWTaDoDP5Gym2OUKw4WCcBfjSEGFhB2SfNqHPNFlKO177qKLipqEZKkt+sO/xOGCBnHZG3NYz49mmTm7lusyuk2oAsboR3EF6tT+Wj/WWtBdS5uJmoJeCXQTg1p5o0A1bsPh6maCRHUc+StxLzh8OEUG88mAPAntbx7XnJhDdqqcwCii0kWGJ2qc5PHxyYpIJwDagC7wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 131.228.2.30) smtp.rcpttodomain=arm.com smtp.mailfrom=nokia.com; dmarc=pass
 (p=reject sp=reject pct=100) action=none header.from=nokia.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gz9/IvjrhMVFe20Bnmvoh2P2aeO2PEvt2QIOnN2FSOw=;
 b=QipRQWZ9PmPHcDzYp9EomowaP2Lb93I3zFTZyaNVOhLoawiSH+/nD9e1sKfjH+Md4gNMgtvvc856BBi6vWxIXWUuKNUfFunTX+sKFbStp7ltFRoSe0Al4vWyRhseQe4IS/GHfqYD7SJWe1VwL/BwjDfFjjK/Beud37IaBS6pCmTcJaTR057cXw/7B9Y2qSrU+u1KaKoOgWQJWFGSu0tn8+EPHoagz4OlnK5LZuqXZ3MqIJlMKwckpyLPKD7G1cyneah0LxWpotP5qp3Cvu0muhCCExlgj5gi/TsD80i3ltXubMFnciyrFzSqWUafUC/tp7+e6U2cjVMVF5IwcZNLNg==
Received: from AM0PR05CA0007.eurprd05.prod.outlook.com (2603:10a6:208:136::28)
 by DB9PR07MB9621.eurprd07.prod.outlook.com (2603:10a6:10:305::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 15:37:07 +0000
Received: from AMS1EPF0000009A.eurprd02.prod.outlook.com
 (2603:10a6:208:136:cafe::79) by AM0PR05CA0007.outlook.office365.com
 (2603:10a6:208:136::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:37:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 131.228.2.30) smtp.mailfrom=nokia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nokia.com;
Received-SPF: Pass (protection.outlook.com: domain of nokia.com designates
 131.228.2.30 as permitted sender) receiver=protection.outlook.com;
 client-ip=131.228.2.30; helo=fihe01smtplvp01.emea.nsn-net.net; pr=C
Received: from fihe01smtplvp01.emea.nsn-net.net (131.228.2.30) by
 AMS1EPF0000009A.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 15:37:06 +0000
Received: from uleclfsdev02.linsee.dyn.nesc.nokia.net.net (uleclfsdev02.linsee.dyn.nesc.nokia.net [10.47.240.2])
	by fihe01smtplvp01.emea.nsn-net.net (Postfix) with ESMTP id 5C96C80000A6;
	Tue, 15 Dec 2026 17:37:06 +0200 (EET)
From: Stefan Wiehler <stefan.wiehler@nokia.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Patrick Wang <patrick.wang.shcn@gmail.com>
Cc: linux-mm@kvack.org,
	Stefan Wiehler <stefan.wiehler@nokia.com>
Subject: [PATCH v3] mm: kmemleak: Keep full physical address for OBJECT_PHYS objects
Date: Tue, 15 Dec 2026 16:32:56 +0100
Message-ID: <20261215153650.3108345-1-stefan.wiehler@nokia.com>
X-Mailer: git-send-email 2.42.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009A:EE_|DB9PR07MB9621:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: bbc9eab8-766d-4095-d338-08df5ac146a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|261009223027099003|6133799003|13003099007|18002099003|261028144727099003|261026121527099003|261102123227099003|261102130727099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XMTI9tEwNLghmHkkkz/BybZAePh8c8CoZA61fOZxT0dhfudIw6gy6bBI+A8SdxYqugg9PkXalPc1kr3wEhgmAZ+dDJTd4dLMvIHUXA9xKkNmo3DfIsWnEcfg2Uj6iUJLvcDOuIji+3zN3N8yaH+Id9ug4n+pYpF5OizWgtXlXAxSQR3u0HbdLuKBn62cyg3OKDQUBKIelwyo8KsWayE1R63hQr1dkwLL6kRX5OCB4FqcyKyA0QbUSakaHd2OV33NaruC29sYfT6PuUYWF63eJmCXFjzI6vAdba7p30li9wY2z7iUa/dACCNZM0fPwnID0Dst15ioE7uEavaCNk0ToB4J5bsexwtDWpvTALW8JR33Z2RB5OoEzNo/jmKQkOVOG88H/sMikA9Gzzd+I5ghsNMRxMsX1zHzvYHt9QFyNKwYL8460Gt/KXHkFcDHjnPz2MIP9jayk4kOCQRV9zfQb3S+hK61CHtpY8RQJ1zXKj4z6zBf68Js2ZGs4s5YVjMo/WnPTAfQQ3y1bALVZd8PJJN7dcJybGeAsKRBGap/14IzbwhyTYFdzuRZ9LWdGJu32XoxSZfPNTOx1foEtbNiwbhL2ZgkOneQj5Xb3DAqPkc8yt+JANvcLwS8FVUdAJ9SL3UR/cPOdLI0UcPVhMlRfKhOFF69x2JNBHeaYwbK2qQ=
X-Forefront-Antispam-Report:
	CIP:131.228.2.30;CTRY:FI;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:fihe01smtplvp01.emea.nsn-net.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(13003099007)(18002099003)(261028144727099003)(261026121527099003)(261102123227099003)(261102130727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	afGYYv8AU3l/yZsTz1H+6y3xN8+uMwO9F3k+8hrVOCu7YDgaQIKkHNKWsAMx6F0F7yvNPXj9S2oUPv32gl4FoZrdCHXwirmBIW1FvlQN+rj7d5RnY1e4VdDzL2GR94gUobudRUP9xaPIGJ3dIHyIfld6qQoTkjgqmd5cNVitITWS8UBiMUBOL0wo2MzKPrASGvHlcy4MDjhTzyoL+2vphkjb9r0H+3zpikUlpPNgWawj48heU5O1HAy8x2ShVA0UExVBfHSQILu4wLrVnED7gGF92MEghtSK1Tt1sjqgqt6LTssl4Qw2QtvX6CF11hbMIYzfq5UjC4PN8RuyjZObvImVdZmxbhBXXw0P8i9hL7J5X7CMzNWajJ54YMvNQBq1QUDEmvas2eO5fEYWBUcKCC9XaZgQ5+1Io2049cKdvjZ1cY7+tj7c0u3MuvVoxu5l
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:37:06.9116
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bbc9eab8-766d-4095-d338-08df5ac146a4
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=5d471751-9675-428d-917b-70f44f9630b0;Ip=[131.228.2.30];Helo=[fihe01smtplvp01.emea.nsn-net.net]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-AMS1EPF0000009A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR07MB9621
X-Rspam-User:
X-Rspamd-Queue-Id: 2BCB5C0007
X-Rspamd-Server: rspam03
X-Stat-Signature: hhhsozojr53sunwou8eor7x4m5mabhjh
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797349037-516860
X-HE-Meta: U2FsdGVkX183b2L5G2ftakNAGuHbUKgQbWaGy82gs+GKzo2FZKly101pPv2SkscbgKmH+aIVNylfZNYd/yyBD5zakcqAqURpMpKw21IkD5BDpKaTo1rwOqB2fSI74sYZ30oTn7YXMO8wR+3nrrG3zP0vbjzK5amFJjWyZpf0oJRQ4O5rLTprE7OHQdfnuxSY7515juGEn+djyN7XJAj+WhCSD7svoOYubN7ECb8WoiOBdqQHn3N52TaI4hTWz1x0Ayu5KQ42r1FBemlEB4Ki3StdrZOmB5PoGf/KgBFxAtHyX8Ga6Bw48sDfK1RA1x3Gikr9A83SQeWXoZCKXNxOmOgaLUnqTVJqi4ERk9DG38z2HgRSZJIxSd0H856xC4uT/tauAAnUNHIAwk04XjjKRGS2WYcCefRpqLApBQNoPhPcffv6vvv5yKAv3HYivS5FimJU5dwVdRyJByq7zcQYxVOEAOOS6pFu0DihpxWkRpnpiBUYvK7OVPy7NqjLAhHtZSFcPaCKsmugtMHicX7b4WVdjWomxswT9R9ZpDa6KgPj7uHQ8uGt58zfwDvoLIOSvJRXw98MnicRQ10kye/dMa+rskql5YZcMUoLfb2eem6otimVYKDqHBsRcz6k3EqsVY8jgItSmoPCsnECNFaIgfsuU2VPRvmFiO/KMXwdNlkKbWAQdrkAvaEMp1sUbgBnL8fS9MSVsy4nf7ylLUVQMWVomsFFqWxkvdWMwwQjyJgFDma8h2Wb5W6pAFfmrNTLP9NckCoqyRPqUU6uk6J4JVD4d5zK/pzHuYlJUjf0NMO038ztKV4X1stRzaKFVcWYVZVWtMxC2DUL4bqYsXffWBKbCNAQz3RWOpOC2CDAG66ZnvgdJqHbmod4H6JFuNkVWRQzoFjiVEZ/zrBawixHSRFYFESpViQ8Zn9ilbYG9oHbKZPWVvOEYhu1wtqpAowOooKUPsNk2CBpIUWy0+5
 vHVbU9C5
 yTtJa39xvo4OiNy7o9FdTDldAP2gMIn+/qqEagYanBmOFtnpL0AJB0Y7jv2/JrgDChM77yXT0A7YctKFtvzQj3aipKCqPbApIxIWefs5+enKv6NlvFKk5VySw26hThYVeNAFUN9xn6w7wdRq7nXU7SdT0le6OcXNu8zTCoVZ76U87lfE7duakV2iZvRID9paRtwwBZncWsyNNREpqV/X7zVB8sxX3LWKtwY8bPCY6hMJzlcmE42st4DZt6eTF/YZreY4YZou90AZ4JI5iR9HJ/vNUhqpMckSQJ00fTzkV82LvGtGUl7u/oCbOq9fYExehk73zjGW859x4s581BcnrAjLRdrHKO0FNDjWTY1nzm0lsIVQjIZ+3UWWKkkgI3e8BwlEFV1Fc2axwvzv8DDr9+liIkq6Kfl0rFnuyuWPq23BVGT4HAk7HlXl/netdBYVeBB1I599vuw9b35B9v/7GBW/C/eTNirKAyf7zDlLHPivsx7X6ENNUnZzZ4w6KKDo66oM7QkiG1jQLLOly8t0YamuabbqBc+lslAsEq8uV6mL0JMKUFN9ZidxFbnAuo5Bb5xWQiY/Hgwkaov08eg01LoGgLj5xS3kRQkPKZ5pNKg9hY3CDE1NQw8KTRNm25OAQ2UPrDyFUU2002NjZacPqd/3jAysSQzgYC6ejh70AW/DSL5baCR2XzCzqAEwNxoiylDV6lP6jQRq/GHY5ibu5QiXYE5Hho8z/ExPPprpf48ZXDBAjui6GT3f6vVSMFd8M9XqRHHEO8qAj/Sd9Y5J06G8Hsb86u2EK+crpAyWe/SwsDhwRYAb3zayfC6v6kheFkn863eEm886eBRAi4uryJCYVX4H8daso2wy6CH0Fdtu1GtGYDElORLB2nAYMmGJLVdOKpEns5MohL2zCp3fSzxk9Z/mTynXgqlfuWoLErixfoUm5hrfgox27gpAJdP3Xw0pV2k7VzKsxBOtSPjomx0EV1yHv
 Iy8qFMfQ
 aH+/Hz1WbSg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 32-bit kernels with CONFIG_ARM_LPAE, kmemleak_alloc_phys() and the
other *_phys() helpers pass a phys_addr_t, but kmemleak stored the
address in an unsigned long. Memory above 4GB therefore lost its upper
bits. At scan time the lowmem check then compared the truncated page
frame against min_low_pfn/max_low_pfn, painted the object black, and
skipped scanning it.

On our KeyStone II setup, the unflattened device tree lives in a
memblock above 4GB. Every pointer that only exists in that tree, such as
kobject names, property names and fwnode links created during
of_core_init(), was therefore reported as an unreferenced object.

Store object addresses as kmemleak_addr_t, which is a phys_addr_t, in
struct kmemleak_object, and carry them through the object tree, lookup,
create, delete, paint and scan paths. phys_addr_t is at least as wide as
unsigned long on every configuration, so virtual and per-CPU addresses
fit in it. On 32-bit kernels without a 64-bit phys_addr_t the tree
comparisons stay 32-bit. Virtual addresses are still untagged and cast to
unsigned long where they are dereferenced or printed.

Lookups reject virtual and per-CPU addresses above ULONG_MAX instead of
truncating them into a match with an unrelated object. The debugfs dump=
parser reads a u64 and only searches the trees whose address type can hold
the value, so OBJECT_PHYS objects above 4GB can be dumped.

Fixes: 0c24e061196c ("mm: kmemleak: add rbtree and store physical address for objects allocated with PA")
Signed-off-by: Stefan Wiehler <stefan.wiehler@nokia.com>
---
V2 -> V3: Drop union for typedef to avoid 64-bit comparisons on 32-bit
architectures
V1 -> V2: Add Fixes: tag, store pointer in union, update
dump_str_object_info() for 64-bit PAs

v1: https://patchwork.kernel.org/project/linux-mm/patch/20261203115429.2383861-1-stefan.wiehler@nokia.com/
v2: https://patchwork.kernel.org/project/linux-mm/patch/20261209184201.2577149-1-stefan.wiehler@nokia.com/
---
 mm/kmemleak.c | 152 ++++++++++++++++++++++++++++++++------------------
 1 file changed, 97 insertions(+), 55 deletions(-)

diff --git a/mm/kmemleak.c b/mm/kmemleak.c
index 20c0eb41c873..589b18656f2f 100644
--- a/mm/kmemleak.c
+++ b/mm/kmemleak.c
@@ -125,6 +125,15 @@ struct kmemleak_scan_area {
 #define KMEMLEAK_GREY	0
 #define KMEMLEAK_BLACK	-1
 
+/*
+ * Address type stored in kmemleak_object and used for object tree lookups.
+ * phys_addr_t is always at least as wide as unsigned long, so it can hold both
+ * virtual/per-CPU pointers and physical addresses (including >4GB on 32-bit
+ * kernels with 64-bit phys_addr_t) while keeping tree arithmetic 32-bit when
+ * physical addresses are 32-bit.
+ */
+typedef phys_addr_t kmemleak_addr_t;
+
 /*
  * Structure holding the metadata for each allocated memory block.
  * Modifications to such objects should be made while holding the
@@ -143,7 +152,7 @@ struct kmemleak_object {
 	/* object usage count; object freed when use_count == 0 */
 	atomic_t use_count;
 	unsigned int del_state;		/* deletion state */
-	unsigned long pointer;
+	kmemleak_addr_t pointer;
 	size_t size;
 	/* pass surplus references to this pointer */
 	unsigned long excess_ref;
@@ -305,14 +314,14 @@ static void warn_or_seq_hex_dump(struct seq_file *seq, int prefix_type,
 static void hex_dump_object(struct seq_file *seq,
 			    struct kmemleak_object *object)
 {
-	const u8 *ptr = (const u8 *)object->pointer;
+	const u8 *ptr = (const u8 *)(unsigned long)object->pointer;
 	size_t len;
 
 	if (WARN_ON_ONCE(object->flags & OBJECT_PHYS))
 		return;
 
 	if (object->flags & OBJECT_PERCPU)
-		ptr = (const u8 *)this_cpu_ptr((void __percpu *)object->pointer);
+		ptr = (const u8 *)this_cpu_ptr((void __percpu *)(unsigned long)object->pointer);
 
 	/* limit the number of lines to HEX_MAX_LINES */
 	len = min_t(size_t, object->size, HEX_MAX_LINES * HEX_ROW_SIZE);
@@ -382,9 +391,9 @@ static void __print_unreferenced(struct seq_file *seq,
 	unsigned int nr_entries;
 
 	nr_entries = stack_depot_fetch(object->trace_handle, &entries);
-	warn_or_seq_printf(seq, "unreferenced object%s 0x%08lx (size %zu):\n",
+	warn_or_seq_printf(seq, "unreferenced object%s 0x%08llx (size %zu):\n",
 			   __object_type_str(object),
-			   object->pointer, object->size);
+			   (unsigned long long)object->pointer, object->size);
 	warn_or_seq_printf(seq, "  comm \"%s\", pid %d, jiffies %lu\n",
 			   object->comm, object->pid, object->jiffies);
 	if (hex_dump)
@@ -410,8 +419,9 @@ static void print_unreferenced(struct seq_file *seq,
  */
 static void dump_object_info(struct kmemleak_object *object)
 {
-	pr_notice("Object%s 0x%08lx (size %zu):\n",
-		  __object_type_str(object), object->pointer, object->size);
+	pr_notice("Object%s 0x%08llx (size %zu):\n",
+		  __object_type_str(object),
+		  (unsigned long long)object->pointer, object->size);
 	pr_notice("  comm \"%s\", pid %d, jiffies %lu\n",
 		  object->comm, object->pid, object->jiffies);
 	pr_notice("  min_count = %d\n", object->min_count);
@@ -432,24 +442,43 @@ static struct rb_root *object_tree(unsigned long objflags)
 	return &object_tree_root;
 }
 
+/*
+ * Address used as the object-tree key. Physical addresses are kept whole so
+ * a 32-bit kernel with 64-bit phys_addr_t does not drop the upper bits.
+ * Virtual addresses are untagged.
+ */
+static kmemleak_addr_t object_tree_addr(kmemleak_addr_t ptr,
+					unsigned int objflags)
+{
+	if (objflags & OBJECT_PHYS)
+		return ptr;
+
+	return (unsigned long)kasan_reset_tag((void *)(unsigned long)ptr);
+}
+
 /*
  * Look-up a memory block metadata (kmemleak_object) in the object search
  * tree based on a pointer value. If alias is 0, only values pointing to the
  * beginning of the memory block are allowed. The kmemleak_lock must be held
  * when calling this function.
  */
-static struct kmemleak_object *__lookup_object(unsigned long ptr, int alias,
+static struct kmemleak_object *__lookup_object(kmemleak_addr_t ptr, int alias,
 					       unsigned int objflags)
 {
 	struct rb_node *rb = object_tree(objflags)->rb_node;
-	unsigned long untagged_ptr = (unsigned long)kasan_reset_tag((void *)ptr);
+	kmemleak_addr_t untagged_ptr;
+
+	if (!(objflags & OBJECT_PHYS) && ptr > ULONG_MAX)
+		return NULL;
+
+	untagged_ptr = object_tree_addr(ptr, objflags);
 
 	while (rb) {
 		struct kmemleak_object *object;
-		unsigned long untagged_objp;
+		kmemleak_addr_t untagged_objp;
 
 		object = rb_entry(rb, struct kmemleak_object, rb_node);
-		untagged_objp = (unsigned long)kasan_reset_tag((void *)object->pointer);
+		untagged_objp = object_tree_addr(object->pointer, objflags);
 
 		if (untagged_ptr < untagged_objp)
 			rb = object->rb_node.rb_left;
@@ -463,8 +492,8 @@ static struct kmemleak_object *__lookup_object(unsigned long ptr, int alias,
 			 * This is done to avoid deadlock.
 			 */
 			printk_deferred_enter();
-			kmemleak_warn("Found object by alias at 0x%08lx\n",
-				      ptr);
+			kmemleak_warn("Found object by alias at 0x%08llx\n",
+				      (unsigned long long)ptr);
 			dump_object_info(object);
 			printk_deferred_exit();
 			break;
@@ -592,7 +621,8 @@ static void put_object(struct kmemleak_object *object)
 /*
  * Look up an object in the object search tree and increase its use_count.
  */
-static struct kmemleak_object *__find_and_get_object(unsigned long ptr, int alias,
+static struct kmemleak_object *__find_and_get_object(kmemleak_addr_t ptr,
+						     int alias,
 						     unsigned int objflags)
 {
 	unsigned long flags;
@@ -629,7 +659,7 @@ static void __remove_object(struct kmemleak_object *object)
 	object->del_state |= DELSTATE_REMOVED;
 }
 
-static struct kmemleak_object *__find_and_remove_object(unsigned long ptr,
+static struct kmemleak_object *__find_and_remove_object(kmemleak_addr_t ptr,
 							int alias,
 							unsigned int objflags)
 {
@@ -647,7 +677,8 @@ static struct kmemleak_object *__find_and_remove_object(unsigned long ptr,
  * tree root and object_list. The returned object's use_count should be at
  * least 1, as initially set by create_object().
  */
-static struct kmemleak_object *find_and_remove_object(unsigned long ptr, int alias,
+static struct kmemleak_object *find_and_remove_object(kmemleak_addr_t ptr,
+						      int alias,
 						      unsigned int objflags)
 {
 	unsigned long flags;
@@ -725,40 +756,43 @@ static struct kmemleak_object *__alloc_object(gfp_t gfp)
 	return object;
 }
 
-static int __link_object(struct kmemleak_object *object, unsigned long ptr,
+static int __link_object(struct kmemleak_object *object, kmemleak_addr_t ptr,
 			 size_t size, int min_count, unsigned int objflags)
 {
-
+	kmemleak_addr_t untagged_ptr, untagged_objp;
 	struct kmemleak_object *parent;
 	struct rb_node **link, *rb_parent;
-	unsigned long untagged_ptr;
-	unsigned long untagged_objp;
 
 	object->flags = OBJECT_ALLOCATED | objflags;
 	object->pointer = ptr;
-	object->size = kfence_ksize((void *)ptr) ?: size;
+	object->size = (objflags & OBJECT_PHYS) ? size :
+		(kfence_ksize((void *)(unsigned long)ptr) ?: size);
 	object->min_count = min_count;
 	object->jiffies = jiffies;
 
-	untagged_ptr = (unsigned long)kasan_reset_tag((void *)ptr);
+	untagged_ptr = object_tree_addr(ptr, objflags);
 	/*
 	 * Only update min_addr and max_addr with object storing virtual
 	 * address. And update min_percpu_addr max_percpu_addr for per-CPU
 	 * objects.
 	 */
 	if (objflags & OBJECT_PERCPU) {
-		min_percpu_addr = min(min_percpu_addr, untagged_ptr);
-		max_percpu_addr = max(max_percpu_addr, untagged_ptr + size);
+		unsigned long addr = untagged_ptr;
+
+		min_percpu_addr = min(min_percpu_addr, addr);
+		max_percpu_addr = max(max_percpu_addr, addr + size);
 	} else if (!(objflags & OBJECT_PHYS)) {
-		min_addr = min(min_addr, untagged_ptr);
-		max_addr = max(max_addr, untagged_ptr + size);
+		unsigned long addr = untagged_ptr;
+
+		min_addr = min(min_addr, addr);
+		max_addr = max(max_addr, addr + size);
 	}
 	link = &object_tree(objflags)->rb_node;
 	rb_parent = NULL;
 	while (*link) {
 		rb_parent = *link;
 		parent = rb_entry(rb_parent, struct kmemleak_object, rb_node);
-		untagged_objp = (unsigned long)kasan_reset_tag((void *)parent->pointer);
+		untagged_objp = object_tree_addr(parent->pointer, objflags);
 		if (untagged_ptr + size <= untagged_objp)
 			link = &parent->rb_node.rb_left;
 		else if (untagged_objp + parent->size <= untagged_ptr)
@@ -769,8 +803,8 @@ static int __link_object(struct kmemleak_object *object, unsigned long ptr,
 			 * This is done to avoid deadlock.
 			 */
 			printk_deferred_enter();
-			kmemleak_stop("Cannot insert 0x%lx into the object search tree (overlaps existing)\n",
-				      ptr);
+			kmemleak_stop("Cannot insert 0x%llx into the object search tree (overlaps existing)\n",
+				      (unsigned long long)ptr);
 			/*
 			 * No need for parent->lock here since "parent" cannot
 			 * be freed while the kmemleak_lock is held.
@@ -791,7 +825,7 @@ static int __link_object(struct kmemleak_object *object, unsigned long ptr,
  * Create the metadata (struct kmemleak_object) corresponding to an allocated
  * memory block and add it to the object_list and object tree.
  */
-static void __create_object(unsigned long ptr, size_t size,
+static void __create_object(kmemleak_addr_t ptr, size_t size,
 				int min_count, gfp_t gfp, unsigned int objflags)
 {
 	struct kmemleak_object *object;
@@ -817,7 +851,7 @@ static void create_object(unsigned long ptr, size_t size,
 }
 
 /* Create kmemleak object which allocated with physical address. */
-static void create_object_phys(unsigned long ptr, size_t size,
+static void create_object_phys(phys_addr_t ptr, size_t size,
 			       int min_count, gfp_t gfp)
 {
 	__create_object(ptr, size, min_count, gfp, OBJECT_PHYS);
@@ -854,7 +888,7 @@ static void __delete_object(struct kmemleak_object *object)
  * Look up the metadata (struct kmemleak_object) corresponding to ptr and
  * delete it.
  */
-static void delete_object_full(unsigned long ptr, unsigned int objflags)
+static void delete_object_full(kmemleak_addr_t ptr, unsigned int objflags)
 {
 	struct kmemleak_object *object;
 
@@ -873,11 +907,12 @@ static void delete_object_full(unsigned long ptr, unsigned int objflags)
  * delete it. If the memory block is partially freed, the function may create
  * additional metadata for the remaining parts of the block.
  */
-static void delete_object_part(unsigned long ptr, size_t size,
+static void delete_object_part(kmemleak_addr_t ptr, size_t size,
 			       unsigned int objflags)
 {
 	struct kmemleak_object *object, *object_l, *object_r;
-	unsigned long start, end, flags;
+	kmemleak_addr_t start, end;
+	unsigned long flags;
 
 	object_l = __alloc_object(GFP_KERNEL);
 	if (!object_l)
@@ -914,8 +949,8 @@ static void delete_object_part(unsigned long ptr, size_t size,
 		__delete_object(object);
 	} else {
 #ifdef DEBUG
-		kmemleak_warn("Partially freeing unknown object at 0x%08lx (size %zu)\n",
-			      ptr, size);
+		kmemleak_warn("Partially freeing unknown object at 0x%08llx (size %zu)\n",
+			      (unsigned long long)ptr, size);
 #endif
 	}
 
@@ -942,7 +977,7 @@ static void paint_it(struct kmemleak_object *object, int color)
 	raw_spin_unlock_irqrestore(&object->lock, flags);
 }
 
-static void paint_ptr(unsigned long ptr, int color, unsigned int objflags)
+static void paint_ptr(kmemleak_addr_t ptr, int color, unsigned int objflags)
 {
 	struct kmemleak_object *object;
 
@@ -970,7 +1005,7 @@ static void make_gray_object(unsigned long ptr)
  * Mark the object as black-colored so that it is ignored from scans and
  * reporting.
  */
-static void make_black_object(unsigned long ptr, unsigned int objflags)
+static void make_black_object(kmemleak_addr_t ptr, unsigned int objflags)
 {
 	paint_ptr(ptr, KMEMLEAK_BLACK, objflags);
 }
@@ -1017,7 +1052,7 @@ static void add_scan_area(unsigned long ptr, size_t size, gfp_t gfp)
 	}
 
 	untagged_ptr = (unsigned long)kasan_reset_tag((void *)ptr);
-	untagged_objp = (unsigned long)kasan_reset_tag((void *)object->pointer);
+	untagged_objp = (unsigned long)kasan_reset_tag((void *)(unsigned long)object->pointer);
 
 	if (scan_area_cache)
 		area = kmem_cache_alloc_noprof(scan_area_cache,
@@ -1368,7 +1403,7 @@ void __ref kmemleak_alloc_phys(phys_addr_t phys, size_t size, gfp_t gfp)
 		 * Create object with OBJECT_PHYS flag and
 		 * assume min_count 0.
 		 */
-		create_object_phys((unsigned long)phys, size, 0, gfp);
+		create_object_phys(phys, size, 0, gfp);
 }
 EXPORT_SYMBOL(kmemleak_alloc_phys);
 
@@ -1384,7 +1419,7 @@ void __ref kmemleak_free_part_phys(phys_addr_t phys, size_t size)
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
 	if (kmemleak_enabled)
-		delete_object_part((unsigned long)phys, size, OBJECT_PHYS);
+		delete_object_part(phys, size, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_free_part_phys);
 
@@ -1398,7 +1433,7 @@ void __ref kmemleak_ignore_phys(phys_addr_t phys)
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
 	if (kmemleak_enabled)
-		make_black_object((unsigned long)phys, OBJECT_PHYS);
+		make_black_object(phys, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_ignore_phys);
 
@@ -1419,13 +1454,15 @@ static bool update_checksum(struct kmemleak_object *object)
 
 		object->checksum = 0;
 		for_each_possible_cpu(cpu) {
-			void *ptr = per_cpu_ptr((void __percpu *)object->pointer, cpu);
+			void *ptr = per_cpu_ptr((void __percpu *)(unsigned long)object->pointer,
+						 cpu);
 
 			object->checksum = crc32(object->checksum,
 						 kasan_reset_tag((void *)ptr), object->size);
 		}
 	} else {
-		object->checksum = crc32(0, kasan_reset_tag((void *)object->pointer), object->size);
+		object->checksum = crc32(0, kasan_reset_tag((void *)(unsigned long)object->pointer),
+					 object->size);
 	}
 	kasan_enable_current();
 	kcsan_enable_current();
@@ -1618,7 +1655,8 @@ static void scan_object(struct kmemleak_object *object)
 		unsigned int cpu;
 
 		for_each_possible_cpu(cpu) {
-			void *start = per_cpu_ptr((void __percpu *)object->pointer, cpu);
+			void *start = per_cpu_ptr((void __percpu *)(unsigned long)object->pointer,
+						  cpu);
 			void *end = start + object->size;
 
 			scan_block(start, end, object);
@@ -1632,8 +1670,8 @@ static void scan_object(struct kmemleak_object *object)
 	} else if (hlist_empty(&object->area_list) ||
 	    object->flags & OBJECT_FULL_SCAN) {
 		void *start = object->flags & OBJECT_PHYS ?
-				__va((phys_addr_t)object->pointer) :
-				(void *)object->pointer;
+				__va(object->pointer) :
+				(void *)(unsigned long)object->pointer;
 		void *end = start + object->size;
 		void *next;
 
@@ -1936,7 +1974,7 @@ static int __kmemleak_scan(bool full)
 		/* ignore objects outside lowmem (paint them black) */
 		if ((object->flags & OBJECT_PHYS) &&
 		   !(object->flags & OBJECT_NO_SCAN)) {
-			unsigned long phys = object->pointer;
+			phys_addr_t phys = object->pointer;
 
 			if (PHYS_PFN(phys) < min_low_pfn ||
 			    PHYS_PFN(phys + object->size) > max_low_pfn)
@@ -2310,7 +2348,7 @@ static int kmemleak_open(struct inode *inode, struct file *file)
 	return seq_open(file, &kmemleak_seq_ops);
 }
 
-static bool __dump_str_object_info(unsigned long addr, unsigned int objflags)
+static bool __dump_str_object_info(kmemleak_addr_t addr, unsigned int objflags)
 {
 	unsigned long flags;
 	struct kmemleak_object *object;
@@ -2330,18 +2368,22 @@ static bool __dump_str_object_info(unsigned long addr, unsigned int objflags)
 
 static int dump_str_object_info(const char *str)
 {
-	unsigned long addr;
 	bool found = false;
+	u64 addr;
 
-	if (kstrtoul(str, 0, &addr))
+	if (kstrtou64(str, 0, &addr))
 		return -EINVAL;
 
-	found |= __dump_str_object_info(addr, 0);
-	found |= __dump_str_object_info(addr, OBJECT_PHYS);
-	found |= __dump_str_object_info(addr, OBJECT_PERCPU);
+	if (addr <= ULONG_MAX) {
+		found |= __dump_str_object_info(addr, 0);
+		found |= __dump_str_object_info(addr, OBJECT_PERCPU);
+	}
+	if (addr <= PHYS_ADDR_MAX)
+		found |= __dump_str_object_info(addr, OBJECT_PHYS);
 
 	if (!found) {
-		pr_info("Unknown object at 0x%08lx\n", addr);
+		pr_info("Unknown object at 0x%08llx\n",
+			(unsigned long long)addr);
 		return -EINVAL;
 	}
 
-- 
2.42.0


