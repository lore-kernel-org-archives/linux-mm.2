Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83589606A680
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 09:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3TLUBpp
Received: by kanga.kvack.org (Postfix)
	id 85EB46B05BE; Fri, 18 Dec 2026 04:47:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 836606B05BF; Fri, 18 Dec 2026 04:47:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74CB26B05C0; Fri, 18 Dec 2026 04:47:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4C7D66B05BE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:47:26 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C1B5F806A9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 09:47:25 +0000 (UTC)
X-FDA: 85556626050.16.B943AEF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 969FFA0003
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 09:47:23 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I3TLUBpp;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf15.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797587243;
	b=Kht50Slp56T3Nk/PdRY+Eg4q9lqC5ETT2F/9gZVb+VqCCHZNoyJfiHSKSMsBr8h6UW6XpL
	COjBGwkEO+q77T1UlxTcAcp8Vaaxz7H2wsf9OjhbKWUingfEo282ctSCe+4ozDwuVpW6K8
	/E1gvj6PonyHhOtqBG4CEgjaTsLYRQc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797587243;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Pc0XbZqx+Zni3oICXG3mtBdxgHTfHUZAZc7PW+BUZ3g=;
	b=GSz4Vb118oRT8BAgfL7spYfNXOztQ2fMM7GnHRIhf1i4tsit21S3gVpo2KSQ0ZWJGhAkb7
	W2ac37gCnLFxlL5iW3fIw9IYyfreg4PHyy/dXUOrOaV0fZJmc+vUHjY/bUgIF4IxDbYD6B
	iK3rva54dyO1GjkmL/rncTlSjsZI1d8=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I3TLUBpp;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf15.hostedemail.com: domain of devnull+daejun7.park.samsung.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+daejun7.park.samsung.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8A88409C9;
	Fri, 18 Dec 2026 09:47:22 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797587242;
	b=uEmZvKqKXSPXWbhn4WIXW+Xjsr5WedsMtZhOAmaXMQ68JNhr92JHoXXfJ7Z6c4LqokCp
	 div0R081CnMugwvip72bNL5NoPByJW4lJChULcZ0MLQgc8SKehLhFrKZtHFC8dE2jH0wc
	 NXvaAzr5l5S4fMJzqCIF1opL+wbahMdjzyf6/AyI6aBFVv1WP9qQRJdvLSwiKn4oGxVTY
	 +SwYLfzDUHUR/+JxmPvKZXCE6wf4q5aNP0f3jHz39YaAX4fO6hIImlrBoHPJgWigFl35o
	 auoS6eLvYmt6O1v/4rhc5vpjrmMMucJVAD+wWNMy5S77kR53DqEjezTWVYl56GCH8ug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587242;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=Pc0XbZqx+Zni3oICXG3mtBdxgHTfHUZAZc7PW+BUZ3g=;
	b=Q6ESW6hvy70PBGnVdXp0maNcvD0cFRpb0rJ1F+PDoGiBa+Xa7hJ2ghowZL4xT7SZyKLH
	 9Gn0tqOHg6asrxyqsyszwwj0m0e9LYLmAaod+n2rB6Jc+GHeC9/jWhbD3jikdfAY0w0Lo
	 eVNOwVg5MeFHpIHCxSOnnyjUjv6bNGorZNQVJwx8Lsts2n9UD48zH4vp98sNKS7AyJ9O3
	 eNOWA19pOmYFezaDMQdPYKX3+59Vsd8OqeghYSG4JmDVTcrzh6cjUpYbj8X8/djpklQTt
	 isvjgXOZQMnOSZzaHnWiBuEdz+hKPcIyJ3vJI0/zwD0sQmEEKg7eM3xV6tX/g+/ZTOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D064C1F000D9;
	Fri, 18 Dec 2026 09:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587242;
	bh=Pc0XbZqx+Zni3oICXG3mtBdxgHTfHUZAZc7PW+BUZ3g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=I3TLUBpphzEmgagEcrW2XDYfEwfUn5n5VIrmxBSRuduI6gQ5eL+dRTkn75KWdA6Rt
	 wpzc021wTTUWNmygcvJX3MClQgx3q7QDED56iG9+89Y3dOavbrTo/hIoaNfHKiNzQe
	 LYe1dT6Zjkc0Q+c0zrOhsEgP2Xd1yqY9FzoFh1ms+FJ4KVs4ZYIHcgMZtgYWZlavKO
	 mgcpIwxSoDcrvoocgXetPzUuYkoLSla3bRSAujxlP8v5uJetIE6tUg8nghQBlY2ejk
	 NDxkrKOvofuCl9IewsbSnzsL3UftjD4O5wXQ6OTmBF/ZIWQOYHbwwmGF8tpS5NAAeH
	 Ho/2wCkKZPZtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D8EE551F5;
	Fri, 18 Dec 2026 09:47:21 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 18 Dec 2026 18:47:21 +0900
