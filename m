Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05C00606A333
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 11:06:59 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 224B16B05B0; Tue, 22 Dec 2026 06:06:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AF5A6B05B1; Tue, 22 Dec 2026 06:06:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 079DD6B05B2; Tue, 22 Dec 2026 06:06:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C26D46B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 06:06:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 43CBAA8D0A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:06:52 +0000 (UTC)
X-FDA: 85571341464.25.09F6BAC
Received: from mail-oi1-f208.google.com (mail-oi1-f208.google.com [209.85.167.208])
	by imf26.hostedemail.com (Postfix) with ESMTP id 8B75A140006
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:06:50 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=none;
	spf=pass (imf26.hostedemail.com: domain of 3yVkqawkbAIY289ukvvo1kzzsn.qyyqvo42o1myx3ox3.myw@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.167.208 as permitted sender) smtp.mailfrom=3yVkqawkbAIY289ukvvo1kzzsn.qyyqvo42o1myx3ox3.myw@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797937610;
	b=p9InsHpzzj0LVEQp9ctO3QddSvEqOm7QXI3/qglOcrhSoqy+GR5TqocR+vQYRKyW/yLDlE
	Xz+rwJAQGcutuNOKsTsvThCEw0D9lf6UKWH5W8x2guE2fKDGUERQsR2DefHtC4QX+fmRQH
	QoW6xlr15xHmy47cltbUAd0jxRNCtIg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797937610;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references; bh=8wscOAXAcguxlF5bu1uIAklO/RL7Pn4Dj0JS33IkllE=;
	b=K74ub2vZXWvvaAMpGZkupBptgSzLLBu0XQNL/DqP3TPoq7hitSVe62se/78lJba3tY4e11
	sIMfNglokxatZdWqxLS/XsR1/Swx4eLnvVx639QgQ0eGBhTK+SrpqbcFDj9Cw+eHoIZZOc
	TjCIZo+zIjVDTeDkjelO1HjxhhGweQU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=none;
	spf=pass (imf26.hostedemail.com: domain of 3yVkqawkbAIY289ukvvo1kzzsn.qyyqvo42o1myx3ox3.myw@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.167.208 as permitted sender) smtp.mailfrom=3yVkqawkbAIY289ukvvo1kzzsn.qyyqvo42o1myx3ox3.myw@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
Received: by mail-oi1-f208.google.com with SMTP id 5614622812f47-5804343488cso1183512b6e.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:06:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937609; x=1798542409;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8wscOAXAcguxlF5bu1uIAklO/RL7Pn4Dj0JS33IkllE=;
        b=CB9JfM5r8HXXpxd1D5U7C0W6pyZXOaGE45/1DFjaFiKHzz7VE+xfI4Kbf6dffoqGSN
         oVQhWgw9D4WJgBJs7kFN0RalCkZOsN6zaUtEeiox0ZDU1ISfacOO51ZnAKomqSdt6gqL
         mxHJXCLdd5AkdXjlk+ZPA1VqKVk749pbguU3uPRJBqhEfLYuIJfKcHULD41fiDgpmsHo
         TA9m3jazKA3B1YZQ2gUaxsgCvRqI9HiZsKY8AIP5qBT0UOMjHFT/2JQVEAaGb9PNJS40
         95Z2VqXwg7Y4DjejnCyAWMFt2G0O8tRSgYe1GUmMYK7GvY/3oUXLf5GvhLK51WNmHmu7
         1vJg==
X-Forwarded-Encrypted: i=1; AL+hErHXBBTi7KQSCk6HQwK5MQLrI+JcUjyATBUeyoOQedKUaR4WmwGZS+eW/uhlOIIn+Pm5vAlPnZLUdQ==@kvack.org
X-Gm-Message-State: AB4q+uH4c9HVPOesa7dcGW7RwIsTPcLIZOUu2JxxQYauw4ByPRfYQwWv
	jKyRHcnzWSO9OiX8viSiAS/ZE2V+aWuOimxP08Y1dZ9+bvDSqwmK6rTKuRLkPuDOaEubs0rD69P
	FsQAxS3qu/BS0/W+2oIIf9CaxRPpsn7gMQWYHh143Lx1X8eqvSw9SJuSw+5Q=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5086:b0:568:195a:3bb0 with SMTP id
 5614622812f47-5892d1906afmr1798088b6e.23.1797937609709; Tue, 22 Dec 2026
 03:06:49 -0800 (PST)
