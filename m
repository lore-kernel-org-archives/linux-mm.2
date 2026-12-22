Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1B25606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 14:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yIklM7g1
Received: by kanga.kvack.org (Postfix)
	id DBF046B05B4; Tue, 22 Dec 2026 09:37:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D49416B05B5; Tue, 22 Dec 2026 09:37:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C37006B05B6; Tue, 22 Dec 2026 09:37:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 63A886B05B4
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:37:30 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CE365A02D3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:37:29 +0000 (UTC)
X-FDA: 85571872218.01.73A9332
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	by imf31.hostedemail.com (Postfix) with ESMTP id 11A1F20012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:37:27 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yIklM7g1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of tom.fw8687@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=tom.fw8687@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797950248;
	b=R+JBArwT2OSetGJGcP0+zlEJHk14Nc+b6mDYMJBgdR78VnhNFdUFcOAdGpVYjWvKfxsQsC
	AsSwvJZL4JrsV7fRtXkEMrVhOQpV2TQDbqzJgfX04+RkEadAP3Oa8TfSYRFmqZIdaoVqBX
	eFtAUFg5xE+8Q6kn7OHr3WiyK9P/Ork=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797950248;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eaejq0P9GaeNCH5/e7VnxywI2UdFciIJoK+kLu8xNKs=;
	b=g3VQ31aXCQk9e+a3SxFoHf/l3k7vZiSoBPSC3E3Uo4Azg5qRiLmg5KcRHzrPFl6ynrITj3
	rUSZ7ADUTZALDwIsiI0y4y/TzDqX2ChPfTGRf1MQ6hil3df4mEkuXTGYpAfIWzCQ4KC5Mo
	YhLs9W9jWCxd0hVA1W2HE2wcWhcw83M=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yIklM7g1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of tom.fw8687@gmail.com designates 74.125.82.179 as permitted sender) smtp.mailfrom=tom.fw8687@gmail.com
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d03109f4cso782054eec.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950247; x=1798555047; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaejq0P9GaeNCH5/e7VnxywI2UdFciIJoK+kLu8xNKs=;
        b=yIklM7g1y0eRmCETc1ttQm0FV+VwEj2mbiETtrH6L7fZNXQQLTJ+qZuPMWW1FW0zMo
         pNtZG6pxI2WMEmpJb4qS4x44REP1kK6Vft5Ix6i8bywa8ezNllBN0+gINaMFHwPVhfr5
         Gp4PakZaK3PChZLsDjLd2v70JhH6E4MN4D5LnnuVAIRl5h++7395tsn4/myxBYWbhr5O
         k0BOXloXRkf6IKaImHKYd09VpcBwuiq7yziR0l2E1r8lBKvmOBb9JgI1sy9/gZTwvyke
         30UN1HzPxLlLiBnmD4GnjWRyLGzhEvblBG73ZAxuybhGy0IUpHXJ1UsvfL5PPSyMQ+D7
         O9TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950247; x=1798555047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaejq0P9GaeNCH5/e7VnxywI2UdFciIJoK+kLu8xNKs=;
        b=ohDl+l73N6a5axPvOCSyMZNik81Yd5nicwdmaUVV62Nul5Gm51hS8/dSOEEl01OjrL
         996gzT6X4LBqux7Uz0I4J2lSgHt1Wu6lEdCYwZ1S/LrSDyHCE8xVetf1i7dPqsvH0oxs
         EjHGXIf5WgX4E2lquAY5NtFHJOntdp5/tswi+3M7Gqrph/uukI4yD+5Q4dstMN7ZX9Or
         FenZkMsEqJTZn5ElK4Cjztm2RcB4+UvC0fsvMZyfk+UBSuxl/4qMnpRip29GFQ4SJ/FD
         dx9azuSXXv3oqhkT4MhT3d+n28SauE4QeZeg7iTD32cCtlreCLIXcCqrqSMZpmk2uO0j
         KNpg==
X-Forwarded-Encrypted: i=1; AL+hErEMIRSEFQBm6zfK/mhKkj5VNwjBv5rI+c6gDKOfuqqjuKbRwhbvQt8B4QS5k2/4vZcNNaHeCedyVw==@kvack.org
X-Gm-Message-State: AB4q+uHBqxTsPZ52Qmkyxk+IysOUQm7v9Ig5ycxM5X7p1DEA7NCAWp7u
	KKwgEOvA8w7wsAl1t1r8qnDrk38WOZnKtvCOryWsxmQLRT+LnBMCo90G
