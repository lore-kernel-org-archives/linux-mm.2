Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FEF7606A6B3
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 09:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb7pE1rN
Received: by kanga.kvack.org (Postfix)
	id D9FC06B05B0; Sun, 29 Nov 2026 04:05:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D504C6B05B1; Sun, 29 Nov 2026 04:05:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C665F6B05B2; Sun, 29 Nov 2026 04:05:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A874B6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 04:05:23 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 9C3ED4055C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:05:22 +0000 (UTC)
X-FDA: 85487572884.19.F3B7971
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id D7DCA8000B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 09:05:20 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Eb7pE1rN;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795943121;
	b=krl6Pq6TjAU6+O1UreOCi9NrSml9s/BX2lsiQ8LaE7DPLKtS4xz4Qug8C1A3fOoeYPetno
	T9M1blev/2RdXXM0uX6JXYOqpTM5p6ubCKiAc/hdjkRoVDJRaG1bOQqeLV/DLTwwHppKcQ
	P+bsuX+/p6aOmgKIeJlSke8HEcMCLLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795943121;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=h/zlOeG7gYG6tKJqd2QRCFv6qh4goZwZS6A50Fgb4eM=;
	b=AnBqsX1XvXNdMN/grEUc0A8J51XhEC1RMudfZCDeCKmn49eQh+t/nTgZ1neg+3UT1757oe
	ZRfZc2NFF/MkRPURYqIf79N7G4p+XIM0KQy9plA6PN16VlRNHnDz1rZRxh534iZxhGWOza
	z/FInK51Td1/5WGbtUFI6zGqrMNBqYg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Eb7pE1rN;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6A214474E;
	Sun, 29 Nov 2026 09:05:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CED91F000C1;
	Sun, 29 Nov 2026 09:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795943119;
	bh=h/zlOeG7gYG6tKJqd2QRCFv6qh4goZwZS6A50Fgb4eM=;
	h=From:Subject:Date:To:Cc;
	b=Eb7pE1rNqC1s6EdaBtfzr1eEtSTKOMfnW/tKX/R0cgva4Rd87HCOjhNxfQF/d33lO
	 OD80xkV9cpAy//VbhfVdkuPuu6BVV+tRLTdCARKnJ5Wjr/w2vV3PF2M+CEZfnX0iuL
	 qKmpOAtAZGQr7BSN2l5r/kRVznO3rCPDKryM8BDt/KMkg1Bpy+KzxhRJFg0U23dWQ+
	 FxQiof5ZI8zlS4MgN9x7olP+QwzbBCwxN9dlSScSetgP4P9HQAcCRPyzI/sRAc3FmO
	 02bJjdWtplk0u5NaPNxR68GtQDQdBMlcMtcexQvkBsquhmCGsyvC1xls42Ew7pBnbC
	 voiMb2LAe8Zzg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 0/2] mm/filemap: two smaller fixes
Date: Sun, 29 Nov 2026 10:05:08 +0100
Message-Id: <20261129-filemap_fixes-v1-0-1546675e3c97@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXM0QqCQBBG4VcZ/msX3EkW21eJEN1mbaJMdioE8
 d2jvDx8cFaYFBVDpBVFPmr6nBDJV4R07adRnF4QCVxz8J6PLutdHv3cZV3EXA7ceg6HoQkJFWE
 u8gdEOp33tvdwk/T6TbBtXxgyhbZxAAAA
X-Change-ID: 20261129-filemap_fixes-f6281263b46c
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
 Ying Huang <huang.ying.caritas@gmail.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 ZhangPeng <zhangpeng362@huawei.com>, Hannes Reinecke <hare@suse.de>, 
 Christian Brauner <brauner@kernel.org>, 
 Luis Chamberlain <mcgrof@kernel.org>, John Garry <john.garry@linux.dev>, 
 Zhang Yi <yi.zhang@huawei.com>, Baokun Li <libaokun1@huawei.com>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, Theodore Ts'o <tytso@mit.edu>
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=886; i=david@kernel.org;
 h=from:subject:message-id; bh=9cK/eXyOC//dbzcotjKA6RPBrk1gA5/cHSDryhCdGrI=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5X5049Yd/2QOba7aHp6ZlLw4s9JXY/1WDIejZjrro+
 3905p1Q6ShlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiDScY/mlNmayVwyBpFOk6
 y0U2PW6/vnJVUwiX28wdTBO+vPm76DUjw3rFie/ynhSfLGk9u+7Vtms9ty+m/9idWXPBU6tiTqn
 OSlYA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: D7DCA8000B
