Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10CCB606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jJ4JUCeC
Received: by kanga.kvack.org (Postfix)
	id 01CF36B05B4; Mon, 30 Nov 2026 23:56:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F0F176B05B5; Mon, 30 Nov 2026 23:56:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB02C6B05B6; Mon, 30 Nov 2026 23:56:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A2FEB6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:56:03 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 252EC160D55
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:03 +0000 (UTC)
X-FDA: 85494202206.02.EDE5F28
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf19.hostedemail.com (Postfix) with ESMTP id E2DB41A000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:00 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=jJ4JUCeC;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf19.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100961;
	b=NjkmrW29SxQRB/cxT2LVOfSiejIZyfxCF2JEfQ4piLvchrMMNLbX1y3+XjOKKxsnPPv0y1
	HhhLU3TtxOzoYxlrVkGSRzd6ruJHf9c5tFzzTY5HEAIt8qDMvxPS7IFoa3RbGLy2osaEas
	DM6T227Hjr90/8jV+PuvFiZP5RbFjuY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100961;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KwPVT2jgMn6ww+lqANZA9iZEExa7bCB0ysd94smbwwU=;
	b=Npa6BOuZIGTzTADJS2yuDSeeU1edqUOviIcjAJnSn1LzM8HLwqTkFhi/vgLL//MzuzSRzc
	CJz+SA0qES2maKD932auTZzR+iv5MfSj4ur6t6myThE9xO2kZg1I1g1GWf3GwIDXCRoQGB
	9gf5LSwuOjcwfnOWG5/K/caajraOhkA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=jJ4JUCeC;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf19.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100960;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KwPVT2jgMn6ww+lqANZA9iZEExa7bCB0ysd94smbwwU=;
	b=jJ4JUCeCIKA+Z+UlhrTcEwMRIOt71CheJUTgOODMGb65Nj2Yg8UMUBdBt+eMwcqcbnysLX
	Y2TZ3QfUSK2REPly7LC3OfBqVLD35ESkNKATofmq6gY2SjOuQ8h2u0IJIXkB0xMgwSSFpl
	/6+v9+9V+doL5CceBlgVQ140wkBCoMs=
X-MC-Rep: binary re single
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-388-DPfh3RNtPzG9E02oO0mh1Q-1; Tue, 1 Dec 2026 04:55:57 +0000
X-MC-Unique: DPfh3RNtPzG9E02oO0mh1Q-1
X-Mimecast-MFC-AGG-ID: DPfh3RNtPzG9E02oO0mh1Q_1796100956
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c35382e6b4so850406e87.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:55:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100956; x=1796705756;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwPVT2jgMn6ww+lqANZA9iZEExa7bCB0ysd94smbwwU=;
        b=lHzUpYH7s0OTXE2keXWYqyhZO0on+/Cnh6aPsZBWm047LWoLtRCGqtBP34kH1nPjxw
         GGFaPTI9vHjMNFJ313+fAjZmhgoKHIohF6cLqD80rbq6PqYsHCaKLDOQXl9SJfPlXlLb
         5UBr8wLXluzPx1eAWgpaFEGQdaIf1kVzTZPlkTPkhnCvb3vyU7CAX8sdgwiaF0xP6TS8
         5b2wg4YWrVmPKdwCnRUa1HgI9Gq/yoXNg5Qi7iaaMxep2UmfuYvRZwauydvD6y8Qm3v8
         S2iCk23RI3ffQcDaeafbX2whlTyMUe2zINe9l+joY/jdbseaSIvQHGItT75W5MxRC02k
         zUPA==
X-Gm-Message-State: APuU4Z/YXA1MRYEBDjOvw7I0nszBZDdxoicciwTeg9d0yMvVjJPtfVYF
	Nx8Hae/6C5eP4cf1Cvtt3FMjNRRq4RlV33fDBLWqGxo3Wu6+FDiMdCXCl3DKrXnFwA29BXOQrOC
	Ob8HmQVxpW9hLeHlMN/LwYXqDQXxAa/sphx2hpGxo1Rwn+Jx+YONy+fNUKQh+aCdk0YL2c5V1Ig
	V3nAYZkX+6MnTKgeqEVlVdkySz7qTEULRmWYFS5Q==
X-Gm-Gg: AZFdTZfwmORTCyNVOdq1hSagnTwnhhqecI2DQIIh7uL8gaJPkaQuzFhPeYiEakB+mWA
	ute19sAwwv7klygiHVm9RKAC55GbfZwD+/Dwdl8RSsPXOnD58aTCU9gNcbMxOUIu47TTBFgYFCD
	q7CMVOJ3FU1l8sR73UC33yslS+m2YDk2Z3V3LAHu8qpRxQ8oytOVF/1Xh8MPQoRRwMXFD+xOiv4
	mPz0OctABXm+rRIGw5devIr8pYmy5KAIZpkdrRTsKNJHpCcE4heDGYnOLdr2T0uDq9rMBaxL7fA
	6AaMEPobQAy+PS1F4NuOwO2HWlID9fs1hUDMuyb850R7lb3Gf92sKa10oO4v6wio3TcV/CmQK3L
	HocZmSKYq7GnNy3eTOBrnu2GfOBHWuefEy4F+y5w+yShsPkJFDLwt6ec5rMoHYO+H/s5qNA==
X-Received: by 2002:a05:6512:2398:b0:5c1:ae7f:2ea6 with SMTP id 2adb3069b0e04-5c1bc7b5e0amr10661398e87.19.1796100956157;
        Mon, 30 Nov 2026 20:55:56 -0800 (PST)
X-Received: by 2002:a05:6512:2398:b0:5c1:ae7f:2ea6 with SMTP id 2adb3069b0e04-5c1bc7b5e0amr10661373e87.19.1796100955645;
        Mon, 30 Nov 2026 20:55:55 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:55:55 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v18 02/14] mm: add helper to convert HMM pfn to migrate pfn
Date: Tue,  1 Dec 2026 06:55:19 +0200
Message-ID: <20261201045531.3622535-3-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gvyMn75qINcs4NIp2el7mxUDmCkOTgxeniP7H2-KDO8_1796100956
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: p9gqp85r8mypt91szikzkp1ercwdn5rr
X-Rspam-User:
X-Rspamd-Queue-Id: E2DB41A000C
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796100960-186760
X-HE-Meta: U2FsdGVkX1/PZHPqtxuHMlAq12yftjZ1TPiKHUtr3Ia6W6XVlr+BmQO3UJFzKOLw+IczFAt6h929YFdH/ZXTFx3fYDLL4zgyMl+weJ3j2qkmlh27mzc3Uhw3NzzGqBHZUyFqd2FXzpZRtYIS8nKitSNmW2vVDZeRl6g3Qz5kYcM3ZOU6bV7hWk2M9w+E25voVK7Krk9AHO1CiRr4CjVJL53wwXxaQHkvITjNsBlxfFs8RLtOzQC/SkWisDkxEx8UoyaqWE0ec/ibkgiJ6x0TS8Kgv5+Bv5RqOPf+NG2KfdwmFWSW49WXj0YLLAmIT+Lykkdi16yS3oHXzTt97VgEtfsUUHEwvQ65VeuumdaaiQPd+/YwkdrehXfPWysSSK+uO/SjpdnIu1ZmAJ8U5d9wKU+hHUG9ZqzCtNJJjuTHzifY7yJmreYUa0QtYXkzWFfdT/0IJD1W+7b0ALWt3i8VE8EY+yx/iGxkF0MELsZdJq9IuAzce4Dk2H+oHqMHV5ElU5M1bGT+rJR/t+rGdsrqzpNfU+Vm14eWkH05d7OK4EUYkH1utLmSdD1gdjcArLnFKGksCEEearzuwT7tD37hGJvkg3g93wXpGy69RsdTaUBxsQrrCKgK6GOwr3Oqvr3Wg1QfcjkSH6gaUwWNYzv1U3Wg98JejQbJhT3JVfgTyvYmhWVqm5QulFAIk3PEEfm5cNL218b/HsB0fSfyKANxuJSqm46qzZ2L7PRMA0f8OpxNmOE7KIrij805dQ+RmPEZPnF72Ms4+Br9+KYPQUO5bQLbBSES4pUR41fBVSDxznpcLEGgpe7C1GUo0XaRBh/3W3KbdNm4o+9IomQAfa8WgJyM4QzAJsB4TWizcO+Q1orl4wVQpnIchyxG3INIGgERvJU+t93YixTfDkcplf7nsmSnDdw0Ui6grNQ7ojJiBxZQFtMMjtgb45oZ7EbSY+cX+ae8kwl2TjnpcSZZhpF
 UBdGWJLl
 7rTxkSPeVAYf5CzifEBDGg5x1+or8PHt0YcsZpx8bpvvLkuRsCK0q+brLcFEy0Xuewbu4Dx8KtzEkuTAqS2R/lseLIQN55uo6jHxa3dw0K33q2UmNwKkDebBatWajZN4DWzunESeDoZkKBa+Yl6Zm17N5UzGUbUl2NfiJr+PHzoUmujCkJJpa6JdXCMLDlEwGb2iNwtrX6OjzH/l1hN9/dVYEtzBtzpNdPhO9OwD/2O6ufbm05Mx2oH6jrqk4GD5HOWiDMivJQSkxQUyDUa3GnkTXGxDDEhPvoMlBat/BTG4x0dsS3da72AXCQQabD9OQ2u9rQCsmK5L63OhkyhacFEpu2G15wgNEjhumEUd20D9So3LJmU7WKJ7GmM+fIuNdLe/st5GcjRZ21wDF2W/kni7NPsgRTD1mA20AVcNzhlhg9gKpb9snRVlEOfsZAfZK4b7pL2AqIgaMUAq1JXoM50sW2aCUCIlHcjd2OrBCfdrulRwu/syu1PR+eRnfelb1eeaHmJrfPUr4cotFI7rhArX9GxSnenl1JNr6BtzGopRoJ67BOJTg8rnpeIq67PLSoNa7EeNrIE6f50cpAo9IlT6Iwn7ccRB1/7h+K/cKdjlJJT3HSWWG6MySEm5tB5YgxegpEXW/pOMiCt0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

