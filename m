Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FE2460F564D
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 17:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpiFz3KQ
Received: by kanga.kvack.org (Postfix)
	id 9C46F6B05B2; Mon, 21 Dec 2026 12:29:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9747D6B05B5; Mon, 21 Dec 2026 12:29:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 863996B05B6; Mon, 21 Dec 2026 12:29:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5BAEB6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 12:29:59 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BC08412135B
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:29:58 +0000 (UTC)
X-FDA: 85568678076.05.7AB987A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0EF1A10000D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:29:56 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VpiFz3KQ;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797874197;
	b=yGj1YJySDCSCWVOsVn4MP3AOHp87SCp+aWbfF7AbPFpuswerUKtAarHav1l7kiw4FixbxA
	pmAsnyZocYjm6p5K1Q8l3kb6sVB/sruPmy9q4q5UVBtLt4c+YIG9CL2kOgFR6rrBfFj1SK
	Mh2jidEUyeCepj6mi5LihIt96fd8A3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797874197;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=445LGeMmS8815ECAYcqTar9IP9xpakgW1a4c656JyKA=;
	b=FkvRWuOjOL+UnTWXH1FHOZhfDDMqWaVP5f/NpuQcB93Jt3a64cB/7HZNXMuWVMELXnXWxI
	rpydfhrzwyJG0ZNRGlMDng+Sws8OdXfQD9+aBzKCkj6OTUU08BecsdmroW+Pjsyyom2gQK
	0aTXqMQ3t+0TjJzhNxKv03fBDZgqkl8=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VpiFz3KQ;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 022DD454C6;
	Mon, 21 Dec 2026 17:29:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4001F000DD;
	Mon, 21 Dec 2026 17:29:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874195;
	bh=445LGeMmS8815ECAYcqTar9IP9xpakgW1a4c656JyKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VpiFz3KQ1myWHKxrRugJ12rsKj6OdWWWk0sAfIZJfVJMRk1hVfMsLp9RDiUM/Pcxh
	 KJTfOXznslX3+5zKkSRp8QEHe1mCmm0hAH1cFp1Cnpoj8bF3CNkZCu87d3HS3ZDIYM
	 O5mXjWMiX9oNnTC+XgVfrqiu42DjwwYoeiNi+/pFGl7bsCzvJzC8M+SGoAkkCJ1V7p
	 AfiKcnFvQLserLV2hSXwXA44PSH9PgS+vS1dKGuefewBZxyZbH3pboV0N4Lxc6kxpm
	 02gRYjiFqTvSR/SAg4XPfQKT9wSphLX7CXQFa8oq1gDV+ToWR5nqvCWgkkMZXg83Vp
	 3f2c85+oIZIsg==
Message-ID: <sashiko-outbox-282070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>
Cc: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>,
 =?utf-8?b?Vmxhc3RpbWlsIEJhYmthIChTVVNFKQ==?= <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, linux-mm@kvack.org, "Paul
 Moore" <paul@paul-moore.com>, audit@vger.kernel.org, "Kees Cook" <kees@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Willy Tarreau" <w@1wt.eu>, =?utf-8?b?TG9y?=
 =?utf-8?b?ZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, kernel-team@meta.com
