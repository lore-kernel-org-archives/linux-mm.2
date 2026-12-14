Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3503B606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:15:48 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 1CAA56B05B2; Mon, 14 Dec 2026 01:15:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 17B876B05B3; Mon, 14 Dec 2026 01:15:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 091606B05B4; Mon, 14 Dec 2026 01:15:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 93AF36B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:15:46 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2E9A31A0290
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:15:46 +0000 (UTC)
X-FDA: 85541577492.21.B2EB2EC
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8143F40009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:15:44 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none);
	spf=pass (imf01.hostedemail.com: domain of 3j4kfawkbAIAw23oeppivettmh.ksskpiywivgsrxirx.gsq@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 74.125.231.139 as permitted sender) smtp.mailfrom=3j4kfawkbAIAw23oeppivettmh.ksskpiywivgsrxirx.gsq@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797228944;
	b=NyyMuaK4QhzlZO4dT4z8ygyZ2kopCWjLh5Gz4ksF+xV8hdhwMZnl47w+yRymmYwjbZOWLy
	AF5YqAY8jflFwogLqMh9MFVxh6eE9od0uy7hEGj/M7HqsN5JXy9DTHI6he9QFjAkGZBaPE
	h1yShqT8Zrd4rKpgMKIJRWC/uMlVFqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797228944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references; bh=N2c3sCpBGtEcTZAQlwUY8R4yxwQCJYplvp3onSJbrzQ=;
	b=8eecpHoA4bOC0zTyENgOAjf9B4eya4E85zVaMv3iT8oRekL1gg/8A3eYcTtESTfqGINYGS
	lxvVHiZ0kNeK1JwyN6vZFxW+jTn4oef9rEozm4P00JcRCXRj01oDTRMX3ybDZciLPimWLI
	SpQfa/rWXvsl+Q6m9ZezEGr0xbCVFJU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none);
	spf=pass (imf01.hostedemail.com: domain of 3j4kfawkbAIAw23oeppivettmh.ksskpiywivgsrxirx.gsq@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 74.125.231.139 as permitted sender) smtp.mailfrom=3j4kfawkbAIAw23oeppivettmh.ksskpiywivgsrxirx.gsq@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so974981eaf.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:15:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228943; x=1797833743;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2c3sCpBGtEcTZAQlwUY8R4yxwQCJYplvp3onSJbrzQ=;
        b=AMHp55MwEYTmv7BfPNTRAIh/3BV3a5DT5VGa9xlkrYRiQfJjVRQfPRt5bAuXTRp/qe
         cDsU9eR1PXwktE6/ixp+Z8eiaRi1aXZawyCMb1153cCUEPwqkYRuM1BBj6R4P0mxiVIR
         yoT7VzN7CIfE4R5hywap0Kw4J4zyvGHF2tXnEF7t0OaB19UhHXDVMAZbZ+fsfbT849NG
         1f9BRtPmd2L4j+qddkpbRKAiuLsUvk8+1pYoMUi86IgOYH5XQ+2H8f1HP3A09Z0ycmQO
         XwVg+j4vuRSV2ZK01BnnRhf0zFJ/Fw0Vu250Qg00ymwzVdbRmE+5KjGoQw0Rk1To5Pwq
         JTbg==
X-Forwarded-Encrypted: i=1; AL+hErHE4TmEmm51RkBVxYnKiuXCxrXsFuromlrvRBCq85mRCVbh9HLgdhyB997BOvdP2c6t17DRZz5/Dw==@kvack.org
X-Gm-Message-State: APuU4Z99sOkkcaVmALA+wzl8qnSmuWcW1oV4q0u0pDhcN9Z3XGxQXWU2
	VdAoTo7I6pW7GFKjeywUvqv6YS/s9QnfI4u15PhUSW1i3bRAgZqqAO7yknOqsrvN6zIYuh8rwRL
	mJYtEtuiI158YywBG6qpeKS7cekKX+jcLBKwa5vG0QiBjub2aTI2touhh/BY=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6820:6ac3:b0:6ff:3c22:3053 with SMTP id
 006d021491bc7-71c5fc70438mr5761163eaf.51.1797228943618; Sun, 13 Dec 2026
 22:15:43 -0800 (PST)
