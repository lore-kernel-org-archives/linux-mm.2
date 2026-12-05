Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 561D8606A338
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mh0KkLSx
Received: by kanga.kvack.org (Postfix)
	id 7CB136B05B7; Fri,  4 Dec 2026 23:15:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A2486B05B8; Fri,  4 Dec 2026 23:15:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B8186B05BC; Fri,  4 Dec 2026 23:15:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 474F06B05B7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:15:15 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C845F120263
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:15:14 +0000 (UTC)
X-FDA: 85508614548.15.2AA2AD9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 34C884000D
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:15:13 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mh0KkLSx;
	spf=pass (imf12.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796444113;
	b=IuxG2q+040qMNm6PDjwId9BUcKGPxExTRG433CLHyL/I89PiJGhUavk6cRo6MnI5Q1HDGp
	9FjVgX0UvJZcWCbUfe8o/DRq5xrlg2gaBS2ix3ZT36J9PLFItISwX/nMLKO2OfM08I/B17
	OUXc9M9n22kOxsVwDXz0sJ1W+9w28tw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796444113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kV04ebAqQDf492LEluEptYXGevnJM3qgftikw2Dxp5s=;
	b=mtVhvLoqTi80dIg94jQIquUdoXI6xEmKKeD814Z/xgDfcWbsvT8ABkgFoze7+S6pASGuJJ
	9htlWzz2nw4LWiRxJwD2vB8gwRZTfJJ0+OMMubhxfMJPLinUmtDK2RwisbEdoeULLvUMoW
	bqt6aBeVl7wFcuScDcOajk+LHVku8Ug=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mh0KkLSx;
	spf=pass (imf12.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A85B42A11;
	Sat,  5 Dec 2026 04:15:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1D1A1F00936;
	Sat,  5 Dec 2026 04:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796444112;
	bh=kV04ebAqQDf492LEluEptYXGevnJM3qgftikw2Dxp5s=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mh0KkLSx50vLUjK888V6Ca8V65eSp4SaCFl2NY+rrXCU3lQL49McW2osTSl4/Ntnf
	 chsU43Se6NU0w9hsMePNCeUyePFxGb/YkdUC3l2aeV0pws3qeZv0ihaGjdYFVP60sj
	 3ta75FEuEM+e9o39rRQX+rbac5LUHOPxv0LNJGMdQy+rzzgKmPSmFzXNi1FuJsQjDm
	 VeepGVCInU0kEuwQ1BHazxkgdc5X1002mFElgokmDJD/a0VkqcuJTuot0DhGUoYk2e
	 UGZ6oDyb2+TsM3M6Q7IqG5Lqz0jrmJHL5qnnOhgTg4/LwNRAg8Cb9T4mXq2MpcoCUF
	 pDcdlZ6EH0AJQ==
Content-Type: multipart/mixed; boundary="===============7297389324384848130=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <15fcad9eccb0b9759966c06ed0fa86761ee12394343897f5a94122355dbfaf90@mail.kernel.org>
In-Reply-To: <20261205033951.1811578-2-hanchuanhua802@gmail.com>
References: <20261205033951.1811578-2-hanchuanhua802@gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
From: bot+bpf-ci@kernel.org
To: hanchuanhua802@gmail.com,surenb@google.com,ljs@kernel.org,liam@infradead.org,akpm@linux-foundation.org,yonghong.song@linux.dev,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: hanchuanhua@xiaomi.com,vbabka@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,david@kernel.org,jannh@google.com,martin.lau@linux.dev,song@kernel.org,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,baohua@kernel.org,linux-mm@kvack.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:15:09 +0000 (UTC)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 34C884000D
X-Stat-Signature: e1h8owr4qhk6pb17n3eahr7ahmnwjiah
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796444113-755650
X-HE-Meta: U2FsdGVkX1+YPA57RpGzU3foQujezJJBnKAwdul7a3OyXdalyAvl0xSX4Xf1sKPTUN2lcdaQKX1KSbovro/H9AbL/IubS0qb9qMqeXsDEE3BiKB39djhYTw55AGq4+Xq3mxOZ+CLK0OQmzmuBuBaCLZKqShQXtCYxFePLQeVjiUb+wcSPALfq4q9wkiu0qgoCYBIyeQc702xPo/PPH6PGX0NO8FCIHJn1wo9AeuK8wqQZ+inqygCORN6sOPZs+zKwz0RHTeehgh1b8seOshf0TSs5Ibgo98sGiHVcemCmUQ+vpitr/huVIzHseetadJ7QXFXVFyXnOgHWs41o1ORucOob9MRy3xE1g0KcCeLGaghzPbZ2SjsWkc81eCjkzUJGFA7ZlQ0vteOe7yIROUni7/RmpSJH3/HAEcAw2Mzt2SqbUqa3d0ubAXTwPM+Y/BMVZhBx4G/X2O4jzHaQ3iVxdAcCw1pPFdLXB4ve1Ilh4aT2M/qcjX8Ud9y2KJL+BOfLJxpFKAy2G8Y6r853rWrDIRyeBJmOxtTuLVGlzGYVe3uwrAPquqsLvO1uPMqtJ2v174XSd9sQwX03LwIJ0nAKvTjB6iHfANsMNzkhnLFUWg98l26xjskLjLKiMcQ9N3+xZGRNQbW/7lwM9MjYu6AkK3LEsqzz+Fh2yns1KYIzs8r6LF5e0rCDMbYEZMjUZ5uu6zlS4nwUF9Wdoe99JcGIq9PQoOBaJb+H5prgDw72avhIcnWvitg0EgKKv1Vt6OpRQcqrjVoLZvveKNQOvoHeqWV14tWxI7Kqp3Q6WqMNfzZjtR7c6SaZCNRz5sRXQnNynqQO//L75PFHE7/o0UxVx1wRGKstJBNwo3OtFMiaQvflQEaoM7tCM6aQf/e2bd1Mc6/gq4We0qWtGsrRwgtmCRH4wgSSdq5LesoK5j8JPPXKN6tLT1C01pctn1k17ef86xDfIynQh+mXLXN/yf
 54nAcRVb
 2JAdMdJvR8Bp59h0eqi5cfIF5iGw//moCzjeIQQB6smGe3t+VUZYNNJY37QqLXCw1WjvBJwMUkY8HGUueqRb9FTxm+zE97LOPBiYaLwy0xupD3qC+FxhKapoFWFU46q6v8uD92E6trsvidEjiYXT6jU4zcn31YUtocOKEAkBHNmTxOpk5CVw6kEwK8VELw5E/5nU8Tm/7+SQTiq+hkOayfpXYTVCyXyB+dbc9+c7wttJUHEsry9mvBJD/3NK5zB+blMfD9unw25HUI9rIUuMXJriU3lNmyYJO2W2qPzAzeiFgYDguWOXcfTKN1ycUdFxwt0t6BNWicBAlboj0e7rrkFA1YW/iIIKqXTrON+ifoWYnpElLllk1QrllrM+7abnDxhh1d6fdMQrzGo1Vnv9W6fC5o+bTosGWgaCSs6fZE6iYaRiYPcb48m/SWg455US1g/YQ7Xe+GtonQnP1mho2P9f2QLVIkpB5MCMKWQaXE16ENQ/rrSZ0HuRZfWpy81dMZ4utS3i0TXn6bYvcr/ufssYnVK10/GXovE8tDCEbmDHNuyhJBBle+cONd1OWSsiG/+uXa15+nVEotMDI3cKg+CyUBlZr3qO27I1CYacCfVu/EZSRanObE42CP75Rnm01rUxXjv6HXKVGRwO7Y16ZA0I7BX6ShM06qXsg7ZKmUfCF8ybpw3Ob35bhrQNnCkY+pVU0xZhyTVF48TyZZ/w2g7CAP5QZJp3fP6Yu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7297389324384848130==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/mmap_lock: add try_lock_next_vma()

TL;DR: The changelog relies on commit 44926897b6c2 (mmdrop_async in
vma_start_read()), which the tree may lack. If so, __mmdrop() could run inside
the caller's RCU section, taking pgd_lock on x86; no worse than today.

>     mm/mmap_lock: add try_lock_next_vma()
>
>     lock_next_vma() iterates VMAs under RCU and read-locks each, falling
>     back to mmap_lock when a VMA cannot be locked or the tree may have
>     changed under the iterator, so that no VMA is missed. Some callers
>     cannot take mmap_lock, or would rather skip a VMA than wait for it:
>     the BPF task_vma iterator can run in contexts that cannot sleep, and
>     open-codes such a loop on top of lock_vma_under_rcu().
>     Add try_lock_next_vma(), a variant of lock_next_vma() that never takes
>     mmap_lock. It continues a VMA iterator up to an end address, and
>     skips a VMA whose lock cannot be taken. A VMA being modified
>     concurrently may therefore be missed.
>     It read-locks the VMA found by the iterator directly with
>     vma_start_read(), instead of looking it up again from the root of the
>     tree, as lock_vma_under_rcu() does. vma_start_read() leaves the RCU
>     read side critical section on failure, so take a nested one around it,
>     and the caller's stays held. If the VMA has been reused by another mm,
>     vma_start_read() drops that mm with mmdrop_async() since
>     commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
>     vma_start_read()"), so its failure path no longer runs __mmdrop() and
>     takes no lock such as pgd_lock. try_lock_next_vma() can therefore be
>     called in the caller's RCU read side critical section, in which the
>     iterator stays valid across calls.

The changelog says that vma_start_read() drops the other mm with
mmdrop_async() since commit 44926897b6c2, so that its failure path no
longer runs __mmdrop() or takes pgd_lock.

Is that commit in the tree this series applies to?  It is not an ancestor of
this patch or of the end of the series, and the failure path of
vma_start_read() still reads:

	/* __mmdrop() is a heavy operation, do it after dropping RCU lock. */
	rcu_read_unlock();
	mmgrab(other_mm);
	vma_refcount_put(vma);
	mmdrop(other_mm);

If the VMA found by vma_find() was freed and reused by another mm, can this
call chain still run on x86?

try_lock_next_vma() -> vma_start_read() -> mmdrop(other_mm) -> __mmdrop()
-> mm_free_pgd() -> pgd_free() -> pgd_dtor() -> spin_lock(&pgd_lock)

With the nested rcu_read_lock() in try_lock_next_vma(), that __mmdrop()
would then run inside the caller's RCU read side critical section, which
the comment above was written to avoid.

This doesn't look worse than what bpf_iter_task_vma_find_next() does today
through lock_vma_under_rcu(), but the changelog describes behavior the base
tree does not have, and no later patch in the series adds it.

Should the cover letter or changelog state that the series depends on
44926897b6c2, or should the series wait until that commit is in the target
tree?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47475600323
--===============7297389324384848130==--

