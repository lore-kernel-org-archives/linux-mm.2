Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB750606A33B
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 17:10:33 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id BBDF46B05B5; Tue, 22 Dec 2026 12:10:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6E466B05B6; Tue, 22 Dec 2026 12:10:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A84AF6B05B7; Tue, 22 Dec 2026 12:10:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3BC526B05B5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:10:32 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A9B3BC0217
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:10:31 +0000 (UTC)
X-FDA: 85572257862.21.C5D93EC
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	by imf30.hostedemail.com (Postfix) with ESMTP id EFF7D8000D
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:10:29 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of 3BK8qawkbAG0djkVLWWPcLaaTO.RZZRWPfdPcNZYePYe.NZX@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 74.125.231.201 as permitted sender) smtp.mailfrom=3BK8qawkbAG0djkVLWWPcLaaTO.RZZRWPfdPcNZYePYe.NZX@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797959430;
	b=yjEsi7djxXg0rJevgWtv9jT+nvWvJw6oShVW0Fi13E43EVST9eHZJK/Z5RhCkf+4u/rUn9
	I3eDnso+NgcfxZZp0y2EMD1W8imTT4S7CJYAPxICVnOkjj6RRBsuZQnmAKLmY+Aj7nXciq
	LZDuMHGEPlsTjTGFBP8DfFq8Ji1ICUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797959430;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references; bh=FapD4WI50DPImMlr9iYGCBZNAneNOJgehIoHDg/xK0Q=;
	b=l5eMJJcMcb38hZGcEx44rCD5Ib21iZYlLVfH/uY3HdOM+boO/k6cztFbhWvZgvba5TDClR
	WRrfjtLP4RApGIvdxzs+Hr/SRVCp0mKOs5H5BpP4cYztqOPtfL2nUHXrBRZB5HeX/fNdVP
	vZJmOl/tjldSe6aQ7jSLb3gCFqSnFPY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=none;
	spf=pass (imf30.hostedemail.com: domain of 3BK8qawkbAG0djkVLWWPcLaaTO.RZZRWPfdPcNZYePYe.NZX@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 74.125.231.201 as permitted sender) smtp.mailfrom=3BK8qawkbAG0djkVLWWPcLaaTO.RZZRWPfdPcNZYePYe.NZX@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-58047a75c63so349141b6e.0
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 09:10:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959429; x=1798564229;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FapD4WI50DPImMlr9iYGCBZNAneNOJgehIoHDg/xK0Q=;
        b=Dy1Ia1JKHeoUWZGldjUEkXzJIrovSZWLh8ip2VTl5JirioZKNnlTw3f0Jn2AFeDL+S
         afjWPK84flLb7DWS1nqLzvtwIqDwP6VJ+X5J1UemCxgu0xNbFCu/aq/dN7XkUV0FsqFC
         ZMlnF06Uta8UVsDcNco0LkfR8BVkoXePDRAhiInqIhPtuUWlwsQdcY581rQq55XwztG+
         L45a2SqzPcAYwBSvkccWoKbHnRnBpdqoNQ08k7B3knQv0ddfzQ6SKCCRoK+ObaW/yA3c
         Bxot6NOsR8SPyUXG9G9gMa3Tpuuqkx2SS1nthJ9hIuq3nay9BBDkJw28jb+kUcIBgODf
         UT3A==
X-Forwarded-Encrypted: i=1; AL+hErGPXev82d4xiJ7TlL7PA+2LZacX0CWTbDM6Uy2k/qKdfDzRjG3ymKs/BviXmrXAZZptQTKJrYZZHQ==@kvack.org
X-Gm-Message-State: AB4q+uGAnBgYAzGvGedvXvL7mtSDGES8kPsB0H8w2yZOL5AqGIW1sWfs
	eavD2hAFn4DRLaS1Zuq2U/hxPiWoyNSguQZuZ/w+Gx0Gq+i2Kpuy4cMFUixHcrN2B2oDsudju5j
	7sN804Cja+wlSzlfGAtZXu4bN16vc/9AL5Ui/e0XRZDn1AwpKw3Oaf4Qjf6U=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:538f:b0:4f4:b62c:a3d8 with SMTP id
 5614622812f47-5899cdb9cf3mr2459189b6e.33.1797959428889; Tue, 22 Dec 2026
 09:10:28 -0800 (PST)
