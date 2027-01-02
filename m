Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1A5E606A683
	for <linux-mm@archiver.kernel.org>; Sat,  2 Jan 2027 07:16:51 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id C87DB6B00EF; Sat,  2 Jan 2027 02:16:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C39196B05B1; Sat,  2 Jan 2027 02:16:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B272E6B05B2; Sat,  2 Jan 2027 02:16:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8B93D6B00EF
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 02:16:50 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7D0F01C3CD6
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:16:47 +0000 (UTC)
X-FDA: 85610678454.08.F40688A
Received: from mail-oa2-f1.google.com (mail-oa2-f1.google.com [74.125.231.65])
	by imf09.hostedemail.com (Postfix) with ESMTP id C7E4E140010
	for <linux-mm@kvack.org>; Sat,  2 Jan 2027 07:16:45 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=none;
	spf=pass (imf09.hostedemail.com: domain of 3XKQ4awkbAOcbhiTJUUNaJYYRM.PXXPUNdbNaLXWcNWc.LXV@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 74.125.231.65 as permitted sender) smtp.mailfrom=3XKQ4awkbAOcbhiTJUUNaJYYRM.PXXPUNdbNaLXWcNWc.LXV@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798874206;
	b=UNt/eTmG6QxXcFi1+/UggfJ3Duk6VQC30VWjV8uDgZflfZIMgKVgFlXBgGCc7HW2mLm3z9
	89QZoqTE5idL4zXhaqboMqI1e/tbvFxdqhEHbuKBLp3l+8yxleNjlhxQWfbPn0NGZ5eHPV
	6Q+vvMUD6VtuK+GxPwFDd7+Wji6snDc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798874206;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references; bh=W9cYHZ+HChUDLHT+y5GSw5oIR7gsFLcURQKIc1T3JGo=;
	b=rfUKMoeItpDBxifDx21l9MwQ/s71eqSVw5G1+vM29gR/ErhY8vuZUZ7Id54w2LQr1kyERl
	h7MAzShAEwrQKn9IPEbCuALw5cqJOMITywdOTkpW8MHnXbH/R5ORuQdLQf7YrFBHJT0W++
	MJ7zyRW2xqK5vFAiNdrBiITt8JYNu/U=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=none;
	spf=pass (imf09.hostedemail.com: domain of 3XKQ4awkbAOcbhiTJUUNaJYYRM.PXXPUNdbNaLXWcNWc.LXV@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 74.125.231.65 as permitted sender) smtp.mailfrom=3XKQ4awkbAOcbhiTJUUNaJYYRM.PXXPUNdbNaLXWcNWc.LXV@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
Received: by mail-oa2-f1.google.com with SMTP id 586e51a60fabf-5238df0cfe6so3354569fac.0
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 23:16:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874205; x=1799479005;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9cYHZ+HChUDLHT+y5GSw5oIR7gsFLcURQKIc1T3JGo=;
        b=FHAHHvPhoPx0IIjy+dLVMAxD6xOu9G07biXblftmS1y8Lp0Bo+cz+rXiqvwNidVAOx
         nJMFKNecbhdTm1DhoDkbJIX8B9aG/I/Jhnl0fK7jIh8aqYU/274V6z6gAPxhyUP1OJYD
         gAYNVTvYWhJIQSVPhAcaoq4UyCX9kY6VJ0dliIKx+mW9aKp3RpCCnfHQ7S2k+NNHCQSU
         OBrOFvGZAT6GgpUIUsyN0cld4yHI16J+HJ9SUsXeqfKlgL2lrro213snGPrYMoOONGed
         obZlJnTvTXSazmPQePRP1MB1305vaxLzvJFjiUkvM5Xf2C0eyuqEYGTFnWunDZqn0vEi
         PJVg==
X-Forwarded-Encrypted: i=1; AL+hErHWrO5SR+k2uJlPefnjPXiaC2VpXswMvgyVzuw59hAmwCx+Iv2iSSqmYqJ72ACw6khIDUKMEN+APQ==@kvack.org
X-Gm-Message-State: AB4q+uEcX/iIbjY+Ve5kjd8TMSEopjthxufu2ZRiSLb3nairn3mlxhwF
	gq+MaEQ10ssap4MYNeKbzigSApiOyK9TCUqjTMj+lOi/1T25L/3cfykbjgi1v4FzsDQnT31kGIu
	SlFkRxgtiTGlBrPTj4vXsca25P9V9G0MIpRfbtGtqeY7crz3emiVvSSmQ2HA=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6809:91:20b0:58d:829:c232 with SMTP id
 5614622812f47-58d0829c807mr14727583b6e.7.1798874204945; Fri, 01 Jan 2027
 23:16:44 -0800 (PST)
