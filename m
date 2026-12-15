Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3417606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GlaR0sGG
Received: by kanga.kvack.org (Postfix)
	id 7795D6B05B7; Tue, 15 Dec 2026 05:30:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7526A6B05B8; Tue, 15 Dec 2026 05:30:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61A356B05B9; Tue, 15 Dec 2026 05:30:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A82956B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:30:31 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 38DBE140EAD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:26 +0000 (UTC)
X-FDA: 85545848052.04.B186D39
Received: from mta0.migadu.com (out-248.mta0.migadu.com [91.218.175.248])
	by imf08.hostedemail.com (Postfix) with ESMTP id 1B258160009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:23 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GlaR0sGG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.248 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797330624;
	b=iP+tHW2JliRhOAAT57BRufVEOqIuDej4Mf3nJuEpwngd5/uGiLyl8lV7tGOCGJ8tgbO426
	giKf2IMxjqGkkrV9Wehl1VZEvfX9PfZ4Xyz9M392wDci9nWszMnNiMLsXZqblGVCx3zx/j
	wq5+JbCvaaKQqBinK/HBDQcpg8gu0f0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797330624;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AM5PlVkKsFcFQnsVhu0z9IHvYI8ckyCEBm1x6Szhkd8=;
	b=eNhfDKlpFnqm4ytgRqBfaciIMes05tQTZ6726Mbj7CpBoVmQ2xAELjlOdqFDD8yPioLCfr
	c0P/VfW0wx98CPANCJaBWHty0DKqmUb921uBz+qN8fr7uKEC3MTWH8CcyPvI81qEffJGrU
	YOGXTFy3MEDArRLeqM6OFSSLj71n9rw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GlaR0sGG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf08.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.248 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7a5qtq/t5fT9Okx+5DvnMyjjcX1ztOA+Zni/ZjSWVzg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330622; v=1; x=1797935422;
 b=GlaR0sGG/DCBy/dNdFftbOmteAt0ahtl56Kwmm7fliq5JqdfwbVQ3KBp/Gvoo65nZLlQn7TK
 9tlZm4YNZ8xalgeAWgykV38eoD8erE8MHyJcUkxdIHYhV9O0GNryuAP06iZ2KmhhNKZlQrc9jci
 lPXqLVgac1AM/IDvsyBTG7ng=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 085cfa0aa7be9232;
	Tue, 15 Dec 2026 10:30:20 +0000
