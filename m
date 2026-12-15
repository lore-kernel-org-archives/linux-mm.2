Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21A91606A337
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zsLNeJa1
Received: by kanga.kvack.org (Postfix)
	id 3B62D6B05B1; Tue, 15 Dec 2026 09:20:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 392416B05B2; Tue, 15 Dec 2026 09:20:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A39E6B05BA; Tue, 15 Dec 2026 09:20:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 03DC16B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:20:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7EF44140639
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:20:25 +0000 (UTC)
X-FDA: 85546427610.14.A6DBAC2
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	by imf16.hostedemail.com (Postfix) with ESMTP id 996C7180008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:20:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zsLNeJa1;
	spf=pass (imf16.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.210.175 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797344423;
	b=mluBVc5sxZlp+C0TOxH7T/xqme15mB3RyS2e9o2M5I7TVlaVXj1HnngSplYEdCirroocgD
	R3opkj8bMWDVXhfehj/dlKoNnY+26+W0QddtoLl0KCdmy9a5N3B0eG/74nzTAsyv4fjpfL
	rS9d2hDw7uNjKtSZglzARpSSab7e7zw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797344423;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=4Qf+hP8VVbJcok98KdDOif9cAt6MUBhH468/IX9R+0g=;
	b=qrnu7clzQXZKuQCxu5ClssxtaDwu9o+YmuajYPjwgfviRMYuyb2YNz5/48udVyCyXhpeQS
	dJAr/ueImsJIrB80Z1lssb4/+JIdC9obOg4tQHv5CrY/cna+aaG8B8fbicvGDn3DNo4CZ0
	tk/jLEOwfy44ZhRiWl4gL5oZU7wFoO8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zsLNeJa1;
	spf=pass (imf16.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.210.175 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso702011b3a.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344422; x=1797949222; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Qf+hP8VVbJcok98KdDOif9cAt6MUBhH468/IX9R+0g=;
        b=zsLNeJa1lBdaa1jQjh0vnu8WkZIIOzNV3jnrOSS5S6ZREhsD1cQWerX4gSVAN5qW9d
         8dZx3ngEkqpkpw1X5VCR4YKRg72a2YvBFA7KH4ARgvLJB3DQFpQjtyGhzZKDO+RPjkcZ
         LnUW+mzd80DtHECscTVi3sm2OsWBySDH2IhyEx6SNkVacCu7kRaZBqKFdkhe1Fy50oQ4
         5UuOigllCiTQzntRMNI1LkNl9NVFY/ZOgeMtdcuWFw+yWkc/4KhDEORtrodl5U5VC2ie
         rOBOrq5+VDLW6Hrwdi1GfBf4sWECl2lka29yjeD9PSRDqTypKHaRF8UMKtRQ5ZNYM6IM
         /aVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344422; x=1797949222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Qf+hP8VVbJcok98KdDOif9cAt6MUBhH468/IX9R+0g=;
        b=2zWoSalgwhD0VV2Mn7NZol9LCBeOVGfKBg1JXwgV3BSlxxM7jHcfGsQhAb9B1MBtpI
         V6TBPBoJFKn2rpmu3toU6c4iaUSsXZOAtk1B7XYb8WhuSJEWHwM/HMARgdEbnd0JOQIN
         SReS8AuoFC5pOPmPWKc6ohTFbfOVPHd+/sTN8XqJA4z0OH7fLifq1+2Y/IPnJ7YjesOo
         CFjE1X06i6bIdhaDnqy2Ff+K1WLD0Fqv587X02p7qb0xWOa0fNF9iij3WdvbiannY4y/
         WcmW3cM7W9aL/v8WxBKdCf3603c2xemmdQfcxQLIdypQRfDqSPPwlnKZPm1NlSMYwEfh
         fmsw==
X-Forwarded-Encrypted: i=1; AL+hErEQskvfNmpadB9dQQ6Wy8lv1wNrZwEz01JCg4KJ7yl16Zdz+XJGwvDa90U2PX7Eiy3/xLyA0V6wBg==@kvack.org
X-Gm-Message-State: AB4q+uEbbgtyFIBp3TviEHyjDSfHm+yyj3YCLnxVLjn+sjQvM1k+1ElR
	QjMpby6W7xZIzRV2h0uiTiElVcT/d9d8/l47R7917vKt3ZHeLjhBS/a8
X-Gm-Gg: AZFdTZflGQ6umUfiJeEBapbhHacSJjzFb2wHQ6JF4FVskcu2jb5Fl824PMepTjvCYh4
	nq6tt1bbzrUwcnJlF80E/kx/1tS39QBmhTFx1TpIi86Xremm4uD9jb3ZfPIxTCizwTFNjQStI/I
	SmQqQKSR0WqQgUvSf+WwFzl34mA4gUqZ/lAnyk5ve7ZtrCoshP3vTTJEgJJnCEs3reSVKsFL1af
	aDs7iOk14UbTTAue5BmZS+gWUcV3a7WB7J7lMZAyxdKpqOypyFrkxNujs+/+b/OI46+LziZCgTg
	EOOg54QlgwpEjztUltLk37XHjvrg2x1XwazwCVRy8bcLpi18F837rWIw5wxgpVJkjesos+UM2pq
	EHizo+SuRHPNHKh5limk44O9ZGPR/r5mEsZ96L+MO8HwVVuKePaa0YdWq/NlWiO0dBWpuX9DjdH
	RpMcGdN60+NZGOudc7Pr8EoxFAcKBblc58Rb2SrGNOpPWrHq772wanHKTRcRfxKrLqxEFECQb3c
	RMQGATBbPpgunky0RkolEt8smyB9f7Nr+xpoPEyFujO3R4+nFvXF8FX8SdhYLINH3arLBs/RyCB
	o1sDG/gfHVxOxxmW0IGEHTfuFIGzVvIxyVA1CnjkTZ+QvZl7T58=
X-Received: by 2002:a17:90b:3ec8:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b931cfded8mr1502508a91.28.1797344422039;
        Tue, 15 Dec 2026 06:20:22 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:1d1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm4473302a91.15.2026.12.15.06.20.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 06:20:21 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
	Keenan Dong <keenanat2000@gmail.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-mm@kvack.org,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] mm/gup: check write access in memfd_pin_folios()
Date: Tue, 15 Dec 2026 22:20:06 +0800
Message-ID: <20261215142008.23424-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: rcacbjw3nq5zsocwqnhd79cb1yjkqs64
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 996C7180008
X-Rspamd-Server: rspam01
X-HE-Tag: 1797344423-37201
X-HE-Meta: U2FsdGVkX19K7YAR8f4Ik67BbsmG1XxuZsHY1c4cIp2CZjr7tXrfghldRUwBB7XmENU/Qw1CZPRQmlo2EHwm8HonMGDEq/z7ZT+JksoYh/VUnJo7vi8yKoG4huGe3yg5PfHYzwgV8h/bDaK1TIg+agcdbNWWZH5XZUkFReUjz2nyHAdkb7Il57zeirL5wcsj7CxlUkiuZyMTD8GWrBfRryMUv1w8FA5pqJCVda/A2ZcwNSF991IcKXpgMWdMHEvFbHDLvdK5FNznoN2oLsQ7kRAzsbNoSAPvxAdrDlYs9DtL30jGEXjUWG2AhygeoBK4ngvoJIdKCLaXQ9nwto74MiREOiRVIOUFs8lGJ911D2U4Y8rGZY+vXXFmXKeJ7vkC66bkcfUTkAyZwC7U1mFK7rQIDvzkKtIGvwxq8TO/mvz3pAuP7UXasB4AZTbUCEtcS8mcnUdihUss1NrkjCaAIeOWFHLzlKxecVRbcPZNfjL8UTc3E+azcE1KgX6rREi7j348c+LjrPTpxZMUGSs+6q42yAG4FuEBMN2ZQ0z9iCuVLwfQ6134PHypnCvUdbxusEfsRUOs/7wA9UZ/gxlk6IvQO+bngcmHb4pfYd/Lz5enjyDIDh6lUVwU0MHUyaqBqCf3OnPmWGJqB+/A9IodmP3nY73l40f9lZgyW7BFk5pb1EpYmVR5t/+W8Y1PJRf4UhGTqLBGSVjBkgctTX9yBgOfrkd69VPZ9mzEWunPFQG0dyURFd7bpkN8HbustYVjqmtV+NtXoG1kQm48n/0ebXXzYS4cd6wrZ3F+gedTZTvgIQKJFUYckfTHvLhdvtD36iOQaicDFuDjCK38z0nlFu4oriiuImXK6D9+xn2ilGCztPjrL0XW6kOhaY1IuPe89Up0Tz1hS0jGtnGgMSI3TEmEy+z43tu2Xw/oPPAk4oQ2sFXNF7o88V8aWNntoZ9jhoarskg/L/ApJPITCUn
 wpdgVksL
 9VoQdqnTurAFozut1p/4C8CEo+Er+2+IpQw0u0AMSbtjif4OsfyxA+6Bw3ld6H8meN3g4s1EP5nfn9c0zM56ylmr2zNzyXZrGsZXl5EJg3+NZGlhZjglrqaGFOqx7xZYykQPdtPadzso0nxHa+IJpZb1PfteGJmBF4dl8kLogw97qK153Z5QODK8J31eGdVFyjpFG1rjWB11ec6Nf32XmA8Rqdodo4B5fBg4691Bc20+kMb/QSOceum9cwMnnRM1IYYTpgi06fpJlC+tUIS3M+GSfRXVwpG+2fKNM1t/ptQubfD3XI7h4cB67ZTP/ZaSdtpZeIV8bTB/gzvob1qSVecBPHqc6VfT1etkbBt38eJ0z5XURzBS7GL6PPMREI1JzdwkMrZCHfzEvWiw+eaefP2mZCFPK0qqRqtnqdpFbPgRO+aChNt5Ul270MIgLxUobkPIXuVDOxrSOev+08Vn3QghGn2H1trIM0IpRov/S3OaX87hcVQ/wSqeALLj0mJ7n9RxBWLTK2ye+SQZ4fqZptSqUOFuTLo02UgBBMMPVOCfjtBPrASfHUHFihsiiFgWa9OXWdgRJ06YnrqAa253HScLMBB+LI3gurQyJSt179RxgNwBtLb++Z0gSXlPiqTFLiEkqFUWLHAKi1XYedaYaqGO+xy6zPSj4FvlQ/bmzNOOVByRblF/Z3H3VIHQvQOT2ENT+iwRMGT7X/SeQauT4NiMW1NKLiN4MQqo/pLIGXOtVD8c65XsQya0VJuMvA5hD1AfOmTl7XvRhHqbxU+anTEja2w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_pin_folios() pins the folios of a shmem or hugetlbfs file, but does not
know whether its caller is going to write to them. udmabuf does, and so does
iommufd for a writable IOMMU_IOAS_MAP_FILE. Neither of them checks that the
file is open for writing, and iommufd does not check the write seals.

Add a flag, MEMFD_PIN_WRITE, for callers that write. With it, the rules of a
new shared writable mapping apply: the call fails with EACCES if the file is
not open for writing, and with EPERM if it is sealed against writing.

Raising i_mmap_writable during the call keeps F_SEAL_WRITE from being added
before the folios are pinned. After that, memfd_add_seals() sees the pins.

Both users now refuse a file that is open read-only. iommufd still accepts
one for a mapping that is only readable.

memfd_luo_preserve_folios() does not call memfd_pin_folios(). It takes its
own references to hand the contents to the next kernel, and nothing writes
to the file through them.

Yiming Qian and Keenan Dong reported this for iommufd and sent a fix there.
In that thread Jason Gunthorpe asked for the check to be in
memfd_pin_folios(), and David Hildenbrand suggested a flag for it.

The udmabuf part was found with the AI coding assistant Claude. Claude was
also used to write the patch and this text.

Fixes: fbb0de795078 ("Add udmabuf misc device")
Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
Reported-by: Yiming Qian <yimingqian591@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Reported-by: Keenan Dong <keenanat2000@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
Suggested-by: David Hildenbrand <david@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
v2:
- memfd_pin_flags_t, a __bitwise type for the flag (David)
- the comment on MEMFD_PIN_WRITE says "may be written to" (David)
- the checks are in memfd_pin_writable(); the pinning code is unchanged,
  renamed to __memfd_pin_folios(), and memfd_pin_folios() wraps it. The
  kernel-doc moves down to the wrapper (David)
- the commit message says why memfd_luo needs no change (David)
- v1: https://lore.kernel.org/all/20261213005548.9685-1-dingf3ng@gmail.com/

Based on next-20261211. Tested in QEMU with the udmabuf and iommufd
selftests. With the selftests as they are, the results are the same with and
without the patch: udmabuf passes tests 1 to 5 and then stops in the hugetlb
test, and iommufd passes 236 tests, including all that map a file, and fails
5 (area_auto_iova in four variants and reserved_overflow).

I also have tests, which I can send to the maintainers privately. A read-only
file is refused with EACCES by udmabuf and, for a writable mapping, by
iommufd; iommufd still maps it readable. iommufd refuses a file with
F_SEAL_FUTURE_WRITE or F_SEAL_WRITE with EPERM for a writable mapping and maps
it readable, and F_SEAL_WRITE fails with EBUSY while a writable mapping pins
the file. All pass with the patch; without it, the read-only cases fail.

The check runs when the folios are pinned. From reading the code, an
IOMMU_IOAS_MAP_FILE on an IOAS without a domain still succeeds for a
read-only file, and the error comes when a domain is attached. If you prefer
the error in the ioctl, iommufd needs a check of its own as well.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different patch there.

 drivers/dma-buf/udmabuf.c     |  3 +-
 drivers/iommu/iommufd/pages.c |  6 ++-
 include/linux/mm.h            |  8 ++-
 mm/gup.c                      | 98 ++++++++++++++++++++++++-----------
 4 files changed, 83 insertions(+), 32 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index 0189374..b77ad3c 100644
--- a/drivers/dma-buf/udmabuf.c
+++ b/drivers/dma-buf/udmabuf.c
@@ -320,7 +320,8 @@ static long udmabuf_pin_folios(struct udmabuf *ubuf, struct file *memfd,
 
 	pgcnt = size >> PAGE_SHIFT;
 	end = start + (pgcnt << PAGE_SHIFT) - 1;
-	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff);
+	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff,
+				     MEMFD_PIN_WRITE);
 	if (nr_folios <= 0)
 		return nr_folios ? nr_folios : -EINVAL;
 
diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index 7187a3f..dff0f04 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -836,6 +836,10 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	struct page **upages = user->upages;
 	unsigned long end = start + (npages << PAGE_SHIFT) - 1;
 	long nfolios = user->ufolios_len / sizeof(*user->ufolios);
+	memfd_pin_flags_t flags = 0;
+
+	if (user->gup_flags & FOLL_WRITE)
+		flags |= MEMFD_PIN_WRITE;
 
 	/*
 	 * todo: memfd_pin_folios should return the last pinned offset so
@@ -843,7 +847,7 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	 * if upages == NULL.
 	 */
 	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
-				   nfolios, &offset);
+				   nfolios, &offset, flags);
 	if (nfolios <= 0)
 		return nfolios;
 
diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c9519..c719aa3 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3637,9 +3637,15 @@ long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
 long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
+
+typedef unsigned int __bitwise memfd_pin_flags_t;
+
+/* The pinned folios may be written to. */
+#define MEMFD_PIN_WRITE		((__force memfd_pin_flags_t)(1 << 0))
+
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset);
+		      pgoff_t *offset, memfd_pin_flags_t flags);
 bool file_is_memfd_compatible(struct file *file);
 int folio_add_pins(struct folio *folio, unsigned int pins);
 
diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..1b98aa9 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3598,35 +3598,9 @@ bool file_is_memfd_compatible(struct file *file)
 }
 EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
 
