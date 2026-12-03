Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2CEA60A262C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLudaV/M
Received: by kanga.kvack.org (Postfix)
	id 881306B05C9; Thu,  3 Dec 2026 12:03:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 858476B05CC; Thu,  3 Dec 2026 12:03:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7479D6B05CD; Thu,  3 Dec 2026 12:03:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 44B4B6B05C9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:26 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 792D81607D2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
X-FDA: 85503292770.08.8EA0A9D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 541D540016
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:23 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="VLudaV/M";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317403;
	b=FWjyXdOOFyB/6fUnIePSdtnOkeGrEcKJU59uYMq4sQ2VoKVA/LcWjTCj1nHydorH8cCPpn
	8fT1u5YAUcOGNf2OmNpxTH7ZeOHVz4heOHF2PBb1AZadEMtSutxTFm6xb787nP827BmPl5
	dOCn+9SGjYxSWJFOWJ8b5RK6qlY3PwA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317403;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1TGHrACXRJ203r0vafcFROhADwvYPcATEa0mE2Zt5Rs=;
	b=nlRi2B/xqRDi+7Y4+ww/iH+AKyf8NMTo+4qfSZy34zfZaU+9jZPah1FUq16EZ2k9954F+t
	e4G5+RZKovjrE6UZbZWkl1/AVGUM6FiI7g82hQXpkkZ7rIW7/1EDgaV5S+GaoGYCdSSIhW
	DdnwLh2nd2oWHhoEoxZ7JIeh4kUAx1A=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="VLudaV/M";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 97644416EA;
	Thu,  3 Dec 2026 17:03:22 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317402;
	b=m6aLMogvhVlWLb4o8zv6WikBDZjMsXox2GQNh7s5ObiKBV6/ExXAhCpO+PJAW22KFOCK
	 oaGfXKNm4IarbXjszHIz+m9uEfPRO3JYCxPADP+iUyg2rwc/C/OIChmJTDXrkg7JteDYU
	 a6ZrVNXJ65mZnE1sSK0VrTe0fm1vAPMliMZ3lcdgEPRFu2sJKb15ocWpkUEHkCSy7AzKU
	 J/Jt0Au9bLBA6ymPbprXqoAm44EYPGvkN6k1zl0lyOaV71GUxT1wG6rNbsJdTBEo5MNEe
	 wYotOY/SpmXuH2xwAKJX4wCsxgQvIuifOUAih4lDhor0WkugpEgG6siCeYrk+9bsr2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317402;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1TGHrACXRJ203r0vafcFROhADwvYPcATEa0mE2Zt5Rs=;
	b=nCAjvlMUJQS+FJyPJe/VerHerRfrgOI1Ak5BBaiddhM+K6iu3cfjtwlsGwSp8Q7M1OuZ
	 PHId3/z4MYtBMTGjPt9Y74HFoGqChz8W7zL1Xq5LrdkUACgetPRGfcaejAvhm/TY4Gz0q
	 ttzOCHP8HTtiCJV5HSipSD3InwB5bD4kh1Pm2fZJnWnK2Ms8RyERg3U+W6ZIl4DHbdrM3
	 r21fipL291j0rIxbB21LIZSMvomWzy0b7CgXsdYuBUhqd2+lp2O2qQFvEGXv/QpIn/DJe
	 3VWb01zjSmZnIT5DSVfnXUHE6HZYDTpkz9EdUdOYs/IqRyiZR36NXdJUJovyIgn7hdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8E7B1F00923;
	Thu,  3 Dec 2026 17:03:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317402;
	bh=1TGHrACXRJ203r0vafcFROhADwvYPcATEa0mE2Zt5Rs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VLudaV/MP8dBDiyFCX1tOrJ72RGFqlEzcgChMUwJ36Okv9QoXZ2IJQrqQtGikmeQV
	 M/fubOjr0OTBSkzkXcZygLQAyfNhsC+dxbuzHTJtrYGXVNFJCC2jXmtHNqdp8/0dLE
	 +wcIe8OX3Y/uhhRzMbX78eaBQoHSqLckUZZuZjSpUEZHPLt9Bzj5tKsDCq4+TWgqJQ
	 SFRIloVyuhHUyKtO0du/CZaxH5VrcAm72fCyhiFK9JF9r78OfKZc2yAIJCxmu6whEd
	 7MpH6xwT33by75ghvNqpLUaejZIx/kk42y7hbs+sHW1LbhCGVpFR9Mgx4Er/C7mqqa
	 7m6fc5nhJQZQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8757F4FA5B;
	Thu,  3 Dec 2026 17:02:51 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:40 +0800
