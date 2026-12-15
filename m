Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C430606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z25SVjFZ
Received: by kanga.kvack.org (Postfix)
	id 8CF4F6B00EF; Tue, 15 Dec 2026 10:55:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87F096B05B1; Tue, 15 Dec 2026 10:55:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76E226B05B3; Tue, 15 Dec 2026 10:55:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 42F6B6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:55:42 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CFD5780743
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:55:41 +0000 (UTC)
X-FDA: 85546667682.05.90C71AC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 14A1FC0018
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:55:39 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z25SVjFZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797350140;
	b=qVaJfUI3sIvRrd0jXpmwv6Nw6+jEccIWa5q6/49GZnIMbWPf/KNML9O0eM8ZrILhJlMq/7
	9qiXye5N5wJRBXBbNmEvXb4Ck7OvAlB1FbxqQ5qQdqysGYvDrqvgvQ7UKh61jC4/LMkg4P
	jiHbhukOZHczKc9eBZMg6l9Hmo5w34s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797350140;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UzwHgda8I5gWlwIjy0aeNoMLcIzvIOoibM7dAOBMOrw=;
	b=6mcvdzD88mKXxqimivmLikf6CMW+wP0oY77lJ2SfBz55Wp8/DS9KBj8cgOnfccLWYquVto
	jvy2jcXqIBbyWvot2ppya1aqTaU0TwCZVwbMid5eu/k1XUQDbwPKzg594P3m4Vm8atp2VD
	XCHxCN3qW/GwLxUuplNHjrtnQauzEJk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z25SVjFZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 35E484488B;
	Tue, 15 Dec 2026 15:55:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7968C1F01567;
	Tue, 15 Dec 2026 15:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350139;
	bh=UzwHgda8I5gWlwIjy0aeNoMLcIzvIOoibM7dAOBMOrw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z25SVjFZk64EjK2KV4FXIy0Dzm2GI9NHrfJq/KiL6/t6k0RAuFJp36sJk6id9FW53
	 WBh39HYOpyQmfGwDKrRou3LZ5VGMMbFfKrae3Gri3iz9OykWaxos//NKWAsDpRsgSF
	 xi/GtsXBxBwXFaV2SrmWdcbq1YEoOlyCwMcCoo9rv3PyaoDBSvDSgbzzB0CjgDS+Au
	 nS2Dq4ewUqe94GuiJeBYbcLuk/TRcjR/Gjw0CB6+CX7ohNaGFKZTgEZZiar6mQCGU/
	 0HHfI4qNkQVlnaQVBTh3Z7TrX0iOQybybpUjE959N4+NBZxm36U37qvyDVBBBiNBz6
	 2Uk6mKBooNEWQ==
Date: Tue, 15 Dec 2026 15:55:30 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: syzbot <syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com>
Cc: akpm@linux-foundation.org, axboe@kernel.dk, david@kernel.org, 
	edumazet@google.com, jannh@google.com, josef@toxicpanda.com, kartikey406@gmail.com, 
	liam@infradead.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, nbd@other.debian.org, pfalcato@suse.de, shakeel.butt@linux.dev, 
	surenb@google.com, syzkaller-bugs@googlegroups.com, vbabka@kernel.org
Subject: Re: [syzbot] [nbd?] possible deadlock in hugetlb_vma_lock_read (3)
Message-ID: <ayFielH3MWeSmOK1@gremlin>
References: <6b2160e3.7c4039fe.7e963.0177.GAE@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6b2160e3.7c4039fe.7e963.0177.GAE@google.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: w9uk17enpxdi1dfr3t1jeq7eh31diqss
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 14A1FC0018
X-HE-Tag: 1797350139-195518
X-HE-Meta: U2FsdGVkX1+BAOKD+unZbTLzzP5ZUED1L7fDpWWkqjwMFZqZH8aw9Ntb8cdR6q5HZU/wkVRn8gafl0OOn61xNtovkvXEl877Y35C7qjGxj1Xi59M1hOahdetQnd93Tlhg7BfhVwcF1G34ibFWjA+fkF0iuE7E/nJJYV1F5yGyqFdTURO+yYh0cXvDfVHx++SRFhylopmt4kmwoPvwx9WPEWQnphJZgVQmwQzHRIxV5ll+0kwPhKf3HEM8UYow37dzmVtxjykjjPl7dZ3EQx5sLzoIR8A2o2/OzOjTAl/ZjoZZi0Tn4TMq8i2Mhw5Jm8JTS5sURPnXUjyW0NCDrVpTUvRpGr248mQDygQTLRMUZypNOZeQGdszmjJAbt9b0MBhwKj0C4PwZ9qTBRIBbozwDr5BULYS5F1L/CDVzl6Trkfwtrd4ah04dZcByNCfq0bD8bprsU12VXgzSAbfOgD8YCpG4LpsOljK6/+fmOXwRqTUAkWsjHYkroeiOdKHRO/ZQYn5M4tBZrZrUQWBsX92SFiv/HykZgMFtls/1OX8GtpoueRCzOTUJ4KJbC2dWGgtKwPJJAmrTXnya0E6pzUSR1Ll31fWSSoi2k3EKb9eCx/PiZ/4zlWPKYrqMBflnC0ezq1sENCTf1RHRe70m94f4ykLQeXZc0ZvVsYkksSFws59XXV8QHNDICSIo7ld3Z6R7nxUwC5I4TNM1S+4Jj4nFRxsjNIKtODy06v1HadrmGg7kbMGaY6S5bNpme7KDolHtk56QODs1b3SRIRlihoJV5KX5XCI6psDNTOdWxWwTRvLmGkX6OgPer6cT8+yYsVJsrTcPBg16y46VC+DinpSz7mpTOwHTaFBS2a95Iq278zW7LHTKIHdaie8lmH492a4QFgg9ehM3Kcn77FkxHCWuScI2NmBPvZHBTBDr/qnrVkdaP96E/w5ptwQnqKRQ5fZXZRq1tp/dB4ngjaBzK
 b9zIkLWl
 iaDK25wTQo7Ye+cGNBkXcqFdWw/JjN4UnG6wg/qYWqjSypr2ke+QHGleIOmBuH/R18UDqHTFrD42FuqKQUkjfs78x/e66XEsP7v1LOV2KdVRHG8RvcRTVKDgBnvDKIXyETDINuc+dOZQVb1BgWVsHdpX93UPBi9QUnvC35ur28ksxR9lC+sS8+mKLVOdhPrdau7ZyUes5WG1P8X9xEQDpRmt6+5hGKwPwhC4Vdae9YqGgHe72FYobzvHQIBSfLhFIg9OF14YMisecvCjHZwmV9XNP4SUcwUcC9UNJ9s7vp0gcHanzbdiSXNyMHApN/O5eX1QjV9ySaOPS/VhXNgE12cMyxIjF9L/Tz5hDWlSxjxrn32TR7WjWqkfPuvBxx1GRRcim2RN50YRiUQk6xXSSIaSaRH/TvXCf4VH79IbtK9sQ2Cta7O6fHK8g6/crSTX7eHx22EtZUEIWRE8U5Sb3gTIWa4hykWtobzVXWCvTG4qYjlc/hmuykZlzaixGvcNy9jg0jNqJ2y6WDSLhirCHhVMek9+fp+xMZwtDzopDQc5ZjuWAsBVCYYYMjLTYJuPb+ZiT1tzxNpImOmdCcsLSm/zo+NXXHHEs4Ar/GIIfArhCF/lXTQ7bp8chgOTfqc3Ea00d0IaqTh/FMzuSBeWYCZuFz6+jLycM80I3P1OD4//wRHGpdy111sFJQstc753SNJZHB+8dsQTVkg9ZlVrNezenPIMmFAeFUS97xGCH2AQ9gAZylquu0X2OxX3XMHzLd64u9MJwTp7VvpMdyVyPNymUrf0i8rQ8R/Q4k3vcbYTPxDCVQhruC6Qg4kAGllQi4BQTZHJgJPh4Pzombn4LjkHxVUqb/i1tOM76nDUWj8D3l5DJmzXd7nsty2zlMtSNvl89noR5916kLGB37CEcLe1M6V0MApJKb0JB7mROt/mHMNuqX09b6QqlwaUVAk+WDCHXaUun7clXFy9fqwjkxwXYnxF1
 XCsPR35y
 yyS2mp5hOauKiir/WBRiMCKQOCvxB9Dt296aYBJKe1z9sNt4wX7oQPwXa5zgVN2hVAgUuff5JBT+PWtE5GqpUP6NpVtqHL8uYzIsbczduUExRLn1fsOoQ3IGKDaPhQRs/K1VqzylzVD5pH/GjaQTb8bTcrC2fmmJpJvxjkkm9A5TkEjvsJ8fdNH3OvIZ1xOqEfby3Ei5bO9B+L3pQ+V1cB4t1DBUHzraQp+DYLRhetXaDyULUTX3QgMp99cm19q6seEPC1+D0WOgHBdJxgfuODwhq+HTAD1UFX/iTQ3rBwjSE3Smaq61VCffWsQGJLLpGLBxIpojRZokMOHWPMk+zB0uvbbE+8ifT2KU2fUKeF4kJub3+v/uwZk0Nn8xkwoaY32mDgRE/qxxSTyC/r2FOJvCDAXOrXKS+IG8BrdopDIqcat7yLH4ZR66X/fI1IOeG0zQwSDZsuxjDsTdlJ7j2s8oxoEO+hzutJopYdvV4hXe21lzbCkaGrEGIlaXcgdsu7oLOVEY/rE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry Jens, this seems to be in your camp :)

Claude says it's more like d532cddb6c60 (I mean obviously, 9280e6edf656 just
drops a WARN_ON()).

But it says spurious - 'they share a class because reclassification was
skipped. The class name has no -NBD suffix, so nbd_reclassify_socket() bailed
out on !sock_allow_reclassification(), i.e. the user-supplied fd was busy at
that instant.'

I think mm tends to get pinged on these because the locks happen to fall out
that way even when it comes from elsewhere.

#syz set subsystems: nbd

On Tue, Dec 15, 2026 at 07:46:43AM -0800, syzbot wrote:
> Hello,
>
> syzbot found the following issue on:
>
> HEAD commit:    09a36f3815fa Merge tag 'for-7.4-rc6-tag' of git://git.kern..
> git tree:       upstream
> console output: https://syzkaller.appspot.com/x/log.txt?x=1338f97d580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=ff415f413a452da2
> dashboard link: https://syzkaller.appspot.com/bug?extid=31ecad7f62245b251cc1
> compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
>
> Unfortunately, I don't have any reproducer for this issue yet.
>
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/b5d34cf780bb/disk-09a36f38.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/a6ed15f194ff/vmlinux-09a36f38.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/629a8308bae2/bzImage-09a36f38.xz
>
> The issue was bisected by AI to:
>
> commit 9280e6edf65662b6aafc8b704ad065b54c08b519
> Author: Deepanshu Kartikey <kartikey406@gmail.com>
> Date:   Sun Jun 21 23:52:55 2026 +0000
>
>     nbd: don't warn when reclassifying a busy socket lock
>
> reasoning:      https://syzkaller.appspot.com/ai_job?id=2c960349-d757-4a48-b6ae-bee14d0441de
>
> AI-generated root cause summary:
> Lockdep detects a circular locking dependency (&vma_lock->rw_sema -> fs_reclaim
> -> q->q_usage_counter -> q->elevator_lock -> set->srcu -> cmd->lock ->
> nsock->tx_lock -> sk_lock-AF_INET6 -> &mm->mmap_lock -> vm_lock ->
> &vma_lock->rw_sema) because drivers/block/nbd.c fails to reliably isolate its
> socket lockdep class from user-space sockets. In nbd_add_socket() and
> nbd_genl_reconnect_sock_cb(), nbd_reclassify_socket() silently returns without
> reclassifying the socket if !sock_allow_reclassification(sk) (for example, when
> another thread holds lock_sock() or softirq holds bh_lock_sock() on the
> user-supplied fd), leaving the NBD socket with the generic sk_lock-AF_INET6
> class. Consequently, lockdep conflates NBD's socket lock (acquired under
> nsock->tx_lock in nbd_mark_nsock_dead() / nbd_send_cmd()) with user-space socket
> syscalls (such as rawv6_sendmsg() faulting on user memory under
> sk_lock-AF_INET6). Moreover, because userspace retains the socket fd, concurrent
> user-space socket operations faulting on user memory can trigger a real deadlock
> with NBD block I/O during memory reclaim.
>
> full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=31ecad7f62245b251cc1
>
> IMPORTANT: if you fix the issue, please add the following tag to the commit:
> Reported-by: syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com
>
> The bisection result may be wrong.
> If you agree with it, please also add:
> Fixes: 9280e6edf656 ("nbd: don't warn when reclassifying a busy socket lock")
>
> ======================================================
> WARNING: possible circular locking dependency detected
> syzkaller #0 Tainted: G             L
> ------------------------------------------------------
> syz.2.6612/28908 is trying to acquire lock:
> ffff88804f10cd70 (&vma_lock->rw_sema){++++}-{4:4}, at: hugetlb_vma_lock_read+0xaa/0x120 mm/hugetlb.c:314
>
> but task is already holding lock:
> ffff88804029f948 (vm_lock){++++}-{0:0}, at: lock_vma_under_rcu+0x11d/0x590 mm/mmap_lock.c:338
>
> which lock already depends on the new lock.
>
>
> the existing dependency chain (in reverse order) is:
>
> -> #9 (vm_lock){++++}-{0:0}:
>        lock_acquire kernel/locking/lockdep.c:5942 [inline]
>        lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
>        __vma_start_exclude_readers+0x2b4/0x870 mm/mmap_lock.c:124
>        __vma_start_write+0x11c/0x280 mm/mmap_lock.c:147
>        vma_start_write include/linux/mmap_lock.h:324 [inline]
>        mprotect_fixup+0x3f1/0x1340 mm/mprotect.c:835
>        setup_arg_pages+0x676/0xd60 fs/exec.c:675
>        load_elf_binary+0x670/0x51d0 fs/binfmt_elf.c:1028
>        search_binary_handler fs/exec.c:1777 [inline]
>        exec_binprm fs/exec.c:1809 [inline]
>        bprm_execve fs/exec.c:1865 [inline]
>        bprm_execve+0x8cd/0x1940 fs/exec.c:1841
>        kernel_execve+0x31e/0x3a0 fs/exec.c:2009
>        try_to_run_init_process+0x14/0x60 init/main.c:1561
>        kernel_init+0x141/0x1e0 init/main.c:1691
>        ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
>        ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
>
> -> #8 (&mm->mmap_lock){++++}-{4:4}:
>        lock_acquire kernel/locking/lockdep.c:5942 [inline]
>        lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
>        __might_fault+0xde/0x140 mm/memory.c:7602
>        _inline_copy_from_user include/linux/uaccess.h:169 [inline]
>        _copy_from_user+0x29/0xd0 lib/usercopy.c:18
>        copy_from_user include/linux/uaccess.h:222 [inline]
>        csum_and_copy_from_user include/net/checksum.h:31 [inline]
>        copy_from_user_iter_csum net/core/skbuff.c:7806 [inline]
>        iterate_ubuf include/linux/iov_iter.h:30 [inline]
>        iterate_and_advance2 include/linux/iov_iter.h:302 [inline]
>        csum_and_copy_from_iter_full+0x21a/0x1fe0 net/core/skbuff.c:7818
>        ip_generic_getfrag+0x172/0x270 net/ipv4/ip_output.c:957
>        raw6_getfrag+0x22c/0x290 net/ipv6/raw.c:743
>        __ip6_append_data+0x3f85/0x4ad0 net/ipv6/ip6_output.c:1751
>        ip6_append_data net/ipv6/ip6_output.c:1904 [inline]
>        ip6_append_data+0x10b/0x410 net/ipv6/ip6_output.c:1873
>        rawv6_sendmsg+0x1696/0x4680 net/ipv6/raw.c:922
>        inet_sendmsg+0x11c/0x140 net/ipv4/af_inet.c:866
>        sock_sendmsg_nosec net/socket.c:798 [inline]
>        __sock_sendmsg net/socket.c:816 [inline]
>        ____sys_sendmsg+0x9a0/0xb90 net/socket.c:2711
>        ___sys_sendmsg+0x208/0x270 net/socket.c:2768
>        __sys_sendmsg+0x166/0x220 net/socket.c:2800
>        do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>        do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> -> #7 (sk_lock-AF_INET6){+.+.}-{0:0}:
>        lock_acquire kernel/locking/lockdep.c:5942 [inline]
>        lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
>        lock_sock_nested+0x41/0xf0 net/core/sock.c:3914
>        lock_sock include/net/sock.h:1717 [inline]
>        inet_shutdown+0x67/0x410 net/ipv4/af_inet.c:913
>        nbd_mark_nsock_dead+0xae/0x5c0 drivers/block/nbd.c:319
>        sock_shutdown+0x16b/0x200 drivers/block/nbd.c:420
>        nbd_clear_sock drivers/block/nbd.c:1464 [inline]
>        nbd_config_put+0x3d5/0x9b0 drivers/block/nbd.c:1493
>        nbd_genl_connect+0xd72/0x1770 drivers/block/nbd.c:2320
>        genl_family_rcv_msg_doit+0x214/0x300 net/netlink/genetlink.c:1116
>        genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
>        genl_rcv_msg+0x560/0x800 net/netlink/genetlink.c:1211
>        netlink_rcv_skb+0x159/0x420 net/netlink/af_netlink.c:2591
>        genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
>        netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
>        netlink_unicast+0x668/0x950 net/netlink/af_netlink.c:1368
>        netlink_sendmsg+0x9ac/0x10c0 net/netlink/af_netlink.c:1927
>        sock_sendmsg_nosec net/socket.c:798 [inline]
>        __sock_sendmsg net/socket.c:816 [inline]
>        ____sys_sendmsg+0xa13/0xb90 net/socket.c:2711
>        ___sys_sendmsg+0x208/0x270 net/socket.c:2768
>        __sys_sendmsg+0x166/0x220 net/socket.c:2800
>        do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>        do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> -> #6 (&nsock->tx_lock){+.+.}-{4:4}:
>        lock_acquire kernel/locking/lockdep.c:5942 [inline]
>        lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
>        __mutex_lock_common kernel/locking/mutex.c:646 [inline]
>        __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
>        nbd_handle_cmd drivers/block/nbd.c:1143 [inline]
>        nbd_queue_rq+0x42d/0xfa0 drivers/block/nbd.c:1207
>        blk_mq_dispatch_rq_list+0x428/0x1e60 block/blk-mq.c:2141
>        __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
>        blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
>        __blk_mq_sched_dispatch_requests+0xcea/0x1620 block/blk-mq-sched.c:307
>        blk_mq_sched_dispatch_requests+0xd7/0x1c0 block/blk-mq-sched.c:329
>        blk_mq_run_work_fn+0x130/0x380 block/blk-mq.c:2555
>        process_one_work+0xaeb/0x1b40 kernel/workqueue.c:3512
>        process_scheduled_works kernel/workqueue.c:3595 [inline]
>        worker_thread+0x5ef/0xe50 kernel/workqueue.c:3676
>        kthread+0x373/0x450 kernel/kthread.c:436
>        ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
>        ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
>
> -> #5 (&cmd->lock){+.+.}-{4:4}:
>        lock_acquire kernel/locking/lockdep.c:5942 [inline]
>        lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
>        __mutex_lock_common kernel/locking/mutex.c:646 [inline]
>        __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
>        nbd_queue_rq+0xba/0xfa0 drivers/block/nbd.c:1199
>        blk_mq_dispatch_rq_list+0x428/0x1e60 block/blk-mq.c:2141
>        __blk_mq_do_dispatch_sched block/blk-mq-sched.c:168 [inline]
>        blk_mq_do_dispatch_sched block/blk-mq-sched.c:182 [inline]
>        __blk_mq_sched_dispatch_requests+0xcea/0x1620 block/blk-mq-sched.c:307
>        blk_mq_sched_dispatch_requests+0xd7/0x1c0 block/blk-mq-sched.c:329
>        blk_mq_run_work_fn+0x130/0x380 block/blk-mq.c:2555
>        process_one_work+0xaeb/0x1b40 kernel/workqueue.c:3512
>        process_scheduled_works kernel/workqueue.c:3595 [inline]
>        worker_thread+0x5ef/0xe50 kernel/workqueue.c:3676
>        kthread+0x373/0x450 kernel/kthread.c:436
>        ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
>        ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
>
> -> #4 (set->srcu){.+.+}-{0:0}:
>        lock_sync kernel/locking/lockdep.c:5991 [inline]
>        lock_sync+0xb5/0x120 kernel/locking/lockdep.c:5979
>        srcu_lock_sync include/linux/srcu.h:261 [inline]
>        __synchronize_srcu+0xa2/0x310 kernel/rcu/srcutree.c:1662
>        blk_mq_wait_quiesce_done block/blk-mq.c:284 [inline]
>        blk_mq_wait_quiesce_done block/blk-mq.c:281 [inline]
>        blk_mq_quiesce_queue block/blk-mq.c:304 [inline]
>        blk_mq_quiesce_queue+0x149/0x1c0 block/blk-mq.c:299
>        elevator_switch+0x17b/0x7e0 block/elevator.c:576
>        elevator_change+0x352/0x530 block/elevator.c:681
>        elevator_set_default+0x29e/0x360 block/elevator.c:754
>        blk_register_queue+0x49e/0x640 block/blk-sysfs.c:992
>        __add_disk+0x7dd/0xf10 block/genhd.c:531
>        add_disk_fwnode+0x118/0x480 block/genhd.c:600
>        add_disk include/linux/blkdev.h:799 [inline]
>        nbd_dev_add+0x779/0xb10 drivers/block/nbd.c:2027
>        nbd_init+0x2c5/0x2e0 drivers/block/nbd.c:2744
>        do_one_initcall+0x11c/0x6f0 init/main.c:1432
>        do_initcall_level init/main.c:1494 [inline]
>        do_initcalls init/main.c:1510 [inline]
>        do_basic_setup init/main.c:1530 [inline]
>        kernel_init_freeable+0x6ea/0x7b0 init/main.c:1745
>        kernel_init+0x21/0x1e0 init/main.c:1635
>        ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
>        ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
>
> -> #3 (&q->elevator_lock){+.+.}-{4:4}:
>        lock_acquire kernel/locking/lockdep.c:5942 [inline]
>        lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
>        __mutex_lock_common kernel/locking/mutex.c:646 [inline]
>        __mutex_lock+0x19f/0x1c10 kernel/locking/mutex.c:821
>        elevator_change+0x1bc/0x530 block/elevator.c:679
>        elv_iosched_store+0x38e/0x440 block/elevator.c:831
>        queue_attr_store+0x25f/0x2f0 block/blk-sysfs.c:906
>        sysfs_kf_write+0xf2/0x150 fs/sysfs/file.c:145
>        kernfs_fop_write_iter+0x42a/0x680 fs/kernfs/file.c:351
>        new_sync_write fs/read_write.c:575 [inline]
>        vfs_write+0x6af/0x1040 fs/read_write.c:667
>        ksys_write+0x12a/0x250 fs/read_write.c:719
>        do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>        do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> -> #2 (&q->q_usage_counter(io)#66){++++}-{0:0}:
>        lock_acquire kernel/locking/lockdep.c:5942 [inline]
>        lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
>        blk_alloc_queue+0x610/0x790 block/blk-core.c:503
>        blk_mq_alloc_queue+0x174/0x290 block/blk-mq.c:4471
>        __blk_mq_alloc_disk+0x29/0x120 block/blk-mq.c:4518
>        null_add_dev+0xe19/0x1e10 drivers/block/null_blk/main.c:2018
>        null_create_dev drivers/block/null_blk/main.c:2115 [inline]
>        null_init+0x36b/0x460 drivers/block/null_blk/main.c:2179
>        do_one_initcall+0x11c/0x6f0 init/main.c:1432
>        do_initcall_level init/main.c:1494 [inline]
>        do_initcalls init/main.c:1510 [inline]
>        do_basic_setup init/main.c:1530 [inline]
>        kernel_init_freeable+0x6ea/0x7b0 init/main.c:1745
>        kernel_init+0x21/0x1e0 init/main.c:1635
>        ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
>        ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
>
> -> #1 (fs_reclaim){+.+.}-{0:0}:
>        lock_acquire kernel/locking/lockdep.c:5942 [inline]
>        lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
>        __fs_reclaim_acquire mm/page_alloc.c:4388 [inline]
>        fs_reclaim_acquire+0xc4/0x100 mm/page_alloc.c:4402
>        might_alloc include/linux/sched/mm.h:316 [inline]
>        prepare_alloc_pages+0x166/0x5b0 mm/page_alloc.c:5165
>        __alloc_frozen_pages_noprof+0x1b9/0x31e0 mm/page_alloc.c:5490
>        alloc_pages_mpol+0x201/0x560 mm/mempolicy.c:2520
>        alloc_pages_noprof+0x1a/0x160 mm/mempolicy.c:2611
>        pagetable_alloc_noprof include/linux/mm.h:4014 [inline]
>        pmd_alloc_one_noprof include/asm-generic/pgalloc.h:143 [inline]
>        __pmd_alloc+0x3b/0x750 mm/memory.c:7101
>        pmd_alloc include/linux/mm.h:3930 [inline]
>        huge_pte_alloc+0x5ce/0x740 mm/hugetlb.c:7315
>        hugetlb_fault+0x30f/0x1470 mm/hugetlb.c:6191
>        handle_mm_fault+0x6c5/0xa30 mm/memory.c:7009
>        do_user_addr_fault+0x745/0x12f0 arch/x86/mm/fault.c:1394
>        handle_page_fault arch/x86/mm/fault.c:1483 [inline]
>        exc_page_fault+0x6f/0xd0 arch/x86/mm/fault.c:1536
>        asm_exc_page_fault+0x26/0x30 arch/x86/include/asm/idtentry.h:595
>        copy_user_generic arch/x86/include/asm/uaccess_64.h:126 [inline]
>        raw_copy_to_user arch/x86/include/asm/uaccess_64.h:147 [inline]
>        _inline_copy_to_user include/linux/uaccess.h:202 [inline]
>        _copy_to_user+0x9f/0xd0 lib/usercopy.c:24
>        copy_to_user include/linux/uaccess.h:230 [inline]
>        do_insn_ioctl+0x230/0x520 drivers/comedi/comedi_fops.c:1794
>        comedi_unlocked_ioctl+0xf68/0x3310 drivers/comedi/comedi_fops.c:2422
>        vfs_ioctl fs/ioctl.c:52 [inline]
>        __do_sys_ioctl fs/ioctl.c:598 [inline]
>        __se_sys_ioctl fs/ioctl.c:584 [inline]
>        __x64_sys_ioctl+0x18e/0x210 fs/ioctl.c:584
>        do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>        do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> -> #0 (&vma_lock->rw_sema){++++}-{4:4}:
>        check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
>        check_prevs_add kernel/locking/lockdep.c:3328 [inline]
>        validate_chain kernel/locking/lockdep.c:3952 [inline]
>        __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
>        lock_acquire kernel/locking/lockdep.c:5942 [inline]
>        lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
>        down_read+0x94/0x4c0 kernel/locking/rwsem.c:1574
>        hugetlb_vma_lock_read+0xaa/0x120 mm/hugetlb.c:314
>        walk_hugetlb_range mm/pagewalk.c:348 [inline]
>        __walk_page_range+0x410/0x850 mm/pagewalk.c:425
>        walk_page_range_vma_unsafe+0x209/0x8f0 mm/pagewalk.c:735
>        walk_page_range_vma+0x63/0x90 mm/pagewalk.c:745
>        do_mincore+0x17d/0x4b0 mm/mincore.c:260
>        __do_sys_mincore mm/mincore.c:332 [inline]
>        __se_sys_mincore mm/mincore.c:290 [inline]
>        __x64_sys_mincore+0x235/0x4a0 mm/mincore.c:290
>        do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>        do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
>        entry_SYSCALL_64_after_hwframe+0x77/0x7f
>
> other info that might help us debug this:
>
> Chain exists of:
>   &vma_lock->rw_sema --> &mm->mmap_lock --> vm_lock
>
>  Possible unsafe locking scenario:
>
>        CPU0                    CPU1
>        ----                    ----
>   rlock(vm_lock);
>                                lock(&mm->mmap_lock);
>                                lock(vm_lock);
>   rlock(&vma_lock->rw_sema);
>
>  *** DEADLOCK ***
>
> locks held by syz.2.6612/28908: 1, on CPU#1:
>  #0: ffff88804029f948 (vm_lock){++++}-{0:0}, at: lock_vma_under_rcu+0x11d/0x590 mm/mmap_lock.c:338
>
> stack backtrace:
> CPU: 1 UID: 0 PID: 28908 Comm: syz.2.6612 Tainted: G             L      syzkaller #0 PREEMPT(full)
> Tainted: [L]=SOFTLOCKUP
> Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
> Call Trace:
>  <TASK>
>  __dump_stack lib/dump_stack.c:94 [inline]
>  dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
>  print_circular_bug.cold+0x178/0x1be kernel/locking/lockdep.c:2087
>  check_noncircular+0x146/0x160 kernel/locking/lockdep.c:2219
>  check_prev_add+0xeb/0xe60 kernel/locking/lockdep.c:3209
>  check_prevs_add kernel/locking/lockdep.c:3328 [inline]
>  validate_chain kernel/locking/lockdep.c:3952 [inline]
>  __lock_acquire+0x1528/0x1f40 kernel/locking/lockdep.c:5288
>  lock_acquire kernel/locking/lockdep.c:5942 [inline]
>  lock_acquire+0x1d1/0x380 kernel/locking/lockdep.c:5899
>  down_read+0x94/0x4c0 kernel/locking/rwsem.c:1574
>  hugetlb_vma_lock_read+0xaa/0x120 mm/hugetlb.c:314
>  walk_hugetlb_range mm/pagewalk.c:348 [inline]
>  __walk_page_range+0x410/0x850 mm/pagewalk.c:425
>  walk_page_range_vma_unsafe+0x209/0x8f0 mm/pagewalk.c:735
>  walk_page_range_vma+0x63/0x90 mm/pagewalk.c:745
>  do_mincore+0x17d/0x4b0 mm/mincore.c:260
>  __do_sys_mincore mm/mincore.c:332 [inline]
>  __se_sys_mincore mm/mincore.c:290 [inline]
>  __x64_sys_mincore+0x235/0x4a0 mm/mincore.c:290
>  do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
>  do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7fe5effa9c99
> Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
> RSP: 002b:00007fe5f0f2f028 EFLAGS: 00000246 ORIG_RAX: 000000000000001b
> RAX: ffffffffffffffda RBX: 00007fe5f0235fa0 RCX: 00007fe5effa9c99
> RDX: 0000200000000800 RSI: 0000000000800000 RDI: 0000200000000000
> RBP: 00007fe5f003b203 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007fe5f0236038 R14: 00007fe5f0235fa0 R15: 00007ffe6b8e9038
>  </TASK>
>
>
> ---
> This report is generated by a bot. It may contain errors.
> See https://goo.gl/tpsmEJ for more information about syzbot.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> syzbot will keep track of this issue. See:
> https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
> For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection
>
> If the report is already addressed, let syzbot know by replying with:
> #syz fix: exact-commit-title
>
> If you want to overwrite report's subsystems, reply with:
> #syz set subsystems: new-subsystem
> (See the list of subsystem names on the web dashboard)
>
> If the report is a duplicate of another one, reply with:
> #syz dup: exact-subject-of-another-report
>
> If you want to undo deduplication, reply with:
> #syz undup

--
Cheers, Lorenzo

