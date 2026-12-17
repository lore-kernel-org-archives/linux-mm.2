Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 285B1606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GXhluc6a
Received: by kanga.kvack.org (Postfix)
	id D295C6B05B6; Wed, 16 Dec 2026 23:42:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D01B86B05B7; Wed, 16 Dec 2026 23:42:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEFE46B05B8; Wed, 16 Dec 2026 23:42:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7A6D16B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:42:50 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EC64B1A016B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:42:49 +0000 (UTC)
X-FDA: 85552229658.21.AFA3276
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf29.hostedemail.com (Postfix) with ESMTP id A58B912000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:42:47 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=GXhluc6a;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf29.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482567;
	b=hEHZmjPctUib/Q2Z0VcANmY0ZBAGeuxoPCudYbJtAWiEdEmWX+GQ9/Ba5ehdsLWss9w4fQ
	gUs5muhsJJkGoIWqud/BhjFYK1RQd3yUkL/9BfWem1efJ/sQrRGG0ZWcYVsw3kmd8BZwC1
	1Sh7Aa3gOR+05MWOWE3UNMSBzfsB69c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482567;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NWEVMNlgjtb1VeJxZO+HejsfddsjN6N7OETSxHIJVt8=;
	b=FSbXIa/eevGk7UFxJn/XoguigUx/ACuH9qxeVYXlT3KF8lMkkkigP0NWAh66N/HR26pML7
	PqjKaWYw8X9CfYgo+N3t9b9laO3AHE897Z79+Py8uyHG1Vp4Gw02NBGhAaXxjhevkZatj6
	3XjqEyqwoU4DrfAUtpq7Rzdw9i6kctw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=GXhluc6a;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf29.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482567;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NWEVMNlgjtb1VeJxZO+HejsfddsjN6N7OETSxHIJVt8=;
	b=GXhluc6aB8xdyZn+yHGXYTTY4al0+1h0cSndmwYbTnvYmtBwnw2O4QhadnpU57mtrE7+3/
	b6wtqQv8YIUFty2gUlOWnxS76pSTDEw6DEtoTsIJ5djgjSd3PxaLtdFGnPGNPHCJQfTLkp
	UYZY1fqhS6b93Qazdu8/CsZBJH4W/mI=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-695-uKNmSucBNJGttlKA0smD6A-1; Thu, 17 Dec 2026 04:42:45 +0000
X-MC-Unique: uKNmSucBNJGttlKA0smD6A-1
X-Mimecast-MFC-AGG-ID: uKNmSucBNJGttlKA0smD6A_1797482563
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c54c6a8301so112144e87.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:42:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482563; x=1798087363;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NWEVMNlgjtb1VeJxZO+HejsfddsjN6N7OETSxHIJVt8=;
        b=fh6Wp5RtBepNIb/tJthkRw2T7ftzEmvxef/2qfUAcGd3yTG6G/uriemz5m17xTUkWW
         x/8wUIX4nBDBnYEaP609VqLeO8VM07MFKfITYcVGfGhJE6V2TpX11tRyZrNwYusRytZ/
         fHfoVDsEC21eZYYhLXqvTFsUd9P4d//QPSPLVaOJsMh8F04KbbkcslRYTlFMbD3oHsXR
         xNRdN4doPayIPESxJ4be+qKhJUL4VohOtkCCndFhMl8wghIsQiq3U8GA8/jewb+81tZn
         OI2vf6m8/KR5oXLSlGXNMaJXUYSBS0+PlR8yjz04YPBct5IoMeuPY04cutASkS0hcBms
         L5hA==
X-Gm-Message-State: AB4q+uFnM3/i6tzGJsQUih+mvdy1ykA+Ek9d5RqMTPQZ0Pm9aePzv6Gn
	N5RegrRt3vepgEGW5z4wds3zmx+DyE3gosHn3XFZ6a3U6F2EvRwNDSaHTN85vY/y5LQpb9rb+u3
	TZ+OTDGU57YOO6nWNqedOHZ18rziaaL45O/H4Gg+rue8Sws9e82vlRBVL/Ch8p2AnphWfoNeuDj
	cRL7Yg5B3i8XdVHVV8hj48ImrTEKj8kqW6iI+tNw==