Date: Tue, 22 Dec 2026 03:06:49 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2a59c9.2b5b5d80.356c7.0a17.GAE@google.com>
Subject: [syzbot] [exfat?] KCSAN: data-race in copy_folio_from_iter_atomic / fat_time_unix2fat
From: syzbot <syzbot+76cd21d4c2f8abc1ab77@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, baolin.wang@linux.alibaba.com, david@kernel.org, 
	exfat@lists.linux.dev, hughd@google.com, linkinjeon@kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, sj1557.seo@samsung.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 8B75A140006
X-Rspamd-Server: rspam03
X-Stat-Signature: wxwjjjqbrz5pxxq1n66w7hnpbe3adjwe
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797937610-70955
X-HE-Meta: U2FsdGVkX1/Yr4Gws0wdxIH0+tQBt4Rk2ff6tVBgAnAL5whC5pvskmByxKg7D0U1yK3Ez09BZD8LYvurbtdtF78nxNy8GlLKtd2H4Ev7/TyuxW+kjWWlP5qXpcmuoKs3D2f502VUJnSO07SSnAgscWpivAu941RUfwWM7Ie6PMZg0COF2XXnfKRZz9LjKenQtVCuWGJRBR6FWklB18KPLvBvertMRs8INtuReei0qF6CqQsV6r5M9VkadT2QA4VTtQ7PNskLQZK202soxXa034Q6S1fFtrkd8yJYHlUjq9l0R6uGXEsZBEhNX/+y/1Y0s8nQdvGAilAD8DpcGA100D/eit/o6U5AL2btRFbO/1hd00gcUqbOx1/rukI7VoDdmyTwRFau0Q2Df+SnQs/jyozN7RictEdNmSaY8ll1ohVoMwl4V/Z2LWzXyCtp7ivJE+hlidoLf6IRx/YJ0UxNu2sIOYTBH4nfaBc13UVfUZpzLWJHmD9h2fWqJWt46nsPj0DRPbmF4DdAcdiggJK+Gaah5CJ4O/4YgPwmDALxOQZ3NnY5qxHXmjvV7BOFPNcABHVfvGwiprVDRA+BiOcH6wOKTy+hF4T8Fh/U9rIxuKhJXtokxY8OjLMuie+ALN9w4vUHVoBec5ZLWG/+i0bwNKuInEh9jXFqaOi6ZhtNtgzG0yo32fjQGyfPn0urvxVx/j3KRq+1ptKEW0hss52GpCLUKoGwSjCcfXgMtW6HgCgun90bTyyI+5yKfUqZo81Sk7SNKsAgXj/duvfijOd+ThkAnDLrrGMxHmxKHdQvuY6u3WBkspnnHN6eraehc5IZUEhD+x0KIC/M2Lj29f1WowSc7Ca9xAQmfscbJNcpYYumwWfNLcQ0cpRhMO4N0Bs21hSDE0Iti8xRlNa1SG5pPz7AyO0pw3cuQOj5q07NvVpMC3eZvEiNkXLFnVEtjmFvXKtBsdsdTd5QUqwrF6N
 OoOtG1fm
 HM2V5a+YjktI6Y/CIMCnr8JcuwDIRSq1aUV4LRWNnYzldC7YtLGs0Nt2ylVwZ5tm8xw9q+YbUFaLmrQkWhXXqt0qLZ+bGoT9qB2a5SWvkF+p5gOsi6WBvA2dMzP9gbIPNolvNi3VNwf4Q+Wl7q/dh0pcBNUJgU2dTmOHh27cqaoGf9MTYeLJ+7tWBOCQYBD+Ojiao2MPmLGXNDvSKopNHeG7pbdh5OC0so38ExhCNwvBqwU3ihLl9d2G1ICC44Uyo5Xx/9OCyAELc0oQX9q+5FzrxM60O9a6n0VElvPsRPSwh1kR+DtRoV87FBSi8/knI14PoWrj9zZEFITVRuXh0PmrPaP7bwSCyyDT4diexxbjWPdvlfOhyU3tdy5da8NHNVOE8a5e5A8HBHZkOQNggLfmc0sqLexlAEFCPdn8xvXqH1QcAg7SxhRujRHM1eqTLzk0v9gCzBm9oaT5yFkUDZOz7ZNLP+XHXpnawRxeIXHZjPzh1ie1Qq1NVKElTQJFy7K02WhFY5DBhPWJfYZq+CCV4KyBU0azAS+CKcqForIqTE9Z+oGrf3z7vqM9fBL2CJ/vQq1ZQLbs5EKsBTRQaFoJlBHs2/V1rfNCnj2w5u7hx6UfIPs+jGcLBprgbLQK1QGknVDHcPgaFrTmP8tJPWhDO9wkeGXKBU8jemIa0OweN1AEyl1nwvual6u0Bbhtkl0y/GwOfTxL+/m9z+bw/iHeSh/5Gd/N6Xc/JbCqDa37PK4jBnDNwhksBnT9J0UtDL9jCRGplyVbx85oMRlKPvoqiCcxaStIMpF6t0zxTvtUhw6BZspm1hI/x0ZPXvOTYph+iuv28c2CVTPyLQ+C/xDm4djZxZ2DUXkXOewzgYJQoCl7FNPDm3E/KfmOhF4LPjNHdjTfsmsMGgJyjMP8sL/CXmrqlGQ+mEeOejB6YrHy43AsYVZsVxIsBUCPMGY7xQ4FCZWaxxrZl3AXP4GQtFCp6E7u9
 9oomurjs
 VSnZzANFofvQEwE4vECDwdtf7dM7WnCtqOBCe80LWm2PtvfRH6skGEsP9+wvUYsaF6QuuqBVKoBz3m/2IEsqtDiIfC9HkXz+0f1BjWu5bclejrDg9/fpQOR0mgYD5s7XLXRvI9jlkWxjacQKxPHTnhvq9zbcqWpjVFLuqsf8JcXAaIZqJV6KYciWYCaNZMJmm1ipDu5ESmDDYzc9y19lfsFGu+px++swHVrmyygNzr2JiagDLMNPkERVumjSE5SvVbDCyCWhVpnT6AyaIpa/DYtnKLFXdhKTSO6E8zjHdd5FPzGq2fEctWNRwZ7x1SgT/sRhfWY4i+MIqSd1iHkdWHYqRKEDEzBynKPi0iptt3aR8htlTxbLuov0QX9F4sz8XCGJJcKUVMVoM7VDEfSTusSDWErUOfZ3Un4GqFPtrmUZzp9jstCo1ML74oPTRCyUOlX3Hm1+zlrx4eT3uXVNPR2ts+vIICO7/6J1X7aZL+JKJyXmwwguMNujjnR1gaCxRK9SA5cbxLehHND5ElhDFtT3U2kH3fUcANaaAYl/36He7XltBBJOpxhL3hKnryFHuxu4+OKab6QcBjQm7r7ZUrX/HYPiTyjNV0U5KSKfLkmuLRF4cLcbCrXiHcfibNsPm0Zn1LNpRPWj6uY7MC95dA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    015013480955 Merge tag 'riscv-for-linus-7.4-rc8' of git://.=
