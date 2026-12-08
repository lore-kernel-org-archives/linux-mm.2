Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B3E660A3832
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNcPuhrO
Received: by kanga.kvack.org (Postfix)
	id 7ED9D6B05B1; Tue,  8 Dec 2026 15:24:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 79D276B05B2; Tue,  8 Dec 2026 15:24:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 616F16B05B5; Tue,  8 Dec 2026 15:24:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D2DF6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:47 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AE23A801FB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:46 +0000 (UTC)
X-FDA: 85521944172.17.D14E4EF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id A23AE4000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:44 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mNcPuhrO;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761484;
	b=tcbv2oev/sUEB1p3xRSV0wStzxhdOE96FT1+yfBVQsHOquAXjdiq02m6qzS7VsP22Ge3+R
	7YDOWNOMXrtTi10MQTrXdJs6PCtH1D5CrEH8u3X+t0NJk0OUYQkjAwxPMjIi+i2bMkEN7J
	F3wOJ0YCOKEFz1TQpMIHkVJ224BDRJk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761484;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HgQPeNPr5Uk+pfT6KNLwVbS+0FZdw/84nqAGoVhlIKE=;
	b=r9JiHNNk7HHfSO2fnj6DBPxNoSEFU+RLhYc9wgQpvUO2aU8XoXsgYWrmSTFcd0lfsKtqsp
	40qfeuaEk2/X4xJkA4rJBnQCLC+yUoc9Fep8BFld4a6sno9ZbMKrZZXJSZff7reonEAGVm
	dCz2cy8m3IHtX0uJwc29HFEj149TLPE=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mNcPuhrO;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F41B7445B6;
	Tue,  8 Dec 2026 20:24:43 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761483;
	b=yH913nqEHGNG97tLBtgzKqPH2rcJWX/GguIT8ZGcEp9chmIH6vD9t9dBiFtC65KTCbA+
	 5EnOz4vcZ0dfElDM4/Xqog7jVlEGHEPeWM1OlwpHeoRGEwrFwraTPcpkjhsTgScQ/qcxv
	 RAHBjJ8Xa4PRIM7Phwbx6pZGxO99botlFgwOkYhmO+uxTv16I443pz65jEdleyek6hLJS
	 UYkT18zfRyrZgCdYFGgZwDrB7Pg393bvin8YfT8OmB1iiE0jQ8CkDhVUVrVOMsgO9CfKG
	 jWXiuDU0kcbG5ClmYtQ5n42L1o2lGuCdutJ4dsQHUEVzWwYktQGC+/2kcQC4l6XshYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HgQPeNPr5Uk+pfT6KNLwVbS+0FZdw/84nqAGoVhlIKE=;
	b=XXyw5ruw9kzvOGyRHDw3xqUK5/HrdRje0vXTbR6AI5id8BXu/4PaDUytoaeiQtppmSYG
	 gztAUPceTriLE0H9hfV8nEnY7slPne48EwGxpsgkIXMhcFCRpdB6DFW58qPkuwlv93YjK
	 SpjI7b29AIOF2oUgg6nN2RkyX3uxAXKJiJAFQFIjPdX0SQmnXx/GDr+OT4gGrCcem7B2t
	 LWNlOuu5Tkr3ceHFFgc42n+f2sXKbmK9/4VYgGUlCjjAfLIl92JqQwzqc/9Tf5Y27d+OK
	 KSZGY9msRPTXHnUqSbQ5Bh/eu1o48FYuO4GXETNgUOcM/fIA9aSecTWkYFKJr4KlwrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 13C3B1F00A13;
	Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761483;
	bh=HgQPeNPr5Uk+pfT6KNLwVbS+0FZdw/84nqAGoVhlIKE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mNcPuhrO0xndgMc3BgxY/uUkxunjhZE01aMpRPB6i65/kSiSdWpREa5m3fnAtHRHz
	 IEzJfeIGgG6uxEzDU/YzSIRDqYs2CltoxlObMqeXmnhkWwNPtPNy7oaHTqXlKjPPCt
	 2W9v03sIWd6fFn5bvk1KnpX7rgMbCv6bbRJa5GZiqi0Sv3iwr7XRf8690MdCQDz+/X
	 fvVhQlK32qPG1pJ0xS+uzXhIl8a7f1YDQziV93ij5JARqvS+pum7+XtR59NBtk9c5h
	 R1rQ23/nx62aXbQS5ENu6ZqrlbreDKf9MwMqh7GPyMgTqteTuzHiy9r6NbdXh43eLP
	 8seqfTl99t29Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F6705155C;
	Tue,  8 Dec 2026 20:24:39 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:35 +0800
