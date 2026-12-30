Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B1B5606A6A1
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 17:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtM41RFR
Received: by kanga.kvack.org (Postfix)
	id E33E16B05B0; Wed, 30 Dec 2026 12:38:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE49C6B05B1; Wed, 30 Dec 2026 12:38:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFA096B05B2; Wed, 30 Dec 2026 12:38:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A9F156B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 12:38:01 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2B6241C4731
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:38:01 +0000 (UTC)
X-FDA: 85601357562.29.370D112
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id A5BA61C000A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 17:37:59 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JtM41RFR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798652279;
	b=Yya4zmOie5KNb5qmT9zCGnwRoD3Ap6QClHKoOZwfGruQJG6uI/KQavlWTEVH44SgL0G6R3
	bA9rcf1qP9lmJIJ09rkwaL3aSLvkc3owva467oJaMeAZH90gZVEWkFo6WAw2aoXPcAO7t4
	OLL4QvRgheG8m9yehgP1jhzoTJBsphU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798652279;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=8aCLESdIpo6Tk/B1awaSpf7bcHaATDh9xv7FQZTUePs=;
	b=bYs8hk0e44oZINOuH+H8W5wUyc6mXJoxLVOumRAW4J4CJz7gJOtugL3brS2024SvL5SPWf
	tGSPFBXHo5QdViuhpJzKPNVL31S3nEuLIuCMOblV+EH5mG+QklyXQfDY9dMKCfRS0Xc0Y+
	28pbtZ5dcMfpFsJFEfku58fIJhKS2zc=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JtM41RFR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21BD3600FC;
	Wed, 30 Dec 2026 17:37:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1BD1F000C2;
	Wed, 30 Dec 2026 17:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652278;
	bh=8aCLESdIpo6Tk/B1awaSpf7bcHaATDh9xv7FQZTUePs=;
	h=From:To:Cc:Subject:Date;
	b=JtM41RFRsDas1sygxgvYVx33wssJKDyFLofKi5g2ywp9rwXdvc17Y8Lubr1RQCTYg
	 FxldLKCYML4ZYAI5QSUJMeV7eRlsn2G7546ucdacWDhBdHBJIb25or9MJKY89xnjSh
	 tdJs/Gs4NQow2OfmHM1Io45oGvgCkRySklqA5mAiHmonOOdKzVoOCKOmnbhzx4LP5A
	 sxFHCx4ZHkKVaO1QWWSTsZ0TZdzv7aUEATBpAZ64M+8MJj1rWE8D51elA1j3MjXgPE
	 UpkF7egjnuz/RMn+bDrP7y/Wj5t5fYNjt8h/pgmQY3+iTqwJxjEKOwv6EiWpVNCdo7
	 7KHTybLzpk2SA==
From: Pasha Tatashin <tatashin@kernel.org>
To: arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: akpm@linux-foundation.org,
	graf@amazon.com,
	hpa@zytor.com,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 0/4] kho: fix vmalloc restore and harden early boot
