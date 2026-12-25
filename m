Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A10B5606A321
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 15:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVh5JyiA
Received: by kanga.kvack.org (Postfix)
	id 89A2D6B00EF; Fri, 25 Dec 2026 10:37:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84B1F6B05B0; Fri, 25 Dec 2026 10:37:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7685D6B05B2; Fri, 25 Dec 2026 10:37:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 465AD6B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 10:37:28 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E2A3614014B
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 15:37:25 +0000 (UTC)
X-FDA: 85582909650.18.A63F584
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by imf26.hostedemail.com (Postfix) with ESMTP id 3D09A140002
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 15:37:24 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nVh5JyiA;
	spf=pass (imf26.hostedemail.com: domain of 3so0uawkKCOcNJPUNbQJfPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--eagleshaw.bounces.google.com designates 209.85.222.199 as permitted sender) smtp.mailfrom=3so0uawkKCOcNJPUNbQJfPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--eagleshaw.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798213044;
	b=Hp7YFQv5oTBZLIoH6LAHOft+rRTMRLqQXfvA8mYozExMApwKzfyWIY6yM/nWLHjAeQx/oe
	UzmXMwhhZwyjVA4sdI4qszzBoCRhBo5pCQ2Ivl/M1nAZSdiNwyIKEB+bFGYuaLVkYjlqQa
	GLJ1YfUvLlaqiYHDWumDyaHG+h6RcdE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798213044;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
	b=YQk/X/hUozXZr7QH5sEChcY0jVgi3iUrISLbnyUwZ6XaJiGF2MOqa5F5RYwvQiRuZ4Mgot
	6VS+uJL3R9ucGjtaMFdh+TlWjXIUEIRrFb5scNl3KagZvs71mGpX5r3NNdhc9SXQkUDxaV
	kSZPMSVu1PoUhIQSGeSTwYpCeGwGjLA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=nVh5JyiA;
	spf=pass (imf26.hostedemail.com: domain of 3so0uawkKCOcNJPUNbQJfPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--eagleshaw.bounces.google.com designates 209.85.222.199 as permitted sender) smtp.mailfrom=3so0uawkKCOcNJPUNbQJfPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--eagleshaw.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95452706a02so338475685a.2
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 07:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798213043; x=1798817843; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
        b=nVh5JyiAPQpVIl4Qts3bl/2Llw2dPDLOohS/i6/kTmIPLghRHJ/oznHXj/INq/5Wye
         Jx0LtpZ4w/MSMhrGbZvUvrNqK4E97KoZvwhHlDV6IRLIxVlDD1mF2tc8oqmFKmGK3rWs
         mId44ZCy7mzxjHDDPErnJlMsPgY/PQJeJyqv3mXL4ek3i2XrDKt8JNWti7Mub2IdX0iH
         pFE6qW3r6cHTkarV9FVIDOeF6/rB8BW+ghAW1YYKKuNi+JRU9BEc4wbHFs9GR9Jk3myf
         gLoD65e1pfcd3U8Vm5qg7ozcm+rfRZKSWmqMddYd3C/Tt77IMkcSGyGOuyuYWGgi9UVb
         7j+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798213043; x=1798817843;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
        b=xu+Lb8Er1e4+Yah909cImDfsISjaUMU1su6NWxbZstfpONgcTRFYab+jlCCowDn6C9
         q/XaanuX4fEhncXFbb4WD7Kw0GV43VfXTbMci7YVEA053/3gSKBuUq71/UtDnvU9Grox
         raqdDezZVu2izzwDUG3HL4KsJA5w2xotSzlcDh14Ox0Ssg/NTTOAN1AsdLTf0a55rgAg
         pZExG/d3qlm34dr16jYPa8c64xT60cLxr7FcWBfn2rWoVnISahG6kwAxTmSLbArNu3GX
         BI+LSqYEMMDK+JIvH3SQ8jBM5SLd1ppIXcpDgKkjDXF0gfr3jH/49+senyH4NExEQVc1
         anHQ==
X-Forwarded-Encrypted: i=1; AL+hErHeq1r96EZ/Xn2RJcVREM3qvMDY4pUWQ8s+S8KjPFPWbkEoOguuYqW+nPujHboc3dr04R+tcGrrwg==@kvack.org
X-Gm-Message-State: AB4q+uHjKM1mW8Vea6Zi2jWGBcei+JciNR8QjH6dmxD9iNeiUTOAAaQY
	krOmw3k4fwqS0ynbRSckW6RuoZAIeTJ7CV6zW/K693JD054wpiieHAvyBPtVFZAXSg7Tfo9iK2U
	xlAs5V53tysmQWcj6gw==
