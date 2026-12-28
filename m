Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42664606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 22:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhnrDzXa
Received: by kanga.kvack.org (Postfix)
	id C29416B00EF; Mon, 28 Dec 2026 17:23:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD9B56B05B0; Mon, 28 Dec 2026 17:23:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AC86E6B05B2; Mon, 28 Dec 2026 17:23:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 80D596B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 17:23:39 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C8693160736
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:23:38 +0000 (UTC)
X-FDA: 85594819716.24.9D4E9AC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id DFEFB180009
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:23:36 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XhnrDzXa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798496617;
	b=Sv1jDBzSKZDGhuFeL7GsWafZnmZa4vyGa/wUuOLid+Dm5Dl6eBzPMnIO9Jst4DTd1hGNVK
	9NpGh0GLtTFAlbXPdl/rOok+3gjH5kOls/cNs0MxvPJFnnfBhijCbqcApb96fcgugxIxLc
	XxZUy/WY9m43K53WcNBpkdix9NP2NME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798496617;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w4OFQJ8R/3NM55lClpFWzgkaoAhkraAfq2vR8R5dV+s=;
	b=V9XdsPlKf/53XvXmGmoAS/Ehw4ItBGbtWP0n54KRONwyl7i8lU0dCNMM0Go2OWpw1KyyAe
	DrBNVugQC1lFtSWHva/lyOaLIjtapWJEF0iCH7e/pkC+sM5XcOASZL++MN7Iu6mHnY/6Fd
	Ehs5nZj8yGqrDYlUJBrtbOzgw8MWWss=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XhnrDzXa;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 02A1E43CF4
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:23:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD80F1F000DD
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496615;
	bh=w4OFQJ8R/3NM55lClpFWzgkaoAhkraAfq2vR8R5dV+s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XhnrDzXaQEz3WUslZ5hcZe68pWiuZqSEVD5T6nmlangg5y2HJGkIZ0/80u9Y+aAXp
	 k8m2XAgBS29qeWsoLN8TuY+olFZl0j0Ezy1SL3CxB98UtX7rh5dFNr5WDGiuHXzKdS
	 849T9lvVTwOFw4gjr40svD6bULgxksHwBzENymaJoVHZPzSR3c2E4FShcpsSQsfQz0
	 CFYoS++izfQUxkjhXW0Gn4xbrDDK7oDpkUYinxgRWi5UiEljvU3/TQKf5ik4jdbiJc
	 qgbumRYktwJA1fscxJCpXzEApm3IxH4YTKV5oVfdB+qbvy2zc4vEhjulDUk9AcqHTQ
	 B1j8HiGJGnt8A==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9543c361cb3so696948785a.3
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 14:23:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFfGsXLvYe44N3CmO0IPGBaYXaMVS86LxbIT5q4UHtrfOWYWo8iDhLis21b8cL36MtVeI/zNKXvRA==@kvack.org
X-Gm-Message-State: AB4q+uGsL8ubhqiRVpS0UVtygYup1izqQYwv/fi6tZdkiU5oagJM29AA
	DM+pp+ESeuwqN/T+pI60SeDnhKZ6PDDx7Rr7LzgztrFazLSvlsWAL6mywsAUiwKcM8kHufCJb4+
	lQ9QGcJpHeUAn93eJxp/cD/kODCF+2kA=
X-Received: by 2002:a05:620a:2981:b0:93e:c12c:9b6d with SMTP id
 af79cd13be357-9562cf9191cmr3900392785a.72.1798496615090; Mon, 28 Dec 2026
 14:23:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-2-matthias.goergens@gmail.com>
