Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94B3E606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ctpUZunN
Received: by kanga.kvack.org (Postfix)
	id AE9DC6B05B9; Thu,  3 Dec 2026 04:27:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC1566B05BA; Thu,  3 Dec 2026 04:27:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B0606B05BB; Thu,  3 Dec 2026 04:27:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7C8AA6B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:27:59 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0CC91C0646
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:27:59 +0000 (UTC)
X-FDA: 85502145078.02.EDE4AC5
Received: from mta1.migadu.com (out-29.mta1.migadu.com [95.215.58.29])
	by imf28.hostedemail.com (Postfix) with ESMTP id 2040BC0002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:27:56 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ctpUZunN;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.29 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796290077;
	b=2koQfmOI5GVHhFMY5UNAPnbJDAoCCcrKKXRlcGyNvTpkbdXLd5RXciukL/yVP7GCIn90x7
	XdFbUGsGhS/ImqzXSzoYoz2t1dvt5PO4JuGuvoRvYYmJH2CDSZNs5LHZzJrc4fZX7tkmvr
	EovDQXNwVeUpUZsQGPYABdnER9F9v1o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796290077;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IaWQ6UvMKlGtHYLxw4WhLwPdOZ2DpLOIKDNfJdPvSyg=;
	b=GQUHTLl5UiKsTA2SqdF2eQwAgXqtw1zecRxk/qHDHJYsqnuwE2feNXlttxnznW4jogbLUo
	WlxfK4N99kkzDgcs9HSS26KVegajso0BOihJ/pI7rudomiZ1+UY9nv7imBN0oXH9S2yTFe
	h53pupXP4/5y/GTou+rhfPluAMuvlY4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ctpUZunN;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf28.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.29 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=hY+cpLNRROP83Gdlmw7cjlHDRXZFo9fka0OdZNa5PNQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290075; v=1; x=1796894875;
 b=ctpUZunNPmexpSI1VyDMUaSm8/5s2dQI01TCDfsa6pjXua2QZFwfuTlI47KcFixKkjPBMsnc
 8cwCBl/GezBaFiZTgIj5cq0BxYFUkFGhs5MsJKPSYRU0KcJRtf9qmAl6vF8doMM2EcrRXrIDOfH
 ixulQEE2y99UfRW8svB4Inwo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 146f5cc8c8c1853c;
	Thu, 03 Dec 2026 09:27:55 +0000
