Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1E7B606A324
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 20:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORPA5Kej
Received: by kanga.kvack.org (Postfix)
	id 9C1706B00EF; Thu, 24 Dec 2026 15:28:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 972166B05B0; Thu, 24 Dec 2026 15:28:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 860576B05B2; Thu, 24 Dec 2026 15:28:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5B3826B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:28:46 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B4F991A03DF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:45 +0000 (UTC)
X-FDA: 85580015010.11.43F6DA7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 3574440011
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:28:44 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ORPA5Kej;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798144124;
	b=Co1q7MtlTrLQphP43FqYCpV4s3rqNRnjhdY2nkBK4+IS9Q0DWdQO2ytivyhFmSnGRDXOpO
	eV7o61BQEAUuk9RX/FyvTdGBDusydnJDbip20oufFMvfBcySrk/6CtQJWzPVKVlbg3x13T
	knRQF7gAOCWjnTacjsSjqYvGA08isHw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798144124;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=bmiwbvMDPgQ1G/XmT4s6Vtgtxp3n85iYa/r6Cfrgm8w=;
	b=C0z2A1ZXeEBKrJ1CoKdl/Rx+7Z2y9HAc05WgyoBMhC9ScAU7erl1GbPndkQxW9frP/MoSo
	0Vy9eItEQuCbBfgyvPDt51Mo++nKBPMC2Zo5VKmIuVSeEGdgranR/tFSvzCk64E2rKi8CO
	rG7hqKXMtEmzOSBRrBHOQ+U3VCFTtRc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ORPA5Kej;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BAC840AB7;
	Thu, 24 Dec 2026 20:28:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9B921F000D9;
	Thu, 24 Dec 2026 20:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144123;
	bh=bmiwbvMDPgQ1G/XmT4s6Vtgtxp3n85iYa/r6Cfrgm8w=;
	h=From:To:Cc:Subject:Date;
	b=ORPA5Kej3ZFHQbIHtw3vxQA1LZyrrjFoW1oa/8tIN8d3G9JMlbf4VKCFBmTLEt9WC
	 WBobGaXnFmDy+04Qm/dBHfHIdFvffpWn7nCT9u7LtHM+AapEKCpBC913CilSUSUkQ+
	 dMHOGLHxFjHolpBAzxbcQ8qXy8n4hGkY+bThmfHxEm+Vy2FYjsucaheijqRoz3LxiR
	 TSiafguFtUjoa15owf53Eo1Fx01QjF5ysqfkjbZARoiThwjuakbmqrVUf0k6rltyJV
	 Fxpvz1k4xiUiO6wsrCXA9uAGcsC4+f0w2QTP5Jb+GfhtsJK1MYWFw3APB3ggERxEHb
	 MIcboUyL+ZW9g==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	catalin.marinas@arm.com,
	graf@amazon.com,
	hpa@zytor.com,
	liam@infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	mhocko@suse.com,
	msalter@redhat.com,
	nivedita@alum.mit.edu,
	vbabka@kernel.org
