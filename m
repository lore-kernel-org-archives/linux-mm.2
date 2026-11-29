Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42488606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 02:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kDMY1FPe
Received: by kanga.kvack.org (Postfix)
	id 4CC706B05B0; Sat, 28 Nov 2026 21:47:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A3586B05B1; Sat, 28 Nov 2026 21:47:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BCED6B05B2; Sat, 28 Nov 2026 21:47:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C13106B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:47:33 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3CE2AA8487
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:47:33 +0000 (UTC)
X-FDA: 85486620786.27.72617DF
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by imf10.hostedemail.com (Postfix) with ESMTP id 8B666C0005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:47:31 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kDMY1FPe;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf10.hostedemail.com: domain of 3QZILawwKCPItbYhqYhfcUhaaiiafY.Wigfchor-ggepUWe.ila@flex--zhenwenliang.bounces.google.com designates 209.85.210.198 as permitted sender) smtp.mailfrom=3QZILawwKCPItbYhqYhfcUhaaiiafY.Wigfchor-ggepUWe.ila@flex--zhenwenliang.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795920451;
	b=T7iQ8VxtutdrS4ZYUgOa120Wfm36WO+D+0eZsZwu02oPSy2QsGa2MWHhjBZId+dXSfKG7b
	jyK1DvFFSoydcIo46LZid3LnpVL6EFFwtlPhKj48VWSCja8rJ9YkeiF8ajuabsxcgsPX+Z
	A71dQ94pR4T1DnbspB9xIY3J+MH+Xdw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795920451;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=JdKdnrVheIgPHnLi2GYwcT4MET/CLD2vosQ47mi4kT8=;
	b=abuz+nsdOU/4Vy/tTglpvvq74htGB6gCjiTSuqHe3a9FmvJfUYLkIbdicO1jpbKjzslwvm
	8eKZ6Ke5+/skZR5RfTiz3EnTfArgpIulO8VDpZPYGZNYsSc61hKSLrCXlpCGPBGbkZ2ikv
	hciiN2veP73j1l9ryO4UCIX/5HjP+WI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kDMY1FPe;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf10.hostedemail.com: domain of 3QZILawwKCPItbYhqYhfcUhaaiiafY.Wigfchor-ggepUWe.ila@flex--zhenwenliang.bounces.google.com designates 209.85.210.198 as permitted sender) smtp.mailfrom=3QZILawwKCPItbYhqYhfcUhaaiiafY.Wigfchor-ggepUWe.ila@flex--zhenwenliang.bounces.google.com
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b930598cf0so17381970b3a.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795920450; x=1796525250; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JdKdnrVheIgPHnLi2GYwcT4MET/CLD2vosQ47mi4kT8=;
        b=kDMY1FPexqonGf7MbT+Qo4x2NEXt3RaQ4n/hx84Lp1UgVRSRCGeFhaRNBNCBKcUC2C
         jA3ZzyQPTnfEiL37nKbErtH0xwlxMZ67AIPnGKHqdR6HhatmkTW7RiaRIZaS3Cr+mqmb
         bmVdM7JhH42mT2Cj3TICZWFfDZmMqcqz1wThwXoWiyD7I9Ldqh/578tmG74yQoBweCJx
         XoJeAUMYw49nKPzoFMGmCPwvdIHsypmyEBOydshhwgcWdytZnduO9nSLVkBrv/QDcFEI
         dasejIp1BrQLP7+VW2ba1ddaE3xOgX7OBhnTaBCwhGik9gdu45xbfl6znlWZuX70ZCPv
         XFYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920450; x=1796525250;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdKdnrVheIgPHnLi2GYwcT4MET/CLD2vosQ47mi4kT8=;
        b=uLZMB77ti5lWGjvb8H+wN50q5eJng9oi5Rs43cLAPyRZDmpq5VQ4LQZm0OcU/TIzOc
         f6nn7OGU2+Z3KEtbR+3GOwdZLwL9ATuVaMSvoAbnlLKVd+YqfrwyVXzoD2qycnLrh+pD
         kn+cHO3HDeE0wfD96X4z1mGD/VENmJg+vIxlZzBqcrfGaiwaMbZqhJ0o98/vhG4zLO7l
         UbO8RrLaTvLXAZExUsqZif9OhtHyEZ+wqVPbBjie8HyA2H044C3zU2D7MN6CiDRCxdEF
         YMmRKKsYIWGuTXQfA+Olq2HBGdBJuDvaeGfChZB5X6dVcWtbo6gY55RVGQDWb5GNVcN7
         sswQ==
