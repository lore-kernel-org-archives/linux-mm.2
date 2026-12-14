Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BF57606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bug08enB
Received: by kanga.kvack.org (Postfix)
	id 62CC46B05B3; Mon, 14 Dec 2026 13:39:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5DE6B6B05B6; Mon, 14 Dec 2026 13:39:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F4506B05B8; Mon, 14 Dec 2026 13:39:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CF0776B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:38:59 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 271B8A043E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:38:59 +0000 (UTC)
X-FDA: 85543450398.01.038EEF1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 4C50A1C0009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:38:57 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bug08enB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273537;
	b=gd29tdpYZZJpNWtK85/2QmkfjjGxp7MvQj2OQmpIXCBa+Lqej44DEWrjDnMgmOqm12UEgY
	/mpkJgm6drMia2rvtjU22EOX2Lf6iwT6u3aK39nzwUkG22HYaRAqfG+B0xV2ESJNcXS5QT
	Vy446Fhzsw7z/rIK2D01WR6sEJlrDzk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273537;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=U6T5d5WegADc8pcoV1EsM3531d0yE/TN1HWIiy1hX4g=;
	b=rh9S/rd+qIuCm6OtGheWEpyK1hymM3/OTmfHi1HdWSnBWm0OBvUt+/1IhuN8ET/tTrXOvb
	HELxOsH+jG/TxkEAy0wmxe5tPnPJxt/rIjKBwIeQunl7WCToN6ABBSAccSfIAEEj2RtvKg
	n+dZVqi00/+yOweYqZMAIbhTIN20hHc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Bug08enB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ADBE760E15;
	Mon, 14 Dec 2026 18:38:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821B01F00936;
	Mon, 14 Dec 2026 18:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273536;
	bh=U6T5d5WegADc8pcoV1EsM3531d0yE/TN1HWIiy1hX4g=;
	h=From:Subject:Date:To:Cc;
	b=Bug08enBIDnNfS/7NUFZ+gIBLKJ0d0RgM7x9vU6RGUEIjf1zW2sYBu1n0oFXVle0F
	 qI1D8EvkEokalJhVaQmeOSZB6ma5EBs4nhbqNIg2ZaADv9cNtOy0fRQuHYw3gqf0zj
	 Yg/fohlDeFAUgQzd6CisCRkCliWald7Q6j54STe5/9N32pll1Kzr51z995zMRojF8J
	 uRGALzcYDaFPNimNw8ogdSttqBWxrqSo4+DeBYZRvJs6D/Ak0u6S3NjBWhul7dXls0
	 Zs5G6a60PVah6V7JMLSB99bIiHhVq8TqMHPasb+v19p3ThvBQ/9AP3RqOTV6DTDq69
	 QS0PvrdH+GsiQ==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Date: Mon, 14 Dec 2026 19:38:13 +0100
Message-Id: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y3MwQrCMBAE0F8pe3ZDE0XBq+AH9Coeks3WxpakJ
 K0Kpf9uoj3OMPMWSBwdJzhXC0R+ueSCz0HuKqBO+wejszmDqtVRKnnAd4g9DoF6yyP60Op5mHB
 vTopMTVYqA/k6Rm7d58feoLle4P4v02yeTFMBy8zoxGii9tSVqtBio8VGi7KBdf0CBHb42KkAA
 AA=
X-Change-ID: 20261214-work-lockdep-nofault-3b72cb0cd12b
To: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
 linux-fsdevel@vger.kernel.org
Cc: Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
 x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 bpf@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5552; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lISwbvhQm8vVw0E+vDFLSSehofV9MYEV6X/S0yJgIcg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIDeoXROGg2fW7e1OUojRVP/6A9L2jzbVDHX5o
 nP2tc8LD7uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayA3qAAKCRCOsFbVPuyx
 LUVoEACTCzMuU+TSs5Vmnj0eOxaRZRUTX9m0NEznDJwV8r/89Qheqtbx4EKxhEvRpjl53L59DIN
 MDQgDOSHRiN2x3ZfJrkrhNt3SGPOm6559EH7nenGbj0F5RqqEzrDWJXCvacWywE9eNeV/vFECcz
 Z96zySDgB8gU1+RhSO/IhHD2Yj/N8qLkr6AktHJsw++TQy1zv3vAU+g5CPKKdUcR9VOJuUUPOBf
 Nvi30ckF+an7Q4s7tk/fzBHqMq7CeSCCd7btoQaD/ZYPc7jTetcof2w67sDpL6IP16+JkftGMmF
 fTpO6fz94QUYbHWv6akFu1AI8sY4TQpq6Fkes0oRFWzQQ1fTsAhvEP9RmE52+n/+iiPm3XoPVa0
 s/KSVYLwquUaPgG1zR7F6jd7u/AQj2EZxv76wo0EZZxMPEXs1lAVVHyX95xHabVG4sAXgwfwQbS
 GQSTYfOUqX9bgnWaisQCKgLuebO+vt4CeDi6h0CRSUmf3zO6WtxapO3z02rCKn+DKHyPeDZfJIZ
 5jDio+0oMC9KhtsFNZwvMllImtxVRRl5x+GRxwpH9Vo4GJu5wCnEuX11WoVKEKwynp3El9BqSk4
 ytFm/SWVIR0lRUH/Hist1tr2iNGeIki+PdGClKfgoKC7dEZK60XmAT+rouaiOSTbj2Ish6bptOX
 280eAvbRqJYRY9w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xud3exqktuceohpwmtaofsuccsgxmmix
