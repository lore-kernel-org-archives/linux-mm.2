Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68218606A687
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 10:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=CDOzeGAS
Received: by kanga.kvack.org (Postfix)
	id 469E06B05B0; Fri,  1 Jan 2027 05:13:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 403B76B05B1; Fri,  1 Jan 2027 05:13:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F27E6B05B2; Fri,  1 Jan 2027 05:13:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0844D6B05B0
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 05:13:21 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 72B541203D7
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 10:13:20 +0000 (UTC)
X-FDA: 85607494560.22.AD50254
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7AC4040007
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 10:13:17 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=foxmail.com header.s=s201512 header.b=CDOzeGAS;
	spf=pass (imf27.hostedemail.com: domain of captainai@foxmail.com designates 162.62.58.69 as permitted sender) smtp.mailfrom=captainai@foxmail.com;
	dmarc=pass (policy=none) header.from=foxmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798798398;
	b=En/az1sM+pTS0DrPZbzPFgMyPJM/H2y1VeCeMkAVlJ80KsCwGhd68PLWatwxaeyehE9gnj
	1YV8D7r3/8MrI8SuSOP4RHnjvFPCghUxT47XzJEww1OV65kM6yfOHnaoTsmx3rfwbQjmt+
	jFtZEIL1js/UZQTX1dOx1TMzcMbhHCA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798798398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ja7mT3G3P71y8UmXwjhuQMiphvk26Z9RBROLrdOlEro=;
	b=IujVsT9/HtNyQ9lTkxGZslXcZTTWP3C2s96Gcv/U3bNaxTVCBkRNPbS8zYtzXCDSLNAy5b
	3Blb3zmaZ2H7NsfxZJYfUrSpqaeleUhUizSsLM2xjfhM+kYgDgbd/nl7kWOXu9yOrwzgX/
	C5vtbrpliIvwYw/1+IaqD0mvZp+ScwQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=foxmail.com header.s=s201512 header.b=CDOzeGAS;
	spf=pass (imf27.hostedemail.com: domain of captainai@foxmail.com designates 162.62.58.69 as permitted sender) smtp.mailfrom=captainai@foxmail.com;
	dmarc=pass (policy=none) header.from=foxmail.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798798392;
	bh=ja7mT3G3P71y8UmXwjhuQMiphvk26Z9RBROLrdOlEro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CDOzeGASKQUxFk3K/fBLuOswh+TlM0ARf1qeqOReHLGfGNIrjFzbQRQtF5QYSxSmX
	 d3Sc8a9blI0u9KxCEwuipYERgnE0Cu7TguOxlIoKeixqy9/1anaTUbbWS+1osKnp9J
	 GtZ9Fktdc4fpLBSMIWdexKwliAweZPvU3O+kCFHQ=
