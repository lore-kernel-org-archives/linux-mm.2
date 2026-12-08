Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C257606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5yNNeHz
Received: by kanga.kvack.org (Postfix)
	id 30A706B05C0; Tue,  8 Dec 2026 15:24:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 293DF6B05C2; Tue,  8 Dec 2026 15:24:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BFCC6B05C4; Tue,  8 Dec 2026 15:24:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C55F66B05C2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:55 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 50E6DA01F1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:55 +0000 (UTC)
X-FDA: 85521944550.14.FC9B682
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 3B882180013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:53 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G5yNNeHz;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf06.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761493;
	b=Z3L6imhYvwc61o8v5H7mCrSMYk/heTqfXn2RffeBi4yaxPc8gzHxJYFp+BrVCqhFHXMFur
	6KFoc+CuqL1W2tFrN5KJpYZSPeqFnd75fvTlxnTH56BJWbsbCnzUY0iGmACgmOeDiTL+Bz
	2HfarE1B70K/tBYFUKh2me1nHjVlzSM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761493;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7tp25EKAzHKKQh9nknx4pI4858qQ7pKtVOBbH4TsIEs=;
	b=jwQ4vs1GNZEDzCG3HBUdK9lvtkDyvA/stTYT5tueur9f8MOH7CIUu9i8/7RmI5F0B+8OFB
	UQrt9FpDCAB8pzs/dafdn4LAUGohMBwKs779AQ3VBpfcmkg9UFZZCtKAPpTp5KQl1uOVOa
	YTMkgfTuVocQf6v7E7KdSqC98DZb1T8=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G5yNNeHz;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf06.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A50F627A2;
	Tue,  8 Dec 2026 20:24:53 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761492;
	b=glTptc2TxAT/gVnKgkwe85nhvYnn1+8j0n7NTMtoN7HZxhgAdJTuHXyAvZzwvLtPl2VD
	 uiKa52Nf+5FO8wO/KSPUCMkOtfmBJ0d386wl0wiGwai0qS66nDSCuPUVrMQ4CY37YaRKC
	 xWm6PcYh91upCa0g5QdLu7LH1PaMdjORdULB/ai2RU7jSE5Qe/efVfuF5vgRD55DW0vR/
	 LCYAhN2d7y6coICUTwk1clOeBRamVuCycKQ/V/heiZNZvkWuEWWH1RzdRycftVt8BuMQv
	 fZ0OHT51clWTmN08ZqqIz5TkCIkPPJir3Ru0W+Ze9JMcq4TmYTySfip4heuanYMYPSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761492;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7tp25EKAzHKKQh9nknx4pI4858qQ7pKtVOBbH4TsIEs=;
	b=hFumoT2Jva43OLztbgHipVIH/bA3osSky7fnwO595CYIA/KY3YO7uURu+iZhC4KT/eXB
	 c6Z1FqJro5jT6fiGLx/6wk1KryGAG3JLy+bQzCTb5ZcUMJpDQVMRiEyKa2UyDx+wnOfSo
	 nLewkRRYIkuP/ww+hk95LhqbyF3+XmjwNPz6VdVHly8fsAUerXPGjTxX786U1Eyiv0awJ
	 HkJmaJOk4M08KwWqTwlsLL2q9/LV4E/YWLoyeCOeCvdZaO5tF97xBhaEbGe5CeY0fgAOj
	 42Cu6ld0o9Xi0X0tOeiVya8K/vJEDcNEyXsXSFGeQXAsTMhx0C6RgneInVt1mvUTpww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 018EF1F00A06;
	Tue,  8 Dec 2026 20:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761492;
	bh=7tp25EKAzHKKQh9nknx4pI4858qQ7pKtVOBbH4TsIEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G5yNNeHz1P0LHZ8Zf7gHrBA0FEnaAmdtW0JevS7HXKXO81OYQ8vokWrIfzxiQg9BE
	 6OFuJGqrE/m+I3zPb1k2d0aNDWjnjLhINWYDxo8b4meuWcLV16sZGlf4qCl1CaWwkf
	 Ux/tE9mcp0cNJurbyHXaL4TtWZQbffqF2x0j4QEQQdVQt4UCneoo/SRZGSnBUWbtnX
	 kgRFegbhXoJhhArF5HpkNKNbnag93PeNrJy7mY78l2WxqACZfhJSvfBNDD37rgxxl2
	 pengI40dySk4CTkFjVLFgENC2JoxfL7MaR0tC+TsqkOas8XDImCGp9+cH9aLDhr2nY
	 gVtZEpQSj3zsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05C0651582;
	Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:45 +0800
