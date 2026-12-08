Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D62B606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 20:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAIgtLuS
Received: by kanga.kvack.org (Postfix)
	id AFB1B6B05C3; Tue,  8 Dec 2026 15:24:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAAD36B05C4; Tue,  8 Dec 2026 15:24:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94C776B05C5; Tue,  8 Dec 2026 15:24:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 66B146B05C3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:24:56 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CB9FC1201ED
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:55 +0000 (UTC)
X-FDA: 85521944550.21.DFF2EA4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id BF9BC40009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:24:53 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GAIgtLuS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796761493;
	b=nAii8cfKSK3W1gNzDBDlOdVca0qppwcYFTq2Mu2tU/hUd2IAyrJ35cKKGPZ7WI94doFbWv
	bzRfHEbhjaYLcipSVVEjE96xYcRLiIY5E+yPDrfOmaSVyaBLq1wTrg0g7QkQ4vZcek5HLm
	UmvRyp1LM5v5YNgdK9xUKbu5M8Kjc8E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796761493;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RAW8FgFRGeSXWS7Xdk79dMVVnsJYInLxtskUmaonn0Q=;
	b=UM/YhDGQvwlgHfB5aB6TelTcx9SaYSENA2opxQ99IL+oN6jKRvW3PXDRzI2DnGMlw1pjBw
	Or9Jl9SlFWSMxIHmIW8YT/K17MqQMS2+LKdrULv2XkJja9p6Ym/7q0xZDBmy8FMa2uvgo/
	UrImMg3JGhSv0lg3PkQXlvYCvbArSKo=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GAIgtLuS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+kasong.tencent.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+kasong.tencent.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 934D7627A1;
	Tue,  8 Dec 2026 20:24:53 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796761493;
	b=HWxbdZC43TNpqPdyV8yDfrhPJ+7XJUjTsxRQbxsdypjucf2ND+6ovCkEA6uGRiShXk54
	 VSDpbV1fLoI7WMtdYdXB8p2vaGKAp31XIfzS4lpE32cTE8EbNSpnk2nfkJVfDfMNRTWjg
	 iJ1WZX/XILJpWaVuT2KYL1cDr5qeT1dSaBOqTKn+6ll6rAYCsLd5+CdR6gk4pNsk+kjHH
	 TAfEySC+Cc9xu792EJ/4/QJJ995xth1isEu7wjEMAJLwpFe5p9AnFrJCdfJS4pm5D8lwU
	 W02hYOO7RcHzAcGoq4vexJW+bKRPuzMZ5Gu0rajhXrG2a76GxPOLKITLxKX/oH3Wt7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761493;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RAW8FgFRGeSXWS7Xdk79dMVVnsJYInLxtskUmaonn0Q=;
	b=TJUkZhCbJRdtf8RdBDF7PF61IaD+EHzDU//1rXg9raD0nU3h+dUgYbin0qYeJ6hrhcIU
	 J08cHOYvTpFYq4t50H6UvK4xF/LRlAoTwpvv8iuAryjsjN2L6gVwg7DOdscMOqG7+cGG8
	 a/UzOlip8forGlGJQqmeW2wI2sSb72gr+GrSRZWZ2NebXBrur4RmVyOuh+zHq0Mm1dYB3
	 L446fwPFmgkyTZ0zlFpbJLFBMJjBp3dNF4ep53ZWxKo7tK+lX3MkmjiZoj2UA1MzeOEYw
	 4MTpOJ1Q4wYqPJVdGRNJxI6Mw64/FBQ1b0Qlwxl7CXfNEHvdqAS3iZEIQAoRZ1loNKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B7BF1F00A25;
	Tue,  8 Dec 2026 20:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761493;
	bh=RAW8FgFRGeSXWS7Xdk79dMVVnsJYInLxtskUmaonn0Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GAIgtLuSFuQbPbHUw36IDsyqKnbygB9XsgziyN8nA8FDlryMpBIfUCqS30YjdYidL
	 RXS9X6PVyISYHWnO9tHbroKHKYEidKfwwTx2ZOjF/cmVuDd9T+Jb6WgQnJkhzvY2A7
	 ISBPHupCAWfRgG5LquuNWKuIi2n4cYVt066znc3BWPWBX7O1DEWhiqkajaB2wJhUJs
	 xcD9bZbXQ4psHgFnu06Cu6J7g/7kUXfktw65oUWkTxOmRUzGJ+9fWa5PjRUKZBtoTh
	 vWnv0cbggNpz3beYEQLbBP4lZ+8eDKWomwF/CjdKWKubztV9/ii9tNDU3t94ARW66u
	 Knat0BmU0hLNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 612945158A;
	Tue,  8 Dec 2026 20:24:41 +0000 (UTC)
