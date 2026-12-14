Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FCA7606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 05:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NI8Jqvga
Received: by kanga.kvack.org (Postfix)
	id 4679B6B05B6; Mon, 14 Dec 2026 00:07:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F1846B05B7; Mon, 14 Dec 2026 00:07:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E1616B05B8; Mon, 14 Dec 2026 00:07:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 093B46B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:07:54 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9290CA8998
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:07:53 +0000 (UTC)
X-FDA: 85541406426.14.FFE04C9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id DD4ED100012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:07:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=NI8Jqvga;
	dmarc=none;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797224872;
	b=3+7tmqdwR2TaCctXm/4D7KVbxU2l8vH7WUj8ojvc8urQO3hHmf980Q0PfxTuXmoU1c3NST
	HBtmHX1zE9RNwKEPysNNTI38mJc0xZ9ab2sefqi/KYZmQVor1qk4yV+HsOjpOHNiD5q6RD
	KnTjPc7xiwgidyBW4DFH4ngcxGXXKhU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797224872;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references:dkim-signature;
	bh=HXwYVd1DheypDz1UwhFYdZZWjQJBtd/ibTmG9Bo/CEI=;
	b=skKEuFIWwqt0mQOu+pKk8QHrqK2U01XMrdWNkefstZW2T+utSoiNN4778nD79rVJOrAC8/
	c2TyoU2ZPFewskdlE3IU806aIeiScQ4DUUWGhlrr8Pa4lslP2ZmopSrke+XOPgdQiKjqAj
	y/lBIDYl1Mh8P6GusH7AOKV1WhdqFCk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=NI8Jqvga;
	dmarc=none;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 534B960A5E;
	Mon, 14 Dec 2026 05:07:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6CC1F00936;
	Mon, 14 Dec 2026 05:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797224871;
	bh=HXwYVd1DheypDz1UwhFYdZZWjQJBtd/ibTmG9Bo/CEI=;
	h=Date:To:Cc:From:Subject;
	b=NI8Jqvgavuc0GGDA/2JPPWZyoKIsiWCGpzITAGZs22dt4ke9DRT50/MvvojFQqJdr
	 i05QraFL9qpk8ceHWtEUlp+oxV+MXuWJKjFC1sICO/0QpbWtxIzcRYSP6PRkl56iBE
	 nH7jy7V9b+jlKOu8vU4ejIhQvJUtfd7Vprsa7cJ8=
Date: Sun, 13 Dec 2026 21:07:50 -0800
To: Sergey Senozhatsky <senozhatsky@chromium.org>,
 Minchan Kim <minchan@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Huacai Chen <chenhuacai@kernel.org>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
