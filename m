Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E85AC606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 00:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggh2ZzD3
Received: by kanga.kvack.org (Postfix)
	id E64E26B00EF; Sat, 12 Dec 2026 19:56:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E14806B05B1; Sat, 12 Dec 2026 19:56:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CDC266B05B2; Sat, 12 Dec 2026 19:56:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A274E6B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:56:07 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F068380D60
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:56:06 +0000 (UTC)
X-FDA: 85537143132.10.E9FB7D4
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	by imf23.hostedemail.com (Postfix) with ESMTP id 3FAE7140006
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:56:05 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ggh2ZzD3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.215.178 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797123365;
	b=r/Wgw471jvSmgvvdmvALPjHen7trLndEklFzyOEGuww6ylietXpgUBdoeQ4OhmdXSOmXqp
	5G5atXCPNk/mut1AMSW6CTzQvldGpAQruLqlod/IOaF4XKurZ4+IcdNjZXgBMPtGBrNMQK
	bU924g8hxx/DXxxslUmbO71JTMSuGdg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797123365;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=zsJbjHv8QmFmb3uv91fcryEK4uhSKLPjYNcrAnRb4vU=;
	b=XJ4DAu0TBhf5rwjIQhsjcJn6oAr0LfkoaNQKs4dBc1Xm5sZFT3Q383rjlGuXTTTgQV2r7Z
	ewHyVg3zdd3jzZndNvLGEEPfyLagkR7qN+4iU8cIAEppKCKHh6CJHXlcRrcvNs4E7WB1HA
	oo2JcYEMjeMKGrP3YnUgQymcN7SPugw=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ggh2ZzD3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.215.178 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1babf0ab1so58592a12.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123364; x=1797728164; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zsJbjHv8QmFmb3uv91fcryEK4uhSKLPjYNcrAnRb4vU=;
        b=ggh2ZzD3yzxQmjJ9Ar8NdVuV3cV8Tagb5J8Fhw2H8bnrClG7GvAMCl9LPg3n+fiGpJ
         FmVxi0Ky4eSyz8jYDQn91IzUFQrrtWnhh/XhoDpL4GVC4mbVTZ/5H0pyw4lBLGDcW9el
         JpIxW5zTc6Ul24JDUKDnsEmxTkSXXD0joVeQ0oxBvdmoO6ortyCdjBPsH0oNhZrkalB3
         ZQmx0jhfKQ70XLo09ti8dhoNYbvqKiXwfog4MjPlA6uOQu1qnnA4LmqCl3UIvetk+u+R
         fpT0EOOsMhTO/Se82cxLgj+CuhynGDle+Z5zdE75b34p4PQ8B+tauS46wFg0jtIMqBxA
         qY6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123364; x=1797728164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zsJbjHv8QmFmb3uv91fcryEK4uhSKLPjYNcrAnRb4vU=;
        b=QlHgXbf47TWd0onsXFugUjX1Rvv+0lNAt7+SX0mrUwOmtc/X4lvrbyrTh8J2O/+MJd
         J+iED9tqlqOHC9338ODbCFAeqnFjOLSiCUJ2p9QQcPYGPUR2/29k7180gSnnnnU/AB+b
         odd59POjyHBcl2bT223biWhE/zG1fgF5VzA3+adcWzHK/doeCEGUW9JPQc23m7Z+Tsvt
         wMMz+mSyABiTjWvFfv/MqRQ3QeOyDyD4cIwMMadTBu++zPzZIBdDvzM1P6L/gNiaKJHO
         T4hJnnOevVTS1zUR3YqSPOaD49UmwSXgpcYSezKUMvm8+2VBIHO6KxoS2RrrtIjdmuzh
         9ciA==