Date: Sun, 13 Dec 2026 22:15:43 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f898f.77af066b.f53e0.01e7.GAE@google.com>
Subject: [syzbot] [fs?] [mm?] KCSAN: data-race in xas_create / xas_find_marked (8)
From: syzbot <syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, jack@suse.cz, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	syzkaller-bugs@googlegroups.com, willy@infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: dw111kriy5xg4bj154mxasrs17iyby93
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8143F40009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797228944-319754
X-HE-Meta: U2FsdGVkX1/kteVOh/0GNKR5SRwz6kBdMybiZIUtTD8+UhVPWgCO5dF/Q75t1tqiI6vkRO/DQ0v7rZzjI2B9rhFJHBFq4dvaG8lltsHGfgAliYffWgiSrI9FqJkDU7AYObaxRoawRHIiawL5LyxaXWWhAp64dJ9XLY+SKS/BJ4NKhvl8lXSjTv9dDk8qOMEib2RBtVPMmOJOcLvPgBqA/cqc4UEt8o7dCg2jjIl6NGXuLh/+k+R0zsCR/1iI453xsAMoIO47RvBn6Z9IULiMjhpn317wuPQyEJw1YkkOPZLceK1m8p3I1616vMaxnO2cbcjYxE5vF6Rf9PfyOEwoOEB/IzSZOJAzdz8bZBw0Vek0NJuryPWe2spXL3xsfv5pNh8l0eD6+P7RWeH4RKzjOWhvbiEtK0lBS02l3LHUqML7vud8iQ54janE2uASmO23qyDHc0VF1TE4up80KXQSZiXCB3UfMkQFCQk35OMOWyB4lsuSaVdiy92vai0QpJ+rhzKn8rAudr2y6tXWou2xr+H4rZdQUGX4SsOFD3jompjTVUTMCpH68XMUQzdARiMiqVUsjnXxG89rGU/cnx01NDmsWAQRXzfJ4v6Wv36nhWRHZB9hjQFzeQhANpfB+E8UxQeMZ2kErh1dfkhC1zr0NNon+qDVMJXlFB1UIJ2Zj3VfqXfy92YIMU1hlL4fdfSUrpr7WxjL7NBvaQ5zmqKLUhAG/q15g4fJ87e+ER11ajTzdgZmWkpuu/+pKIpBMH6D8Hr2WHCjvvHf0aQWThIGv2Ut1g8qCTeWNOEDw7x/fUl+r2kROTBPMpiul1OYv3IkDevSr1EIwOnS9ezbPnKy26l94WT6RubaXmQ1DggTk6WDJHTqeW59EJu7yoTsVQz9NyTBTnHJQnLTOFAIf3Ae85Cqe8kO8xW5Q+BpMOIMtZAYkwrzjEwtD+h+YThQHQ1B261nawXOWc6arWzH2AL
 /2KeeIqG
 ZuBbljLmlY0Sh2U9ihv8EQw8MKiHey/Nnyo+LYYwzrey9wVKBo3AjZ1JTTbZ1AKkfG/X4O3DfPYrtxsfs1d6lbHUK8lrDO2bAYqROXPiHyLK2F50bBj/60+eUG5JJSCWQ8gO8nMViVmFkpbA03k/3p1siVVbGy44CnWPNbe5FQn5KjmPhAQqWlFtJekED7LTsifN6caha7PSQnTUYcXM+wTfNUw/CxdHBYIYYnX43lh7e3vo8DAx3l+AAYwHm9jn1xiaWtEfPXM9VXHybNnWeQHOyZ1yrJ4MV3lRPcMVILpgsVsJCzPeqqqkjKnkhUp0pBI7zjrC5yjMfXhDYoH/3DA2iO5+sbdXt7/BmMF9TOSYvzVZXGKUGuGyvZt7+nqk+Gqk0wO7zcPvN3+TsCG3q0C9FQdz0PGKI7ONjbZxCdPX8fQP3XrtqeLaUUMpzBSi2axczCpr7u00jpqLAGH85w7/oc0zb49qSNehwgA8kmDR1v7CTMy6qfIj8b6OzpbV/zrdrEzkpOvRXmZkQ5ze1KCgDLf5D2MeX3C6ThW7mb3/k7P5C+ldlAKzkKuUcQKTqtOW4qjFoXo4OT/T9Qc0K7KvmCbfjeYES6a7/fBFCl79nq+83D54naSkp0DMCdP61VOzkop3kU6/Fk1ru3xb7dNG2XweqjN/PJBqsiTGx1h3ce7MRqB09kAGSZF0q/f4ZvdksIDpRBHhCLCggdsbHoq6vfrTtDQOkjsYMRAkQOMJ3CPcYqTqd9JjSHdjf3mAu4h6MaCAxcNUotjlSJ2r1b4kbj7+5uCzCtgM3IKMZAEfdVUtOf5HtDliUnuXfMbtaqK3peAEXG62XMKPmr0GrLz0lm3aX0SYYq4/7heKeuqK6peGw92duBqh8x6KQXnaT5Ymz/UxTtgxLDixLfbBZEK2oYEiLdcopIhbDRG7jiJThC1HU/tBjybPZ7UojeqH8QPjxk0/A6Nl2jGXp/kbg1aAGdiun
 X6t00Ju0
 gxPnTnMR5Zxht7LY+n/TEP3RGCr9Ubk2L1BbgRIZmGqVH756fJ6YKHlflsFHlq3JlLe+9WaLS7i/GcbELgFFrO7Z3PALefu6hYjGWFauOrqS5RE71WA6IbBYpf0shCb1pmJ1OXDuFKVsV28LrDf/qvkjyqLMvlugm9oxCp8RT4pnz0fC2AeKxrTkWhNUAq9UdMRO8y8HJkh4/kcCbBfU2dFoalnoPye3k18qWCory6rAuXBUS67KUWu63EO4v981DrwOI/xh6wIJB5XXPQRc0Oa0xrZdlSACIugyvNrPfMNcPP8OWcvzoQMUXkBUxxa+RRj8S2GsKJRGCMD3SKaaz216QqaZVq/NVOd6C9XLwPfpfkZdZnPhvU7zVuLvZrCQWHOQ5IhMzLVOZyosWEA8nGcZD3kLA6sTag5C7fZXwHg0aaA79O8SWoC+kENg5Wb3E+Cq9pJ/ucqegteBTGYlBHnixfhG4UuQZBPkxxeLa1lV5FAgoqFyLBRzgB7LJmdP0OvjtMgy5NHaewfBX1Bgzbrr4rYE8BgFLtUeMykJw0U2H2iJo5ZAmUrw7H5T18cnPsEANC64ouFoUgWGGX2niw0QH1+SYRVbLO4ZtUxAUyi3VESu1z9uGBzcv8ISMtN+DousQ8w02RDb4UPfFu7ogg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    c7e6e95444f8 Merge tag 'ksmbd-for-7.4-rc7' of git://git.ke..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=12119d6d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=56904b035e217f5a
