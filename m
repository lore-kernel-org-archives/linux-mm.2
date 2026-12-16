Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E9FC60A261F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfewXwRp
Received: by kanga.kvack.org (Postfix)
	id DF2506B05E6; Wed, 16 Dec 2026 15:03:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC95F6B05E7; Wed, 16 Dec 2026 15:03:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB90C6B05E9; Wed, 16 Dec 2026 15:03:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 941C46B05E6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:32 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0E0431C44F2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:32 +0000 (UTC)
X-FDA: 85550921064.04.FA49F86
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 25245180016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:29 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QfewXwRp;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797451410;
	b=1acan9NU13gVQWqUbTXz6R+lgORCTWx7W2ZbTX+ZtkAdtOIcXRQvn5oH9RQ/zXQEyVkw2O
	yoRlhkseU+FRttKPVi7wVXPpFC/4X+cFtmiT47ubp3Q+6Lo170nGS00YZufyNYEE1fsRIj
	zXoyFPkyRIMXAqGFTpLz8eMCQaUVqi0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451410;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=yoJ2VikKNbHfy2f4SjXpQqbeq76VbVKQtV4jDSzyHh4=;
	b=bbgdw+llEjo6lRitVIi3pYN0Xqu7SevdQL5r72wvwxS52hB/SVIqFyzOfU9FTt/U50ffjW
	E/EIyQrPoxgDZ3j0Uomb0m/RPKtXPdx6aGad/sW5x1Z9vljgE7YNXz0Toy6r/zPLGtf2nl
	d/jYdoPTQ3IiekJRyxKt6fD0rF6s2lY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QfewXwRp;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 603454228A;
	Wed, 16 Dec 2026 20:03:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9F801F01566;
	Wed, 16 Dec 2026 20:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451409;
	bh=yoJ2VikKNbHfy2f4SjXpQqbeq76VbVKQtV4jDSzyHh4=;
	h=From:Subject:Date:To:Cc;
	b=QfewXwRpVBFzlZXYD4VCmaexHzhGkA92mKd/gLrCk8oxFNgIN+b9wMZPLT6u8xWE0
	 TVRdn02thOvTcoB+lyDrxROqY9xOvkW/LTW9mUMqLdnWzB7J2L0RMFRU3Tebx2wBda
	 4t9HKmjUuk7ZfIfXPSEibXnAL1/3uLz1owzFPwlY0D8sgjc6bhK0YbMCoAW3Aylry3
	 4+YKhfAHRpyX9d8NSPRmtZtKI1eqAImIIR+C2mc0dHTjEiwTtJKVjXeYB5qtw+YY3P
	 sSNPbwTdkXW3BGMeUGfCnooHiumdKUkfrJvHe4b+I8JZI7D8HArBHeu9SEOTc1sXkM
	 CkEc9fF/zO16w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
Date: Wed, 16 Dec 2026 21:03:00 +0100
Message-Id: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQrCMBBF0V8Z3rqBJpRK8ysiJY0vOl20klEpl
 P67qMvLgbvDWJWGKDsq32q6LojiG0G+p+VGp1dEQWhD730YXNGNNua1cuxcyX46lSEw9QmN4FH
 5c0Q5X/5tr2lmfn4fOI4PyX5Yq3AAAAA=
X-Change-ID: 20261129-fixes_core_4-fc1b7f92ea6a
To: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>, 
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>, 
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Naman Jain <namjain@linux.microsoft.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>, 
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>, 
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4246; i=david@kernel.org;
 h=from:subject:message-id; bh=u2uyXAQpjS00h6/VOGf1RN95VdluB0dDWnwRALNd/Tw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKV3lUoiYk+W7+1Zf9WpdcSZuvqknYcvrwsJcFrb1qCe
 EUp75urHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzkmwPDP60TbPUs6itMxPcx
 eLCGS17zWBH/c9bNFwdFtv82O31rRRYjwxWDSpZLPukLnXN8lu15oioa1P/zyhZG1WK/mzFbzvh
 0MAEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: 25245180016
