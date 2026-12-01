Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CB9C606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geHan2UT
Received: by kanga.kvack.org (Postfix)
	id C39CC6B066D; Tue,  1 Dec 2026 15:19:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C113A6B068B; Tue,  1 Dec 2026 15:19:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B00126B068D; Tue,  1 Dec 2026 15:19:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 44BD46B066D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:19:25 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CC6631A0F1D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:24 +0000 (UTC)
X-FDA: 85496529048.22.C84C4B6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 9CC3C40003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:19:22 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=geHan2UT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796156362;
	b=75sdAXIMzsp/+6kcMCBWTanxlTRXxhJkMyi/7hE3fYg1iG2U4w66VPciekQFGDmr446H2x
	ggymo79ToIna+i5cWW13+CFbbVE77Sjvgfff+CL/Zxta7Gu8dOGj4nRKWOXpPpbgbk6Rvu
	9uXLccT9jRQJTu0PanmsDyvMVXkGQBs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796156362;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uaamTSicmdKYHN+AODa2bR8pUOr8XnCIYuEPLAWayHk=;
	b=3xDHY1X4m+vLmTq8SuVas1ARE+zgw4flSjCJt5Jko1bqkHBl1wOZFfTwyE0rKkc5nh1Ap1
	tLh6OoPTQB2ayWtuScxS8JLPbOYchjSROqU/rV6S+AKKS/A1iBD7LD39CwghWxKGFVx6N5
	0ucrlne941zp5zv9NLfopKfwdKNnkPI=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=geHan2UT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4BFE4091F;
	Tue,  1 Dec 2026 20:19:21 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156361;
	b=HxPf4U6vm4RLIH8385Lc6CJdL31NDLZk+ZeezHIaNi53IMTMWToKn7cgNX1fu/2Go9Sk
	 acaw3c38g/qnc1oAXZD0K98+pBRvz3NN1B89kR2y8jatnPkvgXXgZHJvP9DzWj1q6jOcb
	 yUU25ckEZoErGglrzdVggB6Q/L75kntfZa3JDB96X9mUJx9LsErrwhlX3E9Ahvvgp71iS
	 41XbEJkVsxAm3q4/UulZjE/2g2TmqyUAnCVDZYJbeisrpukmxyZLJ7Tx7A3zDhuffratd
	 vrY0r6cH9pJEsiegLIkOvo32Ss43o4VSX+W8bGdiSb+0VzrSqWbGIh015YBWT1Mn51Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156361;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=uaamTSicmdKYHN+AODa2bR8pUOr8XnCIYuEPLAWayHk=;
	b=SQiHGeQvx3w7HJ5biiU7DNjpXPl1JSunsgGyW9baRiufqcMm7a067R7k9mma2PlwYD/Y
	 3yyQEk/ZvJOsTj9BECCtMMTfIAKjcD516ED3ggCoSPZxv4gZXiUWAWw+ujnrgfntoQcp7
	 FHetPzhnji8uhcyxb7Tcww2WzRlwPMYlqfFped8uDRq/ZMKxtmS8/sGeSGObpSe17hLoF
	 jXoOESzuvJxtloEFncxfKg6UCUHa17GUO/Szm6Hux5h9tnkWXNBqtibTAai9uqxBamPXO
	 tdvE76FYa7c/Wyv4yzwcvaAEg1h94fQMNYJsvy7al+fJ6DzLZrXnQirdGTUXZfsODsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB25F1F00897;
	Tue,  1 Dec 2026 20:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156361;
	bh=uaamTSicmdKYHN+AODa2bR8pUOr8XnCIYuEPLAWayHk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=geHan2UTpPv/B05bPwAXdKPNfOIZOWriEVAEhSBWtrI5xDM58xL1W9kuFc7ItHK0c
	 gK5sJt6XkhafdDwba67ei5DSQoUWlwNNKtuM2bs4fDde2WwWePYKdbHliXbXbbx4Lz
	 MUz/c2Rl11mDIZjL9WxMhYuQHEXs+Kh5sG//FU/Kfg9XZUkrVb6hrEJ8rQ8TMrDpz7
	 fOcE+qvsGPvT7qcdzw41a6KL1dd3OvG2LUDRHI6k8516iuOeXHMO6Hx4lRAhXmKH0N
	 poh62qg5/bc4fg/D15+3FIdZPukugU86dP1e05EUfdcOhrlPQswk9XPwIoS7bXzTHZ
	 BUoJfyBSYecXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 667C44F084;
	Tue,  1 Dec 2026 20:19:20 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 02 Dec 2026 04:18:41 +0800
