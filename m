Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D79F606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHtDdnIe
Received: by kanga.kvack.org (Postfix)
	id 8795D6B05B2; Thu,  3 Dec 2026 04:28:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 829506B05B3; Thu,  3 Dec 2026 04:28:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73F316B05BD; Thu,  3 Dec 2026 04:28:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4AF406B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:28:17 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E30E41A05E8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:16 +0000 (UTC)
X-FDA: 85502145792.11.519ED97
Received: from mta1.migadu.com (out-43.mta1.migadu.com [95.215.58.43])
	by imf07.hostedemail.com (Postfix) with ESMTP id D41304000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:14 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cHtDdnIe;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.43 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796290095;
	b=WYooJxLfN4zP9BMskM1FZXaPeruVetS1TOGwKQEvyBxqLQdZnvW1N6Nx3Y9vN9qpnAQZk4
	a4l1F/gUOR/rVOpH4n89EJnjFXMG46arq88/22VBNV2NF284Fas0+Ad8YAiCYSbMfjnMI5
	tstMltM4R+YwBXHMCGUYqFAjdMZKu3o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796290095;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c6z9y/Uu495dUH4Seu/yH7OVZUElTKrEJittW0MbP94=;
	b=v2XP4yF+uqwtE0taVMRs2Mtp7pQ6810ktcn9Hm9UKOsT0LgG+1INT8LXMDnPt1N5gmUX+4
	BlQR4gFGq1uHOUcB4le9rR2ZPjPBfR3W0ZE4YD6WUbafNUwi1DBHrt+9gbQQTsbeFqWIbq
	PAqa2Pc1WuCBmUGT37cX/GkLGKTrsHI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=cHtDdnIe;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf07.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.43 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=zCB383SIU49NkQWBJhHsyh4y4zp9ly+oRh9MGFOI39E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290093; v=1; x=1796894893;
 b=cHtDdnIeKxl/x/+dhbdoU/xNr2SyfXvYFN1zXKgb0ybo/l1lCX5Aifg91up2NK+flvSmEAw1
 TOwSVw3kcn51bqBnw/O/8UnfLQKe8FOB7DHCEKZwaaOuVwg+D7+EZmuPno7axMNThVZHEQPAubi
 BABU1Bp3lwCIKPJIqQ8ucilw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 6551159961790406;
	Thu, 03 Dec 2026 09:28:13 +0000
X-Mizu-Trace-ID: 6551159961790406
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
Subject: [PATCH v6 04/10] mm/kmsan: fix the metadata cache flush ordering
Date: Thu,  3 Dec 2026 17:27:22 +0800
Message-Id: <20261203092728.157806-5-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: D41304000C
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: oaxmg1hfjqf9e9uxpdaf34whhpsmgnca
X-Rspam-User:
X-HE-Tag: 1796290094-377047
X-HE-Meta: U2FsdGVkX19KVyEf0MvcOBu7DfmICtl5lGR1Jhp5MUFCIOx0/j4LUZoRMjLm+KlFC/22l6VqZBDnZiJRXRIsS9khkCL9KMEkew6cBc8n6OyVcSh99RtroDvl4ow6OZ3fzp08+hzDoq4tA37inr75c+JqEoE3BNzp6HEJVaKQaLFTyJmnW8jA+1sm0mVu5dgRNeScvlh/Gh8xqMSWKfA9kWjBZJJlH+m8Am4qMTNkZzxJFtG8bAkTlHAwbjoh6gou1hQzklP++EU8LtYjJQBHkm2IAiLx81+RWiDz3ol3sCeogeykWTzRLENlnZTPcNwIJE2/EZe0ueDE8fzOp2e3VFpPiuPYBPpH1+2rMIjh17J1PSEk/OeuC+AOy3ebpi2ygaFbzZksJFWexFMWW4mE1Bow3JqQ+cfisd7Epc062b3worNpnEWeoSDPBaRpKEztu+ivqPLD0R3rub4jZuuw/T4ud4BI0n2/NP5FxmTJqUqyOeKHePdbzOlp1Y2kDp2PLU2Ce0XNKnO+RoKqvc6MarwbTDISbpHhe3hkZpdlum77fLlQFhYaqwHlyY7ZpXEhDvvFVE/zaz2aEEFXbYzuaBxi3YPnMAQTckcUvlUGAu3iye6Irm0lY1mEdzwjllWAQfSEAMUgYMtKIXwbN9C6BNbtTlBQ8ca+6p7soVBUD37cxxChv/FruEsmEobDyeIcVxbm5dK5BkqdojlS+nIMtG289VSCxCCmAsrML1hJ59w+t9su87zTPoRCYf0GZkjadc7jemdzXIUPmx1/wo9MrVql6xN3gKcs9pIUtwYRz/Z1qNjpghPP7Q1bMqN8dagfG5UPynKPEoy7IcxDM9/+wgRXey9mVRu3GdsWKoBZuDa3WSXitJKwTa7mcTlmSwOCqzVYPoxGj01MjCCR+2fGpibnEAQuZ0FMotZ21n/+Edztvy+Z5xKHc8hFV7/s9U5xi9/FYE1ZaCRFFs8OuVB
 uLOZPfZX
 pDygcF39c0JykceG5L8rrPg8xiqMh9fzrPLLCdafpGi1hHiFTaEi+4FDKFYK7V2CaWvHIa9N1OTwK9UgUkkHE1yl8HV5Y9NRartThRUG6BszfS/NEhT4ywIkUq+xovIzw7mKZyjRjJhPVLtaG6odEZQMiPjitPnzXZryaB+B7WOQ2tF2kMLKWBG8C2nB9swXnDRDFcX09i8npg36md+uRTSi3RTDLsh1edVfC/m6GS1Bsde0DeIBwF6mgQC1HzTQ3YKPjtyLtm5zSHAuWrHOQinR+F1KHZLErh8h5JWdyBeVHPOnNtnFDW2wPhodnnRhNbDtWs7mXoqQWoe/n4MH8OR2VIT6w0IiksqjMVSUhgIG7MZKxTCDAXUdgWUvIc8gayHOQSFWOXdaFveqfHHAv4nXt9bW8thQ9kG5+4YQuE4m1o1Sql4mVj8GBBTQZsFfaqa06p5M8EmhKoXSFZ+WPDZDtDHAnFS5jHGcYBe62RxS+fW4ObhJJYKoC5GKo8KRtcth8VtUmlrUqVIwf7UEWMNNcG3S4nYPkrrbx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmsan_vunmap_range_noflush(), kmsan_iounmap_page_range() and the
