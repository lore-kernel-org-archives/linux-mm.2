Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A01C606A6A8
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8RoUsXm
Received: by kanga.kvack.org (Postfix)
	id 63C386B00EF; Mon,  7 Dec 2026 18:03:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6141D6B05B0; Mon,  7 Dec 2026 18:03:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5533E6B05B1; Mon,  7 Dec 2026 18:03:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2E77B6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:03:14 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 964FA1C4609
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:03:13 +0000 (UTC)
X-FDA: 85518714666.20.611C83D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id DEDC7C001D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:03:11 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R8RoUsXm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796684592;
	b=zecxe0dUWfQPOX8ca60fv/bYWX4bfWUIddkAU09HD3gH818BnLriUfL7e/x13kk4QrzimP
	3MMVbUVJVJzf5ul4fdQYnf9ksjyhTdEltI8MX+7HWNYTdXp462hv0q4edXm3a5TxDwyMK8
	OIJ9nwxP/erDW99MtNrvs2zl9nod0P4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796684592;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h6f1ZNxnXZpnsZ25DxRm7hj+1FNbLPTHGe3/06pY7FI=;
	b=V25PLWyHzHpRy8634ZhkASgIhHskhgaBNbJA5Tbjbdn3GEdNGanAJyomlxg8ciosI6Oemi
	rt3X8NW59591hT6fn0moq1SrgG5bTkOWFVT7Vr931aqKehXXpjmBqQPHVqlpLR0DqsnLgG
	L6eaHDBYIRSqnKBCRytLcJVYV6+id1A=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R8RoUsXm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1C821455F9;
	Mon,  7 Dec 2026 23:03:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781731F00A15;
	Mon,  7 Dec 2026 23:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684591;
	bh=h6f1ZNxnXZpnsZ25DxRm7hj+1FNbLPTHGe3/06pY7FI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R8RoUsXmku4NzhxnV3oU9ZTJJolz5+jAWKN3BGN+LYX0kI7dzButRPQFShZIg6n4m
	 ThvLbLzurpaHcdBKAw78ZMyjxUrlL/eR3xnT6JD+VygMlkbABkZLywHk9hJbHO+/JJ
	 JaD9jjb67rRFK089jTXkJpneel6iAjHTM8r+exnrJpJYjMjkdfvaVMPkbK9fHvflut
	 Cy63xgAVSd8/4bOiUyG7zLIOtRuQVK+FhW52hbPVERy0OkjV+0vg7ZPIDe1+iIPfVn
	 upvBNnxob/UooTYZGQBOJzRgVullI8romku/89lrYqKMXF+tF+RtgrcCu999VgAeYY
	 v495DM7kZd8CQ==
Message-ID: <sashiko-outbox-255349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 09/21] selftests/exec: test exec with a shared
 signal table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-9-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-9-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:03:10 +0000
