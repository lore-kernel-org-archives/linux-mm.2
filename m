Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDF8A606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:58:27 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 1D86F6B05B1; Fri,  4 Dec 2026 02:58:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 187CA6B05B2; Fri,  4 Dec 2026 02:58:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 079C96B05B3; Fri,  4 Dec 2026 02:58:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D5B1E6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:58:26 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7AE541A02B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:58:26 +0000 (UTC)
X-FDA: 85505548212.27.732ABCD
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by imf16.hostedemail.com (Postfix) with ESMTP id AF5E3180003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:58:24 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=none;
	spf=pass (imf16.hostedemail.com: domain of 3n3ISawkbAC4cijUKVVObKZZSN.QYYQVOecObMYXdOXd.MYW@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3n3ISawkbAC4cijUKVVObKZZSN.QYYQVOecObMYXdOXd.MYW@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796371104;
	b=V1Byr7YzHOPJLRQ4sGJ5uBMnhoFU7ZUllzhcKgmDD/0BJ67BJnMJrL4DVJheski2Q44Tpu
	Bq1D399hFfSIVv4qUixxQolap8tuJ2aUdy+68qaSx+/m7I6EgIvGJY8Du9iYop/x/MrbDo
	vE4V38Jt3cZYe37JSEF7/j0OpYxLl8s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796371104;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references;
	bh=jtJnaJi+IZQ7xH0JNBYH5eO+q21EK8JYn3cUc3XdF/s=;
	b=X3rFjc2hJgeRP25Cv3SGQsw5mIxEhg8+fUquNSaaqM5BjyX+qAnAUHScY4tIL+xOp4byT/
	sLLfHowD0TXIIOLr8lB5JIg96o1KjtXuGUEMG+3QDBxGjqzxgZoRcFEv1PyxHEOX/DKfYx
	DgkfpHDQjOBLLnQyH2GEnw8BhVn5T+g=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=none;
	spf=pass (imf16.hostedemail.com: domain of 3n3ISawkbAC4cijUKVVObKZZSN.QYYQVOecObMYXdOXd.MYW@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3n3ISawkbAC4cijUKVVObKZZSN.QYYQVOecObMYXdOXd.MYW@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-702889d6f22so264881eaf.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 23:58:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371104; x=1796975904;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jtJnaJi+IZQ7xH0JNBYH5eO+q21EK8JYn3cUc3XdF/s=;
        b=Z4wLlGdw0y9NMtpsadhvQ2/Kv1D5dq5rPhSICPrDXZFIeMx6Wf0a5mYLkGXSnilf0v
         RaCWJHmMu3YJ5ZD3h4HZULTaNI5Cpl4JBHiyQGsEYthzUk2pjpXe59idhYnjWhiB9yBS
         PpuhWt4Wy/5Z7DASBLrfIYg348vBWNaAa4x9BunKW6dPYQ52YdX3wTs5W59aN4wOicw5
         b0+CMgSZHtcHcIieMsUumoDZtSHFHoH3RveZKdqeUwqxC5Oc3xYaH6Vy2H2Des5aXMsI
         iEqhbIac/xK8977tWEtTA5+WOSPugH/qaYd97vACVKUJ50Rm+dh2+pX6R4aHT5zBb6eE
         yk1Q==
X-Forwarded-Encrypted: i=1; AL+hErHY7pbNwi9WwYNYq1jdwXeQVdYEATLrvMRWOEngKYl+2Uo5MzpAvd4c98flVC+lFNiXYISzQ/ydig==@kvack.org
X-Gm-Message-State: APuU4Z/0HNxjNTYYZEeVcGSbR7JqA/RZNeUqngITN/9X+BsbSI6iBEyt
	PWsZtnzJ6YoFhTU2nqhPnCXvu5to7PudD/oVt4pZqnrRQ8vBFJF0TcUGWXN82nsUbw+L5VGL/Jw
	J7VodNera3p05Rte6jlqaUQYudjuHej5Fao3C9nikB9oTvRpaX4ncnKHP8lo=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1355:b0:71a:e9eb:6b9b with SMTP id
 006d021491bc7-71bf20389cdmr889288eaf.21.1796371103795; Thu, 03 Dec 2026
 23:58:23 -0800 (PST)
Date: Thu, 03 Dec 2026 23:58:23 -0800
In-Reply-To: <20261127201221.434876-1-vschneid@redhat.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b12729f.22b41460.29d412.0206.GAE@google.com>
Subject: [syzbot ci] Re: x86: Quiesce text_poke() IPIs
From: syzbot ci <syzbot+cia4131912edb0a737@syzkaller.appspotmail.com>
To: acme@kernel.org, akpm@linux-foundation.org, ardb@kernel.org, arnd@arndb.de, 
	boqun.feng@gmail.com, bp@alien8.de, dan.beimborn@qube-rt.com, 
	dan.carpenter@linaro.org, dave.hansen@linux.intel.com, davem@davemloft.net, 
	dwagner@suse.de, frederic@kernel.org, hpa@zytor.com, jannh@google.com, 
	jbaron@akamai.com, joelagnelf@nvidia.com, josh@joshtriplett.org, 
	jpoimboe@kernel.org, juri.lelli@redhat.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, luto@kernel.org, masahiroy@kernel.org, 
	mathieu.desnoyers@efficios.com, mgorman@suse.de, mingo@redhat.com, 
	mtosatti@redhat.com, neeraj.upadhyay@kernel.org, nsaenzju@redhat.com, 
	oleg@redhat.com, pak-hung.chiu@qube-rt.com, paulmck@kernel.org, 
	pbonzini@redhat.com, peterz@infradead.org, ptesarik@suse.com, 
	riel@surriel.com, rostedt@goodmis.org, samitolvanen@google.com, 
	shenhan@google.com, sshegde@linux.ibm.com, tglozar@redhat.com, 
	tglx@linutronix.de, urezki@gmail.com, vschneid@redhat.com, 
	williams@redhat.com, x86@kernel.org, ypodemsk@redhat.com
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: AF5E3180003
X-Stat-Signature: egcrrrqh9ycmcd8qsaog43yeg4irax89
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796371104-591965
X-HE-Meta: U2FsdGVkX19+MNH36XlNowNT67TclE0xlGU/fv1tUv2R6A51vvu3DZgDL1VNqX6J0Cavh6j9doV9/KBASzWsuln2a3NNC8LGaO+qT2ci9v0iVuPby/XORvz0HNkBYfg4QlbiPqHejLrUdOnLVB+v+dnHPmXFld44SS9fUIudl2b3UZ20VuYY5UtgrjcC8a7DbxlAE+PWo6tjpFZbIbQFbUP4hmI+kPpfo9GWaa6VC0VEsSLVcEuUG7H5CRYYQiOGmxXVohFG3T5jrIjAUziRWxIQbBTzIeCjVOeH14+EwETO3ZMX5JcuO6Wjt+LJiSF0uTuVS2DaerLED3cs1FuRZ0Z+W0mYmLvifqU1bWJnuA0/weNkj14IPaGqFEXYFUFpg/0ZqLNFP4bDsU46DbSeGYMiC89UrXU8A947RJ1NBepYmj02GFEcYt790NLf7QWqSztVJcZNTwqmNjKGz1vWu8xk9SDB5aI/WJaJoaQUpQv/4e1wWd6/ngKAK4CCRT6t0rDp8sjxm3DFnKt+84MT+43hhn+LFuI4L9qcIP2nqO3sK53dw4eOtMZjqbpXp883PQOe6gc6kOkuFtHBW/2kBpbuNCZvJ8pz6RM5vFLZHMZcfKGTqdbXS3gXeVGa1EE1Zhv8l91IA1JU2EFuMjyBCe8bb63oX1w1t8mgSaEboJ/c65BDaPT3DR3i03aBhuBMY0huTdrSQMqu2d+VVXlE5PzApKmYBOgZvlp36MtWbXakyK7MB9yN1CrOa2tt4YcQzEp7cbMqfnu//zFk/D7jMtKUe4XwiVNKcKvwfxGzARQVtw/IagwCnxdo6OFXcbXE7AFCSwxjCHdHR05k9nCLcieKRs5INAcfqCaSKQ5tBdibt1eqtDZK3i61CpiZ90mdKgxh0oOEE7Ku3sSi7qI6ESUl/KXY1DdbG9+lRMuyv9HICAXqNeltSnzuPqzxzNXm6Q1O7dCczwo1KUSirmB
 w0oRkBzG
 QnadHeb48sEdaPT9FGSvMCzb+o6EuvHLTdP6eHAmwWCV49oWT7Jhf8Ym2OdnfJYBgDtEKucq/XwtyiOhCSH/dshuyI5BjtUu8adeCz7KbOHwfhCM6KMAKEAv8nWyrWKK0YnBtL2+6+Rh8BHLpqFhslvzJHkpAubYpeHiBoOtEOg008HR2NuBCRP5dsIHK0P/GW11ssx8ITp0iDso/NK3EFPZ42Aa5B5nvLkLynWzRq+LXtb0SpP/WMw26bcLcNoc8xWyHwrgaj1SDSGJxcJ8RjwJfOVT8P+2aarhUUsuJGiawx51GTw6gFBe4uQZ3GT7PPs9wB0/OlpOj0sief9VtTNgsCFyUAp1oMS1w3JZMfIuiPZCCj+YSI3LpTwQsQi8wEQGMteU1CWdjE2jnxnWrXu5OxgDdOGyJ7JBGMFUwalb67X9N/NeVPpR+zqIKaznz0GLaZyVC5Eycm2UBrmuRl0o9VH7OakpGkJ1z0TTazTtZYnhAQYw2NFK/YBCB+EWuHopRYA/u4p0Vg/yBOrJw/cU0UzlEjionVAv4qvGWY0sbfTcK71ybjqh5Pf676Qtr/usZr5SRgtEN31IcugNwZMSIoYzr42b95hhEdewNWuqJKRhpI0WfWFD3HLNBlrjszB8VjHxTs4bfy5BfzH4Q3j7w2cVC0UEqVI1rb0r7yAU3aiyG+3m4138LdKCre8nR94Nli0jLF7hKM+0hW1xrfYAED5ZHcorXOv46hAVqkgKFje1ys10dii2+n+ppQkSwingLpgQXFbbHGF7zBYq8PPtddzaBui9XAlOrBpj/NSszApPqAMNBvkA2pZ+0WTjQr5hRgwexsKxqr4i/r0/ZU72v8IZ6r3luqEGuxlrW54R0uz05MDtA5e+0iLNxUIxcWj41S7kf279ZSDKLQa0pYTHm33VCBBTkNnoaKJrHllxmR5tYE2Mhv4a1HmbGhdLaK+a7+SFyB/+dZqQnSPHsNi57XWyl
 Lw6Of4Nn
 ejP9VhUpLWfgm8ScOzA87XDPD4TxAaUoGUI1Au0bkRj6Ni+pmfvkNdzqhsCgp4wPp0SljwlOSvkebUkqRCtKfMeIojY6B+Y7Loruq9KXy5PFR898kXApddeltYVhCe4DJbgrOcZaCASF7tXwrlFet7SpsfzERMVNCl4D5H7PJUmglsJv0xNsShkcN/ZjYCh9CyGr/h6KySGeCjKmao/lLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syzbot ci has tested the following series

[v10] x86: Quiesce text_poke() IPIs
https://lore.kernel.org/all/20261127201221.434876-1-vschneid@redhat.com
* [PATCH v10 01/10] objtool: Make validate_call() recognize indirect calls to pv_ops[]
* [PATCH v10 02/10] objtool: Flesh out warning related to pv_ops[] calls
* [PATCH v10 03/10] objtool: Always pass a section to validate_unwind_hints()
* [PATCH v10 04/10] x86/retpoline: Make warn_thunk_thunk .noinstr
* [PATCH v10 05/10] jump_label: Add annotations for validating .entry.text key usage
* [PATCH v10 06/10] objtool: Add .entry.text validation for static branches
* [PATCH v10 07/10] x86/jump_label: Add ASM support for static_branch_likely()
* [PATCH v10 08/10] x86/mm/pti: Introduce kernel_cr3_loaded
* [PATCH v10 09/10] x86/mm/pti: Drive kernel_cr3_loaded
* [PATCH v10 10/10] context_tracking,x86: Quiesce kernel text patching IPIs when tracking CR3 switches

and found the following issue:
kernel BUG in __jump_label_patch

Full report is available here:
https://ci.syzbot.org/series/651c9101-68db-46a5-b059-311fa83b60a7

***

kernel BUG in __jump_label_patch

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/linux-next
base:      8f6626bd6594a78f454d02b27b74a580c890cab9
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/01c55802-5740-48e7-808d-688d28aa40a0/config
syz repro: https://ci.syzbot.org/findings/a1c67c82-9f1a-4b7e-9892-508e04625c0b/syz_repro

jump_label: Fatal kernel bug, unexpected op at ceph_parse_fsid+0x90/0x490 [ffffffff8ba66480] (e9 41 03 00 00 != 0f 1f 44 00 00)) size:5 type:1
------------[ cut here ]------------
kernel BUG at arch/x86/kernel/jump_label.c:73!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 1 UID: 0 PID: 5891 Comm: syz.0.17 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:__jump_label_patch+0x485/0x4a0 arch/x86/kernel/jump_label.c:73
Code: e8 c0 f8 5d 00 48 c7 c7 c0 52 06 8c 48 8b 4c 24 10 48 89 ce 48 89 ca 4d 89 e0 4c 8b 0c 24 41 56 e8 60 b4 bc ff 48 83 c4 08 90 <0f> 0b e8 94 f8 5d 00 90 0f 0b e8 8c f8 5d 00 90 0f 0b e8 84 f8 5d
RSP: 0018:ffffc9000408f7e0 EFLAGS: 00010292
RAX: 000000000000008e RBX: ffffffff949baa60 RCX: dcbdd5ab1a163000
RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
RBP: ffffc9000408f920 R08: ffffc9000408f547 R09: 1ffff92000811ea8
R10: dffffc0000000000 R11: fffff52000811ea9 R12: ffffffff8c066f8a
R13: 00000000000000da R14: 0000000000000001 R15: ffffffff8c066f8a
FS:  00007f3722e146c0(0000) GS:ffff8882a7c95000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2d463fff CR3: 000000010ba2e000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 arch_jump_label_transform_queue+0x69/0x110 arch/x86/kernel/jump_label.c:137
 __jump_label_update+0x189/0x370 kernel/jump_label.c:513
 static_key_enable_cpuslocked+0x128/0x240 kernel/jump_label.c:210
 static_key_enable+0x1a/0x20 kernel/jump_label.c:223
 ddebug_change lib/dynamic_debug.c:255 [inline]
 ddebug_exec_query lib/dynamic_debug.c:561 [inline]
 ddebug_exec_queries+0xfdf/0x1eb0 lib/dynamic_debug.c:587
 ddebug_proc_write+0x50/0xd0 lib/dynamic_debug.c:1022
 full_proxy_write+0x127/0x1f0 fs/debugfs/file.c:389
 vfs_write+0x296/0xba0 fs/read_write.c:685
 ksys_write+0x150/0x270 fs/read_write.c:739
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x166/0x520 arch/x86/entry/syscall_64.c:84
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f3721fa9b59
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f3722e14028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f3722235fa0 RCX: 00007f3721fa9b59
RDX: 0000000000000012 RSI: 00002000000001c0 RDI: 0000000000000003
RBP: 00007f372203a18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f3722236038 R14: 00007f3722235fa0 R15: 00007fff9559e388
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:__jump_label_patch+0x485/0x4a0 arch/x86/kernel/jump_label.c:73
Code: e8 c0 f8 5d 00 48 c7 c7 c0 52 06 8c 48 8b 4c 24 10 48 89 ce 48 89 ca 4d 89 e0 4c 8b 0c 24 41 56 e8 60 b4 bc ff 48 83 c4 08 90 <0f> 0b e8 94 f8 5d 00 90 0f 0b e8 8c f8 5d 00 90 0f 0b e8 84 f8 5d
RSP: 0018:ffffc9000408f7e0 EFLAGS: 00010292
RAX: 000000000000008e RBX: ffffffff949baa60 RCX: dcbdd5ab1a163000
RDX: 0000000000000000 RSI: 8000000000000000 RDI: 0000000000000000
RBP: ffffc9000408f920 R08: ffffc9000408f547 R09: 1ffff92000811ea8
R10: dffffc0000000000 R11: fffff52000811ea9 R12: ffffffff8c066f8a
R13: 00000000000000da R14: 0000000000000001 R15: ffffffff8c066f8a
FS:  00007f3722e146c0(0000) GS:ffff8882a7c95000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000001b2d463fff CR3: 000000010ba2e000 CR4: 00000000000006f0


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