X-Gm-Gg: AZFdTZdIS5vIq0ZrAEdA2Fvr3gLgpTRK6yrd5sfqMuY7VF/zG8NPjHWjIgh5eD3DjhW
	hPyYXFd4HJ2pawJY012OTZWVc0QJo3DBAhlVr9wi3qG83lc5+btqTFKQcRnkFep96cKJWl7DuBy
	04dYnVwS6wDld6BtiRrB6pzFmw6ftvHgAYOD8Thhh0Hv6CMEozKz3smwx396d/Dz+70uZN3Ujev
	ji8K03mdQjvcgeT4d4kQOjyGfsbfGPTPdfxlHy5uRJLEIiMfaF6mjGgc0sU16RFzCmZs6asnHtv
	VTSem1o4jInHWr5tx1QegQ6l7fbWPy9mKpig5MjhuY07eYD3gY5WdUdWRDWFcKovCxnILzTEYee
	oeK9NeCdamfV8rIqkQLn8lX5YwYPAMWf0wcCS6nut6omAsrBYnNkPoiaO41ouT/uxvS6OqAaWYI
	HcsxaP
X-Received: by 2002:a05:6512:3f28:b0:5c0:165:16c3 with SMTP id 2adb3069b0e04-5c55af2c135mr151518e87.64.1797482563333;
        Wed, 16 Dec 2026 20:42:43 -0800 (PST)
X-Received: by 2002:a05:6512:3f28:b0:5c0:165:16c3 with SMTP id 2adb3069b0e04-5c55af2c135mr151496e87.64.1797482562759;
        Wed, 16 Dec 2026 20:42:42 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:41 -0800 (PST)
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
Subject: [PATCH v19 03/19] mm/hmm: preparations for HMM to participate in migration
Date: Thu, 17 Dec 2026 06:41:52 +0200
Message-ID: <20261217044208.3464597-4-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: SNXOItUrCjcAkIpEpYpd2S4fgbdXqAMwPtp0L0A_xiU_1797482563
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: A58B912000E
X-Stat-Signature: 5k1b4a6xejs7t7ib74cquordc8hc9aop
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797482567-659488
X-HE-Meta: U2FsdGVkX18YoF46BtwhneSRzq5IJebHtH0o/xOzA+/T7F12+8k4G1BX0gK91F4PL8GpM7hJWDXypYUAh+P1vCyKnzRYvXEHeBh9dO4WDCgFN0ICqiosnzjZjASE6kLbvM395qIv2cn/zDuUNcFFqoqfih0J8xgVc2FK84PLS4DYImNWupu2PUROcJOnQaeaiQ1pq6SRl6GIy7j/ZudQMmtDmlbKmpdKgORr+bkeXZgFrMsIyQM1veLdVecO32bYpqmH5Tz86rjVCfxs2HTknD4MLwGG9A+feR0i0TFIeYVjt/8DcP+pqfS78GvAwAF1eB9aW0L2d8S2XiecSK9kQIJeiaTMUeHFdjyfQ7F+v7kzEkB3UzKc2ifIgi4RZqpWs59Ed1gpA4UODQviYL5YLymucSGDDlLe5pV4/q1ORh0xQAe1SebaXTHpE/wJ9EAOWTxL8MBGmX24M0okXmASBQ948ygCKx6RHT8lUq1uJdeFmsAxA9+cN28bv099CszAildVk1BIPO3oMU1C2l0bHqbxMWYc0phOPKw3tQCgodjDvy18SYFx/fmR3SJcWq2CHC02JCXoKuavtFjxtJ2sA2cY9gvP5zQqHtLYi4z/KH79G48zayOnFFaXbyrJ4ASMfIXNvrEhtQ2f9FdEVxJDOAmv09nlvF4JHfdpctbFi+w8CAhIUbRXssvgGVUtzIbntCoFj3Nq64ut+DCiYxlI9UtyMMbawocEljiXM6kQgDVjAcGregzfrC9I5+/bxvfQp/jzIR52n0m57UFkh6S8eM3NtN7/uqHGSgHirYi1Ll8dm4OzGWam6n/u9kDxmIHiOSv9akPNj/VaWt5p2r5EfRYQksORVihAOGJ2mvrlMiBDP9xb5vI7D7VT2BEE5u7H01kCI89kTd8nTHEzL2u9Tzt3/FarjyVehh0eG5vmHLNGkE8Cf6lCpzv+OyonqAaYq1lo7BUsRmG2xlxc19Z
 ONJyXN/2
 O+/1iBg9pPvPgpdrxt2k6OLxtUW4nfqOnc3Md65TjliCEvtLFoyqBgg/MyhGdq/W/bRJlAktZZnUkc7LcoOa432Av4DmgLfsnxmOOI6PEDy/AXC7nRizp5mjg6LKA2qwPET5B9lrV3SucFbdRrwNoQgE7IO3eUNb88Rsa5VyT0Mqb4OB3rCCSuiwmSC5NPWO7wWJJ6dTYjQXVkZyKx4w5bJgOpe1LiURRuoryPH7rWenRUqPoX+i+3pZcH/AIapUy7tjmbHCLwHLb212t4oHB1e+XW9t/CxUPRP8QF4bAxIdcmHuw40X/iI95XdnMZHN0Ghi1NjM6xZLHKECZ+6NV382SlCqY3ESPXgMAgdojbdUcD7QMT3DVrzyQ0tZskFzBWSxmMio3C6cRzrSWxPu+hQsiDakCuLoWg7mieGthbgcUCLmWnOH6JeNDZyhJZWp3zZcYB7XQMXL8INhFSIuN6+Y2npehTBq0YYx7NIWJ0vXuKeQi73Y1ellWDcy0r5/AqCny8d7gIIrBJ8eJ+K/tiSFeMkXeklfYFTDwleFdJZTr5Te7/f4yBIn45VVcBm9HlrAVcA+bT7v0vvWtnLrli3Gc6Bo1eHl38puZSi+ODWWE37ER/C53RLnNg+wAxxGUj+jGrYpyphCQ9+bbrWFoBgNxt3r8iheXTc/Xxeuzqu/rePkdF8l1KjLkaTWT6vri2YJW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