Subject: [PATCH v4] mm: fix /proc/kpagecgroup oops during large folio
 allocation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-kpagecgroup-alloc-v4-1-6d892977f826@samsung.com>
X-B4-Tracking: v=1; b=H4sIACgBJWsC/4XN0Q6CIBSA4VdxXEcDTMGueo/WBRwRWSoOktWc7
 x56VavVdm7+s53vzChob3VAx2xGXkcbrBtSHHYZglYORmNbp0aMsJIyIvB1lEaD8W4asew6B1g
 XtSpVAawRgNLd6HVj75t5vqRubbg5/9heRLpuf2mRYoqFpjxNKXgNpyD7MA1mD65HqxfZX4Mlg
 5SyUpI0nBD1aeSvRvXNyJNRCUJFLinlIN6NZVmeZGcM9zwBAAA=
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Matthew Wilcox <willy@infradead.org>, Zi Yan <ziy@nvidia.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Harry Yoo <harry@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 Sashiko <sashiko-bot@kernel.org>, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587240; l=9161;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=r2tnHlhH0xvRmLg0L6uOKv3yAemY589MmMf3ZbVQZZk=;
 b=y9ZNfPHOdIWiAK96hbTJW1tiyhJGk7KS7Tqa7JIyrnzUyJIucj4rIuMEHKUjteMwQ3a6/11DQ
 SPpWkaVe87oChzWfgw63pp4LbnLBkE0PTdrX1BASyhfHJ5KyKm8b8iG
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 969FFA0003
X-Rspamd-Server: rspam03
X-Stat-Signature: giumhbdio35bukszy3sy16jf858f1puu
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797587243-851903
X-HE-Meta: U2FsdGVkX18NjeMn4gOSO1ZGbQK2Tt9jeFmylzxCnqa7UPzHmRck5BSY1RaVriukX9vnRnWvbOPPiZtQRbSDAUzguiOkUCRz/gjoiMIL/sKKETKUmzveUwNMk5+BRaG7qxiTlx4k4zK5o+qqGqQSCdPRwOaqtvv977KD3F/Ubic+VAI6NEiE7MwxBxRo5ioyJhPSxCuJTLAu9KkADcKtO7dlKij91TlzlRWRH4XrXiSV8X2Tc7+4iomVOFy8m0b+AGNKgwSeT1i54StwOY6RZ+4Jqc26FvltwWvjoMMgE1sJBRmpI4T0lA7GXuSlaMYVJ38dsWkNYkqx8A8LRfWzmL3eX3MtkcjcTV903WXsUFyXI6HB9Db/JP3VqVJ88orpn6jyk7/VRFJm/a4KFqHxBgZBlm47yJX80axvrGsnOd4V4q5OznFI5dRvXPnsfLQOPBEay37qnziwvOJCYZRQ20r+xX9/YI89v8RMZprEtzKUkx/IPjfkbfmNlK8mU8Do75/NVaEUY0Pr+tnpmFkgVJmdkZL6FzihimeoyFYURXj0SJv6/1SqevaKPGQQxERY5xdoZFd2Y0pNAfxLd/NMUkwUydYxuJ7dz9O7R/i5C9QnYmGMcZlZb7v9YDqr70nAA0y894P7c1dqS6ldH+nwhMbSnyT/2q+OBg4jc0xTEEP2Rm8zIMj4pJ8wrVVq4MnGeHIyteVGviK9oEu4ZKMOWzq6zErcajZ2G5w8iwQ8s4GTWBk2uRSNkFyKukp6Oo6OUkcG3HACPDipDrIkn6a6unpAa/CFbEsHNk7FibnK3kUgw1diAzBTtMw3SMxUJOf5MorkBGfGo+fCnO7KjnALAH6jqYJDGqp7K5gedptuy5XlSHie0dVDmI0FWqsAppkB0bXn0lJfGJUIfCvXWolZINsShTgCUUEbhUJ/IcU13Yh/Ib3CD4OUR1LoFaRxCT9H9Cttont9SY4+/lmrYiD
 SVNVbtIo
 NYIKX/6cacpWnypwF8w62trnB9DHdPMns5EA7+lon59Z1PSXjXNRCkRQbWybZVBiIWJGHi9skN/h5Xo7Nph70GtDwO6rwxvbcHaqTTc3CEsJkgwS/4kidpijBLHxNe2SAzbILeZufzrgfgckOfKrDjvC//+Jzdf5Rm+DKFATrlJ79di9ocwwH8rQ5y6I4lwDwIjkcC1d+/qE0ZFvkS3wXjMxvP/JrAkmAPxcPMK6Mvzgwr2MS+JlCEwzY/2Wl2xZ3B3vWi4pBohMPCDAk6ZMZJekIssAUaSTCw66fwmMb6bELtepmLxjsmgRXEmIrLlZfInCkTYCtvWbubiQpreM6Tm8JR/8mo5rj6woE7uESFo90wJET8kERURnag/e7rJJqhqtOk/Y3M+yYOhTVXv9PXp/jcYwuRmEy7Al14n/Q3ZbcvxVCXbQNM2nJ8SdbJwxSGpti4MBM6kpbCX+OuolSdoQu/j87nIlxuCYjlQqlaVcMsg548MK9BdUzqZxknchKGgHY/45I0lEXx/vh5K0RQfaWRsFHQ8yASsPzmuP+XvCaaCv7uqRZfNoIhctXh0heAsMSNJ/YpWrD5ld0IOctQZHI2Ow8jIJUsVk1rS2gDAw1grdF0agJbu7zblIE2DkQnleL2hyoHb8cYsg1CRk4MqO0VslOj9gkCS/XZP33sUC6y3e4o6wSX0ZSGEAYYG0Xh9l3uzGM80M547fDIa2DA5HrlTNWFDPZOcuMxan7ghhSpUlKUy1q7uKCegFxzniTLtP8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daejun Park <daejun7.park@samsung.com>

