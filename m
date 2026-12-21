Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F5DC606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 02:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=NqrAE9RD
Received: by kanga.kvack.org (Postfix)
	id EE5DF6B05B0; Sun, 20 Dec 2026 21:16:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6EAE6B05B1; Sun, 20 Dec 2026 21:16:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DABE76B05B3; Sun, 20 Dec 2026 21:16:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 736E56B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:16:56 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CE1931C4FB8
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:16:55 +0000 (UTC)
X-FDA: 85566377190.13.AA94521
Received: from mta20.hihonor.com (mta20.honor.com [81.70.206.69])
	by imf06.hostedemail.com (Postfix) with ESMTP id 0C806180005
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:16:52 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=NqrAE9RD;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf06.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797819414;
	b=bjkj60vt89NrLAyyVsh2yKzfQRAOWLRtXCL55JqgbKTQlMMNNDvmHWXWGUbCPu2/cDpnBb
	NDIlQ77GJk4UgYeZmPRoyYQwzEa1cU523nvDvz/vDKiN6h7+VBZ1thkk+2OyFG1uv9LorO
	oXkDnP+B+Zg7yNCBlbgfh+U1/l7wykQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797819414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=qX+XBkZmYQA5kMd+E6zh3xAIG3SO3Uwt439KEqS0/ik=;
	b=zkgPDVdYuqhXw0nvubM/AuzFzQkV/oD1aCwQR+5DdDlXRBILDvVPlSs/WV2U02Rf71FQ6r
	2jQFj3GCSzdazfxacAzDGp7pyEw6rIQht1Xmxh3AcwtCyQDUZhFjIZDXKU08lj7c5v5PlI
	X+fy683F7o0U01zepTJZMmL5+4am1AQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=NqrAE9RD;
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf06.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=qX+XBkZmYQA5kMd+E6zh3xAIG3SO3Uwt439KEqS0/ik=;
	b=NqrAE9RDzs7IgquE9/YP098Pjh85ta8+nWMgrxG1gIzvwlKbvBWRJWDAir7UVKyu8o6uCgclp
	NYIFBBJZ3092Xe5vVCoV3Dnhw6pIg40eyKTkh65tCrGGTZ0kZia3G5vlQ0iKRjPtCOeedwdpJ+8
	VjqaiHS2oss1yedUNGTLmzo=
Received: from TW006-1.hihonor.com (unknown [10.77.215.153])
	by mta20.hihonor.com (SkyGuard) with ESMTPS id 4jt22B4H8ZzYl50B;
	Mon, 21 Dec 2026 10:16:50 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW006-1.hihonor.com
 (10.77.215.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:16:50 +0800
Received: from hihonor.com (10.148.22.188) by TA012-1.hihonor.com
 (10.77.199.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 10:16:37 +0800
From: Zicheng Wang <wangzicheng@honor.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>
CC: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng
	<qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen
	<axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, "Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, Matthew Wilcox <willy@infradead.org>, Jan Kara
	<jack@suse.cz>, Hugh Dickins <hughd@google.com>, Johannes Weiner
	<hannes@cmpxchg.org>, Ji Zhang <zhangji1@honor.com>, Tao Wang
	<tao.wangtao@honor.com>, Kunli Lin <linkunli@honor.com>, <linux-mm@kvack.org>
Subject: [PATCH v3 0/2] mm: remove the raw PG_referenced setters
Date: Mon, 21 Dec 2026 10:16:42 +0800
Message-ID: <20261221021644.2890982-1-wangzicheng@honor.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TW005.hihonor.com (10.72.0.123) To TA012-1.hihonor.com
 (10.77.199.132)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wez5u3phttxwd7bzmy3xhdscxfusd5sh
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0C806180005
X-HE-Tag: 1797819412-306534
X-HE-Meta: U2FsdGVkX1+AIfDP/gekRPEhj2Dw3r2I4+PzipZUK61DIm1i26/ZTtaegtaAqApPV/qMs2uzKtso88Kdzq41GZ2ixIBWetYvb5NjXbmVnIEDk1GmsIQsll5Lh73ztYqcpvy30tQJZ9H8bIGsK9igs9AtT3MBXcqsS3+KFcUAMksj/UasgKwk5kzIbwfMgE5njI2b7px+yNcs+0l/W7g42uEFpi3kg3nF53Ndss7k7jMEnOXeBgOoGQupFtMFqHKhp+nntlZYvFso0xWlyIXHLSNG1UZnHG3jYZt3PvVAPYRIyTc2vLEt4hV1lPrrD0QKoiJCRs8m7MP75xPuHqccVRs9yGgV0aYukTTTLo60zeTDhpExibD9ReziCvfAcmc+6+3j6gYcwoxOTxArzuDSuhIdge282QSbE2sEloriSKJjVw6QAsk10NL5n/wELCMK5eqCJdv4cCYzVk/gdOSyWNf1FMPfj8hddEnnAShtVn5HJMjyPTA1260JGOBckJkuwOUHmv5ac043YeYKA1wKTXsD84Xek9ZVrH0EO/KQERbUcbfNRP0XihcVzj0qF9cRtmGDOaYFWfkYjVeJKD3ejXfHKVSQjYapEq7PJomXU4S2g5WVJLWDUe/1roTGFVesYyYmH8VbzI7mCcezxO8Gaanbceql537xhGkQBHSuEY64jk29VC9MWtDdZnRgS479wzHwbv5NCGpHrZybpNrM0dg1XY4hjHebEyqqp84RzK5aM2Rki9FNGOx/DC+t2JIT70LF7flq/VNabmT3KphBr6UdWLWFxCaTsT/usoUG4qBSVhKvCzBOGf3Oz6XSg3TrdpgNHESoW69rRIkD+N5oYAHHuheZyE2ac5q8N62/AbIzK3uYIBtM+W53MYvoqH1+vqq8MjYX86YnJe00VffhFDyCd0r+cGWhE7cODOxTrBf9dVDrB78Wkle8Tc/dWJU2YktURAzJw8u0K30VElo
 aBVlIPGY
 LgF/JJMlEzw5k2BjemxDVA2+DTj9gOeE3IMeQ/rkM417+NKHJE1nOnQFl9dCDdIb6pPFwdHmzpyuEa5Xidr5Gbv4N371Rek8kX2KBhxyGZtaeuvoNrcUKulDGJAwhNnkXtdXyp32PDNruVQxO1q3sJUcDxCyA2EnjrojiYtHnUvDfPQpeV2ijfJg0Ko39mPBvyVjtL9LI0VCEfPL4bi7EbG17kMa+S6gtVuLDgVfqbnF2Zv+m8pLWnmhvRCJIsJ/coOQJGqqsxGY/ozUGiEezMtTOaNZ8PnFfuATAPSLMw/T4DNhx4xbnrmCJ9UGF24Iy3MNtv5UUwuHDrszRK4wU4G2TR/74SyMegBet085K5xj2E8xeUN+JLk0EumNRXFY6rJlO9Bml1viJ7pfuBoocpXrkCw05d/kD5jkwpQLHEouEBaiMZrzxESh/FgVMh64pnanp5tMfhEaSRWIiZnvlHy14zfhXOgO5fl6ZKSBU8UirmtOKAvy8H+YbHcyaDswNXHqfk132f0xGb66KH4EJBTZ7JL6xmtwWci7zpupuda508XhV+vxGHGiEmEZlrfaB9qg+1P+gywA2BmoMF8DRiroeriCFCVj9EdRmyC8Gbe63BalkjXhw4tETyA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under MGLRU, PG_referenced and PG_workingset are the low two bits of
the per-folio LRU refs count, so both bits clear does not mean the
folio was not accessed: refs 4 is 0b100.  Treating them as independent
flags has already bitten twice [1][2].

folio_set_referenced() and __folio_set_referenced() are the last two
helpers that write that bit without going through the refs count.  This
series removes both: patch 1 converts the shmem.c caller, patch 2
converts the other two and splits FOLIO_FLAG(referenced) into
FOLIO_TEST_FLAG + FOLIO_CLEAR_FLAG, so the other three stay
macro-generated in page-flags.h and mm_inline.h keeps its size.

Changes in v3:

- Reword the "refs are 0" claim in patch 2: refs at the vmscan.c caller
  are not always 0 during the switching window (sashiko).
- Fix the stale "non-atomic" phrasing in the folio_mark_accessed()
  kernel-doc (sashiko).

Changes in v2:

- Drop the VM_WARN_ON_ONCE() guards and the move into mm_inline.h
  (Barry).
- Split the shmem.c conversion into its own patch (Barry, David).
- Retitle from mm/mglru to mm (David).

Link to v2:
https://lore.kernel.org/r/20261217133700.659986-1-wangzicheng@honor.com

Tested on x86_64 with CONFIG_LRU_GEN=y and =n (both DEBUG_VM=y), and in
qemu with 16 MGLRU enable/disable cycles under reclaim pressure, no
splat.

[1] https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-13-5965a96d86d0@tencent.com
[2] https://lore.kernel.org/linux-mm/20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com

Zicheng Wang (2):
  mm/shmem: use folio_inc_lru_refs_fast() for SGP_WRITE folios
  mm: remove folio_set_referenced() and __folio_set_referenced()

 include/linux/mm_inline.h  | 4 ++--
 include/linux/page-flags.h | 9 +++++++--
 mm/filemap.c               | 4 ++--
 mm/folio.c                 | 4 ++--
 mm/shmem.c                 | 3 ++-
 mm/vmscan.c                | 2 +-
 6 files changed, 16 insertions(+), 10 deletions(-)

-- 
2.43.0