For migration after hmm_range_fault(), the vma the pagewalk already
resolves is saved for later use. The mmap lock has to be held for the
whole migration so that the vma stays stable, so lock drop is refused
while migrating. Some struct hmm_vma_walk fields are renamed, as more
*locked fields are added later.

When migrating, the walk fires the mmu notifier at each walk start, as
migrate_vma_collect() does before its walk. A walk that faults starts
again, and arms again over what is left; the patch adding collection
faults what a pte table needs in one pass, so that is once per pte
table. Arming only at the first collectable entry would need an unwind
and a second walk, as collection runs under the page table lock. The
walk doesn't wait for another migration's entries, and ends with -EINTR
on a fatal signal pending after a fault. It can't drop the mmap lock for
a retry, so a fault that made no progress (e.g. a declined
migrate_to_ram()) ends the call with -EBUSY, and the caller retries.
Only migrate_vma_setup() walks vmas without VM_READ, as it always did.
Faulting is refused together with a fault page, which do_swap_page()
holds locked. The vma restrictions match migrate_vma_setup(); shadow
stack vmas are refused too, so no device gets a writable copy of one,
and a migration that faults for write fails with -EPERM on a read-only
vma before anything is collected.

When migrating, requests come only from range->default_flags
(pfn_flags_mask must be 0), so range->hmm_pfns carry nothing on input
and are cleared at the start of hmm_range_fault(): collected entries
(HMM_PFN_VALID | HMM_PFN_MIGRATE) can then be told apart reliably. Flags
such as HMM_PFN_DMA_MAPPED are therefore not preserved across a
migrating call, which is intended, as the pages are being replaced.

Migration stays stubbed off until a later patch: hmm_select_migrate()
returns MIGRATE_VMA_SELECT_NONE. enum migrate_vma_direction becomes
migrate_vma_info and gets MIGRATE_VMA_SELECT_NONE. The helpers
hmm_select_migrate(), hmm_migrate_fault_page(), hmm_fill_migrate_vma()
and hmm_range_fault_mm() live in migrate.h next to struct migrate_vma,
with stubs for !CONFIG_MIGRATION.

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
 include/linux/hmm.h     |   7 +-
 include/linux/migrate.h |  77 +++++++++++-
 lib/test_hmm.c          |   2 +-
 mm/hmm.c                | 268 ++++++++++++++++++++++++++++++++++++----
 4 files changed, 327 insertions(+), 27 deletions(-)

diff --git a/include/linux/hmm.h b/include/linux/hmm.h
index 0ff4b4a69282..add273be64b7 100644
--- a/include/linux/hmm.h
+++ b/include/linux/hmm.h
@@ -43,11 +43,14 @@ struct migrate_vma;
  * On input:
  * 0                   - Return the current state of the page, do not fault it.
  * HMM_PFN_REQ_FAULT   - The output must have HMM_PFN_VALID or hmm_range_fault()
