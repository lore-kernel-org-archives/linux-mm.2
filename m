Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B7AE606A6AE
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:48:37 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 4BBC86B00EF; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 46CF06B0628; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 389446B00EF; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 171826B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 88CCD12021E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:48:35 +0000 (UTC)
X-FDA: 85498416990.13.D475A34
Received: from lgeamrelo07.lge.com (lgeamrelo07.lge.com [156.147.51.103])
	by imf30.hostedemail.com (Postfix) with ESMTP id 635E98000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:48:32 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.103 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201314;
	b=CVmQRR0PhKD2HfM93qpKGeK7d10ZrhMBcShM8jsC7K+8mIAmtpwtYVpoVZqjSKyShjQuSt
	wepxzjXpG5aNRourIUsZ/5mEGRogub9KtofuyZSvzdi+V11wiVObHZDz4JzNU1fRx0Kh4g
	jSLdQRoMUBq9zznLXnnKK9v5TFVliI0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9crhTmTuBsLHCknSyHdUTm9llhiXuw1nW/CIFgsci54=;
	b=hmIw7pqBIAG8TPm6yqoyVcDVTrDu5T11I1xGqKou+0vH8WgtxBnYVYxqrXsEaNMqPrU3yT
	JAlbh/1uBUohqcO13Hg3opElGFpQuIhN8MFKEhgGM58bflSm+fvsRU4XgjTd7cZs0l/C6m
	gUJnwWH91AfcX9di6+WfKqHCam74S6o=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.103 as permitted sender) smtp.mailfrom=youngjun.park@lge.com;
	dmarc=pass (policy=none) header.from=lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330.lge.net) (10.177.112.156)
	by 156.147.51.103 with ESMTP; 2 Dec 2026 17:48:28 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
From: Youngjun Park <youngjun.park@lge.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	Lian <lianux.mm@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap priority
Date: Wed,  2 Dec 2026 17:48:24 +0900
Message-Id: <20261202084826.2131931-2-youngjun.park@lge.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202084826.2131931-1-youngjun.park@lge.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 635E98000F
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: x6rpqb9ze8xjyzc7xe3mztasma3y9uhu
X-HE-Tag: 1796201312-268745
X-HE-Meta: U2FsdGVkX1/KC8H2cHE0QEINgykeoZPk+hEgUrw0TN3lOsY2Y9JLQAPZVtf7ClFjOtnZ+NOzIBGHiZfQVZjEaqXSsv+mM/aCIgp8NqBkVIIvFV5QWQq/Vkt3dbQaRTFaHWWaZ07HmINBYHOgr7G0wEyJ9PPAu9Ytm8bsTbcyre+KxV9dH7n+b1Zc6/SXJP5zmpRmb789SNCJHeNh+lnUFevQiyzQD/xMgg0dmXb34Vd7dOLN7ipIv3il3TW0RIW6FFSwh/gopsL4gYo+gh646NDqOaqSZpJs+h3xQPibTDiUHLbsFm/64IhAAbHZHKNPzKrCEZf6ABvoXJMS76N/9vwRHWj455qidhhvJhuWyYPDDZIviXcMcqTyDHaSEn15iw2JE5psgVBKsax0UJK5W3j/dtscd+A61Suj1Z/gCPybzBtIhjOU8piHN8aYYyJA3G/98Yt8ThSKxQod6IFVdcol+O48R52rud7kEIGl/9mi+NhbS1c37c+DoLjzlbBLeHzf/VL2cgxQW+kQejsxgIH3IZ9MpnCzjemvkBgPVh14ak7lRcsF2+YyEh9ICMmBfRdid16+IfjoH/DZTuXq2ux8CVYYtnHODh1MW/2Et4jlz8GakuPJgISxWi8R1HmCNH7WcYjfGSRl3Bh68++SFdt5k0zBQ+krl9O3YVquXOfoQOTrlGcAqLo3mUbKHTnwtmu3h088vjJW5IRxsUyKAcKEAzjzlLahdeu+3H/3rfBDSAZ/Pt0sgjNvqcHTAFE5tPvA6V42s/M0OoyIA92blkJj/zTaSm+bp2+dUsmovkujEI4Tktn/MB7tjRNAQF5wB23F+F2HgrRiFSmOf4cbqhZ/d6/JyXf2I5okCmpYMGAKCmxXrKj41TiYhNGISIv1coF6dXlqljZJ8lxBfgzRSCGi25xyFUBc1vZHVTLkd41fvN939gD41Y1S5rp9hjXlmfMRM44aYI7F4Y+We34
 437SR5NG
 2HeZr6BCI01no6OMKbwRSrhoy5Hsa3UstJz3LizZoYaWN5X+8i4NGRCPCJUfDzauFIgtC+ib5ZPdxD2laxOwrwMrZP123qdrbjcLvX07gLmfFw/mN5dyGw3PG6RNeVqn9rp6nEZwi2Ii3u9OdwP/j8d59JqpOOVXMb8WUTvF9dwUBk6K5AyMIiDTWMvVlT/Y+SNKijDWzohPTp8BARkT+Y84E9iB4IDuAk4sf1UE1O4ISBqistm+KU+rDqtAZj7aZzj2KLMKAG1WfZEGuwZMDJlEUZlcQLN3EBOZVaMN/W/vguvvjOrcoLOeKnCIqiDGQhijZOC+UgnHVwcE3CfMuuudN4ypgMMlEJXSyBuqgZ7juh4A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per-cgroup swap device selection needs a notion of swap tier. Devices of
one priority are used round-robin and different priorities are strictly
ordered, so a priority already works as a tier. Add swap_tier() and
SWAP_TIER_MAX (no limit) to say so in code, instead of adding a separate
tier structure.

No functional change.

Suggested-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Youngjun Park <youngjun.park@lge.com>
---
 mm/swapfile.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index d59fa8220862..95928d9f85da 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1427,6 +1427,18 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 	return true;
 }
 
+/*
+ * A swap tier is a swap priority: devices of the same priority are used
+ * round-robin and different priorities are strictly ordered.
+ * SWAP_TIER_MAX means no tier limit.
+ */
+#define SWAP_TIER_MAX	SHRT_MAX
+
+static inline short swap_tier(struct swap_info_struct *si)
+{
+	return si->prio;
+}
+
 /*
  * Fast path try to get swap entries with specified order from current
  * CPU's swap entry pool (a cluster).
-- 
2.34.1