Subject: [PATCH v8 09/19] mm/mglru: move add/del LRU size accounting out of
 lru_gen_update_size()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-mglru-fg-v8-9-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
In-Reply-To: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
 Qi Zheng <qi.zheng@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Chris Li <chrisl@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
 Nico Pache <nico.pache@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 Zi Yan <ziy@nvidia.com>, Gregory Price <gourry@gourry.net>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
 SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, 
 Yu Zhao <yuzhao@google.com>, Vernon Yang <vernon2gm@gmail.com>, 
 Zicheng Wang <wangzicheng@honor.com>, Tal Zussman <tz2294@columbia.edu>, 
 Kairui Song <ryncsn@gmail.com>, Xiang Liu <liuxiang.277@bytedance.com>, 
 Ehab Ababneh <ehab.ababneh@intel.com>, 
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 Aveline Noir <jm5905938@gmail.com>, linux-kernel@vger.kernel.org, 
 cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317366; l=3393;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=ZkjnWDstrPoJ5wCKwup+U28KC9KXMquq9C2rFRog23M=;
 b=n+cuMtZCdT6pkKWiYksdcZZaUl5sDGyXddDbhcmpQKntQRacx5vwXe/z/+XdtJXKsM1sF7C1u
 0QM6jI/dDbeCvhBNXbWNvhRbjzeSKmYSjM8lfZ4dP2cqf399dDB7fRz
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3m8xcofscu5wogjy3usgzgkfqoorfuok
X-Rspamd-Queue-Id: 541D540016
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796317403-993027
X-HE-Meta: U2FsdGVkX1+qKGlb0miz1IvP9IoDr0m/VVt3ZftE6keEIz7p4eF/TtCQMBevq842qBhid0xadEtS3p6AENjVW4meCUmzUd10sdO0xTx2GoNNd43BSwZDILYISwDBZTveted8G7EBvYzUvgCJ1NiImPYgTIsVG/ih3YaTnkWbAS5Lb3Q49+TfMMM86WA2oeFcCn1Uyk5kFnQnsMh4pzimfXjF49ZW0nelFBkT/KYRyKoRmpbLmj6TpWEb5dljOuuj25ZXsQHjF0BGLugTe2wzdjLdVwzuqbiAexiCkE5Lb5Nz/l36hvlZn9OTPicTgYRTyMmsilH3ZmB/OO6WmIbZHyBbNxBvlXbgVEQb9dt03qVjy5ymbDVzMNnop3lRX4dax7DD0PtlpTo3XNdl4O9TVotukASiZXfnXEg3oMRbj7z/l9pN68KUpNYWr5i6bbtJpbNsdaYQYfmODMX0Tt4feq/2YnW7namNfRc7zbcPLWt1U13+SWiXmIkSyCjc43htv/SjbZZ+MN3a5Xq+rVuqvwtxC8L9dk1z4h2bOUuBqXc1mdKVnCBpykzVVPiUnOKDFExYkUPaQIKdWYijIMAORc8sE6Ec4BELANgxGQY+tvu0wSKQuKoos5tXsQzZx88shrMG0G+VOZc1cjiNaEU5dDZCbHjpGa72Kx9Kmh4Nhayho5htUYiE3m3UUhP29mB3/8pq0yfQwyfSq/HquHeOw3cBvCjkRrtyQBiKDtBy+ykyOZViDnqAwi1mhFuUaspV0XwDake+6T+1bMavcsgip9meRkk6xWw5dSkhfiaeulIAp7XZH1vMWzx285V9iwmJnrPpouJuf+NW9coqyGA00AQdySSBXO+TGlitmCM6hv9jRl2XBoeBRy2XeP5fiYY45iImMY3Jyu6uWJYS2ts7trg8veB9I9awH/EawwvYIdk0ynspCWsGiyOQiZU5PZH6MBE0OoiKIBM+fuJxke5
 9hJHp97C
 wnHPIMMyyO2NIM4i2oqaoiHHOCExf4Mto8d2/JWypH37Y+kG/6HdG6tU/Uyytbg+H5oU4TqNR48EFCKWW7OOFJYERTyXbxoV2yIwfN3jkZF+5wTac+Ga5+h9UPz/FJ9t9lulyayKiMLLO6xnqr1C3W9rz1rctJ8/SVdHoNIK15jttq61bDo6ShToAGe0rmx5aboNo0JSmoesYEvwz6+20BDm+HI/mmO39JbKFL5N7EXnCMHQHB2+Yap8YwlFcoGqimVBj+T3v17C1m27p7uHuVeOHQt2I6pzBf7khWu3bWC8avVr4McbNVDvNyXLnxIKNeoDhJ011W9b1RLWAYzeb9Z8k0NakHKGWD2bk+lKJftkeYBu54i+LjxBD1b94UbrVsZ2QgusVI4LdWP2JdAuiGAUFlbyAegJlgchyU/ygA/f3Z/WyYBtlSTQ8v58vy71GkKdZMFokOX+DdP2SBpHUyleChh4uS+XMIvtNBP7QI+KIpGX3UP1fQotpo239yMdabVAY6xQ9Z+V3zFsvUULepzikqzV+cmdtINUQ6sbxS2Q9Hmb+5rqu7XNR9zzGVUUo1k1822j+GAXEUWvQ2+XxQTBIgf6iYjU1J5j98IUF7xEQeowQgaop/RrdLXlFSesw30um+dgb0jJyb9siJlITfSnc8VsfV3hocLX85dgW7YAZzD6c4CR3LHIZfw72AtzDbQBUNoDLFW8r/eteSoqZ2bZZkLnbLIk5CXqQh7QKkZWVPVXiNlgkFnECnkldZnOjX+DvGQArJLSy6b4EF8lceLnvMD/ImA10XiRAGsHqko6F6x74uh5pK863q+H2EJk9Y5SRpypvVm+7oMANtNElqbnj7KtgguZOJauY+GApKnptCVddHREy41EYk04DmqNXtAu/CblK/XJGfXdq+PKGC2Nh1oKmK16I7w8QWspnw5Ucv3w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Pure code shuffle, no behavior change.  lru_gen_update_size() now only