Date: Tue, 22 Dec 2026 09:10:28 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2aaf04.730ae3bf.1c51ce.0029.GAE@google.com>
Subject: [syzbot] [mm?] kernel BUG in do_try_to_free_pages
From: syzbot <syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, axelrasmussen@google.com, baohua@kernel.org, 
	baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, hannes@cmpxchg.org, 
	hughd@google.com, kasong@tencent.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mel@csn.ul.ie, mgorman@suse.de, mhocko@kernel.org, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, smf.linux@ntlworld.com, 
	syzkaller-bugs@googlegroups.com, torvalds@linux-foundation.org, 
	weixugc@google.com, yuanchu@google.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EFF7D8000D
X-Rspam-User:
X-Stat-Signature: jbcho3cjsujmspkantbw144xfzxhejg6
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797959429-512471
X-HE-Meta: U2FsdGVkX1+AVx3sUyMATBGsY2OhY6btoddN5G0PCBGaCUgWD1p6R6URNshkr6r+klNtfkxDAPNF/THQaHpR0NrjFM5m7qv0Pvs1a0hAzYv6FhM2fm7GQqySpasFIkNFXkDyF6G5IPFzEbsFInY0fBNfwXUkqsw0D6HriXjw2uhUX6GoHSsmEWVbeOXzvCTt/QG7guIczRwL4vfDaVfthQFRVWMAlaG+HR3Nq0xv9jpWgyc3u+Z0qoF5eJhMFUKknDtlQ1RA6drh3lHd7jOHOwSIpN1HkWDjGXyVOkIRFM5S2T5qbGj4HTOZAkRBYhaSGgI5Zq+DAX3o6X07C9uSI/6H49ItBc9/4hE2YuQniqet8PKKDzWNsjgB3qyytede+yP/m7vkbo6kv5l2zvc6YxO1skGvxBZWJLR9erJuzXAYDwY3cTgmAMJPX2tQ477xtYmLfDkEgKzLzEF/v5OBvOBR6Hn8LwaVFxjPnXtMT/1yRAzrIVH2xP8mi5+2HDQM3C+ZO8rVycbSyf1l6bhHimsEftSe9C48WWdorUU/6BN3Pmp9enIOn32YASvkZPkY5dP8BWkqpdgsHhghjjQvxwqa0f6IXUdSy+1NUBZ0f90IcE/SC5eTK2a5CbirA11rhuE4EAiHEoXBwAbTICCrjYDSAFdhTM62ezHGr5A+h3b4GMW6+F0Vx66Gs0Es3YE1xNQxFoIilJJXvaKr7TpkBv4VHXn+SWDrlD0ISgVkFKDKA2YFK7J5HQThUBt9n+mkZPVu0K+3tpVbxbNF3valbN0gsUZSiicojHlaax5vozCYCVNbVU7Wabina9f2X2aeD/yghwnAm37Ia3mpj0zfr4W6p5vxAx+4ug8YlC8Z3ECx61XxBP9gYdNaeDmgyTw6R/2g3ZABswlL+W/U5KlghO0cMJ99qGJ/wq0EHdOz3xYdod0lQd1OngkyDIK0ok2Hm8riBklrDR6lr7NJmB4
 gSl2IXnB
 AMEQKaUbJ4vIbg02DvLjk2891O9oW6dGTrO4t6C77DkffOQouOJmB0Mffd3aJTtxuKPsSQhhMaICoO8RQu4itwCRjkqFBY7rGjrk8N01UkjR84tfPM+XMWsJHzMICoxH4/MLKawDQvMyNJ2/MTnmaLsoILZUGmDXHxDFShzMXJgXq89OFgrqs3wlYgZg+LYBMfBCjxMifXMGN82k4fpvEsHdexo6ZusaSd7IgKgaMjePoOsg3AD4LKllwlHg3TcHcUkO8Mw29eeleCPkGaOe4mqGAA4CheF+MwvG4Usmh+hqTai1Apw/buLJBRPqm0Qy4oHDkenD1+q6aPSrgSKA3UJS/zSJUht7ldbcQpTHNDzWNqE1WavCqpX++P8JP/+BWxBWHYgx/r7PRWJCPb/8Ew5zK62lTT1O9W9foXuS6nYIcdVC+bAZMB0UAJId/bE/ubLbvKBoCzjqAghRZD05nTXP0WxY4rXbqF+Wlhd4J9AmDcKVj294XiyDmKqOJ7ZhJjpku6+Etjdo+tdcq3yMvAqdPsu3KmLmjAoE3fYzpJdR7jeh8k6sodnIYUzLlOkvH2iUn70Wln8cTt9JarQJ8ZwkEFU9/GYjlvVxo6c3pKfldc+UEHpsrUxco6tmU2tpZ8zzIPA1NFnW7Kaa+llXIwJ5eluHl6GB1L7L7bndYJSJ/mcOpA6Lr2x56WJliNE3ArFeIZm8ow5IRbyZutXuQKcaoD49ITZGhV/x1Y22eTEFTKi64Pcba9Nnrdr/CLf+NV2An62wWuAccVTe0oXHFtZqAkd98Doh3p2vOTlizEmqXMLX6N+e5hPmFi896F0iSX2uDWBjeg1ybCXVqzzUVDn3wB4SqWZJScTuSbMRTW7FdAGPhLt7jgP/ey0Mt8Z6bPZuJ/vJL9R1d7VPdlMayrZUQj6dTv7GtcsQ65eqTOS/oDGIjcj+CxJvub7AnbVOwTQwXIl5xYHwOSS2Y6+4s+tvdrHKk
 h7qvDEhc
 RhSESNVLMFzTULIsEXRvCHxGY/76DXPgyboNX0zV0OnWBNjblc3mwVgKpUekiwKwrvXPPQEtRWby3HatWIQ+wntaX6Fej/gcraRyJnfJmajLWfHbZzB9CJfAzTpj+VHwNEM6e7Zo+UWBBnQTPA6oMg0AJCjHW8O357sRsYwlNdVnwKOAbqSKDbOglZwHJ7AkK3Rcxs5tzJfvctqZO6Sw2Fiej3VYUDN/lY9pt1t2UES1x4HvYjeiSTpiAtK1/K8jHHeskCg/r3hOXEpx0sHR/YPVeEzoLpT5XKPgQlPJBbBuDjIKMadv/9+FxFU+rGsFFaAHA1A0UiA59EykIxbJV/XapQnUs1fft05ZM5Mp4JehIhtSuWdKtKKU+dgaIlsRODSVtQWXlXaCnRKqfYPVQbCu28aR4fzBwEwuQpbcChleps7lZiUwQRsMHvbO0WJFVKAYsTsAHI3gk2naYMIjNZIgl2giEuPUKLdiHmfJ1zVKmg/DfXqXZhVRZ495AMVJvfrYCJzo/+4l/bjEG6vKBhiIETeb9/jJVmroyFbGYkZUoz0VCHPKd+UZhIVuJpk54k9uy6ueXFbm/rkZg6taKwajYRkK2xoQWrNkpieacXqd8A9eevajOV4zTTQfxQ9F/CHyJJc4F6Dp+luJ+dF6rA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    1e61db4fe7c3 Merge tag 'i2c-fixes-7.4-rc8' of git://git.ke..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=16d67e4b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b6d5187afb370826
