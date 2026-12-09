Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B9E4606A33B
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OE8ALKgJ
Received: by kanga.kvack.org (Postfix)
	id 5EF2E6B05CC; Wed,  9 Dec 2026 04:26:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5523B6B05CE; Wed,  9 Dec 2026 04:26:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A99D6B05CC; Wed,  9 Dec 2026 04:26:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1E8686B05CC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:26:55 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B3A20A7AE7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:54 +0000 (UTC)
X-FDA: 85523915148.14.F29C2F6
Received: from mta0.migadu.com (out-245.mta0.migadu.com [91.218.175.245])
	by imf29.hostedemail.com (Postfix) with ESMTP id AFDC1120011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:52 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OE8ALKgJ;
	spf=pass (imf29.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.245 as permitted sender) smtp.mailfrom=ye.liu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808413;
	b=H9bnKkBLuw4suJDTd3HMrSK0fqszt1onMbgL7VaY28D4izvDbkwLMyR5lzhGb2AJdFzyWM
	XABI8PLWrKSVFDblONpUvG8chwEcYLddzJ+uVP1N6TbDv73qO0NUhsbvz9arjV0wVFELeD
	dhkusJdcGhTRQ7CpFeGrwfurBUynfJU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808413;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ygw4b5MgVHjxYhkA1dF0VtnlISCCosPaWimvhTinUKs=;
	b=eoJZz9Qa1jr4jxLgVw2Gj1t6uGYN4jOe0ti46ND4nE1YKqW0OoH0DlFE0KtLdyooWxHKVX
	2nTrz/lybYU93LrOmM/2lO+Kym6/iIgIqJTuRIGD19KWxP0wUdIoSkhDH9jfNTQxgzasns
	6eCUbbYCqkLZj/RUZER/e7M3KfnlE6I=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OE8ALKgJ;
	spf=pass (imf29.hostedemail.com: domain of ye.liu@linux.dev designates 91.218.175.245 as permitted sender) smtp.mailfrom=ye.liu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=D2hRoUYXiu3EUtSKMEknplk191oSd6zyyP/B3y5ghpc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808411; v=1; x=1797413211;
 b=OE8ALKgJ4W3oqyfGAkgPk2bBlN3Mx0VyriU59IO7ncQwJeDi5SfXX7Gk07H1IHAidDgAAZcO
 r7zgEAr/Mg0rROWgKHv9xnKnw3KcNNfr0gfXuKjkHyYefLiM99wRC1I23bhEEa8BXmsZFzWbWge
 CGDgfYXbdTtebv2q8qbpFhT0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1334933b5ace18e8;
	Wed, 09 Dec 2026 09:26:51 +0000
X-Mizu-Trace-ID: 1334933b5ace18e8
X-Migadu-Flow: FLOW_OUT
From: Ye Liu <ye.liu@linux.dev>
Date: Wed, 09 Dec 2026 17:26:42 +0800
Subject: [PATCH v2 2/8] mm/vmalloc: extract pcpu_cleanup_vas helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-vmalloc_cleanup_1-v2-2-268ff3a99df7@linux.dev>
References: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
In-Reply-To: <20261209-vmalloc_cleanup_1-v2-0-268ff3a99df7@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Ye Liu <ye.liu@linux.dev>, 
 Ye Liu <liuye@kylinos.cn>
X-Mailer: b4 0.14.3
X-Rspam-User:
X-Rspamd-Queue-Id: AFDC1120011
X-Rspamd-Server: rspam03
X-Stat-Signature: 5r4n7yzyib5d4kn36d1mm14inw6613ek
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796808412-376966
X-HE-Meta: U2FsdGVkX1/zO6I+le8EnFBIIb/PciTLgNC5FyOD5qtNDg7uo/+2MgHzdh2L+Z9NXxoIeUjhT8NyChUbezHmeLtltppqtOlttNWZ8u7BS959pv/AMOdlVRHsYKr8wLx8aZEZCJbRBcOeE7ua2QNz7WHri57i2Nw7xtLZATeBCgyWP8KN+85m/OUKdJ29okxNiiOcFPi65DoKfLB/NRyDeny14d7O1GebCCYWfyXu54cAH6mv8r1UzhT9F5IKO/n7nVaiV4QkQvJ9ea/7oIUQ+qOtCz/VGy21bhdw8jTahIwhyy92V3qSriNepvLrrJuNBbx7lRDHnjfuoklbuyZNoVjGUbuejh2CS7iybUYCg5vKt/fHe+MgsInPfvobtzhP3ZhRIg6f5NhzTdu3dXv5tKGn2YZaLsFRFkfHJcHPYSUv4ktjGt+fVg4QrBRkwuKQ/oO2rj49Bg0pTuvDBCz+/kK+Q6/Cik/vwvn+uQzx7aPC9hM0WWAY+sL6sDknrp6yWyVNusOsFGMIxDDiXXlSGKPJLk++fh9SHU6YveAGnH4ATy5T6Vn6odp6FMClzK2w+JEB7Ij1BRaGIniiFtzf01Bn/ilEkoBQ0vnoV+6NtVoQYfHDX8k/Ak6mzG0PGuYjpNGkdXwco6uUD+FHcUWUcYFSYtA9732HMCdv3eFt1IIv3SQlCRBK+GbAwSj5Xq4ZBMSI+HKCn7OycypjtpDIsEMkSEbiBDVnbF2iN35UDw9EbYA4I46LTBmTiWFZ7fvkN6D3+h2m8EqgiljIqS3XcMdj/V7GQUc/lKtKSHJhLLdRLPZt1aIzmEwIZ3Rwu3IryWTcWKXrUaX1KPBBa/5G1NkwifH/Xal/aBuTT5FFca/0JCUdT3sep6XQp4JpCm1cs+qT3YJBvcPRjX+Y/uGX1Th7KnB+y/1Lp+r5fwhkutCLqPT7VLflUQYekuyFMjUDF1mzTJaNTEu9/Wg5+8N
 pnoNPm6k
 OrAmwrw6o4RsREqxkJpP44NmHUVFuuyN9kKlUlOqpqNuqRN5FBhXq3pDZUt2mSjllIQuZAxdgWaIs1XA+EFw+4jgDfllz8dp1iwfikf9StTR9SMkKPNi7SL4kpTSCbIWq1PFKjJl1AYjm3MUo/JA4FJE47H7SaVewDwMMpyjRamLyTO4uZI7ItS+tOwvPAvFMbhq0Ki6FZ1QpFRCVqR4v5steW9ke2KCBBiq+lMRQPWXwLjz0GBKnwckBkijTgBW+9yxGc4CQ8i39MPD5UYpJWGcMrwfigdS2wANPPHu08gTzXg5sMpYp7CqPMtuRQVmYGhMccadvccDRRPIJbq9VQY0mM+qIaJisM0EmGSz8CqYBzhU5v8g9yt11SXesLLij09XRfigEsSNzMpar+ktCRmJaEW3zIAzhcJ2HwFN5FnkB22tVHELmMPzlCLdOmjx7Tq5+NKIxhy5WSPqOtf6WC2zKBahOSajqgkNeqcfO2LWGcTnS5BJpxkrZ4g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Liu <liuye@kylinos.cn>

