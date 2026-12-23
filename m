Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D074606A689
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 00:55:59 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id B6AD06B05B2; Tue, 22 Dec 2026 19:55:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1B8C6B05B3; Tue, 22 Dec 2026 19:55:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A31FA6B05B4; Tue, 22 Dec 2026 19:55:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3DF256B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:55:57 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 98BC7A9893
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:55:56 +0000 (UTC)
X-FDA: 85573430712.09.F148404
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf25.hostedemail.com (Postfix) with ESMTP id 38F10A0005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:55:54 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=none;
	spf=pass (imf25.hostedemail.com: domain of 3GRwrawkbAF4OUVG6HHAN6LLE9.CKKCHAQOAN8KJPAJP.8KI@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3GRwrawkbAF4OUVG6HHAN6LLE9.CKKCHAQOAN8KJPAJP.8KI@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797987354;
	b=W0D4m7bEY1wVGgBkcTC29uphPUrUB105p8GInfJCTETmm76ZS4myqF8Fwa43PhMW2pz9Dj
	m+jX0fmSxRuu9DKHnoXE/fFL2LHmP4LJoWUMLaAZIoVbChACyJZKGgxkkg53RYLm1GiISw
	c8vbec2qQXGn8RGKuAZe2GOOZ1GLVB0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797987354;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references;
	bh=e5fOfD3fouXvm+xH4WXi/I4YMseCskvv0/2D57paMWE=;
	b=8jdrq3MeMuXTYhGFBoSjVNXW25+mQEAncEyqgbyPwoZ/h6YUNCRu9nZnbCDHFZKEghPvGo
	lWGYkFEzDzA+quKqpm2XVQ16a/1c+yPi2/varQRHL5nbfmh9Y97e7SJHdzm4SvUPccDd34
	73v9EECbqXOE0UbjP+mH9WxmJ6bbe+E=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=none;
	spf=pass (imf25.hostedemail.com: domain of 3GRwrawkbAF4OUVG6HHAN6LLE9.CKKCHAQOAN8KJPAJP.8KI@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3GRwrawkbAF4OUVG6HHAN6LLE9.CKKCHAQOAN8KJPAJP.8KI@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5804343488cso1946327b6e.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:55:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987353; x=1798592153;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e5fOfD3fouXvm+xH4WXi/I4YMseCskvv0/2D57paMWE=;
        b=ukgROCL6vgBrngMMl4PKlp/a7wfTOAJ/kunbopIzDznAn8/iL88UjQYmQOjuTjQkBy
         PYUqiTjmYx6tVIZXGqujTmR8V6xCeJPx8bQGAILDguIYOrGSiKWejaj7T2Tfs/5N3Dl+
         eB74+dAg2OWl7C5O7r/95/QAYR522DS0Ws41QMDnNVtCRygXSwN5HafO/ESIWTxtrxPd
         pr4vrXQTOFn56w7IsphvjTppQS8DTvbVY7tH5UyG0cm1QN8RSFAUroPJeJXw6LJdtb2I
         2lHkfMTyG3/+naSp/V32EbXLkvxyKoMlEn+hAus+uyFMV8gFxLEAYFaUYfMPBj/Dee/R
         gFtQ==
X-Forwarded-Encrypted: i=1; AL+hErGGM4SAE1RpxqQtoIt/XWilCJoSGzClnxCQC4N1qz7nvGPLi42IxWcaWiptKuwC2hn2UqIPyx1F3Q==@kvack.org
X-Gm-Message-State: AB4q+uFcun4OiUVcpoSfYB+hXH6h18sj0LPp9j0FlFbi5HFSZc/QStNE
	NgbwLjwvTcOzU5EfjH3n4nAEsX8C2Z5UA9uFab1QZur0Ym75/o42mmYkZyiWgIyS8Di9QTswzYe
	ox95thYGdWjUvlow3cy5SJCpKFdHgNxTJfUAk6tXjQ8TUprQVILe/ojq7dEY=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b0d:b0:4af:aaca:7be3 with SMTP id
 5614622812f47-5892cb85d9fmr3449932b6e.12.1797987353373; Tue, 22 Dec 2026
 16:55:53 -0800 (PST)
Date: Tue, 22 Dec 2026 16:55:53 -0800
In-Reply-To: <20261215112109.2101048-1-bradley.morgan@linux.dev>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2b1c19.730ae3bf.1c51ce.002c.GAE@google.com>
Subject: [syzbot ci] Re: taskstats: complete TGID accounting and a lifetime
 task counter, v18
From: syzbot ci <syzbot+ciaaaf0b0df6df3cca@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, balbirs@nvidia.com, bradley.morgan@linux.dev, 
	bsingharora@gmail.com, cyyzero16@gmail.com, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, oleg@redhat.com, 
	shuah@kernel.org, thomas.orgis@uni-hamburg.de
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 38F10A0005
X-Rspam-User:
X-Stat-Signature: gcego7wq8f89rcdf8rfiwikj3pg6mzrn
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797987354-428745
X-HE-Meta: U2FsdGVkX1/xqQ7EawdCsuWfx0CRUrrlilkbQ5zJEfOmqxGkmW3fApuAznwKfAiROfU6VBOvk6AIOxrM4t7rJI+ppfv5LqS9qt5WzPwK18T1ydQwwKDerZYGiLxDQBowbMnK5K+OeqjKt53f6OsJwR0XZMK5bE+gsJ0us7sIIUOwZMmgMAL3e4JzR8LOh6YgTEASdhCxsrTaxPWRyXSrmlaRFjCClAR9UtkEeOlq/8INhmKRUvny1YpHbfdlysAVTnWSpC6gv7ggfBiiOSQYb0ziiqQtjDT43gcG0onCtG99sfAYXnp8M+SY0fo6UioxHiUoQlkhK35p4mHbtW6hZYlyaRphJEAGvpRgPaPIk3tUpkszc2R+2dW5hyAdTvzdCVhNGn54TM3n1vuhVJv4tx0l0aicJoEE+OIG6Sx/1plq98FK+9t/UNiRhhyAKUH4hFbNbb0pvTga3Pi9DfVEi9oIICJYq2nmZet1kDxicJ9/C3K7SS/J8jhkSHIwxApRfyWj3MTI4mFFh6JEXibq8vcHSWswu1vOXszsDLjFRRTV2yDd64OrkaNq4d3WJF4ML5DdI+h6vmhAUSDQp5YaKScJnUqlIl6dBmTN5bP2QZtVqtiLXdg7co5aqiWzgDJihsgQXy13yYzviGWVzQ4ZnjSgWWlP07Fc2VObsgMJabvp0vSqRnIxJ0McnU/WBYkankQPMqdvgSg1GzLHMBw6J2HSgMw4hHPtUvLZN06gPTufH4/6Yi6ZAE8y1j75vBfO+sa/CA2Eq25bCJZadpl4EFlylok2qWauDZ8zBqqOfhTRo4l/MGnpdI/1lEk/EgKzZgHh5TngvaqZKeh/KhvjJX7fMos33FF2IsLRTe3T4Fmb3wEiB0i3gUc5/XN+iLakDTDCBXK6BkX2rZ6FlB/SsSaZ9JsSkuwqDrd7aydzc2mzimRvo1f7wguRUWydX6G0C/rE5Q2vab+K90TtlZA
 6v5WlXsN
 LGVvKKR1ed+3cvihnvaCr3yN5ZZCni1t7KnWcRCLK6AbA9XM18OKF/QFG0FfcyPWnqb3NY9nPWzRXR1+U9UdO+50F3F7aewMgHgLQH4M8dZj6dBROZhYqDzoJ9gM3gyUW4FsxWt3e2SjzuLM7Mbz8VLjfn1YSRn168NJaU3OSCm6zlOwRs62eLAPCdiTDry5wQIRoK3aMOZMGzAKBi0bmpmKcfZYtOqh1PlTXP/FmAnL6O5q1Y+khRS/luWLy8Maqi4tZHYIHs9jXMTv+dY7d8PtTKq9MhDnFaMsSy6ZhrBFKjxM8m/fB5nvtpbHnHBrx9vY48pAOzQ2+D61Qz3x9qGSsN3kQt4PVKwY8omExg0F/t3eSW4q3lm4aew/7plftEvmzlgtFShxnY/prxyltVLlo7VpSL4nAhfuGnPcnZG+auUmCnLYcC03qxFXitfJ9ukwMvCZWk+q7BJxvSyv2iFcgNVEZqJCLfsrf597SCo48WWjtTixgYB3I/766288q1tCKTg5xvZ7I7IRziaJz2zMixpKRSa6J/S/NRy9MO5O9mO39q/h7VrdIvtJeQdmVilygxLdWSuihcwPsZEiyPBQvShlMa4I84ZpDPVU0j37H0356ZX03uK3ufuVTUORpz5wgXSULg84P78c2nsyrQ/4Vwc/8BVf7gMeot+TFSyoKZ41ciYZ/DFCmECjDaSyF/HE/kZ1Le36+fxsQ3c2uwbGWAR1hJcWZb0rEmQvpR6iDXPz+2vL+ij1dSeOUMs6aEycq71uC52PtkI5DVK7Ug+zpiPVs+TstO/uU0jpUTUdeWFKljwY2KsenKaklogv40PqBuEBGq41XMxun8FFGB2YWPocjR5v/8PG6mBQrSakMQ5ddLdPjULl5Ky8PwinAoy6enpsbmR5b/I2R7SHpEJpV4Khcx9cDyLFHM2XHKAGbOt2t7Vn5UM8maigDjeFNhuv0wXqBb29zxnZ9/l1tMrFgOoGv
 ryy3Ofz7
 bRnQKekjM+D9qG6x98har1Or4ziHoU1NBlDGmY+Q46wlfnm2r1hjP7RBwusmGCLIFO8UsbXbBHjHuEMKD8LbFoWm83Xham1zFgAoPDtx4KM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syzbot ci has tested the following series

[v2] taskstats: complete TGID accounting and a lifetime task counter, v18
https://lore.kernel.org/all/20261215112109.2101048-1-bradley.morgan@linux.dev
* [RFC PATCH v2 1/3] taskstats: add TGID lifetime task counter, version 18
* [RFC PATCH v2 2/3] taskstats: fill missing fields in TGID accounting
* [RFC PATCH v2 3/3] selftests/acct: cover TGID v18 fields in the retention test

and found the following issue:
BUG: sleeping function called from invalid context in mmput

Full report is available here:
https://ci.syzbot.org/series/243246ab-a2b7-463c-9e7c-bdaa8247f0f6

***

BUG: sleeping function called from invalid context in mmput

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm.git
base:      14b95caa99603d7d1c5554485075c7363a5d50f8
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/c2bdc63f-8ddc-41b7-a35e-6c9380488e37/config
syz repro: https://ci.syzbot.org/findings/f8bf14da-3f54-41d1-bee0-54d2e80cf803/syz_repro

netlink: 'syz.0.17': attribute type 2 has an invalid length.
netlink: 12 bytes leftover after parsing attributes in process `syz.0.17'.
BUG: sleeping function called from invalid context at kernel/fork.c:1196
in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 5882, name: syz.0.17
preempt_count: 0, expected: 0
RCU nest depth: 1, expected: 0
locks held by syz.0.17/5882: 3, on CPU#0:
 #0: ffffffff916fddc8 (cb_lock){++++}-{4:4}, at: genl_rcv+0x19/0x40 net/netlink/genetlink.c:1219
 #1: ffffffff916fdc00 (genl_mutex){+.+.}-{4:4}, at: genl_lock net/netlink/genetlink.c:35 [inline]
 #1: ffffffff916fdc00 (genl_mutex){+.+.}-{4:4}, at: genl_op_lock net/netlink/genetlink.c:60 [inline]
 #1: ffffffff916fdc00 (genl_mutex){+.+.}-{4:4}, at: genl_rcv_msg+0x10b/0x7a0 net/netlink/genetlink.c:1210
 #2: ffffffff9015a3a0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire include/linux/rcupdate.h:309 [inline]
 #2: ffffffff9015a3a0 (rcu_read_lock){....}-{1:3}, at: rcu_read_lock include/linux/rcupdate.h:849 [inline]
 #2: ffffffff9015a3a0 (rcu_read_lock){....}-{1:3}, at: fill_stats_for_tgid+0xab/0x810 kernel/taskstats.c:323
CPU: 0 UID: 0 PID: 5882 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 __might_resched+0x36a/0x4c0 kernel/sched/core.c:9241
 mmput+0x1f/0x70 kernel/fork.c:1196
 sample_tgid_mm+0x1d4/0x350 kernel/taskstats.c:283
 fill_stats_for_tgid+0x4af/0x810 kernel/taskstats.c:348
 cmd_attr_pid_tgid kernel/taskstats.c:587 [inline]
 taskstats_user_cmd+0x36b/0x5f0 kernel/taskstats.c:610
 genl_family_rcv_msg_doit+0x233/0x340 net/netlink/genetlink.c:1116
 genl_family_rcv_msg net/netlink/genetlink.c:1196 [inline]
 genl_rcv_msg+0x614/0x7a0 net/netlink/genetlink.c:1211
 netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
 genl_rcv+0x28/0x40 net/netlink/genetlink.c:1220
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:800
 __sock_sendmsg net/socket.c:818 [inline]
 ____sys_sendmsg+0x49f/0x790 net/socket.c:2713
 ___sys_sendmsg+0x2f8/0x3d0 net/socket.c:2770
 __sys_sendmsg net/socket.c:2802 [inline]
 __do_sys_sendmsg net/socket.c:2807 [inline]
 __se_sys_sendmsg net/socket.c:2805 [inline]
 __x64_sys_sendmsg+0x1b1/0x290 net/socket.c:2805
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fafe53a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fafe6340028 EFLAGS: 00000246 ORIG_RAX: 000000000000002e
RAX: ffffffffffffffda RBX: 00007fafe5635fa0 RCX: 00007fafe53a9c99
RDX: 0000000000000000 RSI: 0000200000000280 RDI: 0000000000000003
RBP: 00007fafe543b203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fafe5636038 R14: 00007fafe5635fa0 R15: 00007ffc9ab42128
 </TASK>


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

