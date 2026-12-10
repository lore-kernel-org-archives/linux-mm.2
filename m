Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23BD5606A334
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS4ij0TR
Received: by kanga.kvack.org (Postfix)
	id 7DE676B05E9; Thu, 10 Dec 2026 11:00:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 768B86B088F; Thu, 10 Dec 2026 11:00:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 658226B0894; Thu, 10 Dec 2026 11:00:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3EE496B05E9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:00:37 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B33A21A0744
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:00:36 +0000 (UTC)
X-FDA: 85528536072.16.54FCA74
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0561520016
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:00:34 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BS4ij0TR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796918435;
	b=JuUmiLwQ7q2VRlE7lhuv/WbzkeNax1KKP84mNjVSvlrjhbL8srKCAYkIMH1tbOr8is0CE4
	ww+eoMD1ls93gM2HAsgzhNxHLFRZ9CNkhACbAWITypRXpgGkaAsPjt3bdc3dAtje2g1DiT
	uSAaVykpP1VcrZOwNXL9uUngq1yespE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796918435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ezTkOI+/5vSozLRY+aBPiWitz/Vok4ObpHY37wRUI8E=;
	b=cmn4bUGiWGt7iTjj71q39HFTim6ywUYDOhnexh/qqYpKWslAWYJpnQPulsGLFli0bUm1Q1
	lmbc9IXRjXOOz8tLH8mj5Df2VCLKWZ/7m0nDc+kmrF0Qeg05uF9enF0ObPU9D8SmixBFXP
	1QK+V3FzUAeq1Kkd6wOyR4f2iX0OIxw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BS4ij0TR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7CCAC62F98;
	Thu, 10 Dec 2026 16:00:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289181F00936;
	Thu, 10 Dec 2026 16:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918434;
	bh=ezTkOI+/5vSozLRY+aBPiWitz/Vok4ObpHY37wRUI8E=;
	h=From:To:Cc:Subject:Date;
	b=BS4ij0TRn2kQt7cR32QGRrU1XB/KvQVftrDUjZBX+GxrzPC5sudIw6hSCTn0tGgny
	 1OETVd0+qpGgui+R6y+qBOEGwZrIJJOBwAtWBti/xKGKMwHtpy8imIJGcP485IOVWF
	 smwEcqbZO8N8X7wOB+V2za0n9+6iL7tMKmzHUetlkiT8lOEAyKTuE7CfRdL8awSB1J
	 aLK5TM5ulxREe2vFuPH8NBsv+GwLTnb3h9BbzmBxTgPDGxxO99Bi+zXyzgz57QiQj6
	 EU+g+4jg+p7TTyztRgVMmkAFOA21QHinpIvvbLPgtGDLt3FZWEY2hgyo+xHicPAB8j
	 5o3p01k+J0ENA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [GIT PULL] Core MM fixes for 7.4-rc7
