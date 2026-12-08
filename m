Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D7C0606A6A0
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0OBb9YF
Received: by kanga.kvack.org (Postfix)
	id A5D0E6B05B2; Tue,  8 Dec 2026 15:24:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E82C6B05B5; Tue,  8 Dec 2026 15:24:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B04D6B05B7; Tue,  8 Dec 2026 15:24:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 459A66B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:48 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5156CA6901
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:46 +0000 (UTC)
X-FDA: 85521944172.08.6885B17
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 3C493A000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X0OBb9YF;
	spf=pass (imf15.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761484;
	b=WwpKB7C56Ct9VVzlvri8lfMM4/GdiAPe8u8DJofE9srNrNqSjax6A98SLyHUeF8oZ8Vqey
	l7PrwYvnWe5K/rpdapqh/coyLCvb5EkKhXnMhEL8HgBhJDHluWV5M5hXEksqRbf6IX8VDm
	Vuyf1b+bPmZLb0ssF4g5VZeOX0upZUw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761484;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	b=NazkiB4Ay19cCxvtdIUZ1oIuwCPulKR18Mg/sWiNJoTd+xSLWy24k8rUu1mgTYdJnfW91R
	9tgJSSGKKd87pc5LOWWTWyYwcGjMPBPXlF2Q6kC1jGOC8TRni6aeZT1v5aG9Coj9bpkfiw
	6RtfaCDaEvpf4xJjSGQsnHeulOdgkCc=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X0OBb9YF;
	spf=pass (imf15.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CC9526276B;
	Tue,  8 Dec 2026 20:24:43 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761483;
	b=3qepFH8nFERR7NTjHdrU4lazTol66ROboGSVH3Pna/CNtJqdt7zC0lR+uXq6VFxyaQiN
	 bMz0kkR8TJ1xBVDWx+BMZrmhQI1JJJtnuHKoiMV3CjuJyHonkT6ULFzk5GN6DMBVjW3/u
	 9QOXHglBgaKnuLWoNG7YVk6xJ8jd5npb5rkCi7VM4pBSzcxD2roW9ogKbSOguOXkqFMfU
	 ohU2Z0FoeTOWS9IOI+9zCfEL2+KhTn/ImBim1EDoE7+2grlZF38xrl2E/bd7NdxQWdVms
	 18QH+D4txhZVMvi0FLapqLg0DEwnTu5NsRZqnd+Om3SXunvovW/mBfgMQF/3WTj55hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	b=2GFzmTDvLDxcnH6VYYQP8ZoesCbCkHYK7lchPEe0TyyWLiOicyIMW1jORPUfGgaDiDFg
	 y3PDaQ+yLHFn9JEK2spJj2LKAsQawrS0gJVRHUsmDLq5hU363Vl9xWcmj31BWVAdZ32R+
	 J1qQ+bPeBG/3tc9S2jwSiv8Ps4WzDNO4/63MlSVQPIs4ZGQwDwqm+GY2q3i77tSDbPBUs
	 4ASaAok/FJlLOlMVaGZwWjQpZ12JcvV3KfdEEbmqe49EUzygWvVpAFOjYP2QVJn2I31Z6
	 DciMS54N1pmoTVAIdK+Y/Xxk+kFltnDNQJuAMgBCswlE1a2NjR6TH/teopICyLo6rkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF05F1F00A1B;
	Tue,  8 Dec 2026 20:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761483;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X0OBb9YFLuIdWEP12R3nhWvFO8r7fWrJS8P9gsfEHhftN2YHc1D+CecNonmMuwFMN
	 fjK3Q51VYmeWUPu9dM25b8irUIAUuW7xCn0lHzFhm3m23VHYNm6bw75HPQodEfH5kz
	 VYwrVZkMxpL35pIcGzHDasmxU9Kwy0RHtedqXThhD9PuUnNVNk73VqvpIseBvGp4dn
	 nIfo+QaUQm4dZ8lzUt5aJMhaPxZ56dUX8ivvMdDP6M+HNE9DxWvDclDrgPxmrPmEi/
	 P9NvYRBYcAKgjZvSvYh8xGtY3fro3da7qELI8rz3QB4RKkH3vGz361oiXHiGVkOo5O
	 SYtMOppODEnRg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6DF551558;
	Tue,  8 Dec 2026 20:24:38 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:34 +0800
Subject: [PATCH v9 04/19] mm/mglru: rename the generation offset in
 lru_gen_folio_seq()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mglru-fg-v9-4-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
In-Reply-To: <20261209-mglru-fg-v9-0-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=2491;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=j9hVMTxtPoZhyRqrKh1wNgN5F0akVAhzMG1d5NLPrNc=;
 b=aX08UUeE8rtxnoj5FKOwXrCF8uA2x270TXDEMOV0qdrOK1bUPOhGqSOdswknjRL6GRRHfBFDF
 Ty9k1FlvJEFDMXcj3ad5GA1UTQS+QvCUUCNKAVlVv3Yc3tmt4CixjiZ
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
X-Stat-Signature: 7rnsxykrkyq3d84dfu8tppz1miujk4hs
X-Rspam-User:
X-Rspamd-Queue-Id: 3C493A000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761484-963734
X-HE-Meta: U2FsdGVkX1+GhhdhZUVYIjLXKLZ1L9JzD4QnJctElxjyaXCpFXcXWcp9bVLfZM0ZTT+YBXqQDeqTktuqCzpj2vkesCmVZOMb8JBEa0ThmKvHhxTP5HwUCAv3NpoBnXcCTOXYNs0GZTX6V0Kbp4gXXbQf3CnXC5r5OndY3t6CDZ/yWkXTL4/EmpNzH7Bzz7DKBEEwcYSAe8es2LP0rPJd1dJlaQeBtNaZocLX9i9JxeBSybqx0vwF6myVWltHUxEt9OkBHQea60gyWq62OiueUTGaoIkp7fQG2wenbvmn64RGyZOh/Qj8/83vc+0cup7zvHUcaZ0cFAwLzFRx++CrHL/9LoLbZ0623ZmD2u5k9Myp96GPguZZaRAGH3PZkWxKYPp8/zr00nOlUcjaWxvJLij03rDjSgOEu4VxK36A05fbTCwD/20hkp9aKqtByaprYVp/lMsLq4icfdFe8EHo2ZWdzqVRloWyIKmZBxgilUR8AdbEHy7cAHur7HUXVSwwBR9mZt3IbYHRxz87dMubRusYRxE8hj0KcWLV3X/57QCZbEOm8nHODz5HD0R9/Z4WGb+1l28UtfIsL1dPzCsnI660utSrHYgJNFsWZWvTQzozSpkmjWkRhaB5P7IzmS+DO4Ak/8AidSGM35N8roNdVm6sNNKXthAE8IGlD+ip6vNFsrtNcAIECGhpsdioFDgh/vlkH8j1dGF1i9aSnc5c5xjh8X40X4pOQEx4f9eSEtDmXvkFETK0Q4eaDmuxAG7XBQAN300rI2ypG3v9Hcxu8kfh3RaSuwFCgss0NxTU0pwbR9ZO092cLZLJ5m8G7u4xrRNbcZ2Cq305YA6aWz2NrDLzhiZDKPbLV+8OeP+1gVQ/yYDmDRGEOP4No28iqJU4VZkQvut1IqHPqBKy10Yk3Pu2/tBF/UU0aNBuU5QWQmWbMqZcYnUKA8/8uiQqAaGoXXEkofEfVgAHlZMbYi8
 8brtOVLR
 uwUV8ISF6v1/Ho35Am57p/8TTzxoOrO8RdOjKSjfn7Bp3ZQHzt6pLBOZTGn18GjcmNZe27zlSWGs9jo3ri5/MEndgnFuf/kYViGBxitWhrf4Zc7/8Jf5yUPwWY2ogEg/QZubWEK0nFbzsnC5AWSbq/dIqs7mDmXDrPtKcJxMsRVb31fE7UI9uV0rNkEGEXJbbRZylKCnflBUCK59gRoNUoe0eT+OhVhSWVfEv77UApKu8/uVguMZ0FzLuDFu+2M7f69X4SJNgUeHsWjMjOrbRkWhS+OIh9Pju+6Mg5bDyA13JMrm+c8XXNFNX7FQs3/1piXEd4VHEEqpexrUVVAww4NcCTlbo+pIj5xUy8jNt4GdvUrQ9Q6xa6t3+LZnf/nlbvRvS6iiyBclGb7TrjH0jBTOR/FXNbOT6NUXmNM5WP4uSDlbBFRxWOAut7IHX4pqiR2ImqNIIl0aQcz7dQS6+Shuhn3EJs9ebjC/veR4jdjQdeEuvAX0VGpO3NXFSMn23wq2ZjMgPsvSwLhAVd6sOn5wJqVo3w/IDts+V/AlaLXtmrIIwWPtxYeG2eP1nqAa/8zxiHNZ0VhEHEv99R1F9tMEoV+zdPKpDMsRztpSqgq2eABSdKH5gGHh0o49e91IG0CbaE69FFzQ0rMfiirFI4SvzL3spG6GEMZl4G+P6spUYoGH/0wa1yc49n9b8KlZ0000/NEDi3rociFQPA+BbYe2gQR3caZYKWoFQiiMD5WXIDP2CCo5d9RFWrif5MOsU/29ISosyXxTvle0VCR0dhHyuMsvevsjdlmeS7Ai/8FdUaT5SmvcV7YA4wFUeoSvtJhKF5GOMQQ07/C7XjyZvmgBuy9yNerw5pGgoz4deO69EAAAxk3RkTZwOGvxHB6HzPs0c3Ip2T1GJXexn7xMDoUij2rqrMVlSZMw9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ridong Chen <chenridong@xiaomi.com>

lru_gen_folio_seq() computes how many generations below max_seq a folio
should be added to, but stores it in a variable named "gen". Elsewhere in
MGLRU "gen" means an index into lrugen->folios[], i.e. seq % MAX_NR_GENS,
so reusing the name for a relative offset is confusing.

Rename it to "age", which matches what the value means: the newest
generation is age 1, and a larger age is an older generation.

No functional change.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
[kasong: dropped the comment table part, the series rewrites it]
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 02a09a2aaf6c..b68b971d5a25 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -322,7 +322,7 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 					      const struct folio *folio)
 {
-	int gen;
+	int age;
 	int type = folio_is_file_lru(folio);
 	const struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
@@ -339,15 +339,15 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 	 * |<---------------------------- MAX_NR_GENS ---------------------------->|
 	 */
 	if (folio_test_active(folio))
-		gen = MIN_NR_GENS - folio_test_workingset(folio);
+		age = MIN_NR_GENS - folio_test_workingset(folio);
 	else if ((!folio_is_file_lru(folio) && !folio_test_swapcache(folio)) ||
 		 (folio_test_reclaim(folio) &&
 		  (folio_test_dirty(folio) || folio_test_writeback(folio))))
-		gen = MIN_NR_GENS;
+		age = MIN_NR_GENS;
 	else
-		gen = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
+		age = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
 
-	return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen->min_seq[type]));
+	return max(READ_ONCE(lrugen->max_seq) - age + 1, READ_ONCE(lrugen->min_seq[type]));
 }
 
 /*

-- 
2.56.1