Subject: [PATCH v9 15/19] mm: factor out folio_mark_accessed_vma()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-15-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=2672;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=PUrjVo1htCMLxdIAz2Y0t1IO9U9QoX2Is4xdeFrrmWM=;
 b=GjuKEB79XbLKmHQWZFARNEai7NuJtbFGkS502cydf5o7dxcS1Jlvj3Xx23BAvL35vq5VKrtLW
 zcvA36nAn0tDGqyshNFv+qSUsmpmykJJB9H02iugdXsB2GqaEdH09YP
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3B882180013
X-Rspam-User:
X-Stat-Signature: yq9zeqqftq5cpta1fgtb8usaypft85u3
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796761493-457632
X-HE-Meta: U2FsdGVkX19vHB5Ag3ZGRonqIz5sEafE9MJ/EmKyz6Vo0nEl3XliI8ICKbHnQz/Dcqvyzr3i1DRP6t4cplTp2iAwn/jh0JDW9ohk8cgn49uvIoYRb8g2q/Em2Okof4KmXSxKyaDXJthtc4nmYtZukMEQtnvirqkj0a9lquBgpKsWEB+YpEkboreRcWlKx2CbHJZcjFVZ6AowbWAosm/chp37BuD93Hb9lsK5ruhNIYZjjG6xKMXic+xOTv3HbxqobrXVRPVv0TKzZXk2m0R/uEGjhZj1Wnn+nTnGez+cx/iyWZNeNMmIGvGoeEqnJT3FYtPHI4IPJLXfqHgEa63TJpt7j/N21VybvDnUFnJcmL+r1h+HNa9ZnVnLrRfMOy/rm+SfpQ9ilP8yqdXIkWus5ryDbcGKWSYZ8IrtprJaP1i6mevtF2FI2wjSzai0JuPPjF3JN4oBpyzit2DbfpAuKdK5wNTgeTEm0fDn44qpadGD/l+waTnzEWhv4O9NZhbP75CJtNO2M8MszIWPif7x5C3zVnMaxjxpRhrk4xcEJyY/8B0n24CGnGfvi2TNMJcei5Bho8iN4oM0DS95knlYVh8dw17jf9MBgEVGIKpHGLCfa70DTTd0HzcYriEK9hpMYh/6CPbSDPq+q0a+rsaYuANe8R+IWmSZ/qUr5w2SQovGklL75D5O68qHi6IvcI6XECQbLQWAExW8u63E5m+5ZOG+26AYrjZgyM4F7LkLuCvqiC2Zp+3A/T8ooZP3Lfx/GUAmqSn+XXm2IiC/QWbrDUJQV0nXCNc9uDfuQ7Hj4wEHXCTAHbwFWu1PnyNfNfDFueOoqEu4j5kBn1t1rHCBIfkcJmH0Kez6T0LOuUCOyetcK47wthdqcg9SiiZEUBhdoNX02pV3+tVXO84DR/O8chFgeIL3rloe0XhBXrrkfdyZRnPkkCptDZprp8vTp2Xr9QIqGLPUeIY6dyjw8AW
 xHOPG7VW
 9p8vD6QzREiohMy0wZYRuMKWrvk2ikEbuRwWnuvZS/OpicOLlh6HMeOUTt2VLl2T3skIkz0Qpkz3tPlwILAFT9F6PCH/T6mKmAedNWReXmG1jY9lJEDq8XW/R5pRMdVGaNwibVtUT/nNINpFrHuWD7wenaVMfjvoR+qXRgY81qkLZF5A+PN7x2g4cUD1LfMpSk0tExOHxhJ0NOu2uiCP5tmb5MdQjIx9enggvybJQw0cP02H4jHGX1iKJVU5039FjjneaxlDIK96POQQ1XqPGwlLK6bj2WILKxzUxdSJxQNCIheCfCyvWhLpFZBuIpfx3Ot9GqwkOPgwV5wsgaH/YwShkOdap6kvhbfDqEPzsal8LHxH+PSTRX6zenAvX9POnZo+mKapbTcmyckRNiRI1uq0hH4f8cT313zKqqlQxWpLHD6oyxa2Z7WMRYDwOFuYjbZT8MVs3rB8rWutM7QfZ1knDBit8nFTjWQRdhibC+0ryQ+cqQ4DpxGD+EVzZQSrRqixtB8CndXFyzh1ZiBY8PmYHGlkuRbx1WEeEyD9LeoVFtkoQ1z5ULJzdByQHQf5AXbzleGRQPocjg+lcrciJ8fatS0oqBZcfUraUDY/42xXzmP9pn8ckD1V1hxPHOvC4T114OGqB/XgdL68GWzn2p54NrDa8BtZufbOV51UVTGUsL515rprWotJu9PQ49vKwiqWlXxNX319xS+jjjTlWFHgbw+xyj4U1BT34pkw3vCeGZhW9HvbHXAecOqO+mF0turDR19U16JnmPBqVNqoyrmSyWNXmmijiAip4ZJwsZTpkIPqQIivHRUYt6A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