From: Kairui Song via B4 Relay <devnull+kasong.tencent.com@kernel.org>
Date: Wed, 09 Dec 2026 04:24:47 +0800
Subject: [PATCH v9 17/19] mm/mglru: make PG_workingset helpers work based
 on folio LRU refs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mglru-fg-v9-17-9a20fce0c70d@tencent.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796761475; l=6339;
 i=kasong@tencent.com; s=kasong-sign-tencent; h=from:subject:message-id;
 bh=svWiRKb1niYSMI+jjfeXQxW+WdXUuoi6oI6E9O43MWs=;
 b=oAmmJRXyC3MvU3qWq/cw7XvYq2wenEWC6cNE3f3UPa5LI7xItNkNteMNcSRHVSeT/LWIyhlUZ
 AnpwltwA700DNhHCEPpV8jWwDHS9qcNsW7GN+Z+L+FRbYBLvzh+H1QR
X-Developer-Key: i=kasong@tencent.com; a=ed25519;
 pk=kCdoBuwrYph+KrkJnrr7Sm1pwwhGDdZKcKrqiK8Y1mI=
X-Endpoint-Received: by B4 Relay for kasong@tencent.com/kasong-sign-tencent
 with auth_id=562
X-Original-From: Kairui Song <kasong@tencent.com>
Reply-To: kasong@tencent.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: dhz6zhw14j9utmd8ag1ohxgfgjsm386i
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BF9BC40009
X-HE-Tag: 1796761493-787151
X-HE-Meta: U2FsdGVkX1/xahCQPE6gc/RaqfQYJlaD/7m445Kg5HxQtNaoqxYSHom7cE7fgnVNHbVmBozNX+0JqoJL1nEJlevPtP88LI4z6dTPmH4TTDiTpY6fourQpFeM+rUX+BZJ4ZYpBUV4QTdUwiz3RTq9ovQIF2PnEdZX/ASY8R/5e3pvSJBms7kB9cM7d+oLjHOFnJ6q04qnwyiwzD9aIGgcXa4SjfEKk6gMWhZxGNKGw6+O8DdqNCTjeu1ptEsLuK6RI/SSanCJlaB4hklLzkU7ollxPaBQc0D2Gm4pbwJ0N7OdVtomjAO3gSt9jEnwKhFlOuQI/+MWM5AFEHRBzBxCCNErUquDtox6OJcTLPKV2eCskJNEGERfDhL0moLemJ5g5LnywZ8bMLBUFsBEJ5lLJaNDHamLJ9dTRKtnKuxKOwraRFNpivCG5+/Wy197vC+M2+u/U1CxKfGfjRak/POBctZE192Y3QiyfCI3BYbFfDKl8H7dzUN6B4rSvbjDBKs/HRdrpTGDObGdjwprc0vIki6ovJWa3XbybEhkcotNoeHJYOF6sqRqYla10fkuq8voxuUcWHaLSB6x6qv7FZbNlu4NLTMoS0A/G5udiS/UHagCdHkZqWxtMtBvJuUPnxhCusaMaq9xh9wAdZzqH/VPszl70dgE6wisdXu30Da7AT8GE3E18OsyNVe6MI0zJ9Io8wt8mXc9IFa440aN66XG7Iw22unJftbik/2jcEO+fSpGlD1ZnUlU97MCyfHwBIWvJ/O0EwyCmVRo0wONDRhIYK5jqI47GQb4pEbiy+cu3wHlzbEtNEWGIWQf7bb1xvy88jpN3T0c0nhyWukB9/ihwb19cAytemZt4kaH4KlrCAYalz150Swcg/J7FoS2avktcTOEP1/dm7RMdzdSgW3muvLymzCLfz3nk6kJsIuud2xqcFcpDsyH9DWeGBaQuwp1xwyeVgdd3A4OzMRxCV/
 625NKfmq
 sZZtAHVRFvBq8rikxjW6w4nlUs3WjcrQNi/xJIoShiY9Y/T47XL1CzczSq8EAC/mNbXQWqfU2zQBM0PRKIl4/by+l+md/bta4WF4k8i5oP91T5w862XepoeTnoLo9PKoh6WBDB4vMKHIHBsgAyAFFu3pqCPutSeYV4j6d/dbmaMMORZGXEg1xLY/qAqBx6PXrIEhKqiPTPocDCwcl3PeU5JH4/ujrDAtrqjXlmVaOsOl4pRsRCmW24UCh0dXon3npZPcb7eEnIpBmQuAv4UKbfd9pFm2AR+0a6/0PV01bJoQpmCQ+Wl2ggyS10kpqrj360y5NSj4Bg4LC123zL7M/GQ55wO83e+NUrk0EtU6vyTmowaswcgi5h2XS8nAQPX7ab/Hh5qKlK6NQwODUwgXrTd+gMGEKONsDuJrVOgytiieb0oRfYDhCFcUXf54VZ43mogzJcDkRAFaz9KaZahsKm47tI4d+jb+cwyRA7X/7Al9MMy75m7Iy6Xhg12JFQoC3F5eKmYZoHvjX/kAhNl2FkFOGHe0dv2i3uyYGVxKCzqaLkj0vldVhhXXpxMC37QcJmNVsZaNuwacfILMPKIFIn34lk/tJfEqAiZrEFvE6nPKsogxrdYxjelYQcLoi+z0VoJdXCCcMi6sjmSTRTM6fqgTW0Re5y+s/8zGJx+wSWQcIqFTkJRs8e3+Uqyo1N1032JXaDwBB19NQtfUGsstqMzMPD/Cd+T2qiX3l62byJQK/KM7LunntwVECwKGYJ5xzmVz4Zhj5+5m3mTLOfjvPAsJoedLPBeBveRSM82npx2i476apnrfejaydzLn405tBgJTC4NI7Hwe0WagKaV1qumtwvrQy2ZoH0YfT6x38PadID+G3MPseArl1T5WKgvFgHWYXOl5YQD1EprbK918TiEw2HDHko8sT9ebha4onCIBE83s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

