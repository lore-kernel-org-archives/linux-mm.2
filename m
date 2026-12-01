Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B22F606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aqXYE8vn
Received: by kanga.kvack.org (Postfix)
	id 092D36B05BD; Mon, 30 Nov 2026 23:56:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 042A86B05BE; Mon, 30 Nov 2026 23:56:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4CFD6B05BF; Mon, 30 Nov 2026 23:56:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 973956B05BD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:56:26 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 06E4F80989
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:26 +0000 (UTC)
X-FDA: 85494203172.16.764D3F1
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf07.hostedemail.com (Postfix) with ESMTP id 9C68840005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:23 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=aqXYE8vn;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf07.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100983;
	b=7QTyZwPmEEWm16MGhC7zo7kgR94/jn91pYtugOaU3a9/z9KwAYnuTI9RYi64V37VTY98sb
	FqznfI01YqXQFuZhUkW6nbT834XfuU1kfsi661zEKzyssWjAIkv4tQzUiOKEg5zQamflaX
	7XFxCKry/7V1uugQ5D0HuPwvF47VZYs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100983;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WIch0ldsW5VGLNMuS2KK8Mjf7IqjwsDeFrNavKl7+kk=;
	b=pInl+LZoxRPfO6wu8IQ0HqnxVUv+96Qq9PM+6viuXexumq83MDNChdRxV/8xbBjmcPtPXw
	KTxst7HIxbtY93RYNqHOw33/q6zh3NYbPj+uJtt5tFA8kb5N6YF6HUSIzxdgW/5MfvcNk/
	qVEkpAy9pfhqfZJV4cZFR3wkgZ8OlCw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=aqXYE8vn;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf07.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100983;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WIch0ldsW5VGLNMuS2KK8Mjf7IqjwsDeFrNavKl7+kk=;
	b=aqXYE8vnLOPJuyD+yDF67G5y07dhKuttFL6jDE7opR4dhvaM5MCyk9g+R1Ax+SdZobtCKp
	3BkIa5rGX4LaY0bJMaiJCiBXUXArEluw0kj9/tjuiH3UGvL7Mvi+uLv8bNzgF3i+ngZCF4
	niVW5mqxFPYi09XQJrBGgErvpjzj374=
X-MC-Rep: binary re single
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-67-btDT65O2PgCAw2-BzjBBYg-1; Tue, 1 Dec 2026 04:56:21 +0000
X-MC-Unique: btDT65O2PgCAw2-BzjBBYg-1
X-Mimecast-MFC-AGG-ID: btDT65O2PgCAw2-BzjBBYg_1796100979
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3ace21839cfso38402301fa.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:56:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100979; x=1796705779;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WIch0ldsW5VGLNMuS2KK8Mjf7IqjwsDeFrNavKl7+kk=;
        b=JWWqcrUiCM6X6t6DF75w9WdZ4EG84tD+ViBXyFeSBzEWfIGzRVaGOVgCfeqrNstfY8
         FQqxQh/atzIlJoIMwFov1lIjHGCdErlnEgZQ12Vscv/jOSuA5zrObHs7Xkq4hWPedZdQ
         ZjwS0g0FKs50I9+vVrFtO/MTm0g/ii01904zAY0J2kggWkvCqX+HiKAo6dsrJS2u79gU
         eQffZZYkS1kWHDGy+pbJi6jHufTlKdJkPAo5V7QDHHNnW5sipXKivPrCKpYpS4aod3hC
         T+rof4QzCUlihuJ3fpkR00zttJf880lv7Qqbk27dTBnddsdlrTmmIDFzi2i/8JoAfqZC
         mvow==
X-Gm-Message-State: APuU4Z9O169GzmokFYZk+lo50uGAVABy50MN6P6232IoOjT2ICF6RBt/
	adxG7jpk+G7XbkDF5LDpFDS353+AA7RSorfB8WLnPN8FOrS+oIJj5fAxf7qdpHgcY5z7A1xy0le
	QjzD6Z3LbAMiYm5jTCXlgMNBb4WwZXe15GEL7jlLr0WobDXlcIYXJtDFmPlG/SBeyj7RhgPmdO/
	nES4esNBMNkQAkOQvStm/OkdxOl2yfH0j3tYufPg==
