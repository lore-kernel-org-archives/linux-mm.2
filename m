Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E795606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=uUsEzkxA
Received: by kanga.kvack.org (Postfix)
	id 273136B05CA; Sun, 20 Dec 2026 14:40:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2243D6B05CB; Sun, 20 Dec 2026 14:40:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 113B96B05CC; Sun, 20 Dec 2026 14:40:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9D78F6B05CA
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:40:25 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0DFF58126F
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:40:25 +0000 (UTC)
X-FDA: 85565378010.07.A94540E
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013019.outbound.protection.outlook.com [40.93.201.19])
	by imf02.hostedemail.com (Postfix) with ESMTP id E90F580003
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:40:21 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=uUsEzkxA;
	spf=pass (imf02.hostedemail.com: domain of leonro@nvidia.com designates 40.93.201.19 as permitted sender) smtp.mailfrom=leonro@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797795622;
	b=KBTT1N/uyK4q3i3KtLQUf7eLeEiyM8SSR3sDGciV8xIr/6CPim4X/5vpg+CoBtKfzcL+wF
	iPtggijc9wGEa40ztPUjgqEQ833F7k2aA7Q1w0vfged/uxAUBqzcok/HTks5g+ZkrO5x/V
	TAc0VEXUfCd9wKwovgbnjkcgb3QSK28=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795622;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j8Q7h+5NL6xGnUErvdiGBZuKAg5eH2hjVdPDt4+A1Lk=;
	b=v4LM/4tzAhcTL8vh/yPUVsXcbvdyuCTcTRBrPFbDnjjIg6g5pFqI6KYD2o2AwFhqYUKvMv
	N5Z+Ia+/idsWuJH1sb+EO+gzXRQq7UgXJCDZV0Uf3s3EFpMRfh4nFACZUF9cwFgmBVm2c1
	9njLvRilKhdP+x6NpQ6/xmgZzA9rw00=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=uUsEzkxA;
	spf=pass (imf02.hostedemail.com: domain of leonro@nvidia.com designates 40.93.201.19 as permitted sender) smtp.mailfrom=leonro@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=To/8ewWUZpvjDx3+z5GwC0oh7NgNFimieKbSsHN0g3toIvjhxazE9erZOhCWErG9TXSewJ9gNTwGNkARcrlWV7DTeJV6QwVT822KdNNppKSsYrtdOeUKyWAKmHDCNsT4m+XI3ZmbzlNmVsCGW32Wa3GpYaL2ksZCCBF4FAwyQ9ltxGfKhhzfnxQQyVqQt/zWR5B5thQ4kL65YAKIT0m3w8HsW8czTDTF9vlx4NMuGqhSRg8jRFjJ4d/i4Psk/fBVmvNy531v282VF3sLoOal0IreP0rdpQtKEfZNni4sGWNFyrXclooZ1HwyR9PEwUiLEN/waMHsUINzQSf4EoAtQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j8Q7h+5NL6xGnUErvdiGBZuKAg5eH2hjVdPDt4+A1Lk=;
 b=EyMo4FUe1xA5h+n+x7P7r4ZtEX/8bsQmvuedaCJiVWvZAHcdh0vNnTavJJX3H8QMZfYzAOfhmH4YWLRNwsoeRX0JU5Utl6v5KASipD2X20iiF+dFGg1aMHv9nuzvYTO9dAia+430Et7RIsrC7zVR4X/KjVpxt1IsmFh0NvkLiU+y7+pFLhYz05h0FnvEmX6sYcUuy9ixsNsmB8PKqtCXncXdwRRBsSTgkz56tgqNwXX+Hnn7MV1mhNPxEktZIcDeCYG7HnN1KT1AbHhMsVUTC9wkGrQwePCsXhpYlSOcLQN6i13nEHB5F8deLYv0aLn+rThawEODRmsvpqdNkz0+Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=intel.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j8Q7h+5NL6xGnUErvdiGBZuKAg5eH2hjVdPDt4+A1Lk=;
 b=uUsEzkxAv0Ji515tCJEjJAdGEMta68xzIOck4UKaBDMXASa4UVyU3yWvJuGHdbsN9/wxh4SeR7sHbUkTu1CyDbMf5vEd8RQxS9Sn+aYXmiBMMqITzQEakfDTo7kqHqrsBomz7v+upVhet3RDR3YNRPFAEUzrsywUf0u+9HxY34h+r99K3YrnGfRRhqLI4j5TmrHqttF2hVsr8FP/1ZV5K4wzE9cVNEwWpbvs6jqEb4+cvLQYTI9K41snYelBu0T3oha+WKsIAtW/M4YQfdmKaKrORzL/QJHzW0qHJ8w+hjhioA+fCO4wfMibPghO2+Ip+ihElkqtkQyiIcVnSvWS5Q==