updates the per-generation counters plus the promotion move; the
addition and deletion active/inactive accounting move to
lru_gen_add_folio() and lru_gen_del_folio(), which know the generation
and can apply the active-window test directly.

The unevictable case is untouched: unevictable folios never enter
lru_gen_add_folio() and keep being accounted by lruvec_add_folio() as
before.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 1749cbddf125..e88229aeb641 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -344,21 +344,9 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 	if (new_gen >= 0)
 		atomic_long_add(delta, &lrugen->nr_pages[new_gen][type][zone]);
 
-	/* addition */
-	if (old_gen < 0) {
-		if (lru_gen_is_active(lruvec, new_gen))
-			lru += LRU_ACTIVE;
-		__update_lru_size(lruvec, lru, zone, delta);
+	/* return now if not a promotion */
+	if (old_gen < 0 || new_gen < 0)
 		return;
-	}
-
-	/* deletion */
-	if (new_gen < 0) {
-		if (lru_gen_is_active(lruvec, old_gen))
-			lru += LRU_ACTIVE;
-		__update_lru_size(lruvec, lru, zone, -delta);
-		return;
-	}
 
 	/* promotion */
 	if (!lru_gen_is_active(lruvec, old_gen) && lru_gen_is_active(lruvec, new_gen)) {
@@ -416,6 +404,8 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	int gen = folio_lru_gen(folio);
 	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
+	int delta = folio_nr_pages(folio);
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
 	BUILD_BUG_ON(BIT(LRU_GEN_WIDTH - 1) != MAX_NR_GENS);
@@ -433,6 +423,10 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	set_mask_bits(folio_flags(folio, 0), LRU_GEN_MASK | BIT(PG_active), flags);
 
 	lru_gen_update_size(lruvec, folio, -1, gen);
+	if (lru_gen_is_active(lruvec, gen))
+		lru += LRU_ACTIVE;
+	__update_lru_size(lruvec, lru, zone, delta);
+
 	/* for folio_rotate_reclaimable() */
 	if (tail)
 		list_add_tail(&folio->lru, &lrugen->folios[gen][type][zone]);
@@ -446,6 +440,9 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 {
 	unsigned long flags;
 	int gen = folio_lru_gen(folio);
+	int zone = folio_zonenum(folio);
+	int delta = folio_nr_pages(folio);
+	enum lru_list lru = folio_is_file_lru(folio) * LRU_INACTIVE_FILE;
 
 	if (gen < 0)
 		return false;
@@ -459,6 +456,9 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 	gen = ((flags & LRU_GEN_MASK) >> LRU_GEN_PGOFF) - 1;
 
 	lru_gen_update_size(lruvec, folio, gen, -1);
+	if (lru_gen_is_active(lruvec, gen))
+		lru += LRU_ACTIVE;
+	__update_lru_size(lruvec, lru, zone, -delta);
 	list_del(&folio->lru);
 
 	return true;

-- 
2.56.1



