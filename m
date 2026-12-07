Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FD8A606A681
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=B6zBJtoR
Received: by kanga.kvack.org (Postfix)
	id 4FB216B05B2; Mon,  7 Dec 2026 01:07:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D1CC6B05B3; Mon,  7 Dec 2026 01:07:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C1686B05B4; Mon,  7 Dec 2026 01:07:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 14C7E6B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:07:34 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9011E1C4251
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:07:33 +0000 (UTC)
X-FDA: 85516155186.22.97FBA24
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf02.hostedemail.com (Postfix) with ESMTP id E607480007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:07:30 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=B6zBJtoR;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796623652;
	b=pr2jAJ2xoich7RWLqq7tm0y5NAnptbgwNXFrTW3V+aHUEwI8PXxL/SoUonYJUIAG9cSqvy
	xw30H2mU8nuvz0SjpQBKDpOIPhRf34yTzooAcOV9yxh23bUpBEWayYZA7WJNJItaG0WFmo
	/Ry9XMG9R+wWW/DKrKEbUwD4k1Xh4uQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796623652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=w06u3Y923oHdgpO+JAFJ1Aa+UUdzLQ4drro0Wc/FtAQ=;
	b=NNHsu7Pw3PyFowSM6i1NC+8dNoPduC501tEI/mJWbYyZdRkllPGM5WluyD0Gi0C8U1JjIc
	dwRGSXwAbiGz3C2CxyzYJ8eUSNhMREDHer/pRysOioPROoonKRsumH5LyySym+tvoPkbt2
	GvZHFRFZge4qvAymhUpiaBzz2BSqh7g=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=B6zBJtoR;
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38747f42472so4820648eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 22:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796623649; x=1797228449; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w06u3Y923oHdgpO+JAFJ1Aa+UUdzLQ4drro0Wc/FtAQ=;
        b=B6zBJtoRKNwjNo5UlDuJlXL3ABndjnPvXYtadSEs1LhVHXDtfCYy/rI4FTe3BKWVvK
         iWtw+Nq487AgMW/Q1Z2Mke26Fma/u+gidV8jC50pY1IFOk0ZaY/TLJhyuDM3BgLPpxhK
         eZPimiroE3iu1+BSrM+cuw5fEqY4Oj6HUlB/d4cye+skUCNsjsgE6bZBFauyzrD4Gg8h
         AKxewHWo3eVed82g6ETWSnJ6IUav6loaEBSaQjxvAJpQgYWRCiwu5lLTIiHIVI1Q8f4/
         IKlOXKPc3VsUIRppOhjgQlKACN/no7Lvqjv9fJ6Iq601z1UBMQW5pYOvEIrDOJJ+foO2
         cX6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623649; x=1797228449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w06u3Y923oHdgpO+JAFJ1Aa+UUdzLQ4drro0Wc/FtAQ=;
        b=J6nvMEfwjxNvmqeS2WlYAZHnOrj/WiVbgA8ObuA1PQyk5xrb8oNq8xEsT90Wwn0Z81
         d+nAR2TFPR4YA2BQFyLByXeJ5b/3pt9t3HVMiyevrXTFkekc61a/jpSrXp1+jvLH1Uwa
         6FpKlA2K6IRP+m0enHoe3SRJfoCdUrCr0Q9d6lNZ41Ft68mhZvMN/Ji4lYuV4svw/ICo
         iZRWBJ1EYHcwZ+9tXnqYqcdsJu9D8Ym7hQlw1CXClY02RkN9T1XqbLyQc1k28ItJR049
         P/HDRam4wPE3lPdzDKkgB2JPWp6MaK794an5S0/oAEvIqjKD6nqGl6Nxi860KemzIzZd
         TT8A==
X-Forwarded-Encrypted: i=1; AL+hErEZMTl4yuIxgeHJc6R9Nkdb+Q90rNkElOpYRbFpvnTriZj1Ju4tc4YLADZCnHuzNyn8ohU5jkbZUA==@kvack.org
X-Gm-Message-State: AB4q+uGUrvbshBgH5GKrDuZTsgZ+1bF545bkDsuiHjEEnS9W0sOlVuEc
	6Jqc5mhEjre5Udbdy0hxmeBvbuJCiXY/hkZQpgnWLOOuHIMkU1nPVvh1dvmnpmr1iTk=