Subject: [PATCH v1 0/7] kho: fix vmalloc restore and harden early boot
Date: Thu, 24 Dec 2026 15:28:32 -0500
Message-ID: <20261224202839.438231-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4mwodmfo1xxy7cnh5g3g44y6iatfmi8z
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3574440011
X-HE-Tag: 1798144124-961515
X-HE-Meta: U2FsdGVkX1+iV/EE689QnuzFcqLPc7fi4yD7Va0R1r/do2NyfaPBlfsjsHStjoUJXsbJuqGU5Q6DW/qBDFpxzHJ2gtrtviQYjQWo0Ij4par6BW+51Z1iml40R1+dWWJoLxxPYT1/MEYfceFVt3mXGBEzvBZKzD2LHGWmq2ZYbun0CIZyy5542+sUcw8pPOAUbu/mPOEciw7/DmUu4JGH2m6o54LB1mmdEhIaMSm/7z/zUP4n+DYEBGpvcoZecvucODBiOwWx0ckAdUg+ikKXuQNQyOWcHJrCR7rE3XrbazOC4qGEE6WQPMg97Ic9OsR9f/NZ7qZxrJli+EeNheDTgj8bVYc2AMtqRlmqPPXpHQuiWRZlOxsx7ps3iUmNJIhqoOjytRU0rk2km01+dyRzHoWhIzmNSmAtHnOLveVmYuNw0bHIv2OEyjizHa3F47pNecwnXBF3jZiPIBz5OJpAk+Uhq4pKYn1N87iOdmispcGGEqd1D2Qmvjy2Yz/uxz3Yp5t4Iz+5gDg78jRnkEaKXQOqjsrSsJuOVCAXP9gUYLuq38CjfqGvvoT+TR0WYIrFdwyX2gFKiadGKyjjA0qBB702IRiQCojBq4ZEBxvx2rIpazqdmfdvJy5U45MWVdw3jXD99uf5f7G/eL2oVaBXnn1yoNWMiAMiXV3tI2zKhWGrVnQoB+SfToOV4SAbLPxq2RxeZrHF9gvDlWd1DpYQ9YwHUORAAdlnOiuZLUCtax7UYv9VDESYua8Z9+PRHWuA01nec0gdxhRA6pLs5fNVZlXSGRvPz1PSdgo1cpvNxnPY2zepsluRCvzbQ7Pq/aaz0zTU3cfcnAYwXS4bTiuBvU0wfpPBBnDgIEkC2AqeGFfNKRKC2FFtr+TyvmKmHm2U6gy9weKvlVFPMck3kHXdLXQ4lWVAQsbnTYwAwlJdXMP7udOL4CbXn3wg2dst7zkKu+sAk9Aal9bIhRPpy/B
 27q+9YD6
 d3YBPbxgYh9AkfPUK3N79KqnTkcmoG6wGC5sIkYHCGKOsQafvIWaMnFi5K3BSrj2/Aj7WeJiM+Zs+zTk5NuOflbkZdiD2fyJUDanPGiZVGzv7XeE9E2TCrSIrYZFiIa823YGkB4b1g1YIBnFlZPeeVAiMvzubmUqfG8gGEBy4ENyaxSa3w76jaRAjY2KkgQGTwWlg1dDf68uEivoodrE4oEdp90kgNaCpiLd+HvhYFrX7iXNLMpm0kEXhPM7NhYbiZ29q/Fk8pvjXdvQuKylSuMU1YAcgtjIpBX232501LeTzc+j1Ouua9/qVGiEhah5GMjw2/YF5ROv0AHCmCE/5jcEjW25OeoINEufROoDbhDgIno7+2i2tgg9lZPsQZq615gacqFSZZ2ibq4SSSF0SsA2LYWgi8+vKtH5LMDWeViXzpQJgedMeSL3vpQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While I was working on the kho-ro series, my AI agents found several
latent issues.

This series addresses those issues independently of kho-ro. Patches
1-4 and 7 fix specific bugs and carry Fixes: tags. I omitted the tags
from patches 5 and 6 because they harden the early boot paths against
malformed handover records.

The patches are ordered by priority, taking both impact and likelihood
into account. The two vmalloc fixes come first because both problems
can occur with valid handover data.

Patch 6 needs the helper in patch 5. Patches 3, 4 and 7 also apply to
boots without kho. The series is based on liveupdate/next.

Pasha Tatashin (7):
  kho: free restored vmalloc pages on failure
  kho: account restored vmalloc pages in NR_VMALLOC
  x86/boot: skip huge page arguments without a value
  mm/early_ioremap: check the mapping size before counting pages
  kho: validate the bootmem array address and length
  x86/boot: validate kho bootmem before choosing a KASLR slot
  x86/boot: reject out-of-range memory regions before KASLR alignment

 arch/x86/boot/compressed/kaslr.c     | 11 ++++++++++-
 include/asm-generic/kexec_handover.h | 14 ++++++++++++++
 kernel/liveupdate/kho_core.c         | 22 +++++++++++++++++++++-
 mm/early_ioremap.c                   | 21 ++++++++-------------
 4 files changed, 53 insertions(+), 15 deletions(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d

