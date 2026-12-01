Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5095606A689
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bF7g1t11
Received: by kanga.kvack.org (Postfix)
	id DA2BF6B0653; Tue,  1 Dec 2026 12:15:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D54296B0654; Tue,  1 Dec 2026 12:15:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C41746B0655; Tue,  1 Dec 2026 12:15:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8EB7E6B0653
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:15:54 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DDDF6140F61
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:15:53 +0000 (UTC)
X-FDA: 85496066586.11.191474F
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	by imf13.hostedemail.com (Postfix) with ESMTP id DA92120008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:15:51 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bF7g1t11;
	spf=pass (imf13.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796145352;
	b=W3Aq4XjQ2w525PeTbCvaB+Ud+l5f2aUhH79TD91tnTJ329b8oXNYjp/IeKVx+b4ciBl2oN
	TtkWNiAKBF06DjGAcv/ikSNOrB4CLCYbgMImNK3adgMLgAtvxNwgjvN2Kn9KZLUE6VUG4f
	V36k9k4zjftJlZp5GdgJ6h/D/ytaIhk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796145352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=T89bBx3RWMSmju2HwArOfr9E9B+AJ7P4dBheuEaDiH8=;
	b=HcjKrKRAJRx2Qv+udfdHokGPFBDX7OxUeKf95gBOAMKirkl7Vmumbx18FelA2Fj2T6HTE7
	L2JKawkr9OiEqKHN/xte+Pb8klaHz0dBY8QMm1VDlFWDieKyiGlLUvNsAvgckcOdu8gumW
	SJ0hgo6DKvBCxe80I5bLs4BUQSlEQaQ=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bF7g1t11;
	spf=pass (imf13.hostedemail.com: domain of lylin1023@gmail.com designates 209.85.214.178 as permitted sender) smtp.mailfrom=lylin1023@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f06ff94acfso58417275ad.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 09:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796145350; x=1796750150; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T89bBx3RWMSmju2HwArOfr9E9B+AJ7P4dBheuEaDiH8=;
        b=bF7g1t11BFrdNmYr9KmC3yzOeWzxiSV3SiSGNCTzATyDmehK9jmdBFm0XFTNlBuRjL
         5r7WQvDCy34uEHN6VLZfWIVdboebP/VY0XWEYTPFzgj5I5GqWqYEevY51tT9LHLf2f6z
         7LrmCaOffYjRXuNYmSlJdgDoElUkNTr11V9GjUo6ZNRsXFxY+NFxL9HyOkEfij6oOsHb
         khkRmkMseu9xxFYP7aF9m5OEtahBwmyLk0SEsqrNdipzr1Hd4j/llQF8oFhSWCXJIOos
         M5IxTDoVDqDLYK9v9TOGsgowfjdSm7Ae2yb1aHixG0H9srMqy/zageyQyk1D4GsxVl8h
         f/Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145350; x=1796750150;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T89bBx3RWMSmju2HwArOfr9E9B+AJ7P4dBheuEaDiH8=;
        b=jRpSXuTarE8jgtMM74W16Nv0Qbn1BOmbLApL46oPIjJowMK78HqDcicn0C+RO/AXQe
         MtqqDaidV+e8enAVnzqjs6/F9F2xE9S6ktT76kMw3ATJHD0xzXPUzEFExv8FrLr6YyvK
         Vi4NOGDcCdNnTa8zGt0T/NFxH92NOVZVHxfmdwa9DHx6Po0saodL1PR3VPg4uEzKQVS/
         Ir4ZLvk6ZbFsX5H83KUiKMCsRcHBZb/9/WuJxZTSwjegiBeHQn/G9NF39YmwX1e4s79X
         xs9MlulnWlPJICw6lWPyiA5A3/kQYXqRQW992a4vtcwLrx0n5IR4Ik8NMTDdREigXx37
         InJw==
X-Forwarded-Encrypted: i=1; AL+hErGUvF2sfRDZ7zluJRe67Jitb7hnocLS47Fy1TAsTqneHbOd0G61rZ6sTOOFS6dUrAItkNy4R5kRYA==@kvack.org
X-Gm-Message-State: APuU4Z+IhB59uPqF2hHF5u8NTONHgXyhDAdk2rG+m6aknGihoVCakK2n
	Ob59CWMDSzjVrT62cwDuqpfM/l+V2azBgiajv9DbS7qtPpVf/k/JGd0H
X-Gm-Gg: AZFdTZfx+/IIk83yHDS/NiGHyyTAkW1a5jYJtBf4fTnxvginyhmhQboSyoltcLjexcg
	aluxrnDpQHYWyNXWhA+88VU1eVh0yc42xd6auxkHxX8BedJXFsGV0icVNKHw8su9NpoEy2X99Rc
	0DuZxGk+6o4WszftqdJyxAmW42sim2P85Tsl/USoXiqphjq5JIFd/E9+E7kCGosgvIhaSEXhiSN
	6jUOogH2dhmH/qGP2vTZ6a0nguXmIS2gm2Nn2rwRHJhXhbX0FSJiXgjr4kjlaX9rTW+UD75uIzB
	aXdnu3bdrZP/6zFU32InnqC5LH3Fl/xQkEQXQlaxaZ7nA5Lr4+WPWwBHixQSXblQKSuoJiTNv8R
	4Tl41Qom3pV2+f9zSVJppu4OU7rWJz8UAEHpMAQ6zvnSXJ0C0AcIEdpMBjep9DyHVumyfDMaHvL
	6TrALKwBJgLQc2BSydLDIFYTkAgq30WGYAqJjx1icfobDJsjMZRGMjEuAUylw/6Kw6ir1I6jMkG
	awqT7klG2D9RWOxQaujlIJXe3XfKUTrUsYrKC6j7Btp/+DrqAkPpiOYzMKvVR5nDTUnI5yOl+/H
	C2I9PMlVrvqRv+OeklIjTVIywoY04xEWdB/igOWlIqS2VZIWPPodlMQy2fol7nodQkJqWaV4GZq
	7V3A=
X-Received: by 2002:a17:902:da48:b0:2f0:382c:5597 with SMTP id d9443c01a7336-2f03f1a52aamr368010465ad.62.1796145350454;
        Tue, 01 Dec 2026 09:15:50 -0800 (PST)
Received: from [192.168.18.15] (218-35-178-218.cm.dynamic.apol.com.tw. [218.35.178.218])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm187738735ad.64.2026.12.01.09.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:15:50 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
Date: Wed, 02 Dec 2026 01:15:45 +0800
Subject: [PATCH] f2fs: let memory-failure remove poisoned page-cache folios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-f2fs-error-remove-folio-v1-1-645aef601439@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCQAwF0KuEv26gGbHVuYp0oTXRgDaSgSKU3
 l3wHeBtaJquDZU2pK7ePBZUko4wP6/LQ9nvqITSl0FKL2zFGmtmJKe+Y1W2eHnwYZyPMoznk9w
 MHeGTav79z5dp339/IO0gaQAAAA==
X-Change-ID: 20261201-f2fs-error-remove-folio-37c5167981bf
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, linux-mm@kvack.org, 
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 Kurt Lin <lylin1023@gmail.com>
X-Mailer: b4 0.14.3
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: DA92120008
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ru4rynax6e8apg9rz498z1xgcz5j4h3w
X-HE-Tag: 1796145351-109869
X-HE-Meta: U2FsdGVkX1/etUjkK/7s4K9qHFAOVuZpR3TyeJ4qmUNPe52rhZnwvu+DD9POJ5IHNN7BAVWbFFbdAasuHiKsWhS/tC8zHjjXVLxBZb3a91LvUORsZVn+JFf6rQAXgGViW5/eVknQZ+r/pFH+kzg8yIy9VFX+TJO4m+AybR/WapIOpvNYNdeZPbT+xLiI0GgKGjup+pISrm9rO+I9gAVODDQ762orQpFfzNimhXgYyccpHmHwaCdHvolOwIlHGtEOAKvAa9iFUvYKm50Ig1IpDgsbi2LQdaEQVvnXQGQ+3xvNd21sU7Cevl0UTwOkwOSiEUoyrVMM8PjKqdrp6A8RiF0hwSy7GGMRcSkbPN76zlI80GEs2nF3dV6vh5YSMHGbVg8vbHqBB7yyQJPotp3KQvsfOJDeGUsJy/cuTIDHAQ/nKL8P3L/dq+pgTZrttwQvu+AO4pO64xP/il8y6u9u8rHKDq6I4q1ShUIMNuWD5TtmfSSy1JsyAeWQ9HyPcFFcSHn3fNFmVDOr+qqOVjcLFsKaHWw1XSUmRH8NLkwNqQaB1kq8dze+5pOvuBcJ8Zqza5ExdReQDe6ZCYdSbubBuWfYV1nLXAbf4fURyFfwJPaozE75oWoEvAsgzaAKMYky3tzLbRzm24cObuohkKiWwa4hNxQRYJHaxkMOi4G5Kbvxj7HqqOnQ/atsBI6hFrQLhNFVRNlL0+CEIiKCJQpI6Zcqo9c7twBxPPUDjNB2hoozul9faQ9MuibuzMYyqed1JFrZ6RCf9lD9ruzRbuX/TJLzyoOFyqL/zxHOrojvHTFnHNRiXxGbxnLpBTtJV4t04edo8a9UCdfSY/oRVeY736eQj9OANAtbWdLNxM7pdsT8eDI3vtN2Z/FCAm14NAzlfT6JvNGdKsLFs+p7MhXmFGvcfREBL6E5YuVf5Vp9+NxqYQzj53cWaPimjUI0X0B8ZUO9s9eqRUgJcjYmxQT
 74qoEUU+
 hkSxH1DMQbiWW+K2+hscAUM+U4/3b1RbQXJvE6mPx/jWKSaf+owJ2eGWt2eIKU/uXIecLN75y8BN5rXkLdah4/eogvMcAvILQcDOpEF85h/FZ8JW6yO1WvKH+EVgbLxgJyw/EsZfXzD9sU+isRKI0AL4gqiO/TqW5UdadWL6otX5+AGZwOgoyg/obA+6UekjKuqPdTLGvnxMNzC7RsG0DCAduvZuXqgFSl/yiLdruWGQl9EUxSnfnjJx6lKtpkjK/7vfQK96EkViHOEvMdgijNTTaD3Y/4CG3RGcyXwgmaDGwmXbZ8Uj/oBE73Sps9fYnr4jnACRcCzidIThjPSmP/6m4oePHv/AbQ12TUQ47+0KeMrVVBxFiuj/cSc7vPe0OAoc63VQkT2QbBR2tIgwWw68/Dp8yZCbInR5Ojq3yiW7HkOEQs0DumcfWXtP6xQwVGLRXPXMoJc7WHapfIcgV2tBu9jVtt5AatCFBzRgtfxemtUtA6Xvm87oS2PQdlff+HLrq25+fhljVqzZ4XoFG3SGlkSaIKw/bvQKZVf7S8DyZEkeNQ5vHBjj+EpS19OazkzuZ0Mn+3NSUCq/WyoXSyyKkrwVPUPsN6Sdyh4IwC9/YlpcPXK+lisrWZdvqdFRxB7gI5DG9LVoXnUUGc13V5ffQoSYrai2QYPAm4EqN9jEpBSg7wHEZ623TIxokgCSUV008o6tK0s12/lvDgyGpPcAsPl/LvWkG9k8KUQV6PnT5LpNxtuXkujHb9sVSG9lD+WGWJLmOSc9rOd5M6a+vZUWNTBrOM+aFTKscBaP8BsWrbKk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_dblock_aops has no ->error_remove_folio(). memory_failure() then
falls back to mapping_evict_folio(), which cannot remove a dirty folio.
So when a dirty f2fs page-cache page is hard-poisoned, recovery fails:

  Memory failure: 0x6289: Failed to invalidate
  Memory failure: 0x6289: recovery action for dirty LRU page: Failed

madvise(MADV_HWPOISON) returns -EBUSY and the poisoned folio stays in
the page cache. read() keeps returning its contents without an error,
and the next fsync() writes it back to disk before reporting -EIO. With
a real memory error, the kernel keeps reading the poisoned memory.

Set ->error_remove_folio() to generic_error_remove_folio(), as ext4,
xfs, btrfs and others do. The folio is then truncated at the time of
the error, and f2fs_invalidate_folio() drops its dirty accounting:

  Memory failure: 0x742b: recovery action for dirty LRU page: Recovered

madvise() returns 0 and nothing is written back. fsync() still reports
-EIO, and an atomic write with a poisoned page still fails to commit
with -EIO and is rolled back.

Found and tested with the help of an AI coding assistant.

Signed-off-by: Kurt Lin <lylin1023@gmail.com>
---
Tested on f2fs dev b61a029304bb in a QEMU x86_64 guest (4K blocks) with
MADV_HWPOISON on a dirty mmap'd page. The two kernels differ only by
this patch:

                               before            after
  recovery action (20 runs)    Failed 20/20      Recovered 20/20
  madvise()                    -EBUSY            0
  that page on disk after      poisoned page     not written
    fsync() (O_DIRECT read)
  fsync()                      -EIO              -EIO
  atomic write commit          -EIO, rolled back -EIO, rolled back

With the patch it is also Recovered in a compress_algorithm=lz4
directory (chattr +c), and in a 4-page file the other three pages read
back intact. fsck.f2fs shows nothing new. The mm memory-failure
selftest passes with and without the patch, as it does not check the
recovery result.

Not tested: block size smaller than PAGE_SIZE, large folios, a real
memory error.

This is the f2fs counterpart of Andrew's FUSE patch:
https://lore.kernel.org/all/82801b542ac4481a85ec2c869294ca28.1@linux-foundation.org/
---
 fs/f2fs/data.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index cdc9e6e8633c..6df85fb7d5af 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -6403,6 +6403,7 @@ const struct address_space_operations f2fs_dblock_aops = {
 	.migrate_folio	= filemap_migrate_folio,
 	.invalidate_folio = f2fs_invalidate_folio,
 	.release_folio	= f2fs_release_folio,
+	.error_remove_folio = generic_error_remove_folio,
 	.is_partially_uptodate = f2fs_is_partially_uptodate,
 	.bmap		= f2fs_bmap,
 	.swap_activate  = f2fs_swap_activate,

---
base-commit: b61a029304bb5531312ebc133b2a895d14dc3fee
change-id: 20261201-f2fs-error-remove-folio-37c5167981bf

Best regards,
-- 
Kurt Lin <lylin1023@gmail.com>


