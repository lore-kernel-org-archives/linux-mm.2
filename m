Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2EC9606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5xkweAN
Received: by kanga.kvack.org (Postfix)
	id D70446B05B1; Tue,  8 Dec 2026 09:42:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D207B6B05B2; Tue,  8 Dec 2026 09:42:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C37466B05B3; Tue,  8 Dec 2026 09:42:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5BAEE6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:42:24 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A985B1A0BA0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:42:22 +0000 (UTC)
X-FDA: 85521081324.09.845498D
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf07.hostedemail.com (Postfix) with ESMTP id 0AC884000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:42:20 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D5xkweAN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of studyjinhuang@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796740941;
	b=M8gMrCtzEKzCjuMUjsQSTz/hr/AtpiPZg+uTHTHEcbHdpyBSw+NUuDl5vxqN3J7qgW/ZC0
	Hv9YHKV313JhfsZppmYdh0LyiuSo+dXxhtOu34DBJzN+L+AOeFrl+JrBkVoOiQYvnTrxf9
	75JrsMPgQhGpONnWPYU3YIZWMZbQMBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796740941;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Sm2sEkJlSLs3JPtGDxwLFHyuIu6fA7qE5Y44HJC7eww=;
	b=Ys3cBmrvgupBMhhFLgIZGoONFv/1sc2mHCBZpqeWKNwHnSsNuBBU+3GS4uqZG1y4K46/or
	LgOjgmK0u93CeEeyy24XObwu0cy1C7hMxWLDBAoZwHTyWrqSLLhs3IebhAeQUKoB9un+LV
	gRpnrVrbAoJ0grtWZucv5gg2bDOcxf4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=D5xkweAN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of studyjinhuang@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso2849200a91.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 06:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740940; x=1797345740; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sm2sEkJlSLs3JPtGDxwLFHyuIu6fA7qE5Y44HJC7eww=;
        b=D5xkweANoSDQMhQtFVp+Oa5zRZOsw0FUnEN8eYbORTAPeflpIDJI81UsIj/93u8rOI
         //r95Rq7thCgv1UELxZOc41IAmKX60LFwm+Mmup0astFBU36vKAXqsFU4SqLsizfKmvx
         3D+kqw7RqSkRW/egm0oSAw09KJY6YFLDoMcOFUXm4yaVKd0hS6THnakQSEc07gkxGEpd
         z/EZLSFmOs+IjX57Q2aFRrU9ptTkHGHI3t3L2EJmBgbAetOuUJMOXHZ+kxy57yCGkJ+j
         PVbCvf9TKwTqJ6oervWWXBnh/KQYhP7gCQQ3UQJ7mW2DHuXZGjEb5IOoDE+F2D1rUff0
         0G5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740940; x=1797345740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sm2sEkJlSLs3JPtGDxwLFHyuIu6fA7qE5Y44HJC7eww=;
        b=xm6q6e8bwPKXokkvD3fO3eW2JSM9mc/H4d4v8aPyfNxz5UIhBtN5ifymx/7IsgVdHZ
         L2iIefUIZVFw7V2ExnacpiHxNAubaYV8Mb5ZumHUVpUAYD4r4uqMc3bs8fj1w/LP8zWk
         5B6Yojp+3GAc4AAVczwr2knM7Th//8aGw7dKR6o376c5nB8Z2PpJhOFYxA1pdUkMtn3z
         QVmojqsBr2VQRNtXq53YiVEQHByz7pAFEpyYBi3cgC4AQxDpAMT6Tg0RWfINqqMaAkwj
         9Ap4RRZKQsfJ8mmhXYXQE+qwsaKjknFlGi5dXrQZrIk2MU+oPI1E3RVtUwZmkrAVApQf
         CQVQ==
X-Gm-Message-State: AB4q+uHfymOCCIzDW3/O8F0AKUvruICBBywaTnRTavI6apRGQGyaMwxB
	obLgstgLwkOiOMfSJzGFh5V5Yj0Ewi52CMoNwks6/2/i/zsN54fF3kw9