X-Stat-Signature: utq14zigcus7c8aesxxzybdqbrqyddcu
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DEDC7C001D
X-Rspamd-Server: rspam07
X-HE-Tag: 1796684591-644056
X-HE-Meta: U2FsdGVkX19lln9lwbW3JbcdRJz0XkNLgiR/6qCX0hclYFI0MDz9cYcxoeaQ3BZGMu5juZZzAV+xrb5PmW2K3OjQbcXtXfCqNEsshX75XaRCfkrsQ2P0qJZkLvlqYgtiNyvek10/4Om6DvbFrXsFzyGUC1QdPGF+LXARAwqnVGnqLb1Y7osl/uaAlJABn4VvY9EtsPAOnYkreLOXXfY1EtGIVEwj/NbAa6RU91EXFRkMqKXLjzbpRaLerq5074O5b4QBumQgxNg3GlTVddpbWiUhOUBbR+VYDbWGuGO/USZziFJdWW7h8uiOyaN6TxYjMHRoidKncSGvgwsfhXR/Z0RFMaNlbUlS0ZWRsXowGRDNYv4koxmV7E/w0kufXgRq0KtkM1Pk9Ho4hvOiB07Dc2LCHM3zB1OlqQFy9LvnHEf3g6nIKYI3keLvXRcLBFXj4BJT25ypWeuHvyA0ZHKP4pOzqcsDEpuB8HFUKBZIp1I7trqi5P0ThL1EnHhqhmw61qiwh85xYgnZukZv4QUfL3GjsgW4xxpJuarThZHhKBX+3Qd5N96oE6s3/bIoUrVDNmfsgZAhj3IyDQFUT2+vBXKSncR2yvWzdhg7w9kJ3ZqzN5dXPok47ttkCfNttzf5HLIr5wmNUT6Ayr5g9eER8ohB/MN041FGuF2BH6y3nF/kwDcQQ6jEVByrCUZ19lRg3Gg53gcxikFF4EbvAVzCag/aKrwMcD263FjjmDBJq7LWjI6v4vJWuhiiXIh7AcDKrC0P/47PivqSSVMhKXmNh9Hq7suKdQaxIWDg493kmHQaKjOJTKZ3bVXV5MKtXFvA4gGyon7bacxS5CZohlSq8ZgeAguXuWOc0VCAjRgFbDgAFFNAHPqx/QPARXPEH4w2Fz1lEWyK3bY9QEWKSmrmK8N9TqxTWfqydyrKFLGeaGhYSEmLuoCgyD6o1GvR+JPcuau1xC3zl1ztN+FN9wd
 d5GTnO50
 LZkvuAGAaJryRtW1Glz169FdSslN9eC0R0TAjJP9gtID12LJgSm3ndL7aidQk/89MyIyiJPiAnPtW2hItVtzT4oMfv3KY7DjhdkNPpFjYlxPi+CAv/S7jwRFxkjKYsBXXlql2gO12sxMkg5UKfh8fQf5bsJhmwwwCuHV3MGKJukKtvqJgqGFwhbaN08oJWU//EwreDF/2rhyRdlxdz185LB14aEWenYIs5tqH+373Pm9wS5TxeTl7+NBLTTwJP5d9glL+p1p/ZuvD5ZE9OQUCDSEX+6U9UOtn5hpD+8EFfEhNLfVgdX2UtasUHDVXr1MKVVk/Hszb00c64hFEK6WeFwzt7D5gMedza1Gx55BqzXB2xrTBdWp2YYE4Bwz0/bYK5TOnQdJITzuqxt/7y9QL6Kdstwyo866KJ8uEoSeJ8BLUoIbMYaMTePhujYw6NA3v/bhEP3PNbi6kydoy/+Dwc/yNpTpIexaRr+cjXoSGtxo1UzuD3d52uMrVLhACvj4R/Nces0zPdC5QPmkd3cDZpA6GWP/mCOURpqJjoWoxfzXMCUggXNmQXGW0c944aCprogo2ggxHZKcb1l0bX7tRfzAyueEYwkCIu3zhqfRUcnDg+PoY6ASR+iqbYMczPHcbv2cpW6iVTwTZotbJEa3cxEcTT6yQ96NMGvklul0DjSWISJwzd0bXiYjpZYPEQeTCw/NhCwPakPhUz0hrzs2XYmloQ7ww01bnEqJM37mYIWS2Gre3orUGUMdA5+Yj3Em3kjHqwKYQ8CCS6L5sv+KMVsA8dureLxWVcdQnA27fxlyYdQGkTr7vUCoTqVFfWKaL0aPQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/exec: missing linux/mman.h include for
  MADV_POPULATE_READ
- [Low] selftests/exec: unconditional 1 GiB mmap() assert fails on
  32-bit VA splits
- [Low] selftests/exec: shared-TLS concurrent libc calls in
  exec_unshares_sighand()
- [Low] selftests/exec: passing sched_getcpu() directly to CPU_SET()
  macro
--

commit 666740019012be852d02a6f0cd4fbe6938a98066
Author: Christian Brauner <brauner@kernel.org>

selftests/exec: test exec with a shared signal table

This commit adds the unshare-sighand selftest under
tools/testing/selftests/exec/ to verify that exec gives a task created
with CLONE_SIGHAND (and without CLONE_THREAD) a private signal handler
table before resetting dispositions or waking a vfork() parent.

> diff --git a/tools/testing/selftests/exec/unshare-sighand.c b/tools/testi=
ng/selftests/exec/unshare-sighand.c
> new file mode 100644
> index 0000000000000..425b46d4d5c9c
> --- /dev/null
> +++ b/tools/testing/selftests/exec/unshare-sighand.c
> @@ -0,0 +1,236 @@

