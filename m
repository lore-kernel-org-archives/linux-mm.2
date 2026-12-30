Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A60CE606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 10:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=zSOS8AMU
Received: by kanga.kvack.org (Postfix)
	id 6AE4F6B05B0; Wed, 30 Dec 2026 05:53:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63A036B05B1; Wed, 30 Dec 2026 05:53:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5020A6B05B2; Wed, 30 Dec 2026 05:53:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C183A6B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:53:26 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 299581A0B06
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:53:26 +0000 (UTC)
X-FDA: 85600338012.08.A5ADFA9
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	by imf11.hostedemail.com (Postfix) with ESMTP id 73AA340005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:53:23 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=foxmail.com header.s=s201512 header.b=zSOS8AMU;
	dmarc=pass (policy=none) header.from=foxmail.com;
	spf=pass (imf11.hostedemail.com: domain of captainai@foxmail.com designates 162.62.58.69 as permitted sender) smtp.mailfrom=captainai@foxmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798628004;
	b=Kc2mCNpLei/Hf2jIa3BxVnfG/Vmu3jOT0xcXekON4YH+BmIhnva2kPgAbONjdyQfX/ZUDd
	OG06gmGV5Z3kyfHktAFsRu8YqlI7okzZXswsXaHHREMoLHgcv5W7TYNqBmyn7OGRu0bcPy
	4dgz+aVMFinkJAVQpHuRhl0gmTLnV9w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798628004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=wDdupp2PpOmmNhSGNy4URxH0bLaHIR4IUjIkDhOXz0c=;
	b=ZvtZydDTHowHDZmHOpO+quFPDKQJFOF3wawSC7tGQTrowgGXWSWOiPq73iA9g/4MOFvPs8
	Cs0AVFo1cMyKynGDI3DBuAmtkyD3BsKX2LhX3qHkbLOMI0H+k9l5rDEBLvlSwPTM+R8Jqq
	9b1nHgTk2nqFsl6KqGs44kHGD1bqAl8=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=foxmail.com header.s=s201512 header.b=zSOS8AMU;
	dmarc=pass (policy=none) header.from=foxmail.com;
	spf=pass (imf11.hostedemail.com: domain of captainai@foxmail.com designates 162.62.58.69 as permitted sender) smtp.mailfrom=captainai@foxmail.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798627998;
	bh=wDdupp2PpOmmNhSGNy4URxH0bLaHIR4IUjIkDhOXz0c=;
	h=From:To:Cc:Subject:Date;
	b=zSOS8AMULz4Q3YlwEFQ7xXJ4kIh6jdGFJWowJObwFpsO3sZDVGVZhivZo7pEGnzvr
	 I0Gjcqc1Luo4eIXXCa2WIKNglauwuKcHlkH4FnQmhI52F10hQ3OdmHKzWn3eVBq4gk
	 7oyuRwS3Exd90/orI5BPvebmwfZvl1g2vNeshwVc=