X-Mizu-Trace-ID: 146f5cc8c8c1853c
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	Hao Ge <hao.ge@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v6 02/10] mm/kmsan: undo the shadow mapping when the origin mapping fails
Date: Thu,  3 Dec 2026 17:27:20 +0800
Message-Id: <20261203092728.157806-3-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 115trpszf3sp13r5qmjf7m5y31g5g7j7
X-Rspamd-Queue-Id: 2040BC0002
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796290076-133086
X-HE-Meta: U2FsdGVkX1/VF6sWYLKiR7zea7BsRZVYp1vDxOLOH+Qwk3JnzlZ9Ty5jicMxo27dJMQE70u5Mm+FIrfvpdfBcYU6nvj3/VwYMHtYX6GubyQjmL0Qq2z4V5JuZsHQb9akqzyekWoYE8Y/mTiahLbg7FCc07sCXkE/FOXBYYOZBph35IprAdAX4svQIsAiktr2XFkL/k/1HnvnnIxjkfSvL1afps8hmtt81c10D1v+HNLzfUIVwcUalH3nUzq5J3K6OJrVwl1cMTCu+CL7ArGM05l0a6SXNXRD+WqjJ4+0hndHlK3QlaxNB0wSjwOjwutAnL3XexNAVwg4hRPAQS2VDYgGDP6wFJMGAAwAlssHw/ps3/ez12HZO/idxfpYKiQVLl5c1jcgUoAHXHhHDl1jFn9NQAKJI8dwVhujK9OvDSTmCcFg5mZ+xzBzmIGQBqRUXAtK0Hl7sBhYncaKDn6m63Tn1qGWH1r8euwKRdwc06M9kZ26UQQwEZThTMfxdjXKAK9lyj5FmYp0ZifjDGlOsApHlrqfg/K61MytlGL2TCrW33+oCgYJt7gz/L9dWq/H+U8U0HIf8g4PqLjTXYzD0CcWiNCx+3ogWM/XMJT1Sire6Sw+lSsiroA4mr1sxiqiKP2av45d1ecDtewr7qnvJ9yZt2kbJhRGVfh24WgitsLDLup+npcl3Jjl87RlfnI8Im2Wyebp1fB5z1BbXvQB6XaM2ZyDWIkynM1VJsBJ53lBjAcggkG6vGaNY7jAFH4Q+NjO3yV/aP97DqtWd+gBoCBTBwYBtvGW/jNROUI787k0WtC+nK2Dtin0mX9E4RE5xR9TTaUnkgRLflc4mItnFYFE4a8pzMVczTa4NV0hTanrPMMmL8kmAjUx+uzayavi7MijwXB7q9KAPajSU7gbNFxpXavz7SGAJdJNyJNjxWs6bfdFJyh1DC1jSJa7F6k7fm6ArdOIRFftrZAMMIX
 nxRzj9v3
 knGq5Wujj4jL7sc/RltDfLBY+upz3RwUEsWLlLjfHgDhga2Pox/1mQ9sYienFNbByM6TF21U3R74OKmKaChiVC4NtYZ974zOkGScSM0Iu2JByyOTt0WYXKfrCyre5bk1xyh3z1vX1LjvdIrXoEZOqxfbqyK/H1ELBIBJ30tVDSNVsBsFEtsjEdjAHaw1xlCWE3daSqlJvM3AeNVLoSsxXo/81m8p0K2Rkuazx/IfmXu57+BXiJhXmIkZPYS0XGzPbKHUpaMV+QcKAy26rZvw0yNwmEChCiVWOFZJ8PRCF8fNNAj7BNy7Nnlo0Q7TMJDn3iU/4rqcEAK+he/Ac8lEUNZwAIVyQ/6rwomzAwkDckqkiV/mv1N8IrEqNgj3Ps/dD8fKWusdZ0sPN5GVTiXXootzGBYpCtaVclqanWcYD0cFgrbzGa4gS/N2UYVW3L3/TBsYAaIUO7XzfmyfdcPwpcGJZljvpnrddrxe116HMGHO5XTnHCAfswUpRrVp6aBiklRb2LYvW2ZbyaYSPHRdh70r3bUbJUWVI2yB0EOKtFM4MXQ+l2gZBXXtORg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmsan_vmap_pages_range_noflush() first maps the shadow pages and then
the origin pages. If the second mapping fails, the first one is left
mapped, and the callers do not roll it back. The next vmap of the
same metadata range hits the stale PTEs again and fails with a
WARN_ON() and -EBUSY in vmap_pages_pte_range().

Undo the shadow mapping on that error path and flush the cache and the
TLB for the shadow range.  The mapping may still be cached even though
nothing accessed it, and Documentation/core-api/cachetlb.rst requires
the cache flush to happen before the page table change and the TLB
flush after it.

Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vmap_pages_range_noflush()")
Cc: stable@vger.kernel.org
Suggested-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/kmsan/shadow.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/kmsan/shadow.c b/mm/kmsan/shadow.c
index fa2a403d87c2..1af03f83d2ea 100644
--- a/mm/kmsan/shadow.c
+++ b/mm/kmsan/shadow.c
@@ -343,6 +343,13 @@ int kmsan_vmap_pages_range_noflush(unsigned long start, unsigned long end,
 					    o_pages, page_shift);
 	kmsan_leave_runtime();
 	if (mapped) {
+		/* Undo the shadow mapping set up above. */
+		flush_cache_vunmap(shadow_start, shadow_end);
+		kmsan_enter_runtime();
+		__vunmap_range_noflush(shadow_start, shadow_end,
+				       gfpflags_allow_blocking(gfp_mask));
+		kmsan_leave_runtime();
+		flush_tlb_kernel_range(shadow_start, shadow_end);
 		err = mapped;
 		goto ret;
 	}
-- 
2.25.1


