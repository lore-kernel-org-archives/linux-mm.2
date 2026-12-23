Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9630B606A686
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wm2k3zCO
Received: by kanga.kvack.org (Postfix)
	id 607EC6B00EF; Wed, 23 Dec 2026 17:51:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5DF446B05B0; Wed, 23 Dec 2026 17:51:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F5B86B05B2; Wed, 23 Dec 2026 17:51:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 127536B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:28 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7123F160906
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:27 +0000 (UTC)
X-FDA: 85576745814.25.87E4D7B
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	by imf26.hostedemail.com (Postfix) with ESMTP id 9751C140006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:25 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Wm2k3zCO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.181 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066285;
	b=lmoZ4VwUl+hcz2435Yzbq3lMe520Oc1KogZGyfWj5WJgsbZxKFuuLSXUwUl3ZrEYIlr5Tv
	nLamxJcZIURNPolUIqACbRDlAPqrPWKvCxz7aEhTEX1usHCRHwudrAP/GO1fppOaoChGlA
	S9zCaSsRpTislSprmRwFn71CrhguP/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066285;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Igid9tlcalKIqF3WCBPiXes4zkom16cK38f47FfxsOI=;
	b=1utcGNghhJvkrURi1zdDBw+z78OztjIQzhmzN1IGG7XhW3IEYbjzoe71oLn9yzhPadbxfB
	VvmjurKiOdR3KE6AeDmEgm3pz32cMrYC4fD7PQAn0JbrC008yFUu5cmyL7vfjdWw32kD0m
	VrF15YKHZDIufHtxjXy/9JgCrJQgH6M=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Wm2k3zCO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.181 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5608ce4f308so25139841cf.3
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066285; x=1798671085; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Igid9tlcalKIqF3WCBPiXes4zkom16cK38f47FfxsOI=;
        b=Wm2k3zCOgI/3WHkQrkodQbNMQyrPNMiLjZkDTIIcPYDBzopbbLvOFLOIG+91DuGzC9
         qhFAUammtpfVinoxd1dK0EQ4Y1EWU6rBq7YnOxpp7ekJ23cefM1CBVWacEFEHLkbF9Lb
         te8omttOIPK08UDP1bbwIBNcH3BfnmqnL9LmxgPZptZTrkRGjNbZrEW7sCmiZMIN7AWL
         EL4yGcIxfDxWpLcXEUhSfELVnQmzroh66qdwiRPM1HfxI2rI1RmBVOXY5gdDSQXQ96JJ
         FMaVjVA/mcHptZ9bd2xban3CMsWL9+v6F6aycolePK1xos/ZoRDRJGCMh9SooVo9Ah/m
         qsFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066285; x=1798671085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Igid9tlcalKIqF3WCBPiXes4zkom16cK38f47FfxsOI=;
        b=yRUhltSf6wtR4a4/JcxrB1GijMm927uqK9jpWPvQEeZqQV7naBIGoOg1I8KaS0KJwJ
         jSSIEjLoSt9YvVeqY0lAqaQU1rakJGujcXqTOtBBF9brZwDkuAe0JEdXpn8sHNZjwf6q
         1bXEby8drrXhUe+0HWlsePqiKyqEY11nMSnPAuoXP8hxKstEgfRkbjUtC7I/yU66OWKp
         /jTj6CKXHbDk3naqP6JDwV8Jte3AjsBi+NBq55f0GmfFt6MzQNDJGuajNfKBIIESdAA4
         r1O/xnG7yJJ/RYUDcAi1CrnnhPv3hAyQxCYw/u2Il/A0pAsTGVgcVTWP+Q3BNBNui1gV
         YnbQ==
X-Forwarded-Encrypted: i=1; AL+hErF7TRc197PutGTz2UpZ0FtTl17brHV5WfOi+RL2ANUB8IqBwX5TuLrRU9euUWgIhhXlRo3jYwcUYA==@kvack.org
X-Gm-Message-State: AB4q+uEzfPVcIQw02CxwL+Q2t6nyAQm106cSc5oksiNaANs4V2kluCTi
	P/YghPA2KX3Hnrmc3xuKVksqUi349805x4ki2FhqOXud2QX9HYR5jVSq
