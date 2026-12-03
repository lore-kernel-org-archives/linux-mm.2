Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90E35606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=W04I9hgp
Received: by kanga.kvack.org (Postfix)
	id AC7E96B05C2; Thu,  3 Dec 2026 10:17:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA00B6B05D4; Thu,  3 Dec 2026 10:17:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B5706B05D5; Thu,  3 Dec 2026 10:17:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6DA596B05C2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:17:30 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EB5B2140785
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:17:29 +0000 (UTC)
X-FDA: 85503025818.01.2612976
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf18.hostedemail.com (Postfix) with ESMTP id DBEDC1C0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:17:27 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=W04I9hgp;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311048;
	b=8CphLUNDzO2FKpD+yiq2Q0HGyG8lYYS/ppkQxc23VcojveV1g9h3OJOSf7oFnj6olDQTxh
	GXVJpYnkEK9XNLwsszhNcDCxG8MJL82iuNNyvwc03b/I+CLVqHEzrkAgI6qbXk5wKlOHRl
	8AcraNrBM6uGihvEKS5iY/KGbTnehiQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yvJ/g+Sho4i8774LhDBu+oa67Ae0nerCPUcNPbgBKZQ=;
	b=gZL34btQnAUV+ZP5q+ZMkQKXPWrB8zfkjqRTUtYAa03vn1XN4x7ZTk7IQeH/mBbolWg78L
	mSRiK84qPuR/SEhd6T8dUEsQCdAp72zdONDpWGO875ophI68ewh6SYSayuX1ug4RmxGP2c
	S6qL0+fTM4uCFD94AqQ86RshQVKGl1M=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=W04I9hgp;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1ABAA14BF;
	Thu,  3 Dec 2026 07:17:24 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6AF583F7D8;
	Thu,  3 Dec 2026 07:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796311046; bh=F++8GQl5AX9N2E44AJxrahn7c99qXy1C45Uii/trGv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=W04I9hgpnhywDIeFl8IBztI8tEohUQ6GjRX0EAcPp49xoWO6bRITDI5et4tYHt9mb
	 Qcfx6ZSdLlMMDzadhXBpR+XOCr+aY8yr6qWfB9hDRQQ9f/E46Q6Nbkp9oVesvItp42
	 YSZXIgn4VUFD2wQuzwPdhUV9l5oN6uR51F8tVz4A=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 03 Dec 2026 15:17:17 +0000
Subject: [PATCH 1/3] mm: gup: handle fault retries in __mm_populate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-infinite_mm_populate-v1-1-da5f1bccb3a2@arm.com>
References: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
In-Reply-To: <20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3858; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=F++8GQl5AX9N2E44AJxrahn7c99qXy1C45Uii/trGv4=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrEYf/DT6SWPk3+dUIywUxl7s6aPiArP7Ho68qo
 HU79KpISLiJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaxGH/wAKCRBt1cPRWsUx
 M11nC/sF9VXaDoC0NBewV57+do1U4qc7PbRBqO5AnSHwPx4ns8EiSgJOGIgO+KGaosHqdfsZqZD
 AUVNz5olunEk3jCGff/MFvwauAtoF80pYWmNQMnIy+fP/1XXoWO/MO3T4cOdu8luxolHEQrKl5s
 F/8N+TFL2gaaWCINcDxj+ywlDB86nlOdvTV1hYcfzhm4q1v/A/r4u0V7DLheV08rAFSJN7Vci3F
 Uqt6eiYxOYJZv/Um2vael9ITnzTniijBDjv38Qj4u6VBUp1NNUOfStoIV6ShyeGLpRewbQ/GoJT
 JggwD9qxty0qDrCtqZNt+OQHfes+0ovRhj+WxAcJb/ar8DYpsoru+OxBjLgR0JISE/8zH8AYSAc
 zcMccFFtXtyM+Vb9AXsK8sbGfRVKT1F5sKAdgWA9S+7AJUA567rH4UFGgmGa/XTaqGsh5YsfQNh
 AY5JkKnJL+0AO2ZEAYbauU4lUHrVJBUPNn4E+9vdLYBJyrg/dfkdt8PEaGXTtJxRTkcWE=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: suuoog5adnjaqfmxak6g6sj61agmyzum