dashboard link: https://syzkaller.appspot.com/bug?extid=ec89757901b5d5e98965
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
userspace arch: i386

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-1e61db4f.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/dbf3a2bd30d3/vmlinux-1e61db4f.xz
kernel image: https://storage.googleapis.com/syzbot-assets/7b38fff3cd89/bzImage-1e61db4f.xz

The issue was bisected by AI to:

commit cc715d99e529d470dde2f33a6614f255adea71f3
Author: Mel Gorman <mel@csn.ul.ie>
Date:   Wed Mar 21 23:34:00 2012 +0000

    mm: vmscan: forcibly scan highmem if there are too many buffer_heads pinning highmem

reasoning:      https://syzkaller.appspot.com/ai_job?id=5bc3800c-4d13-402b-91e1-f905f2170cdc

AI-generated root cause summary:
In `shrink_zones()` (`mm/vmscan.c`), when `buffer_heads_over_limit` is non-zero,
the function attempts to promote direct reclaim to scan the highmem zone by
unconditionally setting `sc->gfp_mask |= __GFP_HIGHMEM` and calling
`gfp_zone(sc->gfp_mask)`. However, `sc->gfp_mask` can already contain
`__GFP_DMA` or `__GFP_DMA32` (for example, from a 24-bit ISA DMA allocation via
`comedi_isadma_alloc()` -> `__dma_direct_alloc_pages()` ->
`dma_direct_optimal_gfp_mask()`). Because `__GFP_HIGHMEM` is mutually exclusive
with `__GFP_DMA` and `__GFP_DMA32`, combining them produces an invalid zone
specifier mask in `GFP_ZONE_BAD`, triggering `VM_BUG_ON((GFP_ZONE_BAD >> bit) &
1)` in `gfp_zone()` (`include/linux/gfp.h:137`) on `CONFIG_DEBUG_VM` kernels.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=ec89757901b5d5e98965

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+ec89757901b5d5e98965@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: cc715d99e529 ("mm: vmscan: forcibly scan highmem if there are too many buffer_heads pinning highmem")