Subject: [PATCH] mm/zsmalloc: pin the module once its movable_ops are registered
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: nwawqacrqqqd11hbjg43ah1wdigii7m4
X-Rspamd-Queue-Id: DD4ED100012
X-HE-Tag: 1797224871-30342
X-HE-Meta: U2FsdGVkX1/t4b7EXcaut2urkx+LPJjsm3YF2Ikb4I2inJnVIeO2eM56sbml7WDpHv7v7sqXigbA7+ZOi20pszkVFd9yKN8FrCMOl4WUWyh60pvJBALygLIaKwKneu13tY3vfoFHqdUuSW/+JKlhduuXHl0RoIxSfYfn0+bd/CzCQIIjpuOFYxOQfCTKnfRpvLNCUbsEL2tg1S2jNfuaTUxH9T2DIJND32b6HY7sIWfJIb8gJY61VZOIh5mKkk/DoaCWuBtLzSAER9x1+95HB2f4uG3dUDyKA/Ny/hEwyaSNnGZ5tICGOpCclSNCz258GclTni3ozv+jLdt+MWHz0gRRNk6uhZ5sy1kTFxk2Tf4rXceEHszxqQshA/vvEwWt1I1wc/2hBWseNiQfbrC7XYbM5t3xeBXwFYQxN8s0zS9EVV9Pxv1kGOyDdUKBY5SCHo4w/zPk+LS7d8yX/hlwD+P7S46iN98ba3UUY8xFzyktNwmkw2U86zHSY82rNz0jHJWp6bAHyot6FMiFsoRWklyekF/wlPk5s4A3hRbuAh/h+bvtCBSehUSqK5Z090Qs3cleBz5lhw+Sg7+N3I4ozxSN/kO7MWofjEeXm/JG4fG3UGpJuj9ES7EUEWuEOBDpOPe3bTcM5emBfaTby0PkLnRhppd0TZWsNJLnMZu5fio8P70U9ZuEUcICOUvLAA9hmUcljRUHZtuWqPsTWLqCjb2PI1R/j1XEtMlvM4NBTw0PVTzH8OBHHxvZJYxRBAaWOL35HGDflZr2MdEzp7doZ/XSokfVyDLD29CyEEERP/t0Opbq8F8G9MMc7EgVlFdD3qxpFS7DlmVGy7rS3YFB0J0s0/hCNSvWXDGOrYVdo5O4bR+tOAEa+dHnd0RyMlyEGkahmeqTmuaKwFOqvzETGFLv9DdJbYIbWBi9WNYzIyAy8LCpep9Vic7d7DZOc8/913x3EsvzGhO/UiFHWlZ
 zuyPohTV
 m8lTOTzy3v0TDiYW4G9TBDQu4cL5Pvy1s9hb78YPwyoRJOjJBvy9nn/XoSDZtSPRTk66IhN3DMLlt9qrtPeteAI6Uzdvq5WlGsDl8HKVFqt3YxmLGedoB9I7ZFwldGmE7BBhCkh7KywKkqYshDUTKg0oK2VpFDLxX2Dqs7UDnaXEnDSQRTWSPllpeEU8NhxT1JrRfPbBADijo6UEf5aZoMKXII2PAWop/59Ege4Yl5pcLnBG5F9CKgs3B3lGY3ruyiG+AHlRcS7CxM21xPx5fXcmkR6+5hO2ZtYeYKXtZ+3bbQokql+h12k4Evb/Wbu32ydalFjUkHFnEKYuiw+pcu3deQflQYtzZNGOPNj7EDBF1IyGnxHpFek96xUvdG9zovQQCJNbIFa5lMxcNgrG8Dh/9l4WSTVpAJkDrJE/gAW5cfnOfm18cRgcbRP3RRVfPVcjdOGvK8xU+Ve1mlfHFRGMWCpFTsxa5th+saMqrWOXW0scxGaE6bW1ksdSgepNZ5XWzay4oInu30qjShkLrpzpaMUG7Zx5y/QZV0yM8N8c+LqvzmaG45Qs59v12T5C1jBUb5nqLS6Jw4kI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Unloading zsmalloc while compaction holds an isolated zsmalloc page can
crash the kernel.  zs_exit() unregisters zsmalloc's movable_ops, and then
putback_movable_ops_page() and migrate_movable_ops_page() call through a
NULL zsmalloc_movable_ops.  An isolated page can outlive its zspage and
its pool (zs_page_migrate() has a TODO about that), so unloading zram
first is no protection.

This needs root, and the unload must land in the short time for which
compaction holds an isolated page.  Nobody has reported it.

Take a module reference once the ops are registered, so that rmmod of
zsmalloc fails with -EBUSY.  The cost is that zsmalloc cannot be removed
again after it has been loaded.

Fixes: 053c8ebe74f7 ("mm/migrate: fix NULL movable_ops if CONFIG_ZSMALLOC=m")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Huacai Chen <chenhuacai@kernel.org>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
---
Found by reading the code.  Nothing like it found on lore.

Testing (x86_64 KVM guest, CONFIG_ZSMALLOC=m, CONFIG_ZRAM=m, KASAN,
with and without this patch):

After modprobe zsmalloc, rmmod zsmalloc succeeds without the patch.  With
it, rmmod fails with "Module zsmalloc is in use", also after zram has
been used for swap and unloaded again.

To hit the window, a test-only delay held one isolated zsmalloc page in
migrate_pages() for 30 seconds.  Meanwhile the zram device was reset,
zram was unloaded and then zsmalloc was unloaded.  Without the patch
every rmmod succeeded, and when compaction resumed it found the ops
NULL and oopsed with a KASAN null-ptr-deref in migrate_pages_batch().
With the patch rmmod zsmalloc failed with -EBUSY and zs_page_migrate()
handled the page.  Without the delay, 39 load/unload cycles against
4197 compactions in 120 seconds did not crash.

With the patch, swap on zram works (128MB paged out and back in,
contents checked), zram can be unloaded and loaded again, and the zram
and compaction_test selftests pass.

Only the compaction path was tested - memory hot-remove,
alloc_contig_range() (CMA and gigantic hugetlb pages) and soft offline
might also be affected by this bug.

 mm/zsmalloc.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/zsmalloc.c~mm-zsmalloc-pin-the-module-once-its-movable_ops-are-registered
+++ a/mm/zsmalloc.c
@@ -2376,6 +2376,8 @@ static int __init zs_init(void)
 		zs_destroy_caches();
 		return rc;
 	}
+	/* A page isolated for compaction can outlive this module's ops */
+	__module_get(THIS_MODULE);
 #endif
 	zs_stat_init();
 	return 0;
_

