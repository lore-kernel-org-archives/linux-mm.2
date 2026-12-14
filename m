Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1230E606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7y8+xNd
Received: by kanga.kvack.org (Postfix)
	id DC7966B05B4; Mon, 14 Dec 2026 13:53:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D9E786B05B9; Mon, 14 Dec 2026 13:53:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB7A16B05BA; Mon, 14 Dec 2026 13:53:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9B8776B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:53:31 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2A0E1140471
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:53:31 +0000 (UTC)
X-FDA: 85543487022.17.6AEC18C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 82C514000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:53:29 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O7y8+xNd;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797274409;
	b=m4q47+6yxoOPkKAByC3WwAo5R1/8adutr7rJ/iDRGWYwVlB8z/y4TwF8BFty1fQ8bRMUCI
	aXH0fRSD6fOUs1qnZklKKnc4C/jlyGZc9Z0hXYyaq3VDmjOocXaC9JEeeuM8RY5Is2sEaA
	/10Exf6kHt5suCDqgKPyYnyMunpfMoM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274409;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lWJLrOWVt58Zk1YnM7pbjCQLfR2G2synnUiMksb4dlw=;
	b=b6CWmojlSB7ocjfHlyFmdGkfBrGTdKP2vN2wadqnRoLTF+e3iHNlPYJEUYWa8OBac/rgqR
	Jda0mdBt5Tj7ngv8vDWSk5Yg/co1Ryv+C+8TtQLybrsKG1tp06b/pWB1F2VyRr+rMA8UPz
	3kmDVWmWe+xy+3DVvZqLQ49mbcyV1Ig=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O7y8+xNd;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4AB8460261;
	Mon, 14 Dec 2026 18:53:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6C61F00936;
	Mon, 14 Dec 2026 18:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274408;
	bh=lWJLrOWVt58Zk1YnM7pbjCQLfR2G2synnUiMksb4dlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O7y8+xNdwJeKksJNh3x3JkwjMNM4ep9YcCox6VQj9YakxRQKqRjF3urubxcnBntrL
	 Dl6m+44JLB2LXvllBDdRwTv2oesf32jrMRTHsGJPa+V1el62IukSugINLiiOdmW6XT
	 trV6mujTaz83GwACaGbpUoPS6fjrneCTWj8soX6fsxsCgOVV8PX/WNr9xuEZ923QMz
	 WNB6QDtFOlPEITmVTGOd1IDvMw7P0EYuvE8w11ek9E5blZB/ygq212yx3bd7v57skN
	 G66zZt+AYCAPGcDoYVhDrFAt/pEtGpt+3MxvNfD78i+2ojyKO/4lpDJLpd1kz/fzXl
	 Mlz8fHM5Dxf0Q==
Message-ID: <sashiko-outbox-269309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 07/10] lockdep: add lockdep_set_nofault()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Jan
 Kara" <jack@suse.cz>
Cc: "Josef Bacik" <josef@toxicpanda.com>, "Chris Mason" <mason@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, x86@kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, "Linus Torvalds" <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261214-work-lockdep-nofault-v1-7-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-7-0c9180dc78a5@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:53:26 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 82C514000D
X-Rspam-User:
X-Stat-Signature: 6oh6wc8tt9fspjmnuhq8hisfpm16mx67
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797274409-587265
X-HE-Meta: U2FsdGVkX1/ykDkKY2AGQv51J2pA5lWCr3geHAkVCx8bmfI7KdSsM7vNM6Sw9F+R/8LJkk+WKCBmRkbj6kTo9wqdxxkl7sLbt8wOm/8qtimsloqMLBBPHmkoijShChA188AvJGAR2RHeRHIVr8e2R9NCM13RflNd3PP8YWk8dRyvr6Q/Hajtg0MyNhI4tdYB6oQWMNQTe/n6VhG9FrKwsh1mN5DXcfxCMX9dlfuNooFsmOdh4bLI5VXQcznkr4VYLmI34k80GyS3LBklrCeeOZ9t8UEVii34fFwqylNoxfCjvWdLAv8PYWd3eAFdwE3t2pKipLtoGGD5dSYnfpCiA/lWWh6JUTQoNuk5Vt0No96J11D8mLbaBcuEG7ZqkqHzM8AYoswJvrh4aHMzI1efyeffq8iXGXQ1z4/x7bOe1pAVaVLnVPgrLYCihq4mmSR7m+f2kuePvbSa1gg4emA1uxKlB4BxbHn7US+psaBAYXTinkSEoqk+K1eu+tRuq9dlfJ7xEgbrivSs1meNvE19faKSR/j3D2TOOuhxgCgdg4Ydf2raaqIkeK1qt3nWOtMPIVQb3eFco1smMJv93h9Ma6Y8lLZ/A7GmRqDsucPiy9bxhI72Y/xxEwjOXBwf08iHo9UqsV9vHl5xdyjmNlPu6IwbQLa3m5FrvOiFrOm90nY7UjVS+RVb56gQ0FdDtJxFZySI7nrjdNe9+IBPN5YkGqqY14g9kN+knbODKw7l95gI1Kz59Ms/TagBr1buc1rM9TuYdc+i/AgBQR3zFzvteBq3qbxMlaKKJdDwALq4rkmgpM7I0lj4B+IGiwi/2E6oSkv6w584s2nupdtYwbHaonGrrNOKXQ35YSByx5ONzbBuVjIFksqR8z9uBFD2/J3fMC4LZZuOLZET/MZs1WFoYc1xUbs+vAlgZpG5N0f6lQ5HWqI73LqACEUfy332icSTEcL+8NaSVrh5ayCva06
 E8B8jh81
 fIe1vtny6f2HNAmpsS6ijZiR/QGQSIwjNojcR9cliBj7wlk6DJL4g8G3X50ZAOKq3D7xi6aB+oIHrRRcY8rxeQqU/GB7R6RIO42Yonlt0oPEmZTU6zNhrcIK+CCa87gH4g9g/kB8+9kbmG0nhqNhZ/AnGnTAswezGjrLbOgeCixmZmahuDa8tk2EUDg4EXlTkvueCTDndZ1Et2DBgqn/YtlQUfezscCo+Eh5iCS/RlZ865TCQSQMneLQNLrMAarUWCp7td0CJSfaJ2aoiAkJ8Ab4yWQh/HaqHTFMb1Nlm7zI2rOHfqJApwiquWuHykPx2E1P+8aXNt/Niik19FbR4QRC3ysyhA03mrL02TgQOq9zgrXHpXeGqcdrWYDEsx3cezLaMdq+DrmNztSO7IDiK1p0QTq/g40IL7C6Ip/2u0LjLpe/U6dt95Xnfgj2d5VG6FU/MnJaIepX63nHbrB1cMrYLl33P+mhiQgqcKMtPqCbrcI01ssLar+p0Lk4dDK4/dGeh49WFW2EDkNS/JtgAECjKFslcAl+H41/XYDU0J7RmPnKNc035jyMBf4Qwl3pV9KJeL8lzQ0+zTtwPrbzluw5e5xRKmp4Mk+98UsI5nIkbscjn37xyh+i6xvLConvHk+4NT7j3z6a9PbzqQxRX2bjvAnupiPt5dRJ7RANhJhG3Q9h3QfgdZjGEB3QRR+Azw/o5B8s90MuEnvoXJYyhdPfFZGDOCX0E8k/+7c+8FrY5x9UgIUpUDC/vU1Um3i7ZuJqDT+QVuuWioK6pIEsZjzsBEf16OMvXouNx/KjTeZhLp6ChFYulIgCedGLiLNcBd9+S
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] lockdep: missing graph_lock() in lockdep_set_lock_nofault()
  loses wait_type
- [Low] lockdep: unmarked class wait_type writes in
  lockdep_set_lock_nofault()