X-Rspamd-Queue-Id: DBEDC1C0009
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796311047-473907
X-HE-Meta: U2FsdGVkX1/eoAPs71dJZfbaNenZsBDy5ELGC+j+zTfIOwZdHTMfBZ2FkUVJRsKW4hTDrKj4bAcFRwJqiZKqhj24f6C2du7lbNy2d7/SBitMCwACZjVnzWjVpRspep7qLr+c3RdqYBcZfOgrT4eG5Ye0ULZLcYHHSW+7xoY5lZiLOyaqzoOThYf1HUftfzjBBHsKMDh2yUabmSyrM58LAmm7a15ugVvuFcT6Brq9TKeDnOcKWRcOWyq775Z3LX2bmGEkq5XhnSyOaA7uRnfbmdpUx8chcQMk3n7+J3hDK+4M/D37iPhYE4M10mO+aIge5guVWSBpGXHwL9L4wVBVKiRfto94od4LNvPz3kJKu3B8nhYaaHbsXo9hANvIr/iYna61spZdMnEQnYZjdImDLkP+4DgwF2kxeD/3CTIniNyUXjkaJ+yous1eyXpr/y0voQy0DQCz3z4u7xiD3HDQt4kzh/YlMRzzzPXnt2Vpwr7On9ZE+Sk4ULdmB2twjb3enpwK287YxMYFx1WsmoNixApdHPxejXgB3asb44mlNj59ZN4DCVVVQ/hbuM3j1hY9iWsbtlAA06shrKV2exclZSApzReZLmDOsjUsxnIBCREyyZEMXYTtqqWTdHvZDhxd6DCD6OzMWP1UwmdULrirxcwc74EMStD5fEGgZ/kmMXl+Aqm4VdjBRr9PtNClN7hhFW46MOOwo3OeOwaPolqdJJcA3oj82wVgC9blBfJExvT0VCQ4zDcU2YHRqEbOne2JIS+drgFhvDcQ/Yn6CY68EelwsdJtG2e2+/0WAXyi2tT6/vhHr+Ei9ZyacX8s1khy2iobiflgqE1VhzZfo5rBEKOaYoUSwRAqvN/h4PLBQct3N35tdAEYHaTwlMTUGrNllMMyXHblUNjGV6GcpzyLNG1esHd91eoxU3HrO2vIwTsOK/uw+XTY/HQ1Do3kwClvl05dqx3UXuieScsuQUZ
 M45ZPuRZ
 RD64CqzarVHkUR/Gyi3Dk3flO63q/C9YmB1etyVv1ymwn//LB0uWmlKfqBEbHLXddP4dO5szyYvIsSRcFrGeCh1qiEjoL7KO6HL1Lsiwz/u3uBnC8bDTsxhWnNSzrEcawHqxMrcd4xetHBSlJ/rJACyyFX5rTT7Q66Ajn1aOYadg9OuQ4/HW1MlMnb+UsWMIH8KD+xD4MHTSYOmacfdTcOyEfrrPHw4hb+9RTAWgcyBaFUbteW5igWam99c2GfmmxcWgNksArfbm5/pHoN0Sa1HnhN/+PRJq7rDQUWQZ6xGPvh8L/QpEHOsHJ7VyLytZSwcBQjD9RHV3f09raBUKSVaXgnHPWdSCGmxa/jiKKMJAQfBIXuqXX9JWk/PBrIpL8z8H2d+oje5Jf+ObdgOkmw5zfqGKDGwgzLThQ4XACwEl2AtJTq74eKud/WglvoJmVQg+kadL5PFTFT2Et3KHOufMDUPfAUV6HG17dYQZNlQcVUxaTMuKoC3lWsb0aDoz45C8PEiNyxu7eOUkNrtMRceRtFw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When populating a file mapping whose reads repeatedly fail,