X-Gm-Gg: AZFdTZc41LHPyQCfsmK96J9LIWewGoX7AnnrmNnFV6vLZHDBj5Bbb2hSDIv5hj7Q5Eb
	sKCzMbB/h4irydDvogrhLhMCaxri8JH46r22+BjN8BkMzqWrkAm2C8XbE2gP86+tx3IJxC35tG1
	pdQj+6soR/xQ98EFWSMTnolp/upzFGA9RWx02f+1oe/bYsWgDvPWEBO2WnhXDy9tf/mnuYdtTqP
	2kQPhnXxp3v15K1szed8YcLoKkiTnBLOIhhMkbMJowpilfyHlvV/+O/H8ZFGXZT5EkYOjG2AnH3
	1DuCMYcrW5vdS6QyFPEtKslFIS4dIUIML5dV9t588uZrpHh/sHdmu15gCFrOf2ZKDSxhrPtRikG
	0z8jValx2WD/wkgoLueb7GaHDQPrTMXW7BbpGBmAWEDbdW/PC0Fx1PNEiiPXXYV2dGjqOfg==
X-Received: by 2002:ac2:4bd2:0:b0:5c0:a67:e7d1 with SMTP id 2adb3069b0e04-5c1bc7bda01mr12413948e87.12.1796100979363;
        Mon, 30 Nov 2026 20:56:19 -0800 (PST)
X-Received: by 2002:ac2:4bd2:0:b0:5c0:a67:e7d1 with SMTP id 2adb3069b0e04-5c1bc7bda01mr12413917e87.12.1796100978817;
        Mon, 30 Nov 2026 20:56:18 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:17 -0800 (PST)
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
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Marco Pagani <marpagan@redhat.com>
Subject: [PATCH v18 10/14] lib/test_hmm: add a new testcase for the migrate on fault
Date: Tue,  1 Dec 2026 06:55:27 +0200
Message-ID: <20261201045531.3622535-11-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ANPDPB0D6b01F8VSCqcbTXJR9G2hfXZ6dOheE1tyzWs_1796100979
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hzrn6hg6o3hr86ym6u633hee5nyki6q3
X-Rspamd-Queue-Id: 9C68840005
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796100983-343802
X-HE-Meta: U2FsdGVkX1825mGRdsP+FzTnu8L1vUmanAZwpFkzi4Y9GBwr1T2jfOLAULHiboSLTHjroKS5JoK0Ht4xYjlZ1NwUtmicvMRYz1sKA59w2myTBtA+kTlhTWiLH0oO77Y/Rp9/7CrAdyc2j72GOhG2fbQc5dj3Um5/FyATWtlRT9T2aS44TQe2V9fP84KWSn2vD2EEQv3/+Uo/wfturCzHDmYEZRlwMMrvogrEovIiDog7FQfmbxESLVReH492K7l9YtdjRLoHbF6PKai0rx7ueoulIKjFp/nuxkKsboKY42ZiiE3aYkdkamLApUQfjVbnQKmoqfbNO91FzLwrgWKV1O5Stm3/S1mQLAUM8L+EHdQjV3NSgfBfwu0IpoDdbk4n1j/oC3d2Q4PSH8jrUm5WY2YgEXdIfRj7uSrJkIsIXNIdNwQyVzTGHQVN6MzG4TguoAvRuoJeZ7ftTZoWdw/Pn9CTmpcAEGhUfQUtTERay0p1sfvvyanauSgeM+mwKyGRr/HwnDpHdwOe5YQZgIzTOtLEsGNlZ8KQA3rsTzmFWaNc7thU77uWHuOay7q8TD1upPNX+1mq1Esf3Ygc5kitowOQUfVg92YT4Ogvx226ARLyCIFQOWJUftA5k3wFCY58iOu9hku7IZVlwABQxnRVa0ZY+SB2chBls9quQd2xCzMFTm+6lpY8ZIkDrpRNgpZ9KsXyrWP+FdlpmBsZ+ivcwzykSux1ScqREBrXoUYPAUheb1WbJZuAoUBRA7WlnMz3/iMzCyJWWahJIEVwgGPzlGv91bF0yOJN5ZN0Idr3I+LKxhVRSuzZhHhpyUtB7tEeMIWPcrtRJO0ruNfLWGOKG2HQcRL5hf95qB3lcUrWht36MBrAYOS6l1opZtX030itTLraQVc2XswHT2qeJ4MuEDdXDyFFsExYnvz8vQzsDb6AfmYqQjYlkyhtSwNfWI7uy6BT4MLGXPblFmectIy
 6xraZc9Q
 i2bPL9zKHiHH2JT5G25clxVsjy1zIpLcGsfmtmh1LBOo50nzfzF2eOoLt0TV5x4StzRaGNniV251NKItUxSiour86vHiE5aWbz5JijEP7f/G5zzP4cq616UO0eT2hFbWeIrbRaL8J9mwHaLZHPGzqR1EOS6WkaVfNy1LCN+DvmGDISnbIS7vLVM06+4/qf0sgdyY+OZPiQhrSKpn87eGsfqbnOT0ijyKeTSz6DCiAT3uHH69qWrWzCJlJTXaqCUQIAT+xtnlCN/pOnWJ0kE1JzuXEfv8nyj9pmk0x93SEgrtLEA8c6tzry4UW2X3unc/uMtpzxWz86aiBAhe3CTFJA0HvKYoR48i7RZNqTi/ROrQCoftN6err+zadRY/hZRJjAPqpTaok7sM826um/ys9g8txHHrXq3RaraZ3lNKGW5R3pSashtO0BPd3KHc8iVrVQT9/zVtd6439YOWSwLgojZDpBOPPrq1Wqzt3YCo0eGcTpwAy4vyjnozANc28ES0hbKKNnIO4uCdErGlGUJCU+1HkX8oThHZ4CKQIwoXqCMRaCo7dFeUgff/u7YFbrSMutJ/LgX9grpIv3T5MSmUfZW4oi4eaRkJhaaYJeEhBUdYzkvLhM9ySMcuD3p3ZDEPiu95WR2frt8tfggrnCa715u+zLt/UEKi5krWcavHkXfRQDBHZBUFjBK9EwznF7go+UpZnZRyMCB6BATeu+ipxD0/sAYUzX6MTWmtIT+5HqGTL61LSeKUEj7HhHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Enhance the hmm test driver (lib/test_hmm) with a migrate on fault