X-Rspamd-Server: rspam03
X-Stat-Signature: w5wuh13bjgkhxza5kfjepeufq768w8e6
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797451409-315358
X-HE-Meta: U2FsdGVkX184tgjbK6A0K2EO00p/FAxoO/KgLtEkdyOJ2jthS+ajNUxKsdn6Dn/KFqiL19Jr1Zc9ysNbH5oChfhXWlnFOxWaPXXJTYsg9fa0Abks9Zd4OX7m/dnDeYEzuu2I46z0Bbr9qqaBzf+aZaJdnZyu1mnqlsSV77WnRKaOXHGI1peJLYgwzp5cd2p+XB8Yiy3WwwlsV9xNBfA/TX8/Ow4Gv55SR40wwPKGE5zA0rntO6ZRl3cTOvvO4dUCWCNQTk+s6WCDlDY539eJU8IOCcqsq7pS03AE6vQy1RkwsnLwlARIfcC29O1S5mW1UaLlacI9pEb/fFateApqXfJw6Cby00/fIyNW3K3d7A5Ps0ywMSOlTYv4l+A82Na0dIJ6/Kl1Qho5qnp2xfo0vb9SPFSnp6vKv3aYXB6h4YMT6m1N2f8Bh9o5k+H0L6vgL7jeCjSSRVXr0HLwLVJ2nGwtcrG7oxMNACK66ThV7sB6yJ3YHBDMsKctiRd1DZbp0R1W2IMAUe9i/QyagzVMHfi9fW4pZok1uq68Is8eNMWa6j413nDAWDreEDK6TyPCMPhtiDdYvr2VVarivnd3ImwOc7SiqLMgrwfm/+ageitvLyeDqQ1GqPZ6kMqnPEZMkj3AFSaF5d6v1+ANcCAfOzvL13broSfeOUTF0QWrO9HpeMr1AzSdw6zYMcRNfSAR/MqrGgynQuR9+Pc0pLltL2z/ewSWaewDaDIIjeDSQwD8rMIbDuwnwt/BDraprc0NzxGXwHE81LpPs4f9wym8P3M2fH9+qDMaR+ovnXW5t3BftS9QUZkZSZTewU2XHZQbu4FanzF5kk+RCxFwPMxLOg/QS6R/rxpQsw48ua51vKZ2IQZBE3IgN7dTwTOacivqVG0UHMcvOvHZjx1pfYevaYxqs6OjXJIQ6QeOx8IzF8ipJH+9AnXmEK1CyfrI1AngeQ9nvW9IA6VapDwZ2Qc
 tTxTAd2C
 PiORnN9V/nWz1jE8g0OeEdOdjHCJsDUaj3BR62/GCVo5mo/CVlvXjLFpqP7XzmRtkZRJBvAL9lRC8XNcQ+E5xht2IwwcZBx8Nml2fbUKFwbbqSHsOaPupdnbQkqMSy69oMZ5SgsSGu4SdX2SmeYTwWx0g8u8aPhRRivKVWgaB3/sZF6bBmzt6toNcjB2luQB4XPZeiGosX+MhTl+JNOL35zd1U07ViiMLMrIAOrPdakS9n2NxX4QKcZ/89XbIUJVfxdRRLRE6NMVRALI5sG1t7MNbHAfUwO0ki4LxMz8IG6Vsvq/sC91muJg1KbQG4j8Gx5NxJmIFONw57yY/zwN3nkVcPC0MyDKWummIW0To/M/FjmJ66H/CfoMY0UkioISVeME8OJJzNDYEUv7ZMa9F/Vb6bdi0B7xYSEmu2oveoBd1bFFWt8iQw5YZzdAjRF3ozXPybbXQF9dBkx+zWK2Ay/sAGDn2uSIgtwua8ctTLhrcn1Ns17NcSTTxeQlq/sLdF+JrBr2F6hZCt5GHayOnn8RLVfFfaG6Y2XkTr0ElQi+xmdw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

here is another set of fixes for core MM that I will pick up once
ready. Nothing really urgent, mostly just low-priority things we should
be fixing.