Subject: [PATCH v7 01/19] mm/mglru: rename the generation offset in
 lru_gen_folio_seq()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-mglru-fg-v7-1-5965a96d86d0@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796156357; l=2491;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=sQT4NGWLqFHguKFN8ep21rIdjyxLNfBsDTxllusN25Q=;
 b=pO2bjRn89ON9wVJxJjljobmVtHEmvceXCXtn7qmQln+ddPGPk7mxbaO42U1FW2LpOzIlWVa3p
 eZ3RiAywCmaCrD6FZSeYr1FcX2j0aJMT0BjwlLrBdGej3kLAWk/ZePV
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 9CC3C40003
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: rce66yczrsh6zasa3bnaqsiuru9cu41p
X-HE-Tag: 1796156362-53188
X-HE-Meta: U2FsdGVkX1917L3c92LIDXU9YEIASCKO+swPuepQod3ne6KdIPnjXfKb9QmujKCi6oVPim2xl+kPs2WuKnhU3kgeYje+jEezPfZv5zt3jlDWGevmndsRUop/AnGPSxSStAdcx136v9TQFiCeIQ3zOCfI61P44kJRPjt2WghOFgucj4kBE+e4YXl2v3794XA/7Z9sI6YV39hnrOIZOjYUdTZyPp68/+wcFwBR+ZEOH8qwY4UlSR96bx1b3p8q4TdbCgZkMO5BQutUz0aqT26+gvdJfN7NIN9APvChhPy+0AgyjVOj0ZnAHyHQMek53CD8X1ZO6b37116vBbXxQoN32z/Fdrp5MmOSj31VLUPzHVr90lcFjs/GmK95+udbsw8Zkk0oq3NGTUcoAkNreSFFMxdFvEiWnKLCoovM8KtfZ3bmx0uuuy41OoeByXlcKpOkfBp9XqG8rE+u6Q+Oz8NgNe9uCPs+gRnYe4eUoDTitshcOVSk5qbXdIlXKx/UHP3u91CWYpS1Cfip3SKdw7NJWjBrQ3h8z43U1rXxLea3NAhUZTDVeS/yo0kO0+HqndVuny/dTbRXijiNYDYaVWwOMKAmqrI8Koqx0wIqOOvRmJ4Bj8yXZja6/HZm3LUK5qBQT1Sm8Wr7XhOEDdbsCh/gCYxxE3+P6u/cLgbaSw1Q1dS1+wwZtgAHPwIxhw/zJUJNdP0qDs/robYe5/PMHGiY+33sDUBpVulkjWSHEJcI0ziOCsHEzd8/NI2x7vSA4UgEHVHDqwN3hEwwHoV+5HOIJ5B5C9b/sf03PTJzc9IdHRZLbiYlYU2hlDIHaRIu7HCTX7+W60lB+OpjFS1oZUOMhzxVvtd5lKTx+WBtAmWt8vOytMKmV6ZD3wAtbwXPhciDjn2Ism5SwYhZ61+UdzA2XU/78CIwH8XxqHjNN0mvIUAuLh++nenC5oDILJXJcGjziqaUeSb/0ezkOlKgSQn
 qWzlO38X
 VNKzgXcqF2NIu10HtNxlVImxO8c9Q2NMWteQcsxlRR07fA7sVk/LvIn3hQ1guAAmiVTxgyfJTKtyNmnLlYnQWsR8AKqpGl/xW+2Z35ZlwxEwarDu9q9nPp74CUxPI60s/E6sTzXKZJKQGdcH2+VxJlt+YvkCwfHl79StC9shHACDaTnWeOuAOca2pyWyMHmTj5KL1q65doyX3aKNbV1GuUb9imWlpnxmrv/Ltc4icfxvjV5MmYrWFhTdv9IOyNOVy5lYqzUNb9C5cR6owfRUjZ4TPGQDgInUayzm76rVehOUdI7cQBL0BrDzpdFnMKsEcw8U/0Q5RLLl4v3UDwBFUem73q16dF78Bu2SdcE5q/xAD5xFAppEmnNgaOtnNPERbAflWmQBSGEXOKf9vI87SxuKLVNIoDVsD71v0JwwOpITJxWJ5STbDyINayazCJpseYlUg+2dWLtdkL/GF73n+Xvri6ANPHJ4Egxlsd2F205zSRkFQl8eSMq01prhSjqCvoPKI4yqfIncMfCyEG6sYOEsshpZ0Nyg0j1saTZ5hu83yzYPf6rHSzSN6lbJWjFQyTjxgfiPS1UbQ54LN4VZqKkfhiFPSTnK3idaA9+aUNXih1h2enqpu3iLD1rtdI5/UUdO+yj8n2N+ECPL/aVcQfB5b1zWfqCHY4VRaBZIkyh0QYTclgYkkL4xZ1qXGssPeeJxR2F4q+Bb9iSDQ/kclY86yntbyyO/+NCrD1qEjGxEIW3gzVW54JPSXb9DRXOoIr+zeIwIBKZhmch7RUFZN3mjJGvB3QbScgS0hg3swe7DvJquzPXEKKbq/s4zFcTN4LK3B6Vio+48i3mUyRMzUq6zy92h7pREnXQjaM2gzPCusgy2N8gAzax/53izld7G1Jxv8AVPiZftr8adHYuKuGl1de9z7MVk1vKub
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
index 27c7bba542bc..c6aa1d4b69fa 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -305,7 +305,7 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 					      const struct folio *folio)
 {
-	int gen;
+	int age;
 	int type = folio_is_file_lru(folio);
 	const struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
@@ -322,15 +322,15 @@ static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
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



