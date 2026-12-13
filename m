Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AFF6606A32C
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 23:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXHktJPN
Received: by kanga.kvack.org (Postfix)
	id AF4E26B05B4; Sun, 13 Dec 2026 18:02:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA56E6B05B6; Sun, 13 Dec 2026 18:02:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 946046B05B5; Sun, 13 Dec 2026 18:02:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A64676B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:02:01 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 19B8A401D5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:02:01 +0000 (UTC)
X-FDA: 85540484442.03.82AFBB3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id D627CC0007
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:01:58 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NXHktJPN;
	spf=pass (imf22.hostedemail.com: domain of devnull+rx.enzoventuri.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+rx.enzoventuri.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797202919;
	b=WWTpOAi1GE+OZJIkmm+ApNGSHhwlHAbtlmAd4DmVJw0VDidF4eOp2ZR5TF0j/8veQ6Vghl
	VHO6EDNnlnIhh4jnq8v+Yxh0KlOruB9dip9qbr0O9tp0PJATQQYyqgvrMioHc6d8s+r9Zo
	jsa8GoOSaNiP4cousPJr3zT6EdhN40k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797202919;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GNsQBRQtrYJotHB9FcC0uvCFPBbXxLtiI3izHhylwyI=;
	b=LidPj7vifmWZjH5V8xzSRDiO6k2Q2kNEI0/ON1bxkSKRKn99bTQnMRv0x2ZqXMtZB/jjcp
	NjakGc8X1YzDLJfeKJ7Fb/1snVWd3l3miT6ufsxCpKD6f6cPs86lK3Xl2SCNm6ejR+KgrT
	CdfDuI54qbZzKvJQz2uXmjSmwomnGV0=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NXHktJPN;
	spf=pass (imf22.hostedemail.com: domain of devnull+rx.enzoventuri.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+rx.enzoventuri.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 290C342A41;
	Sun, 13 Dec 2026 23:01:58 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202918;
	b=XOXc6dRD0QLJCNka7dFGD/kFiU24h+bJHSzT2tXdvf9qgRpAM9OmbbVp5o4UXU/Dyq4R
	 WiKW+dOMLBuHzdbRrHL6UGnxGslgitWa1+24/lFT3ahCRDIZ+g9L/ext6h0H+AjqqmEZc
	 fF5hcnCUUWX2JeAcAGgS0q7pDnKrodS9SkNblCrPrm9CStUc0ugE8dYdARReOtSOuwqEf
	 M4jS8HCK7VnnHe2DLvOkQK0PxcRBzns8Fx7DseQ8Zq1c2yK2+JIwj4jaNFpstKfB6FS97
	 DNZGEjtO2XDTJ4v9NMhU83iXclh7IgFgEi2R8SNCARgYo+p9aspOjJpMGAsIh4Upy3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202918;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GNsQBRQtrYJotHB9FcC0uvCFPBbXxLtiI3izHhylwyI=;
	b=llDUN5eN2M7V44jRFzciwoxjEaldFUN9eKeearthqJC9LORPm6llHm795sjt4kBq9Llq
	 nihhLO6RkaqyJX87DWYhOgxqBDm+ev+mYtOWUichVP3pQKGpyochZMzF/YQtLv7W6TvWl
	 O7XWUDDEMXHGWF4ZyNslhhzQaxMy6ZjREsNHc3KIDLKbYKHTMB6tZT5sVnxyeVTsSltYT
	 MFyjF+y5qSGUYOGsAKM4PwzTC/z+BvhkRRQThMdJh44fIvzIE+Gj4ZkFyKjegQafbsATD
	 eowuPLgxUgce7zVFGju4hjWRRYKKS1kvqOdl/1yXdrLVasHwbPFLsQ5qaH0xsmghOKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 84CEF1F01565;
	Sun, 13 Dec 2026 23:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202918;
	bh=GNsQBRQtrYJotHB9FcC0uvCFPBbXxLtiI3izHhylwyI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NXHktJPN6Pg41iHSto8mSPhvdsW63P5At0hItChaopc7yTIPxdv4ZF+VRDfz01KRw
	 aZpQZPl8kfWbFopF5YSkRSFYvbNW6exvse64FN69CXjDPZQ97yzmtWIikMZayDa2nH
	 vVoGzgzIea2X0+jJvX7opoclJGwx/8jGxrcj1Mp5ZByRcl6/DhQhGfHCrlfHtcTdiz
	 u1xsBFMjpEIYvofJtKrgVSUfGop/AE+kwF+32wxcjZETA2KLo+Br6FjSnX1MlxsL3E
	 uvfmZOet8NYJBS3XepiT6zO16UG3nQOT1ihds5z6oGULbnCLrv/kgxR5BSos5/SbR0
	 gQkRYLbGbpIVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D1EF5376C;
	Sun, 13 Dec 2026 23:01:56 +0000 (UTC)
From: Enzo Venturi via B4 Relay <devnull+rx.enzoventuri.com@kernel.org>
Date: Sun, 13 Dec 2026 17:59:50 -0500
Subject: [PATCH 3/4] kasan: test shared vmalloc shadow
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-kasan-sparse-shadow-v1-3-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
 Alexander Potapenko <glider@google.com>, 
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
 Randy Dunlap <rdunlap@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Enzo Venturi <rx@enzoventuri.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=17080;
 i=rx@enzoventuri.com; h=from:subject:message-id;
 bh=7BcMdXGFM0rGIWWVi+ju709aVrwYugY7PFQtM5rjSa0=;
 b=owGbwMvMwCUWa2A3rdeuehnjabUkhmx55SmfY327mPIyf+e1NIpXePmzbP29jWGCxJLpZ5Z95
 eMPb77fMZGFQYyLwVJMkeXz90Vus//kT+pteaQEM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 Ahk6RgxcnAIw1ZFMDH94oj8dub3zc/ndzvDfUTMyWhb4T3W/cbXK6eS5N4oeqxffZvifX75mSsR
 6UYOg752x8mdM17YtO7yvsMvvxCJbBUOpoBVcAA==
X-Developer-Key: i=rx@enzoventuri.com; a=openpgp;
 fpr=6610CDB0C745DECA18C5BECAD65DC95183336518
X-Endpoint-Received: by B4 Relay for rx@enzoventuri.com/default with
 auth_id=1866
X-Original-From: Enzo Venturi <rx@enzoventuri.com>
Reply-To: rx@enzoventuri.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D627CC0007
X-Rspam-User:
X-Stat-Signature: k3mz4faa8z77q3hkzqwfn57qhrymqeyo
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797202918-833695
X-HE-Meta: U2FsdGVkX192QQBUvsd+QnNRkaWfWSMqlIl0c0aYfMlBAKz6Omgm/++ymutGTHwG/vnqzw8Pv2a+abTYiZpjxJBSJaEA4TorX/G2aYboHQp+uLHgpgKktZb+23o/UmHCQe/1FvTHyoUEWFRUtfYVd5gRfsXqh4OWunVFLqLU/ck+rU9VFiRbZfDv1dVtaNK8U9X0oNZMKYbxUp55PjlGDV2SjdyJVOIqpAEpefbjGxRMDAfNePGd9i/mevkYp4ymclVILIuTVxREcbUIOkM0Zw2BSm/zBQNhi4wa7owEA6FlDwmyXLa0YoFwVSOrrU/gqn3b63AylZCWApLTJa9WiFPVIbCQCCEhLXJ3PqdGR660S954328QsAaeKoHP8yQNf4ZwrF2RWoNlw5KttV+IHWGf0hl088WeLCyabjLh61RBhQcoKOVwz5gI2EPDQJBydY/C/XteSudN3pKM/iOQCAki2gDuz2qWNe+hhq1Ej18HOo/QeceJMk2A6AX3/pu7f0P9xH7hSqK9hRKjD8TIWLRTSCNuJupyjOhBV7RqxWqiY29b/w++Bpgsf0xpH0WFaxC2Hyyz6Ez5akp0n9oHPIoUzSCIGUzyF9NTJu7I0YCa6mbQ+LTkC3+XXNAFCFEQlSKja8n+euR2sSV0ui4bfGWo/YK9kxWTuj5+JSvJol9mmXrOFM5UxtLZk24bbI8f+RLcgyswU/ZkhaTunlLn9i0u6oumySQQkXvpVa3x/Gh5wmg9X0aLcO1oGHdAtviDsmNWSNPaPl3z1nIRUlm35mYsu8Pv577EIzerS5eRipYYRqo1UevOEiMYkdDFyvi4+IrnamNx5f8Bfr/lRohYuE7anBFvc5xQGwgNEUsu2+JxmDrCkOuw7OxbyzTp6MeGqYCLIkF0FFTmzs9uL3BpjPbCo9no0S7GrS3Uys/JuRgVO5gmOML4UfQG4DEQub3Acl8eu5uxreOzbixO6Xp
 BZ1LWZ3V
 qAPE1bkNF+wQ9H4x4mTkRHZR/EsIlFrOELQmzjea+YZo5Klpr33ROUn2hnQ1i1iztlvyJgmSvJnAYTbsZKEvlaPLhlnogRDYONediB61RL7wEh1ijlFCn3Fmb1yekGKzz7+A7d60+1flIeeqH4ULfmZkRa1vVzFkA19ZLCMouu+7DpiVeHu1F07H4kckdOthPU67oZ7C3weP93vRvVLpyLL3FF4DWwfR0H86ZGT+YnD2b/+Wj/55MMQB0SuC3sKtkULQSnI+iZbXmgmgt0A0gcY8RaO8elKehQnkHYlFB4KN/r0Dmabg0oQYFalHDXuw1jXuE6NZ0f1I8bBKXb5MRVZ0G8grfXJS4FvbyeR/lJYX5owZNbAjm1dQ/dvDOYMvnzRvzMTzthxMHTIb+Q925SARFIKHmjdgZHZ/jwFry6llzGkYctXfvv4lKncByhtmvqXANp59PAVsbRH5K0dkPIjJbQecMWf8PCZfefzIYRGjmEtGzJAuRy4a3ZX6UIRChS8bJ0sDsJi99Iw5c7zR6V4FP5FbVPEuW8GYE0AFMAKT2RILJdvQZhlAbhODGRpCcqnndPuAuK73FelfefC44FP9NyYxnNxb7M2OL0nu/QDybdPSuSnhcW2pbBedB2m/2XsMjeWpEoKWcweacDGupTB489Y3r+AIz4Zjo0jPiHNdCNYJIWDH4Sq8A6YPdJJB0/iHQ0i4HyYDrEB9qGXOcMEgcOFLOAD//qvQA1JK+lTYADL3FrXYi/lhrXfC9IohjT//ZiLpx+6k8LHeQo8t7aTvkacZ3XIWpMuxy3WR0F3HTmM89jnVmAlsfMeAAUXrdhe5rZ/pcAHu8V1o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Enzo Venturi <rx@enzoventuri.com>

Add KUnit tests under Generic KASAN with CONFIG_KASAN_VMALLOC covering
shared shadow backing for eligible VM_SPARSE reservations: layout and
fallbacks (VM_SPARSE | VM_ALLOC retaining distinct writable shadow,
empty-interior fallback, partial-granule tail redzones, guard pages, and
VM_NO_GUARD), cross-reservation isolation and local/remote CPU poisoning
while reservations remain live, neighbor survival across teardown and
purge, and mapping/owner reference release verified via explicit page
pins after vm_unmap_aliases() without post-free shadow accesses or VA
reuse assumptions.

Signed-off-by: Enzo Venturi <rx@enzoventuri.com>
---
 mm/kasan/kasan_test_c.c | 424 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 424 insertions(+)

diff --git a/mm/kasan/kasan_test_c.c b/mm/kasan/kasan_test_c.c
index 3c9ffee80..71cf59cb4 100644
--- a/mm/kasan/kasan_test_c.c
+++ b/mm/kasan/kasan_test_c.c
@@ -9,6 +9,8 @@
 
 #include <kunit/test.h>
 #include <linux/bitops.h>
+#include <linux/cacheinfo.h>
+#include <linux/cpumask.h>
 #include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/kasan.h>
@@ -21,10 +23,12 @@
 #include <linux/random.h>
 #include <linux/set_memory.h>
 #include <linux/slab.h>
+#include <linux/smp.h>
 #include <linux/string.h>
 #include <linux/tracepoint.h>
 #include <linux/uaccess.h>
 #include <linux/vmalloc.h>
+#include <linux/workqueue.h>
 #include <trace/events/printk.h>
 
 #include <asm/page.h>
@@ -2054,6 +2058,419 @@ static void vmalloc_oob(struct kunit *test)
 	 */
 }
 
+#if !defined(MODULE) && defined(CONFIG_KASAN_GENERIC) && \
+	defined(CONFIG_KASAN_VMALLOC) && !defined(CONFIG_UML)
+static bool shadow_pte_info(unsigned long addr, bool *is_ro, unsigned long *pfn)
+{
+	unsigned long shadow = (unsigned long)kasan_mem_to_shadow((void *)addr);
+	pgd_t *pgdp = pgd_offset_k(shadow);
+	p4d_t *p4dp;
+	pud_t *pudp;
+	pmd_t *pmdp;
+	pte_t *ptep, pte;
+
+	if (pgd_none(*pgdp))
+		return false;
+	p4dp = p4d_offset(pgdp, shadow);
+	if (p4d_none(*p4dp))
+		return false;
+	pudp = pud_offset(p4dp, shadow);
+	if (pud_none(*pudp) || pud_leaf(*pudp))
+		return false;
+	pmdp = pmd_offset(pudp, shadow);
+	if (pmd_none(*pmdp) || pmd_leaf(*pmdp))
+		return false;
+	ptep = pte_offset_kernel(pmdp, shadow);
+	pte = ptep_get(ptep);
+	if (pte_none(pte))
+		return false;
+	if (is_ro)
+		*is_ro = !pte_write(pte);
+	if (pfn)
+		*pfn = pte_pfn(pte);
+	return true;
+}
+
+static void expect_shadow_ro(struct kunit *test, unsigned long addr,
+			     bool expect_ro, unsigned long *pfn)
+{
+	bool is_ro = !expect_ro;
+
+	KUNIT_ASSERT_TRUE(test, shadow_pte_info(addr, &is_ro, pfn));
+	KUNIT_ASSERT_EQ(test, is_ro, expect_ro);
+}
+
+static void expect_kasan_read_fail(struct kunit *test, unsigned long addr)
+{
+	KUNIT_EXPECT_KASAN_FAIL(test,
+				kasan_int_result = kasan_check_read((void *)addr, 1));
+	KUNIT_EXPECT_FALSE(test, kasan_int_result);
+}
+
+static void vmalloc_kasan_shared_shadow_layout(struct kunit *test)
+{
+	const unsigned long gran = KASAN_MEMORY_PER_SHADOW_PAGE;
+	unsigned long addr, req, u_start, u_end, nr_interior;
+	unsigned long pfn0, pfn1;
+	struct vm_struct *area;
+	struct page *page;
+
+	if (cpu_dcache_is_aliasing())
+		kunit_skip(test, "Shared shadow disabled on aliasing D-cache");
+
+	/* VM_SPARSE | VM_ALLOC retains ordinary writable shadow with distinct pages. */
+	area = get_vm_area(3 * gran, VM_SPARSE | VM_ALLOC);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, area);
+	u_start = ALIGN((unsigned long)area->addr, gran);
+	expect_shadow_ro(test, u_start, false, &pfn0);
+	expect_shadow_ro(test, u_start + gran, false, &pfn1);
+	KUNIT_EXPECT_NE(test, pfn0, pfn1);
+	free_vm_area(area);
+
+	/* Small VM_SPARSE (empty interior) falls back to ordinary writable shadow. */
+	area = get_vm_area(PAGE_SIZE, VM_SPARSE);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, area);
+	addr = (unsigned long)area->addr;
+	expect_shadow_ro(test, addr, false, NULL);
+	expect_shadow_ro(test, addr + PAGE_SIZE, false, NULL);
+	KUNIT_EXPECT_TRUE(test, kasan_check_read((void *)addr, 1));
+	expect_kasan_read_fail(test, addr + PAGE_SIZE);
+	free_vm_area(area);
+
+	/* Partial-granule tail redzone and guard page diagnostics. */
+	req = 3 * gran + PAGE_SIZE / 2 - 5;
+	area = get_vm_area(req, VM_SPARSE);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, area);
+	addr = (unsigned long)area->addr;
+	u_start = ALIGN(addr, gran);
+	u_end = ALIGN_DOWN(addr + req, gran);
+	KUNIT_ASSERT_GE(test, u_end - u_start, 2 * gran);
+	if (u_start > addr)
+		expect_shadow_ro(test, addr, false, NULL);
+	expect_shadow_ro(test, u_start, true, &pfn0);
+	expect_shadow_ro(test, u_end - gran, true, &pfn1);
+	KUNIT_EXPECT_EQ(test, pfn0, pfn1);
+	expect_shadow_ro(test, u_end, false, NULL);
+	expect_shadow_ro(test, addr + PAGE_ALIGN(req), false, NULL);
+
+	page = alloc_page(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, page);
+	{
+		unsigned long tail_page = addr + ALIGN_DOWN(req, PAGE_SIZE);
+		char *buf = area->addr;
+
+		KUNIT_ASSERT_EQ(test,
+				vm_area_map_pages(area, tail_page,
+						  tail_page + PAGE_SIZE, &page),
+				0);
+		OPTIMIZER_HIDE_VAR(buf);
+		buf[req - 1] = 0x5a;
+		KUNIT_EXPECT_EQ(test, buf[req - 1], (char)0x5a);
+		KUNIT_EXPECT_KASAN_FAIL(test,
+					kasan_int_result = ((volatile char *)buf)[req]);
+		expect_kasan_read_fail(test, addr + PAGE_ALIGN(req));
+		vm_area_unmap_pages(area, tail_page, tail_page + PAGE_SIZE);
+	}
+	__free_page(page);
+	free_vm_area(area);
+
+	/* VM_NO_GUARD preserves requested size and backs interior with one RO page. */
+	area = get_vm_area(4 * gran, VM_SPARSE | VM_NO_GUARD);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, area);
+	addr = (unsigned long)area->addr;
+	KUNIT_EXPECT_EQ(test, area->size, 4 * gran);
+	u_start = ALIGN(addr, gran);
+	u_end = ALIGN_DOWN(addr + 4 * gran, gran);
+	nr_interior = (u_end - u_start) / gran;
+	KUNIT_ASSERT_GE(test, nr_interior, 3UL);
+	expect_shadow_ro(test, u_start, true, &pfn0);
+	expect_shadow_ro(test, u_end - gran, true, &pfn1);
+	KUNIT_EXPECT_EQ(test, pfn0, pfn1);
+	KUNIT_EXPECT_GE(test, page_ref_count(pfn_to_page(pfn0)),
+			(int)(nr_interior + 1));
+	KUNIT_EXPECT_EQ(test, READ_ONCE(*(u8 *)kasan_mem_to_shadow((void *)u_start)), 0);
+	free_vm_area(area);
+	vm_unmap_aliases();
+}
+
+struct shared_remote_check {
+	struct work_struct work;
+	unsigned long poison_a1;
+	unsigned long poison_a2;
+	unsigned long live_b;
+	u8 shadow_a1;
+	u8 shadow_a2;
+	bool check_a1;
+	bool check_b;
+};
+
+static void shared_remote_check_work(struct work_struct *work)
+{
+	struct shared_remote_check *c =
+		container_of(work, struct shared_remote_check, work);
+
+	c->shadow_a1 = READ_ONCE(*(u8 *)kasan_mem_to_shadow((void *)c->poison_a1));
+	c->shadow_a2 = READ_ONCE(*(u8 *)kasan_mem_to_shadow((void *)c->poison_a2));
+	c->check_b = kasan_check_read((void *)c->live_b, 1);
+	c->check_a1 = kasan_check_read((void *)c->poison_a1, 1);
+}
+
+static void run_shared_remote_check(int cpu, struct shared_remote_check *rc)
+{
+	schedule_work_on(cpu, &rc->work);
+	flush_work(&rc->work);
+}
+
+static void vmalloc_kasan_shared_shadow_poisoning(struct kunit *test)
+{
+	const unsigned long gran = KASAN_MEMORY_PER_SHADOW_PAGE;
+	const unsigned long early_pfn = PFN_DOWN(__pa_symbol(kasan_early_shadow_page));
+	unsigned long a_start, a_end, b_start, b_end;
+	unsigned long a_first, a_last, b_first, b_last;
+	unsigned long pfn_a1, pfn_a2, pfn_b1, pfn_b2;
+	struct vm_struct *area_a, *area_b;
+	struct page *page_a, *poisoned, *data_page;
+	unsigned long nr_a, nr_b;
+	int cur_cpu, remote_cpu;
+
+	if (cpu_dcache_is_aliasing())
+		kunit_skip(test, "Shared shadow disabled on aliasing D-cache");
+
+	area_a = get_vm_area(4 * gran, VM_SPARSE);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, area_a);
+	area_b = get_vm_area(4 * gran, VM_SPARSE);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, area_b);
+
+	a_start = ALIGN((unsigned long)area_a->addr, gran);
+	a_end = ALIGN_DOWN((unsigned long)area_a->addr + 4 * gran, gran);
+	b_start = ALIGN((unsigned long)area_b->addr, gran);
+	b_end = ALIGN_DOWN((unsigned long)area_b->addr + 4 * gran, gran);
+	nr_a = (a_end - a_start) / gran;
+	nr_b = (b_end - b_start) / gran;
+	KUNIT_ASSERT_GE(test, nr_a, 3UL);
+	KUNIT_ASSERT_GE(test, nr_b, 3UL);
+
+	a_first = a_start;
+	a_last = a_end - gran;
+	b_first = b_start;
+	b_last = b_end - gran;
+
+	/* Each reservation shares one private RO page; A and B never share. */
+	expect_shadow_ro(test, a_first, true, &pfn_a1);
+	expect_shadow_ro(test, a_last, true, &pfn_a2);
+	KUNIT_EXPECT_EQ(test, pfn_a1, pfn_a2);
+	KUNIT_EXPECT_NE(test, pfn_a1, early_pfn);
+
+	expect_shadow_ro(test, b_first, true, &pfn_b1);
+	expect_shadow_ro(test, b_last, true, &pfn_b2);
+	KUNIT_EXPECT_EQ(test, pfn_b1, pfn_b2);
+	KUNIT_EXPECT_NE(test, pfn_b1, early_pfn);
+	KUNIT_EXPECT_NE(test, pfn_a1, pfn_b1);
+
+	/* Pin A's backing page so reclamation can be verified safely after purge. */
+	page_a = pfn_to_page(pfn_a1);
+	get_page(page_a);
+	KUNIT_EXPECT_GE(test, page_ref_count(page_a), (int)(nr_a + 2));
+	KUNIT_EXPECT_GE(test, page_ref_count(pfn_to_page(pfn_b1)),
+			(int)(nr_b + 1));
+
+	/* Active interior allows instrumented access. */
+	data_page = alloc_page(GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, data_page);
+	KUNIT_ASSERT_EQ(test,
+			vm_area_map_pages(area_a, a_first, a_first + PAGE_SIZE,
+					  &data_page),
+			0);
+	WRITE_ONCE(*(char *)a_first, 0x3c);
+	KUNIT_EXPECT_EQ(test, READ_ONCE(*(char *)a_first), (char)0x3c);
+	KUNIT_EXPECT_TRUE(test, kasan_check_read((void *)b_first, 1));
+	vm_area_unmap_pages(area_a, a_first, a_first + PAGE_SIZE);
+	__free_page(data_page);
+
+	/*
+	 * Poison A while it is still live so its shadow mappings have a
+	 * guaranteed lifetime and cannot race with asynchronous lazy purge.
+	 */
+	poisoned = kasan_poison_vmalloc_shared(area_a->addr,
+					       get_vm_area_size(area_a),
+					       area_a->requested_size);
+	KUNIT_EXPECT_PTR_EQ(test, poisoned, page_a);
+	KUNIT_EXPECT_EQ(test,
+			READ_ONCE(*(u8 *)kasan_mem_to_shadow((void *)a_first)),
+			(u8)KASAN_VMALLOC_INVALID);
+	KUNIT_EXPECT_EQ(test,
+			READ_ONCE(*(u8 *)kasan_mem_to_shadow((void *)a_last)),
+			(u8)KASAN_VMALLOC_INVALID);
+
+	expect_kasan_read_fail(test, a_first);
+	expect_kasan_read_fail(test, a_last);
+	KUNIT_EXPECT_KASAN_FAIL(test,
+				kasan_int_result = kasan_check_write((void *)a_first, 1));
+	KUNIT_EXPECT_FALSE(test, kasan_int_result);
+
+	/* Reservation B remains completely unpoisoned. */
+	KUNIT_EXPECT_EQ(test,
+			READ_ONCE(*(u8 *)kasan_mem_to_shadow((void *)b_first)), 0);
+	KUNIT_EXPECT_EQ(test,
+			READ_ONCE(*(u8 *)kasan_mem_to_shadow((void *)b_last)), 0);
+	KUNIT_EXPECT_TRUE(test, kasan_check_read((void *)b_first, 1));
+	KUNIT_EXPECT_TRUE(test, kasan_check_read((void *)b_last, 1));
+
+	/* Remote CPU must observe A poisoned and B live. */
+	cur_cpu = get_cpu();
+	remote_cpu = cpumask_any_but(cpu_online_mask, cur_cpu);
+	put_cpu();
+	if (remote_cpu < nr_cpu_ids) {
+		struct shared_remote_check rc = {
+			.poison_a1 = a_first,
+			.poison_a2 = a_last,
+			.live_b = b_first,
+		};
+
+		INIT_WORK_ONSTACK(&rc.work, shared_remote_check_work);
+		KUNIT_EXPECT_KASAN_FAIL(test,
+					run_shared_remote_check(remote_cpu, &rc));
+		destroy_work_on_stack(&rc.work);
+		KUNIT_EXPECT_EQ(test, rc.shadow_a1, (u8)KASAN_VMALLOC_INVALID);
+		KUNIT_EXPECT_EQ(test, rc.shadow_a2, (u8)KASAN_VMALLOC_INVALID);
+		KUNIT_EXPECT_TRUE(test, rc.check_b);
+		KUNIT_EXPECT_FALSE(test, rc.check_a1);
+	}
+
+	/* Freeing and purging A drops all mapping refs and the owner ref. */
+	free_vm_area(area_a);
+	vm_unmap_aliases();
+	KUNIT_EXPECT_EQ(test, page_ref_count(page_a), 1);
+	put_page(page_a);
+
+	/* Reservation B remains intact after A is purged. */
+	expect_shadow_ro(test, b_first, true, &pfn_b2);
+	KUNIT_EXPECT_EQ(test, pfn_b1, pfn_b2);
+	KUNIT_EXPECT_TRUE(test, kasan_check_read((void *)b_first, 1));
+
+	free_vm_area(area_b);
+	vm_unmap_aliases();
+}
+
+static void vmalloc_kasan_shared_shadow_neighbors(struct kunit *test)
+{
+	const unsigned long gran = KASAN_MEMORY_PER_SHADOW_PAGE;
+	unsigned long pfn1, pfn2, surv_pfn;
+	struct vm_struct *first, *second;
+	size_t ord_req = PAGE_SIZE / 2 - 5;
+	char *ord;
+
+	if (cpu_dcache_is_aliasing())
+		kunit_skip(test, "Shared shadow disabled on aliasing D-cache");
+
+	/* Ordinary vmalloc redzone survives sparse shared-shadow teardown and purge. */
+	ord = vmalloc(ord_req);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ord);
+	OPTIMIZER_HIDE_VAR(ord);
+
+	first = get_vm_area(3 * gran, VM_SPARSE);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, first);
+	expect_shadow_ro(test, (unsigned long)ord, false, NULL);
+	expect_shadow_ro(test, ALIGN((unsigned long)first->addr, gran), true, NULL);
+
+	KUNIT_EXPECT_KASAN_FAIL(test, ((volatile char *)ord)[ord_req]);
+	free_vm_area(first);
+	vm_unmap_aliases();
+	KUNIT_EXPECT_KASAN_FAIL(test, ((volatile char *)ord)[ord_req]);
+	vfree(ord);
+	vm_unmap_aliases();
+
+	/* Two sparse shared-shadow reservations survive teardown in either order. */
+	for (int free_first = 0; free_first < 2; free_first++) {
+		unsigned long u1, u2;
+
+		first = get_vm_area(3 * gran + PAGE_SIZE, VM_SPARSE);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, first);
+		second = get_vm_area(3 * gran + PAGE_SIZE, VM_SPARSE);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, second);
+
+		u1 = ALIGN((unsigned long)first->addr, gran);
+		u2 = ALIGN((unsigned long)second->addr, gran);
+		expect_shadow_ro(test, u1, true, &pfn1);
+		expect_shadow_ro(test, u2, true, &pfn2);
+		KUNIT_EXPECT_NE(test, pfn1, pfn2);
+
+		if (free_first) {
+			free_vm_area(first);
+			vm_unmap_aliases();
+			expect_shadow_ro(test, u2, true, &surv_pfn);
+			KUNIT_EXPECT_EQ(test, surv_pfn, pfn2);
+			KUNIT_EXPECT_TRUE(test, kasan_check_read(second->addr, 1));
+			KUNIT_EXPECT_TRUE(test, kasan_check_read((void *)u2, 1));
+			free_vm_area(second);
+		} else {
+			free_vm_area(second);
+			vm_unmap_aliases();
+			expect_shadow_ro(test, u1, true, &surv_pfn);
+			KUNIT_EXPECT_EQ(test, surv_pfn, pfn1);
+			KUNIT_EXPECT_TRUE(test, kasan_check_read(first->addr, 1));
+			KUNIT_EXPECT_TRUE(test, kasan_check_read((void *)u1, 1));
+			free_vm_area(first);
+		}
+		vm_unmap_aliases();
+	}
+}
+
+static void vmalloc_kasan_shared_shadow_lifecycle(struct kunit *test)
+{
+	const unsigned long gran = KASAN_MEMORY_PER_SHADOW_PAGE;
+	struct vm_struct *areas[4];
+	struct page *pages[4];
+	unsigned long pfns[4];
+	int i, j;
+
+	if (cpu_dcache_is_aliasing())
+		kunit_skip(test, "Shared shadow disabled on aliasing D-cache");
+
+	/* Batched multi-reservation purge releases every owner and mapping ref. */
+	for (i = 0; i < ARRAY_SIZE(areas); i++) {
+		unsigned long interior;
+
+		areas[i] = get_vm_area(3 * gran, VM_SPARSE);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, areas[i]);
+		interior = ALIGN((unsigned long)areas[i]->addr, gran);
+		expect_shadow_ro(test, interior, true, &pfns[i]);
+		for (j = 0; j < i; j++)
+			KUNIT_EXPECT_NE(test, pfns[i], pfns[j]);
+		pages[i] = pfn_to_page(pfns[i]);
+		get_page(pages[i]);
+	}
+	for (i = 0; i < ARRAY_SIZE(areas); i++)
+		free_vm_area(areas[i]);
+	vm_unmap_aliases();
+	for (i = 0; i < ARRAY_SIZE(areas); i++) {
+		KUNIT_EXPECT_EQ(test, page_ref_count(pages[i]), 1);
+		put_page(pages[i]);
+	}
+
+	/* Repeated create/remove/purge cycles release backing pages cleanly. */
+	for (i = 0; i < 8; i++) {
+		struct vm_struct *area;
+		unsigned long u_start, u_end, nr, pfn;
+		struct page *page;
+
+		area = get_vm_area(3 * gran, VM_SPARSE);
+		KUNIT_ASSERT_NOT_ERR_OR_NULL(test, area);
+		u_start = ALIGN((unsigned long)area->addr, gran);
+		u_end = ALIGN_DOWN((unsigned long)area->addr + 3 * gran, gran);
+		nr = (u_end - u_start) / gran;
+		expect_shadow_ro(test, u_start, true, &pfn);
+		page = pfn_to_page(pfn);
+		get_page(page);
+		KUNIT_EXPECT_GE(test, page_ref_count(page), (int)(nr + 2));
+		free_vm_area(area);
+		vm_unmap_aliases();
+		KUNIT_EXPECT_EQ(test, page_ref_count(page), 1);
+		put_page(page);
+	}
+}
+#endif /* !MODULE && CONFIG_KASAN_GENERIC && CONFIG_KASAN_VMALLOC && !CONFIG_UML */
+
 static void vmap_tags(struct kunit *test)
 {
 	char *p_ptr, *v_ptr;
@@ -2409,6 +2826,13 @@ static struct kunit_case kasan_kunit_test_cases[] = {
 	KUNIT_CASE_SLOW(kasan_atomics),
 	KUNIT_CASE(vmalloc_helpers_tags),
 	KUNIT_CASE(vmalloc_oob),
+#if !defined(MODULE) && defined(CONFIG_KASAN_GENERIC) && \
+	defined(CONFIG_KASAN_VMALLOC) && !defined(CONFIG_UML)
+	KUNIT_CASE(vmalloc_kasan_shared_shadow_layout),
+	KUNIT_CASE(vmalloc_kasan_shared_shadow_poisoning),
+	KUNIT_CASE(vmalloc_kasan_shared_shadow_neighbors),
+	KUNIT_CASE(vmalloc_kasan_shared_shadow_lifecycle),
+#endif
 	KUNIT_CASE(vmap_tags),
 	KUNIT_CASE(vm_map_ram_tags),
 	KUNIT_CASE(match_all_not_assigned),

-- 
2.56.1