- *                       will fail
+ *                       will fail, except when migrating, which is best
+ *                       effort (see HMM_PFN_REQ_MIGRATE)
  * HMM_PFN_REQ_WRITE   - The output must have HMM_PFN_WRITE or hmm_range_fault()
  *                       will fail. Must be combined with HMM_PFN_REQ_FAULT.
  * HMM_PFN_REQ_MIGRATE - For default_flags only, request to migrate the range,
- *                       according to hmm_range.migrate.flags
+ *                       according to hmm_range.migrate.flags. Collection,
+ *                       and faulting with it, is best effort, see
+ *                       hmm_range_fault().
  */
 enum hmm_pfn_flags {
 	/* Output fields and flags */
diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index b778f8bba5a3..3bc7315f9eb8 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -5,6 +5,7 @@
 #include <linux/mm.h>
 #include <linux/hmm.h>
 #include <linux/mempolicy.h>
+#include <linux/mmu_notifier.h>
 #include <linux/migrate_mode.h>
 #include <linux/hugetlb.h>
 
@@ -108,6 +109,41 @@ static inline void softleaf_entry_wait_on_locked(softleaf_t entry, spinlock_t *p
 	spin_unlock(ptl);
 }
 
+enum migrate_vma_info {
+	MIGRATE_VMA_SELECT_NONE = 0,
+	/* No migration, so nothing is selected */
+	MIGRATE_VMA_SELECT_SYSTEM = MIGRATE_VMA_SELECT_NONE,
+	MIGRATE_VMA_SELECT_COMPOUND = MIGRATE_VMA_SELECT_NONE,
+};
+
+static inline enum migrate_vma_info hmm_select_migrate(struct hmm_range *range)
+{
+	return MIGRATE_VMA_SELECT_NONE;
+}
+
+static inline void *hmm_migrate_pgmap_owner(struct hmm_range *range)
+{
+	return NULL;
+}
+
+static inline struct page *hmm_migrate_fault_page(struct hmm_range *range)
+{
+	return NULL;
+}
+
+static inline void hmm_fill_migrate_vma(struct hmm_range *range,
+					struct vm_area_struct *vma,
+					unsigned long start,
+					unsigned long end)
+{
+}
+
+#ifdef CONFIG_MMU_NOTIFIER
+static inline struct mm_struct *hmm_range_fault_mm(struct hmm_range *range)
+{
+	return range->notifier->mm;
+}
+#endif
 #endif /* CONFIG_MIGRATION */
 
 #ifdef CONFIG_NUMA_BALANCING
@@ -152,7 +188,8 @@ static inline unsigned long migrate_pfn(unsigned long pfn)
 	return (pfn << MIGRATE_PFN_SHIFT) | MIGRATE_PFN_VALID;
 }
 
-enum migrate_vma_direction {
+enum migrate_vma_info {
+	MIGRATE_VMA_SELECT_NONE = 0,
 	MIGRATE_VMA_SELECT_SYSTEM = 1 << 0,
 	MIGRATE_VMA_SELECT_DEVICE_PRIVATE = 1 << 1,
 	MIGRATE_VMA_SELECT_DEVICE_COHERENT = 1 << 2,
@@ -194,6 +231,44 @@ struct migrate_vma {
 	struct page		*fault_page;
 };
 
+/*
+ * Helpers for the migration path of hmm_range_fault() in mm/hmm.c. They live
+ * here next to struct migrate_vma, which they use, and the !CONFIG_MIGRATION
+ * stubs above let mm/hmm.c build without #ifdefs.
+ */
+/* Migration collection in hmm_range_fault() is enabled later in the series */
+static inline enum migrate_vma_info hmm_select_migrate(struct hmm_range *range)
+{
+	return MIGRATE_VMA_SELECT_NONE;
+}
+
+static inline void *hmm_migrate_pgmap_owner(struct hmm_range *range)
+{
+	return range->migrate->pgmap_owner;
+}
+
+static inline struct page *hmm_migrate_fault_page(struct hmm_range *range)
+{
+	return range->migrate->fault_page;
+}
+
+#ifdef CONFIG_MMU_NOTIFIER
+static inline struct mm_struct *hmm_range_fault_mm(struct hmm_range *range)
+{
+	return range->notifier ? range->notifier->mm : range->migrate->vma->vm_mm;
+}
+#endif
+
+static inline void hmm_fill_migrate_vma(struct hmm_range *range,
+					struct vm_area_struct *vma,
+					unsigned long start,
+					unsigned long end)
+{
+	range->migrate->vma   = vma;
+	range->migrate->start = start;
+	range->migrate->end   = end;
+}
+
 int migrate_vma_setup(struct migrate_vma *args);
 void migrate_vma_pages(struct migrate_vma *migrate);
 void migrate_vma_finalize(struct migrate_vma *migrate);
diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index a09a766b15b0..63226caea5da 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -145,7 +145,7 @@ static bool dmirror_is_private_zone(struct dmirror_device *mdevice)
 		HMM_DMIRROR_MEMORY_DEVICE_PRIVATE);
 }
 
