Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C17FE606A686
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZOQPuSV
Received: by kanga.kvack.org (Postfix)
	id 9200D6B0612; Fri, 11 Dec 2026 11:40:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F7A56B0613; Fri, 11 Dec 2026 11:40:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 833C86B0614; Fri, 11 Dec 2026 11:40:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 61FAF6B0612
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:40:04 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E7A92A0B35
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
X-FDA: 85532264286.29.9D0745B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 48EBC10000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PZOQPuSV;
	spf=pass (imf05.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007202;
	b=FLwFPpImuHXgBvthf3ibFRr0OOiWQcXQeB5XKHMMyUSxp6pCTeUKDYYy7Zx7RfsGOlvMOd
	OWPsBh38o3lFjPCeO0P0Iobc1ePfJuhPBGx272wcP+H/yQeKxPo6+2RBDFXIjfFsgnlI+b
	3VRk1dbP1gI3e0A542lDWXhj62Q6Wmc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007202;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Qa/yEN/0nMzEzJCTw3tr+jjx1gqCIedah+GgGCQgjXM=;
	b=lNtXbAKH5R5nz6yctgaawIWMSIC7umqMLaHdUHiMi4k3s4AxPV6/BBPuUVo7CVUOuab5le
	xU1yvdW4Ffv/YLl4edLaQyxOzuV4o0/BE+3TOPOR3MJqZ2wIOWFvFRjfhNQ6kNGne1Vk4q
	JhIJY8zfzlSS4dr866CjDzvBGjM4M2U=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PZOQPuSV;
	spf=pass (imf05.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D8E94183D;
	Fri, 11 Dec 2026 16:40:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26EE1F01562;
	Fri, 11 Dec 2026 16:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007201;
	bh=Qa/yEN/0nMzEzJCTw3tr+jjx1gqCIedah+GgGCQgjXM=;
	h=From:To:Cc:Subject:Date;
	b=PZOQPuSVt65Sb+fOsSEuty2pLCBtiCiM9IMUVx1TrJUnb93epB1si3I5OQ/HmCtoX
	 nGeFRW+MWB56oF4g/2R1ox6s5Rxk8NM9XnQ9t3Rbc+wY8818bUgHYbH8rzWNK623Ra
	 uE9bSnOUmeD65q6Vc2rTKWlICklDiVjFPDfeA/55SaGTbARispuXK9qwO9SbPykYAN
	 OOnKs8IKYTXdYVriCQxi28tFrbmDtJldiugeOUp2gDrqzkROIL5tPptwQTrVPAgzEg
	 Mnz3PnW1DvehOE6cr0NrRp4HVcAF5/BfkbzqNpaPLVZR+bdVA2eh4ZcGsvO3mjBPwT
	 BWxq/qS92zJHw==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 00/10] mm: zswap: batch entry freeing
Date: Fri, 11 Dec 2026 16:39:44 +0000
Message-ID: <20261211163954.2782889-1-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: n87abh3ofgmcpk78mdtxwzhjjc1asmwk
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 48EBC10000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797007202-115888
X-HE-Meta: U2FsdGVkX1+GPsW+lqIP/NddJcNTN6qzJYpcR0VS5Eg8oaGqFC14u7OK6yA3EdSiWjzDsolfgQS8Wz2IDbxjn2MlGO2q60A+aSfk9UMozCEl1/fquF7jT9E1Oo+kmxnJC2y2txnDwkPnRJlHIybSSAiNedQA/uK7wosg8U/RlgvegDcFf31rqLfMS8rgSMsd1mFNVnHmmBR9Da7sIoVn9kCAsoKHew4aTa/kLmNjjCDDyUhnqV3pr4zG69ABRlSCANcMf9RtUtEKge0XU/D71ehwRncTjdA31XYOLD47nUklzJSWuEXIa7xkF8m3nGfIghnpnJHZZJGA55KZ+ATYGSXR2CSW8MrolknHPLIZ81Ng8IDoSSm7iz2h/Foi8VkAOeU+iizhDzzfoZ81hHjhbd5JUVDbAq4ZTkG851h71dZWb4Dnf0TL3RJTXKEgPjeptstoA4pWGAjXjfnW3JCQKIZ59RFsL50T+lSOut51Cr1qo9eKx/xlmEG57LJ3hrPH3jY0ZUmKCRMVxeZZAO7K3X8jMFX6TQJ3RuE2AEo7M3vW4Qqj0cBPCI4UKVKX04DqQLd+jEN0tiPSsS8PZTsJnz5o02dmdVhmjrTwK6CVj26jtlNJGVTAXLgTiMjkxmd7uD5mXd1VV+JVYJTaCDpXKZQi01OxQD9c1eyqlV3rvzBIe/0zra8xm6aqVpywqBJ+ldqazbrteMFzdbCHWBJDKERJGGQmjcBUUIWTFX1GoDdqPYPMDkAhHR7FgZ1QZpsCDT3KMFkiif6z8hjUF6hXKclxVqTEaM35c8AHbji5ECp/pt/FGRj0/BNDOiZ/mmbrrKN/qL2yCWPNjv7K8TvyTxFRfo2wv2BWnON7efm/JE8eOdaQHyM9/7Dqx7ua+yHd9aOy6AmuZE6h4Zdelh+yFoopudKZRzblTYEysWPh+I/QsZPNPEGXDuZws+qXzoZZHsRkWyrAnV4lcrmhkYU
 rFk1Wqmh
 BDvhnnpJJMa5Xhly3wuRVE1mS9ZU71RL82qBklHEoHYLwT5zXu+9h/WN7Nberi1Qt4OOdHSPsX3xH2InKpw14U0HMr4If3yM3+Aypt55Zx2nFLBggHTTSelFyeJs5qEkCqvQZdxdw/QS6jO+VSveeurb1cyZp9hr30as03QSbXdQ7xBBVK4NNmP5fh7USfMJBQ6YiMHRJ+mYOrFxWVAitsgSzGunytZPlUn0BBZuds1hymYfuGkeC3BjtNMWf5/v7+EeAn6qmy2+j15gC9NSM0h9QXvFs8eXc9t0NrE1z3LuTOmlqb/6anB2De7ZC/y3BrLxKGHIp9dz0WBHVNxQYRnLfdbwfQWS9vAkNUpZrsFlKpLaQd7cmQz1SrXO00gUbK7xfR6N2IZNRIDUzN0BmDOG0ZRkv4kYBxzbt9YEzj7a2eQLI9/sb9GFvw6DJEt1QClzPDxuRd+Z5hCL+KIwFlGl1K10A0jRgWGC4ZE21BTnDJ+xyLljPBIlND2ARMnYTk7XZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC series speeds up freeing of zswap entries by batching multiple
operations, both on the zswap side and the zsmalloc side. On the zswap
side, the biggest gain comes from batching the LRU deletion. On the
zsmalloc side, it mostly comes from batching the class locking.

The first 3 patches can be split out and sent separately, but I wanted
to give the full picture first. This interacts with Hongfeng's series
[1] on the zram side. They both introduce zsmalloc free batching in
slightly different ways and build different optimizations on top.

Numbers for each optimization are in the relevant changelog, but here
are some summarized end-to-end numbers. Measured on a 48-vCPU Sapphire
Rapids VM (2 MiB THP, zstd):

- 16-class munmap microbenchmark [2] (48 procs x 256 MiB), plus a
  modified variant placing each process in a separate memcg:
  - shared memcg:
    - wall time: -79.6% (1427.1 -> 291.5 ms)
    - sys time: -80.4% (66.01 -> 12.94 s)
  - per-process memcgs:
    - wall time: -60.7% (354.8 -> 139.5 ms)
    - sys time: -64.3% (15.74 -> 5.62 s)

- vm-scalability usemem with the Silesia corpus [3] (shared memcg):
  - free time: -82.4% (7.51 -> 1.32 s)
  - sys time: -27.4% (652.3 -> 473.4 s)
  - wall time: -17.7% (34.76 -> 28.61 s)

- 30-process vm-scalability usemem [4] (10 GiB/proc, shared memcg):
  - free time: -88.4% (23.63 -> 2.73 s)
  - sys time: -36.2% (1742.5 -> 1111.6 s)
  - wall time: -29.4% (71.99 -> 50.85 s)

No regressions were observed on 4 KiB munmap or kernel build (kcbench)
workloads. Usemem throughput remains unchanged as it only measures the
write time.

Any feedback and/or testing is greatly appreciated.

[1] https://lore.kernel.org/linux-mm/20261211072047.1868714-1-chenhongfeng0212@gmail.com/
[2] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengchen@xiaomi.com/
[3] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNphUQnE9Bse-P5tHpQ@mail.gmail.com/
[4] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.git

Yosry Ahmed (10):
  mm: zswap: support basic batched entry freeing
  mm: zswap: batch entry freeing on invalidation
  mm: zswap: batch LRU deletion when freeing entries
  mm: zsmalloc: avoid nesting class->lock under pool->lock
  mm: zsmalloc: unify size class lookup helpers
  mm: zsmalloc: factor out locked object resolution helper
  mm: zsmalloc: factor out locked object freeing helper
  mm: zsmalloc: support batched object freeing
  mm: zsmalloc: batch size class locking when freeing
  mm: zswap: batch zsmalloc frees when freeing entries

 drivers/block/zram/zram_drv.c |   6 +-
 include/linux/zsmalloc.h      |   2 +-
 mm/zsmalloc.c                 | 245 ++++++++++++++++++++++++++++------
 mm/zswap.c                    | 160 ++++++++++++++++++----
 4 files changed, 339 insertions(+), 74 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