X-Gm-Gg: AZFdTZf4OLWTDZrUoJ2SaVugKXXf7u1JnkHO4XDdNmq1zqG292Mpg/0uU7z1pa5Dhqq
	ykaKMB4aHNwFs6Pthm6qVYXFCrQ9osgAx6a5RzC68tZqXSUHnFZovUtZQ27sz48eheXaRSderGU
	GpXnyKD5dHVXN7yZ/kDSVknZkVk1Pz+l1ioS0+rZyxBp1oYe6FhBiF9Z1RJtm6YfcpqBnCBRXNq
	tZzjBdcQtxcISQ/VNIoEvgXfJvg5v/5wMip2YDEpuQQmM9WbxWueF19/YOk/VUkxojLnRt6GIc6
	m5c5IST87yII9oUydg9QTjyg2Y78R/WwALt4+v9P+fr1aud4SbHi9RBBuPTl/5fA2829tj5+WER
	65XCXIkL9CYfJQyVtfRPG3YZi16EJCd3ZfC5uqsxwVs/33GojD71JqSaOcj+vJQzUvfhNOr6TxN
	BbiAREiBVivgk5ZoAXTvJu8eQRrIigGC5xbQVmw73BqwctSeSna2oFlwXyM1QuvMEmvahiJ+kW7
	rAbD5FwNRxP7WyPqhJagAeusktp27Oz+xzjw0TJJaWaxNwwJLcIVx7uoPJFE2V3y1GPgKoqkkSk
	8eoAhIaLPW2WonXNROHDat6xWnmcU9S/vYFHpJN4Ij1/y8BuoYVjckTTBA8=
X-Received: by 2002:a05:7300:72c8:b0:386:688:7f25 with SMTP id 5a478bee46e88-38b182df476mr2971352eec.18.1797950246611;
        Tue, 22 Dec 2026 06:37:26 -0800 (PST)