Date: Thu, 10 Dec 2026 17:00:20 +0100
Message-ID: <20261210160022.498085-1-david@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hwnhakgud49uixsa3o781fz3qjfhtc63
X-Spam-Status: No, score=-29.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0561520016
X-HE-Tag: 1796918434-152260
X-HE-Meta: U2FsdGVkX1/kcvWmXqDGbpYUKkXrrSPRI6iTdw/v92xn/OCyvw6RQNKjHPzvuzoZjd2JWLhwqsCu9BECxBSytW7fSzMAJx3oCj5P4amlyHNNkc2aCbbJzkqUOi6FHV0vw6Yi8vdJxq7WoYS9l35uwCHLVqb6UdmAW1Et7aJfaG3938JHSNC8GC5yC52jOKCfITC6CefWPx4TRhEg3pfs40hPDgV6CoCPLGeeriEvpGyL4tVzx3OcYN5O/feBCC8w81urygbsUg6cyaJeERtIKpD9f1pB0w/Invo2HUrVaM1203bDp8V9sTEIS53CXhmXyLcl31vlKk0WLM2tV1VuetJoUzEExLymtccxiPiAxe/zdnD7fyUVy9XRa2LENXr9wolVz1O72fRdtFb1CojY7qusafAFrYAkc6w3bjH4BQkZKOj1wnbAebSWgS+1WdziZABUhc63E/6MOZKj67s9FZjhkXhwGjwA//h0hazuDXvzmulLbThPGJFf7fIeqCRQAcp8/fs/vjesaOPJNlcKp3C7rF5r8Ss1jtD4XlMf01DaV7sULXTTF7m1/CyEMQiih2Bx6rGowQlUz1lQLGExSx0E0IZo4PQiN05t4TuKU9FLP6Zi+P+6eNyrXYE4+4h0SBjJtpNP/K1KUKLks67cO/dyIgQW7yiAEfl58evndDu0CnY74nMF4L3KCj9iuRpIL00cDtrWOMCuDVqB4k+NhMaE+DiAH9xAP9tvrUqIzV9JglhpajA0RLWMNcbtPCbZsNzb8jPNXdqdoHr/nHECkDa+2xUOuNBZRl+AvIld7AtT8pA6GhK/c2FN4oltH0rQMDVTKbSUjRekZLbl917GEhHbu+sTuzzHcTVI38ZjHLzFgz7iYPrJ+cqJTBGzfmyX1sbqhVxgT87AnJvMH1/SJ5R+Lz64tI4sb1pEX9FptmcTsjc3g50JIjak4GsM7NsnT9CXafMk9wYJJ00qMIe
 N94AOQ9y
 sOZTSRFG2naGq8kMdE9Jf39QNGDKLtB/bxlGqctA4SJHeFRqXsLN5NXHtSLhkOpL6Ei/H5siGnWpxT+nfKAoPOd9UH898wO8ZuOmKkJ04EfWCcJtxq29uxF710XAC7MBiNWbU7iLpwuFAcof6Q5nCyMVSzpd8k9B3MUkhDRrMEbREwHFunqUf+xKfNImDK5imknBGSmGK3vlkg5exJZ9w0zLhcw6WldA2OgpBPqXCS0MkGSeOsrqQOsCJAFj+oeCNz4gfqWk+E8hS6r4qqGsxoHPRigC/hZxq8TG4p6p7VpEUYnmQRChEl1gPkrC/ebWxl7HkouKDeVBr6mtCFEuwupXrJIH+sMDWBLIKpK7ZazW+TDfmUoG8EYXX2a1E1Lk8S75j4OPN8EwtKRfpf3OC24SWA6pqpw7nSehXzMAJWYzUlYKwIM2U05dzOCgRLLS+cnYAVvk9O/yCvL0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

please pull these core-MM fixes for 7.4-rc7.

... it's really only a single fix for a nasty TLB flushing issue that can
theoretically be triggered by unprivileged users, so I want that fixed
asap. All the other fixes that piled up can wait for the next merge window.

Cheers,

David

----------------------------------------------------------------

The following changes since commit 450bf6e1e7ece7ea8c0253886a01c663ea7bcc1b:

  Merge patch series "mm: fix deadlock on the folio lock when migrating and splitting folios" (2026-11-24 08:58:32 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git tags/mm-core-7.4-rc7

for you to fetch changes up to 40e0fcedf9c39c3a4a0100323c101506b4206394:

  mm/rmap: avoid reusing batched TLB flush generations (2026-11-26 14:16:32 +0100)

----------------------------------------------------------------
Core memory management fixes for 7.4-rc7

Fix a nasty counter overflow in our batched TLB flushing logic used when
unmapping folios (esp. during reclaim and migration). The overflow can,
in theory, be triggered by unprivileged users, leaving stale writable TLB
entries behind.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

----------------------------------------------------------------
David Hildenbrand (Arm) (1):
      mm/rmap: avoid reusing batched TLB flush generations

 include/linux/mm_inline.h |  6 +++-
 include/linux/mm_types.h  |  3 +-
 kernel/fork.c             |  2 +-
 mm/rmap.c                 | 70 +++++++++++++++++++++--------------------------
 4 files changed, 39 insertions(+), 42 deletions(-)

