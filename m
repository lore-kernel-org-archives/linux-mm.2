Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F6A2606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gWt4T4Mk
Received: by kanga.kvack.org (Postfix)
	id 732306B00EF; Sun,  6 Dec 2026 03:13:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E2646B05B1; Sun,  6 Dec 2026 03:13:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D1ED6B05B2; Sun,  6 Dec 2026 03:13:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id ECC016B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:13:46 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8C152A02B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:13:46 +0000 (UTC)
X-FDA: 85512844452.07.D0D6A50
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	by imf01.hostedemail.com (Postfix) with ESMTP id 122E340003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:13:43 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=gWt4T4Mk;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796544824;
	b=wLnNQCSoYkDV01o8uxITS9WLiHTFp0BwwhOnZHHKl/5DhbIjcjfZZ2XGGxVT+dsqZ95qOJ
	uWHyyVxyNYKELrhFxXVffmhiZPqgQFaG9gDcUD0oYKQSiPM8eNiIvZGVJwSY9ReHirf82m
	YOfgiFCQ51ue7K1p/qe/PFdfWkJJeFU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796544824;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=u/MA1kEpE+iTs7Wh7lTRY5bUJB1+TXVWeeraUkcqtPY=;
	b=WlSHc9PyevWUJtwqe9q+vUv6iDjD79D4gi3GQ6EDrGpsm3T7OLy7MsA3du47TEZeSbUeyW
	uA907VfWpLXPlZEELlbnadxKbqFMssa8GGOP2FEeV704ygUcDTTHWfNxLzWZstOrdLCkR5
	uMpcq1PRoKbd2+ClZ7gQKVMeDJCQw80=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=gWt4T4Mk;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f020d0169eso11708075ad.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 00:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796544823; x=1797149623; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u/MA1kEpE+iTs7Wh7lTRY5bUJB1+TXVWeeraUkcqtPY=;
        b=gWt4T4MkDHrw4nKRnFU4n6w/i1lvuy6qtkQbjDwNXhIaFlCMfC57VspUVBATe/h8uO
         jJNBnfPdTN7lyau505dwrCb7YdbP7B33zF8Jy6+i105u8YVOFtWbU4RvuSX4K/uDQln/
         xU8H+5z7FZthH/PspjDBkaQQg/lliAbFyN8HiRsFD4vwbq6dcFwkV3kpCZ80dTLYxb6Z
         FL6doBQIfi1oWm07n3rUUSfsQ4QARLtCf2n9QgSXMZgv202w/XmYrn4vtIw5xjvfL8PS
         4ICpsq2Yt0t70u3NqVAAIAbUbJGgqQy8VfxuOrSA+AhPLaajOaGAwe9NqIU0N2dLKByM
         vTCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544823; x=1797149623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/MA1kEpE+iTs7Wh7lTRY5bUJB1+TXVWeeraUkcqtPY=;
        b=usmEu/K2fYrKVfuf2aQuxd9/BvgEW0mDiHNm6HG3jYgKxB6wFRgi3+yTAAzrhfGcgR
         eD2L+hd2rVXpD8kMtsq1gMo4Rc6n6EOwooIJ6F/pTEGslIx+BrCofhTFikt5G5WoKKh7
         hFELJpK9m5eTY1aZbWw5bMCZ4zN4dofrpnzcHN0sgi8wfKIw2yS1WC6NyhzvrsCh/ck2
         nF1fsIPSf1I2DOUYrvTy51c3W9aA6zmGMLrTxhbBr3gwUUPKCU+xUf/7QRLjjM12mXfS
         ymfSMR0L06ZPqfmamGM8+BAsclz72+J5B+fgkDOA/eyrMs33mfjFEw2q2ROPYl6QAy1o
         CyZA==
