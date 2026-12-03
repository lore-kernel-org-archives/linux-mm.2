Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 600CA606A33A
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 07:00:07 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 861416B00EF; Thu,  3 Dec 2026 02:00:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 812A06B05B1; Thu,  3 Dec 2026 02:00:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 728656B05B2; Thu,  3 Dec 2026 02:00:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 24EBF6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:00:06 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B7353A8157
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:00:05 +0000 (UTC)
X-FDA: 85501772370.30.FE46AA6
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by imf28.hostedemail.com (Postfix) with ESMTP id 02F5DC0010
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:00:03 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=none;
	spf=pass (imf28.hostedemail.com: domain of 3cxMRawkbAD4x34pfqqjwfuuni.lttlqjzxjwhtsyjsy.htr@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3cxMRawkbAD4x34pfqqjwfuuni.lttlqjzxjwhtsyjsy.htr@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796281204;
	b=mJsy6bqviBgg/YqBNgtiV5+vc9ISRu01M08GKRF0iOrD5qbjD3Y/067W+yUn85DKTO55Qw
	9UPxp4NdA5ErVJcJJiUpszx/vTCdquk++UTxIFFpxP611HTVeFehoZ6bNKA2LISZH/XagU
	+xYulur4zPFBNgvgjqNHZgz/upyMR7Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796281204;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references;
	bh=iRGSCJe75zpcWYp2frS9fFk+TkfUIio2efclXmbSnNg=;
	b=cU8iUgJMdHO6eNW3I5DezMuNFlnQicC9wl0x6VYKTVFyztkOX+HaKiQZ5S5LNojctrPM2Q
	jlzGbBDloINgBCWqDyuBSKcPIpYZLsYFdgZyLVXQbAiyzlpPPSWFv6wcWWf0GRmVCWNgAQ
	H9J7apecuDkdhPM7BKAeL1NJIfd7Hp4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=none;
	spf=pass (imf28.hostedemail.com: domain of 3cxMRawkbAD4x34pfqqjwfuuni.lttlqjzxjwhtsyjsy.htr@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com designates 209.85.210.70 as permitted sender) smtp.mailfrom=3cxMRawkbAD4x34pfqqjwfuuni.lttlqjzxjwhtsyjsy.htr@M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=appspotmail.com (policy=none)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-83edc5c5ae9so12864996a34.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 23:00:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281203; x=1796886003;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iRGSCJe75zpcWYp2frS9fFk+TkfUIio2efclXmbSnNg=;
        b=NA9yNB1J6IWrg5ROSsbA+3aBhwdVPHxWHCLq7p5LOveko6cHu0j0obOOAqMAE56Nxh
         R7fgGGB+pI7fuNeWvlSYUfbuKbG3ybFqZlfba8ba70RJJ/jkCddvRieRQ0vRpKq0Ar8A
         c7IYCnAXOKkn5hoOnMP+Re0465s8wFWGLD9hdOB9lcaM4+gH1n5DQM1zB2J8Z+LOgByD
         390YizLcOYFU4Ungm2ELZqkPGidjomWUJ17XQ+k+kiiwoc024r7AHiF3nHO74koOEv7H
         3JgAYT5NrYfZG8wI+M76KuRO5EDcIzerCzntoqoBDN2MIKBeWBWmLoPxrg9yFlx9jYJl
         bVdw==
X-Forwarded-Encrypted: i=1; AL+hErG6/RYB0Ka5TeO1smKCquuizmj3+8NooHJMJguady9j/plVuj8oKxi7Yv1PPjNYjXZ8RaVXSjhK4A==@kvack.org
X-Gm-Message-State: APuU4Z/AxttTRKk+KrGnagP4nu5X8dsdN69SZkFMceO6bGUknT65hOuR
	tT8rz/Hp2OLasNDD9acQNk4O/u1jVchxfd7hV8RqZcJG/1R0ReRQKN0KRLQolQZVmw1I3zp3aY4
	RBOmj3lZkJVMVA7dt7OZ/B0hK75w9Y4bCuSuaYZPrQYwHaFG1lUqI5TtSDRI=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1387:b0:71b:1d8c:af83 with SMTP id
 006d021491bc7-71b39038c51mr34885042eaf.0.1796281203019; Wed, 02 Dec 2026
 23:00:03 -0800 (PST)
Date: Wed, 02 Dec 2026 23:00:03 -0800
In-Reply-To: <20261126190847.3064508-1-heyheyco@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b111373.3ba11d86.1c9c77.0048.GAE@google.com>
Subject: [syzbot ci] Re: xarray: fix index jumping backwards in xas_find_marked()
From: syzbot ci <syzbot+cif1b1747c51179b79@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, heyheyco@gmail.com, 
	krystianmkaniewski@gmail.com, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, willy@infradead.org
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: b46i5jh53zac7zjdrar95tsitbgtioju
X-Rspamd-Queue-Id: 02F5DC0010
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-8.7 required=3.0 tests=BAYES_00,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796281203-198702
X-HE-Meta: U2FsdGVkX1+LGSpVRUYXUw5vIVdjlP914ip+ZWjGTmEd4eHTIKjKOL9JdwMNOm2LtIOP5BUBO4bU1I8B0cIWhEYieEQaoeuJQjzABn5STuoUiNR/kDzWTj8M3YrWzgaceILNFZI2mqJBQA/HP9zjNzp6iPVrY6mPvI+F4Qfna7Tz866qT3VH4eYGzcT/LLQmHD8eO55VkAfj4GsPQEnhaMKo0TMbyeYXrpPbhkohX24mxiD9ors5Iua2HJD3gkgNDfcDvt8rG4EYOwuYeTn2yylILyEYKsJuSIO0RAcIt70HJqpnRNbu1klkhsSbdI4SeTmCdpV91sf9xMa+H9KMvlw3T0GdqIcJ+AMG+eGRt1nouycj6miHyQccRE5vKjhvmQAi9+bmljCiXqzf0KgBqXgfDiezhYzT2BPJlf0QVVySu/iPGPpzQ99lwFU9h2MyNzgqUAqoMCOU0Aqc7HOZ01QTzoqsSi0FSRoxfF7uohUanpyu1xbSPYI8+9x+MchL3kNTgDCWgy/OacAttuZ/KladCpVszirswV/jxVOJJkMsMG9mwrSpvX1/0G9bui/8+mOjsmCZyUiiKIDqrjsTt2ZAVKo1OBefidrERKI2CQtZyZVS667YXhOXQK+Ex8J/OoKvLngug7cwky5g/SElTMM5IYMXe4Cj18fZeSHpwQTMauDl/ssNVXRY466PWp8ghCukQWyK+eCgEuWo09yn/E3BAnqvxkmGmJfuQlkoVjFZZl2W6g26DZTVJRxZzRTVpIgtsfKguNAjNb2On77F+GSgihRdq80TwAXV+AzpuyzQDe+QNVPdEAy9Sml0AZEi9WMZRwMXE1HRZG4zqBs65aT180YE1uoxEu+UyuvkRC3FNPSGEVHPw2ab9PgDhgS2yaHqL9AaiGN+ryTvn5UExJbumyGPSIdG9/wZ6W9HDH7wuI1miZNQ1do+rGUwUsuW/F+mEh6V9VdaOYuqww5
 lEjlE1dw
 HnY8dfMxArL9qw9KRHL/D0xkAqsBpIy1e74AQpFMzk9dbDqxsqHXFQ9r7aHSkYJ8r8wz/SZwTcJAfsWcIR2etl/wHtHIQ9PYl6vBuTJvUTjraO8WErrOZV/PLM2TdCZu4lBlkKW3w1qi7VDIeKkHZtaYLv0QXRsqENyb6vOV37jjfzXqK4xojV6hEyzkyMYDlja/GLChL2WAjE4QgReic3AA4JmA6Txi4DXecbJvMERl6k5YnJYC9JtEocQwmrL5g4qgWV9JP8eOPq7RGnoWDqSiW9lBezkHq7cw31Z6U2R4YgZJ39v9W85u0JnqJmIFX7/qhxaCODa9BB/to38GiJgvOZShytw9b2n5aOjTDkMD+5phM5rD4ubdJe7Z1bLW/YhwkeU9sksNa5O+1kDIU9dTo5sHc30ADgVovUvfl5mOB2xPkBjoQB6lk5Nf6xNSpUThm9n8sQheUtSlDj2ESzVEumUwxV3plKogjWUBgffdCQtfSyUcKWkEW6MsvmCPfsReeTkJE9Is8jk2IymFbPmvZKwZ2d0ZBB+Y8kzU1vYZDFqV8RTgQqccFdV/tmh/uV54TgiKm03RijBtVWjNN4cytn9QgbCdrqDPOK6gB+poCaFi4tEx9w4fLMSwqjwgy8/4hmhivVN8fpBozeaux/+ffcCTQr8LuXpMYkzq8LBsZtzQPLODbwx20jbvGbimT1OAlLp7RzQtL9+vmA29cBVLXKgmYzivgHp4hlq80PEEahM5xe1+FaVwRYP3JwLvL8vkoc6mBl9XYrCrytGyEg/EmE+PC+hL/Lt+ICqSj9D4X/0p6KoYnznIqDR8RnsHwfEr4IMCA9CLcBJdywuSid+ZidNcUwU5CWb5LMPidw4cmKKuFGjnTnMtEaSvQopTOmCmnWdP9o0SFsJrJ9Vl5leh9wKVqp1j0K9naMde2BDytMUhOev1X2qyGeFwndqHTo0mMvluJbUTeNLQHtR1wOh8k80Np
 YvKJXPqp
 6h7iECTanFesME8u8/rJ9w+sO9wVcQngxOi4WzffY/DVeHMNCItKeyA1dsWxNAiDORpBCQUn7+K05B52RURlCaFa8PkqIRW2qfJ5ldt6JJRHib1Z4dD/GfvE4u6jDm+zhuovsBte9ENBTnVhFAMaKjxtOw3efO76Ci9Ec82TRFw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

syzbot ci has tested the following series

[v2] xarray: fix index jumping backwards in xas_find_marked()
https://lore.kernel.org/all/20261126190847.3064508-1-heyheyco@gmail.com
* [PATCH v2] xarray: fix index jumping backwards in xas_find_marked()

and found the following issue:
UBSAN: shift-out-of-bounds in xa_find

Full report is available here:
https://ci.syzbot.org/series/c1effee3-f992-4c4c-a1f3-63e64e1fa823

***

UBSAN: shift-out-of-bounds in xa_find

tree:      mm-new
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/akpm/mm.git
base:      7903e5d4dcaa83ff649ac1573619e7dc35c84116
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/5a93f427-8e6a-4190-863a-de5526fa8d7c/config

------------[ cut here ]------------
UBSAN: shift-out-of-bounds in lib/xarray.c:1530:20
shift exponent 60 is too large for 32-bit type 'unsigned int'
CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events debugfs_reap_work
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150
 ubsan_epilogue+0xa/0x30
 __ubsan_handle_shift_out_of_bounds+0x36d/0x400
 xas_find_marked+0x106f/0x15b0
 xa_find+0x17a/0x2b0
 debugfs_reap_work+0x97/0x210
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>
---[ end trace ]---
Kernel panic - not syncing: UBSAN: panic_on_warn set ...
CPU: 0 UID: 0 PID: 35 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
Workqueue: events debugfs_reap_work
Call Trace:
 <TASK>
 vpanic+0x26f/0x710
 panic+0xc5/0xd0
 check_panic_on_warn+0x89/0xb0
 __ubsan_handle_shift_out_of_bounds+0x36d/0x400
 xas_find_marked+0x106f/0x15b0
 xa_find+0x17a/0x2b0
 debugfs_reap_work+0x97/0x210
 process_scheduled_works+0xc5d/0x1650
 worker_thread+0xa47/0xfb0
 kthread+0x38b/0x480
 ret_from_fork+0x514/0xb70
 ret_from_fork_asm+0x1a/0x30
 </TASK>
Kernel Offset: disabled
Rebooting in 86400 seconds..


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.

