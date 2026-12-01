Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A04E5606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E4HzijiR
Received: by kanga.kvack.org (Postfix)
	id A567A6B05BC; Mon, 30 Nov 2026 23:56:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E2106B05BD; Mon, 30 Nov 2026 23:56:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 880B26B05BE; Mon, 30 Nov 2026 23:56:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 55F6A6B05BC
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:56:22 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C47161C47F4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:16 +0000 (UTC)
X-FDA: 85494202752.18.B9B9958
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf20.hostedemail.com (Postfix) with ESMTP id 7E48B1C0003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:56:14 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=E4HzijiR;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf20.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100974;
	b=CrH48XyGlpRvJa3BUP0IOe0x5FoaAkboHT9aMJqf2MOYvmKmgyrhmnt92PqU3pxC4lxSlW
	gHpav5L5vubtJKV7SZMKS4kvPEeTVL7ykjf6eFWZ9A2S74ZGdiN7mHaEchUYu1AXYbsfVO
	ZrBUVpbMwpvfKgvf6C1pqq3DfXXFSNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kaDNJrRATxOTgfRuN0SnyrIe4qwAfJ6nbcYHiUlef6c=;
	b=Vom67axT4xn/nJ7D5MAprJYuEEEJVz2ByoqJdb3RIFAdQ4PtuMduC53nZ3svQM7c6ACsIM
	AMYy6e8VzIdgf8p6Ygd2qbapbcliRF5xQGc+g+16y/CMhq0jF/1Afb4fKq5Vxk4AjK5M1M
	uyOTwAFu/ZT3WdhyjL89thFP88g1jv8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=E4HzijiR;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf20.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kaDNJrRATxOTgfRuN0SnyrIe4qwAfJ6nbcYHiUlef6c=;
	b=E4HzijiR337vjh0HwxM/SiPBuEsylgzB9thR0t1xvCLTUrlPKr4xV0XwIdh2+018TB0V9W
	YGH7Vk08ss4Hm5/bNT/VUUV9J+bw3OY6mAgRcqCttJ/5DkmdkrHN6H0iNbsGDG7MA4BeqM
	R77uWtWjhfo5YbtR+iUneMBPAyYc/8k=
X-MC-Rep: binary re single
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-466-HGt1OjRnNoq5BJP-CvhtKQ-1; Tue, 1 Dec 2026 04:56:12 +0000
X-MC-Unique: HGt1OjRnNoq5BJP-CvhtKQ-1
X-Mimecast-MFC-AGG-ID: HGt1OjRnNoq5BJP-CvhtKQ_1796100971
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5bff4099b52so4761501e87.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:56:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100971; x=1796705771;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaDNJrRATxOTgfRuN0SnyrIe4qwAfJ6nbcYHiUlef6c=;
        b=g+wn1mj4AoqxpwnwWJk36E5pOBgxw+5lZUeQBtC1XED8I1kIroo5zYKAgnE4nCTEC8
         y5Uwuf9VvWHVSLoadUyTJPqveDgnaxalfrYH3Mf68vUiRR7RYyoTCLxZhDB3JsQx1CyP
         gUhmPTbk+iXdaDN4W+23/7zJGb9MJkUDTueAwcCCOc5wzqeo36cqbhHPcV40/r5CvpAC
         m8TLqNz33uKILHgdvUg1QG6NpNsZoGFT+geRX5iISAO4hum3sBOFEHLLojNsaNb/euLK
         vf3vDSucmNCsTqfkeRRq0FDwZ3UkrPWSu9S5vFz3HvrxCwVPyanxgUHepNBvjmFGQy1T
         O1LQ==