X-Forwarded-Encrypted: i=1; AL+hErG1sBz7mm5eptO9s1Aa5n9PNzIAvxTt+HRqXl4zrqDSPBEQfRC2z/6HC7dxa2Lv7sO6MUAmb2RIoQ==@kvack.org
X-Gm-Message-State: APuU4Z8QldiJ5LkzQvsJHLElziU+4zUnZ+xbCg9Xkd/k5KDscrc7h7cW
	dhyAND2x5m32WiRDUGNXXXB2doIoi/7DSpoWk/0tLU+OQUCLaWHO/1aG/ry50juPQUcjW83kiCJ
	9KLl2YdKg2UJcLVsnHrZTe4rpvJV7oA==
X-Received: from pfhp21.prod.google.com ([2002:a05:6a00:a15:b0:891:599f:afaf])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:aa7:9312:0:b0:8b1:e8dc:c8a1 with SMTP id d2e1a72fcca58-8c87bcbd110mr30737883b3a.22.1795920449628;
 Sat, 28 Nov 2026 18:47:29 -0800 (PST)
Date: Sun, 29 Nov 2026 02:47:28 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129024728.282267-1-zhenwenliang@google.com>
Subject: [PATCH] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the
 huge_zero_folio load
From: Zhenwen Liang <zhenwenliang@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	Lorenzo Stoakes <ljs@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 8B666C0005
X-Stat-Signature: xyuntddxia3cqnifumos7itgt7synccq
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795920451-525225
X-HE-Meta: U2FsdGVkX18syNXaxS8hWnwrSXmw1vfHwM4yv3KMfx0Cqt5lM39fJVKOoI8w9mp18ecwAnX5liDWgGMSWIVKOMwLlWxXYGJ1y/6a8JEFXuPlPK98p5cglnZk5NfxPOkiQrVo46RCwBwxiXeFcrhvp9ThjqHACoAURvq7SPWpVDYOhhjX8YpUXh4Azkk9QqwGe158J/ag0/0hve2iKgG19xqriiNKL42bW2y/ld3lfhmKJjGS6ztoQ02c/YmmPVugnFEBvr1FHEiz7TBHRxlzyVuM9h43cXVkEWiqJnivoOrLBFw0UmhfSryeI1QP9M24V6mU4r/VWKXNdTPUqb+aQDPmKWUI1Pqfqg0YHT1BfaypfqyFAcVnvf2YKM8fN5e++4kUGA5IYhPPTdd4M6jykgO01IU85YPNHfuvf+p1pRdNUOnuBoFGj3i3xcS9lMSbRfqjYKkp8auRBSXHaQw+S8wFZbPiYyiMCnyizf3Yg6cAN0jZKiZJ1PG6sYMXyL7phTKdGRHNpRaIRpZ2c+/y71+0ZDpbAbEm4c4JWPn/KFvi0gZSz3gybss/ysZgoou79EC2m6NRpps4l5SXSrSgOJ/B3Y90CWE8pDpHzsihZ6zvcbANiVfmcly5PzGH9jXF4ebk/7fkc9kqWy917Aezw0kgPsEOStvM0qOYS7UqZc4r4CCdgX82ntPpX9kQqEJfzA8WOySYVOYjz75bnAvjPRG3kfnHdSbErNQc9xOONGgd17Rt5jMmUVWF+PCpBG0jUqoZPDcO/y4sLF8TTQY2feK5UYVwGu7/SL8HXNfC0/BU7iTvM0ETmBfILTcsjPso9YQ63w3WLC7B8bCUZyKzdrmaCJ5fRqf5rxw3g0uFnI2KEMW+Ob9GeOLl8uIYVUYThKYr3H0HGRN5QZEoWwIf4/7/uc0npzlbNR+42cSYgZrfMT9LJqBYV7anYXwmpdJ355TJcHM7TtUKhGHpd8h
 xjpAzIx0
 9bSPmO/S8tww7qMyFkH5ZIWI2rpfFEt7r/32Ehrc0h5EdoW7JOkqYBIi3PahDwcZOA/+x7QIFGX1ayfvLeBLfmkDYaud38D1WNf4+rEDusZms7cMshdkyHC/yyVQ/DaMpYnY/N7Mlj6eNDJH0s0ssb6NOqRbH0vUZI/rJI8jJhp+oFf8gwmen/Bq6IYaKORkfW6viMuSP4Kaf3H+faPoZ60bPACss2jEY2Zifg/dC1Jvtci5FV45EZ7zC5/4/qC7UBXZwHIg2V3odIi29UtN6b95yfOxHc3kbwVKkEQc3s3bwYsw88zxGerd5gZZ09p9KrGgnDUsL4+aaqU7pk8Pyd++qZGLlnWfeuSqLxWkd8ymTXcBt3POM6BNW7QvkVkwSHvmVcvzg+uae7ia9UU3QRJh2wl1pDqSvCEpKjBjVwOlpRNoFSfbQm9CxnBVHQCNbqia5J/GMbnfi9YGzKUViSPUqki3RfHSrkPexv7OO4aHOJvEA7j6rhbP7zCwXeBUz7SeUkm/bslZQb4oPGm4sW1MQ5omNR9YYvGYXpyvHhdBb/wN2wmYKDuSEcpHIbB/ag+0J/h5fC3jmFVbtqy9d5Qz08qU9ERwYokCBFKllDrUyPjb1/0TSeVVe0Ae05dYmRWrfZbjlyibyl5FE2CVGqrsdcbYKvUerUBV1jTGiLFE5HaJ+odPw8sMgaHFxmzfaBXWnEMgH0xtnfhAJQybkcHAJsJMLENM29Fm4ES6yWjh70zIJlQP3nE0lAK9eOgJykQsVYEUzw25l3ZCp4dmrTr8S5oYOd03Pm5hcTDLABWExT3a26Im02oPnoxlFVDurClxTgl5BRYuPdV4torK7qnNt0EzXG3g1qTUgvM9T3joJEmfqHdeQJ97mGAv1oV5klLT5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio()