X-Rspamd-Queue-Id: 4C50A1C0009
X-HE-Tag: 1797273537-949174
X-HE-Meta: U2FsdGVkX1+AAKxImckRy+gXXtmdBlzWsyJomXpMovyXjF73Bg04MdxzzZJ0zNH4wbie4qWYnazoyzfoSs65J1zRI286HAgv8kgat62unkCd98g9cYIng/Vb707oz2TMyja89o4p+MvqjjdMrCYL1JVpd+xVWSe+aUnRd89cN+uOBVc8TLPjNFq+xahCcbZWjwUtRhtA60yNhPxGYhBxckIzELe2zAa9JDDG0MgIRt3wbeezTR+dl9LnugiVetLeZf+8UbsTG0Y0IOAp/NQPAptpfDnAMBAFxldcvD0cH5NDniFg0gYDyCwXIA77YJxd+NNcay5Vf4GcwkckDnGu8ZCmxWft1Iafv5pry53XnPsd8UO0EfeXJNaMhfQOUHOkamiKs+UO4pyc+IsCoelAQ2jOxvdbw5217aB7hNhIeE9NdGXXougOMXfBa6cLq7QaHecaWZOsDer6dsQXEQ9Mo9QedAFIextKNwUcKirp/KyLFvA966IJM/PuiadfoZ1t4gs5ZjKZk8Cv0QsfBU1bXZ1kfUpOeD+nx5SEtWlp/PMKqNifuF5Bma3+kiLj9wptmd+iXh/zR1LRlB0BU9J0wY7y3S3VBrHdZk5/xSW0lj8w44ktOMcXnpNbm3wZHB3wz+sKFmY9bfTD/PHZfX7lLKx30wrO2BRXenM7OasJLFiiLaiBDIm/PRMlE64GQ/vDM1augIvSkZXut6BPE+VLRVW1UMkuECjVs4Z7KXemI54eGznPbYYHHGi1uFHSq0vhO021/YXJBLlAiVRq/eKE1i7JQpsbQFpeQmIpCDe1B6ZWc/yeWBq+Llup6wKFcq6aqTnjDLdjHs3qe9u9W0KOeydcM+Ab+cU/X0naHur2Jq1D8HaGwAYExfbWBwaaz8kc0ISyCniqcZLDwRuEPP510qZ7qEapF0yvG7+cmRKDQ/lIXVmLudBGjiclrvgyam7Ssbyg+8zbPUSe/+5Xcni
 iOxEWQB9
 Hr2I4p4vPRtohMYiHwUumDjHAnYFQztX7EDh747bowOHilZfubxmkYkzR+wJ0LchmMwKGm0kCqZx14ONrfCeW02ipan9InzL3D9zmIMtkufC5A8/bCIvbfCNmtcDgXCZaycjyDprYdua4Cd0HsTfQzGCGkrw1Dmin4HEsxyS4Lb1oXks7xPLEzbnuenAQHPDmI5G/NAKa3qyBkXEZLVnd8O1ElbABEY4VJIxXjdWtdZShzsdoYDtwPZRY/KETVlBeNS08fYZEZPNmtCUhzky077EbVX3gILLrODg3yxjjwJqiN8OiBJA/8FJ8pNkoDEFMlbhYmGHRJlFsPeH8nf9PlR/KKPpOxf+DlXQR7M//+oONj5w2s3HTPLbV806+AHmEWaPyMnwUBTS61lrW8JJE6Eg5vsZNVAXF33h5pEt0trOhyOdmfHl5gC49l21rUclhc03KoVPKEMIyahqjVdviGSapMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey,

I'm not attached to how we solve this. This was the most obvious
approach to me but I'm not a lockdep expert. So guidance welcome.

A page fault on user memory can take arbitrary amounts of time. If the
memory is backed by a FUSE filesystem or registered with userfaultfd the
fault only returns when userspace wants it to. A dead NFS server does
the same. A lock that's held across such a fault is held just as long
and everyone who needs it is blocked.

We've fixed the same bug over and over by moving the copy outside of
the lock:

- commit 5820f140edef ("userns: move user access out of the mutex")
- commit 0da74120c534 ("selinux: move user accesses in selinuxfs out of
  locked regions")
- commit a3fdd924d88c ("net/smc: fix sleep-inside-lock in
  __smc_setsockopt() causing local DoS")

The list really goes on. vfs-7.5.procfs and the recent getdents series
deal with the same bug class.

Currently we have to go and remember which locks must never be held
across a page fault and nothing notices when we don't. So let's teach
lockdep about it.

I want to mark a bunch of locks that way that simply should never ever
be taken across page faults. And we have seen that bug over and over.
I want to add infrastructure to start enforcing this. For the VFS it is
especially crucial but there's other kernel consumers as well.

might_fault() already takes mmap_lock for lockdep and the wait types
make sure that a mutex isn't taken under a spinlock. So add a wait type
for page faults above LD_WAIT_SLEEP. Taking mmap_lock needs it and
sleeping locks still allow it while they're held. A lock that's marked
with lockdep_set_nofault() doesn't:

	mutex_init(&foo->lock);
	lockdep_set_nofault(&foo->lock);

Other sleeping locks can still be taken while it's held. But if
mmap_lock is taken or might_fault() is called lockdep reports an
invalid wait context:

	[ BUG: Invalid wait context ]
	foo/123 is trying to lock:
	(&mm->mmap_lock){++++}-{5:5}, at: __might_fault+0x3f/0x90
	locks held by foo/123: 1
	 #0: (&foo->lock){+.+.}-{4:4}, at: foo_write+0x42/0x100

Lockdep doesn't see all page faults though:

(1) The unsafe user access helpers don't call might_fault() on x86,
    arm64 and riscv. So user accesses between user_access_begin() and
    user_access_end() are invisible to lockdep. powerpc already does
    this. Do the same everywhere else.

(2) A page fault in kernel mode takes mmap_lock with
    mmap_read_trylock() and lockdep skips its checks for that. So call
    might_lock_read() first.

Both are compiled out unless PROVE_LOCKING or DEBUG_ATOMIC_SLEEP is
set.

This also marks namespace_sem. It's a single lock for the whole system.
Every mount operation takes it and so does anything that walks the
mount tree: mount(), umount(), move_mount(), pivot_root(),
unshare(CLONE_NEWNS), statmount(), listmount() and /proc/<pid>/mount*.
A page fault while it's held would block all of them. statmount() and
listmount() copy to userspace after they dropped it (cf. commit
cb54ef4f050e ("fs: don't copy to userspace under namespace semaphore"))
and seq_read_iter() copies after ->stop(). So let lockdep enforce that.

I'd like to mark exec_update_lock next. We really shouldn't take any
page fault while holding it. exec takes it for writing while it
switches the mm and the credentials. Most of /proc/<pid>/,
perf_event_open(), kcmp(), pidfd_getfd(), process_vm_readv() and
friends take it for reading. A page fault while it's held stalls exec
of that process and, once exec waits for it, everyone who looks at the
process. It was added in the first place because cred_guard_mutex was
held over waits for userspace, page faults included (cf. commit
eea9673250db ("exec: Add exec_update_mutex to replace
cred_guard_mutex")).

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (10):
      uaccess: add might_fault() to user_access_begin()
      x86/uaccess: add might_fault() to user_access_begin()
      arm64: uaccess: add might_fault() to user_access_begin()
      riscv/uaccess: add might_fault() to user_access_begin()
      mm: tell lockdep about page faults in kernel mode
      lockdep: add a wait type for page faults
      lockdep: add lockdep_set_nofault()
      mm: give mmap_lock the page fault wait type
      lockdep/selftests: test the page fault wait type
      namespace: don't allow page faults under namespace_sem

 arch/arm64/include/asm/uaccess.h  |   1 +
 arch/riscv/include/asm/uaccess.h  |   1 +
 arch/x86/include/asm/uaccess.h    |   1 +
 arch/x86/include/asm/uaccess_64.h |   1 +
 fs/namespace.c                    |   2 +
 include/linux/lockdep.h           |  33 ++++++++
 include/linux/lockdep_types.h     |   1 +
 include/linux/mutex.h             |   3 +-
 include/linux/rtmutex.h           |   3 +-
 include/linux/rwsem.h             |   3 +-
 include/linux/uaccess.h           |   9 ++-
 include/linux/ww_mutex.h          |   5 +-
 kernel/fork.c                     |   2 +
 kernel/locking/lockdep.c          |  32 ++++++++
 kernel/locking/mutex.c            |   3 +-
 kernel/locking/rtmutex_api.c      |   6 +-
 kernel/locking/rwsem.c            |   6 +-
 lib/locking-selftest.c            | 162 ++++++++++++++++++++++++++++++++++++++
 mm/mmap_lock.c                    |   4 +
 19 files changed, 267 insertions(+), 11 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261214-work-lockdep-nofault-3b72cb0cd12b