X-Gm-Message-State: APuU4Z+E4jEzPDz/T0NlNqMipHsxBpWSvzEwZipXVGf2MQ1F0wd1uRtL
	fcG6TGGpguyhgr+gHehP19F1zIfslZ6q94+axHq4CjQC+wVo+TqnBF5xvQtwdy0spDIg3DfBbqQ
	TFOjY3ARwPkhMMXh9MeCPM00Hg7yeKg73o4h74xyEMNdjfOMeW/nJ89HelarXszDWaO+xQedBhk
	bsPVuSw4LFyvuanYvQ53U+dP2VTWpc3DR9cIQm9g==
X-Gm-Gg: AZFdTZfdRlKIxNmGNSEuJeVIi92tmqRK6MVvMGdRn541+jL+pGBAEOXRNSSA5BSz4IY
	uruB7HKSALB6qGQOiKEqzrESwiDtK/tpH8XAdC6ZZAY+sW5PL5F/IG3C0FUkbj3uY4ZWVR0Mujw
	vYvY6bhDiWMU1AmIl2uh8SCDrbvAf4M3xA4/cRhB8sK7SuZiSG+ie+Xf05zT/41ile1VK7VotVI
	Rdi0R3YOe9Q191aTX/c4y6+OgsaiWwlaP9LNuVPlvZY3HNXnvpg0Sm2uswaV24OEYDuVB9GiNr/
	9CBj9Cp2EkIEFoFhc8Ehyd9gOhOu+TT2IqDUbN8hxz5LFVY5DuTCt8q6OK7Q60gJdNhrtOfBbyH
	P4mh1wDw1Y/WFKd3tTLHuqrxglzIGHz6JvYe35ubljA9D4Su97+GlbRJn6jPLW1o/Qj0syQ==
X-Received: by 2002:a05:6512:1042:b0:5c1:4c4a:f026 with SMTP id 2adb3069b0e04-5c1bc6f633dmr10865450e87.4.1796100971057;
        Mon, 30 Nov 2026 20:56:11 -0800 (PST)
