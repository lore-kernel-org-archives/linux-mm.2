Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E371C606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DcPLMX+0
Received: by kanga.kvack.org (Postfix)
	id 030216B05B4; Sat,  5 Dec 2026 08:12:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F23326B05B5; Sat,  5 Dec 2026 08:12:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E38986B05B6; Sat,  5 Dec 2026 08:12:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B6B5D6B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:12:47 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4829A1A061E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:12:47 +0000 (UTC)
X-FDA: 85509969174.12.60107C7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 46E211C0004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:12:45 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DcPLMX+0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796476365;
	b=yOpT34MQfc4daz4ZLxQyeqm5d5a8EVMNdDQjGMtPIky06a5hntaeGcTFdH7+X1pAmaGomu
	rrtG9iLhIdIe+OB4p+nKxhI3c+UG7wUol+WNt0x2E/o59YwnQqEeZT8Tcgcf/JOpLh5TgN
	7Hm80DffADeogS3iyyJfTXdbsqMkiww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796476365;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=APkkjFh/oorYhaTqZOdWNo35Ysq14hrzI2Y9QfS/2oY=;
	b=OUgWlA3QjcT54sWcrzscEsBEExVHPS9LblI0kpPEvu1eJQU07l+DpWkI4MG2k3gmW5J71m
	uOVfrL11Ld8oa9OwympVpLX7F7TGDHJVmip/kYqz1iDoBqvXVS9nQIFXkgYJoqUlnY0dqj
	+ZBfXJh5tjTa3gHSrol7mnvcZskAOI0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DcPLMX+0;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of mason@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=mason@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CDCE861912;
	Sat,  5 Dec 2026 13:12:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AC231F00A07;
	Sat,  5 Dec 2026 13:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796476364;
	bh=APkkjFh/oorYhaTqZOdWNo35Ysq14hrzI2Y9QfS/2oY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=DcPLMX+0seUCj9V1Oa7MGlK7JR4kapRminzDU/Exw3xrX1keiu/pp1JcuqB1if7dD
	 CDVL+2LEIwzfKzq0qA+LFZgIPdqL50bnbalEuqqk8w/ldW2TVllbM4xxZ1DBxRb5ga
	 ICXdc8xlk/NUtC1xibDRzXs0/efTWoaMHolmsiO31KQl32OpggVOEdrkS9WI5zGbtd
	 CMXvPWGheL7TzzJ/nvCoJ7KCInFH2Z0xo23VckT5LZxhaIlyGT5lQxvVPvZ1vqU+B4
	 f7JcS8/FgeApVjsa/3hyxTpH4T7q8kvo8cwwU1QyQ424qRva1EWWH2qdUWacVf71/a
	 nkoT9WaHcoomQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 8D0AD780043;
	Sat,  5 Dec 2026 08:12:42 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 08:12:42 -0500
X-ME-Sender: <xms:yg0Ua1IjE5fJvM7y2mcpXIw6TP46Yhl1c4b61MIipnLc6XG64MFrNQ>
    <xme:yg0Ua7-JCAzLG0W6RAy_2v7Lm-mlBk8ESmEFMloSG4Vm3kXyCDVKoyy_qF4oG_gFd
    LOSjgPhDPrkmMHo1HJpF7DxmN2VoraRzrqj-yUciZVnvyOVhnfuci_h>