Received: from [10.66.65.112] ([183.222.218.120])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 3488F815; Fri, 01 Jan 2027 18:13:08 +0800
X-QQ-mid: xmsmtpt1798798388ti6c3xieg
Message-ID: <tencent_B0B9599744017303A1706652EA3613ED6709@qq.com>
X-QQ-XMAILINFO: Mi9y8J8807RSIBpvujX9xfvnAi+KipwsATUAMXkxmniS3XU96nu2ScQzS+jeKc
	 c5CW5XqT1WG4MVrWuo46iPwoijFjS1fgBbpmuGyNZ/bhNy5TT1D8zIZhVmJLNOlQrdC6gs0Eow84
	 iL1AsRnjES2L1/9qncHZt5b9rY7R09V5xGo+MQscHzTZMeyup7cldrfmGcO756/nHvwX0BCiTgQG
	 zRtOTHME2LOGVUQEN7D3MVAKzV9F/sVrGmgTbNFBK1BI5o9ly5/nJU1CxbQYCD+BAWm10G07ZM49
	 v2bvPiwYlNSBgVnD43e10Cp8o1aHbbaFRXWMuMYFMH18D0vrnh/Ve4z3YDZSs1BmaX0rXnyNOtRw
	 FdOtp/FKWA6+7M2TRmwjDusErdPloUzpzcwBzvx6AFMl3EEPcYE9OkutkCCNlsbwwrKsgsujboJ6
	 uTbva3DZCNzeBNAfCZKsokbM4GpQhNI74fU6z9yXiOjy0a8yxLAFc1FRx9C/46sMSsOXEWjRI3HU
	 31UoEWqJ3z0aFAXLTZYtPd8FODrbi+DVgmfWtqbIucyQcWs/2LTN3mBQLa22pqxxBMMcCP7lHtnS
	 J87GDESYHabO5f850LbsGyk2JeYOG373P2N7XCW6Vqjltu0Yyo4jVl0iPeLgcfdzsLhsngkPl5vQ
	 NnIV42QWjyT63Ju+/bn+bRMRdT/Opy9cV+MwaHBDGwyYeS0OIzrzwT3Ja/WLj0UMKo+0+X+FS7iP
	 gZ4RKG3fulta6YrbsmGrFGU93FnP4agQjCZE28tu3Inv5jyEH7fTDvBFU8pcweErWZeU0Vi0nU3i
	 f1VNm+lE8TnLydcZ+SdZvJyw1ZNnMCusjN+TvljmVWwRQMjdq99QfLeWigcxQ4z+1t50ghcQo7oI
	 STl9yvvckDz/fqBCchAdckQ30+gdEDNrr5SDjNqMibHkutzUrFv23IGvvsZUZ7difsvCEI/YplIS
	 NktAtf1Y2UpwqAcKTN+rhgqHa//MOfiaHgqEUWOZKJcL3k9nQ3mfx9nWiI6nHoC4iDYQgeYDYZ9h
	 UU5IIUENf+HVy6Z0SGj7rWLHCZs6LcNxKGVvC13/tsXwLBRLlzE2zNXR6rqBi2sOkA8bpv8O7J+M
	 5vGaW9b5lBIceDrbU=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-USESPAMBG: true
From: Jelasin <captainai@foxmail.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org, Pedro Falcato <pfalcato@suse.de>
Subject: [PATCH v2] mm/khugepaged: fix bufferless folio left behind on
 collapse rollback
Date: Fri, 01 Jan 2027 02:12:58 -0800
X-OQ-MSGID: <179879837867.651977.13446003817428253347@foxmail.com>
In-Reply-To: <sashiko-outbox-293872@kernel.org>
References: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
 <sashiko-outbox-293872@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Queue-Id: 7AC4040007