X-Received: by 2002:a05:6512:1042:b0:5c1:4c4a:f026 with SMTP id 2adb3069b0e04-5c1bc6f633dmr10865421e87.4.1796100970556;
        Mon, 30 Nov 2026 20:56:10 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:10 -0800 (PST)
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
Subject: [PATCH v18 07/14] mm/hmm: migrate collection in HMM pagewalk - pmd level
Date: Tue,  1 Dec 2026 06:55:24 +0200
Message-ID: <20261201045531.3622535-8-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: aT17ClmL4mq3nNYa3uZNWSm9Z7rT8RBqsSKt74G3Vq0_1796100971
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: or9tncx6ezukyj6kh666frnrjwxi4yxe
X-Rspam-User:
X-Rspamd-Queue-Id: 7E48B1C0003
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796100974-672848
X-HE-Meta: U2FsdGVkX1/wU3O/efB5DGPQzCUNdxfctj0OiCd3YmQPcr3fQQSPbPO1nBoe+7dBCdgWnY4eCUlwMJoWNv9KaEDlHR1DHtVwSB3PIf/KjpdaJXTR5Bncb2agg1WQLrHX0UOd7yDzybH6Qat5SpQIEb9dkLoxf+ijvtfI8t/wmeX4k8pS+t+SE7kP8ndEU4X2H2pJY6ns3WftDb8etu2aOWn7m6xwbaV5SxnYEDGVlZBhMQE2kxDTX5yHZdotrBvsdB1qbq+InljFKcO+m4qMS3x4n6xDQt3ZPlYrfF+NRTmxhEq7yrvGyB5x3FSX/QbR8neA248tfWZaODYGI3nRUU4jX1UL2HhETrlGA0MJFzllC9KupRK9lFOsGgrF6u6OZI/jrwUK4SvItNi0wgsQBHu6NhgUgQBx5kWjE2A9x2U73vs4DSrFcFgPDmBk2qUKQ4P2T0oUN8CkKBjb5oVyVp3G/eVDLWzEGARMsTVR1RYyCdYf+28V/DsNQPZnld7dcHO+OUkGpc1o2UijymAvYQzm9fhiqOaL4ae3srNbxymfaDD1Mzvu9k7Wxm4QPbz5zqfJvU9G59aVHn+5aXWVChtVonib6/N8BLPXtY+wyVII1NA+0InZfKjXLO4co/oPLKN4NEXsEhUXDdNsH5IS9qOy15YCsb6XhP4KxMW01Gd8gSiaHvggyUv7HYsGmbhzj/jMikuYgbZB413MNrGCVx+jrnn04dBfS1uKlG0JXOHIE8tYclcNL5dWERQlqlXwfHB8cbYaL090eHg6983IZc82tS4vbI1uAWuMN+U2VuXahxDIPCYRF0T3LTka5f62KCh6tn01NT3WQym+C6Vhcz0/sqmPsoivf0SoZFO/cvdaGZZ/3KdM4JrbcC62K3XmqK1PNwlPTOj5quGwcjKyhcC/J2V8TV7x6fzrSMV/Vlr/bpONM024IJL0K5CRIDjuD6OryqxRH8gwOwmzrlu
 90CWyeS1
 O5KoHAVE52wtQ8Kcg2rFOVn0aKEcILunPN+PhlFhXB1Nd8lAbRZCVkFMvdL6WKuOX1/x/H7q92BirJFJnbRnDW1HO7sAisthUUFGgwzwt79q9y9LF8pELiI9v7XjV6vofZtB9nwljFZ8fs0BRaQkrcmuaRPojNCSeuLQrzZJG4ANzKD+eEuK4K9932F1qQrtVBYqYbiY6aOTYFrDtE92s5NnW48eAuVE9Mebe/5ivlPRIwj0BJQDl3e201aVm/gwG/Gj9BaBl4wZDytNXFaX1i15fIsHyg1bhfeXWuoEyF2qPAhzDoPPeYq/LIspzXyKLmOj6Vv8sfqbNIVuKL6rEUy2uSzQBl1o2tmvQnSA8BvD2EgB4TXxO3p+8YP2vGMr0jeq4nrM+4TyC9l5gx6zKMTK8HIm9VNC40vbWg4EPlsApl/w0BRmEy41Z8RiViu1tYe7Uksxgz1+ZxnKOGNR5+q5GILuZdezfUW3Juo7j9C9e9nlE9Iern3jf/guKeGvKDiCAURCMhhGC6N+Tl96vjWGjh+sXZpNcctNdtPWgwwS4x7B9GkA2f3MA3sDa5st6AOdymYLVFAbDx8qxJWNc2fAZDiNRuuG+vZuvUnXAZOpZLP5uwbGQP65VrhzqhhMpiJ5cjirAMboRptA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Implement the needed hmm_vma_handle_migrate_prepare_pmd() function
which is mostly carried over from migrate_device.c's
migrate_vma_collect_huge_pmd() function.

With HMM pagewalk based migration, the idea is that
hmm_vma_handle_*() are responsible for faulting, and the pfn
collecting part. hmm_vma_handle_migrate_prepare*() do the
migration decisions (with HMM_PFN_MIGRATE), possibly split
folios, and insert migration ptes/pmds.

Locking follows the same rules as at the pte level (see the previous
commit): only anonymous THPs are collected, and when faulting only ones
mapped by this process alone; the folio is only trylocked, a PMD-mapped
THP is collected whole behind its pmd migration entry, and when faulting
a swapcache folio still referenced by other swap entries is not
collected. On a trylock or split failure the valid pfns are kept and
nothing is migrated.

HMM pagewalk based migration is enabled in later commit, for now
hmm_select_migrate() returns MIGRATE_VMA_SELECT_NONE. The old
migrate_vma_collect_huge_pmd() is removed then. A uffd-protected huge
zero pmd is not collected, as at the pte level.