case: a single hmm_range_fault() walk with HMM_PFN_REQ_FAULT |
HMM_PFN_REQ_MIGRATE faults in and collects the range, which is then
migrated to device private memory and mapped into the dmirror page
table. The selftest leaves the first two pages unwritten, so page 0
has to be faulted in and page 1 maps the zero page.

If mmu_interval_read_retry() trips after migrate_vma_pages(), the
dmirror mapping is skipped and the -EBUSY retry re-walks. Normally the
trip comes from an unmap or zap: the migration ptes are gone,
migrate_vma_finalize() releases the destination pages and the retry
migrates again. Pages committed to device memory without a dmirror
mapping (e.g. after a huge zero pmd split in migrate_vma_insert_page())
are still consistent: that path drops the dmirror page table entries of
the range, which our own MIGRATE invalidation doesn't clear, so no entry
an earlier read stored can point at a freed source page, and a real
device would map them on its next fault. The selftest doesn't hit that
case: the unwritten pages share a pmd with written ones, so there is no
huge zero pmd.

The verification read faults such pages in, as dmirror_read() does. For
that, dmirror_do_fault() now maps the backing page of the device's own
device private pages, as __dmirror_migrate_map_locked() does. It used to
store the device private page itself, which has no memory behind it, so
dmirror_do_read() and dmirror_do_write() would access a pfn without RAM.
Like the rest of the dmirror page table handling this relies on the
dmirror's own invalidations, which skip this device's MIGRATE
invalidations, so a concurrent CPU fault migrating the page back, or a
second dmirror of the range, can leave a stale entry, as
HMM_DMIRROR_MIGRATE_TO_SYS already can; the selftests do neither.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Co-developed-by: Marco Pagani <marpagan@redhat.com>
Signed-off-by: Marco Pagani <marpagan@redhat.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 lib/test_hmm.c                         | 215 +++++++++++++++++++++++--
 lib/test_hmm_uapi.h                    |  21 +--
 tools/testing/selftests/mm/hmm-tests.c |  73 +++++++++
 3 files changed, 289 insertions(+), 20 deletions(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 63226caea5da..7b07f595273f 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -36,6 +36,7 @@
 #define DMIRROR_RANGE_FAULT_TIMEOUT	1000
 #define DEVMEM_CHUNK_SIZE		(256 * 1024 * 1024U)
 #define DEVMEM_CHUNKS_RESERVE		16
+#define PFNS_ARRAY_SIZE			64
 
 /*
  * For device_private pages, dpage is just a dummy struct page
@@ -290,6 +291,23 @@ static int dmirror_do_fault(struct dmirror *dmirror, struct hmm_range *range)
 		page = hmm_pfn_to_page(*pfns);
 		WARN_ON(!page);
 
+		/*
+		 * Device private pages are backed by system pages: map those.
+		 * Like the rest of the dmirror page table handling, this relies
+		 * on the dmirror's own invalidations, and MIGRATE invalidations
+		 * of this device are skipped. A CPU fault migrating the page
+		 * back concurrently, or a second dmirror of the same range, can
+		 * therefore leave a stale entry, as HMM_DMIRROR_MIGRATE_TO_SYS
+		 * already can. The selftests do neither.
+		 */
+		if (is_device_private_page(page)) {
+			struct folio *folio = page_folio(page);
+			struct page *rpage = BACKING_PAGE(folio_page(folio, 0));
+
+			page = folio_page(page_folio(rpage),
+					  folio_page_idx(folio, page));
+		}
+
 		entry = page;
 		if (*pfns & HMM_PFN_WRITE)
 			entry = xa_tag_pointer(entry, DPT_XA_TAG_WRITE);
@@ -355,15 +373,29 @@ static int dmirror_range_fault(struct dmirror *dmirror,
 	struct mm_struct *mm = dmirror->notifier.mm;
 	unsigned long timeout =
 		jiffies + msecs_to_jiffies(HMM_RANGE_DEFAULT_TIMEOUT);
+	bool migrate = range->default_flags & HMM_PFN_REQ_MIGRATE;
 	int ret;
 
 	while (true) {
-		if (time_after(jiffies, timeout)) {
+		/*
+		 * A migrating call returns below after one walk; its caller,
+		 * do_fault_and_migrate(), has its own retry loop and timeout.
+		 */
+		if (!migrate && time_after(jiffies, timeout)) {
 			ret = -EBUSY;
 			goto out;
 		}
 
 		range->notifier_seq = mmu_interval_read_begin(range->notifier);
+
+		/*
+		 * mmap lock held for whole migrate on fault operation. A
+		 * migrating call isn't retried here: the caller aborts the
+		 * partial migration first.
+		 */
+		if (migrate)
+			return hmm_range_fault(range);
+
 		mmap_read_lock(mm);
 		ret = hmm_range_fault(range);
 		mmap_read_unlock(mm);
@@ -994,8 +1026,12 @@ static int dmirror_atomic_map(unsigned long addr, struct page *page,
 	return 0;
 }
 
-static int dmirror_migrate_finalize_and_map(struct migrate_vma *args,
-					    struct dmirror *dmirror)
+/*
+ * Map the migrated pages into the device's page table. Caller must hold
+ * dmirror->mutex.
+ */
+static int __dmirror_migrate_map_locked(struct migrate_vma *args,
+					struct dmirror *dmirror)
 {
 	unsigned long start = args->start;
 	unsigned long end = args->end;
@@ -1005,9 +1041,6 @@ static int dmirror_migrate_finalize_and_map(struct migrate_vma *args,
 	const unsigned long start_pfn = start >> PAGE_SHIFT;
 	const unsigned long end_pfn = end >> PAGE_SHIFT;
 
-	/* Map the migrated pages into the device's page tables. */
-	mutex_lock(&dmirror->mutex);
-
 	for (pfn = start_pfn; pfn < end_pfn; pfn++, src++, dst++) {
 		struct page *dpage;
 		void *entry;
@@ -1036,17 +1069,27 @@ static int dmirror_migrate_finalize_and_map(struct migrate_vma *args,
 			if (*dst & MIGRATE_PFN_WRITE)
 				entry = xa_tag_pointer(entry, DPT_XA_TAG_WRITE);
 			entry = xa_store(&dmirror->pt, pfn + i, entry, GFP_ATOMIC);
-			if (xa_is_err(entry)) {
-				mutex_unlock(&dmirror->mutex);
+			if (xa_is_err(entry))
 				return xa_err(entry);
-			}
 		}
 	}
 
-	mutex_unlock(&dmirror->mutex);
 	return 0;
 }
 
+static int dmirror_migrate_finalize_and_map(struct migrate_vma *args,
+					    struct dmirror *dmirror)
+{
+	int ret;
+
+	/* Map the migrated pages into the device's page tables. */
+	mutex_lock(&dmirror->mutex);
+	ret = __dmirror_migrate_map_locked(args, dmirror);
+	mutex_unlock(&dmirror->mutex);
+
+	return ret;
+}
+
 static int dmirror_exclusive(struct dmirror *dmirror,
 			     struct hmm_dmirror_cmd *cmd)
 {
@@ -1379,6 +1422,154 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 	return ret;
 }
 
+static int do_fault_and_migrate(struct dmirror *dmirror, struct hmm_range *range)
+{
+	struct migrate_vma *migrate = range->migrate;
+	unsigned long timeout =
+		jiffies + msecs_to_jiffies(HMM_RANGE_DEFAULT_TIMEOUT);
+	int ret;
+
+	do {
+		mmap_read_lock(dmirror->notifier.mm);
+
+		/* Fault-in pages for migration */
+		ret = dmirror_range_fault(dmirror, range);
+		/*
+		 * Set this up even on error: hmm_range_fault() may have collected
+		 * part of the range before failing.
+		 */
+		migrate_hmm_range_setup(range);
+		if (ret) {
+			/*
+			 * dst[] entries are empty, so this marks every collected
+			 * migration as failed. finalize then restores the source
+			 * mappings and drops the associated locks/references.
+			 */
+			migrate_vma_pages(migrate);
+			migrate_vma_finalize(migrate);
+			goto unlock;
+		}
+
+		pr_debug("Migrating from sys mem to device mem\n");
+
+		dmirror_migrate_alloc_and_copy(migrate, dmirror);
+		migrate_vma_pages(migrate);
+
+		mutex_lock(&dmirror->mutex);
+		if (mmu_interval_read_retry(&dmirror->notifier,
+					    range->notifier_seq)) {
+			/*
+			 * The migration may already be committed, and our own
+			 * MIGRATE invalidation didn't clear the dmirror page
+			 * table: drop entries an earlier read left pointing at
+			 * the source pages that finalize may free.
+			 */
+			dmirror_do_update(dmirror, range->start, range->end);
+			ret = -EBUSY;
+		} else {
+			ret = __dmirror_migrate_map_locked(migrate, dmirror);
+		}
+		mutex_unlock(&dmirror->mutex);
+
+		migrate_vma_finalize(migrate);
+unlock:
+		mmap_read_unlock(dmirror->notifier.mm);
+	} while (ret == -EBUSY && !time_after(jiffies, timeout));
+
+	return ret;
+}
+
+static int dmirror_fault_and_migrate_to_device(struct dmirror *dmirror,
+					       struct hmm_dmirror_cmd *cmd)
+{
+	unsigned long start, size, end, next;
+	unsigned long *src_pfns, *dst_pfns;
+	struct migrate_vma migrate = { 0 };
+	struct hmm_range range = { 0 };
+	struct dmirror_bounce bounce;
+	int ret = 0;
+
+	/* Whole range */
+	start = cmd->addr;
+	size = cmd->npages << PAGE_SHIFT;
+	end = start + size;
+	if (end < start)
+		return -EINVAL;
+
+	if (!mmget_not_zero(dmirror->notifier.mm)) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	src_pfns = kvzalloc_objs(*src_pfns, PFNS_ARRAY_SIZE,
+				 GFP_KERNEL | __GFP_NOFAIL);
+	dst_pfns = kvzalloc_objs(*dst_pfns, PFNS_ARRAY_SIZE,
+				 GFP_KERNEL | __GFP_NOFAIL);
+
+	migrate.pgmap_owner = dmirror->mdevice;
+	migrate.src = src_pfns;
+	migrate.dst = dst_pfns;
+	migrate.flags = MIGRATE_VMA_SELECT_SYSTEM;
+
+	range.migrate = &migrate;
+	range.hmm_pfns = src_pfns;
+	range.pfn_flags_mask = 0;
+	range.default_flags = HMM_PFN_REQ_FAULT | HMM_PFN_REQ_MIGRATE;
+	range.dev_private_owner = dmirror->mdevice;
+	range.notifier = &dmirror->notifier;
+
+	for (next = start; next < end; next = range.end) {
+		range.start = next;
+		range.end = min(end, next + (PFNS_ARRAY_SIZE << PAGE_SHIFT));
+
+		pr_debug("Fault and migrate range start:%#lx end:%#lx\n",
+			 range.start, range.end);
+
+		ret = do_fault_and_migrate(dmirror, &range);
+		if (ret)
+			goto out_mmput;
+	}
+
+	/*
+	 * Return the migrated data for verification.
+	 * Only for pages in device zone
+	 */
+	ret = dmirror_bounce_init(&bounce, start, size);
+	if (ret)
+		goto out_mmput;
+
+	next = start;
+	while (1) {
+		mutex_lock(&dmirror->mutex);
+		ret = dmirror_do_read(dmirror, next, end, &bounce);
+		mutex_unlock(&dmirror->mutex);
+		if (ret != -ENOENT)
+			break;
+
+		/*
+		 * Committed to device memory but not mapped after a read_retry
+		 * trip in do_fault_and_migrate(): fault it in, as a device would.
+		 */
+		next = start + (bounce.cpages << PAGE_SHIFT);
+		ret = dmirror_fault(dmirror, next, end, false);
+		if (ret)
+			break;
+	}
+	if (ret == 0 &&
+	    copy_to_user(u64_to_user_ptr(cmd->ptr), bounce.ptr, bounce.size))
+		ret = -EFAULT;
+
+	cmd->cpages = bounce.cpages;
+	dmirror_bounce_fini(&bounce);
+
+out_mmput:
+	kvfree(src_pfns);
+	kvfree(dst_pfns);
+	mmput(dmirror->notifier.mm);
+out:
+	return ret;
+}
+
 static void dmirror_mkentry(struct dmirror *dmirror, struct hmm_range *range,
 			    unsigned char *perm, unsigned long entry)
 {
@@ -1647,6 +1838,10 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
 		ret = dmirror_migrate_to_device(dmirror, &cmd);
 		break;
 
+	case HMM_DMIRROR_MIGRATE_ON_FAULT_TO_DEV:
+		ret = dmirror_fault_and_migrate_to_device(dmirror, &cmd);
+		break;
+
 	case HMM_DMIRROR_MIGRATE_TO_SYS:
 		ret = dmirror_migrate_to_system(dmirror, &cmd);
 		break;
diff --git a/lib/test_hmm_uapi.h b/lib/test_hmm_uapi.h
index ea9b0ec404fb..67d267a3b999 100644
--- a/lib/test_hmm_uapi.h
+++ b/lib/test_hmm_uapi.h
@@ -29,16 +29,17 @@ struct hmm_dmirror_cmd {
 };
 
 /* Expose the address space of the calling process through hmm device file */
-#define HMM_DMIRROR_READ		_IOWR('H', 0x00, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_WRITE		_IOWR('H', 0x01, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_MIGRATE_TO_DEV	_IOWR('H', 0x02, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_MIGRATE_TO_SYS	_IOWR('H', 0x03, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_SNAPSHOT		_IOWR('H', 0x04, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_EXCLUSIVE		_IOWR('H', 0x05, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_CHECK_EXCLUSIVE	_IOWR('H', 0x06, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_RELEASE		_IOWR('H', 0x07, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_FLAGS		_IOWR('H', 0x08, struct hmm_dmirror_cmd)
-#define HMM_DMIRROR_READ_UNLOCKED	_IOWR('H', 0x09, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_READ			_IOWR('H', 0x00, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_WRITE			_IOWR('H', 0x01, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_MIGRATE_TO_DEV		_IOWR('H', 0x02, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_MIGRATE_TO_SYS		_IOWR('H', 0x03, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_SNAPSHOT			_IOWR('H', 0x04, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_EXCLUSIVE			_IOWR('H', 0x05, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_CHECK_EXCLUSIVE		_IOWR('H', 0x06, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_RELEASE			_IOWR('H', 0x07, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_FLAGS			_IOWR('H', 0x08, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_READ_UNLOCKED		_IOWR('H', 0x09, struct hmm_dmirror_cmd)
+#define HMM_DMIRROR_MIGRATE_ON_FAULT_TO_DEV	_IOWR('H', 0x0a, struct hmm_dmirror_cmd)
 
 #define HMM_DMIRROR_FLAG_FAIL_ALLOC	(1ULL << 0)
 
diff --git a/tools/testing/selftests/mm/hmm-tests.c b/tools/testing/selftests/mm/hmm-tests.c
index e5f273ca84c1..1d7a51bb55cd 100644
--- a/tools/testing/selftests/mm/hmm-tests.c
+++ b/tools/testing/selftests/mm/hmm-tests.c
@@ -333,6 +333,13 @@ static int hmm_migrate_sys_to_dev(int fd,
 	return hmm_dmirror_cmd(fd, HMM_DMIRROR_MIGRATE_TO_DEV, buffer, npages);
 }
 
+static int hmm_migrate_on_fault_sys_to_dev(int fd,
+					   struct hmm_buffer *buffer,
+					   unsigned long npages)
+{
+	return hmm_dmirror_cmd(fd, HMM_DMIRROR_MIGRATE_ON_FAULT_TO_DEV, buffer, npages);
+}
+
 static int hmm_migrate_dev_to_sys(int fd,
 				   struct hmm_buffer *buffer,
 				   unsigned long npages)
@@ -937,6 +944,72 @@ TEST_F(hmm, migrate)
 	hmm_buffer_free(buffer);
 }
 
+
+/*
+ * Fault and migrate anonymous memory to device private memory.
+ */
+TEST_F(hmm, migrate_on_fault)
+{
+	struct hmm_buffer *buffer;
+	unsigned long npages;
+	unsigned long size;
+	unsigned long i;
+	unsigned char *m;
+	unsigned char prot;
+	int *ptr;
+	int ret;
+	int val;
+
+	npages = ALIGN(HMM_BUFFER_SIZE, self->page_size) >> self->page_shift;
+	ASSERT_NE(npages, 0);
+	size = npages << self->page_shift;
+
+	buffer = hmm_buffer_alloc(size, size,
+				  PROT_READ | PROT_WRITE,
+				  MAP_PRIVATE | MAP_ANONYMOUS, -1);
+	ASSERT_NE(buffer, NULL);
+
+	/* No THP, which would populate the first two pages too */
+	ret = madvise(buffer->ptr, size, MADV_NOHUGEPAGE);
+	ASSERT_EQ(ret, 0);
+
+	/*
+	 * Initialize buffer in system memory but leave the first two pages
+	 * zero: page 0 stays pte_none so that hmm_range_fault() has to fault
+	 * it in, page 1 is mapped to the zero page.
+	 */
+	i = 2 * self->page_size / sizeof(*ptr);
+	for (ptr = buffer->ptr; i < size / sizeof(*ptr); ++i)
+		ptr[i] = i;
+
+	val = *(int *)(buffer->ptr + self->page_size);
+	ASSERT_EQ(val, 0);
+
+	/* Fault and migrate memory to device. */
+	ret = hmm_migrate_on_fault_sys_to_dev(self->fd, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+
+	/* Check what the device read. */
+	for (i = 0, ptr = buffer->mirror; i < 2 * self->page_size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], 0);
+	for (; i < size / sizeof(*ptr); ++i)
+		ASSERT_EQ(ptr[i], i);
+
+	/* Check the pages were migrated to this device, not just read. */
+	ret = hmm_dmirror_cmd(self->fd, HMM_DMIRROR_SNAPSHOT, buffer, npages);
+	ASSERT_EQ(ret, 0);
+	ASSERT_EQ(buffer->cpages, npages);
+	prot = hmm_is_coherent_type(variant->device_number) ?
+	       HMM_DMIRROR_PROT_DEV_COHERENT_LOCAL :
+	       HMM_DMIRROR_PROT_DEV_PRIVATE_LOCAL;
+	m = buffer->mirror;
+	for (i = 0; i < npages; ++i)
+		ASSERT_EQ(m[i] & 0xF0, prot);
+
+	hmm_buffer_free(buffer);
+}
+
 /*
  * Migrate private file memory to device private memory.
  */
-- 
2.55.0