X-Stat-Signature: ys5864or6ax9qfertio9ot7uct4ckdob
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795943120-912897
X-HE-Meta: U2FsdGVkX18pnX/HHRy2P06VP0/8yurGaO9af4ojgMWGHAcJkBuSPCsoYPNUFydz8OOyusNZriPl5Vb0gmQFxeoxk4JP1rvy+MZNFF2spTD7LqaBxP99hdMuD3A99dkJLT4E7rkMYB6WMyVu9nomxK3kSQsh8j8vz6DMpwqPs0Zx4XqBcxrtOCi0LUcKeHHs2FKBGfaxMZXCzw8njX6YVHRm6wJsh7dwbjmmuOi76duiIgeQyDzBiVu5buqil+/J7ubFTzeELQQPkdP97Z/Hr24M7KPG/Qk6jijEsvT9p0Zb+kpPW+VbdUtJrvyUdFBn35wsTHcqmDhjdo7oolRwZLNAOwhmx2+k2x5lVKI2qdKmrohzAqaf7+kQshbR2K96+WoTOmzbrW5PAx9nx2kbN2u3/qkjxN9iX8v8PCJaUeBBJH6/ZAdKpK5rdYv9UQIAzm1H7/Qr8WOs4odijlVWUYul5YzcFYVCsJwbuhHzgHz/w95CgYeDKnv/cXT7CcZMSeaJmmvyhJPA8Ro5Bu0oXiAz1VS45BSjVAA0paOWAEW3CbZTqxzhHwPVDVVMi1+cE8wgGwHmd5rdlUxud7BwBQr7ls5IVdhoeQvYdHMVqsOaH32edeGgifbqwFZHKK+vY52nxXmN3LBnbxYyCrvWEAqVCvN8BcRRY8Es5cHNqfn+CJoEaEUj0tbWQi8Oy6Io2RcSdUQJ+AosTvHuTNM7x/lcxJkIO7RtOCZAnWyzyIgepanvKiY6Uycfbk+QGEmBtlqXvptL1b+RIaHULt216MaM/1TaS/puy7S3dZecRcMFFF5CCIVXWScTtld05QZL8dOoGNoLSr9oLas7qld6NeLA+wz0Ed3YE02g9+E/drxDzFHXSApC03qa5xuUaDNpc2c5aq2Kk70t4xvd9yINwCWMyYYiUilew0SebUmYI4OFKEcC+xaQzl3Gz2bba1ed37Ya9LqpzO0Jskex9V1
 aG4+UhWC
 vSwtAddkwo/quOYkD2Axsh1pauR2MidHf0ONztf7d1czZq2l1x6pEVY8+LD2M8WNB/+jXuJsIkJuADXzmAoJuzv3RzSO6k7mP9QH+dM3khdaN5od5q89+eQtUVKhPRTrb1AciFko0WrLrtypkAkqmmWxuRu/tBmCrfuZ8yQs3k1p1ZHlcL/bcqPvi3jVZcOsaj0DmX7kE8w4yG7+/yYw4f+wAjJ8W4lAIW35jPiBmjqt78PVcTuDy6f/m1L26VPnve5z44AZGY7JGBLjQ5hqklCdwVleVzYPWrZJ3uwdgzJg+6ifORc+RbS0qfUpnwfrWhvPtqtgbcvS1NDHQsavn72ifll5GiVOAy2Fq1iCB8M48phC3G219oGRPvAuGNy/SmrdBsbi90y3m4Gzw/8GKERWAqp07YEMhKWkUmPMXGAf0SyZf/X+bouUKqmq7UIp2Mf+ybQpImYhnTpgbHdQ7/WSHpvRpDJIDbkTRUEmulKdum201JIzW9RpHO8lO2qneIuK0tbeAtAFZkni8tPU7adFfwJxTqEymyJEFxdQT9Yd/oETKVIzS+NUNB27ktWjZ8Nrr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

here are two fairly small pagecache-related fixes.

I was surprised to learn under which circumstances ext4 can change the
maximum folio order of a file, but I guess we just have to support that.
I have a related khugepaged fix coming up.

I ran some targeted tests, including reproducing the hang in #1,
without surprises.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
Chris Mason (1):
      mm/filemap: update the folio order range atomically

David Hildenbrand (Arm) (1):
      mm/filemap: avoid retrying faults on uffd-wp markers

 include/linux/pagemap.h | 11 +++++------
 mm/filemap.c            |  8 ++++----
 2 files changed, 9 insertions(+), 10 deletions(-)
---
base-commit: c5941b1abeffba401f7f9cbc8c4f0c5da75dcba5
change-id: 20261129-filemap_fixes-f6281263b46c

Best regards,
--  
David Hildenbrand (Arm) <david@kernel.org>