Also avoid the problems present in the migrate_vma_collect_huge_pmd()
split fallback path this HMM path supersedes:

      - extra refcount for fault_folio makes split_folio() fail
      - wrong folio unlocked after split_folio()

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
 mm/hmm.c | 162 ++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 161 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 359ed7c16f29..8a2197a4db5a 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -86,6 +86,9 @@ struct hmm_vma_walk {
 #define HMM_ASSERT_PTE_LOCKED(hmm_vma_walk, locked)		\
 	WARN_ON_ONCE((hmm_vma_walk)->ptelocked != (locked))
 
+#define HMM_ASSERT_PMD_LOCKED(hmm_vma_walk, locked)		\
+	WARN_ON_ONCE((hmm_vma_walk)->pmdlocked != (locked))
+
 #define HMM_ASSERT_UNLOCKED(hmm_vma_walk)			\
 	WARN_ON_ONCE((hmm_vma_walk)->ptelocked ||		\
 		     (hmm_vma_walk)->pmdlocked)
@@ -714,8 +717,154 @@ static int hmm_vma_handle_migrate_prepare_pmd(const struct mm_walk *walk,
 					      unsigned long end,
 					      unsigned long *hmm_pfn)
 {
-	/* Collection is implemented by later patches */
+	struct hmm_vma_walk *hmm_vma_walk = walk->private;
+	struct hmm_range *range = hmm_vma_walk->range;
+	struct migrate_vma *migrate = range->migrate;
+	struct folio *fault_folio = NULL;
+	enum migrate_vma_info minfo;
+	struct folio *folio;
+	unsigned long i;
+	pmd_t pmd;
+	int r;
+
+	/* Do we want to migrate at all? */
+	minfo = hmm_select_migrate(range);
+	if (!minfo)
+		return 0;
+
+	HMM_ASSERT_PMD_LOCKED(hmm_vma_walk, true);
+
+	fault_folio = migrate->fault_page ?
+		page_folio(migrate->fault_page) : NULL;
+
+	/*
+	 * The caller holds the pmd lock and found a huge or device private
+	 * pmd; none and migration entries it handles itself.
+	 */
+	pmd = pmdp_get(pmdp);
+
+	/* Like at the pte level, NUMA hinting (protnone) pmds are migrated */
+	if (!(hmm_pfn[0] & HMM_PFN_VALID) &&
+	    !(pmd_trans_huge(pmd) && pmd_protnone(pmd)))
+		goto out;
+
+	if (pmd_trans_huge(pmd)) {
+		folio = pmd_folio(pmd);
+		/* Like at the pte level */
+		if (folio_is_device_coherent(folio)) {
+			if (!(minfo & MIGRATE_VMA_SELECT_DEVICE_COHERENT) ||
+			    folio->pgmap->owner != migrate->pgmap_owner)
+				goto out;
+		} else {
+			if (!(minfo & MIGRATE_VMA_SELECT_SYSTEM))
+				goto out;
+			if (is_huge_zero_folio(folio)) {
+				/* See the pte level: keep a uffd-protected zero page */
+				if (userfaultfd_protected(walk->vma) &&
+				    pmd_uffd(pmd))
+					goto out;
+				return hmm_pfns_fill(start, end, hmm_vma_walk, 0);
+			}
+		}
+		/* Only anonymous memory, as at the pte level */
+		if (!folio_test_anon(folio))
+			goto out;
+		if (!hmm_migrate_collectable(range, folio_page(folio, 0),
+					     fault_folio))
+			goto out;
+
+	} else if (!pmd_present(pmd)) {
+		const softleaf_t entry = softleaf_from_pmd(pmd);
+
+		if (!softleaf_is_device_private(entry))
+			goto out;
+
+		if (!(minfo & MIGRATE_VMA_SELECT_DEVICE_PRIVATE))
+			goto out;
+
+		folio = softleaf_to_folio(entry);
+		if (folio->pgmap->owner != migrate->pgmap_owner)
+			goto out;
+		if (!hmm_migrate_collectable(range, folio_page(folio, 0),
+					     fault_folio))
+			goto out;
+	} else {
+		VM_WARN_ON_ONCE(1);
+		goto out;
+	}
+
+	folio_get(folio);
+
+	/* Can't lock it: not migrated, the valid pfns stay as reported */
+	if (folio != fault_folio && unlikely(!folio_trylock(folio))) {
+		folio_put(folio);
+		return 0;
+	}
+
+	/* Swapcache folio still referenced elsewhere: see the pte level */
+	if ((range->default_flags & HMM_PFN_REQ_FAULT) &&
+	    folio_test_swapcache(folio) && !folio_free_swap(folio)) {
+		if (folio != fault_folio)
+			folio_unlock(folio);
+		folio_put(folio);
+		return 0;
+	}
+
+	if (thp_migration_supported() &&
+	    (minfo & MIGRATE_VMA_SELECT_COMPOUND) &&
+	    (IS_ALIGNED(start, HPAGE_PMD_SIZE) &&
+	     IS_ALIGNED(end, HPAGE_PMD_SIZE))) {
+		struct page_vma_mapped_walk pvmw = {
+			.ptl = hmm_vma_walk->ptl,
+			.address = start,
+			.pmd = pmdp,
+			.vma = walk->vma,
+		};
+		bool writable = pmd_trans_huge(pmd) && pmd_write(pmd);
+
+		hmm_pfn[0] |= HMM_PFN_MIGRATE | HMM_PFN_COMPOUND;
+
+		r = set_pmd_migration_entry(&pvmw, folio_page(folio, 0));
+		if (r) {
+			hmm_pfn[0] &= ~(HMM_PFN_MIGRATE | HMM_PFN_COMPOUND);
+			goto split;	/* fall back to splitting the pmd */
+		}
+		/* Collected; a protnone pmd was not reported valid before */
+		hmm_pfn[0] |= HMM_PFN_VALID;
+		if (writable)
+			hmm_pfn[0] |= HMM_PFN_WRITE;
+		for (i = 1, start += PAGE_SIZE; start < end; start += PAGE_SIZE, i++)
+			hmm_pfn[i] &= HMM_PFN_INOUT_FLAGS;
+
+	} else {
+		goto split;		/* fall back to splitting the pmd */
+	}
+
+out:
 	return 0;
+
+split:
+	spin_unlock(hmm_vma_walk->ptl);
+	hmm_vma_walk->pmdlocked = false;
+
+	/*
+	 * folio_get() above took an extra reference. For the fault folio the
+	 * caller still holds a reference and the lock, which is the
+	 * precondition of __hmm_migrate_split_folio(), so drop the extra one.
+	 */
+	if (folio == fault_folio)
+		folio_put(folio);
+
+	/* Split failed: not migrated, the valid pfns stay as reported */
+	if (__hmm_migrate_split_folio(folio, migrate->fault_page))
+		return 0;
+
+	/* Re-walked as PTEs from start: drop the pmd-level output */
+	for (i = 0; i < (end - start) >> PAGE_SHIFT; i++)
+		hmm_pfn[i] &= HMM_PFN_INOUT_FLAGS;
+
+	hmm_vma_walk->last = start;
+	return -EBUSY;
 }
 
 /*
@@ -1194,6 +1343,17 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 			hmm_vma_walk->pmdlocked = false;
 		}
 
+		/*
+		 * hmm_vma_handle_migrate_prepare_pmd() splits the huge pmd in
+		 * place when needed and returns -EBUSY to walk the range again
+		 * as PTEs. Without a notifier that happens in the retry loop of
+		 * hmm_range_fault_locked(). With a notifier, the split's
+		 * MMU_NOTIFY_CLEAR invalidation ends the walk with -EBUSY: the
+		 * caller aborts and retries the range under its own retry policy
+		 * (timeout), at the cost of one extra pass per huge pmd split.
+		 * That is every collected THP not migrated whole with
+		 * MIGRATE_VMA_SELECT_COMPOUND.
+		 */
 		return r;
 	}
 
-- 
2.55.0