.
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=3D137308ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D56904b035e217f5=
a
dashboard link: https://syzkaller.appspot.com/bug?extid=3D76cd21d4c2f8abc1a=
b77
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/9fc7ea5478db/disk-=
01501348.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/6176813a0b9b/vmlinux-=
01501348.xz
kernel image: https://storage.googleapis.com/syzbot-assets/4c1ae3d93c81/bzI=
mage-01501348.xz

AI-generated root cause summary:
`__fat_write_inode()` in `fs/fat/inode.c` reads the directory block via
`sb_bread()` and modifies the `struct msdos_dir_entry` fields (including
timestamps via `fat_time_unix2fat()`) in `bh->b_data` without acquiring
`lock_buffer(bh)` or waiting for in-flight writeback. When the underlying b=
lock
device's writeback path (`blkdev_writepages()` -> `__block_write_full_folio=
()`)
has already locked `bh` (`BH_Lock`) and submitted it for asynchronous
writeback=E2=80=94which is read in software by the `loop` driver via
`copy_folio_from_iter_atomic()`=E2=80=94CPU 0 reads `bh->b_data` concurrent=
ly with CPU
1's updates in `__fat_write_inode()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D76cd21d4c=
2f8abc1ab77

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+76cd21d4c2f8abc1ab77@syzkaller.appspotmail.com