__mm_populate() can retry the same page indefinitely.

On the first fault, filemap_fault() may drop mmap_lock before reading
the page and return VM_FAULT_RETRY without reporting the read error.
__get_user_pages() then returns the number of pages processed, which
may be zero. However, __mm_populate() retries the faulting page without
FOLL_TRIED, allowing this sequence to repeat indefinitely.

To address this, track whether __get_user_pages() dropped mmap_lock
After reacquiring the lock and looking up the VMA again, retry a single
page with FOLL_TRIED.

Fixes: 6b4c9f446981 ("filemap: drop the mmap_sem for all blocking operations")
Co-developed-by: Harrison Crosse <harrison@crosse.dev>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 mm/gup.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index ec0bc9920216..d2ff0b667e37 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1886,7 +1886,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
 }
 
 /**
- * populate_vma_page_range() -  populate a range of pages in the vma.
+ * __populate_vma_page_range() -  populate a range of pages in the vma.
  * @vma:   target vma
  * @start: start address
  * @end:   end address
@@ -1905,8 +1905,8 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
  * If @locked is non-NULL, it must held for read only and may be
  * released.  If it's released, *@locked will be set to 0.
  */
-long populate_vma_page_range(struct vm_area_struct *vma,
-		unsigned long start, unsigned long end, int *locked)
+static long __populate_vma_page_range(struct vm_area_struct *vma,
+		unsigned long start, unsigned long end, int *locked, bool retry)
 {
 	struct mm_struct *mm = vma->vm_mm;
 	unsigned long nr_pages = (end - start) / PAGE_SIZE;
@@ -1949,8 +1949,10 @@ long populate_vma_page_range(struct vm_area_struct *vma,
 	else
 		gup_flags |= FOLL_FORCE;
 
-	if (locked)
+	if (locked) {
 		gup_flags |= FOLL_UNLOCKABLE;
+		gup_flags |= (retry) ? FOLL_TRIED : 0;
+	}
 
 	/*
 	 * We made sure addr is within a VMA, so the following will
@@ -1962,6 +1964,13 @@ long populate_vma_page_range(struct vm_area_struct *vma,
 	return ret;
 }
 
+
+long populate_vma_page_range(struct vm_area_struct *vma,
+		unsigned long start, unsigned long end, int *locked)
+{
+	return __populate_vma_page_range(vma, start, end, locked, false);
+}
+
 /*
  * faultin_page_range() - populate (prefault) page tables inside the
  *			  given range readable/writable
@@ -2028,10 +2037,12 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 	struct vm_area_struct *vma = NULL;
 	int locked = 0;
 	long ret = 0;
+	bool tried = false;
 
 	end = start + len;
 
 	for (nstart = start; nstart < end; nstart = nend) {
+		unsigned long populate_end;
 		/*
 		 * We want to fault in pages for [nstart; end) address range.
 		 * Find first corresponding VMA.
@@ -2058,8 +2069,14 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
 		 * Now fault in a range of pages. populate_vma_page_range()
 		 * double checks the vma flags, so that it won't mlock pages
 		 * if the vma was already munlocked.
+		 *
+		 * If we dropped the mmap_lock due to VM_FAULT_RETRY, retry only
+		 * the faulting page with FOLL_TRIED, so the fault handler
+		 * reports errors instead of making us retry forever.
 		 */
-		ret = populate_vma_page_range(vma, nstart, nend, &locked);
+		populate_end = (tried) ? nstart + PAGE_SIZE : nend;
+		ret = __populate_vma_page_range(vma, nstart, populate_end, &locked, tried);
+		tried = !locked;
 		if (ret < 0) {
 			if (ignore_errors) {
 				ret = 0;

-- 
2.43.0