The zap paths translate a young page table entry into folio hotness with
folio_mark_accessed(), but only for a VMA with recency: vma_has_recency()
is false for VM_SEQ_READ, VM_RAND_READ and FMODE_NOREUSE areas, where an
access carries no recency info by definition. [1]

Factor that rule out into folio_mark_accessed_vma(), so it lives in one
place instead of in every page table walk that feeds the LRU, and convert
the two zap paths. The huge mapping split paths will follow.

No functional change.

Link: https://lore.kernel.org/linux-mm/awXABa3dYhEN0YEt@KASONG-MC4/ [1]
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 include/linux/mm_inline.h | 12 ++++++++++++
 mm/huge_memory.c          |  5 ++---
 mm/memory.c               |  4 ++--
 3 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index f63999662f77..2d1c5b7df21c 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -792,6 +792,18 @@ static inline bool vma_has_recency(const struct vm_area_struct *vma)
 
 	return true;
 }
+
+/*
+ * Mark a folio accessed if the VMA has recency: accesses to a VM_SEQ_READ,
+ * VM_RAND_READ or FMODE_NOREUSE mapping do not predict reuse, so bumping
+ * the folio's LRU refs for them may even hurt the performance.
+ */
+static inline void folio_mark_accessed_vma(struct folio *folio,
+					   const struct vm_area_struct *vma)
+{
+	if (likely(vma_has_recency(vma)))
+		folio_mark_accessed(folio);
+}
 #endif
 
 /**
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 0a2aa6c69abb..3ecd9cf4b666 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2526,9 +2526,8 @@ static void zap_huge_pmd_folio(struct mmu_gather *tlb, struct vm_area_struct *vm
 			    mapping_can_writeback(vma->vm_file->f_mapping))
 				delay_rmap = tlb_can_delay_rmap();
 		}
-		if (is_present && pmd_young(pmdval) &&
-		    likely(vma_has_recency(vma)))
-			folio_mark_accessed(folio);
+		if (is_present && pmd_young(pmdval))
+			folio_mark_accessed_vma(folio, vma);
 	}
 
 	if (!is_present && !is_device_private)
diff --git a/mm/memory.c b/mm/memory.c
index 90fc7c395124..94b0b1921f54 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1762,8 +1762,8 @@ static __always_inline void zap_present_folio_ptes(struct mmu_gather *tlb,
 				*force_flush = true;
 			}
 		}
-		if (pte_young(ptent) && likely(vma_has_recency(vma)))
-			folio_mark_accessed(folio);
+		if (pte_young(ptent))
+			folio_mark_accessed_vma(folio, vma);
 		rss[mm_counter(folio)] -= nr;
 	} else {
 		/* We don't need up-to-date accessed/dirty bits. */

-- 
2.56.1