returns READ_ONCE(huge_zero_folio) directly if MMF_HUGE_ZERO_FOLIO is
already set in mm->flags. The flag test is a plain test_bit(), so the
flag load and the huge_zero_folio load are ordered only by a control
dependency, and a control dependency does not order a later load
(Documentation/memory-barriers.txt: "A load-load control dependency
requires a full read memory barrier").

The flag is set by mm_get_huge_zero_folio() on another thread of the
same mm: get_huge_zero_folio() stores huge_zero_folio, and the fully
ordered mm_flags_test_and_set() then sets MMF_HUGE_ZERO_FOLIO. A reader
can see the flag set and still load the old value of huge_zero_folio,
NULL, if the folio has just been allocated. do_huge_pmd_anonymous_page()
then counts THP_FAULT_FALLBACK and returns VM_FAULT_FALLBACK: the fault
falls back to a normal page; only statistics are affected.

The window exists only if, on the reader's fault path,
khugepaged_enter_vma() does not perform its fully ordered test-and-set
of MMF_VM_HUGEPAGE on mm->flags after the writer has set
MMF_HUGE_ZERO_FOLIO (for example because MMF_VM_HUGEPAGE is already
set); such a test-and-set would order the two loads.

Commit 33192a26cdde ("mm/huge_memory: fix huge_zero_pfn race") fixed
the writer side of the refcount fast path, pairing atomic_set_release()
of huge_zero_refcount with atomic_inc_not_zero(). This patch fixes the
reader side of the per-mm flag fast path: add smp_rmb() between the
flag test and the huge_zero_folio load, paired with the full barrier of
mm_flags_test_and_set(). An acquire variant of mm_flags_test() would
also work; this keeps the change local.

The outcome is allowed by the Linux kernel memory model for a litmus
test derived from the code, and by the AArch64 and PPC models for a
litmus test of the pattern. With smp_rmb() between the flag test and the
huge_zero_folio load, herd7 forbids it in the pattern tests (AArch64 and
PPC models).

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Compile-tested with clang on arm64 and x86-64 with W=1, and checked that
dmb ishld is emitted between the two loads in arm64 object code; not
runtime-tested.

Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
Cc: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 mm/huge_memory.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 75e8641bf9ff..c31fc1c7d01e 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -395,8 +395,11 @@ static void __init huge_zero_shrinker_exit(void)
 
 struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
 {
-	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
+	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm)) {
+		/* Paired with the full barrier of mm_flags_test_and_set(). */
+		smp_rmb();
 		return READ_ONCE(huge_zero_folio);
+	}
 
 	if (!get_huge_zero_folio())
 		return NULL;
-- 
2.56.1.839.g22a8290db9-goog