Subject: [PATCH v9 05/19] mm/mglru: make generation page counters atomic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-5-9a20fce0c70d@tencent.com>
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
 Kairui Song <kasong@tencent.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Ridong Chen <ridong.chen@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=6030;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=bI66qM3HmjilzJoGlsez4wvKJTwPxA+IDNS2I7yRI3g=;
 b=J6oxK/xiS4T/7RVRDricp6mpR0RgV0b9jwbapg6kE5342g2s5mPX2b2z0QvpViH+mN9H58kW1
 bEb6rPKRHgJDYaM5wbpyIsJs87/uL5zfoXDk/fEJoVBMFB0bc3cuKkE
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: A23AE4000C
X-Stat-Signature: j6ozpywer8i8n4kdxxg96d6apppretwr
X-Rspam-User:
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796761484-440102
X-HE-Meta: U2FsdGVkX19f8bzZ2AYwLj5uw4uI9cjAz4CY0XRyy/kxBP3RjdQquJ9/SqWInXj2EAulQL5ESpKndqD+24+ZVxLQnS2scRQkiJ94CSYO0HR1ahf+G099pNCHu4IlWHADH8ufseDWweoNy2aNYyyEdS/xNl6K8/4LiQZyfN3IOjgIhLj2zXA3EOKSErjp9REYRcMPTmJxbXeCm90fao6ZDRyJXIhhTGZ6IE7OHtyht+88tSN6+3gkFMal4q9cZ4d+QZHrTakiigVW8AL1YIydBIhAv8aUjOGEZ7hxwtQDGuFFcPn9YCYXHX67Fq6Lr7+Ms+cSSXsp+qD7lVUQm6lH/8+hVdAED/ChaUGUsuh9h3CTMzXMVmmhynXXVlqhx3NkP3q7RR8DTllwAgmhGh58uxbDGYypOhxH0Wuv7vGKMEuYeclMFVK7GQj7HRmn+k5Jn6i4DZhrfSwtUgTNoAyMdH1gjSOf95GofchXzum80GSucpGf9BcWRxXhVxeFG7AXoJWeeo3O4zol9XDGfM0FGs7er+9A9/Wf7BUuaopcyVWJq0t9x49UX3XAdEfEfOo/+dL47LddFfXxKAzDMLSOig32FWlnu37v/vVAnUawdqLcro6zh8JZx+Em4eNTnETR/FpqjHu3uq6TL2Dp2hZUpWOj2NhROakgiiZsF1OlotUbq2eA4Npn3sWVXV3JkicVeJmQgAnK/IEP8EjKiWdTvXJwi3rFL+O7+gKGYXtybCICioPKLu2l+ZAqISOcLxFYKVcSmbTuI7wBsMzqu28jIj6KHATt5aoGA/p5AxzwvsD9jS6UWrHzX9n/uH2YuUavAhYt3Naj+1Ez6YlzIrLMLmupsn3O8IMPNzFePB4Og5dgk05y4670QYg/I6Ayy7xezaQklyJJn+HBZyMGquFVltxSPIQ7PWsoavJGO67t0jpHY51YRF8w0bLdBIi4BtsYtvKqEgftnzGpOh5OWP1
 scfFH0z9
 r6gf/TslQVcTjJArZonXlzMrCzE/rsxkXLSbexJ2soQRoJO6HLNlpSJwe4758INTmhOtq8sEhtzCP2C6A61rQoY4pnaS0BYQus7H3f8E1R3cThIQwsYzZa5p+CIP6ciXuIiH1gRLm6rZVzskQF8h4f82Onh6zN1rI9PGSEWC6gK0whFEuLiQX72xIOMitaQJ/85T/huP6ItkulG334rByYaIgsm1VjVDAciizqpQCrIdUCaqE6iZWeiOMWjPA+08hvBcYlzCf3cEqwH74IG/dXswpKRX2BfORb3J+0gg0OpU1zwk1aw6iqX1yPU5U0/RlCSug7I0tvDmuZGWOkLs9tisrS9QJA2Y6jXvIgoVHtsCjm9pYt7WCopXknqWdVCVT3MFy8xn7IlDF70RBIQaXKeS0U8WMbXlelidgq8buheDF2kopqeQpbA+UI0pn/vGzb3Xem4/w4rh5p8l79gCUnR8R8GYJMudcIfVji7T0vvfCBEjmgsGWuJFc/a7MC+j1AtHEQIZlf9cxGF7bwX/eQxRGBeYyarOK43FW3JU0cJlnHP7wHqT0b8JAeOq52WS5RB84S4qNsceU/Hj0ATQwL2FX1ToXqwa2v2cwQQ+EHyjTOFqF19Vf3JO/ntg2eYtKTbFksH9xN7es/EM2pnDdfYzoHlZmMdmwo9ftoLizDi8AqhBs8Ja4DK6jLsLcXSVMAdI15EP/FdrXavDdwr/7lmyP2/H00ScX6xnHmnLWlVobMvxvuXsXvGrtARudw1abdMW1uj1gjc92iD7Z8vnQ4MJgTIC2LW8BuBsROP7sZD9gnEs5VCDXmqkRDVUvxmYfq4Eyyz+rrjw/+OrzxP1QAlOXF+mP8vUZFaoUAY3S4Ox/vbbaXxn0xajdpuendo9lXrbLc0+BS3wur6esDpp4DeL6AQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