X-Rspamd-Server: rspam03
X-Stat-Signature: ioinixe9gjqk77c3o18etjk355u1ru3k
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798798397-563936
X-HE-Meta: U2FsdGVkX18wJYJ6ezJWjOfrhCOz4vG5ZpYC33pNXxBW62dxGKqr65NV7v3yfI19BFfePV2xEr/41tIbZRA/LF9qCvZ9vpF4GdihLg9eewHxkxvjJkf90luiImt084WsSHQnjV6CGlgJCzSE9p/hy1tWKK5xGl+8ZNCJ+zlb0kzBKlIRSpprvHWHtIu97NyaUf5ktLJ3uggeZUE+EkhcLd3VkrmR0akrV9Jl6yMAEh0C04nMu7hSW2V6TliZpaPMoeDiOQGRmsyOdf0MUfqZ1cIWZY/KqPIv0N9YReOUDI2z1CvjA/ZGNO3OvRiHoeQjl0u0+rrIwtgwZoAtnDToY5+utJxEYE7IwUR8V4qy/Iqqdv3i/8fnXTZl4OSBzBHvwP2V+OjTMcyf94XP0jl/g4NE1Z+HfbRviaDLYD2E8hmM2tIzTgfv19n2Cr27TfRTvvZn0+ZqU5jOK8jziSstJuGr1HAyfCMmKhJgtvuxna3x8GSh3HNbIGo9hI1KLABfnuzhXiw3gZcpoo4IfTBggWFXG0Qid3dfpWr+ZsHJjN+LvOVkbHzYvvQ0iA9pSrcKTbYc46A6WgBV20izZbw70xu8GZ218t+5jyc07fiYpfZnASS3KvZvaGkuilOYmFzH2G0c4Ks/k0UWZX2Ao9Zq+7IKnzUN7xeLGlcfSDSoF6uj7VQqykBGRw4WuBJts+dhrjXPOIdKPFDORAEzTiULKrCBk0GjPEHaanKMppCBpj9I1XFPVaqUBXsAgJesQo5wdP2TAcQAtTWm2txvWRa4ytu2vZ9umFN8zMCuvHVIflkLj3yy1IBb4PVNujvvJum5/P7El+BX+OySxNfPGlb+GrzFYLcnc6MsJ4mZibVlxjSgf6vscP0MKcca5W7nfQ2tfmE61CR6NcLdK7JA258hwSlMU+QiNOnmvFrWzeU7UxsvkEYLqnpiq3HWPhPhRSmi+JwH+CJAYLMYZZH9241
 cJ7q4XJc
 qb+2+Jti+W7yUsbcTmUr2dYHzgNH47tgkOeh2/1W9DMsAJAUkfjPtYvj5BchePyvOX0EKAeJT5FQbE6Uso3gjZOChYp5zuWY/ROPsS8pBgGTaPOJ7OwG4ztHOzWtYnb5gLG2tv/uWBEA4GSCEIlUhBt0Al761XZ2EWQyb3XwOi5cfj/HEZ/rwA0o2bwwzB9FIsH6at2M4a7lpAJeJgnNDXlii84kcA0MaLZ2cSH4nHHMWaxNPB02dY25T3kitpS4FELMcxKq1Ts9mFlMndzPC3+ijYsZhb1qg4tZTvp0/low4OJfd4Hy91fOuvdNykzfXYMI1HJIBDUpP3EhiYWev0pH+JaMWHr9i8AgXnMQ/fDvRwZDxcxs+IaejC8YLUcMbbKgGzsQYbiB6SXsAeuNOW7UIhBSaujmp0L4Y3Y7zSIULNjFWN8gSUfwyT1J8gOuFi4FFWnLsD2zeibZ8odl9dI9//ui07VV5OaScN185AD6jGcpt1whAUCuoqwTlY8MqCi87HvyaGgFXQKtl+sIT/1D1KZbPYQ5d//QhWJ2WcS2DNeq15qdVHATIkUxQGm9YRkUa5doSMGYkyjf6EhMpf/pmJmfv11x3H9n2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

collapse_file() calls filemap_release_folio() on each folio before
try_to_unmap() and before checking folio_ref_count().  For buffer-head
filesystems such as ext4, filemap_release_folio() detaches the
buffer_heads via try_to_free_buffers() and clears the folio dirty bit.

If a folio has an unexpected reference, for example a GUP pin acquired
by process_vm_writev() racing with MADV_COLLAPSE, the refcount check
fails with SCAN_PAGE_COUNT and collapse_file() rolls back.  The folio
is put back into the page cache, but its buffer_heads are already gone.
When the GUP pin is released, unpin_user_pages_dirty_lock() calls
folio_mark_dirty(), which reaches ext4_dirty_folio() and triggers
WARN_ON_ONCE(!folio_buffers(folio)).  With panic_on_warn disabled,
ext4 writeback later drops the dirty folio with a "page ... does not
have buffers attached" warning, losing the data written through the
GUP pin.

Fix this by unmapping the folio and verifying that it has no unexpected
references while its private data is still attached, then releasing the
private data.  The expected reference count includes the private data
reference.

Private data can also be detached asynchronously without the folio
lock, for example by NFS commit completion.  If that happens between
reading the private-data state and checking folio_ref_count(), the
private-data reference can disappear and mask an extra reference such
as a GUP pin.  Re-check after the private data has been released, or
was detached asynchronously, that no private data remains attached and
that only the expected base references remain.

Skip dropping and reacquiring the mapping xa_lock when
filemap_release_folio() has nothing to release.  The post-release
re-check still runs unconditionally because asynchronous private-data
detachment can make folio_needs_release() false while invalidating the
earlier reference-count observation.