-/**
- * memfd_pin_folios() - pin folios associated with a memfd
- * @memfd:      the memfd whose folios are to be pinned
- * @start:      the first memfd offset
- * @end:        the last memfd offset (inclusive)
- * @folios:     array that receives pointers to the folios pinned
- * @max_folios: maximum number of entries in @folios
- * @offset:     the offset into the first folio
- *
- * Attempt to pin folios associated with a memfd in the contiguous range
- * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
- * the folios can either be found in the page cache or need to be allocated
- * if necessary. Once the folios are located, they are all pinned via
- * FOLL_PIN and @offset is populatedwith the offset into the first folio.
- * And, eventually, these pinned folios must be released either using
- * unpin_folios() or unpin_folio().
- *
- * It must be noted that the folios may be pinned for an indefinite amount
- * of time. And, in most cases, the duration of time they may stay pinned
- * would be controlled by the userspace. This behavior is effectively the
- * same as using FOLL_LONGTERM with other GUP APIs.
- *
- * Returns number of folios pinned, which could be less than @max_folios
- * as it depends on the folio sizes that cover the range [start, end].
- * If no folios were pinned, it returns -errno.
- */
-long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
-		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset)
+static long __memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
+			       struct folio **folios, unsigned int max_folios,
+			       pgoff_t *offset)
 {
 	unsigned int flags, nr_folios, nr_found;
 	unsigned int i, pgshift = PAGE_SHIFT;
@@ -3753,6 +3727,72 @@ err:
 
 	return ret;
 }