X-Gm-Gg: AZFdTZefPpj2dl7dSCdH1iprYX++1ikCG2YM2lUlaRgiQtwDcR9qMnY2i+aEHnKPM3c
	6tBCNv6JjLNdIzuR6gMffbeKb+DJamhe5nG158Ywp88jMBzODTw22QEzqiHCzCVDrxKmQdh3ZEY
	da1WTuLw8KeUTXOiscdQH2BxxC+oQY4tjZgHxFiessKHxDES6b2y6o9ICISRA0PYSAAI8hf6k+e
	1r0e+C3ojDSP5jN5vZVMQU48tiD8tqlhxJJYbP8akVXJyPOIuAL0fRskUexB+hWrGUKBi3JFdeC
	vUFMHJZH96LbmBzYyVNSwU+MsBnQDUlsro8wW04c3qSZYX3uzaazTwsUTvDkAHyDJZvmdJn2U6D
	N9oBq41i+3s806QW8T1JZMkNS3v0RKda/icgvlBMRtl0hof+E4oxGxzZcTZHTbZAnEtyBDNgrOH
	C2hIQeJACbR6gdc4SZbxaAgEfcg1ljqdzdgj2jp4HmZNdHpf57coyNwW2LH3XDbucoAYwbVPtZU
	ToExHJ6y7O/W5DkjooEhOc84j7jFfiRlQllhuNHGS0wKafO66v8hy+UgADxIG4z9u+H/n/lrmw0
	7OqyuL55VRSNaEkwyMJDWDyncC94gOkkPea+zvxm/xxDFxy1M0kyj0NsZUnZK5UlkA==
X-Received: by 2002:a17:90b:180f:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b5e0699506mr13050488a91.51.1796740939553;
        Tue, 08 Dec 2026 06:42:19 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40217sm4748835a91.9.2026.12.08.06.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:42:19 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>
Cc: linux-mm@kvack.org,
	David Carlier <devnexen@gmail.com>,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] hugetlbfs: unmap private CoW copies that race with truncation
