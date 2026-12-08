Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21368606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7KLgneG
Received: by kanga.kvack.org (Postfix)
	id E2F036B05C4; Tue,  8 Dec 2026 15:24:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDFE56B05C5; Tue,  8 Dec 2026 15:24:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBC806B05C6; Tue,  8 Dec 2026 15:24:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 758B86B05C4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:57 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EA3FC1201ED
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:56 +0000 (UTC)
X-FDA: 85521944592.10.1D72F73
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id DBC8120008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:54 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B7KLgneG;
	spf=pass (imf13.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761495;
	b=kexa8UOJVTpKP533cywzU51FRcuhPXP9kJer0YHhviylGL2z4joyGX7m/C86Al9RXQhlxd
	j8DX9VX0G8X+xDLaQTCtyOrArvD2isHWV2UJpe4JuI+fx3Ql70N5JFhak0uN6pn6+xCGuZ
	aT6bMRnE1EaucyMjvSqF+q9JBp3w5bU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761495;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/yzsiNyrI83Bg1bPxC8dYj3t2W+xQDm+c3yrErb6Q/w=;
	b=MG0mw3FHKh4lrLuWkkpcfC2FPFih8g/5QgVH8Vl5DUNSBelIItp/CHVV80KNLwkykkB5j8
	O24Q8K0TVxnjvZ0do8tVik6IzDA3PwO/7CU6HQhyyDpeTrJtU/oYYmFeJgFCfvvhUZslnz
	Fi6tKRXF61GSo722+kgau+98BDShB60=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B7KLgneG;
	spf=pass (imf13.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A6669627A9;
	Tue,  8 Dec 2026 20:24:54 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761494;
	b=eEwsUFPULd9Cj9IArr2RujLmvjbTxiJLUusLg2iV8kBMbKFaBAlWUexToghvqz+w9bgO
	 MauWQDLkI6CJOyD6amPI7J6dshGmSUYqtC+rK+CGu6XIIzXA3qj2CT0zqFFvhU82F9sfV
	 oZMk/bzuK30H2gybnmr/3zZlnOslYKN9w01UCJFnXnNxrhvMhbrGXCvpgGwbgUuzd8MgH
	 x+noZWj//R+E/8Y/YexRSSCuT6rsiQs1XMG7W9auG32e/UAXcGPn5YQqkb5IwKGWC5z8a
	 t0ixNTL+2F+vtJE8JFxkhMiShnhyvvTCMBNz9XN/O/c8ZRNmldjgEuEu464JTm9CIgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761494;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/yzsiNyrI83Bg1bPxC8dYj3t2W+xQDm+c3yrErb6Q/w=;
	b=KexiLi5fppDLi6W1tpncAfMBUB3WP535cNamL4GwuDlXnUW/5PByvFiBt5eLMpTXN77K
	 /E5ZUrXJP3zP9XD2E6N4AQPnF2VoaynC2SwU5Lb7PuX4YXK0iAnbwFdPOYJuFYUCzjbjh
	 yHorEdKLyyYVfsHeklzuzbwK/njBm8PlrQ+Var6Pq4uwZu9iH4n3H/+oEq5FwC3L1SfFW
	 zceD/oi10l7gX7gABr/Fek9bZ9aINwEmkOsM65I7Rtz653+ZF2O7AhQeNY99MoY1sKAbI
	 h5EHwucrm/k5DzUjJPy0TLYe11K3PgBUy5V6TkC4vnCqCREHEgwGUKT1NGunGbGjKFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1780B1F00A18;
	Tue,  8 Dec 2026 20:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761494;
	bh=/yzsiNyrI83Bg1bPxC8dYj3t2W+xQDm+c3yrErb6Q/w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B7KLgneGUli8DAif9SwnQzFVXZthgOvsFsqW2bTc/CuASuziaB9883uJ65BXk0jnN
	 kKrtOpt255I7hGaulVxfDY6qdPzNMoopLbkA8EXuspyHQlKtM9/rgAEeGXwsVb/aBU
	 P/ceQtvdKoJb/Yl5pxO4FVTGkgdQFBm4FZ05U6B6vsR/t3KEeDGTIUCnlfecc811J1
	 r1fL1c+HbRl9oQKim5PuGTsqqN+LD4z3OAOt+eOlGWbrSkaAuIKvCZHt08I1NTTY0u
	 s1mmx6Eo3Z0Z43MJS5xItAy/gySjTylE5tKdM6BRLcvGdES7A1y7bg/vGNUph+f76O
	 /1F6SUx97Ayrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0F8F51591;
	Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:49 +0800
Subject: [PATCH v9 19/19] mm/mglru: make folio_inc_lru_refs lruvec lockless
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-19-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=8967;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=15lxfywPWqk8wBqcFpBH08lt3XYiGn4Xmh6N1kEybYE=;
 b=ynHoXY/5kRuP9XhPZUS+Yq2i/cdUwKLoQSSzYX9BiosttlVNn0mpI+sLDQgREJWbajoxzdGMo
 zY4lYpnnzrsC4nS49YhicaIXAyXJMA0VlvN+5igCUnncB/R/NKrX4yg
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: DBC8120008
X-Stat-Signature: dzkkime8zaabnyxmbttnj95zkpjnmjx4
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761494-63910
X-HE-Meta: U2FsdGVkX18lGNGj7OVmUND3GB7N4WtJSuag1o30EIvTtaINX5KyXTHJJnN+Ufg2rIH4gSfKaeJyE82U5o6IkqtZxR2XX+CDxEgt4NrtJZjNjT08VmFId9ryts65Z9waHy4LjANzwNMLVXK4brLvzNzmvzl7P/roLDgr0Zy9YITaXCYoi9zHT7SmdQdmtYdEZiITnpbbtFWhO4hKsCvaYsjXwrAF+uBUMO7dzCfPfJkwSJEmV+bCSA4xWu0doXPAHZ0QmlZCidZEYvFFXZT9QT4kL2gYUgZxCOMAMfTH7fDR2Z+w89UDyfyorXQAZWJh1sUXGkfZ06kPsrpDRvyTH5syJxM9J7BXqwNhikW+yKn/SK3jLj4ZDXUh5w3I+VA+HSQftC8n9X+aO/BFsC/vXyU3xL1eDWf3yNzr0WIxzACTyPCKr6w2HyVPIEKFgJg5uCqHzG7Wwc07zLw97kktxQ/tewCrHE/n8qI9E5O8BZdGgoBepZPozVrJB5ViVvMndsFMqF4DgG8W9weCjabYFghBMwM2fixGRNQB7rY4urDA6hZch+XtwgeKI1kVYlUAlXxRTjd7Qj3PyCEebcNBfH5JXc746UbksiwxZwzCQWZpkmjffgYMN9TXJbLudLjuFl1khCdYpUvYfAmD4Ia2QkfMiZb6gcaGOoDvWXSVUfuMpXetkIUc6mJC2sXZMG6KB3h7HEUF6QyCU38fpHXsIdDUj+6y4NX+jOsOK8u2fkJwANX4igkEY87Gz1Db2nYRB7YHcR9pzU3/ODKo5yU/JybsSV/teVyM5OOBGQB/kBkFed1dZJvSvpHwc9z3E5Whh77lwmpf4Ad8g4Jc+ehe5mDP3GvGv8r492fCWnHRYTaCVVcXYbJe2mCShDypPg5tqsFrOCsnS0zrGNBrGz0jmC7zsDn1pL2epV2rj65RQWvJnaf3wZSPtwkslYjtva+CH3hjjr8Vuw+xBDrvv9k
 Y4Nzrn9v
 nXaE80JtX/FNf6UXZOkSSCi214v/34TygppdbRnAV1KTAgMCikO+yXywuZtgKY/M+kK/F6Dm971lOvE9ORB8HpqbCVEF6fUwzKvoB8ZRS+OfscDplqTcDb7PHhGOMarAsGKmnqL/P36oL+mB3YnSuy5Ivdnty5oAIUUGsIaoatQbse6KPafkSs5gkAe1ZascF9NZJSRdDyJMghuTHlpHSpS3VVM++N7ngJObdf5+Yb3RVGoggfQ39i82HBwRR2Jtz//HSs+iTQoJrSbrFnr5AJXKyfRi6lR+jnMgIg7TGd40uwjgcGtbdpS/O972i7HjUEIIynuKC38t02/H674JdkIZofQpGoQuYyHUN5VVnB8jRYr2fjUVU0atVR5cQjMBsXTDvK32t6jDPFUX/qOzf7aSlB3cd9wC2DUO9fsaPk0joie8iJdlotSB4wE6CuFuwZx5YU7DlKMNVNMtiBRUAiJSe8q0RokXGvClTLhI/3LJSl3l6UbP0ndM2Y8Ho8ezDffMBiX18vts6/JjGVqOGaH2NJ6Pf+EiCHT0P/5/iSLiKYmiXtWbo+Wv7RkTCJK0GbcQrlXu9YCnN19KxhMNl9ZnBsSgNskpjsJ4/9A7WBKPaUaZyJwil3yCqnobnRpfyzP7pqi2s0Pil4h5lEFEMmuMPCFXTnMqkTSjiNhQbEY8OwXQB9+UxBAj/2SEFMwyMZUzllv53sIUnAcpF9fq5nVF8qZxaqLufe4VvlcjSI9FwpGiNHsXkZ3OVKfeypHqaN3RGZRA8Ohw9fjc/5qT8yD5PRqr1+WvPyo6JGxdowjHRzyCLm4RbhNLQ87tK1xs1yOv3z9efX1CA1h8S9DJsC2mE4NRGRrSrxO/gjdeIZM06rC4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The lruvec spinlock in folio_inc_lru_refs was only taken to keep
concurrent aging from corrupting the size counters.  This is no
longer needed: the per-generation counters are atomic, and the
active/inactive ABI counters are updated per folio and linearized by
the CAS on the folio flags, so concurrent aging can no longer corrupt
them.  The same argument is what lets folio_reset_lru_refs() update
the counters without the lruvec lock.

Use folio_lruvec_live_get()/folio_lruvec_live_put() to hold the RCU
read lock around the lruvec lookup, drop the spinlock entirely, and
update the active/inactive counters with __update_lru_size_lockless(),
like folio_reset_lru_refs().

Without the lock, aging can advance max_seq while a promotion is in
flight.  Generations are indexed by seq % MAX_NR_GENS, so the folio
flags can return to the value read earlier and the cmpxchg succeeds
with a target gen computed from a stale max_seq.  Recheck max_seq after
a gen-changing cmpxchg: if it moved, account the committed update and
retry with LRU_REF_FORCE, which promotes the folio to the newest gen.
The retry may count the access twice, which is acceptable and avoids
folio_activate(), whose LRU lock causes latency jitter.  smp_rmb()
orders the flags read, including the one returned by a failed
cmpxchg(), before the max_seq read.

Also simplify the post-CAS accounting guards: gen is only assigned
non-negative values after the old_gen < 0 early exit, so gen != old_gen
implies gen >= 0, and lru_gen_update_size() needs no explicit guard.
The active/inactive ABI update keeps its gen >= 0 check because an
off-LRU folio has no lruvec to update.

Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 12 ++++-----
 include/linux/mmzone.h    |  3 ++-
 mm/vmscan.c               | 63 ++++++++++++++++++++++++++++-------------------
 3 files changed, 46 insertions(+), 32 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index a5c68584421c..01cc4da50da9 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -358,10 +358,9 @@ static inline bool lru_gen_is_old(struct lruvec *lruvec, int type, int gen)
 	       gen == lru_gen_from_seq(min_seq + 1);
 }
 
-static inline void lru_gen_update_size(struct lruvec *lruvec, struct folio *folio,
-				       int old_gen, int new_gen)
+static inline void lru_gen_update_size(struct lruvec *lruvec, int type,
+				       struct folio *folio, int old_gen, int new_gen)
 {
-	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
@@ -443,7 +442,7 @@ static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
 	/* use the refs from the atomic snapshot to avoid raced update */
 	refs = lru_get_refs_flags(flags);
 
-	lru_gen_update_size(lruvec, folio, -1, gen);
+	lru_gen_update_size(lruvec, type, folio, -1, gen);
 	if (lru_refs_is_active(refs))
 		lru += LRU_ACTIVE;
 	__update_lru_size(lruvec, lru, zone, delta);
@@ -462,9 +461,10 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 	unsigned long flags = READ_ONCE(*folio_flags(folio, 0)), new_flags;
 	unsigned int refs;
 	int gen;
+	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
-	enum lru_list lru = folio_is_file_lru(folio) * LRU_INACTIVE_FILE;
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
 
 	if (lru_get_gen_flags(flags) < 0)
 		return false;
@@ -485,7 +485,7 @@ static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio,
 			new_flags |= BIT(PG_active);
 	} while (!try_cmpxchg(folio_flags(folio, 0), &flags, new_flags));
 
-	lru_gen_update_size(lruvec, folio, gen, -1);
+	lru_gen_update_size(lruvec, type, folio, gen, -1);
 	if (lru_refs_is_active(refs))
 		lru += LRU_ACTIVE;
 	__update_lru_size(lruvec, lru, zone, -delta);
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 42afb5375c27..14c58bbd1606 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -540,9 +540,10 @@ enum lruvec_flags {
 #define LRU_TIER_MIN		0U
 #define LRU_TIER_MAX		(MAX_NR_TIERS - 1)
 
-/* Access source flags for folio_inc_lru_refs() */
+/* Flags for folio_inc_lru_refs() */
 #define LRU_REF_MAPPED		0x1U
 #define LRU_REF_EXEC		0x2U
+#define LRU_REF_FORCE		0x4U
 
 #define LRU_REFS_REFERENCED	0x1
 #define LRU_REFS_WORKINGSET	0x2
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 68a9bce9f1d6..d8df7c24422d 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -876,42 +876,39 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 	long nr_pages = folio_nr_pages(folio);
 	struct lru_gen_folio *lrugen;
 	struct lruvec *lruvec = NULL;
+	bool aged = false;
 
 	/* The active threshold should be above workingset */
 	BUILD_BUG_ON(LRU_REFS_ACTIVATED < LRU_REFS_WORKINGSET);
 	BUILD_BUG_ON(LRU_REFS_WORKINGSET <= LRU_REFS_REFERENCED);
 
+retry:
 	old_flags = READ_ONCE(*folio_flags(folio, 0));
 	do {
 		new_flags = old_flags;
 		old_gen = lru_get_gen_flags(old_flags);
 		old_refs = lru_get_refs_flags(old_flags);
-		file = folio_flags_is_file_lru(&old_flags);
 		refs = old_refs + 1;
 		gen = old_gen;
+		file = folio_flags_is_file_lru(&old_flags);
 		if (old_gen < 0 || (!flags && !old_refs))
 			goto out;
-		/*
-		 * Lock the lruvec if the folio is on-list. We are already
-		 * doing lazy promotion so in theory we don't need this,
-		 * but for now, concurrent aging would still corrupt the
-		 * size counters.  This is a temporary limitation and
-		 * will be lifted very soon, so the lock here is not a
-		 * performance concern.
-		 */
 		if (!lruvec) {
 			lruvec = folio_lruvec_live_get(folio);
-			spin_lock_irq(&lruvec->lru_lock);
 			lrugen = &lruvec->lrugen;
 		}
+		/*
+		 * Read the flags before max_seq, paired with the store of a
+		 * gen, which samples max_seq first.
+		 */
+		smp_rmb();
 		max_seq = READ_ONCE(lrugen->max_seq);
 		max_gen = lru_gen_from_seq(max_seq);
 		if (old_gen == max_gen)
 			goto out;
-
-		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC)) {
-			/* Promote second page table access or executable */
-			if (refs > LRU_REFS_REFERENCED || flags & LRU_REF_EXEC)
+		if (flags & (LRU_REF_MAPPED | LRU_REF_EXEC | LRU_REF_FORCE)) {
+			if (lru_refs_is_workingset(refs) ||
+			    flags & (LRU_REF_EXEC | LRU_REF_FORCE))
 				gen = max_gen;
 			/* First access only defers eviction of an old generation */
 			else if (lru_gen_is_old(lruvec, file, old_gen))
@@ -936,20 +933,35 @@ void folio_inc_lru_refs(struct folio *folio, unsigned int flags)
 			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 
-	if (gen != old_gen)
-		lru_gen_update_size(lruvec, folio, old_gen, gen);
-	if (lru_refs_is_active(old_refs) != lru_refs_is_active(refs) && old_gen >= 0) {
+	if (gen != old_gen) {
+		/*
+		 * Gen-index reuse can fool cmpxchg(). Retry locklessly, accepting
+		 * an extra reference to avoid folio_activate() latency.
+		 */
+		if (unlikely(READ_ONCE(lrugen->max_seq) != max_seq)) {
+			flags = LRU_REF_FORCE;
+			aged = true;
+		}
+		lru_gen_update_size(lruvec, file, folio, old_gen, gen);
+	}
+
+	if (lru_refs_is_active(old_refs) != lru_refs_is_active(refs) && gen >= 0) {
 		enum lru_list lru = file * LRU_INACTIVE_FILE;
+		enum zone_type zone = folio_zonenum(folio);
 
-		__update_lru_size(lruvec, lru + lru_refs_is_active(old_refs),
-				  folio_zonenum(folio), -nr_pages);
-		__update_lru_size(lruvec, lru + lru_refs_is_active(refs),
-				  folio_zonenum(folio), nr_pages);
+		__update_lru_size_lockless(lruvec,
+					   lru + lru_refs_is_active(old_refs),
+					   zone, -nr_pages);
+		__update_lru_size_lockless(lruvec,
+					   lru + lru_refs_is_active(refs),
+					   zone, nr_pages);
 	}
-	if (lruvec) {
-		spin_unlock_irq(&lruvec->lru_lock);
-		folio_lruvec_live_put(lruvec);
+	if (aged) {
+		aged = false;
+		goto retry;
 	}
+	if (lruvec)
+		folio_lruvec_live_put(lruvec);
 }
 
 /**
@@ -3599,12 +3611,13 @@ static int __folio_inc_gen(struct lruvec *lruvec, struct folio *folio,
 /* protect pages selected by the tier PID controller */
 static int folio_inc_gen(struct lruvec *lruvec, struct folio *folio, int old_gen)
 {
+	int type = folio_is_file_lru(folio);
 	int new_gen;
 	bool gen_increased;
 
 	new_gen = __folio_inc_gen(lruvec, folio, old_gen, &gen_increased);
 	if (gen_increased)
-		lru_gen_update_size(lruvec, folio, old_gen, new_gen);
+		lru_gen_update_size(lruvec, type, folio, old_gen, new_gen);
 
 	return new_gen;
 }

-- 
2.56.1