X-Forwarded-Encrypted: i=1; AL+hErFV2GGOSNGhUy1qjmW82Y+Mlq9FjWtM73S7cKpIqxKnE2AXWwojB6DHevZbTMefXBrHIklU+RS0kQ==@kvack.org
X-Gm-Message-State: AB4q+uH7sd0U//IT7cR2RVhrslYr4T8m0u0phfpvFlrr71+Zj2gB+ney
	29LuHzn26wiA7CWss2NBV0HgCyzox8WIhMzNRm5iCcin0JnZMk/TX0htHl3iAi3/Bww=
X-Gm-Gg: AZFdTZfkjrie3xkYqt5SCra8Nv6bYuM1xMjhPVUwNT47tDfh5NY1V+IRz9uPwbXoIZs
	MYkZa2dhM+w7cLRnqGfgtkaDPhzv/HqhEDn/uN+VZhhnHObdn08Tqx6BdEWkR+RC4lsFEck6bJ7
	xklDAKun1vikDRGl1+vAf9lFh0ECU07u6Es3oPTW2iHkrSryO4vz0xR1FYSykELhD/ztJoEvD7e
	V801TnegyClY7XtZpav6BT3NFd7A2uMGEBKuvwyQ9IhrBF5Tff/a2TZkELOdKPpU4VVU79UdmLM
	9lcmMv/KasPi3fjVbckxYHmeSySC88zpSwqP1l7vP3JAhXs9tLIvLuqMHfkYwHrIPI8aeXtUCtQ
	NLnIZfnENaW9LlyOTFgCG/hsOaNl5A9Tu6btAebWAa/RKZXSuVsS4lnpQccWL1ZS9Fwqx5au5bO
	d0IAMBKVQ37YHi20AZ2mVF5d58LteycXKS3vN5X42RFId68ZG/otGBbh/pPIplDbB/2is/93jN7
	wnecGkhRuc7G90Fx3mp5ut1KfD00hsmcdJcfXbQy7PlieGQodHPkBzZyh58UvPeqH4f8ReslUkQ
	XRLC66+pntc8o9HprRwkw7OTRVY4Nf104InJbXsYCy6CkDlhgzsZG1dN
X-Received: by 2002:a17:902:f54c:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f1ba1483b8mr72562535ad.14.1796544822557;
        Sun, 06 Dec 2026 00:13:42 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:b956:4650:9531:d810])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d29dsm33968655ad.37.2026.12.06.00.13.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 00:13:41 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	loongarch@lists.linux.dev,
	Huacai Chen <chenhuacai@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 0/3] mm: Track vmemmap optimization state in shared backing pages