loop8: detected capacity change from 0 to 512
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KCSAN: data-race in copy_folio_from_iter_atomic / fat_time_unix2fat

read to 0xffff888123c4e600 of 512 bytes by task 4653 on cpu 0:
 memcpy_from_iter lib/iov_iter.c:85 [inline]
 iterate_bvec include/linux/iov_iter.h:123 [inline]
 iterate_and_advance2 include/linux/iov_iter.h:306 [inline]
 iterate_and_advance include/linux/iov_iter.h:332 [inline]
 __copy_from_iter lib/iov_iter.c:261 [inline]
 copy_folio_from_iter_atomic+0x73a/0x1050 lib/iov_iter.c:491
 generic_perform_write+0x36a/0x580 mm/filemap.c:4435
 shmem_file_write_iter+0xc5/0xf0 mm/shmem.c:3726
 lo_rw_aio+0x6e9/0x7a0 drivers/block/loop.c:-1
 do_req_filebacked drivers/block/loop.c:-1 [inline]
 loop_handle_cmd drivers/block/loop.c:1847 [inline]
 loop_process_work+0x569/0xb00 drivers/block/loop.c:1882
 loop_workfn+0x31/0x40 drivers/block/loop.c:1906
 process_one_work kernel/workqueue.c:3512 [inline]
 process_scheduled_works+0x583/0xa90 kernel/workqueue.c:3595
 worker_thread+0x56c/0x770 kernel/workqueue.c:3676
 kthread+0x248/0x2a0 kernel/kthread.c:436
 ret_from_fork+0x146/0x330 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

write to 0xffff888123c4e6b6 of 2 bytes by task 11761 on cpu 1:
 fat_time_unix2fat+0x1c5/0x2a0 fs/fat/misc.c:276
 __fat_write_inode fs/fat/inode.c:937 [inline]
 fat_write_inode+0x40e/0x580 fs/fat/inode.c:965
 write_inode fs/fs-writeback.c:1634 [inline]
 __writeback_single_inode+0x33a/0x7f0 fs/fs-writeback.c:1877
 writeback_single_inode+0x182/0x430 fs/fs-writeback.c:1952
 sync_inode_metadata+0x6e/0xa0 fs/fs-writeback.c:3127
 writeback_inode fs/fat/inode.c:1928 [inline]
 fat_flush_inodes+0x77/0x150 fs/fat/inode.c:1948
 fat_truncate_blocks+0x53f/0x5b0 fs/fat/file.c:429
 fat_write_failed fs/fat/inode.c:221 [inline]
 fat_write_end+0xc7/0x170 fs/fat/inode.c:250
 generic_perform_write+0x3bc/0x580 mm/filemap.c:4438
 __generic_file_write_iter+0x9e/0x120 mm/filemap.c:4534
 generic_file_write_iter+0x77/0x1f0 mm/filemap.c:4560
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x57a/0x9b0 fs/read_write.c:667
 ksys_write+0xdc/0x1a0 fs/read_write.c:719
 __do_sys_write fs/read_write.c:730 [inline]
 __se_sys_write fs/read_write.c:727 [inline]
 __x64_sys_write+0x40/0x50 fs/read_write.c:727
 x64_sys_call+0x154e/0x2550 arch/x86/include/generated/asm/syscalls_64.h:2
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11761 Comm: syz.8.2191 Not tainted syzkaller #0 PREEMPT(=
lazy)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D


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