X-Mizu-Trace-ID: 085cfa0aa7be9232
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 15 Dec 2026 18:29:38 +0800
Subject: [PATCH 2/3] mm/memfd: charge shmem memfd folios to the mapping
 owner
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-for-memfd-cgroup-v1-2-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
To: Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Dave Airlie <airlied@redhat.com>
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=2049;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=giifb1TriHn5EI2s/tVS3MopBAp4CQalA/HkgipsoaU=;
 b=MT5KzHwpaVvbA2mE1IseTFw7EQOj3fAplAvj1jcyOyvrXv1AszvLNqPvF3U2b37WkwleKgG4u
 sdPXGJCeEMxBKBD9EZ87AUexSNrH6bggSS/1lmwwoIModm2ro9+z81e
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: do3ucz8sknb4osw97k73p4qqssj45gor
X-Rspamd-Queue-Id: 1B258160009
X-HE-Tag: 1797330623-197657
X-HE-Meta: U2FsdGVkX1++GxYWM9Za3XidUfg8FfAYQYL3mdmha7XtV4TXlvm7R3ZxLIbtMWJgJP8i01tug2ZpooiRPQF9PisJjBh1iaHrKMrqGM5pw/U2j7HI5zoDc4jBSZMzQxY8oKkkBQ4ilig6u6a8WZ1RR3R4qKC3Tz5k0MVsEw09QTEfAdYjVVjbUM5v9ODMjwN5PKhjUHkigRUIoZsbodCa7xlwaHsqvzKp22kJfukl0M3FY5VCpZsVfIHO+9PL8sMuzYmzM9Yr5mKNcjfJXx+RBeCR6/5Hx0Y8UJf0Q3o5cyahHHlV8MAvXmrlIsIWADpmgn9izc2oQT+wQZ97n4UbgKGn0gW1ortd+448v8Zrj1cItjbo91eDrqQpai6vJJxNhJFp6QKFJxuzhwHnWP4gFmCWzQePPqQujheNMgalABKHRKlqr8M0dNJhXOsnPe7ZWuncfSgflieaCHOuEqeyoxeW0ChFxLQ92qdO3aaUUGihKO0ElbgeWzj75mfjwR60fp2X57J+EbFt9lHWt4HAwuKmNdgrHs2jktzMOnKk+Gx+Ngku9Jd8Ln9SGEU+Y3EqgoqFTyYWpoZinSa+soqsYcJrU0U4pT5P7LtQZQiSzx6z08G0S+v6h0LsGHY6ZkolONMq+afkOWma6u36exDo8L1GmHEd6Q8+rpVR+6fBxMxWDWKEKwSDaa/a8LAYbBq7fICAYUPE0FFHUgPL2xSflBsk2xuQCQ1YKWRwTlehZGxvvU49/GMN695L+VN2BuiHBSbprafn8S1dSslnXb0kgfrsXp7sqFeGIhtTA8xwrw72vfG0K/2kMdDTSm6PWmBTdUyqclqgUM8k3AlVK7OHnwpTjQuQ1u+lwzTKcpYlufZ+OiFdINxVLSmv4dfD/zlnmqDS2OASlGspT96Jw0r+y87yhXZO1cJGkiifMK9jG29Yzgr82MGgG9pyLjIAnqm3p9JntP2WwIC5JsCw/cF
 /ofLEg/2
 UUsh7/hsoZlO59xEn1pYdm2tbmCihRXfHFUt8wQ5iO2uIsb9KNcLYxbjshylb+cAtIprtYxwWxOJayRvyHkR7jXUPDKcrfWh0GAzAKrQhiwW9oQVVKCzjrKhBCoecYD3bc3oPSc81ig+Kx5HcoU5lYkl7CIe8EJXzVEUTMDLJmEnFe2eGmX1akw5MIITPAjatDycVi7KRTW0OwaInHzXbKip2q3ARZc8XWd9cjlHSExzJ9Y4/5URf+CqgD2ynRFmpWz4pHDvS+0OsVGQLEd88g61OKxp59LFYR0Vx8dmepZaWBdu9Si4HRYCpG6x8ImVRvMolVh/L2bGYQqOe+Sg96VAI/c/hiZ4AlqJy56GZEoNSyp01CMUgJIiLnkUcb2X5wgD12mYnC+ogVrXPrNO+D0nUkxQDiTYqpvrE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

When a shmem-backed memfd is mapped with IOMMU_IOAS_MAP_FILE and
populated on first access, memfd_alloc_folio() calls shmem_read_folio().
That path has no vma and no faulting task, so shmem_get_folio_gfp()
derives fault_mm as NULL and the newly allocated folio is charged with
mem_cgroup_charge(folio, NULL, gfp), which falls back to current->mm.
For a kernel thread, current->mm is NULL, so the charge lands in
root_mem_cgroup and the owner's memory.max is bypassed.

memfd_alloc_folio() already receives the mm that owns the mapping from
memfd_pin_folios(). Derive its memcg and run shmem_read_folio() inside a
set_active_memcg() scope, so the charge no longer depends on current->mm.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 mm/memfd.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/mm/memfd.c b/mm/memfd.c
index 5247001cd301..a151699cbdc5 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -18,6 +18,8 @@
 #include <linux/shmem_fs.h>
 #include <linux/memfd.h>
 #include <linux/pid_namespace.h>
+#include <linux/memcontrol.h>
+#include <linux/sched/mm.h>
 #include <uapi/linux/memfd.h>
 #include "internal.h"
 #include "swap.h"
@@ -75,8 +77,9 @@ static void memfd_tag_pins(struct xa_state *xas)
 struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
 				struct mm_struct *mm)
 {
-#ifdef CONFIG_HUGETLB_PAGE
+	struct mem_cgroup *memcg, *old_memcg;
 	struct folio *folio;
+#ifdef CONFIG_HUGETLB_PAGE
 	gfp_t gfp_mask;
 
 	if (is_file_hugepages(memfd)) {
@@ -170,7 +173,13 @@ struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
 		return ERR_PTR(err);
 	}
 #endif
-	return shmem_read_folio(memfd->f_mapping, idx);
+
+	memcg = get_mem_cgroup_from_mm(mm);
+	old_memcg = set_active_memcg(memcg);
+	folio = shmem_read_folio(memfd->f_mapping, idx);
+	set_active_memcg(old_memcg);
+	mem_cgroup_put(memcg);
+	return folio;
 }
 
 /*

-- 
2.54.0


