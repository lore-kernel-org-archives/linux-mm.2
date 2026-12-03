Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C5C8606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 17:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyHBbRm2
Received: by kanga.kvack.org (Postfix)
	id 2DB586B05BD; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B2606B05BE; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C8A26B05BF; Thu,  3 Dec 2026 12:03:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 990F06B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:03:10 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2B754A082F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:10 +0000 (UTC)
X-FDA: 85503292140.30.8A2B4BD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 086F740015
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:03:07 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FyHBbRm2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf17.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796317388;
	b=1XO58xz9mAt74tp+QU/QWMuEl/G2tr3A+rvODa8PFPhiwnesLjDsuwA/tMSt7i8vQVvAVR
	bzTUp5hGf9ywCLNtCktSwIVD0mso7mexYr0sCoCf868NKyEeaO0yEcG2cTP5IOdINs7CQv
	ojx5TiOwNjJs2Onn3k/r2aotUwar0t4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796317388;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	b=7Ba+9+KpczsQrM9XeJ5Bwv00Zsc8narz4IuI8Yxmux5EZOAW3mjO72u8gTFGooLLo5mGak
	1qYt4nxPEP1HWymWfkVVxfPAMagLDWOR0QckItUekXM/rCqM5KgZdN/yfDAD9RQDyO7LlF
	WOJ4Poe3nG007bNpGglxTPYOB0tVpPE=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FyHBbRm2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf17.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 85D3C627B1;
	Thu,  3 Dec 2026 17:03:07 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796317386;
	b=vby67Vs+4JoU6mI2IhA4XcHvFXPVYB+oeyrhtp/ZunDOCVczWovfqk6H4QRGJvZ74MDd
	 GPhp6k98ZNPEPTZgk//ri0uFtnlvyBh4HzDO0Hd/9uBAcQmAnU0ymOXAk4nWQg/D4b5iT
	 MKeTBNHgnK4QmSDzFAMjLZr+BgmQvqG9Y7WuKCXujvi9d7+J0tgRVAoqPijnsafnYWrn9
	 bJ8npDlDmMvi24k9aNDWnvsAMNloxTsKfmT1z+lpA6f42JhNxYov2Mf91G+kZ2iGaFSjK
	 NNgIPPaLfljdYogzV/UIutCOzlOuTkxeDwuw3rlPMqGobRRL1+xclJwzyElYHZzfDtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796317386;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	b=2zztD/xjXeaZKLQHhc4SKOcRX2n7LRtfOWzaqrPruJA/zdBjEA36iDAZ/MD0hdAvLlMs
	 UsbHypqMjS87a8bq61H0iNI/TyTd0G4PKbdz680mVD9FFoiSAuG0i8AHyzUK0aD9BSrqq
	 gfwzV1eYXkP8h8o8toQUAqgNsLaFFbFPNWsQEzTd4hDhAqpdJR0foLE9Y3QJuflHjW0tQ
	 AN4FfnrWvhHFh+5hAjWWpYhs12BLJQCjTZOooydbgb/VWcFpvGueeChMX3yTSTjovvQhH
	 Z879kiWnzbS8krKPHRFB9D7G8BTzu85Ant70Qo1o0JWxzhczExh7J0S/5onrqjoRyHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45AD81F008A0;
	Thu,  3 Dec 2026 17:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317386;
	bh=cgLiP/OACPt6sl1uzOm3GoSnZHNHqHstYAXnyHJmF6c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FyHBbRm20iIZdz0dg5BvrSoxOpkt0CGnbafUkQhDPVYULVkPJbRmo9UNqxl5KWcO5
	 2lWECEulkItU6PyezvvE58RIw8VYh86UrTkFYugL/NG1yLpg0WLCp0cxm/pDcxhJcT
	 epmoU1locU9xxlUgwi3n8jmMrBBYLOknEI/DilaexsLQ4P+6M8rdX3NK3I83P+cf3S
	 W6K4BeH1qwkNqRThCYBUOU4WX8rdHWPEPbPD0rT97JymWRAGyRWVIT/XqgKHJltOU5
	 E9f5vhduf+GX8eb77JyOUZ5gubmL+G3y56Bi5hXlqX9yzfCAgk4x/4lwnVtPaewAbP
	 uospri0wsQwwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACD544FA47;
	Thu,  3 Dec 2026 17:02:50 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Fri, 04 Dec 2026 01:02:35 +0800
