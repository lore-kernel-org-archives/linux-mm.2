Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 377C1606A33A
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwaJ0BbP
Received: by kanga.kvack.org (Postfix)
	id 5A6936B05B9; Tue,  8 Dec 2026 10:15:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 557356B05DC; Tue,  8 Dec 2026 10:15:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 494016B05E0; Tue,  8 Dec 2026 10:15:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 290796B05DC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:15:45 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B68CF80C9D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:15:44 +0000 (UTC)
X-FDA: 85521165408.23.93123BD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 00E3540007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:15:42 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dwaJ0BbP;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742943;
	b=g2hqs8PDrHo7csTX5Xd6VaCQf78K6H4sIYIVYSKKXlRY+cj5y0xxXimDv+bTYHta/rtNDA
	MKml+ok5K9irm485zLocx+TbpGrYDpCX3q2lkRBQScg82GuCPnDZRd3z/6nc5rLT92DTa2
	qk+XK1E6hLfHnGDfJpcJ6fjiEioqqXs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742943;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nF9Tj0uJ8nSszreyU1u91AicH5GSxFJvkZGZvbN6i0M=;
	b=kJ7AF4RfU+lq+YF6uvWIdXtMcNS60pjHEO8wmvWDq4nq3wNW6sqWSnJWOlMN1T5d7BqnIq
	C4TasE7Y1H8NsX/gl2nXrNzYVR7wMF6hH4hw5xMTqHz1u95BmMVZWirpfjnVK6S1YNh3yb
	+Vy3PHCgzTCuPElJnJBBuUBDCTzQE4o=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dwaJ0BbP;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27F2B407D1;
	Tue,  8 Dec 2026 15:15:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94A581F0092B;
	Tue,  8 Dec 2026 15:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742942;
	bh=nF9Tj0uJ8nSszreyU1u91AicH5GSxFJvkZGZvbN6i0M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dwaJ0BbPjLRTT4O+3p5Z7zw1+qBtpApYHyCe1UF5KQwp2Y0CaL8OxgPHmzi9+ewyo
	 BpB2nU59DPJJjEYZJVTowS8IizskiUZOx5ym91KmTGbyY3N5Z51xnB1yM0xAhgyrwk
	 zwMga8ccsQ5NE9SNNkC7PaBNlAeobUR1L8z0N++0zvJH0VAOhGokI1b/uETDtAyJ/5
	 oZkxHuA6lXv4YgEQipN88qqWfv6zO5drzjPwb5afO052OOoaCz0COVg2iILcssAYBs
	 8ns3sVWX71CyFQ+mLoKiHiQORoWzQ/0jovxM1dQcCXHIFmLV/vidUG0ObqhBXoavbt
	 quIrIoKpJUcqw==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Matthew Wilcox <willy@infradead.org>, Chris Mason <mason@kernel.org>, 
 Gregory Price <gourry@gourry.net>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kernel-team@meta.com, stable@vger.kernel.org
In-Reply-To: <20261207230805.3005925-1-kas@kernel.org>
References: <20261207230805.3005925-1-kas@kernel.org>
Subject: Re: [PATCH] mm/shmem: skip fault-around during hole punch
Message-Id: <179674293823.4179.16777093799961741150.b4-ty@b4>
Date: Tue, 08 Dec 2026 16:15:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 00E3540007
X-Rspam-User:
X-Stat-Signature: t8pcy3u3qoabdtb1p1wfi1x5ow3z3bqe
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796742942-770382
X-HE-Meta: U2FsdGVkX19iJ6abQJqUBbwrkmHw9zX1pt4oXwkyOrkEGATdlGUxnxynAU+DobF9AZHmQf/+eNDJxJVutLRzdIaGgyN3if206F3htTVSxjfK/E1tW3aeWjsRvGv6D3keSGKtgpZ8BLIogUpWstMMmm82Zz2HIo1HhnACcKtWdy3bAm7yU/3AzTagJCTvlITb+/cVC1aPttpCXvu52XxGnSGeMtMbvoh70HXLg1NNVK3ukxrRAtoXAV7Wt+qmfWVukD/qp/SVZNHB1IZBrgqivA0WDKzWRZI7u3qHXNKGmUSDEqlkVEIe1plFqMXg94+xEQ91rxyg9PeFg2Ngt5kKVRm0b4RspcQErgnW/F9sMZ07OH7ma4A+BNTQRIgT/uWKCb1wAFQc6Jjp8zoKnj839/rI86aNLWgLuls5eUNr6NU1rwGXFSwFAdTnv/VD/VnNvipgn5NPPtm15uC3IJBWMem4ONluK1qiWl8dJa8LTWffQSrsQ+27+STF5FZ42bglvqg42eJUteS+VEmbEP0xqs19O6pIaRWt+7iJW97nN3uc5O17ZGAHksI+HRzd89VwTemxXM/T5qBSUCqjXU1qXeUsYYqBuDaDrGkXXEfOQjRH4QhaKXwD9KP/yVCeX8TC3J85QZUVfX0t1vbnN61Az7FcR4v9ELv3kbwID3p4B/MpNoNHAoDZ1fLNWYcVQjCyK/F3kZ+uwGIXBPcaWYnNZqPx81qoWS+9qx9Ft/qQt3wElczfVSe7bMbcsM3z/nRZ5zBHGKnN9gWFRNTrUXOmXbFrZ+WBbWtGjaCRcrJRP7vAbQYRU0h3guBJqBIDrMtGLXK2WspMD/Hk8n47NNGxiL7IDWFUaoT3Nckh0tejmP5gMIbHHuLfna8Ac2HrYjXzG/Xv/szs6hJV7GTBYyvoFBbn8DpmeG2Qrs0Oe7p9ceVrQ7aIKvJM4gSIHZJrJZ+jMJ0Q9aUsJQslMgofom4
 Tx4y8Fj3
 rOo/XUzyvm3QpiH8iA+zvp1M0f912uHrTcnGnCH4pLj6xPV31KpNauMD90dEVaocaYkdCr1SjKcJD1kDdaahaUjnFjSlnKuXT1q47vwXC9BgPXK4y0EXpVd3OinwaqSs7XcQPUqv4rCKmQ3wJuu/60voznVh0X4d4KcfEarHBxvq+hxbVm7lchFv4t5HKbpYmx3uBTMx0FsneD0NRdzNSN2z045skfnTJ8sXbAhS5lZxg0qRfM367AxXSoSIxMr5YqitnNILiNo/ZKum11mADz8UvVHIgeL4o3ybzw4QIrZByB/bTgmNaWCI9Wj/VJ12lkFg/hzMJ4YAb+PDn4jVWG2jQVXK5aw7Z3EUOU0jHJVtj9dqxWIE63rTvDWXpk5Fdy9cYzsqEQ7/nOFfMOhR5hjMI7vr0lPi/4ZX3VKKJBDseL8SyylFydao3WfNnUpySNykgqQ/ecfNkVfPzWKA0jA6Y9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 15:08:03 -0800, Kiryl Shutsemau (Meta) wrote:
> While punching a shmem/tmpfs hole, page faults in the range wait in
> shmem_fault() for the hole punch to finish. Read faults try fault-around
> first, though: filemap_map_pages() maps the faulting page and the pages
> around it while they are still in the page cache, and shmem_fault() is
> never called.
> 
> A reader that keeps faulting ahead of the hole punch remaps the pages
> before shmem_undo_range() gets to them. The hole punch must then walk the
> file's VMAs to unmap each of these pages, while holding i_rwsem.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/shmem: skip fault-around during hole punch
      https://git.kernel.org/mm/core/c/f44c0023

-- 
Cheers,

David