+
+/*
+ * Checks what a new shared writable mapping of @memfd would check. On success,
+ * i_mmap_writable is raised, so F_SEAL_WRITE cannot be added until the caller
+ * lowers it with mapping_unmap_writable(). Once the folios are pinned,
+ * memfd_add_seals() waits for the pins instead.
+ */
+static int memfd_pin_writable(struct file *memfd)
+{
+	int seals = memfd_get_seals(memfd);
+
+	if (!(memfd->f_mode & FMODE_WRITE))
+		return -EACCES;
+	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+		return -EPERM;
+	return mapping_map_writable(memfd->f_mapping);
+}
+
+/**
+ * memfd_pin_folios() - pin folios associated with a memfd
+ * @memfd:      the memfd whose folios are to be pinned
+ * @start:      the first memfd offset
+ * @end:        the last memfd offset (inclusive)
+ * @folios:     array that receives pointers to the folios pinned
+ * @max_folios: maximum number of entries in @folios
+ * @offset:     the offset into the first folio
+ * @flags:      MEMFD_PIN_WRITE if the folios may be written to, or 0
+ *
+ * Attempt to pin folios associated with a memfd in the contiguous range
+ * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
+ * the folios can either be found in the page cache or need to be allocated
+ * if necessary. Once the folios are located, they are all pinned via
+ * FOLL_PIN and @offset is populatedwith the offset into the first folio.
+ * And, eventually, these pinned folios must be released either using
+ * unpin_folios() or unpin_folio().
+ *
+ * It must be noted that the folios may be pinned for an indefinite amount
+ * of time. And, in most cases, the duration of time they may stay pinned
+ * would be controlled by the userspace. This behavior is effectively the
+ * same as using FOLL_LONGTERM with other GUP APIs.
+ *
+ * With MEMFD_PIN_WRITE, the rules of a new shared writable mapping apply:
+ * @memfd must be open for writing (-EACCES) and must not be sealed against
+ * writing (-EPERM).
+ *
+ * Returns number of folios pinned, which could be less than @max_folios
+ * as it depends on the folio sizes that cover the range [start, end].
+ * If no folios were pinned, it returns -errno.
+ */
+long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
+		      struct folio **folios, unsigned int max_folios,
+		      pgoff_t *offset, memfd_pin_flags_t flags)
+{
+	long ret;
+
+	if (!(flags & MEMFD_PIN_WRITE))
+		return __memfd_pin_folios(memfd, start, end, folios, max_folios,
+					  offset);
+
+	ret = memfd_pin_writable(memfd);
+	if (ret)
+		return ret;
+	ret = __memfd_pin_folios(memfd, start, end, folios, max_folios, offset);
+	mapping_unmap_writable(memfd->f_mapping);
+	return ret;
+}
 EXPORT_SYMBOL_GPL(memfd_pin_folios);
 
 /**
-- 
2.56.1