X-Gm-Gg: AZFdTZdrL7weR4Agk+pRNYZDSefhaH1Q5uIWhrpG+VmbHaQFa6pULWNK3Hh0QgMFf8l
	W5iY4mhzw59SWfIcBr7p15TXpEXSnGKQp/z9R97ngSWDvPPhWa3/zqwZgWzaY83IBg3+8mSKNjj
	eHJPXD2rHfIsu/5xyRCJOJzTvw9eiHKvNAp+C2xN7cizETMZm36zVnTh+5WP9yVkp4b/XlSLCCm
	2N3RxemJO/7qanXvSinSiiFKasLr8dt/YSe/BOasKyQciRd6EmENAgV4QQA2RMpPfSZwIaYRpB/
	bFWIgxUZiKJ74CvBobWOcrexgUmUnc0kcysbMqGbdSeexs7mrCVx6h/Jjn0rnfsCv3xHnthIHAS
	Z8ijvyrpSsrcKEEDO61ImxIwyH/leOCtWWuAyO9Xv60TD20U/7HubHIjlrxJ/ReK6EdMA4FiuZC
	hrMyFWsnOUNOH8t1ol68nekdYMHr3ioM5bCdOasuDoKNIrRIO5dLWmyuH3sZdqQ8Kq/qOmAanDL
	2kv8gfphoP/iy3nOEe6Uw3jTP1PuA6xf6b3V/IxhhlScUbe4Q5Ab/LCt0JDxIZWPDPH6bg2HBki
	s1vqxUtvi1vOfBSD38isVvzvzaXQcYwkEB/Gm5s9hgU40e43CvNYUS4dY8SzOw9I1Q==
X-Received: by 2002:a05:7300:2690:b0:36c:a44c:1763 with SMTP id 5a478bee46e88-389949ce29fmr3399666eec.32.1796623649197;
        Sun, 06 Dec 2026 22:07:29 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm42439039eec.14.2026.12.06.22.07.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 22:07:28 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v3 0/3] mm: Track vmemmap optimization state in shared backing pages
Date: Mon,  7 Dec 2026 14:07:10 +0800
Message-ID: <20261207060713.11094-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E607480007
X-Rspam-User:
X-Stat-Signature: scectagdidsdrqcm7t6zrxmn7skqrmf1
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796623650-541995
X-HE-Meta: U2FsdGVkX1+EQE8xr4u61LR46l7rKSCJQflJRl5oWHcDoPJQH3nJuywerXUTAvqnoSHxVDDpcdAYjKd30KDvBzQxUgh9Zxx7DMxbdlpzgPn8VaJOqfcQ3sr6h9stfLjUqH9jbcNhAhAk1Ia+B20JcBOaKVCBTMk8hXbjcxs1GmHGyBEO3f+nKfj+dmCmrbSFmO121E5/GX/Ot5yV1U9BsFdysEb/YNOd20ksB8tDuJ4z9xfhASKgvRa77OVRZTVhTGzI9DKU+MrNmK0ejjXxv9vqFB7VW7Xhn4T1Z1adu33Fcw5nZgKlJdYeV29gUImu4RXg/5iuscB7B1z6CEWERpUe5xae6iOpbUUfhl4mu3tDVh4jGgZNgZEyUwuX35oEeBnycrnSVtAqgTNjSNIfBfwoxs2rkWiyPiKGdqoIqbhu8fGG/AjqWIL17vTzpB19eeLRUTMLn139mMjPk0TyxvMlw4hJeLHyYtmNCxqzatjokSqIHyq6dDy9UCe+jRrynUUTo7PptUuUNSW1ENP6QdyfXcyWkgaRaHNpB8ZPUrnya7Im+auk+eQqFg3NtkmegY6zXTEb9u4LOfE/6JJgOQ+8/X7FQ6ncaUHfxTSrLP/yolWRyvIWaVKPuCEDhVGCg06v55/ZdXoSQJkzbf4eoFxoRLmnSPOsnRmvSK8i7bXrapP3S68DWTJ86zZCc/7kxa5APrl05VEGaN/TGmmzD81mIVPGVcMuvyLbaFhCajAyjc19al9DCCw9tMgIrPYlFagAhqnC7tw1+pespZj0cBf7p6JNxA0AIcRbCBv2KYEKjyFDDU3XCuIFE4YEEaUlEGmK8wlhb/By3Enb0jN3PDN2NyQhryme7ceuDZ3iUwmOjQrtKfQDVoin9UFTY8uDdpYijZj9GGYr2Gst0uEtQhmEuiQqd8DRT4b7iQzDJX6hPZhvNd0N79iuPFIdyXt+ilzkhghuNxRT2yTvf8Q
 kn88Cdut
 HTwu/ZTtT9alTbT/Rhb8vmNqnpXq+skUjVuQDpQeohfzLP7EnCjo+rjPyzo7TxVoJ50ieB49udSmtwHusMtebbO3elr8Txh0lWbDKpc7fU0O7/HbecBxrP9ls8E7XDbUKA75XH0/5NeWsWdZ8gqDyg4NtEaTVz5mnpoylVzv+VkXBgiLxiPKd0CnnPcvOGRszh1hJp6C2ITdiVfyaO2KcJLC88ymNHGjvVPZOFaRVXDejAaH6Y2HoISFvXrY+riyXcDCMCUDzhLc6SUzF0qBPfsO8k/2Bqz4w0Ja49eWZQhBGhm+Z/yg0sxgKxeuNIGNlKLvzLeOwj0aou1MsGrk5QQFYvt43ekXes5pUrT2pyvTeS0518sCPDs/pQaLinHxwSL6LhoL7qE2LemYQMnw53sRagg1yeyiweq3ZuF+14CFwzjsZ0rkQ+jLfKgK4zdebgnikMvt3dFP1HSJmaaTd2BP8CGpbe9YoAbM3AC1k+c5AI2UucEmqvMjoOtKbLwG+kn7X8dRoaVY4wAoy30Pyo9ajGdhzYjeg9jqjMmDbruRJIRC1pXvIcIuUZw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Folio-based vmemmap optimization currently requires HugeTLB to maintain