Date: Sun,  6 Dec 2026 16:13:21 +0800
Message-ID: <20261206081324.8274-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 122E340003
X-Rspam-User:
X-Stat-Signature: d1nponachig8d59fhwb5ahopxff6tutr
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796544823-487174
X-HE-Meta: U2FsdGVkX1/MqE0rEcqm8oFrAdDcafkyk9JGcH+ooA3VnAjlQ1wEeO1oFDAOzsLV/luai3xW9A+Wf+GjhHH7KkG3n/50QoHIY1MC8w6s1i/FfBM+j+bKKrMbtev4qIJSZcwWREUrSCJmvsFtDsQAXvAi41QtKPvx8STWLnAxlqJKhBeTFkPkvV+gRJ4rGzrqltuJTAq4uI8Ma6GqGHuI4cJtIcgXoYDYPTURYulnYzOeHVmeT6fUD5Ru4qpdBZvaUXNmKuOReNhTQq9lrLOsrUP2alqUfVTVzjT148YLxWDf9eaAc84tRfFrkpmdMcvWUt+z576/VxZ8xL/9YVT4tnWWC4rIMKhsyHGpB6iE6X4i5E9/+KG37XyGW/RTfhHsq91Ug6701T+Qutr923srijZzRS829E45nqV9UjQSHQDaCcR8+hPbmcwMwwjmUqqg7G17jW+BM92JOLTMAOXbCar6sIgfJiwqA4X5nvs0q8BRpsfxxXl5W0z/lV4+/hGOzbNxcARCXczu6eO9sCVSjRqW1mE+IxIv7qjIb97+PlraWwf/xjMXPTO4LP6s3WJG7CAyFmZkLf8jOxmtH3+aQkldapH2Cbe3XhTB1tq+c2WvTeFCIOZyHPAPqkRUB4csPcOljDKDcVtpMgmZ3eDeZXAEYJs1qdCmSRfCOzeMmKWrGAKroehlk/AvZnnYx5GisglPNMHcB0nO1QwrIVjfwEkGIzUl+K6R7f1HBLvEyTtOHplQh9wIwpCGwQ+i57OM6UWTJbCvAlLZy7iTgGd/J+q9ZWJY5K0z8CdFICUaW0+iBFsTVM7Rzr9Y65oxtNSD0BAvKkllXMYCZ+yyFLsNw8SlEaZvjGkCul8npogYrw4RX3MwI6T6dy4Qq+up2gsFQamt8hnIugnBC9N+m7Oz4uj/Cn1o/ReVJ4uX48xd6oT4IqMa+fMMYa+iH9tuLGi4vzWIVs9ecRDLDTN9X+r
 n6SqDvUv
 ElWoVR3kN0TueUazw9TTG7Dd1EEkkaqm/tGEwHnUrMoamVS/AD1zRaZowhfQq1IT+Hc5vTn5wh0/uyngfY1w48mztahbCeYNNOmQ51oUNn+7q0J7BgPIJ6g1ToQsRbutJso4b1aFtFuP3DTD1DCWJsvVpoYpehHgZQJ6kf1US8p8xn3voJ5/0QQ9vvwLoAPeikH78EkF2Yj7lT1ZkPmMxXjZCFE4BMbWvUrYn2e4/3ofE2fz+lTfOm6BnAH38TzKw6Gl0ibOThN/FzdnBhVc9qa3rmVuc28V8VGP6r/1z+obx+D6IcYQB9Hxjn+9vJkViGyA7kpMW7lrDcQfSA32djYYbQAT8XL54uzc12bD17jTLaXBFoalAW5dTQHqC3NvQGRLrQB7rdafZbIESOb+nGKvgeqEzAYsJ9rpXE28Q7cI8WpTjb56J/OOkRZZjdWFOz7445rwhwvDKImoQ3jsxadDr5wXMc4Pa3rg+QQCzL5P7Y9tllNTOwJlxNGVrBroBsD0wtXLYRDbC3cTkNNoelHPJuVWXl2B/aNO/aJ9/C39153akHys/p4Eq3JzdcKUEnYit1n8M/SFLc76kerdfMxrqFUJ3K/i7uOEpQMYAxTGSIKLA47aPZ2hvmiqjBRiSf0K1SrowmxHvhGU=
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
backing page, and provide folio_vmemmap_optimized() as the common query.
Patch 1 moves MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h, which lets
vmemmap-optimization.h include linux/mm.h.  Patch 2 introduces the
generic state representation and query.  Patch 3 switches HugeTLB to
it and removes the private flag and its explicit state updates.

[1] https://lore.kernel.org/20260903122128.12264-4-songmuchun@bytedance.com/
[2] https://lore.kernel.org/20261205121205.83068-1-songmuchun@bytedance.com/

v2:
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
 include/linux/hugetlb.h              |  3 --
 include/linux/mmzone.h               |  2 ++
 include/linux/page-flags.h           |  6 ++++
 include/linux/vmemmap-optimization.h | 21 +++++++------
 mm/hugetlb.c                         | 15 ++++-----
 mm/hugetlb_vmemmap.c                 | 47 ++++++----------------------
 mm/memory-failure.c                  |  4 +--
 mm/sparse-vmemmap.c                  |  1 +
 9 files changed, 38 insertions(+), 62 deletions(-)


base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
-- 
2.54.0