X-Gm-Gg: AZFdTZdZkV+/4saMeM+fyGre3zE8aQH73alwT4TqecaUEdifSIe+lwWrMJ/34w+V5Yw
	WJ72Rv9tZQcT6NNIAiMnS/3Ut0cw+3YFbtuFdRkinRkNtBYemAuwCuZYUbjblK/LKyVL9kDUcpy
	Ph6HzclFH6UCsbpeSmsj7GaIP23wL6ITqsuPQLVqKN9YWl7H33crjsOTBqupgoOMPAUWzkpeceN
	axWWtVUHC8tAjRjSxbd3OQQzQ1T5tm7FsmBbJ9bXSLCwDHAxNrk6HNvw2+fBKE+IeBbz+mdv5FP
	2I/mm52lY72Z/WXUJw/ZVmv8XP2m8CU077azxFjDvmuZ1rki1Rs3OoNcfGgFtHz0RRndufN0oSN
	V2dojHDuN8kmFEYSwIxP9wemXdeSvRdd0pT6ZGXqKMRs7VqQ2FutdqSv7L8UWzs/1BELtHY2LIW
	nKFiRNwzsezD675bk/JgZ3bEDnh36myVD4TUZXwY0p/wpx6N70fDBXR1+xC62v+KTChQaxprUzM
	XFUkRoDCkTIC605YOh13IX++vLfNI2/aL4R13f0oHpv4au2P1A4oa/QpEo3orVUBum61UPsH1v/
	A1x58AT6l9zKHkmOvFhnmY89qoP/74V7GqnVxJrVn6acaCeyoRtwmDMpd/AxfkJAEt4qHhZysyo
	JaDFTcm98148ixz9GAZiC37M57Q==
X-Received: by 2002:a05:622a:4d1:b0:560:409a:6b86 with SMTP id d75a77b69052e-5608f48c0dbmr112141491cf.50.1798066284649;
        Wed, 23 Dec 2026 14:51:24 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560a757ecdasm18812191cf.12.2026.12.23.14.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:23 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 00/10] fs: fix 32-bit truncation of directory page offsets and count
Date: Thu, 24 Dec 2026 01:51:11 +0300
Message-ID: <20261223225121.304-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: hs71zndp4xk9gmjerjj13nqt7dg1tsg8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9751C140006
X-HE-Tag: 1798066285-92787
X-HE-Meta: U2FsdGVkX18RZtcCAfZOweMAKrhirIETlYd+j5+J2NN3PALFQjwa8B6xbiarQ8BNsLPNqo3ux7KD2cZJnB2oh/oWAB617VMVT2VpIWE5dPl4jLAh5Vk+TZ1lpP8nIkWrXYr072Cffoqzwt+TSUevKn5yBm0El5coW2z40DhaJjxmEgrJ7a7YwriqvBRmZ5GL50FCVwtpVLyrSMcG8D/7tiM4SkHfUfmsXiibcfx/ayOtmKYF2MIaB/wyLMCaEvfmkrBJ+jwv7QWXLpfYRGaShCPvxZxna616r9OgZqHDMZ35SgwZ8EEYrNrMrc+/rOBCovO4IN5ZqjQVlNjW19/kP2HI3iEg2NxpEGPg8zzP2OjLA434TyGzH7pwDI4wU04JdpqBTmi9ZgQop8RgpWGNkrgrJs2HAeMUGlDndhwAWU2Nlk79+2kofZ4vU/n9opyz8vmpA7BKXgRDfVxr+L6rtg7/kuB0yXkb1FTu8HGNjNllnRr7hGlDvob2NPOL4ajuwcy0Y2tMafe4MJkVo2RH24MzHLVXJZdoG6MbEM5eQ9ZqaAZ/uAGD0lOPCvlw0oaB0o4TvP+LdgSA6aOtWIWJ5xMG7b1tYX6neJ23E2k1Jr0cmf8OLxP3lf91KYaKkPgD9YfZBAImkAJLvjBX3W6mxa+0eK4uftk2o3M7EhVPmYIgqz4VY/ysiK+fPdAA6nKGjmzlYdnK0r+boj+tk2bP31s9+0/t1ifQfgaB4JR6SrrnuZXd1+gNAXhdWWcwOfrGMa1E+ks8O9R6JjqsrObyZcz0/aIh3VFG7ei849ah2SZ1Ip8d+AywBD1maGBRvP9GvBAHROR9sgKxAoyDGUlhnNA6pUpVB9kwUnU/CrcM0e/A3eb6A2IktdIl1+pswlTQAxiuy3s7/RPIwUQqjdfXC9IFx52XO2SEpou9mJWFlqXfdS4MvmXTpRBefaI1J+ZQdWx3Mcu590CyGk8CH22
 sGBFr7+k
 wzRmDYHR/pDEDqp8mUr9IeLFztEGDshB6ZPaAFQ+JWJD2VkLluk4lOsmtq2qlvlG5YyaMNqlaUu/7p9Xb8MNZ8d3p5GSKy2LlUrhIk/hDiJeglFees8Ut5QRBf2KoQuMF7yjzsfCb/E8qPuIOh2BKLYwoqSAeowalkPRaG6ARQ+/+QldHrBF5qeyncplZnZ1x2khp5OpoPcYqwKr8LtTxdXajVfA+MlgaTpDxbUaGixINT/TWD4fyoCO1Yr3aZfmI8rwbhdnbZr4BMmVrwZmm9HGFJ2JyyOBfXMfqy7hs0kJ6GV92B0eKy1hTrfpcsobIGqRMficfiFZ6PxqLK3erkmuJILfDvgRpUS0Vj9cEm/7R9vDN0CpmF0DyIDvUhFSQ1q3YuCtDqisZBYtyxN0Chr5TcNsgcqwvOD68iZw87kJqS1ZXqRTkUMRsBvRSZrs2JkGgEPxIeatW80IIoOewm7aRA0XnANR0XIZ34ltX9Z8z54AjX74tlNCOMtLZ7IY+Gi2uvaDEWl8+Fcdde7jjV8h8HvlMBB/uBwVRb0KxbQoNcK0Ln/3muaRQkL5t63yvHMR9XsK4h6CgB/Fx/hLlSF8qWWw9bKjs5WdMF/r4OrOBmAUTKRiHn9vzN8cwvoJ7zvcnWDbdtpqCvd7VUkLDf52XyXZPvFjVGv9xFCNkvbb+9ytNfBoWc2g7WGh52g4SE2nBsApwXhKX8D0SQ3kzEx/+qHJiKdSRqEuJFv9NLwO9jQU/7Kv8KqIpqyMWQHPx5WpEQZWhuOL6L8s6KJiLQ6yeJw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dir_pages() casts inode->i_size + PAGE_SIZE - 1 to unsigned long before
shifting, so on 32-bit kernels a directory larger than 4 GiB - PAGE_SIZE
reports a wrong page count.  UFS2 and nilfs2 support 64-bit directory
sizes and s_maxbytes above 4 GiB; ext2 directories can reach the top of
the 32-bit range, and qnx6 stores 64-bit directory sizes on disk.
Directory loops then terminate early or compute wrong page-local state.

The per-filesystem patches fix the 32-bit page-index-to-byte arithmetic
in ufs_last_byte(), ufs_readdir(), nilfs_last_byte(),
nilfs_check_folio(), ext2_last_byte(), ext2_readdir(), qnx6
last_entry()/qnx6_readdir() and minix_readdir() before dir_pages() starts
returning the real page count.  They also use i_size_read() for the
lockless exportfs lookup paths in UFS, nilfs2 and ext2, make rmdir update
i_size with i_size_write(), reject negative or unrepresentable directory
sizes at inode load, and skip pages at or beyond EOF before subtracting a
record length.

They also reject appending a directory chunk past the limit in
ufs_add_link(), nilfs_add_link(), ext2_add_link() and minix_add_link():
for UFS and nilfs2 s_maxbytes can reach MAX_LFS_FILESIZE, where the fixed
dir_pages() returns ULONG_MAX on 32-bit kernels; an unchecked append at
the page at EOF would extend i_size past that limit and make the next
dir_pages() call wrap the page count.  ext2 and minix use their on-disk
u32 size ceiling instead, where an unchecked append past it would
truncate the stored directory size.

The qnx6 patch additionally validates the block-tree depth and bounds
directory sizes by both MAX_LFS_FILESIZE and the block-tree capacity in
qnx6_iget(), widens qnx6_block_map() to u64, checks the unrounded
ctx->pos against EOF, and uses u64 offsets so a crafted inode cannot
trigger signed underflow, a wrong page count or a shift overflow.  It
also sets s_maxbytes so large directory offsets remain seekable and
releases the active superblock buffer on mount error paths so a rejected
root directory inode cannot release it twice or leak it.

The minix patches reject partial-record directory sizes at inode load,
guard short page scans, and check the actual end of a growing write
before modifying the folio.

The ext2 helper patch clamps a non-positive loff_t last_byte to zero and
makes ext2_readdir(), ext2_find_entry() and ext2_empty_dir() skip the
scan when the page has less than the minimum entry size.  This avoids the
unsigned underflow in "kaddr += last_byte - reclen" when i_size is
corrupt or shrinks concurrently (ext2_find_entry() can race with
ext2_rmdir() through the exportfs reconnect path, which does not hold
inode_lock).

The final patch fixes dir_pages() with DIV_ROUND_UP_POW2() on a single
i_size_read(inode) snapshot, keeping the arithmetic 64-bit and
overflow-safe, evaluating the numerator only once and avoiding torn
i_size loads on 32-bit SMP; a non-positive size returns zero pages.  It
includes <linux/math.h> directly.  The series should be backported
together after it lands; the final patch has no standalone stable request
because the preceding fixes and growth limits are prerequisites, and the
four growth-limit patches (2, 4, 6 and 9) intentionally carry no stable
tag.

Changes since v1:
- ext2: skip the page scan when last_byte is smaller than the minimum
  entry size; clamp negative last_byte in ext2_last_byte(); use
  i_size_read()/i_size_write() for the lockless exportfs path; release
  kmap with the original mapped address; use ((loff_t)n << PAGE_SHIFT)
  for ctx->pos (Jan Kara).
- ext2 growth limit: compare against U32_MAX - chunk_size; drop the
  stable tag as requested; add Reviewed-by: Jan Kara.
- nilfs2: print folio_pos(folio) + (loff_t)offs with %lld (Viacheslav
  Dubeyko); reject directory growth past s_maxbytes and add the missing
  Fixes tag; use i_size_read()/i_size_write() and skip pages at or past
  EOF safely.
- qnx6: handle negative and unrepresentable directory sizes in
  qnx6_iget(), validate the tree depth before shifting, avoid signed
  underflow and shift overflow, check unrounded ctx->pos before aligning
  it down, and clamp the readdir error position to i_size.
- ufs: reject directory growth past s_maxbytes; use i_size_read() and
  safe page-at-EOF checks; use ((loff_t)n << PAGE_SHIFT) for ctx->pos.
- minix: new patches using loff_t for readdir positions, rejecting
  directory growth past U32_MAX, and releasing kmap with the original
  mapped address.
- dir_pages: use one i_size_read(inode) snapshot with
  DIV_ROUND_UP_POW2() and include <linux/math.h> directly; no standalone
  stable tag of its own.

Link: https://lore.kernel.org/all/20261218180946.77-1-ndokutovich@gmail.com/

The series applies cleanly on the stated base and passes checkpatch
--strict; the modified files build as i386 and x86_64 objects.  The
dir_pages() arithmetic was runtime-tested around the 32-bit boundary on
i386; the filesystem impact follows from code inspection.

Nikolai Dokutovich (10):
  ufs: fix 32-bit truncation of directory page offsets
  ufs: reject directory growth beyond max file size
  nilfs2: fix 32-bit truncation of directory page offset
  nilfs2: reject directory growth beyond max file size
  ext2: fix 32-bit directory page offset arithmetic
  ext2: reject directory growth beyond 32-bit size limit
  qnx6: fix 32-bit directory page offset arithmetic
  minix: fix 32-bit directory page offset arithmetic
  minix: reject directory growth beyond 32-bit size limit
  fs: fix 32-bit truncation of directory page count

 fs/ext2/dir.c           | 73 +++++++++++++++++++++++++-----------
 fs/ext2/namei.c         |  2 +-
 fs/minix/dir.c          | 40 ++++++++++++++++----
 fs/minix/inode.c        | 12 ++++++
 fs/nilfs2/dir.c         | 82 ++++++++++++++++++++++++++++-------------
 fs/nilfs2/inode.c       |  3 ++
 fs/nilfs2/namei.c       |  2 +-
 fs/qnx6/dir.c           | 25 +++++++++----
 fs/qnx6/inode.c         | 60 +++++++++++++++++++++++++++---
 fs/ufs/dir.c            | 77 +++++++++++++++++++++++++++-----------
 fs/ufs/inode.c          |  6 +++
 fs/ufs/namei.c          |  2 +-
 include/linux/pagemap.h |  8 +++-
 13 files changed, 297 insertions(+), 95 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0