HPG_vmemmap_optimized separately from the vmemmap mapping.  The runtime
update is counterintuitive: when TLB flushing is deferred, the flag must
be set before remapping so that it is copied to the replacement head
page, then cleared if optimization fails.  Boot-time HugeTLB setup also
needs an explicit transfer from section metadata into the flag.

The same representation is useful to future shared-vmemmap users [1].
The FS-DAX prototype currently determines whether a metadata page still
uses shared backing by looking up its vmemmap PTE and comparing the mapped
backing page with the shared template.  A future revision can instead
test the common flag directly through the vmemmap address, avoiding
page-table identity as the state representation for shared metadata.

Reuse PG_owner_priv_1 in the first struct page slot of each shared
backing page to record the optimization state, and provide
folio_test_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Patch 1 moves MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h, which lets
vmemmap-optimization.h include linux/mm.h.  Patch 2 introduces the
generic state representation and query.  Patch 3 switches HugeTLB to
it and removes the private flag and its explicit state updates.

[1] https://lore.kernel.org/20260903122128.12264-4-songmuchun@bytedance.com/
[2] https://lore.kernel.org/20261205121205.83068-1-songmuchun@bytedance.com/

v3:
- Patch 1: Drop the unused RISC-V vmemmap-optimization.h include and
  update the description (suggested by sashiko-bot)
- Patch 2: Replace PAGEFLAG() with page-only accessors to avoid exposing
  invalid folio accessors (suggested by sashiko-bot)
- Patch 2: Rename the common query to folio_test_vmemmap_optimized()
- Patch 3: Use the renamed folio_test_vmemmap_optimized() query

v2: https://lore.kernel.org/20261206081324.8274-1-songmuchun@bytedance.com/
- Patch 1 is new.  It moves MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h and
  drops the LoongArch include of vmemmap-optimization.h, fixing the
  circular include that broke the LoongArch build (reported by
  sashiko-bot and kernel test robot)
- Patch 2: Move PG_vmemmap_optimized to PG_owner_priv_1, since
  PG_owner_2 aliases PG_anon_exclusive on THP tail pages (reported by
  sashiko-bot)
- Patch 2: Document that folio_vmemmap_optimized() returns true only
  after the TLB flush has completed (suggested by sashiko-bot)
- Patch 3: No change.  The race between folio_vmemmap_optimized() and
  vmemmap_restore_folio() reported by sashiko-bot is fixed by [2].

v1: https://lore.kernel.org/20261204065009.1392156-1-songmuchun@bytedance.com/

Muchun Song (3):
  mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
  mm/vmemmap-optimization: track optimization state in shared vmemmap
    pages
  mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized

 arch/loongarch/include/asm/pgtable.h |  1 -
 arch/riscv/mm/init.c                 |  1 -
 include/linux/hugetlb.h              |  3 --
 include/linux/mmzone.h               |  2 ++
 include/linux/page-flags.h           |  3 ++
 include/linux/vmemmap-optimization.h | 21 +++++------
 mm/hugetlb.c                         | 15 ++++----
 mm/hugetlb_vmemmap.c                 | 52 ++++++++--------------------
 mm/memory-failure.c                  |  4 +--
 mm/sparse-vmemmap.c                  |  6 ++++
 10 files changed, 45 insertions(+), 63 deletions(-)


base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
-- 
2.54.0


