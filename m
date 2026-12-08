Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FA78606A684
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:49:50 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 36EC96B05F1; Tue,  8 Dec 2026 09:49:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31F9B6B05F2; Tue,  8 Dec 2026 09:49:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 235C76B05F3; Tue,  8 Dec 2026 09:49:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 001306B05F1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:49:48 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9C9321A0BBD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:49:48 +0000 (UTC)
X-FDA: 85521100056.04.E16AED4
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	by imf14.hostedemail.com (Postfix) with ESMTP id E1B0C10000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:49:46 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none);
	spf=pass (imf14.hostedemail.com: domain of 3ChkYawkbAPsv12ndoohudsslg.jrrjohxvhufrqwhqw.frp@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 74.125.231.200 as permitted sender) smtp.mailfrom=3ChkYawkbAPsv12ndoohudsslg.jrrjohxvhufrqwhqw.frp@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741387;
	b=bbs8UUjBuMnVAREr2YeZceZVNySyQsl0a/YgUSoDD9RR+IfbVtsgmqzuGp2GEXXNrEBoC8
	OBUKfq+ENy0TOgHqsLTEGtV1AKMP7jpUDvk1fV6cz8y56xtASqA7dU8uUufocvKfdH03fJ
	KTW3KubGHhAblWwvBvQfTgaZZf+hrv4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741387;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references; bh=HEe4iuNJYniwkHYtT94aXX5s1IZeq8VUF+zy9zLWWoc=;
	b=zxn5N5tAgIjnJum2kkOekusKSm2L3Zm4daVz/myecjOF5QDrfMlTS8rIqLK89GpvhxeLrb
	D94VTskB6s2v8epCvv4mvYgP7F81sKiKlh7d/6m3LuTUBRAxoHJB0Xx2s1Y0IYV6FfkQ3c
	YPR1QzUG/3EqvX0N/LF3B8wTpsPsr7c=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=none;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none);
	spf=pass (imf14.hostedemail.com: domain of 3ChkYawkbAPsv12ndoohudsslg.jrrjohxvhufrqwhqw.frp@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 74.125.231.200 as permitted sender) smtp.mailfrom=3ChkYawkbAPsv12ndoohudsslg.jrrjohxvhufrqwhqw.frp@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so1741240b6e.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 06:49:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741386; x=1797346186;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HEe4iuNJYniwkHYtT94aXX5s1IZeq8VUF+zy9zLWWoc=;
        b=aydbpBKh0Yl7iIgiSXmlUrr6qBZUf6Mv4KF4hQSmZUXaCquxAzUzlG9hNaWK8JS1Ws
         73LSB+grcOinbtuu+mxLHGpwGmPoZZRcwPBmLNEf2MNFqptaJmWaCi5Ef1Q+EZl0U4i7
         Y2YAgGypAceW/zPlsTEtGg0ZJXNws7ugvH38SJg63+iYXLtfoSj5TEoM9DKYz3PqUR6P
         ylowCc8S5dczEUM7Lh5vkowWovvrW9itjtj1CWmDjpxjVpq/GKSdMEMtrLHsxQqShqbR
         Y42yJw+nXB5EvVYFvBk2iVv5UAEhE3xHxoXZVKsRUCCTXTdnXlfVoFAh4MEybApENnUA
         CXig==
X-Forwarded-Encrypted: i=1; AL+hErFShWBESKnY7dDPDDAf2D3cg1vfsyYvi9uwHm8lpJVA7BD8FgQngtSHJ5Y96ungHbDJjQqhGPSVIQ==@kvack.org
X-Gm-Message-State: APuU4Z8OeGJw1ODGOLtQCKP8EGFSCUJWwiyxco8bwG4pRraKoV95oa2X
	Vpqh24Jm2XEHC2ODOQkejWUzYgnsGLwJi5L7db9qqoEIiF2mRDqkKbsg8nsTSdDKyniaOGepKIn
	YJNSb3FC4Z/Hfnm+j4Q+3PT02Nyr1vTafffraFbzWMAq27kXXV2WYB1Cm+fs=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3091:b0:57e:8312:4dc1 with SMTP id
 5614622812f47-57f207f523amr14558525b6e.25.1796741386054; Tue, 08 Dec 2026
 06:49:46 -0800 (PST)