X-ME-Proxy-Cause: dmFkZTGFXPEuTh8OfzYWlpgNU666EqVdWej0dwx/sai8uj8Y5yvDTR3eEPjOvYWwiYOsQU
    +0EfldFR/VqbU4vitKwXiHflJUtl2OqgS17NDIMSoGbdyCoWe0bDU8/M2+bAA9kAojSH30
    IBUFTNIzoUWUVra8LMr6cGXlcXnfQvyKiLcbC4E9NEaZuFgUcPLWpRHZ4dPcnyY2zy8tAm
    vU4elHb3IHeP3Wddg0hxkcFAScvVDMsUAhqqNNYI2jHD5hJeym+fDjyYGCJvOmqHuRbgaC
    EyCxWxoapG62XCTbDEAke6AxZVgmFjoilrvoShF5lNFwNzCcf2AoNQ5C/aiTF0Iir+yQF3
    5dDRvVh2wE4O62NAvhP9NdCWYNN9vOQGtj8I4wPw89VrqqCDzsf36UwYamaHEeDFwMF3MX
    oa6JnF2OS/Q9StkM1yH+rBt39Cgtax7xraG6VSVl+Csyeth0LI5lYUole3WB/+F185dSfo
    OMFPoM0hO60/JEUm44okLC+ALgSGRTxFMP0enzAO0+wFJIQa8CrXmyEpCXWg8z00FaWYui
    ml04gHjxXxmLkDNuY9hTbugdqL29UFSnj1o7QOMfcYKybri/HU5MaI+Rcn/2cTLS4GmEdD
    itLT8f0IswJcwMlY+DHQ+FRZRH2KYdCeV3mVpuM8n2Guq/g2Q+JH0vzsEnVg
X-ME-Proxy: <xmx:yg0Ua0sBlgkwjxmpj3a0TRLWhlzbMRdA4RBwiH-Fzirpef_fqqOapA>
    <xmx:yg0Ua6ReP2xREqpBg_UfXuhxetx96AXmHw1VH_Jj2zcLkRbZr3meFA>
    <xmx:yg0Ua2teB39i6cqs02bgtlMgQPrHz8p47CG5KkdFlRGcFfCwcl6Ehg>
    <xmx:yg0UawyLDlR95dJCNAHcT8yjEs2OhJD8e7ZfqTYkk4QnnXyr9QZEbw>
    <xmx:yg0Ua93z-847LI8Xm6gNUowErqCZjA31t2ebIn-AO_-M3u1BxR8pmX6T>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 5CFDBF60088; Sat,  5 Dec 2026 08:12:42 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AuvvtD4j5FdZ
Date: Sat, 05 Dec 2026 08:12:22 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, sched-ext@lists.linux.dev,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 mason@kernel.org
Message-Id: <20261204233428.14861-4-mason@kernel.org>
In-Reply-To: <20261204233428.14861-1-mason@kernel.org>
References: <20261204233428.14861-1-mason@kernel.org>
Subject: [PATCH v2 3/8] exit: reset a released task's parent and leader
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ujuug4uzoqoixd3yisupdmsk98dyiafy
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 46E211C0004
X-HE-Tag: 1796476365-487507
X-HE-Meta: U2FsdGVkX1/297Luwzakeh9bnHQohBsyQrpNSLBSAZ6FXo7ueHHu38yVUpsKYoPV/QlMEdA7i+6rBNKVs9T8/oUVd8uM4Ve4oqVE9Stt55eFC0Yt+HHYChcRwiLua62pyMm+3OQoeGSPvNm4ueXCziw1eN4hTLrHaXRrtjoodagBjPgWb3DomhC1ytnZef/oQahN70zQeAk9o4tXyNSZJrzrUfFDX9TCZNyl0PV1EIuL3popmQROwTsaXS+nfvFM7Gh/LS9XkYY328cEoda6LwlssArRyHWoduOSpYW9iVu9V2TzaxV7ZEl9jRHDnM/iHWWxUayFmv1ysfj75VyJPcU4MoyrvPjD6meG359WgbwRz2trSF2o7IGqjVIMUvB4kldssOyh2MKvv4DAVLbt7zP1dPOcwDr2jwryUQn/uVi2PeOu1SpzC+g2mWxND83Vsde96/7bkv1GxT1hfhibJ3wWxzu6xao3YwcY/ci+f2BwFLwgMkxpQQ70nfLebQFY+aKSrotE4ZoEBr3BoXSt/bk58kYkI8RUSqKjypiz7/2/V6oegjyEAm0S7oBIfCuOCYuXxdIB9OL1/S6qiuTgJYHJwNHKWt4fd9MJR+siTQK367wx5UhpPA35XEpA5Ql6rAHwFnYOebqwU3bWeCfY4+ycNWNct9PQyOnURU/QBpNjL98L8St8I6XoT9HgOlULrFr5H/DbijcgWSEl6A8M3qLlZKsdbVlfWGCqAeNtcPVIJbUstq0fem8viqDIRirrwW7XdM9RpMmfKLmBKTVg2fAgyCqmFC3WXBBZcCOyOWoPouTyivrlUXDAYQ6GLVs8svfUudxqZs8kiAvyE2ToeU79ezw9U5Thp8h+Qks6JxH19MHeHTGB3lzofiZ0EDbBrdqaeyuOB5rKRuurv7tzJN4gIiXBzIqQY2/bPXhcGeujjjHfn0pOH8Ne8MNA1qLKDoaYpMzBwoh0vq/XG3K
 sqXtZEiP
 YB0bLx9p7yOg+ShAVucpCVCMFJjlbKFQ1Bzad2T99E4qprjfSwxCyGBzdBa47zqT1TUVrC5uKqb9UjhjxCpxyVhI5vbRAqcGjuuyHPhLklQXVp4B2+zdtKh78RqPHk/miFqJcassZrx0fGKcZOHsiRVuXLN7uB0blJgIDehTHMc07oSOEYDswiiTpaw0AYm0Ow9te+TKuPKHdFG9in/39YZtBo/701RWNKSvv0dYH4TLrLakKcB39lL5n0rsuaaQsAxnJ9PsaA6EuMV+0Ey869gZOIehFQqsFY9zTcx+F3UJUkaExERfaUm7y+b0vzm6ipiuLYxT17UgJl4VdIh7pnks8G6CFdC9LyfTUcFWrH/HwAWF94vlp18SdJULEOratcUn7GO0vM21uwusB8tbkmRSOELdkbp2tvdE4uAA4+VLRQqoE6RT5dReZ7FYDdpA9PgmJ/91P4EGkq8z9qFUB2/Y1LU/aUqW5qj4FQntJlYx4KVs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