error cleanup of kmsan_ioremap_page_range() all call
flush_cache_vmap() after the page tables were cleared.
Documentation/core-api/cachetlb.rst is explicit about the order.

    6) void flush_cache_vmap(unsigned long start, unsigned long end)
       void flush_cache_vunmap(unsigned long start, unsigned long end)

       The first of these two routines is invoked after vmap_range()
       has installed the page table entries.  The second is invoked
       before vunmap_range() deletes the page table entries.

Switch the teardown paths to flush_cache_vunmap() before clearing
the PTEs, and before the metadata pages are freed: a dirty cache line of
a freed page may be written back after the page has been handed out to
somebody else. The iounmap side does the flush inside
kmsan_iounmap_pages(). The successful install path of
kmsan_ioremap_page_range() keeps its flush_cache_vmap(), as it runs
after the install.

Fixes: b073d7f8aee4 ("mm: kmsan: maintain KMSAN metadata for page operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/kmsan/hooks.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
index 69008b085658..f2d6a598ad3c 100644
--- a/mm/kmsan/hooks.c
+++ b/mm/kmsan/hooks.c
@@ -139,12 +139,12 @@ static unsigned long vmalloc_origin(unsigned long addr)
 void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
 				bool can_resched)
 {
+	flush_cache_vunmap(vmalloc_shadow(start), vmalloc_shadow(end));
+	flush_cache_vunmap(vmalloc_origin(start), vmalloc_origin(end));
 	__vunmap_range_noflush(vmalloc_shadow(start), vmalloc_shadow(end),
 			       can_resched);
 	__vunmap_range_noflush(vmalloc_origin(start), vmalloc_origin(end),
 			       can_resched);
-	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
-	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 }
 
 #define KMSAN_IOREMAP_META_ORDER 1
@@ -162,6 +162,10 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
 	nr = (end - start) / PAGE_SIZE;
 	v_shadow = shadow_start;
 	v_origin = origin_start;
+
+	flush_cache_vunmap(shadow_start, shadow_end);
+	flush_cache_vunmap(origin_start, origin_end);
+
 	for (int i = 0; i < nr;
 	     i++, v_shadow += PAGE_SIZE, v_origin += PAGE_SIZE) {
 		shadow = kmsan_vmalloc_to_page_or_null((void *)v_shadow);
@@ -171,6 +175,7 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
 		if (origin)
 			__free_pages(origin, KMSAN_IOREMAP_META_ORDER);
 	}
+
 	/* ioremap metadata mappings are always GFP_KERNEL, so resched is safe. */
 	__vunmap_range_noflush(shadow_start, shadow_end, true);
 	__vunmap_range_noflush(origin_start, origin_end, true);
@@ -235,9 +240,10 @@ int kmsan_ioremap_page_range(unsigned long start, unsigned long end,
 
 		if (mapped_end > start)
 			kmsan_iounmap_pages(start, mapped_end);
+	} else {
+		flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
+		flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 	}
-	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
-	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 	kmsan_leave_runtime();
 	return err;
 }
@@ -249,8 +255,6 @@ void kmsan_iounmap_page_range(unsigned long start, unsigned long end)
 
 	kmsan_enter_runtime();
 	kmsan_iounmap_pages(start, end);
-	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
-	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
 	kmsan_leave_runtime();
 }
 
-- 
2.25.1


