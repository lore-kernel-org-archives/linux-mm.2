Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46A4A606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYJDigzh
Received: by kanga.kvack.org (Postfix)
	id 66EED6B0698; Tue,  1 Dec 2026 15:19:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 646B76B0699; Tue,  1 Dec 2026 15:19:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 535B16B069A; Tue,  1 Dec 2026 15:19:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 222656B0698
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:59 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A1D7D1C3C3C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:58 +0000 (UTC)
X-FDA: 85496530476.22.3DE9DA2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 77ABC180004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:56 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kYJDigzh;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156396;
	b=ExCtD1Cvdmqhjt+qbnGxoPpz5cFtf2R4ehoV0zApLTc7Q9OMDMn9Gn1DZzTSAT5INAIp6/
	l4IR/n68Ggq4fLfmhxR6Xjvg1qQXIisT90so9N3LLq0FfrzLEAAnvk5k+X1BPWmImOxLuI
	AVBdwnkrxed15e+bOGR6ntE61H1q4Jo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156396;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F/3N/GK/fL/Yh1GNlcSoIlnLyQg4nqQ/wSxTUfftD48=;
	b=fYhPU76o918eUpj6pSMRcYn3N7xMIUgAkIZ+lsYNBZuIH/N541NwH4dF/5F0FnXGVVyDCK
	AMUcX6MizAmLXz3z4SFKtsOyjXZvnQmLl72u3PjfuQM5e7NpWOQzbzHJ11P4Qr6cjMsO1z
	NgTMHhp7pDrI1/oA0d+zXyh5IC6dJqw=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kYJDigzh;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB662438B9;
	Tue,  1 Dec 2026 20:19:55 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156395;
	b=CobPCH7dbjvwfbTJsmdpxvLySbZJxizhkVPgjiqEuVsK0RR9Ur+gAFaqqsVygWdiInSK
	 3ELOtT2tDHwl3SLC/9iZ+9zrppVZUJkUOKrmTxswDfVv61aQTw+fNNw+WkbTNj88NDI+7
	 azJIla2Sz8sriHF+f8RM42G0VluANdBDDjSMlamg2XnhOlcu2fBftyajaciXjPaX8i0hd
	 jI/G7YD7tqFCvlgYBTGgkq05/QtrtTL0LE5qBwesp9QsQ8SvXmN4v43rS/38ac7qUhXMi
	 QRUxTrdBa8k5Z3wfKjRtgvnF/N51hm5YKQ+82tBDhND4r8Fk0PDHFN/k6oDWrZsDTFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156395;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F/3N/GK/fL/Yh1GNlcSoIlnLyQg4nqQ/wSxTUfftD48=;
	b=aT/Z5noWlt1aldzovlnDn8CA6zobDPlk71xFrHfqHTLAt6r7z41FeiacdaYpOAlS93dm
	 ft4ODoBEH0wQ8TtHmAh/VRslevqGjyeoSNZichjWFFoLrKOjOjxlqSM6fW2iLqnLni3FZ
	 4OzykFBRbjwHHRtaYLwugGi39N36iZ/Ere5eaHL5EDJZxR+zEunL7t479ydlbUF0tmhNd
	 1EQZcKQ3DEZ7tTT08OhYFxURPFtrqc7bAoVszg7zLCedZWRSIdD2mK9dKZYbRyEkCax72
	 gdL44vBH6UQ2R9hCoJn+m5nbYup8jzVH1gPyG/mfx+K8+q5KhrPVOM96Nj2N3TFWEAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 907511F00A18;
	Tue,  1 Dec 2026 20:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156395;
	bh=F/3N/GK/fL/Yh1GNlcSoIlnLyQg4nqQ/wSxTUfftD48=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kYJDigzhfUlV19SWNkozseW/+LUG4g996KGn1L+9sWIMeEEooCIn9q+o+p/I3j81/
	 PJEtGryrNAgv6bCGkqgEWG3r49xj2bw/EsA6cF1OwEKlQiwEUpjYxp4FW8CRcDKJZo
	 9IO+IGLbqB7hvNSwkm7tVwlzID1xVv3v7pEXG25dZhMefBDOFjxSYbw5cRUnsCWk85
	 2EVZGmQdl2yAVL55GJTmKGHSVL2++lWlrjuEvl7vzFvPcvs3udSwMMm8cNxC0wvi09
	 8/e1r9IR4+8/wC0G0aafdUbY43PtNRV5JNb3ToSvqEFX/e5S2CKI3ZksZQcXQD+Wg2
	 7XCsLZWbi3rpA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A04D94F0B7;
	Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:49 +0800
Subject: [PATCH v7 09/19] mm/mglru: move add/del LRU size accounting out of
 lru_gen_update_size()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mglru-fg-v7-9-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