Received: from tom-linux.semidrive.cc ([2407:cdc0:8303:1403::b7fb:32f8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm27590418eec.4.2026.12.22.06.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:37:26 -0800 (PST)
From: tom <tom.fw8687@gmail.com>
To: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Andy Whitcroft <apw@shadowen.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tom <tom.fw8687@gmail.com>
Subject: [PATCH 1/2] mm/hugetlb: fix reservation loss when UFFDIO_COPY races with mmap()
Date: Tue, 22 Dec 2026 22:36:47 +0800
Message-Id: <20261222143648.13115-2-tom.fw8687@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222143648.13115-1-tom.fw8687@gmail.com>
References: <20261222143648.13115-1-tom.fw8687@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: s4wwy4kdkd5dfer5eczx149ywn47qnex
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 11A1F20012
X-HE-Tag: 1797950247-864410
X-HE-Meta: U2FsdGVkX1+6Q4822k7RNXqCIPJB6KuwbtWnM2OzG+CRv2cAhRRaijFN+U++PmysIizXhzPy6PIuWc16ElN83xl6YLF1EGXuiuQ5u8/bjVS9rEMm0b6Swcs6zxPkA1XNF7uTJNLVFfYu+3QX/GQ/KyQu2OuxQBFQH92+QX4IoKUn8WXMkk6xDU3g4OqFRQEkE2vj/h31tnoTbtZeQbFS2tvjXwJotu8oTeM/LWAi8KM3Gpu2vhc9xTR3CGp/pfO2FrVetDc8HH2JRfds4CkwFH7gXdk1WsnpJwFgriHkvWLvc+L9WBnTv8jkccEe4BSJs67PNy9J21U2tn6oQd+eG1gzcJOfxvseSPJBQ8SI0Emvbrf0UFN5qJoVjHZK6rFOyIv1I67QBTVDJXK5TjG7JebuvluWPpZqmCJrbTBRBh3evKLDmP+cRZwB5n0++MxEzaXj9jsVkcCo8WX86cWgENjqSo58d+rO9+efNClA6cfQYolhpkkaZQH5ZrxkI6j3zmX9Fp/ji/teRKfWNigh/oTM6+pDnwqE1P2qStUNqcPs2FV3WmAQUlxXKngPjFa9jZTpjoGZWCKaZVGQKDugXmaKGWdUCt0qK16y0H8l06rwytKScv/F++/MSBWA64QLQNYBGptPd3HDo/L0GtowgCwtc2OlPJy07Iv9ZcKf+/4eP4phJIpcJCJaMlrxYWLe4fB7yAW73DQgiYDVCRd7W6B8Y2kLJVZBHMsiEvGlNOIw+Clw2jy+aRlFuBGcwxtjhPyDxQ6hQVONY4IK7b2ksoxGlUgvdjD3gyZ6TgT47Q6EdoZRFAlRwroaSn8FuqflNabSkGCyxDKKQScFfx70udLvPvH3ocBDZ0EuNfP1myLXyLpGals2tngwAFhTYBOk4EUXC5kvklMwO9htn8zmdiy5MD8EMFKjYmDLxYuN1/53jAejiJDlay6Vl8te98ceq2egpYQkLhSK9lwmFIE
 RLt+SDIv
 gPckNobj9+4Zfsz4ZAxMYGCHfLu63kvA+aRcYJ3BVwn6kb6/yORQt6/n18xUoziORQHOG5Dyy0ifmm3V88PvhRca3zrO2ZOEsGJ+zRApIp9pvuXZ/WpbngAkLxgDfCeGIJXx2G6ArvOJkfc80KXNIcN/roiHaKSdVcV6X4vhGfm1eCfHP4jaBkrP7b6cEigz7mXDht3Rju9Czuz99VskI+1jehv5S2kmIDP7UpVeKv6ughMBvCtm8TBKfvoKjNw7JDB28y72nPK6YmNvkxPzIa+nf6EJTQXU0nAtNrPIOuajh7TYyqXL3xYx5uUFUr413sX+riPxjapjwgda2AX2fn+I6qGfZYTKzImUxkmvG78BBqMf+pKKaEnFVjDA63Y/vnb7lPAlMS3l8SqyQ4gMt4ZglRGIf4SkPdtzMvuv2AeRyN3szagIMiH8E1bQKaFkj2hQjUn/mYHeRZmSAK55/JmjLkN0goEppbxvesglo38StTIfobjs9MBR7Y2KO3NTgDEXANkW3WVrAuFp8Qn66oVn30WZJIF8gykp/o5YGTgpApIKnrpFce0copnKRAvaAuF1OXq99TdlbDmg0pB3cxihgQHvgg60lZu+OM5Y5V1YOGN19XiyRtQl6xxyRX+0gZvteFx8aSTeR+V9gEAwbJU5wYmHDXbNJnBkJ+eTMYLmou6GlYxW42z0iMYjZH6gCJedCQd8WdsXsSV7Nt//alZWozf8u2jed4zakm3KxLvDKa5n2FHx8hloDddfDA0w4u0H6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A shared VM_NORESERVE hugetlb mapping has no reservation of its own.
When UFFDIO_COPY hits a missing page, alloc_hugetlb_folio() inserts the
index into the inode's resv_map without setting HPG_restore_reserve. If
copy_folio_from_user() then fails under the fault mutex,
restore_reserve_on_error() treats the entry as pre-existing and deletes
it, and free_huge_folio() does not touch resv_huge_pages.

hugetlb_reserve_pages() from a concurrent mmap(MAP_SHARED) of the same
file runs under inode_lock() and does not take the fault mutex. It can
lose its reservation for that index in two ways: region_chg() sees the
temporary entry and reserves nothing, or region_add_limited() finds
add < chg and releases the reservation. The deletion above then leaves
the new mapping with neither a folio nor a reservation for the index.
Once unreserved huge pages run out, faulting that index gets SIGBUS.

The -ENOENT fallback is the common way to reach this, so for shared
VM_NORESERVE mappings skip the real allocation in the first round. Go
straight to the temporary folio and let the caller copy outside the
locks. The resv_map is then never modified on this path.

Tested on aarch64 with 2 free hugepages using the reproducer added in
the next patch, 200000 iterations. Without this change it fails:

  # iteration 58: HugePages_Rsvd 0, expected 1
  not ok 1 hugetlb reservation kept across UFFDIO_COPY vs mmap race

With this change it passes in all iterations:

  # reservation kept in all 200000 iterations
  ok 1 hugetlb reservation kept across UFFDIO_COPY vs mmap race

Fixes: c37f9fb11c97 ("hugetlb: allow huge page mappings to be created without reservations")
Signed-off-by: tom <tom.fw8687@gmail.com>
---
 mm/hugetlb.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1247da08a90f..8391d6061a31 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6664,6 +6664,31 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 			goto out;
 		}
 
+		/*
+		 * A shared VM_NORESERVE mapping has no reservation of its own,
+		 * so alloc_hugetlb_folio() adds idx to the inode's resv_map
+		 * without setting HPG_restore_reserve.  hugetlb_reserve_pages()
+		 * from a concurrent mmap() on the same file does not take the
+		 * fault mutex, and may share that entry or have its own
+		 * reservation for idx released by region_add().  Undoing the
+		 * entry in restore_reserve_on_error() would then drop the
+		 * mmap()'s reservation.
+		 *
+		 * The -ENOENT fallback is the common way to hit this, so don't
+		 * allocate a real folio in the first round.  Go straight to the
+		 * temporary folio and let the caller copy outside the locks.
+		 */
+		if (vm_shared && (dst_vma->vm_flags & VM_NORESERVE)) {
+			folio = alloc_hugetlb_folio_vma(h, dst_vma, dst_addr);
+			if (!folio) {
+				ret = -ENOMEM;
+				goto out;
+			}
+			*foliop = folio;
+			ret = -ENOENT;
+			goto out;
+		}
+
 		folio = alloc_hugetlb_folio(dst_vma, dst_addr, false);
 		if (IS_ERR(folio)) {
 			ret = -ENOMEM;
-- 
2.34.1