- [Low] lockdep: lockdep_set_lock_nofault() dirties shared lock_class
  cacheline
--

commit 80caa41abf99e797073db3e2e97d1af356fa0d4f
Author: Christian Brauner <brauner@kernel.org>

lockdep: add lockdep_set_nofault()

This commit adds lockdep_set_wait_type() to change a lock's wait type
before first use and lockdep_set_nofault() to mark sleeping locks that
must not allow page faults while held, updating any already-registered
lock classes for the lock.

> diff --git a/kernel/locking/lockdep.c b/kernel/locking/lockdep.c
> index c3dc84a7cef26..f86768f33666a 100644
> --- a/kernel/locking/lockdep.c
> +++ b/kernel/locking/lockdep.c
> @@ -5040,6 +5040,38 @@ void lockdep_init_map_type(struct lockdep_map *loc=
k, const char *name,

[ ... ]

> +void lockdep_set_lock_nofault(struct lockdep_map *lock)
> +{
> +	unsigned long flags;
> +
> +	lockdep_set_lock_wait_type(lock, LD_WAIT_SLEEP);
> +
> +	if (unlikely(!debug_locks))
> +		return;
> +
> +	raw_local_irq_save(flags);
> +	lockdep_recursion_inc();
> +	for (int i =3D 0; i < MAX_LOCKDEP_SUBCLASSES; i++) {
> +		struct lock_class *class =3D look_up_lock_class(lock, i);

[Severity: Low]
Can this loop miss a lock class that is being registered concurrently on
another CPU?

register_lock_class() copies lock->wait_type_inner and
lock->wait_type_outer under graph_lock() before hlist_add_head_rcu()
publishes the class into classhash_table.  Because
lockdep_set_lock_nofault() walks the hash table without graph_lock(), it
can race with a concurrent registration:

CPU0                              CPU1
                                  register_lock_class()
                                    graph_lock()
                                    class->wait_type_* =3D LD_WAIT_FAULT
lockdep_set_lock_nofault()
  lockdep_set_lock_wait_type(...)
  look_up_lock_class() -> NULL
                                    hlist_add_head_rcu(...)
                                      <-- published with LD_WAIT_FAULT
                                    graph_unlock()

The newly registered class then stays at LD_WAIT_FAULT, silently defeating
page-fault wait-context validation for that lock class.  Acquiring
graph_lock() around the subclass loop, as lockdep_reset_lock_reg() does,
serializes the update against register_lock_class().

> +
> +		if (class) {
> +			class->wait_type_inner =3D LD_WAIT_SLEEP;
> +			class->wait_type_outer =3D LD_WAIT_SLEEP;
> +		}

[Severity: Low]
Are these plain writes to class->wait_type_inner and
class->wait_type_outer safe against lockless readers?

check_wait_context() and print_lock_name() read both fields locklessly
without graph_lock(), and print_lock_name() reads wait_type_inner twice.
Mutating a published struct lock_class with plain stores creates a data
race that can trigger KCSAN reports or torn output in print_lock_name().

Even with graph_lock() serializing writers, these stores need WRITE_ONCE()
paired with READ_ONCE() in check_wait_context() and print_lock_name(),
loading wait_type_inner once in print_lock_name().

[Severity: Low]
Does writing LD_WAIT_SLEEP unconditionally here dirty the shared
struct lock_class cacheline on repeated calls?

When dynamic per-object locks call mutex_init() followed by
lockdep_set_nofault(), every initialization writes to the read-mostly
struct lock_class that check_wait_context() reads on every acquisition,
causing avoidable cross-CPU cacheline bouncing.

Checking whether wait_type_inner or wait_type_outer differs from
LD_WAIT_SLEEP before writing (and before taking graph_lock()), as
mark_lock() does for usage_mask, avoids dirtying the cacheline once the
class is updated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-lockd=
ep-nofault-v1-0-0c9180dc78a5@kernel.org?part=3D7