Primarily fixes for AI-reported issues, with some fixes found while
redoing some of them properly. I include 3 patches that I rather consider
improvements than real fixes.

There are some nasty migrate_device issues, but they either need OOT
drivers or are harder to trigger with selected devices:

- "mm/migrate_device: don't block on folio locks when splitting"
- "mm/migrate_device: split PMD migration entries of all processes"

And some nasty GUP corner cases:

- "mm/gup: don't follow special PMDs and PUDs"
- "mm/gup: fail memfd_pin_folios() if folios overlap"

I did a bunch of testing (selftests, some targeted reproducers/tests).
More testing is always appreciated.

I'm planning on picking most of the stable fixes for rc1, and leaving all
the other stuff for the next merge window.

But if review takes longer, rc2 is also still appropriate for most
stable fixes in here.

So no need to rush any of this before the break.

As always, review is highly appreciated :)

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Chris Mason (5):
      mm/zone_device: clear stale page flags on reuse
      mm/huge_memory: read i_size after unmap in file splits
      mm/memory_hotplug: abort offlining when the system goes down
      mm/memory: compute vmf.pmd after checking the PUD
      mm/mempolicy: make mmap_lock waits for write killable

David Hildenbrand (Arm) (23):
      mm/migrate_device: don't block on folio locks when splitting
      mm/migrate_device: split PMD migration entries of all processes
      mm/migrate_device: fix splitting the fault folio
      mm/migrate_device: reject unaligned ranges in migrate_vma_setup()
      mm/migrate_device: account KSM zero pages that get replaced
      mm/memremap: remove the KASAN shadow under the hotplug lock on errors
      mm/userfaultfd: don't move KSM zero pages with UFFDIO_MOVE
      mm/ksm: don't merge a migrated KSM folio into another KSM folio
      mm/gup: don't follow special PMDs and PUDs
      mm/gup: don't treat truncated folios as non-secretmem in GUP-fast
      mm/gup: fail memfd_pin_folios() if folios overlap
      mm/gup: stop populating on a fatal signal
      mm/khugepaged: don't collapse anonymous memory in a reaped mm
      mm/huge_memory: deposit page table before mapping the PMD in UFFDIO_MOVE
      mm/util: don't copy a third page of an unaligned folio in snapshot_page()
      mm/shmem: don't pin inodes in the huge shrinker without __GFP_FS
      mm/shmem: don't splice zeros for a hole filled by a racing write
      mm/shmem: don't read zeros for a hole filled by a racing write
      mm/memory: fix marker drops in unmap_mapping_folio()
      mm/highmem: don't truncate offsets in zero_user_segments()
      mm/pagewalk: only walk PTE tables we observed without a VMA
      mm/migrate: reject move_pages() of more than INT_MAX pages
      mm/backing-dev: remove debugfs files before shutting down wbs

 include/linux/highmem.h |  8 ++---
 include/linux/mm.h      | 16 +++++++---
 mm/backing-dev.c        |  4 ++-
 mm/gup.c                | 47 +++++++++++++++++++--------
 mm/highmem.c            |  8 ++---
 mm/huge_memory.c        | 42 ++++++++++++++----------
 mm/internal.h           |  2 ++
 mm/khugepaged.c         |  3 ++
 mm/ksm.c                | 15 +++------
 mm/memory.c             | 69 ++++++++++++++++++++++++++-------------
 mm/memory_hotplug.c     |  7 ++++
 mm/mempolicy.c          | 13 +++++---
 mm/memremap.c           | 24 ++++++++------
 mm/migrate.c            |  3 ++
 mm/migrate_device.c     | 85 +++++++++++++++++++++++++++++++++++--------------
 mm/pagewalk.c           | 12 +++++--
 mm/shmem.c              | 37 ++++++++++++++-------
 mm/truncate.c           |  2 +-
 mm/userfaultfd.c        |  5 +++
 mm/util.c               |  2 +-
 20 files changed, 273 insertions(+), 131 deletions(-)
---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261129-fixes_core_4-fc1b7f92ea6a

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