Extract the repeated pattern of returning vmap areas to the free tree
with KASAN shadow release into a pcpu_cleanup_vas() helper, used by
both the recovery and err_free_shadow error paths in
pcpu_get_vm_areas(). No functional change.

Signed-off-by: Ye Liu <liuye@kylinos.cn>
---
 mm/vmalloc.c | 52 +++++++++++++++++++++++++++++-----------------------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 8a566e916e0e..2af533734ac3 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -5181,6 +5181,31 @@ pvm_determine_end_from_reverse(struct vmap_area **va, unsigned long align)
 	return 0;
 }
 
+/*
+ * Return the given vmap areas to the free tree and release their KASAN
+ * shadow.  Must be called with free_vmap_area_lock held.
+ */
+static void pcpu_cleanup_vas(struct vmap_area **vas, int count)
+{
+	int area;
+
+	for (area = 0; area < count; area++) {
+		struct vmap_area *va = vas[area];
+		unsigned long orig_start = va->va_start;
+		unsigned long orig_end = va->va_end;
+		struct vmap_area *merged;
+
+		merged = merge_or_add_vmap_area_augment(va, &free_vmap_area_root,
+				&free_vmap_area_list);
+		if (merged)
+			kasan_release_vmalloc(orig_start, orig_end,
+					merged->va_start, merged->va_end,
+					KASAN_VMALLOC_PAGE_RANGE | KASAN_VMALLOC_TLB_FLUSH);
+
+		vas[area] = NULL;
+	}
+}
+
 /**
  * pcpu_get_vm_areas - allocate vmalloc areas for percpu allocator
  * @offsets: array containing offset of each area
@@ -5215,7 +5240,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
 	struct vmap_area **vas, *va;
 	struct vm_struct **vms;
 	int area, area2, last_area, term_area;
-	unsigned long base, start, size, end, last_end, orig_start, orig_end;
+	unsigned long base, start, size, end, last_end;
 	bool purged = false;
 
 	/* verify parameters and allocate data structures */
@@ -5381,17 +5406,7 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
 	 * because they are inserted only on the final step
 	 * and when pcpu_get_vm_areas() is success.
 	 */
-	while (area--) {
-		orig_start = vas[area]->va_start;
-		orig_end = vas[area]->va_end;
-		va = merge_or_add_vmap_area_augment(vas[area], &free_vmap_area_root,
-				&free_vmap_area_list);
-		if (va)
-			kasan_release_vmalloc(orig_start, orig_end,
-				va->va_start, va->va_end,
-				KASAN_VMALLOC_PAGE_RANGE | KASAN_VMALLOC_TLB_FLUSH);
-		vas[area] = NULL;
-	}
+	pcpu_cleanup_vas(vas, area);
 
 overflow:
 	spin_unlock(&free_vmap_area_lock);
@@ -5432,18 +5447,9 @@ struct vm_struct **pcpu_get_vm_areas(const unsigned long *offsets,
 	 * hadn't been successfully added. This relies on kasan_release_vmalloc
 	 * being able to tolerate this case.
 	 */
-	for (area = 0; area < nr_vms; area++) {
-		orig_start = vas[area]->va_start;
-		orig_end = vas[area]->va_end;
-		va = merge_or_add_vmap_area_augment(vas[area], &free_vmap_area_root,
-				&free_vmap_area_list);
-		if (va)
-			kasan_release_vmalloc(orig_start, orig_end,
-				va->va_start, va->va_end,
-				KASAN_VMALLOC_PAGE_RANGE | KASAN_VMALLOC_TLB_FLUSH);
-		vas[area] = NULL;
+	pcpu_cleanup_vas(vas, nr_vms);
+	for (area = 0; area < nr_vms; area++)
 		kfree(vms[area]);
-	}
 	spin_unlock(&free_vmap_area_lock);
 	goto err_free2;
 }

-- 
2.25.1