dashboard link: https://syzkaller.appspot.com/bug?extid=3a6ef48975242c6cabb2
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/9d876320e666/disk-c7e6e954.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/7205595b4e60/vmlinux-c7e6e954.xz
kernel image: https://storage.googleapis.com/syzbot-assets/a6b3a010537e/bzImage-c7e6e954.xz

AI-generated root cause summary:
In `lib/xarray.c`, `xas_expand()` writes `xa_to_node(head)->offset = 0` under
`xa_lock` concurrently with lockless RCU walkers such as `xas_find_marked()`
reading `xas->xa_node->offset` before `xa_parent()`. Because `xas_alloc()`
leaves `node->offset` uninitialized (retaining any prior slab value) when
allocating a root node with `parent == NULL`, and `xas_find_marked()` reads
`node->offset` without `READ_ONCE()` or ordering against `xa_parent()`, a
lockless RCU reader ascending from a root node as the tree expands triggers a
KCSAN data race and can observe a stale `offset` alongside the newly installed
`parent`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3a6ef48975242c6cabb2

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+3a6ef48975242c6cabb2@syzkaller.appspotmail.com

loop1: detected capacity change from 0 to 49152
EXT4-fs (loop1): Filesystem with casefold feature cannot be mounted without CONFIG_UNICODE
==================================================================
BUG: KCSAN: data-race in xas_create / xas_find_marked