Subject: [PATCH v8 04/19] mm/mglru: rename the generation offset in
 lru_gen_folio_seq()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-mglru-fg-v8-4-64f81c876c15@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796317365; l=2491;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=j9hVMTxtPoZhyRqrKh1wNgN5F0akVAhzMG1d5NLPrNc=;
 b=/Rh8AbJ2bYo/jX/Hbu01bPZ0Lo6NKXlVjOeKaQkbfBKHhFeHCw8smAimSPmUVJKDqmZ3zDCtk
 GpqckpzQz4nDj3Lg5zuV0ondTMMiPDb9vXxeRRSRVnVDBbvmy3pl7Xu
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 086F740015
X-Stat-Signature: 5bne4n3ebct4qmn8qrba4s8sep8qbqd7
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796317387-650641
X-HE-Meta: U2FsdGVkX18m8kMCdOEQi2m953sIa54uo+CNLw+KX6wfY+7Hiov5Nkdp9nqJFXAb2tTXb7+IYoIUANPJ7lBCZroHEclKgr/6vEmRKnBI4HBvRFWuGg6kYV3Hhj6wjabdiTHTPf2/lMB7wkNiBmMZnGSqRChb3o/RIxT3P12F7SdanFX2nMQhPdIWgrXzmW3pLLVdvUtdgewmeGme7f0Zf5MdmEUGpCwwd3jtakeGjnXCQvOuTF9nhyc56Z+JX+iTe9iRUihsBPU89GSQ569AxfGVLBzOkhoLdFo67znR//Hl2Wgb2eVaizAOD3MPjF5L2Z8oKik4yzQFKNh4/Dq5xD3ej6wcR9tN8Kr4K7E1bB1xcktl85MZ4YGfUe6IiAvApu4QGK1fC4C5rbu9tqG/d+alTLdR/cBy2Nr6gMlh3/U/IYIug5pwTFgUpPHL11o8yKpya17FwPCbm/CSTl3r+VnjPwsUySbmNIX5gz1eBUnVYYiaTOmjrjt+ptAOmJmtJNk6rXJWAd5mOYKGnqKObSHGBZAfwWVsdT5crNq+TTt3cKx/j01Gslx0J+7KVZmuhZgIchm1lS06f3lQ9QrOFTOBxQ2kNBhdMakwiMzQPeDsBcThgGviuIRe8F3y/vO5+r11qD/FqDS0DWIyAepZCXUayfaXQYkSbdgVHpc7w/lAom7U9LEXzq+GXY+YlYaHCKFW55Uy0d6B/nk5CjXSOvRgwf6RXxXNDM8k0WSMM9vpQhFEjjRCY9KMlgbI9FRGMRf2Rf2euktSXQ4dngrtGZoNeo57qJanC8DCl+uLeFuPmVRqjL2T+n+SPOifWrkmDMf1YNQTV3MS4ctvtbwVUzfRRSpvbmMKUFl2VLlXTfJ9ZBHkm4tRNubnvODOCxPh/OLyvBhbfamlPaRqiBr/ZvCjXZGzIJIeZGca9Bdb124zgyLjSXPuqoGPoTuxemssLnhXbi156ZBX2lkFv/x
 HNnjyqCT
 gwKxJHqusZEefxBrv361PXHrdQmMggbNqQAE+7Ox7c7+L0Js2CsLzPJSdhIQWQKdJFq2hzQPaGEIsNg6QKDOE6P+2E63h7xZA8Ws1rHGMNCriqG0lQqnTLmKW0Zt0uChEPY+Nj4C6w3jVD8MqLgwVwKs6fyLBO29SKlhq8gceAGh0XLGuSIwYqrAlNNkt0LaSU90hFP6KZ2kaYBe3Y8RlEnsiw+n7+SLjyhXIyJHri4+y/XpGPR5Md1PXJG4sDvBcd2SHyLV/fp09weZI0EgO7GXvHmnOy6igyHNZilfZxKoLQDKOTGiCz/KfqnrlFHtyiNaK28rwK6amG8ZnA8IuFtpA3NY+eN+pI5t3gOBVl5NFl3iy7BSqu1ENSaoWbfHYsVCQDRAlKlhyvkWky+0yF5KznfDgkP3l20aEAjj+xQdddICBvkUdO481xEp6YDv9Ghe0gcmwDUzntgIfxjHNNc0vD5U1NeivOdeVAbaq+fHb/WbtS7UFHxJivP2N2Qw0wNxzt5flJn72jjPFE4LFBO5nJG4G4EMIITosYjE6KD+dfsZjHU9qN5z04AofvO6Is4kCdPjIvjia/c7GdZEvgJ2/BzD0ERC3wfH/ByDV++oiGpiitgDHCAUMfffAifz23DkOLBEKrpqTRY1EMo7aTTKbACdHFgEpTwj2p+plKPmY9HMw5lprBwRjaacBHOpOhhLdtGH+Ai8aeqTbUEU6TJVyVpkrPA40tTf7LUHFk9UqInK3aescRK2uEEBwF2f9WMwzWHVLoFYKWdI6Lkgo1f7ZKLdKjGvQGOOt5x2dWSMQnjyYsdaRZB85ERuMR0F/HnEs04RMclrifeOa0Nhcy0Q7NvJbmqHmXOGtNrLDqRnG20EDxl1/FKSth9BcWWyquvT9t953jAHWTHYIRaSlQpZ4VX4wdKoizKtP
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