-static enum migrate_vma_direction
+static enum migrate_vma_info
 dmirror_select_device(struct dmirror *dmirror)
 {
 	return (dmirror->mdevice->zone_device_type ==
diff --git a/mm/hmm.c b/mm/hmm.c
index 2b307992f86c..0fd6c972e979 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -21,6 +21,7 @@
 #include <linux/pagemap.h>
 #include <linux/leafops.h>
 #include <linux/hugetlb.h>
+#include <linux/migrate.h>
 #include <linux/memremap.h>
 #include <linux/sched/mm.h>
 #include <linux/jump_label.h>
@@ -32,11 +33,18 @@
 #include "internal.h"
 
 struct hmm_vma_walk {
-	struct hmm_range	*range;
-	bool			*locked;
-	unsigned long		last;
-	unsigned long		end;
-	unsigned int		required_fault;
+	struct mmu_notifier_range	mmu_range;
+	/* Set once mmu_range is armed with mmu_notifier_invalidate_range_start() */
+	bool				mmu_armed;
+	struct vm_area_struct		*vma;
+	struct hmm_range		*range;
+	/* End of the range armed for migration, set when the vma is captured */
+	unsigned long			end;
+	unsigned long			last;
+	/* fault and lock drop related fields */
+	bool				*mmlocked;
+	unsigned long			fault_end;
+	unsigned int			required_fault;
 };
 
 /*
@@ -95,7 +103,7 @@ static int hmm_record_fault(unsigned long addr, unsigned long end,
 
 	WARN_ON_ONCE(!required_fault);
 	hmm_vma_walk->last = addr;
-	hmm_vma_walk->end = end;
+	hmm_vma_walk->fault_end = end;
 	hmm_vma_walk->required_fault = required_fault;
 	return HMM_FAULT_PENDING;
 }
@@ -176,7 +184,7 @@ static int hmm_vma_walk_hole(unsigned long addr, unsigned long end,
 	required_fault =
 		hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0);
 	if (!walk->vma) {
-		if (required_fault)
+		if (required_fault || hmm_select_migrate(range))
 			return -EFAULT;
 		return hmm_pfns_fill(addr, end, range, HMM_PFN_ERROR);
 	}
@@ -296,6 +304,13 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 			goto fault;
 
 		if (softleaf_is_migration(entry)) {
+			/*
+			 * Someone else's migration. When migrating, don't wait
+			 * for it: we may hold collected folios it waits for.
+			 * Leave the entry uncollected (best effort).
+			 */
+			if (hmm_select_migrate(range))
+				goto out;
 			pte_unmap(ptep);
 			hmm_vma_walk->last = addr;
 			migration_entry_wait(walk->mm, pmdp, addr);
@@ -401,6 +416,107 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 }
 #endif  /* CONFIG_ARCH_HAS_PMD_SOFTLEAVES */
 
+static int hmm_vma_capture_migrate_range(unsigned long start,
+					 unsigned long end,
+					 struct mm_walk *walk)
+{
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+	struct hmm_range *range = hmm_vma_walk->range;
+	struct vm_area_struct *vma = walk->vma;
+
+	if (!hmm_select_migrate(range))
+		return 0;
+
+	if (!hmm_vma_walk->vma) {
+		/*
+		 * Only vmas migrate_vma_setup() handles: mm backed, not
+		 * hugetlb or DAX. Shadow stacks are refused too, so that no
+		 * device gets a writable copy of one.
+		 */
+		if (!vma_is_mm_backed(vma) || vma_is_hugetlb(vma) ||
+		    vma_is_dax(vma) ||
+		    vma_test_single_mask(vma, VMA_SHADOW_STACK))
+			return -EINVAL;
+		/*
+		 * A write that faults fails on a read-only vma. Decide it here,
+		 * before anything is collected, rather than per fault.
+		 */
+		if ((range->default_flags & HMM_PFN_REQ_FAULT) &&
+		    (range->default_flags & HMM_PFN_REQ_WRITE) &&
+		    !(vma->vm_flags & VM_WRITE))
+			return -EPERM;
+		/*
+		 * migrate_vma covers the whole range and indexes src[] from
+		 * range->start, so a single vma must cover the whole range.
+		 */
+		if (vma->vm_start > range->start ||
+		    vma->vm_end < range->end)
+			return -ERANGE;
+		hmm_vma_walk->vma = vma;
+		hmm_vma_walk->end = end;
+	}
+
+	/*
+	 * Nothing is collected in a shared vma (no anonymous folio, no hole):
+	 * no invalidation is needed. Its page tables are still walked as for
+	 * a migration.
+	 */
+	if (vma->vm_flags & VM_SHARED)
+		return 0;
+
+	/*
+	 * The invalidation is closed before faulting, see
+	 * hmm_range_fault_locked(), so (re)open it for each walk. Only over
+	 * what is still to be walked: an earlier walk handled the range below
+	 * start, and its entries are not changed again. A walk that ends in a
+	 * fault has collected nothing; the invalidation can't be opened at the
+	 * first collection instead, which runs under the page table lock.
+	 * Each reopening costs other secondary MMUs a callback over what is
+	 * left. Only faults restart a walk: migrate_vma_setup() doesn't fault
+	 * and opens it once over any range. A faulting call reopens it at most
+	 * once per pte table that needs faults (faulted ahead), so drivers keep
+	 * such calls within one pmd (see Documentation/mm/hmm.rst). A walk that
+	 * then faults opened it in vain: it can't tell before locking its first
+	 * pte table. Opening it per pmd would cost a call per pmd instead.
+	 * The caller's own notifier skips it without mmu_interval_set_seq()
+	 * (see hmm_range_fault()).
+	 */
+	if (!hmm_vma_walk->mmu_armed) {
+		mmu_notifier_range_init_owner(&hmm_vma_walk->mmu_range, MMU_NOTIFY_MIGRATE, 0,
+					      walk->vma->vm_mm, start,
+					      hmm_vma_walk->end, range->dev_private_owner);
+		mmu_notifier_invalidate_range_start(&hmm_vma_walk->mmu_range);
+		hmm_vma_walk->mmu_armed = true;
+	}
+
+	return 0;
+}
+
+static void hmm_vma_migrate_disarm(struct hmm_vma_walk *hmm_vma_walk)
+{
+	if (hmm_vma_walk->mmu_armed) {
+		mmu_notifier_invalidate_range_end(&hmm_vma_walk->mmu_range);
+		hmm_vma_walk->mmu_armed = false;
+	}
+}
+
+static void hmm_vma_post_range_fault(struct hmm_vma_walk *hmm_vma_walk)
+{
+	struct hmm_range *range = hmm_vma_walk->range;
+
+	/*
+	 * The migrate_vma path has the following initialized. For the fault
+	 * path fill them in for migrate_hmm_range_setup(). After an error
+	 * nothing is collected, and the caller doesn't set up (see
+	 * hmm_range_fault()).
+	 */
+	if (hmm_select_migrate(range) && range->notifier)
+		hmm_fill_migrate_vma(range,
+				     hmm_vma_walk->vma,
+				     range->start, range->end);
+	hmm_vma_migrate_disarm(hmm_vma_walk);
+}
+
 static int hmm_vma_walk_pmd(pmd_t *pmdp,
 			    unsigned long start,
 			    unsigned long end,
@@ -421,7 +537,9 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 		return hmm_vma_walk_hole(start, end, -1, walk);
 
 	if (thp_migration_supported() && pmd_is_migration_entry(pmd)) {
-		if (hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0)) {
+		/* Someone else's migration: when migrating, don't wait (see pte level) */
+		if (!hmm_select_migrate(range) &&
+		    hmm_range_need_fault(hmm_vma_walk, hmm_pfns, npages, 0)) {
 			hmm_vma_walk->last = addr;
 			pmd_migration_entry_wait(walk->mm, pmdp);
 			return -EBUSY;
@@ -595,10 +713,16 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 	struct hmm_vma_walk *hmm_vma_walk = walk->private;
 	struct hmm_range *range = hmm_vma_walk->range;
 	struct vm_area_struct *vma = walk->vma;
+	/*
+	 * migrate_vma_setup() (no notifier) moves pages regardless of VM_READ,
+	 * as it always did; hmm_range_fault() callers get readable vmas only.
+	 */
+	bool migrate_only = hmm_select_migrate(range) && !range->notifier &&
+			    !(range->default_flags & HMM_PFN_REQ_FAULT);
 
 	if (!(vma->vm_flags & (VM_IO | VM_PFNMAP)) &&
-	    vma->vm_flags & VM_READ)
-		return 0;
+	    (vma->vm_flags & VM_READ || migrate_only))
+		return hmm_vma_capture_migrate_range(start, end, walk);
 
 	/*
 	 * vma ranges that don't have struct page backing them or map I/O
@@ -608,10 +732,13 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
 	 * allow write access either. HMM does not support architectures that
 	 * allow write without read.
 	 *
-	 * If a fault is requested for an unsupported range then it is a hard
-	 * failure.
+	 * If a fault or migration is requested for an unsupported range then
+	 * it is a hard failure: -EFAULT, as without migration. Other vmas
+	 * migration can't handle get -EINVAL, and migrate_vma_setup() refuses
+	 * these ones up front with -EINVAL too.
 	 */
-	if (hmm_range_need_fault(hmm_vma_walk,
+	if (hmm_select_migrate(range) ||
+	    hmm_range_need_fault(hmm_vma_walk,
 				 range->hmm_pfns +
 					 ((start - range->start) >> PAGE_SHIFT),
 				 (end - start) >> PAGE_SHIFT, 0))
@@ -647,12 +774,12 @@ static int hmm_do_fault(struct mm_struct *mm,
 			struct hmm_vma_walk *hmm_vma_walk)
 {
 	unsigned long addr = hmm_vma_walk->last;
-	unsigned long end = hmm_vma_walk->end;
+	unsigned long end = hmm_vma_walk->fault_end;
 	unsigned int required_fault = hmm_vma_walk->required_fault;
 	unsigned int fault_flags = FAULT_FLAG_REMOTE;
 	struct vm_area_struct *vma;
 
-	if (hmm_vma_walk->locked)
+	if (hmm_vma_walk->mmlocked)
 		fault_flags |= FAULT_FLAG_ALLOW_RETRY | FAULT_FLAG_KILLABLE;
 
 	vma = vma_lookup(mm, addr);
@@ -671,8 +798,8 @@ static int hmm_do_fault(struct mm_struct *mm,
 		ret = handle_mm_fault(vma, addr, fault_flags, NULL);
 
 		if (ret & (VM_FAULT_COMPLETED | VM_FAULT_RETRY)) {
-			if (hmm_vma_walk->locked)    /* needed by sparse */
-				*hmm_vma_walk->locked = false;
+			if (hmm_vma_walk->mmlocked)    /* needed by sparse */
+				*hmm_vma_walk->mmlocked = false;
 			else
 				WARN_ON_ONCE(1);    /* broken fault handler */
 			return HMM_FAULT_UNLOCKED;
@@ -695,19 +822,63 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 {
 	struct hmm_vma_walk hmm_vma_walk = {
 		.range = range,
-		.locked = locked,
+		.mmlocked = locked,
 		.last = range->start,
 	};
-	struct mm_struct *mm = range->notifier->mm;
+	/*
+	 *  Could be serving a device fault or come from migrate
+	 *  entry point. For the former we have not resolved the vma
+	 *  yet, and the latter we don't have a notifier (but have a vma).
+	 *
+	 */
+	unsigned long prev_fault = ULONG_MAX;
+	struct mm_struct *mm;
 	int ret;
 
+	/* Checked once here, so the migration helpers can rely on it */
+	if ((range->default_flags & HMM_PFN_REQ_MIGRATE) &&
+	    WARN_ON_ONCE(!range->migrate))
+		return -EINVAL;
+	/*
+	 * From migrate_to_ram() the fault page is locked by do_swap_page():
+	 * don't start faults under it.
+	 */
+	if ((range->default_flags & HMM_PFN_REQ_MIGRATE) &&
+	    (range->default_flags & HMM_PFN_REQ_FAULT) &&
+	    hmm_migrate_fault_page(range))
+		return -EINVAL;
+	mm = hmm_range_fault_mm(range);
+
+	/* Migration is incompatible with mmap lock drop */
+	if (locked && hmm_select_migrate(range))
+		return -EINVAL;
+
 	mmap_assert_locked(mm);
 
+	/*
+	 * Migration takes its requests only from default_flags, so the input
+	 * pfns carry nothing. Clear them before the walk, so that collected
+	 * entries can be told apart reliably during it and on rollback. A
+	 * migrating call doesn't resume a previous one: the caller must
+	 * finish the previous attempt with migrate_vma_pages() and
+	 * migrate_vma_finalize() before calling again.
+	 */
+	if (hmm_select_migrate(range)) {
+		WARN_ON_ONCE(range->pfn_flags_mask);
+		WARN_ON_ONCE(range->dev_private_owner !=
+			     hmm_migrate_pgmap_owner(range));
+		memset(range->hmm_pfns, 0,
+		       ((range->end - range->start) >> PAGE_SHIFT) *
+		       sizeof(*range->hmm_pfns));
+	}
+
 	do {
 		/* If range is no longer valid force retry. */
-		if (mmu_interval_check_retry(range->notifier,
-					     range->notifier_seq))
-			return -EBUSY;
+		if (range->notifier && mmu_interval_check_retry(range->notifier,
+								range->notifier_seq)) {
+			ret =  -EBUSY;
+			break;
+		}
 		ret = walk_page_range(mm, hmm_vma_walk.last, range->end,
 				      &hmm_walk_ops, &hmm_vma_walk);
 		/*
@@ -719,12 +890,40 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		 * now-present entries.
 		 */
 		if (ret == HMM_FAULT_PENDING) {
+			/*
+			 * Don't hold the migrate invalidation across a
+			 * possibly sleeping fault; the next walk reopens it.
+			 * A migrating walk faults only while it holds no
+			 * collected folios. It can't drop the mmap lock, so a
+			 * fault that doesn't start past the previous one, which
+			 * made no progress, ends the call with -EBUSY: the
+			 * caller retries, after dropping the lock.
+			 */
+			if (hmm_select_migrate(range)) {
+				if (prev_fault != ULONG_MAX &&
+				    hmm_vma_walk.last <= prev_fault) {
+					ret = -EBUSY;
+					break;
+				}
+				prev_fault = hmm_vma_walk.last;
+			}
+			hmm_vma_migrate_disarm(&hmm_vma_walk);
 			ret = hmm_do_fault(mm, &hmm_vma_walk);
 			if (ret == HMM_FAULT_UNLOCKED) {
 				if (fatal_signal_pending(current))
 					return -EINTR;
 				return -EBUSY;
 			}
+			/*
+			 * A migrating walk's fault that made no progress ends
+			 * the call above; a fatal signal also ends a long run
+			 * of faults that do.
+			 */
+			if (ret == -EBUSY && hmm_select_migrate(range) &&
+			    fatal_signal_pending(current)) {
+				ret = -EINTR;
+				break;
+			}
 		}
 		/*
 		 * When -EBUSY is returned the loop restarts with
@@ -733,6 +932,8 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
 		 * output, and all >= are still at their input values.
 		 */
 	} while (ret == -EBUSY);
+
+	hmm_vma_post_range_fault(&hmm_vma_walk);
 	return ret;
 }
 
@@ -748,9 +949,30 @@ static int hmm_range_fault_locked(struct hmm_range *range, bool *locked)
  * -EPERM:	Invalid permission (e.g., asking for write and range is read
  *		only).
  * -EBUSY:	The range has been invalidated and the caller needs to wait for
- *		the invalidation to finish.
+ *		the invalidation to finish. When migrating, also when a fault
+ *		made no progress: the caller retries.
  * -EFAULT:     A page was requested to be valid and could not be made valid
  *              ie it has no backing VMA or it is illegal to access
+ * -ERANGE:     When migrating, the range is not covered by a single VMA
+ *              (a range starting in a hole gets -EFAULT instead).
+ * -EINTR:      When migrating, a fatal signal is pending after a fault.
+ *
+ * When migrating (HMM_PFN_REQ_MIGRATE), collection and faulting are best
+ * effort: the call can succeed with entries left without HMM_PFN_VALID, even
+ * with HMM_PFN_REQ_FAULT, so callers check each entry.
+ *
+ * With @range->notifier, the caller's invalidate callback must skip the
+ * MMU_NOTIFY_MIGRATE invalidation of a migration that this notifier itself
+ * drives (not just one with the same owner) without calling
+ * mmu_interval_set_seq(), or the call fails with -EBUSY; any other
+ * invalidation is handled as usual. The sequence then doesn't advance for
+ * this migration until migrate_vma_pages() returns, so no other user of
+ * the notifier may run meanwhile, or the migration uses a notifier of its
+ * own (see Documentation/mm/hmm.rst).
+ *
+ * On any error, including -EBUSY, nothing stays collected, so the caller
+ * doesn't call migrate_hmm_range_setup(). A migrating call clears
+ * range->hmm_pfns before the walk and does not resume a previous attempt.
  *
  * This is similar to get_user_pages(), except that it can read the page tables
  * without mutating them (ie causing faults).
-- 
2.55.0