write to 0xffff8881073f7241 of 1 bytes by task 18004 on cpu 0:
 xas_expand lib/xarray.c:621 [inline]
 xas_create+0x685/0xbf0 lib/xarray.c:662
 xas_store+0x6f/0xd20 lib/xarray.c:796
 __filemap_add_folio+0x704/0xa30 mm/filemap.c:914
 filemap_add_folio+0x1e0/0x3c0 mm/filemap.c:970
 page_cache_ra_unbounded+0x1a4/0x3f0 mm/readahead.c:293
 do_page_cache_ra mm/readahead.c:348 [inline]
 force_page_cache_ra+0x190/0x1d0 mm/readahead.c:378
 page_cache_sync_ra+0x133/0x580 mm/readahead.c:602
 filemap_get_pages+0x314/0x1020 mm/filemap.c:2743
 filemap_read+0x20d/0x8d0 mm/filemap.c:2853
 blkdev_read_iter+0x29c/0x390 block/fops.c:892
 new_sync_read fs/read_write.c:473 [inline]
 vfs_read+0x6ac/0x7d0 fs/read_write.c:554
 ksys_read+0xdc/0x1a0 fs/read_write.c:696
 __do_sys_read fs/read_write.c:705 [inline]
 __se_sys_read fs/read_write.c:703 [inline]
 __x64_sys_read+0x40/0x50 fs/read_write.c:703
 x64_sys_call+0x2135/0x2550 arch/x86/include/generated/asm/syscalls_64.h:1
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff8881073f7241 of 1 bytes by task 18368 on cpu 1:
 xas_find_marked+0x42f/0x650 lib/xarray.c:1500
 find_get_entry mm/filemap.c:2116 [inline]
 filemap_get_folios_tag+0xf8/0x420 mm/filemap.c:2382
 __filemap_fdatawait_range mm/filemap.c:522 [inline]
 filemap_write_and_wait_range+0x202/0x2f0 mm/filemap.c:691
 filemap_write_and_wait include/linux/pagemap.h:64 [inline]
 sync_blockdev+0x35/0x50 block/bdev.c:275
 kill_block_super+0x3c/0x70 fs/super.c:1854
 ext4_kill_sb+0x66/0x80 fs/ext4/super.c:7638
 deactivate_locked_super+0x89/0x150 fs/super.c:558
 get_tree_bdev_flags+0x2b3/0x300 fs/super.c:1823
 get_tree_bdev+0x1f/0x30 fs/super.c:1844
 ext4_get_tree+0x1c/0x30 fs/ext4/super.c:5989
 vfs_get_tree+0x57/0x1d0 fs/super.c:1881
 fc_mount fs/namespace.c:1282 [inline]
 do_new_mount_fc fs/namespace.c:3941 [inline]
 do_new_mount+0x288/0x730 fs/namespace.c:4017
 path_mount+0x4ad/0xba0 fs/namespace.c:4368
 do_mount fs/namespace.c:4381 [inline]
 __do_sys_mount fs/namespace.c:4608 [inline]
 __se_sys_mount+0x28c/0x2e0 fs/namespace.c:4585
 __x64_sys_mount+0x67/0x80 fs/namespace.c:4585
 x64_sys_call+0xc3b/0x2550 arch/x86/include/generated/asm/syscalls_64.h:166
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 18368 Comm: syz.1.5353 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
==================================================================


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