Fixes: 1b6444331beb ("mm/khugepaged: enable clean pagecache folio collapse for writable files")
Signed-off-by: Jelasin <captainai@foxmail.com>
---
Hi David and Sashiko,

Thank you for the review.  I was not aware that Pedro is already looking
into this and related issues; if an existing series covers this, please
let me know and I'll rebase or drop this patch.

Changes in v2:
- Re-check folio_has_attached_private() and the exact base folio refcount
  after releasing private data to close the asynchronous NFS private-data
  detachment race.
- Guard the xa_lock drop/reacquire and filemap_release_folio() call with
  folio_needs_release() to avoid an unnecessary xa_lock bounce.

 mm/khugepaged.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 7 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index d0a07f8..29def51 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2458,12 +2458,6 @@ retry:
 			goto out_unlock;
 		}
 
-		if (!filemap_release_folio(folio, GFP_KERNEL)) {
-			result = SCAN_PAGE_HAS_PRIVATE;
-			folio_putback_lru(folio);
-			goto out_unlock;
-		}
-
 		if (folio_mapped(folio))
 			try_to_unmap(folio,
 					TTU_IGNORE_MLOCK | TTU_BATCH_FLUSH);
@@ -2477,13 +2471,17 @@ retry:
 		 *  - we hold a pin on it;
 		 *  - nr_pages reference from page cache;
 		 *  - one from lru_isolate_folio;
+		 * In addition, private data attached to the folio (e.g.,
+		 * buffer_heads) holds one reference.
 		 * If those are the only references, then any new usage
 		 * of the folio will have to fetch it from the page
 		 * cache. That requires locking the folio to handle
 		 * truncate, so any new usage will be blocked until we
 		 * unlock folio after collapse/during rollback.
 		 */
-		if (folio_ref_count(folio) != 2 + folio_nr_pages(folio)) {
+		if (folio_ref_count(folio) !=
+		    2 + folio_nr_pages(folio) +
+		    folio_has_attached_private(folio)) {
 			result = SCAN_PAGE_COUNT;
 			xas_unlock_irq(&xas);
 			folio_putback_lru(folio);
@@ -2511,6 +2509,47 @@ retry:
 			goto out_unlock;
 		}
 
+		/*
+		 * Release filesystem private data (e.g., buffer_heads) only
+		 * after verifying that the folio is unmapped and has no
+		 * unexpected references. filemap_release_folio() may drop
+		 * buffer_heads and clear the folio dirty bit, which is not
+		 * reversible; doing that before try_to_unmap() and the
+		 * refcount check can leave a bufferless folio in the page
+		 * cache if we later have to roll back.
+		 *
+		 * Avoid bouncing xa_lock when there is nothing to release
+		 * (e.g., shmem folios and file folios without private data).
+		 */
+		if (folio_needs_release(folio)) {
+			xas_unlock_irq(&xas);
+			if (!filemap_release_folio(folio, GFP_KERNEL)) {
+				result = SCAN_PAGE_HAS_PRIVATE;
+				folio_putback_lru(folio);
+				goto out_unlock;
+			}
+			xas_lock_irq(&xas);
+		}
+
+		/*
+		 * Private data can be detached asynchronously without the
+		 * folio lock (e.g., by NFS commit completion), so the
+		 * private-data reference accounted for above may have gone
+		 * away before filemap_release_folio() ran. If that masked an
+		 * extra reference (e.g., a GUP pin), collapsing the folio
+		 * would orphan the pinned folio. Re-check after private data
+		 * has been released (or was detached asynchronously) that no
+		 * private data is still attached and only the expected base
+		 * references remain.
+		 */
+		if (folio_has_attached_private(folio) ||
+		    folio_ref_count(folio) != 2 + folio_nr_pages(folio)) {
+			result = SCAN_PAGE_COUNT;
+			xas_unlock_irq(&xas);
+			folio_putback_lru(folio);
+			goto out_unlock;
+		}
+
 		/*
 		 * Accumulate the folios that are being collapsed.
 		 */
-- 
2.98.0