Date: Tue, 08 Dec 2026 06:49:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b18190a.f374d554.853e3.0012.GAE@google.com>
Subject: [syzbot] [mm?] WARNING in __zswap_pool_empty
From: syzbot <syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, bhe@redhat.com, chengming.zhou@linux.dev, 
	hannes@cmpxchg.org, kasong@tencent.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, nphamcs@gmail.com, syzkaller-bugs@googlegroups.com, 
	yosry@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 16wii9gj8xg7q7q6d1kcz7wo9jdic819
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E1B0C10000C
X-HE-Tag: 1796741386-513397
X-HE-Meta: U2FsdGVkX19fqjZgzhobzf5iW9TXcXPsMdBedkiz7hdQKE3VCyLzh0NrIqiHVd1KyTM7PVgYjudVY10aRpE8iKibTT/WvpBHEpgwS2SgZgo8KdHaNgd5rOF28dXd9AWVPCn8HLDSotSR/gKMr0OqPAHuSVnI8paOC2iSe03Y6oO1pyM7Jg3TndZLXQc4mfqqDPWhM8iwokyyIPcf/GAXXUBiypR28ObUbUR6TY877QMpBWjlV53pH+Dk8FDT2/SVqd6bBqL77I2xyeiFRErdya9xd6PqcPFmEtIlvO1jKA3L/J5khdwPtSYHZ784GhcmWgkTpXxLV7/7q5bEhMRjjf0bK+i+FUjsgaHm2edXCE8tfKdUGjXLvoEBbI6u+LrJppmtaqrz2s4Ym52wv133gC3pW/eL2V/AUdRXyJi51xw/BaZuQYEKrX332RlxFnCPH1aRN+05W2FRDZuBXNI9TxHrQveY5r9tkryIHRW2JdJOgLixE+y/e94Kc58g5Tea6l1iIU7MJDpyKWS0iapuECZkuZwpxlqx8pyHUPIfyy9rQRwHOnmkYzSDoQzLlprG33wbgOlqokoyTfh9zqxmmytm/ZaF75pMoS2Y1HifJ4OxKDPKnFJYeTSDqr9R8Otva5GDGkx+6f1IAJSKStWpg/vG8rcdW651hBJH1drp8tnykh6lh5BNjvkjvGWSTu570LfUoN2CP7ByISulUGiUsQoCXBH0D5PKnowCF+mbDisjfBtFKxb0UBgsZX8zzSFq7bHkVomSngWz5A/oB2YtI1CEiU9iD9BS9o57BDHlWDcHXCMl8tfxYUtpG7jVn+bRXb5HN4mCc4kHyiAsGCgElxq6P7/xxPeb/9OiHxj4npdZbwagkZk5ioh6yGEw00bEXF/SDFb6wuRAEZJ7Q2CvSG6U9sUaYhwBWLIt9wfdxQ9lCmRnS4iOigInQGMXq6HOyrgVxYWWW1TIwExJaWl
 u4SnmKIi
 phQ0vsWK1Pu1hhtEeDkdlFmGPGKIPjpoySdK7yxoYZAD+aj7nP7/UFiLKTjZSaXFmzlJOyjEZi/PdJYvFrw+pC/9AqEf8Kw0u38/zi9VjyfXaVYlMDHLI5NZuw7CH6e1WTrSbZhwmCMs4Crde9bvFCkZRDXXOdVdv6G6fswyJkfSWA3NFPBXTBDH+P88v6on7QW1aoajIrTemL0lzYxqb39f1fva7uj95KyVHLr7PG4bWh3ySGj7K773pzSrca9EN8jb+cxrBsdm19IvqP5QBtDzZPHmugdXn+4j5pfZ4D2SY9fA1wjdAJFPbrLvQm89potYa3ZDJQjrCQ3I7xLJu3NP95W2MqwiKSAbQd++vaeMbEhh8ThC+DFarbY84LsC1HtHnKPpv8ohffWSC/HF1Ap0mCWgZPSnlgdORqD52ZH/A93d8AhBAb/VmplwHsiYCjGFZ72JsxFpf7dgxYbT1FbnmIGr4cNlj6XC77bmzJfSF2NIsxUBz+YsFm5V8S2gPGzu14ysA1CGKOxFPgEv67mrVWusTzMRv6H3lSNKoAjIWpie5L8aEx/VUcbUas/A3pEY3+RhhKRI/URVmEKv1eOG1ncaMBIPyrqrjQW35xg0kh816V2ybqtdRo9yaWHcEq7y/nCk2oPZyHQSCdczcfn9ya4xs7ssX/keir2PyVFgimL8yRc8JEDS2oxHr2neV3fQirRh3ynjPQKhkrZjrjy/E9xsVrvUS8bmPu7IVam+BlLvPWh5Lv5PpZaA4ffbOVT9f28XHdg6Nir0Y21XuvAExM7VgIZivVNf3F2XQgNSyyybKT6vZzWcEQSWqD9eWubHxO80K8XrJi7GbG0EnDWJQP5A8x8s7x3NZpYVlQKq/Rg8u2KcMBEWADtCjCqs41pdFqbI0Ja6ErAZVQp1brRx6C0KLIdoGmCt4t/lBoKmfgL7LH4JHXD6YqLNXhx9uZ0Sz6g8C+JGAvRnmi8oLNwZNBxrZ
 hcnuvsD2
 yZiTiMdrA1e/R+JqgyIMQeRnbPoGhYojkbhq8DSFeLDVT/UbuDF9jCsQmRiBMNbtOCY26LtcZ5RYHyJh/UFpKmRCXv7wc0fquLeOYYBMllsvN9oBfuTYfOVpE1FAndwGaYcYP8GG4xzpCkgSFEalsmatLtq7QOvPj+Nq91roVqdYp+nYlxHCndVFI1QUOqo3B1NO7WH6K6wqqJB1rz5LRK5DM3WEldfn2wyWipF9/Rl95nsSrWoqxKKJywN3T3bdS9KEv0gggCFGQsjFmAyt8exJCGfmzwF5ICZGwn7k6DAOvDQ4OXofvCaPWIeRLYjtRX9z8WHi1KFCF0gpUJYWoVVHKY4IrMWy/KanQPykknqRk4yLbMMJCz8S9MTH7DkjcQGnyXPZYxje+ETFky67h0Fox8mr62gXcGj+Oi218pKn2JJc7VWa7HjHusYIYGOq7PCtAxgxbZSuT9c0Sua1EdL0zjuoFsyPHbA2VbIM3uFZQ6E7p5izk3IWoqNOhYOj0OKO6yBEXehyZ01+6Ows/2l4RjkPrAEWkrrO435dwykxqy+/kjjLV0nASLxb+x1M7YBAsDS5jFZnNKXTm1BKvqNX8JgcSIu7ikhDfL+ze8PnNuYHRvSry1c+mwPrYFxnHFOz4IMtHPHZZFvB5339yvcX4kbnsE/plX9nitYvNupvJUjy+uOH5uymoFkrEayVwZ3cWYbHXGE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