Date: Wed, 30 Dec 2026 12:37:52 -0500
Message-ID: <20261230173756.3150552-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: pu6819n5z9jxarujent3jzt47bzyqbog
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: A5BA61C000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1798652279-207362
X-HE-Meta: U2FsdGVkX189YlhhE2esFQzEeZdhxw5dsBn1ikIXhcVe537vWu3M1h/ZvZBhprktRkc+WuyeIkYh+eP6XRVv6JHNKniaW2aOwb9qmhvy4B+2v4KUl6dMzFMUHrkU71P4ATelIIe93LCqaQ/TJJV2bJndEBfjps2Cr5MTnjWdckEnvBztG8edk1cvMHi3PNrjbSJpUD9OnZXo4abec3hYGiO51lPN9VCh70GhBNYosCb02Htd8iB6MHvdhObddyD/tS3idl0c1/Jifss0n94ERg6nyHg8/XqgitFzFGsiYzlif6BbqS2jxRYIclOYIGDbqvuWiAfzl7py2P1XzjJy4tRBBAeyBDB1+s3zzgBkVuxfSeybVAeZSjlTKT1mVnfpl3p/b2EkjOoRAW1sU9WNJ1tAVLbm6kp3A67U3NOjZ2IfCjCGadjNVzw5hmviBtHZMeToA2B9i0cxWAKT6Oh95TohjlCNWpbLqWn8sFrGS/I1Tte6yGeXiw0/gNayOs8sP++Qnt1Bo41XPz0fqG5H44/iUGXCSJADvXNOflw6bSRHACYzaB0fWRK9Z2RQYCV9NuCHlnLvdSNbL5xQE9k2dfU3n6V86YndGkdZIr17w+i9RsNTPZ2nGqV9Xemr4bjOOqJrJOk1KyG7TgHTxl8AEZgGg2A0VBD+XiktN75YKOZjWOFi8M0wFu3pULMMLAzMyVMXjJFN0hkC5pk9C5KUfYH92hUDECh0Ez4bVC4pgmzpYsGVywDDWG/a3ygU6umjYi3nJrAZqkAnkqqdMI+PaIlOfRjwRdmWV4IydVPKoo0jjtbFV71VeVJw3pJxDFacXwTKmoElFu/IH3Nf/OnfLzhfjvteUn6v+23TndNvYajCgTMsIRvtX61qAPsp4RmMc2HgdJyINvwgSiq/8xqeli1nzp6FJ9crlejW1ANzRetO/fGNHF7JLw3xKsg8JAhqcSjvCrunzOWW6quGKiz
 sV/8rCLL
 Gf8ZN8OkbRQcTS05FjqdWaKW0HnPKgffDGWSmV8ld0doxbPocIpy2cIMlwleqHYA3vUISJqbdAMxQp9uc9M05izrOecwOAOR9Gon3T4a85Y3ULiTCAIZd0oY189FhtS9e5Vo2vyYHq3XxSbLsRAxQJeLDddIlZyrCK8zfIg3q1e0h1YsLfm0GqLvaGGQFmfGH27QeKnJ37PxrH15XSmmH4yIb1oCo1SSUWlJSZu095sZ0p5/SZcS2hErp+FZYvfiOAGnsHq2bx3o+onYXAc5T1fdkx6Ra1UHwVRoa5dFdozKphxQytZkLvovlI1SKtA8T7Ve/zoyZTJOoQ3AULSCKqV1OLqf1tvLZlYicTELjEEahMD+iOpwvlychJQc3mkXe+6zonPSf8hG9t/mFS0IUGG16oWzYul1Dbe8o6hmeA4Tt1QhRWQZuDOZOsJv0+cAuHwttAMbmpK5SMzM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While I was working on the kho-ro series, my AI agents found several
latent issues.

This series addresses the kho-specific issues independently of kho-ro.
Only the second patch carries a Fixes: tag. The first patch fixes a
leak only on restore failure under memory pressure, and the last two
harden early boot against malformed bootmem handover records.

The two vmalloc fixes come first because both problems can occur with
valid handover data. The last patch needs the helper in the third. The
series is based on liveupdate/next.

Changes in v2:
- Split the generic x86/boot patches out for the tip tree and the
  mm/early_ioremap patch out for the mm tree (Mike Rapoport).
- Patch 1: drop the Fixes: tag and metadata-validity phrasing, and
  reword "Restoring a run" to reference kho_restore_pages() (Mike
  Rapoport).
- Patch 2: charge NR_VMALLOC once per contig_pages chunk instead of per
  page, and drop cond_resched() and the sched.h include (Mike Rapoport).
- Collect Chris Down's Reviewed-by and Tested-by tags on patches 1, 3,
  and 4 (omitted on patch 2 due to the code change).

v1: https://lore.kernel.org/all/20261224202839.438231-1-tatashin@kernel.org

Pasha Tatashin (4):
  kho: free restored vmalloc pages on failure
  kho: account restored vmalloc pages in NR_VMALLOC
  kho: validate the bootmem array address and length
  x86/boot: validate kho bootmem before choosing a KASLR slot

 arch/x86/boot/compressed/kaslr.c     |  5 +++++
 include/asm-generic/kexec_handover.h | 14 ++++++++++++++
 kernel/liveupdate/kho_core.c         | 19 ++++++++++++++++++-
 3 files changed, 37 insertions(+), 1 deletion(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d

