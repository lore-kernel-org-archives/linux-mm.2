Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 328AD606A336
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:48:51 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 227276B05DC; Wed,  2 Dec 2026 03:48:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 111636B0628; Wed,  2 Dec 2026 03:48:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF24F6B062D; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 79BFD6B0628
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:48:36 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C5E3A14021E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:48:35 +0000 (UTC)
X-FDA: 85498416990.17.B9DB8D7
Received: from lgeamrelo07.lge.com (lgeamrelo07.lge.com [156.147.51.103])
	by imf06.hostedemail.com (Postfix) with ESMTP id 20CBD180009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:48:32 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lge.com;
	spf=pass (imf06.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.103 as permitted sender) smtp.mailfrom=youngjun.park@lge.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201314;
	b=ICfFXG0fEiZvF47LSLpa057V5u5NBcAGlznNpzINXcwWD2pjMpZBFwwHq4W3xyeKp+2GSM
	qRhKm3708Ds8fckr2VYBU2yYUWOuvFcsBi3XuMymJCcQ7tZ2MdyRDENdtm9091l3Yi9eZ0
	RTihoSHqMe+Ob5AT7qjPFD1qUXZat3c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201314;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=i4JTu0YnlAibI2/elNiz/zd4H9e1qBJlGViIyCn6jTQ=;
	b=I8LBAQCewGM5BinZsWYOtSzgE66OumSzaEzdHdgmUEGtmWC5NoSjOh9LfT+DwU17634PmX
	qSaY2bqk5zfG97LgbXLPk3zMdszQqzBgrjZFh7MKDyjR4OvQ1F0bRHnD/cT2sXhB10hxy2
	U+qFpRZdIua2R1LhzIVa0vySWNEWiQM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lge.com;
	spf=pass (imf06.hostedemail.com: domain of youngjun.park@lge.com designates 156.147.51.103 as permitted sender) smtp.mailfrom=youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330.lge.net) (10.177.112.156)
	by 156.147.51.103 with ESMTP; 2 Dec 2026 17:48:30 +0900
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
Subject: [PATCH v12 2/3] mm: swap: skip swap tiers above the memcg max tier
Date: Wed,  2 Dec 2026 17:48:25 +0900
Message-Id: <20261202084826.2131931-3-youngjun.park@lge.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202084826.2131931-1-youngjun.park@lge.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 20CBD180009
X-Stat-Signature: pg4nyk8wqoyg3kh3yyk8expyx7ur8cep
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796201312-814064
X-HE-Meta: U2FsdGVkX18RqM1/oXRm06sh27iAtTB4KQTTot82rHQ6Xjne6oJfg4fLlakhxXXvgEBv0nmjSUore8dTAvloEoaqP9j0dCT8Tqbt88YIClzf1kQzsNG8CvRuXhs55i13rHjqqentVWdApYT50rGfa/c39SKFbktmOdAAKEQtSngMrhfF6jzFoQzPCk2cEnOx4xEhhpeU/qESRwX3nsvWh2s9BsmA8gJj823wZp3IKyfXn2AqcwQV0/4j+5XhFbhos12tAmD7rpitXmtRFwhEuEc607HC7x1R/s/yw/tdjJCfPDYd2PSaKolnxqDChhHRbYegwP4W+cVTrVHGBYDhPey/Z8tQUqDsa0jRg1mEyUe4egplnORXSwwIxe3XU7uSGsfdP6zMWJm04OROZQ7tlaEpj53upWoTbf4Bg2Nzqb0j7U+66MNZHezVWxSehccY9U8Y2PG8OgQZmHHACnMKKXk24JrrzQf+4tnuCD1FhgsFin+LgdgzhRUuyX7O8bTR7EaHIsMvB6dYDb7dmnfoThxBBqKKUGzTFfr2t3GC46Ruv1YejSYo1StnbQ+c4+zQFLnVYqnC6Ao/tLbM5FmXPBtdnFsrHdGzt2HSAWRU76ROVRdOieZ42txucCG/2yW7VPpMrUYnHou9CIUsCxgHwAKvscgv3Fg++Mw2LL+GL64Ul8g/80isxEGLjGIoStgGVT8OePScQ7p/JTKFVYDOea8tIVchN4L/PKL+vkCg07tPIKGLeqnfLAH+7VjiOy4qZkPgXYYNQBS38IKvD379oAkOk8J1ptd0lNHBXWi6vNO/qR7AJyxIaP+9PKbPQWgPMNmGz+bdh5UAHw1ign4wbo1oktjlAQVp28oz6Rm5Bo0qaV97JXFRkzVhRCEfqGPc0xDCCMakddLPMMvwoa1E0hEYTuos+LMgqdrmgdZLnIBP+E0P3cTbk/WBv7YDFB+CUqoikqi6M3KgFtjgCEG
 WAIy87HU
 TUq2E2gfKO2uNBstQUSO2TmVua6qQBXXMINoukfEbQZ1fhivJQN4dP7vnEFVE3tRvW+O0Np5l5HmfQ2Ug5VAKD3CrHCDhQw5+uYOr0ZfmwV7/X6DWhygSvXoaUlSovMly2nsaVHwc2sxpX7QNgz3+90UPwauIXRFc/HZG5yU/cUWxXgCE3ctQXtLwCIeikwMKUdl+fvJ/YTt+kcQvlvz2XTCCG/mtOINZV+3Pqy8PpHIL3E08Tr1vniMqPhvYCtfiuw97hQ6l031+Z7rHILWi5bVN6G94U7MNeo6ec3HCa8O0xIE4l2HCIQ/6y1kV5Sx6SYVXOIchyXgGAmI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To allow per-cgroup swap device selection, make the allocation paths
