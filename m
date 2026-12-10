Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 355E5606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2yHP5JB
Received: by kanga.kvack.org (Postfix)
	id B45426B0921; Thu, 10 Dec 2026 13:25:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF6946B0923; Thu, 10 Dec 2026 13:25:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A341C6B0924; Thu, 10 Dec 2026 13:25:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 734826B0921
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:25:26 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C88CB1207D5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:25:21 +0000 (UTC)
X-FDA: 85528900842.17.992611C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 3BE1AC000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:25:20 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a2yHP5JB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796927120;
	b=NFa2yIE5SaynmIIBuoM8vmqJl9qvF0l24Yo//jpPDMrRxzf4iF4DsPy5TuA2P43efDXVnh
	G2MlKxJjpgy3MXOyfBHlSiyuSZF5Nza46HSS7Vs/kDGDZVmGjTkh9nCk5z4GDK008HAiS2
	un6MWeBlwOyY3YjlH6JKnd3A28px5s0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796927120;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=27CtgjU2CeTvfKolDcirs4ttHX33a+weIMYhZJjL+xw=;
	b=nfRnfsewb68qVjPEEtnh1EG1mN6+XsAl8bptpu9V4guW0SH1LVPKpoekN7/mTmHUbee9mn
	GMKdxYrtKdLGiOgpGHlsjM/SyV0aAw4gAm2VD60CRTr3xAgKv0rUU3p2Nai3PcZdK3e+M5
	jX2SY6iSMxPSo3ks+/IPJXhVuVw0144=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=a2yHP5JB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F47640B2A;
	Thu, 10 Dec 2026 18:25:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A131F0092B;
	Thu, 10 Dec 2026 18:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927119;
	bh=27CtgjU2CeTvfKolDcirs4ttHX33a+weIMYhZJjL+xw=;
	h=From:To:Cc:Subject:Date;
	b=a2yHP5JByz/TI0d/jmO/fpblhfKyQmXAICJzV4kNGKJdn9Wt/F4kfuJQKjWV64OVH
	 RSRGqeyc9kiYmD2SAmAdFxi/XgCjQFK5G35GDOXEoMs2JVy3vjOMAU8ajQQcetV3Dl
	 BlBRM5aZdp7cods66+WuRnG7hU27TgdUjtUwAj87BAR51e+rva0aIpBcuoYQwPcUgu
	 F8791PuRhvhByTyzfeoZXm5NAS5DepnVZ7TE47YWMfdauASEf0HKTH0BAlxJP4PqE0
	 toWpmDR6JnRvXaVSWP0VGB2iLHAO3UJ7wkvHGOXf+HUZunPIJFg21Q/uF5EXyI0xoY
	 01D+HsGzA4bEQ==