X-Forwarded-Encrypted: i=1; AL+hErFSdbtRgdPvhc2oYR/qItdWuh5EaWTEHytyfvD8yz9fjHEcYMTdDXOUjpk7Nw6IzVwarA2LfiDW1Q==@kvack.org
X-Gm-Message-State: AB4q+uE2/7l8ABdFQBz7a1Jms2qZYHW1bcyU6JD0sbkJQDXNGCxvZ4bT
	v7JLOB+YS8Fwbbzfw/ve4Qhh8ueitSnvg6FpkuGCygBPqTwqelAQL0BM
X-Gm-Gg: AZFdTZfNg57wpJ7FcOEi7DPhtYu8yxsulAPiZm+MlWSr6U7iqhH7s3aWzrxfUNeYC22
	zOGh4FSwiYa/c4t24D+dOfg3d2cONbG8jQ7bI3uNzopjwZKvC2Vrl3vK5nPp6BRIrMwwFaNqyeM
	nMKcOEBkorhDXOfukcUzW0R0eenuW7tsD5OSkGlbpnAXwtLFAO6XwWAMOomgvFo+dRveraqwQhw
	JZAHqr2T4g0HH0+I+ceYUaYwEqQPr9nzgR93agb4xD3Lw5ybySKswiksYKBq7zj6JHisKEc4qUz
	cZUfeqTM/tv+PyJeTXN5ZndVItKZkUaqiFm65kjdfGNkamT//dQaSJ69ZYaXTZAvQy0HDUbzWWW
	5K5fY5IhIJpq1j2Mn4CTgcqD2tJ8LJZXLQp+PjUqjBDgGFjKd73G8R5rHLn59Kg5hKkZjlzPCx0
	pYrhCxx2CNmYHy3qZk9t/G6RnK/FAgtYTtbILMgHjP4e7qTYdCIckfNqHrom+fdwJM1snC/4FOC
	AjUYWvYqQ3kK1Yj+MkShIYUmKQYfVnUUQQ2Yfn7fyLSt6hPR13vjvb9SeoWh5q8iC/iBLfD/+SM
	ND0PTh/tPPUG5pf19czKW+rTnJ/du8UNRzZMBXBEXdgts9Ug
X-Received: by 2002:a17:90a:e70f:b0:3b0:9f53:e8a8 with SMTP id 98e67ed59e1d1-3b8ea00e80dmr1651850a91.52.1797123363837;
        Sat, 12 Dec 2026 16:56:03 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm10377833a91.11.2026.12.12.16.55.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:56:03 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/gup: check write access in memfd_pin_folios()
