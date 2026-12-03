Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDEF3606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=i6OcA8R8
Received: by kanga.kvack.org (Postfix)
	id 0679E6B05B6; Thu,  3 Dec 2026 03:55:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 018256B05B7; Thu,  3 Dec 2026 03:55:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E6FD36B05B8; Thu,  3 Dec 2026 03:55:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C2C606B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:55:26 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 514EDA81AF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:55:26 +0000 (UTC)
X-FDA: 85502063052.16.923CB21
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	by imf05.hostedemail.com (Postfix) with ESMTP id 59E21100007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:55:22 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=zte.com.cn header.s=z202610 header.b=i6OcA8R8;
	dmarc=pass (policy=none) header.from=zte.com.cn;
	spf=pass (imf05.hostedemail.com: domain of hu.shengming@zte.com.cn designates 160.30.148.34 as permitted sender) smtp.mailfrom=hu.shengming@zte.com.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796288124;
	b=ShbiseULaXDlrU0yBdtuioRwn15McwvEG1YvMGfZVDb1lMTcni4YJAKrrGQfW8ASAd/fPS
	NKRmam26H2QbG+vYk8nF0V486Sc5UPPDmj8zVjc2EUYuARELBT2f8falC9iFN9Ubz2FbXH
	L9+KepBlZiGZ0gA2mbx2wuPM0Befy1A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796288124;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=fLZtkUwm4mZTc9oGYS0jsu8lmqbkFIqNFWwWe5mapy8=;
	b=1J1Wi0wwaJRJpRZ4yh+R/VTheog13y4C5rxeMmW5ztTByzKv8BBR097bwQeKs+QrL27who
	Pzs1rLZ2fOzu1/T6++xcdPqXNqV8jCNLrfwl3gHStWRR0/63amFm4HhK8guBZb74hOlziB
	eMVK33qbEROT4MWwYEpDi0fscWUftdY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=zte.com.cn header.s=z202610 header.b=i6OcA8R8;
	dmarc=pass (policy=none) header.from=zte.com.cn;
	spf=pass (imf05.hostedemail.com: domain of hu.shengming@zte.com.cn designates 160.30.148.34 as permitted sender) smtp.mailfrom=hu.shengming@zte.com.cn
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jg7kF3rpRz4yjjH;
	Thu, 03 Dec 2026 16:55:17 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796288117;
	bh=j2amiOgtuTPhblljoiD7/ChF/ErJ4FX0LEHilky0/I4=;
	h=Date:From:To:Cc:Subject;
	b=i6OcA8R8JygTyBSFJfMKnNhvC/YKaS1tYSENUiGeW3dOhUrunkFrNoNrqCjbk9oJX
	 XEbNjKQpK11tJxeoNW8u8zhzlq5oXOuo0vNaEcX9fwvGc8WubFx2yZ5D98oDxTv4U3
	 T3Mv+OI3SnTb6C+FPieVTQlPOpn8sw1bwleaJB6JoFvDgwU6vn0rFCUg9zPXNlKUYU
	 jw6rJD1nTBi3Z5Kpf2UtU+T3R8JvDN5Xa6RcCzYx1SmKJtDZhZZQtdv8YIFFhELp+f
	 l3LCgwSwV/npTC3GTMldNFUn/pEhjLzGC57xZlPNIqS8tNEfp1Gc1A7HMhN8KCN8SW
	 v5KvtPMunPIOw==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6B38tB8x000334;
	Thu, 3 Dec 2026 16:55:11 +0800 (+08)
	(envelope-from hu.shengming@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 16:55:13 +0800 (CST)
X-Zmail-TransId: 2afa6b112e7138e-d5106
X-Mailer: Zmail v1.0
Message-ID: <20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn>
Date: Thu, 3 Dec 2026 16:55:13 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <hu.shengming@zte.com.cn>
To: <akpm@linux-foundation.org>, <urezki@gmail.com>
Cc: <linux-mm@kvack.org>, <baoquan.he@linux.dev>, <zhang.run@zte.com.cn>
Subject: =?UTF-8?B?W1BBVENIXSBtbS92bWFsbG9jOiBza2lwIGNsZWFyaW5nIHBhZ2UgYXJyYXkgaW4gdmZyZWUoKQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B38tB8x000334
X-TLS: YES
X-ENVELOPE-SENDER: hu.shengming@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 16:55:17 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B112E75.000/4jg7kF3rpRz4yjjH
X-Stat-Signature: tdfjhdfot9dzgxd689mscfhkn9eh783a
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 59E21100007
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796288122-903307
X-HE-Meta: U2FsdGVkX1/diEKg+CIzPYWo1feunIPUHU1hqY/l5a9ptqWgybQ2OLCGHuhMD9OZ8IwwqYnQXWk4AeMQo8qsjvmzadHkfUqAO9pzZ7wNclrwN+M/j19oQvdl9Xak5N8m1XUUCBdnp8/QkY4VtsHX+x9tA4p090qIXusH92WPqy6JtksWw4Hw8/V7yE3icDoPAM8aEvV4pI13oDLEltMhx/k47WlXD8mVWIFkfvmAnev7GzqEW1niz2dwF1YLBf7Z5zTqdlDUPPtBhlLMrbt+alhgLER6JC4GZQD65GIgG9hxUJWIwStwJA8Oy5KoNHq8XKwrhrX7VqJ3CyuOnoBiMHDtiby++sLoSKBOO3gmYPwxzfHXhEaoGKqq7SBBXji3BCR3vfNQg5NiNxOkvmkI1TCjP3fBBNrrPyTC0bdxOk7XBDTqpbd7+f1q+wqjpWsPzf46s4k48tcmaT8HoG4I9bXzMeXbQIPxOuG10X4vo5JHNE+qLvrzD0bspBV7Ops5qwIQoPxpr/WG/wjcroUtH+uboSkzbAiTLBC/YObbziqrYZbbCsCRD9ceBOY+4lUh1R0nCLFTb1hYWhE3L5fCtvTsnhns8QbPM99YIoVcwgWcATcKpkOemkt5p13BhyppElI61opqZSrdJxuL7h190IROMsFKlKOKIJBRdBeuEIg5WnH7NwQIpbqdCOfTnbpNZLFdhm2QRJGAOhv87UHhkpjgZtsyiNiFjN6KhogrvWz6RGHt4Znw10DWh7x5lOgtEAvxt3zACWsl6cU8BDhrknwMcyXTo1MYpXA8jELqY912UBpmmLSKUkWVNmGfYZaReqAAstZdZ7d+n4eiC7yNeo4mtYOUhCt2VU015d7joBbR+Z2CSzDFjnb8Q+RQ+4zij6rInGO0PFMLnxGElTQ6+T2soUFFy1hFa3KwkgqL64AVHg3aHObs+v0WeHd+h5ehfifb8MG8Kf7f8hnfSSj
 T3GjJ+DO
 wwNSRzGFoC0o1u0D2Dqm/mvhoj/aDgIW/hz0HRITIhJjDmk9GeElHorwoPHUYiKhKdEKAvOLGeE++6ACx4LDLtBjBs5XUTfrlnJjG8/bGKDVbABhLo8z2gJomUxS7SXx0wnxjVBx+YKQwyg0AyqjPX2TMSkgE8otGE3raLyUrnvKX+HM8Hqogvtn9nXGIQ3XsoAS70URwTfDSL+FSwp4N3eNQ3G+34lJUKa7soMMBm/Opgws0yJ511KWI5+M9g1HhpZa7gNveZbFLYXFQb3aJEy3A2Hb9XI3ecKfwBXm8lniiuAN1p/g0DRg/Rd3TSeTLuKDHD3YLAhbGQbaTprF3n0akZGDa917pcdi2X4Tq+hAt15mjYwHN7j/+mJhf7b8wSeLGi6naURMlBl2LgegdvS19YYZTeNp0nL5I1ULTZQZ6O7e0I6cSartKkyaykPiPz6DCoxxBx7EL5BnZ8NSHBsxO22aKiLNa6SmjPco1zBgKBMkZU0vsjcVXpONx9fz7g4vpV9bzyFCsBadK4D9eBj6ckw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shengming Hu <hu.shengming@zte.com.cn>

vm_area_free_pages() clears freed entries in vm->pages[].
This is needed by vrealloc() shrink, which retains the array,
but not by vfree(), which immediately releases it with kvfree().

Add a clear_pages parameter to skip clearing when the page
array will be freed. Pass false from vfree() and true
from vrealloc() shrink.

On a 64-bit system with 4 KiB pages, this avoids 2 MiB of
unnecessary writes when freeing a 1 GiB vmalloc allocation.

Note that Baoquan He's ongoing VM_SPARSE series adds new
callers of this helper. These callers should pass true
to preserve the existing clearing behavior.

Link: https://lore-kernel.gnuweeb.org/linux-mm/20261129150755.191662-1-baoquan.he@linux.dev/

Signed-off-by: Shengming Hu <hu.shengming@zte.com.cn>
---
 mm/vmalloc.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 320e981188c9..fa402bd38879 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3541,14 +3541,15 @@ void vfree_atomic(const void *addr)
  * @vm: the vm_struct containing the pages
  * @start_idx: first page index to free (inclusive)
  * @end_idx: last page index to free (exclusive)
+ * @clear_pages: whether to clear freed vm->pages[] entries
  *
  * Free pages [start_idx, end_idx) updating NR_VMALLOC stat accounting.
- * Freed vm->pages[] entries are set to NULL.
+ * If @clear_pages is true, freed vm->pages[] entries are set to NULL.
  * Caller is responsible for unmapping (vunmap_range) and KASAN
  * poisoning before calling this.
  */
 static void vm_area_free_pages(struct vm_struct *vm, unsigned long start_idx,
-			       unsigned long end_idx)
+			       unsigned long end_idx, bool clear_pages)
 {
 	unsigned long i;

@@ -3558,8 +3559,10 @@ static void vm_area_free_pages(struct vm_struct *vm, unsigned long start_idx,
 	}
 	free_pages_bulk(vm->pages + start_idx, end_idx - start_idx);

-	for (i = start_idx; i < end_idx; i++)
-		vm->pages[i] = NULL;
+	if (clear_pages) {
+		for (i = start_idx; i < end_idx; i++)
+			vm->pages[i] = NULL;
+	}
 }

 /**
@@ -3605,7 +3608,7 @@ void vfree(const void *addr)
 	if (unlikely(vm->flags & VM_FLUSH_RESET_PERMS))
 		vm_reset_perms(vm);

-	vm_area_free_pages(vm, 0, vm->nr_pages);
+	vm_area_free_pages(vm, 0, vm->nr_pages, false);
 	kvfree(vm->pages);
 	kfree(vm);
 }
@@ -4643,7 +4646,7 @@ void *vrealloc_node_align_noprof(const void *p, size_t size, unsigned long align
 			vunmap_range(addr + (new_nr_pages << PAGE_SHIFT),
 				     addr + (old_nr_pages << PAGE_SHIFT));

-			vm_area_free_pages(vm, new_nr_pages, old_nr_pages);
+			vm_area_free_pages(vm, new_nr_pages, old_nr_pages, true);
 		}
 		vm->requested_size = size;
 		kasan_vrealloc(p, old_size, size);
-- 
2.43.5