Reading /proc/kpagecgroup can oops when a large folio is allocated at
the same time. Reading the page_owner debugfs file can oops in the
same way. Both need root.

page_cgroup_ino() can see a free page as a folio and then load its
memcg_data after prep_compound_page() made it a first tail page. There
memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
objcg pointer.

A PageTail() recheck after the load misses a page that becomes a tail
and stops being one in between. Instead, decode the loaded value in both
readers with memcg_data_lockless_objcg(). It returns NULL for every
value _nr_pages can take. On 64-bit big endian it also returns NULL for
an objcg at a power of two from 2 << 32 to MAX_FOLIO_NR_PAGES << 32.
For example, s390 maps memory at address 0 by default, so with more
than 8 GiB an objcg can sit there. Non-kmem folios charged to that
objcg then read as uncharged, and the hwpoison memcg filter skips them.

Fixes: 4996fc547f5b ("mm: let _folio_nr_pages overlay memcg_data in first tail page")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org/
Suggested-by: Zi Yan <ziy@nvidia.com>
Suggested-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Tested on x86_64 with KASAN (mm-new): six threads read
/proc/kpagecgroup at head + 1 of THPs that are faulted in and
unmapped. Base oopsed in 4 of 4 runs of 300 s, this patch in none
of 4. With a test-only udelay(200) before the load, base oopsed
after 0.23 s and this patch ran 300 s, rejecting _nr_pages at least
120,480 times (0x200 in all 600 logged). Compile-tested on s390 and
i386, not run on big endian. The allocation race was run only
through /proc/kpagecgroup.