No feature change, convert them to atomic so we can update them without
holding the LRU lock. This is a prep for folio_inc_lru_refs(), which
updates them via lru_gen_update_size() locklessly. A temporary underflow
is fine: lruvec_gen_size() clamps a negative value to zero, and the
counters only need to be eventually consistent.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h |  6 ++----
 include/linux/mmzone.h    |  2 +-
 mm/vmscan.c               | 25 +++++++++++++------------
 mm/vmscan.h               |  2 +-
 4 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index b68b971d5a25..48d617bb04e2 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -287,11 +287,9 @@ static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *foli
 	VM_WARN_ON_ONCE(old_gen == -1 && new_gen == -1);
 
 	if (old_gen >= 0)
-		WRITE_ONCE(lrugen->nr_pages[old_gen][type][zone],
-			   lrugen->nr_pages[old_gen][type][zone] - delta);
+		atomic_long_sub(delta, &lrugen->nr_pages[old_gen][type][zone]);
 	if (new_gen >= 0)
-		WRITE_ONCE(lrugen->nr_pages[new_gen][type][zone],
-			   lrugen->nr_pages[new_gen][type][zone] + delta);
+		atomic_long_add(delta, &lrugen->nr_pages[new_gen][type][zone]);
 
 	/* addition */
 	if (old_gen < 0) {
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 6a2ad0cff795..4e85bb520f76 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -554,7 +554,7 @@ struct lru_gen_folio {
 	/* the multi-gen LRU lists, lazily sorted on eviction */
 	struct list_head folios[MAX_NR_GENS][ANON_AND_FILE][MAX_NR_ZONES];
 	/* the multi-gen LRU sizes, eventually consistent */
-	long nr_pages[MAX_NR_GENS][ANON_AND_FILE][MAX_NR_ZONES];
+	atomic_long_t nr_pages[MAX_NR_GENS][ANON_AND_FILE][MAX_NR_ZONES];
 	/* the exponential moving average of refaulted */
 	unsigned long avg_refaulted[ANON_AND_FILE][MAX_NR_TIERS];
 	/* the exponential moving average of evicted+protected */
diff --git a/mm/vmscan.c b/mm/vmscan.c
index acde45f8e02f..7bb32df20b44 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3413,8 +3413,7 @@ static void reset_batch_size(struct lru_gen_mm_walk *walk)
 			continue;
 
 		walk->nr_pages[gen][type][zone] = 0;
-		WRITE_ONCE(lrugen->nr_pages[gen][type][zone],
-			   lrugen->nr_pages[gen][type][zone] + delta);
+		atomic_long_add(delta, &lrugen->nr_pages[gen][type][zone]);
 
 		if (lru_gen_is_active(lruvec, gen))
 			lru += LRU_ACTIVE;
@@ -4035,10 +4034,8 @@ static bool inc_min_seq(struct lruvec *lruvec, int type, int swappiness)
 		}
 		flush_lru_batch(head, &batch_end, target_list);
 
-		WRITE_ONCE(lrugen->nr_pages[old_gen][type][zone],
-			   lrugen->nr_pages[old_gen][type][zone] - delta);
-		WRITE_ONCE(lrugen->nr_pages[target_gen][type][zone],
-			   lrugen->nr_pages[target_gen][type][zone] + delta);
+		atomic_long_sub(delta, &lrugen->nr_pages[old_gen][type][zone]);
+		atomic_long_add(delta, &lrugen->nr_pages[target_gen][type][zone]);
 		if (!remaining)
 			return false;
 	}
