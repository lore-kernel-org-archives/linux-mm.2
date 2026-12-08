Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDBB8606A6B6
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c10cTS97
Received: by kanga.kvack.org (Postfix)
	id 10FAB6B05B5; Tue,  8 Dec 2026 15:24:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 023806B05B7; Tue,  8 Dec 2026 15:24:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E055F6B05B8; Tue,  8 Dec 2026 15:24:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B7CA46B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:48 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 42C001601DC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:48 +0000 (UTC)
X-FDA: 85521944256.24.A3F4B03
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 2439940010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:46 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c10cTS97;
	spf=pass (imf07.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761486;
	b=S85SEd+yCkWHvP6lI7IWDdVY6df8S2EI51xzYCkRdQa03Dgiy/dLO74107ybd4xj3UVrvD
	EjoN71l00Yq+BGup50Qj0pkd/iSj3XWzEF79ducQY5NHwfSCNmNHqb5uz04oL2Ew8CAj1E
	3jEO0TJaTuxEVo98qhJQXhZKNL17M2s=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761486;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BZDJzWrEiRAsCy7lyrbYT3s7JTvQDAWdo5klAW3cy8U=;
	b=LvFheX2J9SmY3yJjsIrzMpzyUZTjvpmG4XLcQiuNocYawKaD/9yGK2lrj0bL0qIk/PsiAW
	L+DHiRd3IeZUod1LCsHKav2A688GISEVaXfvs9gCVCCR/tsHi3CxDcagbYUqSe8aJZvfW2
	oIADEsFry5KgH6co3LZpz2BpJUr8ags=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c10cTS97;
	spf=pass (imf07.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B96244660;
	Tue,  8 Dec 2026 20:24:45 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761485;
	b=2LqK6h4GLdII+NmNW/LdUmA9ntBUJq4Xk+tyafHI6FEbICmr9au2mFw5pJiai+I+Otms
	 5bR2184OQLTBQLXDesMbTQqnRkEa+K0O3eIF9t2i2kO6tLDkfryTYgfWArRrzeoxLGvvj
	 eY9w1+yYaZxTQmxUfNFxpd/HLOx9WlqPF0SsLkoMS+YbJYWT+N66MAhuaFcA5tnSesnr9
	 hJMxk37+nLpfMWfe9xtTUtcc3YjbweQqUfEFsv7ukxokQtHTaZlgP4fn2m2hrk7FQZMBy
	 Su98EB3/cHEusc2mDJLQ8R+4fNnte+45SzaJjoBF2JdgdnfdrAhWkLq/TKOlIgi086w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761485;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=BZDJzWrEiRAsCy7lyrbYT3s7JTvQDAWdo5klAW3cy8U=;
	b=XdbtNhkX/azQbOcryZTKnbSgqa821PHZm4y/w9s+FO8kXgdtJzM0uZ7EvFK/nJ/gpvkr
	 ZI8Bw7LqIzxLtHDrqrCqRUB325hoUUIwsrfaJUbd+KaXY/urp5h8ymRmC9mgsHk6mFYl2
	 SRufG9vpVhSh1NCKGoBIKbkA55sJV/p7Vatc3T1zfiQUxCUMUxYiFJF3js59+nLR6WJg8
	 GJWS4lCDezd9HJawjRQ+sfpCJXd/sVl7aWzeaRXID2SmqM3RooOOoL4YU6pTzMWvb6l8v
	 SFZyj2Jf2yV/JNo0bvyBSGf7iEqh9JlsLSrQdKpnt85T1ee/mgmGh86GO+oIbxNn9mQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07C4B1F00A24;
	Tue,  8 Dec 2026 20:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761485;
	bh=BZDJzWrEiRAsCy7lyrbYT3s7JTvQDAWdo5klAW3cy8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c10cTS977MkQz4C/jqh3IIoTYXaBPodH5ZQPzrWqptaTakDaOPgUQSvHGXgq8YIF8
	 A4Usnk4n8kzevc5nuAuG60l4HelMXSFEGr4rwL//vI/ooZ32LU1emxrG7DgKHXCn0G
	 G7dL++GQCdVexsGKuYBO0+jhCmF9zEixEd+PtZTjF7bSWFUff5vdZU4YE+0hWTIt8L
	 chhaGYY+X8M+T1Z75tls0fz8RbzpVgG0+MnSkMcWqvNatojOuqzCh69jePUgWGL/x2
	 FAA3CrLmVCmnPLTTUnQ3vK2Q+dA1UUa/Oy+WuabZMVUTBGYqAHT6Wt8LYt1HffQsow
	 XI0wn5t0UxP6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4CDAB51560;
	Tue,  8 Dec 2026 20:24:39 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:36 +0800
Subject: [PATCH v9 06/19] mm/mglru: skip the flags cmpxchg when nothing
 changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mglru-fg-v9-6-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=4230;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=+aku5uL3wt+7vVZR5hXqu32xCy0jBH+yeyMID1dWwKM=;
 b=j6xbKFoYdd1pNIWAbb3Fm7dK6yoW2AZgRO6RH5pMBy5rvZ5CxMwrTToiQIQTeDYaSx7c0CqRY
 l1YA5MDHcINCowR2hY+V61FeCCy/2yVOZoNkFb16DnCsxtB59L7WC6T
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
X-Stat-Signature: wf9f7iifgznsny4injao5yqo18cob8db
X-Rspam-User:
X-Rspamd-Queue-Id: 2439940010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761486-748653
X-HE-Meta: U2FsdGVkX1+fjWarwcI7jn5R48D9GJAemopt9cpYoxUtWxNgqvG7e/5U71I3BFvrT//OwAwBw1QZqxbk+eRgCFv6YAtFn/10pl72RYX+KV2b7AaSk7XvX0xZzuvsRQbm2HQq/qh1NBkN5txGX//41eYs9/q0pPg+k5cVzGBWddI5Ff/peHyVAl8amTW48gu5DtqWADJkOmI6ETVd9I298F80TWzkAtmDTvb2uZXn3fbs9nSnrhPliiUHae/bSP4x5jpgS75B4nEeIUKI+EeQk1bvlOPN8/X4JVauIyFOFVzrCyFeIjt7k65+TLa3GpEjeCLMQv0NV/k8oGFD5nRoTvXJG/8mcVHHztpj4Ft/YygA20DyIfgtiViKsiGVkGUVeX4wSk6NWH1oM62MBxO0KZYOlavz6A/7dlsAjagU+RBu5Lyl/s++kJrRKq0vNJKSED7v35pfERnEo4FeKQzYB0Kpfyq+Vx76GGSHgCl3x2bhaD+lIDs5wAiFAPOaZl0w9Aew1WZmHZxUCkqt0KMQSpA8gdQBH/ameS56buv/dCT3ir/vaMJ3CuzTEn1guEQ8dwtDhClwC9MS/5n0Ot/PhEtKZjXo3dfYgWFhNU5B8vjeKoeZymO4FMUVJFuyKZmzcUdtFW+9VMbS9DXuF9NmqgDgbYxRKWhTHQgFuGQIZzHHg6R3ljpaxeo6fz8pGcQxNlE8W/suqM1yn9Crh4YP1ESxgBgvK7Qt4hB55Oy7SnHsYi14qjb+OY6/b5b7nmfRLQz2V9Y0qdgzww/0ltkFPJPyAAuCZFWS/WtaP19Dqrmu502HgvHjtzvyRca7tKuqO7fReteSEVEnmW6cNoDGASNbIMGcfP0cZ+j5j91r0Pe78C0PqLTz5FoNaRhYUdHU3JONcaL/KQvnX4TzJH0/0SjRU2mAJ+yQDuRuj1jylNDVtOExErAgmCZbusOAlL+jtKOpzgYXGISo6zuG9VV
 yWsqM4mW
 Q6pyA2/Z6ozGtka+KRcZUWOJEVaYCuWuJUY0lQNMmRwEUqUe3mwrGUtZU0SQMafQIwM00P4xSFR9t4sD3SA0pN7ZYMDmS8wkJYTR6s8YtnugRglnSwChzEgMpCmCvXFgP064HB3ycgBI2jbaMn8iQBXiHJ0btV15XH9Lf4N6oUmhYdwL11zOahEdxGbij/rINN6o4jwuIRJtAvZx5ay4on10kD7GKZgODNXlqnTeS8r/V26gzPONaeiBKjiBm5Ji/JIt7Xrw4y3oFINFDcAb2UZR8CVIe2JjiOVjL8+Wfb7QeOHf/FsmUvrM6m8HLtB1vy0zPwsFuLbUFzRxTgxRBgK6bLdmTM407qYET8bDnntT+jKR9MuUUDSkO78E7wF9doNiskmVABCug0m8hQSDf5ZGHgu8sQPuR5+M0+jr3ao4Rup4jos362KOySBfd1v9gzfebeScq4rhuVqV0pb560VZg22ILq3+A6szGVvYhFSRte0TmpxyFSdh3cciQYDCX9F9yx4uBA+yQ5nqcp/F2Rs/1u+QIrsUfJHU62tzSJIGbHPHx6wo1KC7ARBxLRVa2fX1wLhMjLLGen3INioKHKjUdcRq8UX/SAR0dJRmTWE7gkhV9wHyGztaZ8OZm5gxm5mzBjSeyh1ZjqGzinvnp71ZjN0nIEH70U01zu1i8AGzjX5J78l/+QwxAuLd2hUK50ZzE/pjcHXTnCoRZ6pnfycnopatPDYo9AQ8Dj+0fCKIsXGIMTtRtLdS8ZRtvjQtlsq/w2J0gC4KuPAxNknIM4q8EuKVDtRhyQWRt1qlBAti9+Kj4oG4uTDZcIC3fsx5RZewpGolBCmU0ZXmYb8eHOPATGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ridong Chen <chenridong@xiaomi.com>

folio_update_gen() and folio_set_lru_refs() always end with a
try_cmpxchg() on folio->flags, even when the new value equals the old
one. The locked instruction still takes the struct page cacheline in
exclusive state.

That is common in practice: a folio mapped by many processes is visited
once per mm during a page table walk, and after the first visit it is
already in the youngest generation with refs cleared and PG_workingset
set. isolate_folio() and the eviction paths also call
folio_set_lru_refs(folio, 0) on folios whose refs are already zero.

Break out of the loop when the flags would not change. The update is
complete at the point of that read: the flags already hold the target
value, and a concurrent change to them is ordered after it. When the
cmpxchg would have succeeded, the value written is the same, so no new
state becomes reachable.

What the patch drops is the retry. A retry re-reads the flags and
recomputes new_flags from the newer value, so it overwrites a concurrent
update with what this CPU wanted. For folio_update_gen(), a walker that
read an older max_seq can lose the cmpxchg against a promotion done by
another CPU, and then write its older generation back on the retry.
folio_set_lru_refs() can likewise clear a refs increment that raced with
it. Breaking out keeps the newer state.

No caller relies on the full barrier that the locked instruction
implied on the skipped path: the isolation path runs under the LRU
lock, and the eviction putback, the page table walk and migration each
own the folio or pin it via the page table lock or its migration lock.
folio_mark_accessed() and lru_gen_clear_refs() only care about the
resulting flags value, which is already in place. Note that
lru_gen_inc_refs() already returns without any atomic when refs is at
LRU_REFS_MAX and the folio is in the workingset.

Tested on an i7-13700HX with turbo disabled and the performance
governor. N processes map the same 2GiB tmpfs file (huge=never) and
read every page, then one aging pass is triggered on their memcg
through /sys/kernel/debug/lru_gen ("+ <memcg_id> 0 <max_seq> 200 1").
Time per aging pass in ms, median of 5 runs of 10 passes each, averaged
over 2 boots of each kernel:

  processes    base   patched
          1    32.9      31.7   -3.5%
          8   195.1     160.2  -17.9%
         32   755.8     592.2  -21.7%
         64  1597.2    1260.6  -21.1%

With one process, every visit changes the generation, so there is
nothing to skip. Before the patch, perf annotate attributes 53-58% of
the walk_update_folio() samples to the lock cmpxchg in the inlined
folio_update_gen() in this test.

Reviewed-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
[kasong: adapted and rebased for the series]
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Vernon Yang <vernon2gm@gmail.com>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 2 ++
 mm/vmscan.c               | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 48d617bb04e2..a86f680f1257 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -255,6 +255,8 @@ static inline void folio_set_lru_refs(struct folio *folio, unsigned int refs)
 	do {
 		new_flags = old_flags;
 		lru_set_refs_flags(&new_flags, refs);
+		if (new_flags == old_flags)
+			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 7bb32df20b44..c4b55e6f6ce7 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -3337,6 +3337,8 @@ static int folio_update_gen(struct folio *folio, int new_gen, int *type,
 		lru_set_gen_flags(&new_flags, new_gen);
 		lru_set_refs_flags(&new_flags, 0);
 		new_flags |= BIT(PG_workingset);
+		if (new_flags == old_flags)
+			break;
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 
 	*type = folio_flags_is_file_lru(&old_flags);

-- 
2.56.1