X-Received: from qkkd28.prod.google.com ([2002:a05:620a:159c:b0:94c:9602:f48b])
 (user=eagleshaw job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr2072197685a.4.1798213042965;
 Fri, 25 Dec 2026 07:37:22 -0800 (PST)
Date: Fri, 25 Dec 2026 15:37:21 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261225153721.3142512-1-eagleshaw@google.com>
Subject: [PATCH v3] dma-buf: heaps: system: zero pages after set_memory_decrypted()
From: Ying Xiao <eagleshaw@google.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-mm@kvack.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-kernel@vger.kernel.org, "T . J . Mercier" <tjmercier@google.com>, 
	John Stultz <jstultz@google.com>, Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
	Brian Starkey <Brian.Starkey@arm.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Jiri Pirko <jiri@nvidia.com>, Jason Gunthorpe <jgg@nvidia.com>, Jacob Moroni <jmoroni@google.com>, 
	Xuehao Hu <xuehaohu@google.com>, Ying Xiao <eagleshaw@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Queue-Id: 3D09A140002
X-Rspamd-Server: rspam03
X-Stat-Signature: efbr8dh9ejzq7cerm85cfk63sp37heq8
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798213044-489936
X-HE-Meta: U2FsdGVkX191R+fyAGZSEUGROm4T9toH671847eZWFM0QLrrrPGuG3sAmBep5oVYVDHEbPoKyygyJw9tpUCd/klG252QTSYghVdRs/0QmxWeJApz4W8Vw19fLqKdjfjsOB8j4S/eqDc358ieFbb45Vx3pRKR1QQ5TLZAtIeuZWoj7uWr3rrTmGdaa3vVmMdZ/3boLzfA7GApFx3gEepTBKkixpSUwROrGVFzg4d9vMqsVVfgQRUGJnWeIFwycKjeTHFuwhQ1BiLCiB8YBSPoi+NPe0KBoTAxAuUPwuVqGxwcq7doZvOT1jcjCxLd1SVRRxYrPbffOnDDKRborALL7mNIARKQ+NIfODXDIMIkg15Vj+5jb7hjeB3+tFyeHzCqjtlxTA/MCN90hdxUP3+IzVWGQPPKN0hDMCXEMMJ4AyCmldYMGmIhoeAvgfD53Cy+KUG2FLo299uovebnNXW1Nwzf2cvq7XrSv2I84V4gy0XB9A+JaLbOPT5ZfVq49X5fsrHpGbhzo7PR+lbXqEPoqAckLnwm0RIazBUIa6iOoeNOX2ZVIFsO9Mtsjjwir8OcCH7yefGs5vV8y+FMpQD6jrFJcYgsXY5rap5zolnNj/B92V9JPRqHkCne7BOoqflPO+fI2nevj0Yb6xqoa1v4eKFwpa61O3+O3YuNX9A32pzwWZt3DIv74d3be2/DMyGsgoGmPl5J7+CEXTENWyMRB1yaOCMuQ1feI+hyRCfC4O5HcMAtyvdFQ6MaUmbhk+kWh22Lmw1B+zN75zidjvOI6kHW/sz9dgoNq1MQLMU51aiRbzI4M0U52bNxBnkzGM0bASP62xxPAlPC8/dsR9wIzKENOF4k7zaUNO5iAIYuK9coHyZGEAzResoXqiEEmXbAaT3vhtZlZxsOQ5orGgpq9ccbcsdKksUOlaTop0HJeO228TOY/2u3C9Ltek4lUKQ8ATuGnDEvH5t4kdwVfaJ
 zQeb1q5X
 5XmZDQTam+tnUrPgHGam08mGwf9f6IheQcGrifhRx3xqLt5c8bOn5PVNEK/ns8NLTD9nR/RPY8DkppPohVfDk40EkWK1SW6rrRPUvFkFkyHVwQKL0aX4Y9K/3jkFp35XoqNT8Drk6CjZVsblUDmqdIuprjqD4GcJyIG1m/fVoxSbeEsSzcm+F3H5ewopyAP2CMzkjINIZhIUQFGtNmBjyV9iYbfMOksQx7uZsnXkNnuFkgO95TddVNljCYcYGOi06yWhf10S8TOtdJsndjjueMeA5tT6T25ttSo5TI9zAkp+JAVUVRTQJk5jysFkJH88kR1/H1h/B+jHJcn8OCvbdxWU5waI15q6FDTDz+j9MOS2HJpyQ3JZyWZCplk6hQu6VYecrQMgTbbuE+g/jjONFaqWjukj3VtVLlDFQGyA/5eOoMGOYYEHXDRGQy5O9cOaPypAbm7X7dXXHwCnEOROkdqlcAXWFMhVa7caVqeCkvR7yfGNmJhZD89Be5DluvsEdI0dc4gFzt4FRK0vMGszYpgm8XoDqLFMM4HsMTAw2yzZN5N6ubQqQ5uMKGTkWer/VIw+QpfQ3XSPugQyZt5Jp3ZxSz+KhoLh9MSwJ6YKE78Dm0JQ7Vy64jVEtnfatJh/wiqoBemvt8iinBvjC/c3TnqQNQZB0eDVa9Sjg0fF7CK5ybijCbQnDrMSjUXGGpCINTHyy7x0LA5bTTLiajGBXsYi7GwVBbyJXbgX4jRRji+2Sgs8va4SrtpEGByzc2Y5gH4e4W6LZsxIRwxLWSDy6NWnc/mfA2KyXAJSolgMlYvM8Qro3WZv6RXfLtHrR3tSbOueKOGcla8dhqd6K+738j1vP5c9xuu7AzdiMrZH7tEJwtfo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

system_heap_allocate() allocates pages via order_flags[] with __GFP_ZERO
while the direct map still has the memory encryption bit set. For the
system_cc_shared heap, set_memory_decrypted() subsequently clears the
encryption bit without re-zeroing, leaving ciphertext in DRAM on
confidential computing (CoCo) guests instead of plaintext zeros.

Keep __GFP_ZERO during alloc_pages() so private guest memory is zeroed
before becoming visible to the host on platforms whose
set_memory_decrypted() preserves page contents (e.g. arm64 pKVM and
s390), and zero the pages in system_heap_set_page_decrypted() after
set_memory_decrypted() succeeds. Call cond_resched() in the decryption
and zeroing loop to avoid soft lockups or RCU stalls on large
allocations.

Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
Signed-off-by: Ying Xiao <eagleshaw@google.com>
---
Changes in v3:
- Call cond_resched() in the system_heap_allocate() decryption/zeroing loop
  to avoid soft lockups or RCU stalls on large allocations under cooperative
  preemption (reported by Sashiko AI review on v2).
- Link to v2: https://lore.kernel.org/all/20261223163412.2131173-1-eagleshaw@google.com/

Changes in v2:
- Drop the `flags &= ~__GFP_ZERO` optimization in alloc_largest_available()
  that skipped encrypted-side zeroing for cc_shared pages; on platforms
  whose set_memory_decrypted() preserves page contents without pre-zeroing
  (arm64 pKVM and s390), skipping __GFP_ZERO exposes unzeroed private guest
  pages to the host between set_memory_decrypted() and memset().
- Drop v1 Reviewed-by/Acked-by tags due to the allocation change.
- Link to v1: https://lore.kernel.org/all/20261117155431.1654298-1-eagleshaw@google.com/

 drivers/dma-buf/heaps/system_heap.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..611d00ae5361 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -22,6 +22,7 @@
 #include <linux/module.h>
 #include <linux/pgtable.h>
 #include <linux/scatterlist.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 
@@ -72,11 +73,19 @@ static int system_heap_set_page_decrypted(struct page *page)
 	int ret;
 
 	ret = set_memory_decrypted(addr, nr_pages);
-	if (ret)
+	if (ret) {
 		pr_warn_ratelimited("dma-buf system heap: failed to decrypt page at %p\n",
 				    page_address(page));
+		return ret;
+	}
 
-	return ret;
+	/*
+	 * Clearing the encryption bit does not clear DRAM, leaving ciphertext
+	 * from when the page was encrypted. Zero it now that it is decrypted.
+	 */
+	memset((void *)addr, 0, (size_t)nr_pages << PAGE_SHIFT);
+
+	return 0;
 }
 
 static int system_heap_set_page_encrypted(struct page *page)
@@ -464,6 +473,7 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 			ret = system_heap_set_page_decrypted(sg_page(sg));
 			if (ret)
 				goto free_pages;
+			cond_resched();
 		}
 	}
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.98.0.rc2.307.g244b56dba8-goog