Received: from BN9PR03CA0140.namprd03.prod.outlook.com (2603:10b6:408:fe::25)
 by CH3PR12MB8259.namprd12.prod.outlook.com (2603:10b6:610:124::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Sun, 20 Dec
 2026 19:40:15 +0000
Received: from BN3PEPF00022BCC.namprd03.prod.outlook.com
 (2603:10b6:408:fe:cafe::56) by BN9PR03CA0140.outlook.office365.com
 (2603:10b6:408:fe::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sun,
 20 Dec 2026 19:40:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BN3PEPF00022BCC.mail.protection.outlook.com (10.167.248.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 20 Dec 2026 19:40:15 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 11:40:06 -0800
Received: from localhost (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 20 Dec
 2026 11:40:05 -0800
Date: Sun, 20 Dec 2026 21:40:02 +0200
From: Leon Romanovsky <leonro@nvidia.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <linux-pci@vger.kernel.org>,
	<iommu@lists.linux.dev>, <linux-block@vger.kernel.org>, <linux-mm@kvack.org>,
	<thomas.hellstrom@linux.intel.com>, <rodrigo.vivi@intel.com>,
	<alan.previn.teres.alexis@intel.com>, <fei.yang@intel.com>,
	<anoop.c.vijay@intel.com>, <riana.tauro@intel.com>,
	<matthew.d.roper@intel.com>, <matthew.brost@intel.com>,
	<logang@deltatee.com>, <jgg@ziepe.ca>, <lukas@wunner.de>,
	<m.szyprowski@samsung.com>, <robin.murphy@arm.com>
Subject: Re: [PATCH 4/4] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
Message-ID: <20261220194002.GJ21659@unreal>
References: <20261218214701.316110-6-stuart.summers@intel.com>
 <20261218214701.316110-10-stuart.summers@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261218214701.316110-10-stuart.summers@intel.com>
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCC:EE_|CH3PR12MB8259:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a1e64eb-d845-415f-7eaa-08df5ed1122a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|82310400026|36860700016|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261021123027099003|261021135927099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|56012099006|4143699003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	koIoXB2xRAv6eiZp2oLCD/fMIiRgQIMGeLtxzgU9rnbzS2IUSmpAsowhwDuHfPvxsv1dMBJ6Knf4JF1eSsp80ZLVJo2coenLjJVLG3802oerWqlX/kFiglk++Fvi/lwUXTEOuuK9qPhpSDaQ2gExT/ObBc98JIeXBF1JQn+Kgli+8C0bJcf7oIsRxD40r0D2Qt0P8xLuB/WzBvwMmdF4ZSd2pwjE+GeqYrjAio5HSKk4R016OOIU8zEKrlQ8ytTqjilLBPet1BWGrwFLujsuxjDA8aNdGd4Yni2TNhDb424U6OiRRD/pmqzJhH5UQI07r9oNdq94d1t3eA/cINznadOIXJ8NO8YgO0tOEUu4NBcv0nKvS8qpHriZXzkV7r0BFFZ77LKCai/XW3zTknkxe1Ioih5VV0Z377ZrJG9OUSv80nigv88GRJ+/lR5Im4jJKQ7ipOrrGAN+P9HR3PqBxGJ0IlUavcrili41cyfrk2bIB9c8nH92vf7hbFSaVKf0mqXiG4DEv+2CwiSLMPtqV8Oig+0yCtpXFnrYk6hCgUzzNOz7PYvIYF9sS0wO1UEOrlXxv+gOV88gnatJO0t1+rBt9SvC56+jb7Jut4BWey9NVY88+lQtx/FY58KDd6tc1XuU3klR96cc/rdi63XkW65ELqoToX9Bs/rvkxWmxm/NbysKHS+RB3VHsNEVP1e1kG7ZtRO2Fy9w/pFdmsvLJw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(82310400026)(36860700016)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261021135927099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(4143699003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vj2qs3TMz3Tupfl3HXZSbp8lu38YCzYH9s6DGhNoy1V4EVgbOJ0bjMWwDu9PdQgjwB7O6XTtEfxfWwtM5FgHzA9h9jfPKyyUjGWusiPwcIYp82rf/QMTQYeI3Q0Zu9Cdp6wppW4zKN1a7JPSt+vN7ChzIOUVBCKx2tDkBufk4ZqcPjvJmx4AdG2lOjLGHJPtGl2ljtTozmAAfBUGs6WbuJeZbKZ17N7dJbTgPFfOGCpWal2iz5RAdW9LHlCN9G7Ic3TsniWE2f6lPGrqPGDtqnTciF32IEovTt4EjUu56b4gWcUnGze1V+pZHKUyNX9CxflBzDjpMVgNDUdD4t2BCjgl31C9gyvjf67TRjfJmKfF8ARhfws1qenCwbDuHN2WqLIanHKSTi/3r2JYX2Ot8HL0hZmWS4WBh8ABiqt3S4AFiDRUusSxtVZm7RIyLsYw
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 19:40:15.4097
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a1e64eb-d845-415f-7eaa-08df5ed1122a
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BCC.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8259
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E90F580003
X-Stat-Signature: f397o81arim36dortd867ctoaqgh46sn
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797795621-369563
X-HE-Meta: U2FsdGVkX1+Q5KLU9Eo6CFuHOfvCUBbamLafwe4jognPrfLoHF4XYHZbrqsWRinSOJ8VNXboBwHfjbz03kXs3l2cP8q0L8LX7bbKOEqVp2GRHMWrTGeZcOjJAQheOWgLu9qIU9HDciLmXzyAOoUqVWzqjgeD+uvI+5zfVQ7t+Lwyj0nJB0aLrVhQpnsiUOLyH+5aK6SszB8MAzd15fDZ5N4w+pYxp3EMUE2NvxjnnDKLNNRMgZfErTQGncwT7Sf6G/CmAmsfJnoZFgBGrrF9JZIZN25q05xGz3vFyN2/1t59v+ZX5B3pl2xzOYB8bU1l10Aoq56l2WQQeyqfjlrn1GW87aIh0qZMlB7nY09Xpv4cHH9kimHvgmF2zgybVkGOpIRzCZyKV/PCmoTZe0q5MHqXMXSIIZ63WXQVxFSFPq3IcekzadcBLt580DScaWe++WmNf7YNZi+bD6GYnIumTheWW51RsMkZCCqaBWUc2lA4dohCH8/HQxzfku/sWy4zt/msOcFnOut0hwRe6+FYa3opUNVjneZSaQK+S6eAl2NpPK8N4zDrwYQX6/pKHJYAtf7h45Z606aCBVYdWTT03ZG0LfCeRmtVV7iFZITGnfjwsypqYDf23QMwO6qHipmV1kG178JW0QX2dCpWlWkr4+WKlGHLrcXDauN5zQuhiqANOGb0iJadbXmKdpCTylbUJMp7CKen8jWu/mKp1TNH7RrucxRSj+l/9PUAjVZERoXrCFJzq/OkVfrwO0edZMPzOQ6+1aVEDg0DRN1ZmYoKo6Ys92Tc3dUQ6hUkcwBvzMcvBZdnjPanUkDCVUJLv9T6fe932nnhnibunjAxjjLr41mCigZONDMsOWQvo6Yu+ukrJX3vU6NlswO8CynGy81VhJv3qIcT3TsvuPgpgmwUKZR/ezKvm9DCcVV4kAaBZE4B2sbRVwDRESei6fZ5U3i8VlhrFIJ+TqAyshVjGIE
 013pvOCH
 npkFBcwxBX+dRcc3ZtK+Rm5mMHXpOFWbH0KS+JMQteXrKGmXK3L8C2j7Kp+IpeKx8vIPkoedQkaLXzY1l6SCoNtRKHYFFZXuoBAXREfphvIPtNRar+7gnj39gLGgTDNqfpr1luiCFogc02fwuQNm7tzjmu/RgGGU1yvGVRz6GiYoRGbyweA52qZlzeG4++47eoTrX38a58Xh+BkpK6py3AqUGyzqMlneutuh95xRemZ7pA4bbI2RPtylDia06bgcL6XfDvLk/tVsSpRliXPa3feGve8VEVQVV+YXe7Vq+zp2ozNQ6Vki9VLFilQRBwoDYAqbSFehP7YPI54gZjRJE6Xb/IngzWwtlBoV/lP3mEnyCe+0MrfDQTsjIGa14z/0VgEr6tlbNGQnwSegVO+Lpl7OcjSSEpoKn861YJJ5jHCMTvmRXMKx24U96e7kvIOui6rXdK3bDlIouEkYP49MjZQcaAPrnRjvmCON6meLE17j4VvyikmVWfZC/kQZPg5B+Ki05qnsATzTbu7+4Vt9cZ3ba/hhcRbb6YOnCODcVjwzoFYK/8bu77XkPEauZdHSyU5AxuNrCmX3IcNW/nqqbC0l9EohuZ4PkOQNi0qU+z6SqzWjXWcC/DM2k0d10Tyya+gTpLwT/LigDRU1jk2F+/Wze3DCtcH6WqPKVQ0pH/UblcGbt1eZuOSFr3dilaTrqWnrD56Ef89aUv95diivPROUODb4aSy3vHzOYNBbsVFNYp+xmmAdIUyFNRcnZNTY0mg+vOCh0OERI7j+4cFKor7q8+P+XnoSJ6mRUNsPnwcijgT6UKYb1K5M+Fw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 09:47:05PM +0000, Stuart Summers wrote:
> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
> with no IOVA allocation or dma_capable() check. A client with a DMA mask
> narrower than the provider's BAR bus address is handed an address it cannot
> reach, and silently truncates it.
> 
> Return PCI_P2PDMA_MAP_NOT_SUPPORTED if the client can't support the address width
> requested.
> 
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> ---
> v2:
>  - Move the calculation up to pci_p2pdma_map_type() to prevent clients
>    from attempting to map.
>  - Drop bus_dma_limit check.
> ---
>  drivers/pci/p2pdma.c       | 11 ++++++++++-
>  include/linux/pci-p2pdma.h |  2 ++
>  2 files changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
> index 9e6e22542a92..a6558bbaef73 100644
> --- a/drivers/pci/p2pdma.c
> +++ b/drivers/pci/p2pdma.c
> @@ -286,6 +286,8 @@ int pcim_p2pdma_init(struct pci_dev *pdev)
>  		p2p->mem[i].owner = &pdev->dev;
>  		p2p->mem[i].bus_offset =
>  			pci_bus_address(pdev, i) - pci_resource_start(pdev, i);
> +		p2p->mem[i].bus_end =
> +			pci_resource_end(pdev, i) + p2p->mem[i].bus_offset;

Doesn't pci_resource_end() return the end of the bus address range?

>  	}
>  
>  	ret = devm_add_action_or_reset(&pdev->dev, pci_p2pdma_release, pdev);
> @@ -1149,7 +1151,14 @@ enum pci_p2pdma_map_type pci_p2pdma_map_type(struct p2pdma_provider *provider,
>  	rcu_read_unlock();
>  
>  	if (type == PCI_P2PDMA_MAP_UNKNOWN)
> -		return calc_map_type_and_dist(pdev, client, &dist, true);
> +		type = calc_map_type_and_dist(pdev, client, &dist, true);
> +
> +	if (type == PCI_P2PDMA_MAP_BUS_ADDR &&
> +	    provider->bus_end > dma_get_mask(dev)) {
> +		pci_dbg(client, "cannot reach P2PDMA bus address %#llx of %s within its DMA mask\n",
> +			provider->bus_end, pci_name(pdev));
> +		return PCI_P2PDMA_MAP_NOT_SUPPORTED;

Why don't we return PCI_P2PDMA_MAP_THRU_HOST_BRIDGE here?

Additionally, this rejects the entire connection regardless of the actual
addresses in use. This applies even to the simplest case, where both peers
want to connect to the visible physical address, which is reachable from both
devices.

Thanks

> +	}
>  
>  	return type;
>  }
> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
> index 873de20a2247..58f2d1ce936e 100644
> --- a/include/linux/pci-p2pdma.h
> +++ b/include/linux/pci-p2pdma.h
> @@ -22,10 +22,12 @@ struct scatterlist;
>   * A p2pdma provider is a range of MMIO address space available to the CPU.
>   * @owner: Device to which this provider belongs.
>   * @bus_offset: Bus offset for p2p communication.
> + * @bus_end: Last bus address of the BAR backing this provider.
>   */
>  struct p2pdma_provider {
>  	struct device *owner;
>  	u64 bus_offset;
> +	u64 bus_end;
>  };
>  
>  enum pci_p2pdma_map_type {
> -- 
> 2.43.0
> 
> 