The unified HMM/migrate_device pagewalk does the "collecting"
on the HMM side, so we need a helper to transfer pfns to the
migrate_vma world.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 include/linux/hmm.h     | 29 +++++++++++++++++-----
 include/linux/migrate.h |  3 ++-
 mm/migrate_device.c     | 55 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 80 insertions(+), 7 deletions(-)

diff --git a/include/linux/hmm.h b/include/linux/hmm.h
index 6f04e3932f5b..4f56f3419cb4 100644
--- a/include/linux/hmm.h
+++ b/include/linux/hmm.h
@@ -13,6 +13,8 @@
 
 struct mmu_interval_notifier;
 
+struct migrate_vma;
+
 /*
  * On output:
  * 0             - The page is faultable and a future call with 
@@ -27,13 +29,22 @@ struct mmu_interval_notifier;
  * HMM_PFN_P2PDMA_BUS - Bus mapped P2P transfer
  * HMM_PFN_DMA_MAPPED - Flag preserved on input-to-output transformation
  *                      to mark that page is already DMA mapped
+ * HMM_PFN_MIGRATE    - The entry is to be migrated. Note, HMM_PFN_MIGRATE
+ *                      alone without HMM_PFN_VALID denotes the
+ *                      empty page.
+ *                      This flag optionally together with HMM_PFN_COMPOUND
+ *                      are indicators for migrate_hmm_range_setup() to
+ *                      setup the migrate pfns.
+ * HMM_PFN_COMPOUND   - The entry represents a > 0 order page
  *
  * On input:
- * 0                 - Return the current state of the page, do not fault it.
- * HMM_PFN_REQ_FAULT - The output must have HMM_PFN_VALID or hmm_range_fault()
- *                     will fail
- * HMM_PFN_REQ_WRITE - The output must have HMM_PFN_WRITE or hmm_range_fault()
- *                     will fail. Must be combined with HMM_PFN_REQ_FAULT.
+ * 0                   - Return the current state of the page, do not fault it.
+ * HMM_PFN_REQ_FAULT   - The output must have HMM_PFN_VALID or hmm_range_fault()
+ *                       will fail
+ * HMM_PFN_REQ_WRITE   - The output must have HMM_PFN_WRITE or hmm_range_fault()
+ *                       will fail. Must be combined with HMM_PFN_REQ_FAULT.
+ * HMM_PFN_REQ_MIGRATE - For default_flags only, request to migrate the range,
+ *                       according to hmm_range.migrate.flags
  */
 enum hmm_pfn_flags {
 	/* Output fields and flags */
@@ -48,11 +59,15 @@ enum hmm_pfn_flags {
 	HMM_PFN_P2PDMA     = 1UL << (BITS_PER_LONG - 5),
 	HMM_PFN_P2PDMA_BUS = 1UL << (BITS_PER_LONG - 6),
 
-	HMM_PFN_ORDER_SHIFT = (BITS_PER_LONG - 11),
+	/* Migrate request */
+	HMM_PFN_MIGRATE    = 1UL << (BITS_PER_LONG - 7),
+	HMM_PFN_COMPOUND   = 1UL << (BITS_PER_LONG - 8),
+	HMM_PFN_ORDER_SHIFT = (BITS_PER_LONG - 13),
 
 	/* Input flags */
 	HMM_PFN_REQ_FAULT = HMM_PFN_VALID,
 	HMM_PFN_REQ_WRITE = HMM_PFN_WRITE,
+	HMM_PFN_REQ_MIGRATE = HMM_PFN_MIGRATE,
 
 	HMM_PFN_FLAGS = ~((1UL << HMM_PFN_ORDER_SHIFT) - 1),
 };
@@ -107,6 +122,7 @@ static inline unsigned int hmm_pfn_to_map_order(unsigned long hmm_pfn)
  * @default_flags: default flags for the range (write, read, ... see hmm doc)
  * @pfn_flags_mask: allows to mask pfn flags so that only default_flags matter
  * @dev_private_owner: owner of device private pages
+ * @migrate: structure for migrating a range of a VMA
  */
 struct hmm_range {
 	struct mmu_interval_notifier *notifier;
@@ -117,6 +133,7 @@ struct hmm_range {
 	unsigned long		default_flags;
 	unsigned long		pfn_flags_mask;
 	void			*dev_private_owner;
+	struct migrate_vma      *migrate;
 };
 
 /*
diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index c6cce7925b9b..b778f8bba5a3 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -3,6 +3,7 @@
 #define _LINUX_MIGRATE_H
 
 #include <linux/mm.h>
+#include <linux/hmm.h>
 #include <linux/mempolicy.h>
 #include <linux/migrate_mode.h>
 #include <linux/hugetlb.h>
@@ -203,7 +204,7 @@ void migrate_device_pages(unsigned long *src_pfns, unsigned long *dst_pfns,
 			unsigned long npages);
 void migrate_device_finalize(unsigned long *src_pfns,
 			unsigned long *dst_pfns, unsigned long npages);
-
+void migrate_hmm_range_setup(struct hmm_range *range);
 #endif /* CONFIG_MIGRATION */
 
 #endif /* _LINUX_MIGRATE_H */
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index b4660eeb975a..5db01a728fce 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -1567,3 +1567,58 @@ int migrate_device_coherent_folio(struct folio *folio)
 		return 0;
 	return -EBUSY;
 }
+
+/**
+ * migrate_hmm_range_setup() - prepare to migrate a range of memory
+ * @range: contains pointer to struct migrate_vma to be set up.
+ *
+ * When collecting has been done with hmm_range_fault(), this
+ * should be called next, and completes range->migrate by
+ * populating migrate->src[] and migrate->dst[]
+ * using range->hmm_pfns[].
+ * Also, migrate->cpages and migrate->npages get initialized.
+ * After migrate_hmm_range_setup(), range->migrate is good
+ * for the rest of the migrate_vma_* flow.
+ */
+void migrate_hmm_range_setup(struct hmm_range *range)
+{
+	struct migrate_vma *migrate = range->migrate;
+
+	if (!migrate)
+		return;
+
+	migrate->npages = (migrate->end - migrate->start) >> PAGE_SHIFT;
+	migrate->cpages = 0;
+
+	for (unsigned long i = 0; i < migrate->npages; i++) {
+		unsigned long pfn = range->hmm_pfns[i];
+
+		/*
+		 * We are only interested in entries to be
+		 * migrated.
+		 */
+		if (!(pfn & HMM_PFN_MIGRATE)) {
+			migrate->src[i] = 0;
+			migrate->dst[i] = 0;
+			continue;
+		}
+
+		migrate->cpages++;
+
+		/* HMM_PFN_MIGRATE without HMM_PFN_VALID denotes the special zero page */
+		if (pfn & HMM_PFN_VALID)
+			migrate->src[i] = migrate_pfn(page_to_pfn(hmm_pfn_to_page(pfn)));
+		else
+			migrate->src[i] = 0;
+
+		migrate->src[i] |= MIGRATE_PFN_MIGRATE;
+		migrate->src[i] |= (pfn & HMM_PFN_WRITE) ? MIGRATE_PFN_WRITE : 0;
+		migrate->src[i] |= (pfn & HMM_PFN_COMPOUND) ? MIGRATE_PFN_COMPOUND : 0;
+		migrate->dst[i] = 0;
+	}
+
+	if (migrate->cpages)
+		migrate_vma_unmap(migrate);
+
+}
+EXPORT_SYMBOL(migrate_hmm_range_setup);
-- 
2.55.0