Date: Fri, 01 Jan 2027 23:16:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b38a45c.2d87765f.1a89df.002d.GAE@google.com>
Subject: [syzbot] [kasan?] [mm?] KMSAN: uninit-value in gsmld_receive_buf (3)
From: syzbot <syzbot+8f0eb7aef2f8c7fbd983@syzkaller.appspotmail.com>
To: andriy.shevchenko@linux.intel.com, gregkh@linuxfoundation.org, 
	hugo@hugovil.com, ilpo.jarvinen@linux.intel.com, jirislaby@kernel.org, 
	john.ogness@linutronix.de, kasan-dev@googlegroups.com, kees@kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-serial@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: f5dg6mwk654phitk5tshmxnnjwm6qfqe
X-Rspam-User:
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C7E4E140010
X-Rspamd-Server: rspam01
X-HE-Tag: 1798874205-627943
X-HE-Meta: U2FsdGVkX18h1bVvx2JtPLclyAccjbpkqvXOe/9YBl3M84Fbmbao3W0UPQvzVrtDwSMY93XQPptvXc392Y2ZNJ9UxYjsNzkWgQa/MuqJ6QLjQKLqfx3bw5o5vexiuwdhVmfJ9gmWRHSaqhqfzaOGhOxl0UiGT1csgAcfHfwBOg+Kb0mmSIz0RPyRNbqAiahrYde0NKd1nFRH2+1LwmzWvnxyNAr8XzsyOc1qbLyciHo85O84uJykb2ICJ0nlXWOrueWImC0XvUiIq2Sdj1A76I+euTsjTNjxTAPIhl784jiY0kTlQgJTnMHhoYqnIVziURxu9IaKJ3MnMlHyrsd8upIB62i5wxY8VbLKkgJqkkE5h6Hm0bWYqfRaSujyz/RnQ0smXlNwRGXeyYXA3Fjnzoj1RVMbSYrOZXyKNGGuOKMEkIM8btn5GXmNbBqqRm+HZDRprvbhbVYSRIIVERUNXEY9wTxSr5vpHWoZXQrYLeiDzzNU7OOEUFT1A7F8xqZ2ZYA3FdXTnIkVAn6BXf7x4c3RGiU9ic10A49dzh+B7fwI+ty+gi+zV7Q4WC6K5NnCvUrF6EnprGfCwPGDSG1nA55x5vjj8CBfIIa/SVgHq2V6Plj0CQ41+lQqUyH9KQbbGGINJ/pfAKPk9nlKC5moBsNSqQ8sPH2Gdo/BtC80OsdhfSr1mtDttLSb8EsnsT2cAnBahj7ge58tOWZ29zkwVujjT+6+E8IP9X2oG6kITv71G0zsEwGUQlCKM2/IQyBkIwSkBOppH2gXn3xyYWFluoUQqEQLPzFf4yHQEfocQeO9saZE6yg67jdkIfDF947fdu0EdDDM+cUbRXkQ64ZhUSpWu4FMwI/FnP7teNN6yPHBCiaA3k0W7Lh8dvgi/kZummRok5KVP1Gnbs4YIPzCNWkKpMJyFSComqbzvUmGsM8HtsRillMRdE2PFiou8LtVT7ubhxZvwNt3msypQZ6
 Slh1dWw5
 a9B3qEFn2s/W7Iv6Zq+A7DkYmZ4DI67koKYM6ynjc7d6m1CufhdvHRIfDwCml/hCq/ABtFuVLCt3hYrgh2QiftSvcc2XaW2rwG26WR8nIGLrOdTiKHE1cZIl1YuZxE9Xaf1fIbyIZE+N1w+3mdg38XzZEI0zoPzNV5A63/Hpb0SSQkACxpwetsmrIHwttgWZo/1cv3J0XtoudTg6Qb3r34FxQP+9Gxs7c7R4rPBr2/4xwu38ivmUS9VvaUngjCmcJ79eci/TM7metBQAsgNBP/bKp1mr6/QestxFwXG0x9gzvBgBJcOAFitkZ5X9RMQCTFX20UBt3GKCK1E75IMiuFvIyUuUeb/vgY7Fw1O1Og+VdP354JA2FMKYx/g17g56QI2Bgm6qTxHHcFxsRIRWrpAKCDXfGkj93MqaJecuVPbyCPuQlYQCjx1c8wGRBh6Xd4farJrTaJ/0l6LS++icM0EpBfe6ALmxrPTUSXk+pWq1YBRjVq99zoNX/JCE3JcvVdAcMuIgXXAcT7Iw2YGkVrB+SHPswAv1D12waO+fi6fbAfXJZ4kxgI7e/Qw1aMt1NxJU3Zh2SYc3R7haKbjk+OxBdN2UI8Ufv4ZbS9bhfS+3h6PvUIYWTOtPtPDnV5CGGUAG0bMwB0+xLmBBxqaMVORrupzARzGmFceCrwRzpDbu9XFg3oqHZ6JaxjBVGxrtb9humHX5q6u+sJgOAxKzpYZ6xaZTftWYV7D104Pb3/MMDio5EkL00qnxX/qFR6oYBAPHnOn5iPBDerPnnUZaaxMDNnuVx4U7X3SZoqvgNOCtD4tEf7JlDPrEXXMvLgstt3FdRnRTxgMfASvMOjpeTwEwY5NxJAb8QqTMfmsZNaqvBBjCkOvoAICOxOsWbC/roqcCQ8zxs4KiUH46fciCRfFXUBVKyNH12shZ3BqGn1g/el9CyiYIPC2Sb0t5wk+5C/snGph9yivz0Ffd+e6tWrP9qUCwo
 GFS5vkI2
 nqk2acpihgLaMhed2UHBKD1jeg+oLCusrgJJlEkf1o7KQXNakrxAeUeT4SueFAiFw1in4Hd/i3+W9EcXDcyaSit3LUNJYmbrjO3ia4a1QjJy0o1y5WZzgOu5YtB2jO4G8ccGLpVO9MuQ3feTdwVa4F6mZhPFCxmcn1mKoQy6SDUmYJyYlWWCde3eUk3Zpia8Qr1EVoxbaqkm3xZQkbfTJb1g02hg0t97DFLvL0QmsChVDldURBWRHnumROD4fV1zBSQL+1gYXmxH2w1gz9rmGv0ale9j0f1jjvAq0s+ngzYPfiLJbJlmnYCmWjHbnxP2qCHbciOswLJYVEMlTKmA3MwjJYkTRKB8UHE0VsQuk+ulw6LWLjeQB/xWEdl2OHp6oieDACbarQpZnBDe7kFZikx7UxfRUky+uuUEapC6JnmZyW8CaW5QJrXJrDa6CYp1bMFzayf9gqbSGas8jYa/JaWCdh8viAQNI7Wc0Vb1lvhR7/iJeAF4WU5CwklOhEPM0f+y0Sxc3EyQZOOKc+ydDnOTsqaPDnkYHRwB4gHL8qc30bhizPtetgLOBwmoUOx3ubJcMEKQBd1SbQRKGM/da7/okFYVgF8AGNlFgETZCiBrc7fdPm/Pz5U4b3zqqTHGJEGEcqeKE1QE7vpK6HOjI5BIvAfeEVOOZe23dnLuCVs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    f69035c81d74 Merge tag 'kgdb-7.5-rc1' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=178f585b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=c06bae6d9b981ade
dashboard link: https://syzkaller.appspot.com/bug?extid=8f0eb7aef2f8c7fbd983
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/50891d3d7887/disk-f69035c8.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/e2500f6fc826/vmlinux-f69035c8.xz
kernel image: https://storage.googleapis.com/syzbot-assets/0233757a9096/bzImage-f69035c8.xz

AI-generated root cause summary:
KMSAN reports an uninitialized byte read for `*cp` in `gsmld_receive_buf()`
(`drivers/tty/n_gsm.c:3615`) whose origin still points to the slab allocation in
`tty_buffer_alloc()` (`drivers/tty/tty_buffer.c:187`), with no intervening store
origin chain. The underlying defect is in KMSAN's context tracking:
`kmsan_get_context()` (`mm/kmsan/kmsan.h:81-84`) shares a single per-CPU
`kmsan_percpu_ctx` between softirq and hardirq contexts (both have `in_task() ==
false`), while `kmsan_enter_runtime()` does not disable hardirqs and
`kmsan_in_runtime()` (`mm/kmsan/kmsan.h:100-107`) only special-cases nested
hardirqs (`> 1`) and NMIs. When `serial8250_interrupt()` preempts a softirq
currently inside `kmsan_enter_runtime()..kmsan_leave_runtime()`,
`__tty_insert_flip_string_flags()` (`drivers/tty/tty_buffer.c:321`) calls
`__msan_memcpy()` (`mm/kmsan/instrumentation.c:183-205`), which performs the
real `__memcpy()` but returns early at line 195 without calling
`kmsan_internal_memmove_metadata()`, leaving `tb->data[idx]`'s shadow poisoned.
Later, `flush_to_ldisc()` reads that byte in task context and triggers a KMSAN
false positive. (No producer mutual-exclusion bug or `port->lock`
reinitialization was found in the inspected `serial_core.c`/`8250` paths, though
without a reproducer trace the exact preemption timing cannot be definitively
proven.)

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=8f0eb7aef2f8c7fbd983

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+8f0eb7aef2f8c7fbd983@syzkaller.appspotmail.com

=====================================================
BUG: KMSAN: uninit-value in gsmld_receive_buf+0x56a/0x5f0 drivers/tty/n_gsm.c:3615
 gsmld_receive_buf+0x56a/0x5f0 drivers/tty/n_gsm.c:3615
 tty_ldisc_receive_buf+0x1f7/0x2c0 drivers/tty/tty_buffer.c:397
 tty_port_default_receive_buf+0xd7/0x1a0 drivers/tty/tty_port.c:37
 receive_buf drivers/tty/tty_buffer.c:451 [inline]
 flush_to_ldisc+0x499/0xec0 drivers/tty/tty_buffer.c:501
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was created at:
 slab_post_alloc_hook mm/slub.c:4785 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 __do_kmalloc_node mm/slub.c:5600 [inline]
 __kmalloc_noprof+0x71f/0x1510 mm/slub.c:5626
 _kmalloc_noprof include/linux/slab.h:988 [inline]
 tty_buffer_alloc drivers/tty/tty_buffer.c:187 [inline]
 __tty_buffer_request_room+0x3d7/0x7a0 drivers/tty/tty_buffer.c:279
 __tty_insert_flip_string_flags+0x14d/0x7a0 drivers/tty/tty_buffer.c:315
 tty_insert_flip_char include/linux/tty_flip.h:77 [inline]
 uart_insert_char+0x2fe/0x920 drivers/tty/serial/serial_core.c:3612
 serial8250_read_char+0x1af/0x670 drivers/tty/serial/8250/8250_port.c:1657
 serial8250_rx_chars drivers/tty/serial/8250/8250_port.c:1674 [inline]
 serial8250_handle_irq_locked+0x8d0/0xc30 drivers/tty/serial/8250/8250_port.c:1851
 serial8250_handle_irq+0x409/0x730 drivers/tty/serial/8250/8250_port.c:1872
 serial8250_default_handle_irq+0xfe/0x2a0 drivers/tty/serial/8250/8250_port.c:1890
 serial8250_interrupt+0xcb/0x3e0 drivers/tty/serial/8250/8250_core.c:88
 __handle_irq_event_percpu+0x11e/0xf10 kernel/irq/handle.c:209
 handle_irq_event_percpu kernel/irq/handle.c:246 [inline]
 handle_irq_event+0xe0/0x2a0 kernel/irq/handle.c:263
 handle_edge_irq+0x2aa/0xaf0 kernel/irq/chip.c:892
 generic_handle_irq_desc include/linux/irqdesc.h:188 [inline]
 handle_irq arch/x86/kernel/irq.c:209 [inline]
 call_irq_handler arch/x86/kernel/irq.c:-1 [inline]
 __common_interrupt+0x9d/0x180 arch/x86/kernel/irq.c:280
 common_interrupt+0x94/0xb0 arch/x86/kernel/irq.c:273
 asm_common_interrupt+0x2b/0x40 arch/x86/include/asm/idtentry.h:665

CPU: 0 UID: 0 PID: 48 Comm: kworker/u8:2 Tainted: G             L       syzkaller #0 PREEMPT(lazy) 
Tainted: [L]=SOFTLOCKUP
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Workqueue: ttyS-serial_8250 flush_to_ldisc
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