In-Reply-To: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 17:29:54 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 0EF1A10000D
X-Rspamd-Server: rspam03
X-Stat-Signature: heysw6bo1hp8kswcdsxz9zfnpcqigse9
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797874196-968519
X-HE-Meta: U2FsdGVkX18yhrg36hX1Hh24chuNq0EHz4wQj8K0nk3/ApGhY7XrK8D0AXoHbj/e1na9uHu5iqu9We9wipKC0u4RRGpZKH79R3kTui27Meugnb7yFc/aGj2EeqRmSBJvXD8NkMnKVmgmAVRiKT9iytUSZnIvAw157QY+YgSdmEx9YkKZ2BavDJXoYBALUPteVX+58tkTcMygQ28YZvkzQppfVtn9b4vgit9ZiQUaPZiTjFG1z+R4eog3n5YNvDWUX/a24m2wLtfsbqOV2r+LyfwCw+1AEx37vDlYyOuyXo7rbSai0o+AhK6oPIX7WORZzl3KPrnWtDu68zNwggl9sOS7q0ocCcXz/Iys9OeUSOAUtqZsxj7TdmB84J6g20lfrsWWouM+pE7CEogEopSj8mCxM3eAY8Qsd75Coytq1DNSw1SrxtoLWuUcX83DKRpNSmrd780qz79+tiw0HjYCEgydSpG+58weKID1mhGZH57RGypZlt8bElZrRC02RUzwrkvcDCEWjrljNoaHX0OZzPspJHSSFtl5sQa8WH5Iy+jkOzV8kH6N3nonLxhW4YVQ6ZNdF/Xbp2J3yXgmq6Mv9Y1RIHcy2/NGQQZWWJcg/NG9OXPvMspo41Zr8dLbGm4vEOrV0wZ3wiI0uCjWdBNVyZ2OufM1tI3wA1ovllPdNqLKKJacEaGScVq9t4GtcN4aDFdyScZddmFW4VQrQD+IlHpRm+Dw/f0aFT7GXNGTj9lBByZFbwp7R+OT1RkqyWzq2qNA8LT3nYAYuHUS6/mMcWNWlZQC4sroRUKKraVzHnYCtmnbycg8trY2TKRdTxYKy0m/RlE+K4iQ0YXICNUi4hmSR75uXdillvkUetC5CQNsb8VSoZBIrBGTguRFLz2PIc8JEBvmhvMig9eWIdCSyuQSq+D5FOXP7rQKC3taLHiIm4jYcnSm//QBmFuM+S10HqpI8PFERxfPl4tX6nC
 SXuvxQoN
 5O960Qc+zSINUaWYENsrfG6TDVEgbReJui6j/4pUd2J2F9BdFXqyIwo4YwJJml8EbFxirN13z5dUqcOW7QB9SyrQ7VYgmxWBTnEpvdZIk05/lrK0082ggKWEuv4I4vj6br9wjM5xQD69f2OpIlVOxlwVTWmxpYXuuBGxQ0EC8Jx2HYrtI6vKPyhpYueYxXf1sXeRBrI9hfxMmuo93F/GCgdbn0xdxfScs73kjosimk0fG30x5Ux6LC41bTfLbYi4jk3qZcMjsGs3Tk1b+hIAQ9WhAQIwXXD4V3BWQxmb6qMKMyqt3qSTOW5lUvV7czKQaufFKSgdaq7SE5g8E0y7FMC3GV+gqT5Szx/XjQLP+aA5a43Zbb3QRE1YJLZCyt+Fq4X1s+wwNzI2vpwKVAoIL/3YF4M+oo9Ist+lYnT5dS5vWJqIoaz6hIE7yN6Qujp/xvk1MvR+rGsI7SM72VMzTCy5j1cPsVAAoIU7JUr59kz79R3gxWo1uJ8Z0oCOte3MUKcjzfAnWIkAWZYiI2+omUjaCveNkzHoXrn+EvpHU2TcdN6aui8FTA/l00WbsdPybNWdwb6xLuJNlqifzlQU4gPCZGv7SO8g3h4xR6P/ED8IsP0VUOSGLlevZHPKVhzCnGBTlE+YNwx/3q4zVJ1L+Pu/+1adcWilEx1FibH6GrgBKM5dWDeb4y8QLYmfArOlBiuTAI/LHBTJUwzvrPcZSq3NQwTa4cIFT5u7NVuTGMnb9Pb70mUdAQQeZbi7dn8T0/QXb2nvbZ9+N9wGz/hszAnYuD4pr5OtprO7HkpBGlacJ5B7CiI2QftGYehtWpnROKHGWmvyVfWf0JpiwZrROx1pUAF0e/kNAPYT2HgGjsHNXLtuvG9Z4kborew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: get_cmdline() adds extra GUP round-trip and PAGE_SIZE bounce
  allocation
--

commit 38f066e34c4710b171eba300cdccd9a937dd5c3a
Author: Chris Down <chris@chrisdown.name>

mm: unify get_cmdline() and /proc/pid/cmdline

This commit moves /proc/pid/cmdline's get_mm_cmdline() helper into mm/util.=
c,
adapts it to write into an iov_iter, and reimplements get_cmdline() on top =
of
it.

> diff --git a/mm/util.c b/mm/util.c
> index 8073af6708fbc..61f68cc2a7d58 100644
> --- a/mm/util.c
> +++ b/mm/util.c

[ ... ]

> @@ -1043,34 +1083,97 @@ int get_cmdline(struct task_struct *task, char *b=
uffer, int buflen)

[ ... ]

> +	if (access_remote_vm(mm, arg_end-1, &c, 1, FOLL_ANON) =3D=3D 1 && c)
> +		return get_mm_proctitle(mm, to, count, pos, arg_start);

[ ... ]

> +	page =3D kmalloc(PAGE_SIZE, GFP_KERNEL);
> +	if (!page)
> +		return -ENOMEM;

[ ... ]

> +int get_cmdline(struct task_struct *task, char *buffer, int buflen)
> +{
> +	struct kvec kvec =3D { .iov_base =3D buffer, .iov_len =3D buflen };
> +	struct mm_struct *mm;
> +	struct iov_iter to;
> +	ssize_t res;
> +
> +	mm =3D get_task_mm(task);
> +	if (!mm)
> +		return 0;
> +
> +	iov_iter_kvec(&to, ITER_DEST, &kvec, 1, buflen);
> +	res =3D get_mm_cmdline(mm, &to, 0);
>  	mmput(mm);
> -out:
> -	return res;
> +
> +	return res > 0 ? res : 0;
>  }

[Severity: Low]
Does routing get_cmdline() through get_mm_cmdline() add avoidable overhead
for kernel-buffer callers?

Previously, get_cmdline() read up to buflen bytes directly into the caller's
buffer with one access_process_vm() call.  Now every call adds an extra
1-byte access_remote_vm() at arg_end - 1 and allocates a full PAGE_SIZE
bounce buffer even though ITER_KVEC buffers cannot fault.

When setproctitle() is detected, get_mm_proctitle() also reads a full
PAGE_SIZE from the remote mm regardless of count.  This hits
audit_log_proctitle() on every audited execve() even though it only requests
128 bytes, and doubles the PAGE_SIZE allocation in kstrdup_quotable_cmdline=
().

Could get_mm_cmdline() copy directly into ITER_KVEC destinations without a
bounce page and cap the get_mm_proctitle() read at pos + count?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e9037120674765c4b54=
c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name?part=3D1