@@ -4156,8 +4153,8 @@ static bool inc_max_seq(struct lruvec *lruvec, unsigned long seq, int swappiness
 	for (type = 0; type < ANON_AND_FILE; type++) {
 		for (zone = 0; zone < MAX_NR_ZONES; zone++) {
 			enum lru_list lru = type * LRU_INACTIVE_FILE;
-			long delta = lrugen->nr_pages[prev][type][zone] -
-				     lrugen->nr_pages[next][type][zone];
+			long delta = atomic_long_read(&lrugen->nr_pages[prev][type][zone]) -
+				     atomic_long_read(&lrugen->nr_pages[next][type][zone]);
 
 			if (!delta)
 				continue;
@@ -4693,8 +4690,13 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
 	child_lrugen = &child_lruvec->lrugen;
 	parent_lrugen = &parent_lruvec->lrugen;
 
+	/*
+	 * The child is offline and the lockless updaters, which hold
+	 * rcu_read_lock() over the update, avoid racing with reparenting,
+	 * so the read/set/add operations below are safe.
+	 */
 	for (gen = 0; gen < MAX_NR_GENS; gen++) {
-		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
+		long nr_pages = atomic_long_read(&child_lrugen->nr_pages[gen][type][zone]);
 		int child_lru_active, parent_lru_active;
 
 		/* Assuming that child pages are colder than parent pages */
@@ -4708,9 +4710,8 @@ static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec
 		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
 		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
 
-		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
-		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
-			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
+		atomic_long_set(&child_lrugen->nr_pages[gen][type][zone], 0);
+		atomic_long_add(nr_pages, &parent_lrugen->nr_pages[gen][type][zone]);
 
 		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
 			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
diff --git a/mm/vmscan.h b/mm/vmscan.h
index c2cea36289f3..6551f0a6691a 100644
--- a/mm/vmscan.h
+++ b/mm/vmscan.h
@@ -126,7 +126,7 @@ static inline unsigned long lruvec_gen_size(struct lru_gen_folio *lrugen,
 	unsigned long size = 0;
 
 	for (int zone = 0; zone < max_zone; zone++)
-		size += max(READ_ONCE(lrugen->nr_pages[gen][type][zone]), 0L);
+		size += max(atomic_long_read(&lrugen->nr_pages[gen][type][zone]), 0L);
 
 	return size;
 }

-- 
2.56.1