tmpfs: Bad value for 'mpol'
------------[ cut here ]------------
kernel BUG at ./include/linux/gfp.h:137!
Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
CPU: 1 UID: 0 PID: 6233 Comm: syz.3.62 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:gfp_zone include/linux/gfp.h:137 [inline]
RIP: 0010:gfp_zone include/linux/gfp.h:130 [inline]
RIP: 0010:shrink_zones mm/vmscan.c:6665 [inline]
RIP: 0010:do_try_to_free_pages+0xf31/0x1500 mm/vmscan.c:6770
Code: 90 03 00 00 41 0f be 46 35 8d 58 09 48 83 fb 73 0f 83 99 04 00 00 65 48 ff 04 dd 20 39 be 95 e9 af f1 ff ff e8 00 69 af ff 90 <0f> 0b e8 f8 68 af ff 48 8b 74 24 60 48 b8 00 00 00 00 00 fc ff df
RSP: 0018:ffffc9000787f038 EFLAGS: 00010287
RAX: 0000000000000e09 RBX: 0000000000000001 RCX: ffffc90026a81000
RDX: 0000000000080000 RSI: ffffffff825ebaa0 RDI: 0000000000000005
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000001
R10: ffffffff926b8c5f R11: 0000000000000000 R12: ffffc9000787f138
R13: ffff888000ba8000 R14: ffffc9000787f138 R15: dffffc0000000000
FS:  0000000000000000(0000) GS:ffff888095351000(0063) knlGS:00000000f544cb40
CS:  0010 DS: 002b ES: 002b CR0: 0000000080050033
CR2: 0000000080001300 CR3: 000000004d13b000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 try_to_free_pages+0x2a0/0x740 mm/vmscan.c:7009
 __perform_reclaim mm/page_alloc.c:4461 [inline]
 __alloc_pages_direct_reclaim mm/page_alloc.c:4484 [inline]
 __alloc_pages_slowpath mm/page_alloc.c:4980 [inline]
 __alloc_frozen_pages_noprof+0x1057/0x31e0 mm/page_alloc.c:5523
 __alloc_pages_noprof mm/page_alloc.c:5545 [inline]
 alloc_pages_node_noprof+0x93/0x200 mm/page_alloc.c:5559
 alloc_pages_exact_nid_noprof+0x32/0xe0 mm/page_alloc.c:5740
 __dma_direct_alloc_pages.isra.0+0x34e/0x510 kernel/dma/direct.c:137
 dma_direct_alloc+0x3d1/0x8a0 kernel/dma/direct.c:306
 dma_alloc_attrs+0x1b9/0x3e0 kernel/dma/mapping.c:668
 dma_alloc_coherent include/linux/dma-mapping.h:625 [inline]
 comedi_isadma_alloc+0x331/0x620 drivers/comedi/drivers/comedi_isadma.c:202
 pcl816_alloc_irq_and_dma drivers/comedi/drivers/pcl816.c:585 [inline]
 pcl816_attach+0x909/0xb30 drivers/comedi/drivers/pcl816.c:618
 comedi_device_attach+0x40e/0x6b0 drivers/comedi/drivers.c:1101
 do_devconfig_ioctl+0x1b3/0x6d0 drivers/comedi/comedi_fops.c:931
 comedi_unlocked_ioctl+0x860/0x3310 drivers/comedi/comedi_fops.c:2302
 comedi_compat_ioctl+0x438/0xe20 drivers/comedi/comedi_fops.c:3393
 __do_compat_sys_ioctl fs/ioctl.c:696 [inline]
 __se_compat_sys_ioctl fs/ioctl.c:639 [inline]
 __ia32_compat_sys_ioctl+0x2cf/0x360 fs/ioctl.c:639
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x14d/0x8e0 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x32/0x70 arch/x86/entry/syscall_32.c:311
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e
RIP: 0023:0xf707efbc
Code: d2 74 05 c1 e8 0c 89 02 8b 5d fc 31 c0 c9 c3 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 0f 1f 00 51 52 55 89 e5 0f 34 cd 80 <5d> 5a 59 c3 90 2e 8d b4 26 00 00 00 00 8d b4 26 00 00 00 00 58 b8
RSP: 002b:00000000f544c50c EFLAGS: 00000292 ORIG_RAX: 0000000000000036
RAX: ffffffffffffffda RBX: 0000000000000008 RCX: 0000000040946400
RDX: 0000000080000600 RSI: 0000000000000000 RDI: 0000000000000000
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000292 R12: 0000000000000000
R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000000000
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:gfp_zone include/linux/gfp.h:137 [inline]
RIP: 0010:gfp_zone include/linux/gfp.h:130 [inline]
RIP: 0010:shrink_zones mm/vmscan.c:6665 [inline]
RIP: 0010:do_try_to_free_pages+0xf31/0x1500 mm/vmscan.c:6770
Code: 90 03 00 00 41 0f be 46 35 8d 58 09 48 83 fb 73 0f 83 99 04 00 00 65 48 ff 04 dd 20 39 be 95 e9 af f1 ff ff e8 00 69 af ff 90 <0f> 0b e8 f8 68 af ff 48 8b 74 24 60 48 b8 00 00 00 00 00 fc ff df
RSP: 0018:ffffc9000787f038 EFLAGS: 00010287
RAX: 0000000000000e09 RBX: 0000000000000001 RCX: ffffc90026a81000
RDX: 0000000000080000 RSI: ffffffff825ebaa0 RDI: 0000000000000005
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000001
R10: ffffffff926b8c5f R11: 0000000000000000 R12: ffffc9000787f138
R13: ffff888000ba8000 R14: ffffc9000787f138 R15: dffffc0000000000
FS:  0000000000000000(0000) GS:ffff888095351000(0063) knlGS:00000000f544cb40
CS:  0010 DS: 002b ES: 002b CR0: 0000000080050033
CR2: 00000000f7486308 CR3: 000000004d13b000 CR4: 0000000000352ef0
----------------
Code disassembly (best guess):
   0:	d2 74 05 c1          	shlb   %cl,-0x3f(%rbp,%rax,1)
   4:	e8 0c 89 02 8b       	call   0x8b028915
   9:	5d                   	pop    %rbp
   a:	fc                   	cld
   b:	31 c0                	xor    %eax,%eax
   d:	c9                   	leave
   e:	c3                   	ret
   f:	90                   	nop
  10:	90                   	nop
  11:	90                   	nop
  12:	90                   	nop
  13:	90                   	nop
  14:	90                   	nop
  15:	90                   	nop
  16:	90                   	nop
  17:	90                   	nop
  18:	90                   	nop
  19:	90                   	nop
  1a:	90                   	nop
  1b:	90                   	nop
  1c:	90                   	nop
  1d:	90                   	nop
  1e:	0f 1f 00             	nopl   (%rax)
  21:	51                   	push   %rcx
  22:	52                   	push   %rdx
  23:	55                   	push   %rbp
  24:	89 e5                	mov    %esp,%ebp
  26:	0f 34                	sysenter
  28:	cd 80                	int    $0x80
* 2a:	5d                   	pop    %rbp <-- trapping instruction
  2b:	5a                   	pop    %rdx
  2c:	59                   	pop    %rcx
  2d:	c3                   	ret
  2e:	90                   	nop
  2f:	2e 8d b4 26 00 00 00 	cs lea 0x0(%rsi,%riz,1),%esi
  36:	00
  37:	8d b4 26 00 00 00 00 	lea    0x0(%rsi,%riz,1),%esi
  3e:	58                   	pop    %rax
  3f:	b8                   	.byte 0xb8


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup

