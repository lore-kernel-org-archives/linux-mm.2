Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F92D606A685
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 09:01:35 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 90B5F6B05B0; Thu, 31 Dec 2026 04:01:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BB6D6B05B2; Thu, 31 Dec 2026 04:01:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D2A96B05B8; Thu, 31 Dec 2026 04:01:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5B4596B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 04:01:34 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 162CC120D23
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 09:01:33 +0000 (UTC)
X-FDA: 85603684866.09.FEA7C85
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	by imf20.hostedemail.com (Postfix) with ESMTP id 67B8C1C0004
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 09:01:31 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=none;
	spf=pass (imf20.hostedemail.com: domain of 36hk2awkbAFcHNO9zAA3GzEE72.5DD5A3JH3G1DCI3CI.1DB@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 74.125.231.75 as permitted sender) smtp.mailfrom=36hk2awkbAFcHNO9zAA3GzEE72.5DD5A3JH3G1DCI3CI.1DB@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798707691;
	b=tYODo2ooNV183M3NawsONqZE59DcHfTJo/7PhJXMmpVbz8+rAC1xgxBY5kMXH+yfj+KlDM
	dhPpohh+26UrvTihDDq8Dz2pt7DBAMScHolT5wOOicY7Hx7jD2G8xHlEfd5ueqsRzf37f2
	Nz3lL7rwujxICzcVvhWJfF+Zqtq+y+g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798707691;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references; bh=LSQ/pNjqbtGYh1XCV0Ff/K8rLigJQsCQxPJbfRY/DNk=;
	b=qO6ewoqx83lGLJtztVyL8F4JRi28stSurHFeh4h3DYTW0bsFHrcP63tuEdNrTWbY7Snlh1
	QGRUeAT1qlcT0tQmsVad0QeN1LYVJWYMUMLKW4TLJm6eoAVCqSrb+8aPQyZOL53eleYhni
	m4skJdNJJz+7K7q8+ASeoaf3ecibMHo=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=none;
	spf=pass (imf20.hostedemail.com: domain of 36hk2awkbAFcHNO9zAA3GzEE72.5DD5A3JH3G1DCI3CI.1DB@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 74.125.231.75 as permitted sender) smtp.mailfrom=36hk2awkbAFcHNO9zAA3GzEE72.5DD5A3JH3G1DCI3CI.1DB@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-531a20046f5so344113fac.1
        for <linux-mm@kvack.org>; Thu, 31 Dec 2026 01:01:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707690; x=1799312490;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LSQ/pNjqbtGYh1XCV0Ff/K8rLigJQsCQxPJbfRY/DNk=;
        b=NknUAVgykHbI1/5NLQMQOmoDIiZnlKJv/3E/imFg7PTenlOrtbgc3D5AA+aLulO7Hm
         Iom75NuVzECIXgcIETSNYbkYXJYiJH7f/8pml3LiodSlK6NoA55S3Fg5AImlj7/EVjSG
         RMOmg73DwUOPBdvdXQX5g+0K9bAseie4FjWjx7LLru28/9I+/XO381cu1u9dQ207st+N
         2ep76GnAu14UTdNHOCxtcMZ86IYCCV9goH3SDkmNYwDdncWhQzvhxA8jyr+/oD41zRr4
         eEpcky6sdbmg3hbhj/f6mULhK3hvNwOxTWPLYBUo5mKz0VxXKQPzlhtrsK7TvMHQGdq8
         jTog==
X-Forwarded-Encrypted: i=1; AL+hErG+5gHMW5Uaf4MxS/l6/P/cNDa+HxHsW8pvhBAR5UaGt//++tIvIhPvKZPffHHKv75rU33qM/txMQ==@kvack.org
X-Gm-Message-State: AB4q+uEA9h6xSHVx+oQe3QGJG4MsBOdIQBQxqH3z2T+wFrLXOO/Vj0JM
	5d7z8mzU9Fcnkjlc7i7ciEF3xiBF/MawvkNFl7Fht0Q7pB6Ch7xclxl0uhJfDIjfOXM+QHhqQED
	MmDGtxzKztXmJ3VmnmWoSjQ0Ned0q9x8UWftsv1KYVR8/FX+NXFsprBb90N0=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:660c:b0:599:db03:f533 with SMTP id
 5614622812f47-599db03f820mr253591b6e.15.1798707690444; Thu, 31 Dec 2026
 01:01:30 -0800 (PST)
Date: Thu, 31 Dec 2026 01:01:30 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3619ea.2d87765f.1a89df.0022.GAE@google.com>
Subject: [syzbot] [mm?] KMSAN: uninit-value in sw842_decompress (3)
From: syzbot <syzbot+c57728cc946747c9f5fd@syzkaller.appspotmail.com>
To: davem@davemloft.net, haren@us.ibm.com, herbert@gondor.apana.org.au, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 73uyoohds5jfqg5e6h7bxw6by8ggz8wy
X-Rspam-User:
X-Rspamd-Queue-Id: 67B8C1C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798707691-533135
X-HE-Meta: U2FsdGVkX18Qh875YoReBQWCs1aK+lAlWq6IbZvM4hNqIoIcBifk6ib1V65r+asSJbyLszz+8dB8L482nPxiWnUIpXewggnb6GHdIWMNR1MNhJMiB+ukmpyOgT72XBSDgppnCw8r4hcfhk+CrF+SKccJ+wHLBhXsQL+7RiLQUpE6WhOcNECe1U8VRXMD+kKtSoNHQaKld5ZJaql6Qx0XqbAXWIqGzhqgwp6X5UL9nqUf6VyGoWQl9mI/42pPCnPK+wmU+lMUvIHrGx8EVF/tW4CrfuzQ942eTCud+bVnp3F48SacODa/TXh/D9GKHBhlp+3bcpB0iZJawkFv314Bxr/fld3j6uQS1AtaiQIYwOmZU1sBzp7bqbv6KZfoyDrzj2z8ctuzm3kKSEI1ckgiInMFrHtlsLimn7S2uW7hcGjzpzfl5f59zHyEzzsVlRcKgxtjvtPmKOaWU6UXMAwNayCdE6f8NDOYZAbleVdupnNc7pJIeEKO0yOjH9PirylN53QJzQP+QPku6otrLcKlKECG/uHLKj8eCOBLzVYEjcmcRB+BzmkygmCZeruNmxciktjGEWdpxRbA5kVXjzDHzmvO5hNOr/CEC+H3Jvwk6lxxwX0EvZ6uudRmXrEwdeMxLxEqD2sWhDo3qJ28r9Z0YBbhvC+iA83oA/HRsaQeiNrmnxb6ITDA8FQJZ+Tn7UGenLrUDRn++WBOv9jRidSgD3VQ1ULzJeu138/rh9s9cMqZvXrI4QejIBjRIdsmADYG6kYS0ag/iGMfrB7GozluPdNALE6r+dDIkkyqiwNTwLfSxDe3vbYV/j8GdF2ClGuGqJi3AiwO+ckgwTtR6KJRsURdPmutDRpH7FKtyYl86z0Y3puA0NAs7iV6pi2r4cfFBLhAGlNGum3cI0Fmxxi0pACNhWSfVoYeyMB+cFVjnJ1a5Nu6hO4YTzVZLdeK33g/sLYRrXr3R/M7p16N5WZ
 IZ7pZzrx
 bYpfGj9RKE2JOtkFwKxFX8NYy4IarFW8LasxRDMy+2nmCoIFZScmixhlhtx/seCafCs9b0uM2AqstwKA4ZBiwoz2d5QV92K0GKSFGDHdWQe6rsPGudTZ64siw2rQl1VQz3XVpPzYgVHJbhXjAolenTJE+BSYVHJp8Pc3P+2jP07KFhKWbUok7pACHVxgZxXRdb35qyTJPSnVbvjfSTLHWkUmugs8hMOf+LEoGYUxge6lOyZYoeYt+SV7hLEK+V9fAjmXzjWryIM5+ika+/mWCJUUGfhIZlFfs2iP/6BeVT517O2faBkm54llYT9e+yPVix9FO2KGlg1xj7SvjHGyT6IV+QXBc3YQAlLx1TaggEwZ8xcdaQ/YBnKKV35yGEiQBkFVZ8SQXn15zUAPu7fiEmlJh/9pn5fqhEQ9gF2XEJRmTxb4GSbmu1clYVxf4hrp3bCjq1III1EpY7X6brfc4YH1gtuDQP6UKZH4TqhFEL6Mnv5JBvX0s1ObpmY2Rf+Zut7yNcgniQfPQrIM7EYY/74erj0pK5NCHjlgHthI6tC9SHIqd2RwLSqaNPjIuuAyjTk9/1hcVSUoBE81AIIic1hfe15jFxjBl+cVmzhXclC1+JOhK+BYw1G4et79PoUWiryvuhAo5wBm9FYDZ7JfYyhYWVlLeh9MH/gt4ocd8gEHeh009Wa3MHpNTuxkBvVH+h40hgYScvzMkAnrJcR8kHgbV2aq4h2ZN5uFh9UyEv4dbxb4SYcS420A/ym/g9rgw/bSTprjFGiVrRy367PcQRHl2lWg3johYGxO1Qfrdb79HwTWeTPSKJpSt/SQMiWxlgVMl+gbT7dxYpJSb6aDLludQFXUAdf4QzvmTbHm7d5jCRGlkhOkpzyF6mDy9HPTJmpMdPDQ/RnfYzo0yaDlyha4g7pG01VHsI7DG/uFp0/5SpLGYujgG1kEPOVGNFP1WxFhzOI2aQyfJOkjHYvplcAs6KH0u
 2n5hqnN8
 y1Wd4/8en8U5W+WWHhd7W7BdFOY7YOxeRSMFBWhGX65zhPdqUrnFtRlOpF/7zu004la11cScdCDIEEclSnSnNbSXCwoNSXzw7X42FH8nvA9/nFcMtx8nA1s3qh/riGvz6kWm8013QVpkrzeaxAp9jheAtAyro3kPiLw+4VKYBA92TDs/cuWL6JhGpsMi+CPraL7iHka+ekozlOPNmd5/a6gvLm6Fzg2x8Ji22obhGg6Dtep38k6YigZgoFM0nA4DEfHuqvm/je/OeW0PT4/xzCnbKtmr6Jg/3GzI8kvzcyKoMgTblqSZ+VpuDE3Y1mf6A0O+lrVsxB6DPHmMvGgIwnl2eg9bvimv0i3r/crTp798ZUVKRUh7Lh57SVSR/YwJ4t9I7ZCtrP6/h6rGt7f5N3RbqZ4nMnjls7zTIyrAUr/mwpUJpwfsE50TQQdlDn1aD7iYjRRRT0guC0w2Z2NDRBXjmVOe+M0kuBalmrr9zMh3VdyrWbex44InAyuVjuBcQMyH15YUDftu69tyyO4n048GP/HMFyU8JLHJRnarq6s4PL0RtgYTy+HLm6Uka23yX4gZgbf/MaAugyTzPdUb+pNYAoXxqFfAYc7AwsXZ6IXG8gX/TDuu9rSciyyjgGv2hTyGnukL2zVQT7+fl4Xa2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=140f51ff980000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=c57728cc946747c9f5fd
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/dc93d7dc8743/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e63cc7dc2670/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/28639e7c025c/bzImage-a79543c1.xz

AI-generated root cause summary:
KMSAN reports an uninitialized-value read in `sw842_decompress()`
(`lib/842/842_decompress.c:306`) on the 5-bit opcode `op` loaded by
`next_bits(&p, &op, OP_BITS)` at line 300, whose origin points directly to
`alloc_zpdesc()` (`mm/zsmalloc.c:299`) inside `zs_store() -> alloc_zspage()`
with no intermediate `__msan_memcpy` origin chain. Static audit ruled out the
obvious hypotheses: `mm/zsmalloc.c` is KMSAN-instrumented (not excluded in
`mm/Makefile`), `obj_write()` and `zs_obj_read_sg_begin()` use matching offset
and `ZsHugePage()` calculations, `zs_store()` holds `zspage_read_lock()` across
`obj_write()` on reused zspages (and new zspages are not yet published or
movable), `__zs_compact()` and `zs_page_migrate()` hold
`zspage_write_trylock()`, `zswap_store_page()` handle/xarray lifecycle is
consistent, and `lib/842/842_decompress.c` bit-reader helpers properly bound
reads against `p->ilen`. Because the verified code paths appear sound, the exact
trigger that left the byte read by `next_bits()` with the original untouched
`alloc_zpdesc()` KMSAN poison/origin remains inconclusive (potentially an
elusive race, state corruption, or KMSAN metadata-propagation edge case not
captured in the report).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=c57728cc946747c9f5fd

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+c57728cc946747c9f5fd@syzkaller.appspotmail.com

=====================================================
BUG: KMSAN: uninit-value in sw842_decompress+0x78f/0x1860 lib/842/842_decompress.c:306
 sw842_decompress+0x78f/0x1860 lib/842/842_decompress.c:306
 crypto842_sdecompress+0x46/0x60 crypto/842.c:53
 scomp_acomp_comp_decomp+0xaf2/0x11b0 include/crypto/internal/scompress.h:-1
 scomp_acomp_decompress+0x30/0x40 crypto/scompress.c:286
 crypto_acomp_decompress+0x598/0xe10 crypto/acompress.c:297
 __zswap_decompress+0x388/0x910 mm/zswap.c:996
 zswap_decompress+0x336/0x470 mm/zswap.c:1034
 zswap_load+0x1b3/0x6c0 mm/zswap.c:1771
 swap_read_folio+0x9d5/0x13d0 mm/page_io.c:513
 swapin_sync+0x1b1/0x210 mm/swap_state.c:768
 do_swap_page+0x13e7/0x8a70 mm/memory.c:5118
 handle_pte_fault mm/memory.c:6775 [inline]
 __handle_mm_fault mm/memory.c:6924 [inline]
 handle_mm_fault+0x3256/0x7760 mm/memory.c:7091
 do_user_addr_fault+0x181f/0x2610 arch/x86/mm/fault.c:1343
 handle_page_fault arch/x86/mm/fault.c:1483 [inline]
 exc_page_fault+0x70/0xb0 arch/x86/mm/fault.c:1536
 asm_exc_page_fault+0x2b/0x30 arch/x86/include/asm/idtentry.h:595

Uninit was stored to memory at:
 next_bits+0xabe/0xd90 lib/842/842_decompress.c:118
 sw842_decompress+0x1bc/0x1860 lib/842/842_decompress.c:300
 crypto842_sdecompress+0x46/0x60 crypto/842.c:53
 scomp_acomp_comp_decomp+0xaf2/0x11b0 include/crypto/internal/scompress.h:-1
 scomp_acomp_decompress+0x30/0x40 crypto/scompress.c:286
 crypto_acomp_decompress+0x598/0xe10 crypto/acompress.c:297
 __zswap_decompress+0x388/0x910 mm/zswap.c:996
 zswap_decompress+0x336/0x470 mm/zswap.c:1034
 zswap_load+0x1b3/0x6c0 mm/zswap.c:1771
 swap_read_folio+0x9d5/0x13d0 mm/page_io.c:513
 swapin_sync+0x1b1/0x210 mm/swap_state.c:768
 do_swap_page+0x13e7/0x8a70 mm/memory.c:5118
 handle_pte_fault mm/memory.c:6775 [inline]
 __handle_mm_fault mm/memory.c:6924 [inline]
 handle_mm_fault+0x3256/0x7760 mm/memory.c:7091
 do_user_addr_fault+0x181f/0x2610 arch/x86/mm/fault.c:1343
 handle_page_fault arch/x86/mm/fault.c:1483 [inline]
 exc_page_fault+0x70/0xb0 arch/x86/mm/fault.c:1536
 asm_exc_page_fault+0x2b/0x30 arch/x86/include/asm/idtentry.h:595

Uninit was created at:
 __alloc_frozen_pages_noprof+0x801/0x1160 mm/page_alloc.c:5606
 __alloc_pages_noprof mm/page_alloc.c:5617 [inline]
 alloc_pages_node_noprof+0x96/0x190 mm/page_alloc.c:5631
 alloc_zpdesc mm/zsmalloc.c:299 [inline]
 alloc_zspage+0x28e/0x1820 mm/zsmalloc.c:1048
 zs_store+0x8ba/0x1fc0 mm/zsmalloc.c:1341
 zswap_compress mm/zswap.c:950 [inline]
 zswap_store_page mm/zswap.c:1550 [inline]
 zswap_store+0x2888/0x4340 mm/zswap.c:1663
 swap_writeout+0x720/0x1230 mm/page_io.c:249
 pageout mm/vmscan.c:619 [inline]
 shrink_folio_list+0x7264/0x9bd0 mm/vmscan.c:1857
 evict_folios mm/vmscan.c:5451 [inline]
 evict_folio_lists+0x47d4/0x6ef0 mm/vmscan.c:5630
 try_to_shrink_lruvec+0x14b6/0x4000 mm/vmscan.c:5685
 shrink_one+0x545/0xc40 mm/vmscan.c:5750
 shrink_many mm/vmscan.c:5816 [inline]
 lru_gen_shrink_node mm/vmscan.c:5903 [inline]
 shrink_node+0xa246/0xb2e0 mm/vmscan.c:6928
 kswapd_shrink_node mm/vmscan.c:7720 [inline]
 balance_pgdat mm/vmscan.c:7891 [inline]
 kswapd+0x4f2b/0x7800 mm/vmscan.c:8166
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

CPU: 0 UID: 0 PID: 5240 Comm: dhcpcd Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup

