Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2343606EB0A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:18:54 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 3F7216B05B0; Mon, 21 Dec 2026 13:18:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 380646B05B1; Mon, 21 Dec 2026 13:18:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24E3A6B05B2; Mon, 21 Dec 2026 13:18:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E625E6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:18:52 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 556C940ACF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:18:52 +0000 (UTC)
X-FDA: 85568801304.03.01FD538
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by imf29.hostedemail.com (Postfix) with ESMTP id 9AB66120005
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:18:50 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none);
	spf=pass (imf29.hostedemail.com: domain of 3dW0pawkbAFYGMN8y992FyDD61.4CC492IG2F0CBH2BH.0CA@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3dW0pawkbAFYGMN8y992FyDD61.4CC492IG2F0CBH2BH.0CA@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797877130;
	b=hLuXeP6l/N6P+3/01DO1Afezy5WTQHiE+Gmo4nXjrcGe5WKjeJSGsWAx1KOA8gLrMUpXna
	sH7DDfvp0JFdRbw41eLxB0oi3e9x3yXj22loBhUZOL1skePmtUsRAVBPp+LIipo+q6dG1j
	19IZ7+if2Xeh2/8skFrrMyPdlI8BCB0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797877130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references; bh=hEjXbpKdiTGubuF4KladKZ+iKFwaYJgrurVNbW5RjcI=;
	b=dx/qZckhv5AqFYa8KjZa+0kLcODNtB0jZSY14XKKIb6TpFz0FKAZ0JfBguJUhBz9dZttTe
	u5JZ57tC5jBIe0Obuzfyrub3IqbhhsIbJPXpUnuuMVYeGFGzUreGZnKa8NMMVFZqzYh0oI
	hOZSRF96RaBuXHQvwXnNVvCfFVDl2D0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none);
	spf=pass (imf29.hostedemail.com: domain of 3dW0pawkbAFYGMN8y992FyDD61.4CC492IG2F0CBH2BH.0CA@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.167.197 as permitted sender) smtp.mailfrom=3dW0pawkbAFYGMN8y992FyDD61.4CC492IG2F0CBH2BH.0CA@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4c7f887ac6bso6135707b6e.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:18:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877110; x=1798481910;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hEjXbpKdiTGubuF4KladKZ+iKFwaYJgrurVNbW5RjcI=;
        b=IK3qeN2Jw4TY8OZbOJtayOVfF6CVbPnVbJq7s6kg+4sxBoQWU7JaDQR7Y5L2WKBTXS
         ZHBO3v68E+BvD2ETpnomFnVoVrrPoay1xX94SnVRyOhdTJ5WkvpASKFpis+LqG8wLqri
         Rogealo+1fOjdIU8vMwcnld1vMsvHaK7oCH0/2Xja58M9cmvyrUHimVE8fbyyK79FRAg
         ap3ALL9gZB6awLiQbNgH7t4cE9dLacZSA570cbO5P7xwR3zAzTdT6jAFjAe9lUPc78lg
         W3cd1e2sm2QlidqEhO7M9K2QhFT4mnbi1MfYplew93heE/FTJzLGbj0aiCmhNlE+6Q3P
         x/mQ==
X-Forwarded-Encrypted: i=1; AL+hErGMChfFVEFM2Sr2kywgTTV25yQ3vahlSdXNlbvCu7aR78j6qKhUbpVTk9PbEhoLPc0fuhPPAtXMhg==@kvack.org
X-Gm-Message-State: AB4q+uHurrPwMzgiV7HworC/RJC8GbYdsMkV/ZmUGspLRy4yOffFlHbZ
	ZxxP0vXh3zeuxXLrl9MAr1QTHQ010vWSnBGLDQcY2drJamXnmfgPe03mQ2/F9g04flDT+a4YTFN
	sUcC7jAuPZhuobK6rM3p8GX6pNbpN6VYufIR+qWp3Egb7ddvWQIN03JFCxUg=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6809:8:10b0:586:85aa:f252 with SMTP id
 5614622812f47-58685aafa62mr3150035b6e.27.1797877109687; Mon, 21 Dec 2026
 10:18:29 -0800 (PST)
Date: Mon, 21 Dec 2026 10:18:29 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b296d75.730ae3bf.1c51ce.001e.GAE@google.com>
Subject: [syzbot] [mm?] [kasan?] BUG: workqueue lockup in vhci_open_timeout
From: syzbot <syzbot+85c88e0fc446e93ef45a@syzkaller.appspotmail.com>
To: kasan-dev@googlegroups.com, kees@kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, luto@kernel.org, peterz@infradead.org, 
	syzkaller-bugs@googlegroups.com, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: bii6rz79yxwbofo37gce9sbkqai81fdo
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9AB66120005
X-HE-Tag: 1797877130-252918
X-HE-Meta: U2FsdGVkX18MzY1qfsn4483lpIjLsjKudhN1/SIttrD1bp24fha/1ZSMs8mljjvj3dk4dQEwscHeh5LjH62J9hFI2MHieb1BRZ04Bs+Y82evomw7fCTIPnZjPb2CHdGtiRHjNit4OqVIHMqCSjnHpnTqehbj/2Ch3M/3A3plkdvBpNZmhK0YwXFdkwCPPhTkZ/UoZH0UFaugIXtMTUamPjA825CQqYCbsa/azwfGHCT3OdHKtXdg78iHOhQr9sBBUJ86D40fGEEkwGsCufMfTJ8lWZNV94mq9gLt5rw5qQGtlKO4mmVHdOlJCSSNfy03BN7IOzB+altr5oV7Jl+ddPn3xw1xA9srkoWjlT4M6qv7/6ew9itA6ApuAB8pw6X3dtLgQbi8sDbD4gFwCfOcDz0nH3wk1zZt52I8oH8D60/Q6QSc6DQB+bCTs387+6AARqNjM+gqN6VAAmBlYiCjqB4eEv2MusNBGZB9aLZ1LklYu+13g+0X6klDNk6V98nQS4z3Tx7eVQ8RQ0DTOa3TXQzmOmp30ghhff0EErdqYgjeUBAsRKUO0X0DEAGuVjduOnQ8Bbr+dxPnJHPFqAC+i6uQA1YC/tWRLg/fq/lyVB3+Fq99YuSflObazzGUydu7kr257gxVBQ2Ov76g/H54yfopZgMYHU6DcEA9z/FZ9IVs6mYFerQ9qpslmPH1hXVk0kP7vfN4Ew+n0UEm7m1lajGYSBfr9xTWRYwCtDB1n179IGTdOXp6JbpPYNYx63OfeU7RwHZNcp0m75C0eGV+aKykITUYhrnL8X/Ka55Gk4g66KNUBkXQ0S4Z6+uEOyLFEO3EX9DXvFmM2qLoXPV1FYVdW+y6dP8Zsj4Noj8htZx3iZrHQ219Eumyivk0TtOmXEH5jloEAnn2Ix+YSAFtIGvtsRs8slyW3RSo9bsBhn1x05/qwyGdHxOrax9Dw841wViZZ+rNwuIVJuQJSkZ
 YK8f8Lhq
 zbLqZt2vw7+SD5IdHN/ZHme1s5b8qd4gRa28eiwmnA6nWOfVtHoFxnW29Ec3vCS44rpaSG6pbCSnVa+7S5pmPrEbxGFbTkZFsjqtgi/bA+oBUZwLz6Bi/Ag3SINuY9cunUerRB9rucc4hXDhSAW6RH3xJi2XAnQPshUY6Khu3F8UsRUwnPRPLuGNnjT4ZXrQBh6vdaiR1i271sgpOz1gpLYJqPvfdlSBDXEaAB+KdUkHqy+ZlmzLiKpwQwoqNajlBa9nl5hBOCvjIckBNGp7iNOLnQt9VZNkYN+JEVpYv01B1JvslrUfySbfi/MgL8g0CV6czGjnOHnPEtRUDH/XjpayTHFjafp9RxHLmuj6i9F9a5KYQYcDkkeNM4IAdcNJDvs2h1qyQga9a7mV7YO4/DNHf0aEdommwj81aOm8MOn1bJ1EAqAUVRhOJ1CgQnJLBcZu+5Vk8LC9G2N5CTWK5fu8FvCdPFkKwnqjXnqHQm/YeDTDw8EVsBcJyuBsXR8jClAPPejQDe2G5r6jjPhTZ9UkTWfzU8DSdKcsD7/qqIX02FCEiQ4pz4dmCyUmfpCdzZ+Hs25yW/wxEgacurm9oazG9TNb8CKwzG2povmSzcV+821Ov0yQAtgyu9kuf+BBIHtF0oGrPFlcpr1TOepfI+5XizVRvo8VPV8h7988nqy9Ngtxbft/AWddKhW+EljoorOy3maO1rLQFbHMEoRJhdU5sZotgeL9ZQ9pgWu7Nw11ZM7d0bSIQbmNz7WFDjXwZOIdMIEMrklK1WIbeZEWk3YSbtBTaCG7DplxxZ2Erg69Gn/aPn4Io3xpkxVFuRwpmNdj8jhggYmr7xyFUns4KTWQVUmxB0ak6NCneiTzPy8v9zJZTGF2f/hBzvHoXSLCTw80J4bdM0OLP9d2nNnhd/dOuq3Ewgxq9VPl/lsr0UHqKxJGRa3dKqNhXU6x68dhcF81RXbOLaafaFGXbG0sNab4N8m7U
 TC/61gD+
 frtfPsG2w//2GJ0QAZzSyU8t/60b8kl30TeElCD7A7Dc57UUXowHT9QG4iVW9jAnm67WISLlALzF0ozdMN8Wc24r8R5BgJt4ZxHqdSBGzJsjlzGfobSwyVkK20vNd3J8/8dgIRK2tFiE5qf1/BmZLksEdCrZJ5K6OputOw5qhHLjEgegScm977calAPXUGmZszZEUPagUXviZags9IfU7Zz06bMIJQBko6c/GC/kd9buJYW7di5RBIK/0yqMKVDYBg1lzFoUqcBRuVeadXThCkZPewE/DVgzegbnQCXX2mOUE8Wq5PciUSNQL03WIJbifUVsEWKh4fnzgXI8HBc1EXeLcDFcr6pmC0D+HTKq0Hul2wc2aiDAme/O9fN3nyfCT5pyhj+2NkR+/Gp1x4iJeA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux=
.git
console output: https://syzkaller.appspot.com/x/log.txt?x=3D10d1c14b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D17a56a55036ef4a=
c
dashboard link: https://syzkaller.appspot.com/bug?extid=3D85c88e0fc446e93ef=
45a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=3D13509687580000

AI-generated root cause summary:
wq_watchdog_timer_fn() reported a 37-second workqueue lockup on CPU 0's per=
-CPU
pool (pool 2) while kworker/0:7 (pid 5509) was in-flight in vhci_open_timeo=
ut()
in TASK_RUNNING state without updating pool->last_progress_ts. The worker's
stack shows it was preempted at preempt_schedule() upon pcp_spin_unlock() i=
n
free_frozen_page_commit() while freeing quarantined slab objects inside
kasan_quarantine_reduce(), rather than being deadlocked in vhci/Bluetooth c=
ode.
Because the worker remained TASK_RUNNING, wq_worker_sleeping() was not call=
ed to
decrement pool->nr_running, and other pools across both CPUs simultaneously
showed 20-42s in-flight delays across 26+ unrelated workers. The exact caus=
e of
the CPU starvation/stall (whether extreme CPU contention with KASAN/page_ow=
ner
overhead or a host/VM pause on arm64 where kvm_check_and_clear_guest_paused=
() is
a stub) is inconclusive from the report because show_cpu_pool_busy_workers(=
)
skips trigger_single_cpu_backtrace() when a busy worker is TASK_RUNNING.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D85c88e0fc=
446e93ef45a

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+85c88e0fc446e93ef45a@syzkaller.appspotmail.com

BUG: workqueue lockup - pool cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 stuck f=
or 50s!
BUG: workqueue lockup - pool cpus=3D0 node=3D0 flags=3D0x0 nice=3D-20 stuck=
 for 48s!
Showing busy workqueues and worker pools:
workqueue events: flags=3D0x100
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D409 refcnt=3D410
    in-flight: 4863:vhci_open_timeout for 50s ,10:request_firmware_work_fun=
c for 87s
    pending: 14*vhci_open_timeout, rfkill_sync_work, rfkill_global_led_trig=
ger_worker, rht_deferred_worker, 8*rfkill_sync_work, drm_fb_helper_damage_w=
ork, 36*rfkill_sync_work, 340*vhci_open_timeout, 2*nsim_dev_hwstats_traffic=
_work, vmstat_shepherd, free_obj_work, psi_avgs_work
workqueue mm_percpu_wq: flags=3D0x108
  pwq 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 active=3D1 refcnt=3D2
    pending: vmstat_update
workqueue kblockd: flags=3D0x118
  pwq 3: cpus=3D0 node=3D0 flags=3D0x0 nice=3D-20 active=3D1 refcnt=3D2
    pending: blk_mq_timeout_work
pool 2: cpus=3D0 node=3D0 flags=3D0x0 nice=3D0 hung=3D50s workers=3D7 idle:=
 880 4901 11 5118 4327
Showing backtraces of busy workers in stalled worker pools:
pool 2:
task:kworker/0:4     state:R  running task     stack:0     pid:4863  tgid:4=
863  ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: events vhci_open_timeout
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 preempt_schedule_irq+0x74/0x174 kernel/sched/core.c:7717
 irqentry_exit_cond_resched+0x30/0x40 kernel/entry/common.c:145
 irqentry_exit_to_kernel_mode_preempt+0x44/0x54 include/linux/irq-entry-com=
mon.h:453
 arm64_exit_to_kernel_mode_preempt+0x1c/0x38 arch/arm64/kernel/entry-common=
.c:108
 __el1_irq arch/arm64/kernel/entry-common.c:572 [inline]
 el1_interrupt+0x4c/0x60 arch/arm64/kernel/entry-common.c:582
 el1h_64_irq_handler+0x18/0x24 arch/arm64/kernel/entry-common.c:587
 el1h_64_irq+0x78/0x7c arch/arm64/kernel/entry.S:602
 __daif_local_irq_restore arch/arm64/include/asm/irqflags.h:175 [inline] (P=
)
 arch_local_irq_restore arch/arm64/include/asm/irqflags.h:195 [inline] (P)
 kasan_quarantine_put+0xc0/0x1c4 mm/kasan/quarantine.c:234 (P)
 __kasan_slab_free+0xa8/0xc0 mm/kasan/common.c:309
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2780 [inline]
 slab_free mm/slub.c:6637 [inline]
 kfree+0x18c/0x65c mm/slub.c:6930
 free_cpumask_var+0x20/0x30 lib/cpumask.c:65
 free_workqueue_attrs+0x48/0x88 kernel/workqueue.c:5010
 alloc_and_link_pwqs kernel/workqueue.c:5985 [inline]
 __alloc_workqueue+0xbc8/0x121c kernel/workqueue.c:6232
 alloc_workqueue_va+0x5c/0x138 kernel/workqueue.c:6282
 alloc_workqueue_noprof+0xe0/0x130 kernel/workqueue.c:6298
 hci_register_dev+0x20c/0x8ac net/bluetooth/hci_core.c:2662
 __vhci_create_device drivers/bluetooth/hci_vhci.c:465 [inline]
 vhci_create_device+0x328/0x624 drivers/bluetooth/hci_vhci.c:493
 vhci_open_timeout+0x24/0x34 drivers/bluetooth/hci_vhci.c:653
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 2:
task:kworker/0:0     state:R  running task     stack:0     pid:10    tgid:1=
0    ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue: events request_firmware_work_func
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x13c/0x20c kernel/sched/core.c:7529
 schedule_timeout+0x13c/0x28c kernel/time/sleep_timeout.c:99
 do_wait_for_common kernel/sched/completion.c:100 [inline]
 __wait_for_common kernel/sched/completion.c:121 [inline]
 wait_for_common kernel/sched/completion.c:132 [inline]
 wait_for_completion_killable_timeout+0x1f8/0x398 kernel/sched/completion.c=
:293
 __fw_state_wait_common drivers/base/firmware_loader/firmware.h:104 [inline=
]
 fw_sysfs_wait_timeout drivers/base/firmware_loader/fallback.c:44 [inline]
 fw_load_sysfs_fallback drivers/base/firmware_loader/fallback.c:120 [inline=
]
 fw_load_from_user_helper drivers/base/firmware_loader/fallback.c:172 [inli=
ne]
 firmware_fallback_sysfs+0x4ec/0x930 drivers/base/firmware_loader/fallback.=
c:248
 _request_firmware+0xb30/0xf58 drivers/base/firmware_loader/main.c:898
 request_firmware_work_func+0xa4/0x24c drivers/base/firmware_loader/main.c:=
1162
 process_one_work kernel/workqueue.c:3497 [inline]
 process_scheduled_works+0x928/0x125c kernel/workqueue.c:3580
 worker_thread+0x798/0xbd0 kernel/workqueue.c:3661
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
pool 3: no worker in running state, cpu=3D0 is busy (nr_workers=3D2 nr_idle=
=3D2)
The pool might have trouble waking an idle worker.
Backtrace of last woken worker:
task:kworker/0:1H    state:R  running task     stack:0     pid:4389  tgid:4=
389  ppid:2      task_flags:0x4208060 flags:0x00000010
Workqueue:  0x0 (kblockd)
Call trace:
 __switch_to+0x2b4/0x6e4 arch/arm64/kernel/process.c:792 (T)
 context_switch kernel/sched/core.c:5615 [inline]
 __schedule+0x13a0/0x2bd4 kernel/sched/core.c:7437
 __schedule_loop kernel/sched/core.c:7514 [inline]
 schedule+0x13c/0x20c kernel/sched/core.c:7529
 worker_thread+0x924/0xbd0 kernel/workqueue.c:3676
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
NMI backtrace for cpu 0
CPU: 0 UID: 0 PID: 5082 Comm: syz-executor249 Not tainted syzkaller #0 PREE=
MPT=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
Call trace:
 show_stack+0x2c/0x3c arch/arm64/kernel/stacktrace.c:499 (C)
 __dump_stack+0x30/0x40 lib/dump_stack.c:94
 dump_stack_lvl+0xd8/0x12c lib/dump_stack.c:120
 dump_stack+0x1c/0x28 lib/dump_stack.c:129
 nmi_cpu_backtrace+0x270/0x2b8 lib/nmi_backtrace.c:123
 nmi_trigger_cpumask_backtrace+0x1c0/0x430 lib/nmi_backtrace.c:66
 arch_trigger_cpumask_backtrace+0x30/0x40 arch/arm64/kernel/smp.c:972
 cpumask_backtrace+0x28/0x38 lib/nmi_backtrace.c:136
 trigger_single_cpu_backtrace include/linux/nmi.h:182 [inline]
 show_cpu_pool_busy_workers kernel/workqueue.c:8140 [inline]
 show_cpu_pools_busy_workers+0x640/0x830 kernel/workqueue.c:8154
 wq_watchdog_timer_fn+0x648/0x7e0 kernel/workqueue.c:8270
 call_timer_fn+0x198/0x7f4 kernel/time/timer.c:1749
 expire_timers kernel/time/timer.c:1800 [inline]
 __run_timers kernel/time/timer.c:2375 [inline]
 __run_timer_base+0x530/0x744 kernel/time/timer.c:2387
 run_timer_base+0x84/0x1b8 kernel/time/timer.c:2396
 run_timer_softirq+0x28/0x48 kernel/time/timer.c:2407
 handle_softirqs+0x36c/0xce0 kernel/softirq.c:669
 __do_softirq+0x14/0x20 kernel/softirq.c:703
 ____do_softirq+0x10/0x1c arch/arm64/kernel/irq.c:78
 call_on_irq_stack+0x30/0x48 arch/arm64/kernel/entry.S:901
 do_softirq_own_stack+0x1c/0x28 arch/arm64/kernel/irq.c:83
 invoke_softirq kernel/softirq.c:549 [inline]
 __irq_exit_rcu+0x10c/0x324 kernel/softirq.c:786
 irq_exit_rcu+0x14/0x84 kernel/softirq.c:809
 el0_interrupt+0x80/0x240 arch/arm64/kernel/entry-common.c:890
 __el0_irq_handler_common+0x18/0x24 arch/arm64/kernel/entry-common.c:897
 el0t_64_irq_handler+0x10/0x1c arch/arm64/kernel/entry-common.c:902
 el0t_64_irq+0x198/0x19c arch/arm64/kernel/entry.S:607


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