Received: from fedora ([183.222.218.120])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id D4E9AAE3; Wed, 30 Dec 2026 18:53:14 +0800
X-QQ-mid: xmsmtpt1798627994tlajlrqcl
Message-ID: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznOWaRQGP6MHeeq7t3A4T3Pnjnjw3UqSTN8eAW4dXnx9Rid9h15i
	 B3t3jCH1Bun6lvRvnXDMcbWa3/U9AVOQgCvpPD8+vyXMnkE+VwNoePfv/fO8eARmSqrDJ7VDFnBm
	 U2/5zlDqLSDiTRMvZoG6XA+jQ8bz0w4MU1ecll7NO5g1Ya6mW5b7UskJMUemVls5aXWbjfqv/gEA
	 HVBQjJw2ewScu7MtWcJSKIosg138t/rPNXMIP1dA22G35YnioyYj3rC3/v2jxAWoWkuRXf08fl5N
	 ZCBH3FalCaEGKe9++w2x9simYCbdJT6FgbK2v3I5z4tM6XcjWxHQw8mUVLwZmNisq8fitdak2O0X
	 XXW6UOE7C8gOpwTTp7zpkUSqplFo3u5OS8DVtt4rlkGSx6t8kZDvFbm5ua2JdAtkA8uFnWdOXX59
	 52K7O7FyCWCDP52bx9xrBl30ucZacR0UJ0MbVQNiCLFeiyTm0SHBAI4QmW8zp0AhjIPp6BdhCeS6
	 L56+lVHAU0boU7aQu67tKyVUglXSvK7MfHF0l9KjzuTBNJQnVAiIYXNT+wmxH6YQkwSSM2RBqgfI
	 z7FkjaIvXePtPAr8X+zrsZ7i4GOsCLVeZswASOLnsXWC/w/Nxu7gKWI5Jxw46EXuKXk9oGNLZbia
	 MuKZnrBJuyXRKqr7RHhCkXLrFqfRgcsr/qu7+pD1vybkPFNbJB8+yPbfFxg2fcMQcs/vHDDTz23D
	 JDB6rOkRnpK/21EOQ2gXQD9qx5llhAxu+DuCJJkJG0IkXgRt+xxtXHEnOX8L/nOCVA5zSfHhYbqV
	 AKVF/fbyuHrcwc9sVXqrfBGX1e4+OglFLyjBIwggnGVyzt9nhyqHhFhklhBnvVbgHzAekzISrgBn
	 S/nFAEd3qS3W7IyFpB2kCg3ZQfzckrMMObBjCtSmmHoJqUZmxEmNt9wJdA0Y374fP4sKoIc1g6i2
	 j0k4quqYXS/2by2vNK/UOw+DFjXhODflnXa2bbGxZevWOia22ub44ap55sGAMueqbt4Aqp9P43X4
	 hGFgsm3gPiEttIJoMMWmz1xFmHC9LhJ4hSxdKbN/xxSh/rzzJFL+Av+Gvi8EFFW5ZGi5y61Q5o78
	 dehLdU
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-USESPAMBG: true
From: Jelasin <captainai@foxmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Nico Pache <nico.pache@linux.dev>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jelasin <captainai@foxmail.com>
Subject: [PATCH] mm/khugepaged: fix bufferless folio left behind on collapse rollback
Date: Wed, 30 Dec 2026 02:53:06 -0800
X-OQ-MSGID: <20261230105306.338954-1-captainai@foxmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: hjgaur4c4w15u8crig4kz63a6ka7wpho
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 73AA340005
X-HE-Tag: 1798628003-242353
X-HE-Meta: U2FsdGVkX1823oAYQqinWg16TfEhXy1C6YIOBMlDbsyxd/bZ4mBYILmWEJl5gFVF1YTWyiDWJCNkFe8mWCvAksKrwz8nFDg572Rx462q08OCyw/becNBAmAhCunA4AFmgJFq9OIgxj8KnBKeVpCtbQ/Ac3V8G2RC5a8KklEYay0yIqAiezmu/Ikkp5Xd/KJYioySZnfcHgot6mh6HhzvumfGW2a6mRZEF5at5hkxnEI7IqwDnWKClTO+oj9SXriGaY1GiKGqkKcEF6m3m3Ft2N2bWuYdfBkkIZn4HIZNlKekWI/y3IWuo0xEjT/OimItW2KtJJSahv8fim4W047SYVvg+iJxhk5D9WPOTRGS2neLCNf/8rPlRE52Jz+sZm5oWgiRScK/SAZGJJH5yWqJ0xRRN5jW/ef0ci459hSN1sZqWXeO6jK/SawNzUR4Pk48LHzkF8oMS0CGIKF496gvepGK6VUBd0rcm2JmebHU/MbPWcY7I9DztcfkMETknokvgYQ+KnuR767nVH56wMAee13S41Wr5A/QxtRVbfzurvpUE0gNuBVLCMCY6MZeMge8qC87SZCZpc+P48JXSf/aJlmLugJDKCAaQjVetI0W2AKfN/VDMHD7EoDidVIYzb1brXjV6dY4lQOqq8Ktv8A91wrN9m/ENZB1qkFjd33aZE2lBxYo/U6in1Muoc0Y6kLPi5WAqGRrTVQbJoj/W8iT8H1kl5n/kJbb+EUAMbit6+90fQfC85oDKJ3UUq4HR9OvYf24u9XoC6KxCsaxO2qMBkWMzVlxzm/QR8OH+JwXYPyLO7+n8cNJq+oDamgyK0w1/rpaoD2g46McurATdiVFEGy1Pv47EdngNbykm2YQhZojJVmDqBFYsXYFkb3CS8lllM28Ia6AuZLvJnlCWdGvO7twX4wHWLtHPzin5uIWwu5AasN7/NK/taqMhfp4+1BI89IY1Qz2yll5gWu8pRI
 TZldol+h
 LkReyeP6tf2fCtzZoLa88VfkONqLaqVC/EUbFBcLYJ8jwvlbK57NUwkxmSYaumoY/03hFFotsHdtXVB4dklLeF7DjbdJLHEy6/ZvkyWUNobtz8w2Ko068ZlH/7IJHNepREwv5OhDJ6pC0yD9bFOGBgRL2MSo4hnmF9VVXL09Me1FXxCO0Yhzw/MCqN/bwzG+4IZJ3Kvt9+pJvsMhvFIe7aOGEOTqngFL5N9pd/uPYddu5Um8eiSUZh9m19/q4TDoIzJ1FMzUEl+mEJoTY5q4OV3n1XtKF5yCiw3HFLvJlO5zXfODI3bvagASigOpGNdUA3MWsFuK6WTXkz18gZxjjsoiL2R/dyh41y9W7T5qW4EJfZsQzIkzbkeiPNDsA4+M/WpCXnjh6yW8L3P6u2ToxmGgPS7Q9KjkCDjhWrgullTjqLpBp8fwVe3PPhRLa+mC2fCkRj3Ud2ootMgdd6KQWyidVwOElLejb16Efbi2mLraPgI4=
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

Fixes: 1b6444331beb ("mm/khugepaged: enable clean pagecache folio collapse for writable files")
Signed-off-by: Jelasin <captainai@foxmail.com>
---
 mm/khugepaged.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index d0a07f8..d4de8da 100644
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
@@ -2511,6 +2509,23 @@ retry:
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
+		 */
+		xas_unlock_irq(&xas);
+		if (!filemap_release_folio(folio, GFP_KERNEL)) {
+			result = SCAN_PAGE_HAS_PRIVATE;
+			folio_putback_lru(folio);
+			goto out_unlock;
+		}
+		xas_lock_irq(&xas);
+
 		/*
 		 * Accumulate the folios that are being collapsed.
 		 */
-- 
2.98.0