The decode is from Zi's reply. He wrote it with an LLM and tested
it on arm64. A folio reference would miss charged large kmalloc
pages: they are frozen, so folio_try_get() fails on them (David and
Lance on v3).

"mm/huge_memory: set memcg_data before a split page leaves the
folio" and "mm/page_owner: also check PageTail before reading
memcg_data" are still needed so that a split reports the memcg.
This patch updates a comment the first one added.

Before v7.1, memcg_data of an LRU folio holds a mem_cgroup pointer,
so a backport to 6.15 through 7.0 needs a different decode. 7.1
through 7.3 also need commit 877c1d0059ca ("mm: memcontrol: make
obj_cgroup_memcg() handle NULL objcg").

Changes in v4:
- Start the _nr_pages range in memcg_data_lockless_objcg() at 2, as
  Lance suggested. This changes the result only on 64-bit big
  endian, where an objcg at a power of two below 2 << 32 no longer
  reads as uncharged. Update the comments and the commit message to
  match.
- Keep Zi's Reviewed-by from v3. The lower bound is the only
  functional change since then.
- Rebase onto mm-new and test again.

Changes in v3:
- Decode memcg_data in the two readers instead of setting bit 0 of
  _nr_pages, as Zi suggested.

Changes in v2:
- Subject and opening paragraph as Andrew suggested; drop Cc: stable.
---
 include/linux/memcontrol.h | 45 +++++++++++++++++++++++++++++++++++++++++++++
 include/linux/mm_types.h   | 10 ++++++++++
 mm/huge_memory.c           |  3 ++-
 mm/memcontrol.c            |  4 +++-
 mm/page_owner.c            |  2 +-
 5 files changed, 61 insertions(+), 3 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index e5850697755..bc7d41c841c 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -15,6 +15,7 @@
 #include <linux/hardirq.h>
 #include <linux/jump_label.h>
 #include <linux/kernel.h>
+#include <linux/log2.h>
 #include <linux/page_counter.h>
 #include <linux/vmpressure.h>
 #include <linux/eventfd.h>
@@ -24,6 +25,7 @@
 #include <linux/page-flags.h>
 #include <linux/shrinker.h>
 #include <linux/irq_work_types.h>
+#include <asm/byteorder.h>
 
 struct mem_cgroup;
 struct obj_cgroup;
@@ -504,6 +506,49 @@ static inline struct mem_cgroup *folio_memcg_check(const struct folio *folio)
 	return obj_cgroup_memcg(objcg);
 }
 