From: Mike Rapoport <rppt@kernel.org>
To: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: [GIT PULL] memblock: updates for 7.5-rc1
Date: Thu, 10 Dec 2026 20:25:14 +0200
Message-ID: <20261210-memblock-v7.5-rc1-62e8f885b1b7@rppt>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 3BE1AC000C
X-Stat-Signature: mzqbybgojreqo5g58m14iuymnu9ify6u
X-Rspam-User:
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796927120-333574
X-HE-Meta: U2FsdGVkX19vpFGxdHysuyltJ66G6XDzMzzBU2oiYWWaBrnPNPw2Efn1OEoji1WXRqJxYhpN0hPGTXKeL3JanliyFw/Ff7uvCCidIsjyzpJU9/CHcPLdWQgUJAfS1rZgZD6naKctvK4m+vN6Nwn16cyj1rwy5ZrmPdUhQVx8F0gLPwLmcFM6g9uQft6qdyY3GcZF7ZDgOGo+rNK5VccShM0RaSMa2P2YFtB5+i55lPL8pTUz8y/aW6StU1Zx581oHAHDqmvkh8G4OEEU4tF8rmQdWc8RE+4RvnI7ezCVbhBhXZIqzlbXhAfhFPlF6aX7AfOfdfBR8AyfRrN/osSTAcgYI0mtYUdMqMGVYy0tA17BAAVuONh8lUv+L9bg9yI/ax+EIiksqln75EDGJd9pWHV9+mlKLBg3+C10Y5JgV+YyXQcBlofcXgrqzMDT7Bb9aOILrYemni5viKjj5whfkhSc0vK4y/kn7XsUQ7Yid+0YDfxJZDXsDwSiCs+kHk7+5MMkyMFEmelcmBPK+8al8qLBcPVpAPXMEejWemyIaVyfQ9XRJA6nATtTvfhyRRYyQyZiAB/Ovwj/cQI65KbU/5PgfBJQ4LAqPrSlPItmJSiY0qXexH0wvTg7efygChtj8421zZes3ZlITb9lEy2x8xPo8SA7BLfP0ADgQ9SnW9ClSqXh3Psu5ZdbG68TqltHFK1irdLGgFWhReTFykYHYR9DUYdoj1HpE13qWm7SS8MrvkADwcijRfvoUKCBEwdDhQyxp3axC5A75hXISPHVostuBjo02wArnp9y2JeQgzTWS+d65yQrL4kieFFhnUfrWxQHc/xpVH/WjdlRjVTrUAPYmamatLz+Xs27eUkpXvQdfsUJhTL5kPHPgpZqPw6X3fDZceDKaMTRs8elLt5CHTP2vasJCKNAqRzRNuiQMlT2OsBRJHZzb84sBP17r0WQTu0F9Kd3Z51Bju69x53
 RNnoiBm9
 fc40ZOBJIGCeHptuzNeOoO/RiO0DvznAj3ypM2fLFmXZCf7su+MV8J8ltvXjAOrUwYW+sjMRp+tRmls/HwrXugy7PDca4AprKS42Ntch3K0tgOzrg+OWhQHL+PcLLW4LQg0tkZin9PpX2YI8SgJouORj09BZxI0d+AunaJvgdmhOsgksHB2dGNGI79sRarQsRq5OvNDjlgS2IEuVbh+MnzUqU3h3J0wNMkHYw24JCMthUTJIrnsMJ43eSrNHFh8Jc6f1mKF9DHEF50Icj0VvmenBmEe5KxaPVHeTHaJzPrnZ2Vg7I/zCHIVCxibgY1mm7IuR6qy6TNazoV7gQmj4cJTgemdG1lIEYGBZwZ8NGZashcZaP0/JCpAOXgNOAUajE8195HnRz1HJ7E6T91j+yJBI/guE0KN+gAaNOF4usi0GOfBTHZHSrUjAiUafQvki3V81lUcs9ssMmfhJ8WBtQrh0moVogtI9+vnpKvoUESl6I7peXJrPO79gSLP7pQaLMCPFW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mm/memblock.git tags/memblock-v7.5-rc1

for you to fetch changes up to ac7c811188aff9c65e9ae64d876a5a7146e26fa2:

  mm/mm_init: don't shrink large system hash tables below low_limit (2026-12-07 17:52:39 +0200)

----------------------------------------------------------------
memblock: updates for 7.5-rc1

Non-urgent fixes:

* Make alloc_large_system_hash() respect the caller's low_limit when it
  retries a failed boot-time allocation with smaller tables. UDP and TCP
  rely on that limit, and smaller tables lead to memory corruption. The
  kernel now panics if it cannot allocate at least low_limit entries
* On a KHO boot, fail reserve_mem for regions that cannot be restored
  from the previous kernel instead of allocating new ones
* Avoid overflow in kernelcore= and movablecore= percentage calculations
  that resulted in wrong zone boundaries on 32-bit kernels
* Fix the "reserved" value in the "Memory:" boot message with
  hugetlb_cma_only
* Fix a leak of the distance table copy on an error path in NUMA
  emulation

Cleanups:

* Remove setup_node_data() from arch_numa, it initializes node data
  fields that free_area_init_node() sets later anyway
* Remove a redundant local copy of numa_nodes_parsed in
  numa_alloc_distance()
* Remove an always false nodes_empty() check in numa_init() in arch_numa
* memblock tests: add a missing newline at the end of linux/mutex.h

----------------------------------------------------------------
Amir Hosseini (1):
      mm/mm_init: don't shrink large system hash tables below low_limit

Artem Novak (1):
      memblock: add missing newline to mutex.h

Avi Weiss (1):
      mm/mm_init: avoid overflow in percentage-based core sizing

Chris Mason (1):
      mm/mm_init: don't subtract managed CMA pages twice

Jose A. Perez de Azpillaga (1):
      memblock: don't allocate new reserve_mem regions on a KHO boot

Mike Rapoport (Microsoft) (1):
      mm/fake-numa: fix leak of the distance table copy on errors

Sang-Heon Jeon (3):
      arch_numa: remove setup_node_data()
      mm: numa_memblks: remove local copy of numa_nodes_parsed
      arch_numa: remove redundant nodes_empty() check in numa_init()

 mm/arch_numa.c                       | 26 +-------------------------
 mm/memblock.c                        | 12 +++++++++++-
 mm/mm_init.c                         | 21 ++++++++++++++-------
 mm/numa_emulation.c                  |  1 +
 mm/numa_memblks.c                    |  5 +----
 tools/testing/memblock/internal.h    | 10 ++++++++++
 tools/testing/memblock/linux/mutex.h |  2 +-
 7 files changed, 39 insertions(+), 38 deletions(-)