skip swap tiers above a per-memcg maximum. The per-CPU cached cluster is
shared by all memcgs, so the fast path is skipped for a memcg with a
limit.

No limit can be set yet, so there is no functional change. The next
patch adds the interface to set it.

Signed-off-by: Youngjun Park <youngjun.park@lge.com>
---
 mm/swapfile.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 95928d9f85da..d30ee41f8217 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1439,6 +1439,15 @@ static inline short swap_tier(struct swap_info_struct *si)
 	return si->prio;
 }
 
+/*
+ * Highest swap tier the memcg of @folio may allocate from. No limit
+ * can be set yet.
+ */
+static inline short swap_memcg_max_tier(struct folio *folio)
+{
+	return SWAP_TIER_MAX;
+}
+
 /*
  * Fast path try to get swap entries with specified order from current
  * CPU's swap entry pool (a cluster).
@@ -1456,7 +1465,12 @@ static bool swap_alloc_fast(struct folio *folio)
 	 */
 	si = this_cpu_read(percpu_swap_cluster.si[order]);
 	offset = this_cpu_read(percpu_swap_cluster.offset[order]);
-	if (!si || !offset || !get_swap_device_info(si))
+	if (!si || !offset)
+		return false;
+	/* The per-CPU cluster is shared by all memcgs, so skip it if limited. */
+	if (swap_memcg_max_tier(folio) != SWAP_TIER_MAX)
+		return false;
+	if (!get_swap_device_info(si))
 		return false;
 
 	ci = swap_cluster_lock(si, offset);
@@ -1476,10 +1490,14 @@ static bool swap_alloc_fast(struct folio *folio)
 static void swap_alloc_slow(struct folio *folio)
 {
 	struct swap_info_struct *si, *next;
+	short max = swap_memcg_max_tier(folio);
 
 	spin_lock(&swap_avail_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
+		/* Skip tiers above the memcg limit. */
+		if (swap_tier(si) > max)
+			continue;
 		/* Rotate the device and switch to a new cluster */
 		plist_requeue(&si->avail_list, &swap_avail_head);
 		spin_unlock(&swap_avail_lock);
-- 
2.34.1