syzbot found the following issue on:

HEAD commit:    292ac9b693fa Linux 7.4-rc6
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
console output: https://syzkaller.appspot.com/x/log.txt?x=1615efbd580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d101084bd46d029c
dashboard link: https://syzkaller.appspot.com/bug?extid=8c0d16449ca24f4c9d82
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-292ac9b6.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/7ad39aa68b38/vmlinux-292ac9b6.xz
kernel image: https://storage.googleapis.com/syzbot-assets/6ae481806791/bzImage-292ac9b6.xz

The issue was bisected by AI to:

commit 2732acda82c93475c5986e1a5640004a5d4f9c3e
Author: Kairui Song <kasong@tencent.com>
Date:   Fri Dec 19 19:43:41 2025 +0000

    mm, swap: use swap cache as the swap in synchronize layer

reasoning:      https://syzkaller.appspot.com/ai_job?id=6ddd54d1-ef2e-4a23-b63e-a52a03e1acc9

AI-generated root cause summary:
In mm/zswap.c, the zswap_pools XArray is configured with XA_FLAGS_LOCK_BH and
modified in __zswap_pool_empty() using xa_erase_bh(), based on the assumption
that the percpu_ref release callback only runs in softirq (or IRQ-enabled)
context. However, when a decommissioned zswap pool's final reference is dropped
synchronously by zswap_entry_free() -> zswap_pool_put() -> percpu_ref_put()
during zswap_invalidate(), it can execute in hardirq-disabled context when
invoked from __remove_mapping() in mm/vmscan.c while holding
swap_cluster_info::lock via swap_cluster_get_and_lock_irq(). Calling
xa_erase_bh() -> spin_unlock_bh() -> __local_bh_enable_ip() with hardirqs
disabled violates BH-enabling IRQ rules and triggers the
lockdep_assert_irqs_enabled() warning in kernel/softirq.c:453.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=8c0d16449ca24f4c9d82

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize layer")