[ ... ]

> +static int sharer(void *arg)
> +{
> +	/* The parent only gets to see this if the table really is shared. */
> +	if (!set_disposition(SHARER_SIGNAL, handler))
> +		execl("/proc/self/exe", "unshare-sighand", EXECED_ARG,
> +		      (char *)NULL);
> +	_exit(EXIT_NO_EXEC);
> +}
> +
> +TEST(exec_unshares_sighand)
> +{
> +	char *stack;
> +	int status;
> +	pid_t pid;
> +
> +	ASSERT_EQ(setup_dispositions(), 0);
> +
> +	stack =3D mmap(NULL, STACK_SIZE, PROT_READ | PROT_WRITE,
> +		     MAP_PRIVATE | MAP_ANONYMOUS | MAP_STACK, -1, 0);
> +	ASSERT_NE(stack, MAP_FAILED);
> +
> +	pid =3D clone(sharer, stack + STACK_SIZE,
> +		    CLONE_VM | CLONE_SIGHAND | SIGCHLD, NULL);
> +	ASSERT_GT(pid, 0);
> +	ASSERT_EQ(waitpid(pid, &status, 0), pid);

[Severity: Low]
Can parent and child race on shared TLS here when making concurrent libc
calls?

clone() passes CLONE_VM without CLONE_VFORK or CLONE_SETTLS, so both
tasks run concurrently with the same TLS pointer (THREAD_SELF and errno).
Because this is the first test in the forked harness process, neither
waitpid() nor execl() has been resolved yet, and the Makefile links
dynamically with -lpthread without -Wl,-z,now.  Under lazy PLT binding,
both tasks can enter the dynamic linker at the same time with the same
THREAD_SELF, defeating recursive mutex checks (such as dl_load_lock on
older glibc) and crashing or hanging the test.

Using raw syscalls in sharer() would avoid concurrent libc calls over
shared TLS.

[ ... ]

> +	/* One page table entry per page, all of them the zero page. */
> +	writer.map =3D mmap(NULL, WRITER_SIZE, PROT_READ,
> +			  MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
> +	ASSERT_NE(writer.map, MAP_FAILED);

[Severity: Low]
Will this unconditional 1 GiB mmap() assert fail on 32-bit kernels with
CONFIG_VMSPLIT_1G?

WRITER_SIZE is hardcoded to 1UL << 30, which cannot fit in a 1 GiB user
virtual address space alongside the binary, libraries, and stack.  Since
the mmap_writer thread is only a best-effort helper to widen the race
window, falling back to a smaller mapping or skipping the writer thread
on MAP_FAILED would avoid spurious test failures.

> +	madvise(writer.map, WRITER_SIZE, MADV_NOHUGEPAGE);
> +	madvise(writer.map, WRITER_SIZE, MADV_POPULATE_READ);

[Severity: Medium]
Will this fail to compile on older C libraries without linux/mman.h?

This file only includes sys/mman.h, which does not define
MADV_POPULATE_READ on glibc < 2.35 or musl < 1.2.3.  The exec selftest
Makefile already passes $(KHDR_INCLUDES) in CFLAGS, so including
linux/mman.h makes the UAPI definition available.

[ ... ]

> +	CPU_ZERO(&cpu);
> +	CPU_SET(sched_getcpu(), &cpu);
> +	if (!sched_setaffinity(0, sizeof(cpu), &cpu))
> +		sched_setscheduler(0, SCHED_FIFO | SCHED_RESET_ON_FORK, &param);

[Severity: Low]
Can passing sched_getcpu() directly into CPU_SET() misbehave when the
macro evaluates its argument more than once?

Per CPU_SET(3), CPU_SET() may evaluate its cpu argument multiple times;
musl libc evaluates it three times (for the bounds check, word index,
and bit shift).  Because the thread is not yet pinned here, migrating
between evaluations can set the wrong CPU bit or, on systems with more
than 1024 CPUs, write past cpu on the stack.

Storing the result of sched_getcpu() in a local variable and checking
that it is in [0, CPU_SETSIZE) before calling CPU_SET() avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D9