In-Reply-To: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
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
 Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>, 
 Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
 Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
 Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, 
 linux-kernel@vger.kernel.org, cgroups@vger.kernel.org, 
 damon@lists.linux.dev, linux-doc@vger.kernel.org, 
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=3392;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=2YoMH/WoEsRRUyKUly+QhVuBThJD3SyXULrcKg/oVYU=;
 b=3bPcbqs7CLdjz0f2yPwf68xqk664CIoDvQXY7KChr3Se8znNersuO7zFeUof92ZntMozk7F8a
 vMp/bzhwXV6DUtfHgqVGUm6H0tISC7znxm0VpYuh/0YVidUo1aHcWEM
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ft6zmctp786gasabqs3dcpksa4afr67y
X-Rspamd-Queue-Id: 77ABC180004
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796156396-109584
X-HE-Meta: U2FsdGVkX19e995m3EsvOOSsCzR9m3jJX+kY9N1+p3s/r8FYOWUd7gKssUE87KlWnmFWaIB3ECqmiIVndO5oVbm/cvHoe92eKALY5CvVYkhVgDmg9DTj3f8INJ+ZszxZ7e0/rhnhBVIhNhibLDXGm1zwcjR85EMUaKLVYAg7FhB0420yk7wx5N8+x0RO/wMRWUB3DUwdkUvrlzUEfIOtf3LNARXHZ2hicVc9L5/iIRwt/58YoQw8/1th1RxtT70qN9xHOXWJhnGmMV3/G1bhk7jyXJd5ZQbQSX7RrmNA+1xHIYWtZFwodsdBjrAJRLMOmL2TbkNIfh87BjwdMWRwr7+Az9TovbhNT5F7jN+4AnH/AlCbCuLqY6fPbW57/7QB77+tlPfp0lXI35aH5RiT2O5RkzOrOyTVcFpnqsexG9hwuElmFt6/7ICIWnbykbl3YgJltq+y44T56bI5LrcMCxXn6u2Ag7yzgfQH9r9DLCu/2Fzsm4wzYXH64HpjMFNd+I121SniSEsyzhTs9uvyPLgiBIKfIZgVpzExJx27FDB5RTslhNgVjjU475fh50HUsSvSxjfVyad6eAIW4GFqygO5J34aum/EjNnEPfpdeLN5nCoCqwzkfQ4S/VbQigoua7y19RbuidpMa3IXBc66moPB9CUWz61nCuf9lZA1S2nTthU+Kfv1YCmlun6TRb6dpMePusrarDaCe/1sol6AfpZLWexpewfSFfwdsao1T+tokYJBHkDN6ukyf98SX4oB8sR8NhLL6uVXzm+4vlWEHF8iWAaTvjHY29wlj8kdOPcV5XhsHQUWDYs72n6my0H5Cxlv9vWMoUSPy3Ao6YbrmB96fHG/7j2DyTxx9EmZsJZPFCsxfYU81/v1KgIMol5880AQopTrFEnfGFzM1qQtNdotKNzNzcsnbZqn/cgSZol3+rCN3ZYjPvcupLrtzlbn1cThrVt27hbUDdXcfc7
 6kbDKpbj
 SSdGVorRg0PDzR8W+DbPzG56653fxeBqfsaWRGasANH2DZqRPITbgnzKCtVUdeBsgyx8TjzmnB2pCwHATvqEYxjCLQjBvaR10weSGV7OlP8d+J2PawHgVLSXsH9Qc7DRGyKz4Z2QZKjek6lCsrZ+UiF8XK7lzNBMQID5hX5n7cysNT6VMs3+5BScJflXXeM/rH0F6q5kWbtiA503C4uPZ/U4Y4YFcyIs9oTRBxIHqEa7+OWn3SD/MoxvwJeexoQHhTKyecji7dYq3AgfharWvBRJ1WXnhNR8CP3s2NymXDIt2tkYfn43QGnwTptAQw7fD2n1hx9+wpbQx2nGp/ibgMWYS0EETIUgSzmOI42RgRwDPRe5mnpk4jJZXrveCjRgEam6f4EYPc37Dt8Vj2Sb4lenWopnZM6sy48zfnLVX35r89QHMxz3Rpvw2tDneQXJZh+MKEsnWPrI2tHVyrPNLUtcPPX3SU6tKVjL/+Jcf2Oc5AoIrVws6k+tFojyUZFGsBDK8pvoPbTkCqHSiE7/b0eufvIVskBQnM4HhrJIzwjOwOR5M+fTuHdXTRwx53qOk1gV7mBp7NaMTYprNkTtdVPSPJyjiAQl+J5P9VUEDCe3KPO4fno1quschq9pwRAmCCekQR+pkmMcxdQbA46qlD/m6dFhHBJqsKrkKrn5GK3AGsNzU3ZpktK5kP2eSeG69NId8GmSEa1BAwJt05w/74fVsYPqw8di8ilevj6y6UiMnEXT2vmGLNXCR4Te7PuyqmXymRB+tKYd/Uv156gxdcqa0V6uao6lG5JL7Vyo7dKGlbMvSziLorfHiBV147kXyhzkfiiNoy67CQY9LHuVVoKGffL3WniUoF/RcGt9rSHZNysN3TxI4/ut4eWwvhuYqHsNW//WGSic5oWrsEDgH9E+q97WHn8y86ZCdO5YTg1h/l1w=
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

Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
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