Date: Tue,  8 Dec 2026 07:41:46 -0700
Message-ID: <20261208144146.611017-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0AC884000E
X-Stat-Signature: spd1tq8zr4kjb7ghxwgc8a9zcfmfeeqm
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796740940-43089
X-HE-Meta: U2FsdGVkX1/dlREZSgNlLcpFu8REKPEzULanHCbiJkihA89ek742alGUruPlq5iCIW4orLhG64R00PhzNpG28oVshSJyKX31E4Akfe74gF9S0OK8PN5hJSjq2Tv/3+5igxuBlQWYBS2Yf0pcPtGO0b6b9CVImpJcTfQz0TX72MW72CbEP3pKiqRGr3l7IeocN3BFOBnCyyUEL87UJ/RJ0IoZQeIMAa3Xqjrqu+djHdOcU+vtdR5J5WOUbm9N4afV9AN1YhdQMdP/ya2qsBO4psVVY/lSAFibv8R6cDj+cV1eOGZRTyOt3SW6kMC8VOOdX2zqIOILPA187+qAcvKF0/hbgFg2kkNyDATNmV+wtUSlmxfkBxI8DcfX+cqFRPD4jX5iwkShWUXPCXhVjUxbfSpMTfKU3NAUcPjHFjjreKARTbbGaiB+hyxh0N/7zj0YsmEO9Wfw6Xdts1fg36YOQvY6TYda+yMoOq7E+eUsiJyZyLKj4GMGULIfCXF+jr7t4knKK5BhvRfKxWyrYzFLlBNza/EOiyCP9Z6zxh0I23nXHQ81sLewePjWt6KUxeElMe9ehTCCPtn3WCRgLANDZ3Skb2kk89UhtkYTn/jjggwBdHbyBFUOIhNM0EWY5UWwm9BjTpq7DTzKx9QcXM4Cng9cNLATllzMF1DFeX1/Jj3ODYkoZibWJv7AZithWbLnuRozW0w6wOIOFfn+t0FBFdgXImgWRotLX+Y5iS0FJmzv9+PoiRYjBCNbbHHuibKQ6G1fDVs03eZ8Vq/s6PGZ9D3F1zXxv6MPAyEHFXqBqGmh8VG2DKDvVoMaYZL/1F78jfWjs3TenL45R7PLYsHwKZEY/ANz4efqHuLtmF7zsV+A5nS8kuavYhCmIg7imut2yEDqXMNRm1VDZ8PhBVzGlAnAX2Wvc8dMnDmHgEpdH+El4bCGIH2LyPbC4REeqJXIP+wiM41R3/sy004dJrF
 ct34KoX/
 VrgDo4pcZqls6qlc2TjgW9vIgVKcsX0IbFafbNc8x6+t/jI3wwQMCNgO5shQV1ijKQhaichCDFbcj1kzGKUrBZcEf3PLdS/Is+MKsYJPXhsTGVbp8VJ+fwAZYK/vYzqdbyTitxZlWjELrXGvDuRa20YahE9G2yjPlViYmyAwmz2Wnjjmu+8oGMblt09X677ItMSMsO8yoY7aByqlyYNMXx2NWWo4AadgDPAuTGd6aRlFJc01/Y3ULFW81b4P1WCd8uW2dTC0rh2gHuFlKDgsYq4t/JOd1825W2MNbT5ZjvpxgSmKYNBEBS5r6554PLITQVQEbni2nZL8ZkpreWDLjxIpvm+iNzJqMf0bIpK9ucWhVV7uMKE16X+eN/TFMGwFLgqXMnoCrz7iZia5L7vv36RUmB83v/kIY7Xgvjbc3GbLgWAshVdtYlWcrH/KQr2thEaoIWwTVxSqg+WB0mQ/wwLyE5XE2gBCpKTNmI1r7cXRF/bHCOunfJ8K0+fOiY9pe+MtZtGP4XBEhsNxjMVszzBb2DecznMIaWc1iRBDtnWEf/Mu6KQowzL+pmJjl6d7gZhbvNc8sfi5G4fLw1EDAOHe42sPuKA8ZiKp+BwAM8YPQf9u71IzNtFUjkCBUgHwiHfCzRrpSvsZofNWg/PfMblZH5ZeJMRPuhZ4B2ldK4czZbMdr5vhZghv1CkUXsouGf10vuioTEuDknpqW7HCshqgLxzFdXwlbSxczmZBGhVK5IzX0FfOa1W9IsOKZ226UV7CO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a fault in a MAP_PRIVATE hugetlb mapping finds a folio in the page
cache, it maps that folio, and write faults replace it with an anonymous
copy: hugetlb_no_page() does that right away, and hugetlb_fault() does
it for a folio that a read fault or UFFDIO_CONTINUE mapped earlier.

Truncation updates i_size, unmaps the truncated range from all VMAs, and
then removes the page cache folios under the fault mutex, unmapping them
again if they got mapped in the meantime. If a fault maps and CoWs a
page cache folio after truncation unmapped the range, but before
truncation removed the folio, nothing unmaps the anonymous copy:
truncation only unmaps the page cache folio.

Consequently, the copy stays mapped beyond EOF after ftruncate()
returned: accessing it does not raise SIGBUS, and the process keeps the
folio until it unmaps it.