folio_test_workingset() currently tests the PG_workingset bit, which
is only the second lowest access bit of the folio LRU refs count now.
Folios with refs 4 or 5 carry it in the LRU_REFS_MASK field
and no longer have PG_workingset set, so the bit test misses them.

folio_set_workingset() currently sets the PG_workingset bit with a
plain set_bit(), which also over-promotes folios at a higher refs
count: e.g. a folio at refs 4 is bumped to refs 6, advancing it
toward LRU_REFS_MAX and an earlier generation promotion.

Move both helpers into mm_inline.h, the test as an inline helper based
on folio_lru_refs(), checking refs >= LRU_REFS_WORKINGSET.

The set stays reserved for the classical LRU, as under MGLRU the refs
count is maintained by folio_inc_lru_refs(): it now warns when the folio
is on a gen list, where the raw bit would corrupt its refs count.

MADV_COLD, the one caller that runs on an on-list folio, sets the
count with folio_set_lru_refs() instead. The one PageWorkingset() user
in erofs is converted to the folio helper.

There is no behavior change for the classical LRU: it does not maintain
the refs count, so for a folio that was never on a gen list the test is
equivalent to the PG_workingset bit test.

This prepares the convention for follow up MGLRU change.

Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
---
 fs/btrfs/compression.c     |  1 +
 fs/erofs/zdata.c           |  3 ++-
 include/linux/mm_inline.h  | 30 ++++++++++++++++++++++++++++++
 include/linux/page-flags.h |  2 --
 mm/filemap.c               |  1 +
 mm/madvise.c               |  2 +-
 mm/page_io.c               |  1 +
 7 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/compression.c b/fs/btrfs/compression.c
index ad90e14032db..127c5ee38979 100644
--- a/fs/btrfs/compression.c
+++ b/fs/btrfs/compression.c
@@ -8,6 +8,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/pagemap.h>
+#include <linux/mm_inline.h>
 #include <linux/folio_batch.h>
 #include <linux/highmem.h>
 #include <linux/kthread.h>
diff --git a/fs/erofs/zdata.c b/fs/erofs/zdata.c
index e981e371d6c2..34ee41e1ccdc 100644
--- a/fs/erofs/zdata.c
+++ b/fs/erofs/zdata.c
@@ -6,6 +6,7 @@
  */
 #include "compress.h"
 #include <linux/psi.h>
+#include <linux/mm_inline.h>
 #include <linux/cpuhotplug.h>
 #include <trace/events/erofs.h>
 