Date: Sun, 13 Dec 2026 08:55:48 +0800
Message-ID: <20261213005548.9685-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: x18hzcxizqyzhs9w1761yzqkpb3gkezy
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3FAE7140006
X-HE-Tag: 1797123365-23597
X-HE-Meta: U2FsdGVkX18TB4fg5MNgG2eojiMuqsVP6MQMMDm13u6OjDJAYVUxOAzt7S7kiMrjrjvYblNRDTApZ4rMtUd2/tg6wnAQmns+NKe4ey910wx+nBSvCAnUm0a+2x2t0nGdExrx71/ch49D3eAJatHUvTJTFCqy+AtnzbZn3aUkfutzy/nE2kdG4g3wuzYwLR4LWHpDqH8GkK2fkGbmwAxGNlmqqiYiZR0gRu1kSECBasY5Ft1NXZXhOd4IxcT+GfJZMPOmVUMBfqrNNu95tytNTr5W42adua9KK42WaMEjAHFyWt+Cbxsmq8T64JYTsTwbX7FAeRZoQE+zneqMIM7qeuJeEBwrr+VWipYDPRrrCocrUT5E6AFUXdG65Gj7PCHiSa8pkiVLxkfhdWeNoM5fkX+jyUC0AV9qx0TmlIa8sfMKSbSPdyHC0CmBYVb/2JfcxNGyuz4B2mCVHx6V2Kgca0CLo1AVyQn69CDbjszrt7n/eg3Cs/MqknPRwhjkKR9tEO0+SwAOzPsEZY0YeNh20DYhnaKDc0tsPku9dK9a2hpFwWKce39ojd5VBonN4UgkrjnkGDdvQfLNektD8lvpQV3Nx8uzi0iv4HjrBHp5rLHaNwNWlGWc7X+rxvYeJUrT6lkpsTwF+CIs58JeXDQceLh/RyWre0DMcAUIKsETIPcNuVsBwDJ8JE/6PcNRjETjhQ4nrCfvtaI42bSg1jthsahnhciEFtyQWv/2j4SQW988OsmCIzj7T7xwHn0ZVCmI2gy00n8F5mUvDohfqVx/ZS1Ea9yWGaRKMArmI6LZwwJE8G4Xh5k93ZewcWV5KBR663FtFFrbDPfYGhOtH3Wsjnjr0aJqnupqVgf7mb/vsy1oYqii2WtEl+Wn6kOiZ5aK/F8dNYcBkmPyLdp7kRjfMdUGdMGCKzgzu9N3wjGPPBeucV+a9x3KVj6gepVozGMEeJsYdzMyhZcMm4GlaN2
 pXBojLO5
 QeajAqreVv7LEMo+QjDAn02JqEp93PeBTNNmdwklm1kudjHa0Dhldb110cr61MMInJXWHLeTr1i/qSnBbidpW6J8nklcmpXU/hrc8rqjRD/fZzSvHL33LitBS0Y8hsASpVz/CRHX+jOzNJdj/y0OckDgjVib44h9kW21v7W2ZFsfUuA2PUmqnGahHZkIAelCsDR9QYGkfpMrwXIwaFddDML0/FONEI/kBTdNexdaOhlM9HJGBfYQ0WAs/45KXwLQ2MIVHLbwEfrjJrZpTGwoMIwRScw+sy2onV9Zqj2hnRGP7gXfOTigjwGlht+dbhflJhUbUAAPA1P0gpLn2EmW+ftKqsg6JA4VkVbsWtHDm5yAG0EFX+YUGugGpE6KqXt2G4gdM61raWeUIrDW+XQjbdY01Q1OY4NFe+lEtTLSZNEI+yYwpFPWZJKAW3CCk8gKlfC9kS5xbpbCjLRxfhxhGcmpwvMap+4L0hk0aT47Iv9hfeodZ4WVFlUKjHpu+TgS9hWvsarQz5pf1jKRRbGMwmhk8d+Qj5oW8BPMb/synYyhx/3KTOeSQzCcMo2zxPDuce00X+tt4Oc4IJvR8D71zBb7hRGOlqoqn6OVWJHeq0U+aq0kC774v/wFC7Fii4I89NWyYXMUyTg8Cnw3aS7R37cog/bNYgjeRbUbdzixeNW4p8XTdmEEuk/luNOmhTn3bmaZ2Yv25QSotPQvs3BCHgkROrLhxcG5R1OQjZDwudTD/dsgdrXat0f6GTMLW9LITdUvW1yWMSW26Fd14NAv+UB3RCA==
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
Yiming, Keenan, are you still working on this? I did not find a v2. If you
have one, please ignore this patch.

Based on next-20261211. Tested in QEMU with the udmabuf and iommufd
selftests. The results are the same with and without the patch: udmabuf
passes tests 1 to 5 and then stops in the hugetlb test, and iommufd passes
236 tests, including all that map a file, and fails 5 (area_auto_iova in
four variants and reserved_overflow).

I also have a test case for each of the two, which check that a read-only
file is refused with EACCES. Both pass with the patch. I can send them to the
maintainers privately. The check for write seals in iommufd is not tested.