release_task() causes a use-after-free in BPF programs if a released task
outlives its parent or group leader.

real_parent, parent and group_leader are never updated after
release_task(), but BPF programs can dereference them without a
pid_alive() check:

    release_task(p)
    release_task(p->group_leader)    /* freed after a grace period */

    BPF program with a reference on p:
      p->group_leader->pid           /* use-after-free */

The fix used here is to let release_task() reset the parents to init_task
and group_leader to the task itself.

A lockless walk up the parents can now end early, at a task that is being
released. A BPF LSM program that denies something to all descendants of a
process can then miss one, and Yama can wrongly refuse a ptrace attach.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 include/linux/sched/task.h | 11 +++++++++++
 kernel/exit.c              |  1 +
 2 files changed, 12 insertions(+)

diff --git a/include/linux/sched/task.h b/include/linux/sched/task.h
index 90ed5bc3c7afe..b30a66748af2c 100644
--- a/include/linux/sched/task.h
+++ b/include/linux/sched/task.h
@@ -80,6 +80,17 @@ extern void fork_init(void);
 
 extern void release_task(struct task_struct * p);
 
+/*
+ * Nobody updates these pointers if @p isn't in the process tree, but BPF
+ * programs can still follow them. So don't leave any that can go stale.
+ */
+static inline void reset_parent_and_leader(struct task_struct *p)
+{
+	RCU_INIT_POINTER(p->real_parent, &init_task);
+	RCU_INIT_POINTER(p->parent, &init_task);
+	WRITE_ONCE(p->group_leader, p);
+}
+
 extern int copy_thread(struct task_struct *, const struct kernel_clone_args *);
 
 extern void flush_thread(void);
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804a..8a5985821e17d 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -288,6 +288,7 @@ void release_task(struct task_struct *p)
 			leader->exit_state = EXIT_DEAD;
 	}
 
+	reset_parent_and_leader(p);
 	write_unlock_irq(&tasklist_lock);
 	proc_flush_pid(thread_pid);
 	put_pid(thread_pid);