In-Reply-To: <20261227122107.169580-2-matthias.goergens@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 06:23:24 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
X-Gm-Features: Aa3M54oZkw2i-CkO-Es6DjnJn2Wt5Agwquj-z8CP9fh6V8SbMMv7_ekEsvrfmb4
Message-ID: <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
To: Matthias Goergens <matthias.goergens@gmail.com>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: z6b7fmpp5h5koqqwzba94p5ctndopr3y
X-Rspamd-Queue-Id: DFEFB180009
X-HE-Tag: 1798496616-90392
X-HE-Meta: U2FsdGVkX18JNj9VvSsaBQmX3EzRkcZdcNSiTgWE6qR98ia5Q/RTtVU4jb8SgjsceNwjWHzkL2Xxm75J/ERh4+vvhgjxvEYA3L/26+FYVcAMIsA3gP4Nv7pTF16HGdl2iKzJSbvxF6HDLlS9D+dXMj9OU+UbrbI4zL+N9j3PpfbR9KwILrq2eKKZvKtQG5wN75wx2vd7vYi3gWPbAGGWXMVwOjwDOuXaopaBpd0Jmuq0LhGBme5Yb0Lng01xXvvhaZVrmXNHPpTv6+ZxuPiQXTDL7ZxoWSnbomIZpyt0ELq4ySE8YKH3gGQYXsmvz0qn/I4ndW0Hng4DYW7surM5s9shnWlBepPHv1ElKNzUYRtMiS/ImOq9Qdh9jO9lI3gBUru/SoXYwyCexuQjmEWdRrlhKDz+HdHLX+k+kFevYsZhcjQReHIGy6Nn6D/j/RISw+wWwaBuFVDq1eUdcBjWhLtPc6lq6lOB4nkGWGQkr2PYM5l/ZnypuOs0of3c6RXwhRWUfMsty7S9OvJQsXnN8MPJp/PdTPjinD/dYUklAfVF5bvcLScldvmJ7aR7Ka7WknIw6VopWgrnPFLdqmifn7f6UdoWH4DDz3vsUdO9C5Q3Yx4CPWkL6Us7F0UHIMxd/a+Fs1eF1Njh7HfDES+iWtTPquycuJ58gzLlwYL/XdFwAjq5ksGOvA3drm0diZArp6mEsZP0RdwS2iJIWuEMVA4AQzg0hvyhtWHmHssyou+2xlqQx2FeR4EBzwXHw/euP9hGF5Huy8bMw7XUDzyGDH4c8cS+q3Wsd0bj9XTQeCOamuuDRtKXXSSya395oWnyPwzCKN8MXe7GvA7DlWicSgyEA7AaDa3/jEBwTr2uRMiB4v55v6U39IioLSAgD/lD6nItnJeV/BPLz7xEHJE/XC58XQ00nuH7HbkYK/r/MKpFnqnYrQqBc5tAoUApaCiYeD2GLfUUnUEkH//CW8W
 ndfXJu5U
 Qx2SAr3AguGy8LhWsAYqgGzrAmJFAnfyS+lUepdiw+uxB8iWWPmAuYSUKSxcJfyyiqwogcXTrfngJOpn5KocRx3hUzMgv8Ldi9NZzep/Zw8E639Z3r7zOuidNcYloXjbX4i859SdGfRBZ6xqVDJ5Hde8lz+ACbQcTdU4/Do5owndQF6sUXHb4bR7Xs0VH03OYBTdqN0CmAaEiS3c9p9M+LYozL3KXMmcW49XecLpMSCXEKlS8U/gA5S+fJpHp0EDSDT3/kBGhTBVtLLO8ExMRLW3kFvSo+UFP/TlXplNs833v2rE4gyP9WUUrw9mbozQ2v4F48ZypGeIVgz8ORf69HtqVDDcn4feN/ttzKm3zEWQK9ThTa3zYW2PQis7J+67P1n+U28VhnxsFkJWlddEG8mgnV1sEdQ2JH3sJjzdjgmjRIdIg2M01HX+Z/jV8jwqd/02dwyyS1pwFcmrvLqpQV7mRbZv5qbwYZdpn9+nr6Tk4dmbPPFZqQCGRGYqln07vST68NWf+hS4wqLqDX5E/KDf39VsaIcNIhUjv3yVrNGWWLD34D7TUSUYZS4wN9yupg2Z+lFE+g352AkZRlsxOZSS1yWz7D1rMJC7N8z735lOEtUE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 8:21=E2=80=AFPM Matthias Goergens
<matthias.goergens@gmail.com> wrote:
>
> folio_check_references() keeps a folio if its rmap lock is contended. All
> anonymous memory of a process can share one anon_vma, and split_folio()
> holds its lock for writing. So while one CPU splits a huge page, the othe=
r
> CPUs in reclaim may find the lock contended for every folio they look at.
> They put them all back and declare OOM after 16 rounds without progress.
>
> This happens with a swap file, which can't take a huge page in one piece
> like a swap partition can. It also needs the splitting CPU to be delayed,
> for example because it's a vCPU that got preempted by the host, or becaus=
e
> it's waiting for such a vCPU to flush its TLB.
>
> KVM guests with 4 vCPUs on one host CPU, 768 MB of RAM and a 2.5 GB swap
> file on ext4 panicked with "System is deadlocked on memory" and most swap
> free in 42 of 60 runs with host time slices of 20 or 100 ms, and in 3 of
> 45 with the default of about 3 ms. In most of these panics, the lock was
> contended for the folios that the failing task had put back. With 100 ms
> slices, 28 of 30 runs still panicked with only the next patch, which fixe=
s
> another cause, and 0 of 30 with this one as well.
>
> Keep using trylock at first, to keep latency down, but wait for the lock =
at
> the last three priorities, where the alternative is to give up. This
> doesn't add a new deadlock: try_to_unmap() already waits for the same loc=
k
> later in shrink_folio_list(), with the same folios locked.
>
> In the test above, this also cuts CPU time by about a third (0.67 of the
> unpatched kernel, 95% confidence interval 0.57-0.79), because reclaim no
> longer keeps rescanning folios whose rmap lock is held by a huge page
> split. With the 4 vCPUs on 4 host CPUs, there was no measurable differenc=
e
> (1.01, 0.97-1.10).
>
> Fixes: 6d4675e60135 ("mm: don't be stuck to rmap lock on reclaim path")
> Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>


Hi Matthias,

Did you reproduce this with CLRU or MGLRU?

MGLRU would at least promote a contended folio by one generation to
avoid repeatedly scanning it, whereas CLRU simply puts it back on
the inactive list, so we may encounter the same folio again shortly
afterwards.

Also, in CLRU, delayed stats updates due to
mem_cgroup_flush_stats_ratelimited() may delay the invocation of
shrink_active_list(). As a result, even when the inactive list is
very short and dominated by contended folios, we may fail to
replenish it with uncontended folios from the active list that
could otherwise be reclaimed.

With the latest MGLRU code in mainline, I think the issue you reproduced
is very unlikely to occur, as reclaim can reach progressively younger
generations as sc->priority decreases, unless we hit the extreme case
where almost all folios across all generations are subject to rmap lock
contention.

Could you provide more details about the kernel version you tested,
whether you used CLRU or MGLRU, and whether almost all reclaimable
folios were subject to rmap lock contention?

Thanks,
Barry