The check runs when the folios are pinned. From reading the code, an
IOMMU_IOAS_MAP_FILE on an IOAS without a domain still succeeds for a
read-only file, and the error comes when a domain is attached. If you prefer
the error in the ioctl, iommufd needs a check of its own as well.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different patch there.

 drivers/dma-buf/udmabuf.c     |  3 ++-
 drivers/iommu/iommufd/pages.c |  6 +++++-
 include/linux/mm.h            |  6 +++++-
 mm/gup.c                      | 34 ++++++++++++++++++++++++++++++----
 4 files changed, 42 insertions(+), 7 deletions(-)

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
index 7187a3f..096fc54 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -836,6 +836,10 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	struct page **upages = user->upages;
 	unsigned long end = start + (npages << PAGE_SHIFT) - 1;
 	long nfolios = user->ufolios_len / sizeof(*user->ufolios);
+	unsigned int pin_flags = 0;
+
+	if (user->gup_flags & FOLL_WRITE)
+		pin_flags |= MEMFD_PIN_WRITE;
 
 	/*
 	 * todo: memfd_pin_folios should return the last pinned offset so
@@ -843,7 +847,7 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	 * if upages == NULL.
 	 */
 	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
-				   nfolios, &offset);
+				   nfolios, &offset, pin_flags);
 	if (nfolios <= 0)
 		return nfolios;
 
diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c9519..b4323c8 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3637,9 +3637,13 @@ long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
 long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
+
+/* memfd_pin_folios(): the folios will be written to through the pins */
+#define MEMFD_PIN_WRITE		0x1
+
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset);
+		      pgoff_t *offset, unsigned int pin_flags);
 bool file_is_memfd_compatible(struct file *file);
 int folio_add_pins(struct folio *folio, unsigned int pins);
 
diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..2b73e8e 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3606,6 +3606,7 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * @folios:     array that receives pointers to the folios pinned
  * @max_folios: maximum number of entries in @folios
  * @offset:     the offset into the first folio
+ * @pin_flags:  MEMFD_PIN_WRITE if the folios will be written to, or 0
  *
  * Attempt to pin folios associated with a memfd in the contiguous range
  * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
@@ -3620,13 +3621,17 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * would be controlled by the userspace. This behavior is effectively the
  * same as using FOLL_LONGTERM with other GUP APIs.
  *
+ * With MEMFD_PIN_WRITE, the rules of a new shared writable mapping apply:
+ * @memfd must be open for writing (-EACCES) and must not be sealed against
+ * writing (-EPERM).
+ *
  * Returns number of folios pinned, which could be less than @max_folios
  * as it depends on the folio sizes that cover the range [start, end].
  * If no folios were pinned, it returns -errno.
  */
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset)
+		      pgoff_t *offset, unsigned int pin_flags)
 {
 	unsigned int flags, nr_folios, nr_found;
 	unsigned int i, pgshift = PAGE_SHIFT;
@@ -3648,6 +3653,23 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	if (end >= i_size_read(file_inode(memfd)))
 		return -EINVAL;
 
+	if (pin_flags & MEMFD_PIN_WRITE) {
+		int seals = memfd_get_seals(memfd);
+
+		if (!(memfd->f_mode & FMODE_WRITE))
+			return -EACCES;
+		if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+			return -EPERM;
+		/*
+		 * Fails if F_SEAL_WRITE is set, and keeps it from being added
+		 * until the folios are pinned. From then on memfd_add_seals()
+		 * sees the pins.
+		 */
+		ret = mapping_map_writable(memfd->f_mapping);
+		if (ret)
+			return ret;
+	}
+
 	if (is_file_hugepages(memfd)) {
 		h = hstate_file(memfd);
 		pgshift = huge_page_shift(h);
@@ -3745,11 +3767,15 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		ret = check_and_migrate_movable_folios(nr_folios, folios);
 	} while (ret == -EAGAIN);
 
-	memalloc_pin_restore(flags);
-	return ret ? ret : nr_folios;
+	if (!ret)
+		ret = nr_folios;
+	goto out;
 err:
-	memalloc_pin_restore(flags);
 	unpin_folios(folios, nr_folios);
+out:
+	memalloc_pin_restore(flags);
+	if (pin_flags & MEMFD_PIN_WRITE)
+		mapping_unmap_writable(memfd->f_mapping);
 
 	return ret;
 }
-- 
2.56.1