@@ -1713,7 +1714,7 @@ static void z_erofs_submit_queue(struct z_erofs_frontend *f,
 				DBG_BUGON(bvec.bv_len < sb->s_blocksize);
 			}
 
-			if (unlikely(PageWorkingset(bvec.bv_page)) &&
+			if (unlikely(folio_test_workingset(page_folio(bvec.bv_page))) &&
 			    !memstall) {
 				psi_memstall_enter(&pflags);
 				memstall = 1;
diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 2d1c5b7df21c..56b9e5589e13 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -306,6 +306,21 @@ static inline void folio_migrate_lru_refs(struct folio *new, const struct folio
 	folio_set_lru_refs(new, folio_lru_refs(old));
 }
 
+/**
+ * folio_test_workingset - Test if a folio is in the workingset.
+ * @folio: the folio
+ *
+ * A folio is workingset when its LRU refs count reaches
+ * LRU_REFS_WORKINGSET. Under the classical LRU flag encoding,
+ * this is just testing the PG_workingset bit.
+ *
+ * Return: true if the folio is workingset.
+ */
+static __always_inline bool folio_test_workingset(const struct folio *folio)
+{
+	return lru_refs_is_workingset(folio_lru_refs(folio));
+}
+
 #ifdef CONFIG_LRU_GEN
 static inline bool lru_gen_is_old(struct lruvec *lruvec, int type, int gen)
 {
@@ -554,6 +569,21 @@ static inline void folio_clear_lru_refs(struct folio *folio)
 		folio_clear_referenced(folio);
 }
 
+/*
+ * For the classical LRU or isolated folios only: with MGLRU the PG_workingset
+ * bit is part of the folio refs count maintained by folio_inc_lru_refs(),
+ * a raw set would corrupt it.  The warning below catches folios still on a
+ * gen list, the classical paths in the switching window only see off-list ones.
+ */
+static __always_inline void folio_set_workingset(struct folio *folio)
+{
+	unsigned long flags;
+
+	flags = set_mask_bits(folio_flags(folio, 0), BIT(PG_workingset),
+			      BIT(PG_workingset));
+	VM_WARN_ON_ONCE(lru_get_gen_flags(flags) != -1);
+}
+
 static __always_inline
 void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
 {
diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index 6133966ba292..2b8582838a4e 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -551,8 +551,6 @@ PAGEFLAG(LRU, lru, PF_HEAD) __CLEARPAGEFLAG(LRU, lru, PF_HEAD)
 FOLIO_FLAG(active, FOLIO_HEAD_PAGE)
 	__FOLIO_CLEAR_FLAG(active, FOLIO_HEAD_PAGE)
 	FOLIO_TEST_CLEAR_FLAG(active, FOLIO_HEAD_PAGE)
-PAGEFLAG(Workingset, workingset, PF_HEAD)
-	TESTCLEARFLAG(Workingset, workingset, PF_HEAD)
 PAGEFLAG(Checked, checked, PF_NO_COMPOUND)	   /* Used by some filesystems */
 
 /* Xen */
diff --git a/mm/filemap.c b/mm/filemap.c
index 64eefcdb24b3..b529d7511cbd 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -21,6 +21,7 @@
 #include <linux/gfp.h>
 #include <linux/mm.h>
 #include <linux/swap.h>
+#include <linux/mm_inline.h>
 #include <linux/leafops.h>
 #include <linux/syscalls.h>
 #include <linux/mman.h>
diff --git a/mm/madvise.c b/mm/madvise.c
index 28ffaf921e9f..27a038652e99 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -380,7 +380,7 @@ static void madvise_cold_prep_folio(struct folio *folio)
 	if (!lru_gen_enabled()) {
 		folio_clear_lru_refs(folio);
 		if (folio_test_active(folio))
-			folio_set_workingset(folio);
+			folio_set_lru_refs(folio, LRU_REFS_WORKINGSET);
 	} else {
 		folio_test_clear_young(folio);
 	}
diff --git a/mm/page_io.c b/mm/page_io.c
index a57cdcf2892d..12deab296718 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -16,6 +16,7 @@
 #include <linux/gfp.h>
 #include <linux/pagemap.h>
 #include <linux/swap.h>
+#include <linux/mm_inline.h>
 #include <linux/bio.h>
 #include <linux/swapops.h>
 #include <linux/writeback.h>

-- 
2.56.1