------------[ cut here ]------------
__lockdep_enabled && !this_cpu_read(hardirqs_enabled)
WARNING: kernel/softirq.c:453 at __local_bh_enable_ip+0xc4/0x120 kernel/softirq.c:453, CPU#2: syz.0.1875/14043
Modules linked in:
CPU: 2 UID: 0 PID: 14043 Comm: syz.0.1875 Tainted: G             L      syzkaller #0 PREEMPT(full) 
Tainted: [L]=SOFTLOCKUP
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:__local_bh_enable_ip+0xc4/0x120 kernel/softirq.c:453
Code: 00 e8 80 c6 0c 00 e8 6b 37 4b 00 fb 65 48 83 3d 09 af f0 13 00 74 50 5b 5d c3 cc cc cc cc 65 8b 05 c5 f3 f0 13 85 c0 75 99 90 <0f> 0b 90 eb 93 e8 62 39 4b 00 eb 94 48 89 ef e8 68 d3 1d 00 eb 9d
RSP: 0018:ffffc900078d6bb0 EFLAGS: 00010046
RAX: 0000000000000000 RBX: 0000000000000201 RCX: 1ffffffff24d6e08
RDX: 0000000000000000 RSI: 0000000000000201 RDI: ffffffff8281e351
RBP: ffffffff8281e351 R08: 0000000000000000 R09: fffffbfff203e904
R10: ffffffff901f4823 R11: 0000000000000001 R12: ffff888027ef3c18
R13: 0000000000000000 R14: ffff88803f9a34d8 R15: 0000000000000001
FS:  00007f2d6248d6c0(0000) GS:ffff8880d4656000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f49e0dd2ff8 CR3: 00000000392bf000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 spin_unlock_bh include/linux/spinlock.h:407 [inline]
 xa_erase_bh include/linux/xarray.h:648 [inline]
 __zswap_pool_empty+0x81/0x1c0 mm/zswap.c:444
 percpu_ref_put_many.constprop.0+0x26c/0x2a0 include/linux/percpu-refcount.h:336
 percpu_ref_put include/linux/percpu-refcount.h:352 [inline]
 zswap_pool_put mm/zswap.c:466 [inline]
 zswap_entry_free+0x27f/0x640 mm/zswap.c:784
 zswap_invalidate mm/zswap.c:1717 [inline]
 zswap_invalidate+0xe8/0x160 mm/zswap.c:1700
 swap_range_free mm/swapfile.c:1391 [inline]
 __swap_cluster_free_entries+0x5fc/0xc80 mm/swapfile.c:2037
 __swap_cache_do_del_folio+0xc67/0xfe0 mm/swap_state.c:303
 __remove_mapping+0xc6a/0x1250 mm/vmscan.c:811
 shrink_folio_list+0x1489/0x5bc0 mm/vmscan.c:1604
 evict_folios+0x35b/0x1790 mm/vmscan.c:5104
 try_to_shrink_lruvec+0x32e/0x7b0 mm/vmscan.c:5278
 lru_gen_shrink_lruvec mm/vmscan.c:5429 [inline]
 shrink_lruvec+0x313/0x22e0 mm/vmscan.c:6206
 shrink_node_memcgs mm/vmscan.c:6445 [inline]
 shrink_node+0x74f/0x4410 mm/vmscan.c:6489
 shrink_zones mm/vmscan.c:6708 [inline]
 do_try_to_free_pages+0x2da/0x1500 mm/vmscan.c:6770
 try_to_free_mem_cgroup_pages+0x2bf/0x840 mm/vmscan.c:7051
 mem_cgroup_force_empty mm/memcontrol-v1.c:1502 [inline]
 mem_cgroup_force_empty_write+0x154/0x210 mm/memcontrol-v1.c:1518
 cgroup_file_write+0x1e6/0x8a0 kernel/cgroup/cgroup.c:4428
 kernfs_fop_write_iter+0x42a/0x680 fs/kernfs/file.c:351
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:667
 ksys_write+0x12a/0x250 fs/read_write.c:719
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f2d615a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f2d6248d028 EFLAGS: 00000246 ORIG_RAX: 0000000000000001
RAX: ffffffffffffffda RBX: 00007f2d61835fa0 RCX: 00007f2d615a9c99
RDX: 0000000000000001 RSI: 0000200000000240 RDI: 0000000000000009
RBP: 00007f2d6163b18b R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f2d61836038 R14: 00007f2d61835fa0 R15: 00007ffdcb2873e8
 </TASK>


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