+/* Where folio->_nr_pages sits in the memcg_data word that it overlays */
+#if defined(CONFIG_64BIT) && defined(__BIG_ENDIAN)
+#define MEMCG_DATA_NR_PAGES_SHIFT	32
+#else
+#define MEMCG_DATA_NR_PAGES_SHIFT	0
+#endif
+
+/**
+ * memcg_data_lockless_objcg - decode memcg_data read without a reference
+ * @memcg_data: page->memcg_data, read with READ_ONCE()
+ *
+ * A PFN walker that holds no reference can take the first tail page of a
+ * large folio for a folio. There memcg_data overlays folio->_nr_pages,
+ * which is 0 or a power of two from 2 to MAX_FOLIO_NR_PAGES, and the rest
+ * of the word is zero. A recheck after the load does not help: the page
+ * can become a tail page and stop being one again in between.
+ *
+ * So decide from the value: return NULL for such a page count. A real
+ * memcg_data is 0, has MEMCG_DATA_OBJEXTS set, or holds an objcg address,
+ * which lies above that range on 32-bit and 64-bit little endian. On
+ * 64-bit big endian the count sits in the upper half, and an objcg at a
+ * power of two from 2 << 32 to MAX_FOLIO_NR_PAGES << 32 reads as
+ * uncharged.
+ *
+ * The caller must load @memcg_data and use the result inside one RCU
+ * read-side critical section.
+ *
+ * Return: the objcg that @memcg_data points to, or NULL.
+ */
+static inline struct obj_cgroup *
+memcg_data_lockless_objcg(unsigned long memcg_data)
+{
+	if (memcg_data & MEMCG_DATA_OBJEXTS)
+		return NULL;
+
+	if (is_power_of_2(memcg_data) &&
+	    memcg_data >= (2UL << MEMCG_DATA_NR_PAGES_SHIFT) &&
+	    memcg_data <= MAX_FOLIO_NR_PAGES << MEMCG_DATA_NR_PAGES_SHIFT)
+		return NULL;
+
+	return (struct obj_cgroup *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+}
+
 static inline struct mem_cgroup *get_mem_cgroup_from_objcg(const struct obj_cgroup *objcg)
 {
 	struct mem_cgroup *memcg;
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index cd742c4dc5f..b424a02002d 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -463,6 +463,13 @@ struct folio {
 			atomic_t _refcount_1;
 	/* public: */
 #ifdef NR_PAGES_IN_LARGE_FOLIO
+			/*
+			 * Overlays memcg_data, which PFN walkers that hold
+			 * no reference may read. memcg_data_lockless_objcg()
+			 * relies on this being 0 or a power of two from 2 to
+			 * MAX_FOLIO_NR_PAGES, and on the rest of that word
+			 * staying zero.
+			 */
 			unsigned int _nr_pages;
 #endif /* NR_PAGES_IN_LARGE_FOLIO */
 	/* private: the union with struct page is transitional */
@@ -525,6 +532,9 @@ FOLIO_MATCH(flags, _flags_1);
 FOLIO_MATCH(compound_info, _head_1);
 FOLIO_MATCH(_mapcount, _mapcount_1);
 FOLIO_MATCH(_refcount, _refcount_1);
+#ifdef CONFIG_MEMCG
+FOLIO_MATCH(memcg_data, _nr_pages);
+#endif
 #undef FOLIO_MATCH
 #define FOLIO_MATCH(pg, fl)						\
 	static_assert(offsetof(struct folio, fl) ==			\
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5c5201d5901..3c6ba47b804 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3861,7 +3861,8 @@ static void __split_folio_to_order(struct folio *folio, int old_order,
 		 * clear_compound_head() makes new_folio visible as a folio to
 		 * lockless, reference-free PFN walkers. In the first tail page,
 		 * memcg_data overlays folio->_nr_pages. Set it before clearing
-		 * compound_head so readers cannot mistake _nr_pages for an objcg.
+		 * compound_head so readers see the folio's memcg rather
+		 * than no memcg.
 		 */
 		new_folio->memcg_data = folio->memcg_data;
 #endif
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index f077e59a339..47f1374716a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -368,6 +368,7 @@ struct cgroup_subsys_state *get_mem_cgroup_css_from_folio(const struct folio *fo
 ino_t page_cgroup_ino(const struct page *page)
 {
 	const struct folio *folio;
+	struct obj_cgroup *objcg;
 	struct mem_cgroup *memcg;
 	unsigned long ino = 0;
 
@@ -379,7 +380,8 @@ ino_t page_cgroup_ino(const struct page *page)
 	 * page_folio(). Pairs with smp_wmb() in __split_folio_to_order().
 	 */
 	smp_rmb();
-	memcg = folio_memcg_check(folio);
+	objcg = memcg_data_lockless_objcg(READ_ONCE(folio->memcg_data));
+	memcg = obj_cgroup_memcg(objcg);
 
 	while (memcg && !css_is_online(&memcg->css))
 		memcg = parent_mem_cgroup(memcg);
diff --git a/mm/page_owner.c b/mm/page_owner.c
index 4c040a06f31..f602691be37 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -581,7 +581,7 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 		goto out_unlock;
 	}
 
-	objcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
+	objcg = memcg_data_lockless_objcg(memcg_data);
 	memcg = obj_cgroup_memcg(objcg);
 	if (!memcg)
 		goto out_unlock;

---
base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
change-id: 20261208-kpagecgroup-alloc-e5db6b5c2f8c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>



