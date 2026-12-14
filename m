Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84E3A606A336
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 05:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LYxvpbj6
Received: by kanga.kvack.org (Postfix)
	id A0AB36B05B1; Mon, 14 Dec 2026 00:58:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BBB16B05B2; Mon, 14 Dec 2026 00:58:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A9F16B05B3; Mon, 14 Dec 2026 00:58:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 04CE06B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:58:09 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7DFAF12025E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:58:09 +0000 (UTC)
X-FDA: 85541533098.07.CB2F096
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by imf07.hostedemail.com (Postfix) with ESMTP id DBE4940007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:58:07 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b=LYxvpbj6;
	dmarc=pass (policy=none) header.from=linux.microsoft.com;
	spf=pass (imf07.hostedemail.com: domain of namjain@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=namjain@linux.microsoft.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797227888;
	b=nCzTO0KSe2eBD2SCyVr56uZcPyQkIlCjhWfu6vUKxNASHjF+UOYt2CuO+UiKdSdjvDKE0F
	4COkDyTn8YvNdx7KvLn32owlvfFpvzyTVUVfM8GeTpyDIYoeqqUdB+0/c5mkcTDYLWDtGf
	Tqiiw5ua2pg/492gjZ1XNUvT9cWg9iA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797227888;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=3KwzYwLHiCSBjSzhJ69ONDe/GHwWhlnutgSB5P2KjiM=;
	b=J0F9b/HwYRbkxIQaRPZtd5kHAcDgErAXPH0DN5TEI1VQp4qyXFGfxuO9WoHZInu2HhHI+A
	ksglfHYDvgXErr/lejVzRrKw+ud/TAQhoxB/3PI+OXJ4hk3+w4PWalTE80ERI0QKDGg8Do
	eRu50La3ozGlxxC/2eZEtO+8lAFCn10=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b=LYxvpbj6;
	dmarc=pass (policy=none) header.from=linux.microsoft.com;
	spf=pass (imf07.hostedemail.com: domain of namjain@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=namjain@linux.microsoft.com
Received: from CPC-namja-026ON.localdomain (unknown [4.213.232.21])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6644B20B7168;
	Sun, 13 Dec 2026 21:57:55 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6644B20B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797227880;
	bh=3KwzYwLHiCSBjSzhJ69ONDe/GHwWhlnutgSB5P2KjiM=;
	h=From:To:Cc:Subject:Date:From;
	b=LYxvpbj63m40OSnYknlBZZngIDkUQUrdmS4qD/gsPg0RBFq9VI7MpTQpbnwjnD6wO
	 4hLzpTJ2bl6oMEgWAq4F72hx9lhEcRY9rT5GrkyYZQ/3QlwABFRPjp5u2gbyDTTCzU
	 9Yk2AZvcts+tPFY4gEqEoAsrHpbhm+8hgPxhmKq8=
From: Naman Jain <namjain@linux.microsoft.com>
To: hch@lst.de,
	david@kernel.org,
	axboe@kernel.dk,
	akpm@linux-foundation.org,
	viro@zeniv.linux.org.uk
Cc: osalvador@suse.de,
	logang@deltatee.com,
	leon@kernel.org,
	kbusch@kernel.org,
	ssengar@linux.microsoft.com,
	mkp@kernel.org,
	dlemoal@kernel.org,
	johannes.thumshirn@wdc.com,
	anuj20.g@samsung.com,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] iov_iter: Allow DMA-compatible device pages in bvec extraction
Date: Mon, 14 Dec 2026 05:57:51 +0000
Message-ID: <20261214055751.104062-1-namjain@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Stat-Signature: 539azfchowxduww4j5bu4jfntkkp4oao
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DBE4940007
X-HE-Tag: 1797227887-718958
X-HE-Meta: U2FsdGVkX198g+f5200Ro7e3wt6lH41yRdG+PPSVrbzCYEdgSuh05Zf1leLs7qm/cqIT9wnvCuwhavHbI/7v6RDHzfAKKbOiPqAP5Yj0SzL69IsmUM/2xcNflJXm6EcH+AvZWUILD130oU49jZSvGBK9Bxr3dGGqZXDsIlVCY7F3/pi874VZj0NrB9f+lQOLesrcSgpZgUIB7wBl6WUo8yyPqBELzZM3mQ2Dc75vhsJz3aWzw5P65feMHD6lv5c+SrGBQvsV2fYnyxIRBsT1NdRT2BqA1a1MnHnv4dff2CJlHwNeKLzjUIpyb30ngLG9pMtSlqwmxmQDRPAlqgRxjQwke7vxnbMIrfxoQGksLOl/cwJzvb5erPxeOinOn2BOFWSdHO17S3zaL/Ouq75txX7SBh0RHMIwvzArdt88Cv1r1bkWd85DaQHvxwvsv+EN+WvFF5NhM0L58PfqgHFi73iqVoGBjakZ5xhTfLPoSq5AF/IFpyV8dTl/VC/slCmmONOx/W5fhLfIurp7k83LqppYtEgMDjx3UCER+znqj/nt7w9onQZrSdJzfTU9LRmkJO8p/92Hff5ECuqzwuSfY7vUgOxE/DKd+0cTc/RNTQ9i4tdz46bWaq6a5/igGOKPfs7dH92AbNLxd95NdDH2uhEoVveqVX5BVZ7ODwyJ6Yb06+RVHmmDIjS+ZoRcjcMQ8Pnx+XCnAMK16th8dd8AcnqSN/SbIcuQk42iZKvMpe98ZShmeeUwkhmupGS+SGRMkajfq8oRRrru2LnIk4UDxiVC1/74RdGOBJRMHuGT+foeIz5lGD39pkb31qkKXHxbHDOHG+E68eiXCnMlxaON89xkys00rKvma4OL0kYqxaYTcoCqEYo2Ge6Z/2upFsbaN6J9T2Qk9Hc+5+A0aMhP9ZYMazar61egoQ+54Nkv6Yq/JnWctJl+LAKF54/tR5dBZCgTBNzqlB5J7XFcwaj
 YdestLYN
 s5rZnfcKJyFEasKRZOHB4x92Qo9nkS/T2LliDKXFjsS9fipUllZq2Kqy29rtXvErSb9bHvurEsxn59aOwJq4prpXGnDtp/dw4xPksFCTPw+yNM1H4c61hmUrpfWgpBttFw5ch5eR827EzhY1OBWj1cwc8kb+8ZDJlPaOgBq5UzmwPBhj/8GIwG3KoSsUNCmZUZ597pNNxRCePv2Gl0uyr14EMZfwrZmK8MyHG7eDi2DdTtaBH+kyRMK3RVYJVKLyIFD0ycuNHpwSqjd5VXlNsqIldUUmKIu5t4kB+pj+6YS2JTiVahnuJhHjS4kUrklt8ADbRq1BBKx8zmgm598q0MY+wWS5N/ZxpFiXANQXcB4j5FbU2iIoRUWfjOAn8pR0XF9bCbJOWxovnGmoYJbWEevD5p5Z1invziCrd9IJh1CiZ7ZG2blWYr87P62qJXzwSXng54NIrLvFqNM++xHXabdoH4iAtDGFj5WBG4jP9Vrw3GbrJzlHmUO2QW0JxjFXp9FXm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>

Commit 38446014648c ("block: don't merge different kinds of P2P transfers
in a single bio") made bio_add_page() reject pages from different
dev_pagemaps. This was needed for PCI P2PDMA, but also rejected pages
with compatible DMA mapping requirements.

Commit 41c665aae2b5 ("block: relax pgmap check in bio_add_page for
compatible zone device pages") allows these pages in separate bvecs.
Commit 13920e4b7b784 ("block: add pgmap check to biovec_phys_mergeable")
prevents physically contiguous bvecs from different pgmaps from being
merged into one segment.

But iov_iter_extract_bvecs() still rejects pages from different pgmaps
without checking their DMA compatibility. Direct I/O uses this helper,
so a non-atomic request submitted as a single bio transfers only the
data before the pgmap boundary and returns fewer bytes than requested.

Fix this by moving zone_device_pages_compatible() from blk.h to
memremap.h and using it in iov_iter_extract_bvecs(). Rename the helper to
zone_device_pages_dma_compatible() to make its purpose clear.

Fixes: 12da89e8844a ("block: open code bio_add_page and fix handling of mismatching P2P ranges")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
---
Changes since v2:
https://lore.kernel.org/all/20261203084315.3776182-1-namjain@linux.microsoft.com/
- Correct the Fixes tag to 12da89e8844a ("block: open code bio_add_page
  and fix handling of mismatching P2P ranges"), which introduced the
  pgmap check in the page-extraction loop, as noted by sashiko-bot.
- Add Christoph's Reviewed-by and David's Acked-by.
- Rebase onto next-20261211. No code changes since v2.

Changes since v1:
https://lore.kernel.org/all/20261126053433.88531-1-namjain@linux.microsoft.com/
Address David and Christoph's comments:
- Rename the helper to zone_device_pages_dma_compatible() and update
  all callers.
- Convert the comment to kernel-doc and explain DMA mapping compatibility.
- Reword the subject and commit message around DMA compatibility, with
  direct I/O as an example of the failure.
Other changes:
- Correct the kernel-doc: COHERENT pages can appear in bios and use the
  normal DMA mapping path.

 block/bio-integrity.c    |  2 +-
 block/bio.c              |  2 +-
 block/blk.h              | 19 -------------------
 include/linux/memremap.h | 28 ++++++++++++++++++++++++++++
 lib/iov_iter.c           |  3 ++-
 5 files changed, 32 insertions(+), 22 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index aaea5802ecd5d..56a01980502dd 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -231,7 +231,7 @@ int bio_integrity_add_page(struct bio *bio, struct page *page,
 	if (bip->bip_vcnt > 0) {
 		struct bio_vec *bv = &bip->bip_vec[bip->bip_vcnt - 1];
 
-		if (!zone_device_pages_compatible(bv->bv_page, page))
+		if (!zone_device_pages_dma_compatible(bv->bv_page, page))
 			return 0;
 		if (zone_device_pages_have_same_pgmap(bv->bv_page, page) &&
 		    bvec_try_merge_hw_page(q, bv, page, len, offset)) {
diff --git a/block/bio.c b/block/bio.c
index 0bf72f7b9f4dc..42440be5b39d1 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -1081,7 +1081,7 @@ int bio_add_page(struct bio *bio, struct page *page,
 	if (bio->bi_vcnt > 0) {
 		struct bio_vec *bv = &bio->bi_io_vec[bio->bi_vcnt - 1];
 
-		if (!zone_device_pages_compatible(bv->bv_page, page))
+		if (!zone_device_pages_dma_compatible(bv->bv_page, page))
 			return 0;
 		if (zone_device_pages_have_same_pgmap(bv->bv_page, page) &&
 		    bvec_try_merge_page(bv, page, len, offset)) {
diff --git a/block/blk.h b/block/blk.h
index a6bc24c83135c..6e4fa080e3453 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -141,25 +141,6 @@ static inline bool biovec_phys_mergeable(struct request_queue *q,
 	return true;
 }
 
-/*
- * Check if two pages from potentially different zone device pgmaps can
- * coexist as separate bvec entries in the same bio.
- *
- * The block DMA iterator (blk_dma_map_iter_start) caches the P2PDMA mapping
- * state from the first segment and applies it to all subsequent segments, so
- * P2PDMA pages from different pgmaps must not be mixed in the same bio.
- *
- * Other zone device types (FS_DAX, GENERIC) use the same dma_map_phys() path
- * as normal RAM.  PRIVATE and COHERENT pages never appear in bios.
- */
-static inline bool zone_device_pages_compatible(const struct page *a,
-						const struct page *b)
-{
-	if (is_pci_p2pdma_page(a) || is_pci_p2pdma_page(b))
-		return zone_device_pages_have_same_pgmap(a, b);
-	return true;
-}
-
 static inline bool __bvec_gap_to_prev(const struct queue_limits *lim,
 		struct bio_vec *bprv, unsigned int offset)
 {
diff --git a/include/linux/memremap.h b/include/linux/memremap.h
index b5e5e626c7a59..9fe04b15ec151 100644
--- a/include/linux/memremap.h
+++ b/include/linux/memremap.h
@@ -201,6 +201,34 @@ static inline bool is_pci_p2pdma_page(const struct page *page)
 		folio_is_pci_p2pdma(page_folio(page));
 }
 
+/**
+ * zone_device_pages_dma_compatible() - Check DMA mapping compatibility
+ * @a: First page
+ * @b: Second page
+ *
+ * Check whether two pages have compatible DMA mapping requirements.
+ * The block DMA iterator determines the P2PDMA mapping state from the
+ * first segment and reuses it for subsequent segments. If either page
+ * is P2PDMA, both must belong to the same pgmap.
+ *
+ * FS_DAX, GENERIC and COHERENT pages use the same dma_map_phys() path
+ * as normal RAM and may belong to different pgmaps. DEVICE_PRIVATE
+ * pages are not CPU-addressable and are not valid inputs to this helper.
+ *
+ * Pages from different pgmaps must still remain in separate physical
+ * segments.
+ *
+ * Return: %true if the pages have compatible DMA mapping requirements,
+ * otherwise %false.
+ */
+static inline bool zone_device_pages_dma_compatible(const struct page *a,
+						    const struct page *b)
+{
+	if (is_pci_p2pdma_page(a) || is_pci_p2pdma_page(b))
+		return zone_device_pages_have_same_pgmap(a, b);
+	return true;
+}
+
 static inline bool folio_is_device_coherent(const struct folio *folio)
 {
 	return folio_is_zone_device(folio) &&
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index 0d8d279d69bb0..af174dc4b6cb2 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -4,6 +4,7 @@
 #include <linux/fault-inject-usercopy.h>
 #include <linux/uio.h>
 #include <linux/pagemap.h>
+#include <linux/memremap.h>
 #include <linux/highmem.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
@@ -2198,7 +2199,7 @@ ssize_t iov_iter_extract_bvecs(struct iov_iter *iter, struct bio_vec *bv,
 		unsigned int nr_to_add;
 
 		if (*nr_vecs > 0 &&
-		    !zone_device_pages_have_same_pgmap(bv[*nr_vecs - 1].bv_page,
+		    !zone_device_pages_dma_compatible(bv[*nr_vecs - 1].bv_page,
 				pages[i]))
 			break;
 

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1

