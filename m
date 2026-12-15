Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA120606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qXePK7Gi
Received: by kanga.kvack.org (Postfix)
	id 074056B05B3; Tue, 15 Dec 2026 05:30:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04D006B05B5; Tue, 15 Dec 2026 05:30:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA1306B05B3; Tue, 15 Dec 2026 05:30:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A69BA6B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:30:11 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D56B780641
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:10 +0000 (UTC)
X-FDA: 85545847380.15.243718F
Received: from mta0.migadu.com (out-233.mta0.migadu.com [91.218.175.233])
	by imf28.hostedemail.com (Postfix) with ESMTP id 838DBC0002
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:30:08 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qXePK7Gi;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.233 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797330609;
	b=MAIzGfvaw4I9eQprZSmuQ4s5VaFBdNK+RZkPqbDTPOY/U+ZmyHdWCYuc0U+DqNRFc4PWSP
	46OwROafYiCov26oFwwi6UqGoNvXg5nMEasHxUwxXgCzm5msZRf+utGqQaQqiOGojxD4/F
	0YbUMUX8pvExTK5Te3xg8zSGb+mRSbQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797330609;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VHu6rBihqv9zY21SSOf58n6cLDWd4yYmcyw8HWbweh8=;
	b=Dtkaf2AmACXFOdRJ6frF5IdiUz4rF2ByB29xIyP9RCOtc0uF4r7XMovzcgV6TBtwtRokmV
	rsi1JyivlGUIE+BUgzkom8LVEGgnMpDNXoN1hQ+XLHs+wnZEZcJvMGltnQH8jAKsz+Vg2F
	ssQbDxeX9EU4CKFVu8A6PvB3BbQWsAg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qXePK7Gi;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of hongfu.li@linux.dev designates 91.218.175.233 as permitted sender) smtp.mailfrom=hongfu.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=a1b4sIm+7H3E+qdqaLdoWBTGBsbThsqmuYJUhSGNt10=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330607; v=1; x=1797935407;
 b=qXePK7GiCznxCU6bZg6AYuAGwe5fkSvNEwjwJPv9xkRt0fMmIDVeOSM6D7K9xjlEBx4hTGd4
 49uD4ny6lApCPRU0MAvxFdih/hpNB+Srb2yfPfXvfOyiPRCNWKzisLYxXE+rt56Z2ST/0GInVae
 NjOjvhz0BaGkSjTDaNJyGS+o=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id f3f8c78675085a25;
	Tue, 15 Dec 2026 10:30:05 +0000