Before commit fa27759af4a6 ("hugetlb: clean up code checking for
fault/truncation races"), hugetlb_no_page() and UFFDIO_CONTINUE
rechecked EOF under the PTL, so a page cache folio could not get mapped,
and consequently not get CoWed, after truncation unmapped the range.

Fix it like truncate_pagecache() does: unmap the range again after
removing the page cache folios. Mapping and CoWing a page cache folio
happens under the fault mutex, which remove_inode_hugepages() holds
while unmapping the folio and removing it from the page cache. So once
remove_inode_hugepages() returned, any such copy is already mapped and
no new ones can be created, so unmapping the range again unmaps them.
hugetlb_vmdelete_list() does not skip private VMAs, as it does not have
to take their VMA lock.

Faults are not affected; only truncation walks the mappings twice.

Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-389d5e1c-e977-41c0-81d7-9e67d87447ed
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---
Based on mm-unstable. The second unmap relies on hugetlb_vmdelete_list()
not skipping private VMAs, which "hugetlbfs: don't skip private VMAs
when unmapping on truncation" [1] (Cc: stable) from David's
hugetlb_fixes_2 v2 series fixed: before it, a concurrent fault in a
private VMA could make the second unmap skip that VMA on kernels since
v6.6. The patch applies to mainline and mm-hotfixes-unstable as well.

David Carlier pointed out the hugetlb_no_page() case in reply to v2
22/35 [2] and suggested taking the invalidate lock before
filemap_lock_hugetlb_folio() for private mappings, like 22/35 does for
new anonymous folios. That alone does not cover CoW from
hugetlb_fault() of a folio that a read fault or UFFDIO_CONTINUE mapped.
Rechecking EOF under the invalidate lock in hugetlb_wp() covers all
paths, but makes CoW of page cache folios that exist beyond EOF without
racing with truncation (fallocate() with FALLOC_FL_KEEP_SIZE) raise
SIGBUS, and adds the invalidate lock to every such CoW. The second unmap
keeps faults unchanged, like truncate_pagecache() does.

Hole punching has the same race, but there the copy does not end up
beyond EOF, and truncate_pagecache_range() deliberately keeps CoWed
private pages for other filesystems, so this patch leaves
hugetlbfs_punch_hole() alone.

Reproducer (unprivileged; needs a few free 2 MiB hugetlb folios): one
thread faults on a MAP_PRIVATE mapping of a MFD_HUGETLB memfd whose
folio was instantiated using fallocate(), while another thread calls
ftruncate(fd, 0). Once both are done, mincore() reports the page as
present and reading it does not raise SIGBUS. Variants: a write fault
(CoW from hugetlb_no_page()), a read fault followed by a write fault,
and a write fault resolved with UFFDIO_CONTINUE by a userfaultfd minor
fault handler (both CoW from hugetlb_fault()).

Tested on x86_64 (virtme-ng, 4-8 vCPUs, KASAN, lockdep, DEBUG_VM):
- Reproducer on mm-unstable: the first two variants hit within the
  first few iterations, the UFFDIO_CONTINUE variant dozens of times per
  minute (with a longer delay before truncating). With this patch: no
  hits in 680k, 1.09M and 1.18M iterations, respectively. A non-racing
  control (fault, then truncate) passes on both.
- mm selftests (hugetlb, cow, gup_test, userfaultfd categories, with
  CONFIG_GUP_TEST) and memfd hugetlbfs/shmem tests: same results with
  and without this patch, no failures (some subtests skip in this
  setup, e.g., those needing swap); no lockdep/KASAN reports.
- Folios beyond EOF allocated with fallocate(FALLOC_FL_KEEP_SIZE) can
  still be read and written (CoW) through a MAP_PRIVATE mapping.

This patch was prepared with the help of an AI coding assistant.

[1] https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org
[2] https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org
---
 fs/hugetlbfs/inode.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 90e5c304e542..082f0ad30855 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -638,6 +638,17 @@ static void hugetlb_vmtruncate(struct inode *inode, loff_t offset)
 		hugetlb_vmdelete_list(mapping, pgoff, 0, ZAP_FLAG_DROP_MARKER);
 	i_mmap_unlock_write(mapping);
 	remove_inode_hugepages(inode, offset, LLONG_MAX);
+
+	/*
+	 * Until remove_inode_hugepages() removed a page cache folio, a fault
+	 * in a private mapping could have mapped it again and replaced it by
+	 * an anonymous copy (CoW). Unmap the range again to remove such
+	 * copies, which remove_inode_hugepages() does not know about.
+	 */
+	i_mmap_lock_write(mapping);
+	if (mapping_mapped(mapping))
+		hugetlb_vmdelete_list(mapping, pgoff, 0, ZAP_FLAG_DROP_MARKER);
+	i_mmap_unlock_write(mapping);
 }
 
 static void hugetlbfs_zero_partial_page(struct hstate *h,
-- 
2.43.0