X-Mizu-Trace-ID: f3f8c78675085a25
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 15 Dec 2026 18:29:37 +0800
Subject: [PATCH 1/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-for-memfd-cgroup-v1-1-124d43ed4e63@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=14018;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=CzKmDP9w8hNtNP0N7XEqq9h8DqbhPO+gjdhTIO7cj8Y=;
 b=Z7gie34EW4YQ82VtocW14GxI1qJmTX6z2nHew4UEUH6XHARuZycEVfeDxpLMBOTV0S15NVuYI
 gpuCjiGEd8ZAITz9w2mHoK6CHCj5vLt6R2TlXOx5AZXNL1HpXS3VXR1
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: a3nxnwmq3abgyedngssj8pkb8oem7ewd
X-Rspamd-Queue-Id: 838DBC0002
X-HE-Tag: 1797330608-797769
X-HE-Meta: U2FsdGVkX1/a77HyDGYvxGHLacGCx3fI4ZUuBMZyaj0V958Qpcg5HOBiSlMu6pIDF4eeboWv/E2oK0JRpkI8jWGojWwg2MKgK9u+RC6b77DQOi+TXXcHVMt7/aCnYiVxCX2wHDmoAbDUWcgw6eGS5zjwetSvcbjdAsEnvmHqpt7nYAFQno456HdC0c0htmrgO/a4bFYetut+LfP7i+o5Wwwp36mJBue7gPa0esxFWtr+brm7iAYE0uB0y13LORfs9NnNkIjAaRLpdB/bCrgOhj7Ov6al7/bpah+Cde4pfQftjhEdGkFLPIxyjq285F7B7TF6b4XJYHFdEGYmwiVD3hpQlLhl5PLC+9xwjsk6gLuAB6hAsGd9w3Egf2Pu8UyjI2r9Y5b8qezQMdZlYV6ajceC2j2wcinQNBm3w9Edl/aDCBG8PminXB7vLVQHqKuW06wHoKoOukkIEYmt1rvNfhDD84wVh3ii0h5CLkD9geFUR5S9yMtpapaQnirNKrY7x8KRZBaxVg3sSY+kZu57xCaRjEaAs4S/rVHDnFMpFoK9sHQKJpby1ToH1KHASmLQzmvplW0TbVk1gU9BWmjtKeGl+VWJokpd/RfRWq9P/F7seR66vtMnTQlq4gc/xAXpFCS2ib2fayPDXyw13gj0n4qspvuH/up3OTKJvvoROcx+jqGBkNiaUsAXrpqB+9GAVckL+w4mBxAAWDIn+Dm+yIplltxfN1gbkfypmvNWAaob5k3Ix3tGn5FbcTwBG/iE/g5NnBwdV0WdrgUlaUxrL3XFaeGEvHX4mWjgwwkgcSPEtlfgNzO3Mj3TEyLDnNhdxW8nho0bW06jblPA5ntSi1aTrTli1D9gZV/2ehQqpcCmqRfafEMwdi6/m/5g3ktvdgLnvAlUfBuwpGxNUuuBMMN53BcWYs6NC+8cd9rTUiE7s3IeCtTgRpRHYiXL4GOkT1mkB+8WS9QCHc9knP6
 dbeF9vJx
 FbixmS5hCgtBUi6QPcV4mUPXJcKRhg9z8G9Uzajju7h8lKxZVfTWvxC2JCAQQ3Nw6pSpggjn7/IEiaTVc7yNLt+OsJdqmXlAP0Q4n1hXwDS3nrwVIgnloqWGgUOVLmoQ+fYobYRMpwBy+erjlSW0ZfoAn4q0jD6MZ1Ntsc7x6BmovkEfaTcAjK/Up7TxqIuAFzF5ZaOElHRpc81ZMVTYe16gnV3AqNt2JxPfR1U1Qbnctn5EvZzyxJ3GNWUZRu6sZ/7xbqjO93JK9BonqtWRm438RVxZFBI3c2a5C79HB8ufMCcwQ8kkwS/TItfLDyHxB5Vvtpq5zQtJ1XGm5vpWKuIS4EoLF5v7MlfxVW4KHZEj64hENG0PZpZO3bY0Yy61LjkV0EkwKExcGlXpW+F5oNw1a0amYV2o9dFq+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hongfu Li <lihongfu@kylinos.cn>

A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
devices, such as an mdev, has no such domain, so the first access can come
from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
worker.

  iopt_pages_rw_access()
    iopt_pages_rw_slow()
      pfn_reader_user_pin()
        pin_memfd_pages()
          memfd_pin_folios()
            memfd_alloc_folio()

memfd_alloc_folio() reserves hugetlb folios with a NULL vma and charges
them to current->mm. For a kernel thread current->mm is NULL, so
hugetlb_cgroup_from_mm() falls back to current, which is the root cgroup
the worker lives in, and the memcg charge derived from current->mm does
the same. A process confined to a hugetlb cgroup can therefore bypass
hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max, and drain
a shared hugetlb pool.

The problem was reproduced with a hugetlb memfd that is sized by
ftruncate() but left unpopulated, mapped with IOMMU_IOAS_MAP_FILE into
an IOAS with no iommu_domain attached. A small test module attached an
iommufd access to that IOAS and called iommufd_access_rw() from a kernel
thread. The memfd has no folios in its page cache, so the call ends up
in memfd_alloc_folio(), where hugetlb_reserve_pages() and
alloc_hugetlb_folio_reserve() charge the hugetlb and memory cgroups.

Rather than relying on the calling task's current->mm, pass the mm that
owns the mapping down to the allocation. memfd_pin_folios() and
memfd_alloc_folio() take an mm argument, which is handed to
hugetlb_reserve_pages() and alloc_hugetlb_folio_reserve() for the
reservation and folio charges. iommufd passes pages->source_mm, which
was recorded when the file mapping was set up, while udmabuf and
memfd_luo pass current->mm, so their behaviour is unchanged. Both
charges resolve their target cgroup from the mm, so the allocation is
now accounted to the mapping owner's cgroups.

Fixes: 717cf9357325 ("mm/memfd: reserve hugetlb folios before allocation")
Fixes: b1e223a650ed ("mm/hugetlb: charge hugetlb cgroup and memcg in alloc_hugetlb_folio_reserve()")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 drivers/dma-buf/udmabuf.c     | 3 ++-
 drivers/iommu/iommufd/pages.c | 9 +++++----
 fs/hugetlbfs/inode.c          | 4 ++--
 include/linux/hugetlb.h       | 9 ++++++---
 include/linux/memfd.h         | 9 +++++++--
 include/linux/mm.h            | 4 ++--
 mm/gup.c                      | 7 ++++---
 mm/hugetlb.c                  | 9 +++++----
 mm/memfd.c                    | 9 ++++++---
 mm/memfd_luo.c                | 4 ++--
 10 files changed, 41 insertions(+), 26 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index df6dd0046242..cbfd009a713e 100644
--- a/drivers/dma-buf/udmabuf.c
+++ b/drivers/dma-buf/udmabuf.c
@@ -313,7 +313,8 @@ static long udmabuf_pin_folios(struct udmabuf *ubuf, struct file *memfd,
 
 	pgcnt = size >> PAGE_SHIFT;
 	end = start + (pgcnt << PAGE_SHIFT) - 1;
-	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff);
+	nr_folios = memfd_pin_folios(memfd, current->mm, start, end, folios,
+				     pgcnt, &pgoff);
 	if (nr_folios <= 0)
 		return nr_folios ? nr_folios : -EINVAL;
 
diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index fcdbde007a9a..2ecf30917823 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -823,7 +823,8 @@ static void pfn_reader_user_destroy(struct pfn_reader_user *user,
 	user->ufolios = NULL;
 }
 
-static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
+static long pin_memfd_pages(struct pfn_reader_user *user,
+			    struct iopt_pages *pages, unsigned long start,
 			    unsigned long npages)
 {
 	unsigned long i;
@@ -838,8 +839,8 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	 * we can compute npages pinned, and avoid looping over folios here
 	 * if upages == NULL.
 	 */
-	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
-				   nfolios, &offset);
+	nfolios = memfd_pin_folios(user->file, pages->source_mm, start, end,
+				   user->ufolios, nfolios, &offset);
 	if (nfolios <= 0)
 		return nfolios;
 
@@ -933,7 +934,7 @@ static int pfn_reader_user_pin(struct pfn_reader_user *user,
 
 	if (user->file) {
 		start = pages->start + (start_index * PAGE_SIZE);
-		rc = pin_memfd_pages(user, start, npages);
+		rc = pin_memfd_pages(user, pages, start, npages);
 	} else if (!remote_mm) {
 		uptr = (uintptr_t)(pages->uptr + start_index * PAGE_SIZE);
 		rc = pin_user_pages_fast(uptr, npages, user->gup_flags,
diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 90e5c304e542..9ac67e1c02d8 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -152,7 +152,7 @@ static int hugetlbfs_file_mmap(struct file *file, struct vm_area_struct *vma)
 
 	if (hugetlb_reserve_pages(inode,
 				vma->vm_pgoff >> huge_page_order(h),
-				len >> huge_page_shift(h), vma,
+				len >> huge_page_shift(h), vma, vma->vm_mm,
 				vma_flags) < 0)
 		goto out;
 
@@ -1572,7 +1572,7 @@ struct file *hugetlb_file_setup(const char *name, size_t size,
 
 	if (hugetlb_reserve_pages(inode, 0,
 			size >> huge_page_shift(hstate_inode(inode)), NULL,
-			acctflag) < 0)
+			current->mm, acctflag) < 0)
 		file = ERR_PTR(-ENOMEM);
 	else
 		file = alloc_file_pseudo(inode, mnt, name, O_RDWR,
diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 14af4396de7e..6427f40b0069 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -148,7 +148,8 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			     struct folio **foliop);
 #endif /* CONFIG_USERFAULTFD */
 long hugetlb_reserve_pages(struct inode *inode, long from, long to,
-			   struct vm_area_struct *vma, vma_flags_t vma_flags);
+			   struct vm_area_struct *vma, struct mm_struct *mm,
+			   vma_flags_t vma_flags);
 long hugetlb_unreserve_pages(struct inode *inode, long start, long end,
 						long freed);
 bool folio_isolate_hugetlb(struct folio *folio, struct list_head *list);
@@ -742,7 +743,8 @@ struct folio *alloc_hugetlb_folio_nodemask(struct hstate *h, int preferred_nid,
 				nodemask_t *nmask, gfp_t gfp_mask,
 				bool allow_alloc_fallback);
 struct folio *alloc_hugetlb_folio_reserve(struct hstate *h, int preferred_nid,
-					  nodemask_t *nmask, gfp_t gfp_mask);
+					  nodemask_t *nmask, gfp_t gfp_mask,
+					  struct mm_struct *mm);
 
 int hugetlb_add_to_page_cache(struct folio *folio, struct address_space *mapping,
 			pgoff_t idx);
@@ -1180,7 +1182,8 @@ static inline struct folio *alloc_hugetlb_folio(struct vm_area_struct *vma,
 
 static inline struct folio *
 alloc_hugetlb_folio_reserve(struct hstate *h, int preferred_nid,
-			    nodemask_t *nmask, gfp_t gfp_mask)
+			    nodemask_t *nmask, gfp_t gfp_mask,
+			    struct mm_struct *mm)
 {
 	return NULL;
 }
diff --git a/include/linux/memfd.h b/include/linux/memfd.h
index 272479317cf1..67a1234c1f58 100644
--- a/include/linux/memfd.h
+++ b/include/linux/memfd.h
@@ -7,6 +7,8 @@
 
 #define MEMFD_ANON_NAME "[memfd]"
 
+struct mm_struct;
+
 static inline int memfd_check_seals_mode(unsigned int seals, umode_t old_mode,
 		umode_t new_mode)
 {
@@ -17,7 +19,8 @@ static inline int memfd_check_seals_mode(unsigned int seals, umode_t old_mode,
 
 #ifdef CONFIG_MEMFD_CREATE
 extern long memfd_fcntl(struct file *file, unsigned int cmd, unsigned int arg);
-struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx);
+struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
+				struct mm_struct *mm);
 /*
  * Check for any existing seals on mmap, return an error if access is denied due
  * to sealing, or 0 otherwise.
@@ -34,7 +37,9 @@ static inline long memfd_fcntl(struct file *f, unsigned int c, unsigned int a)
 {
 	return -EINVAL;
 }
-static inline struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx)
+
+static inline struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
+					      struct mm_struct *mm)
 {
 	return ERR_PTR(-EINVAL);
 }
diff --git a/include/linux/mm.h b/include/linux/mm.h
index abd427c13640..1a111a6f82d5 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3595,8 +3595,8 @@ long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
 long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
-long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
-		      struct folio **folios, unsigned int max_folios,
+long memfd_pin_folios(struct file *memfd, struct mm_struct *mm, loff_t start,
+		      loff_t end, struct folio **folios, unsigned int max_folios,
 		      pgoff_t *offset);
 int folio_add_pins(struct folio *folio, unsigned int pins);
 
diff --git a/mm/gup.c b/mm/gup.c
index da04bebfff43..df0572d13010 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3452,6 +3452,7 @@ EXPORT_SYMBOL(pin_user_pages_unlocked);
 /**
  * memfd_pin_folios() - pin folios associated with a memfd
  * @memfd:      the memfd whose folios are to be pinned
+ * @mm:         the mm to allocate and account the folios for, may be NULL
  * @start:      the first memfd offset
  * @end:        the last memfd offset (inclusive)
  * @folios:     array that receives pointers to the folios pinned
@@ -3475,8 +3476,8 @@ EXPORT_SYMBOL(pin_user_pages_unlocked);
  * as it depends on the folio sizes that cover the range [start, end].
  * If no folios were pinned, it returns -errno.
  */
-long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
-		      struct folio **folios, unsigned int max_folios,
+long memfd_pin_folios(struct file *memfd, struct mm_struct *mm, loff_t start,
+		      loff_t end, struct folio **folios, unsigned int max_folios,
 		      pgoff_t *offset)
 {
 	unsigned int flags, nr_folios, nr_found;
@@ -3578,7 +3579,7 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 			folio = NULL;
 			folio_batch_release(&fbatch);
 			if (!nr_found) {
-				folio = memfd_alloc_folio(memfd, start_idx);
+				folio = memfd_alloc_folio(memfd, start_idx, mm);
 				if (IS_ERR(folio)) {
 					ret = PTR_ERR(folio);
 					if (ret != -EEXIST)
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0f25fbb1a74..c543cbec0e6b 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -2353,7 +2353,7 @@ struct folio *alloc_buddy_hugetlb_folio(struct hstate *h,
 }
 
 struct folio *alloc_hugetlb_folio_reserve(struct hstate *h, int preferred_nid,
-		nodemask_t *nmask, gfp_t gfp_mask)
+		nodemask_t *nmask, gfp_t gfp_mask, struct mm_struct *mm)
 {
 	struct hugetlb_cgroup *h_cg = NULL;
 	size_t nr_pages = pages_per_huge_page(h);
@@ -2361,7 +2361,7 @@ struct folio *alloc_hugetlb_folio_reserve(struct hstate *h, int preferred_nid,
 	int idx = hstate_index(h);
 	int ret;
 
-	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, NULL, &h_cg))
+	if (hugetlb_cgroup_charge_cgroup(idx, nr_pages, mm, &h_cg))
 		return NULL;
 
 	spin_lock_irq(&hugetlb_lock);
@@ -2379,7 +2379,7 @@ struct folio *alloc_hugetlb_folio_reserve(struct hstate *h, int preferred_nid,
 
 		spin_unlock_irq(&hugetlb_lock);
 
-		ret = mem_cgroup_charge_hugetlb(folio, current->mm,
+		ret = mem_cgroup_charge_hugetlb(folio, mm,
 						gfp_mask | __GFP_RETRY_MAYFAIL);
 		if (ret == -ENOMEM) {
 			folio_put(folio);
@@ -6999,6 +6999,7 @@ long hugetlb_change_protection(struct vm_area_struct *vma,
 long hugetlb_reserve_pages(struct inode *inode,
 		long from, long to,
 		struct vm_area_struct *vma,
+		struct mm_struct *mm,
 		vma_flags_t vma_flags)
 {
 	long chg = -1, add = -1, spool_resv, gbl_resv;
@@ -7067,7 +7068,7 @@ long hugetlb_reserve_pages(struct inode *inode,
 
 	err = hugetlb_cgroup_charge_cgroup_rsvd(hstate_index(h),
 						chg * pages_per_huge_page(h),
-						vma ? vma->vm_mm : NULL, &h_cg);
+						mm, &h_cg);
 	if (err < 0)
 		goto out_err;
 
diff --git a/mm/memfd.c b/mm/memfd.c
index 6340e8a7c435..5247001cd301 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -72,7 +72,8 @@ static void memfd_tag_pins(struct xa_state *xas)
  * (memfd_pin_folios()) cannot find a folio in the page cache at a given
  * index in the mapping.
  */
-struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx)
+struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx,
+				struct mm_struct *mm)
 {
 #ifdef CONFIG_HUGETLB_PAGE
 	struct folio *folio;
@@ -118,7 +119,8 @@ struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx)
 			goto out_unlock;
 		}
 
-		nr_resv = hugetlb_reserve_pages(inode, idx, idx + 1, NULL, EMPTY_VMA_FLAGS);
+		nr_resv = hugetlb_reserve_pages(inode, idx, idx + 1, NULL, mm,
+						EMPTY_VMA_FLAGS);
 		if (nr_resv < 0) {
 			err = nr_resv;
 			goto out_unlock;
@@ -127,7 +129,8 @@ struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx)
 		folio = alloc_hugetlb_folio_reserve(h,
 						    numa_node_id(),
 						    NULL,
-						    gfp_mask);
+						    gfp_mask,
+						    mm);
 		if (folio) {
 			/*
 			 * Zero the folio to prevent information leaks to userspace.
diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index 6b68220275eb..2aacf7707c2c 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -129,8 +129,8 @@ static int memfd_luo_preserve_folios(struct file *file,
 	 * memfd_pin_folios() variant that does not allocate a page on empty
 	 * slots.
 	 */
-	nr_pinned = memfd_pin_folios(file, 0, size - 1, folios, max_folios,
-				     &offset);
+	nr_pinned = memfd_pin_folios(file, current->mm, 0, size - 1, folios,
+				     max_folios, &offset);
 	if (nr_pinned < 0) {
 		err = nr_pinned;
 		pr_err("failed to pin folios: %d\n", err);

-- 
2.54.0


