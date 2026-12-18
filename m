Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A82F6606A337
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPUs/G3R
Received: by kanga.kvack.org (Postfix)
	id 536606B05B4; Fri, 18 Dec 2026 15:05:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E6C76B05B5; Fri, 18 Dec 2026 15:05:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 423BF6B05B7; Fri, 18 Dec 2026 15:05:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 036B06B05B4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:05:00 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 67913120943
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:05:00 +0000 (UTC)
X-FDA: 85558182360.12.971C640
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id AC913140014
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:04:58 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="kPUs/G3R";
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624298;
	b=Y/FRR6PLojyoyyODt5BJKIYBCm5xnbw03Zv3P35QzzhFVoq7fFScPlHAOAeGUNIM3rS6B5
	l4iL4xiQwVlaZswUl2n8VvYWAYCFVEiLT4RSRAf1T4D0fgv92xctOtYqGuwY9Ss8rcnySN
	neUK99fxPy4nm+A7IXXfrOouZLN8SME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624298;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ybwu2ovGtRCOWL3isb4bm+nDeRt2/lxdSnz9zhvhpNA=;
	b=dJQoo0OXgInIMu2IlZtY8V2ML6a0p4iWid5y8u0s/kRGUj5i2knvr7dOB/Qp7vBfZa3C9w
	I67yKF2DEn6SbU7RiJIldbGagYbjXCOPVNKFU2tb0NzmRlklW+VQxharr7Ec3raMgw8CrB
	tgPFhCzVFJYQcQ541FPpEQE9Lje9z7s=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="kPUs/G3R";
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE0A5457B9;
	Fri, 18 Dec 2026 20:04:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74BB1F000D9;
	Fri, 18 Dec 2026 20:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624297;
	bh=Ybwu2ovGtRCOWL3isb4bm+nDeRt2/lxdSnz9zhvhpNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kPUs/G3RBmR2MMEX7JKMVMBX4loDwb11J8QPkeBVSa8KluGQL/feMNxyBOAe5wvHX
	 qKo+rtxUMLtPVjMXatbkkKuJ3C1IdfAtgGZBG0zrPWOi3uP2L9Ko7XQ+ibccX2onwk
	 Lxj1hgp0sgQC3rkDXJ7Goa39AWQfu9AQ/7nBm2I3XcBKF787I30dzxLhYKxaMUMLOd
	 071UKaa+W4gssvz9gj/PUUKVs3skKQZEOBE0gQ5BBlIqQU65+VzYvU4S/h7F1yqHpJ
	 ocDYT8p7kqSJJFWDq/WhD6pxL3v6CeG54nepV+r2E6g98l8IH7QwVbSR/fjVKX88c7
	 FSwMEYCLfn1Cw==
Message-ID: <sashiko-outbox-278610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 70/83] pipe: skip the copy with the pipe locked if
 it keeps failing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-70-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-70-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:04:56 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AC913140014
X-Rspam-User:
X-Stat-Signature: ys83uu9ajrzqdj3a9eabcr515hkaq1gk
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797624298-901983
X-HE-Meta: U2FsdGVkX1/YMO8NDROnjaQBQt2QfO+cm/lLz/sWo5XcGbYTr2CU7kp0yGNxORsYpo2U5c5kFkpSkyutaYHAIAXqP69cuJ7M81F4/tX1aH6bHe2gbi7uOocdgQiIMfgDkWrrfuzlO/dydl5VG0tfJFGD7QZq74zDxsscCVCEdtleyuLAsST7wbel75DVRq2Riw35T6LvKtjBJNboxw4tTnzbnH0NQf+WNu1vI52nYBUztrlijjzo0kVRcMbC/RaTuyjwNCY96aOCSx/CtWaI5PQEBEpyEfD4GTR9f3LkIYhPQ9myDWenhckGN4Qi7j917BwgshphElch/P8FRfDr4OVHoSm/PXLbImEVRC6a/uvJZP8ebNTMyA/G8AvLqO3vGY81mQnmtGbZz+GD0Lo5WFgShH3dmI110HUKDP3DYk8zSALKQ9I1A4SSB3JMRoI+OcSPrvXp2YLKhMyFyaOajxABDPjNKyjNnuC32hnFlf3BGpTP7e/oG5h0pk/3KFEQkRkt1RsSg06BxqUxRUliX2QqwJgHwdPwgxrNVK3x2i2ZMhVLEnARgWpgRI9wSMqZ89lb1BlSpyfRvS3hca5Hr9PO82kiNaWWD+uy0+PXQW7igZhfg/6ZLeYc/cD+DmgHOlu8A3xK1KcLp2ViA33yMuAls9LAgsALSi3iazjCRyDulUzdnMXICWRRFobujeZc9N3TGp7fSqSyFBKtdyw8BuXSPuujXClgaCpl8J/M5z0yocqLnBcru0tWFW2rWVRaIu+7Ok6C0OwEPvGjxPDwnrmUDeTqmGnmCYAC1b/mbOnrqB483jjMAFHUMdnD759+u1drc3Ket811Gm4YwcWo3JtRyMjWxZe0E1Ih0c3MU9FQbgdR7OpbBJpMeNzA+DC+WJTZrz7dmUC5/WRxsaJYEFNi8vbI0Kgwb1p1J1yH9XVkXjVReZtZvY8j1fxT/TBvbX8EmVWwFVFLAArCiek
 hOa0vVB4
 w8sZMrj0d5JXSaRhxBWW0ePkS4H0RI8PgVdSLu5LJIg9HIi1GaDf33yew41d0jnF8TKBJ5PVg0exSq0o3Wct6mXGKRIQ1YRG8rg9HmG/fyBPQEn5krGNInC5IoPnmdwDCi84E5F4Dt79JcsXzPNktuPAG+Yc6kobdTkKMmeCJ9ZcvxgVov9sPx+q3sLiBF5Mw8aFld5vLwGGeCbEQCdj2/XhbIOR8lscMdNxSkQ2DQGO4/qFobLXwtznkWDe/vk+tzePKknTU8AE+ouWRCrWJZFUwLIvZ3CQLYbSeoexgeZG6WodBpYIjC11DeTLTI99ro0N0ZAJUGyXbxte5mNOq0zk7i0gYUD1aQPXM2A9w6kosIDY4WRvrSHR2qX3v1D0FEjKQTnLy5jscdaYv4HNr1hWlg2OvRARXCzvg2SrClYWoeX6lDDkIAzZzp1ZY5WdSi3UtD0AlZoZXaGLBixxC7N5bvjzSHftISIPfRmQEObknWs0gTJlnOy6t3rt2tGKbHDlxT8I+4ozd7u/WDrEY9ZyfqEJoZD/XoewSfqufH+MSVRGImBi+vnVHy/31X84A2kiFd56dnYyDESnrliw1t2M0lEV3BQ72OP6+vnQVixv0sDjX0pY4X3ZTp+5WAXAeEOodbp1fSFWDAuvv3t0X6KsWFRj1Tg2VEqZp2V5ukBzNT4u0qr9gGJyFYWhVyW1QYewNw8WEqz0iL+Q60SY1Fh+277j1lFnplmxvoN5qoQEvnXhGjdHdaaiSkfia1tT97ViZZ/cW+HhqKmall9yEM3qwuiRsf27wStv0mC7/PjPVSqM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pipe: pipe_copy_hit() leaves miss->skip set on full-pipe
  merge and read loss
- [Low] pipe: pipe_write_try_locked() decrements write_miss.skip on
  oversized writes
--

commit ef9f316edb9f90a7aa54b897fc7a71cad49deb94
Author: Christian Brauner <brauner@kernel.org>

pipe: skip the copy with the pipe locked if it keeps failing

This commit tracks consecutive locked pipe read and write copies that
come up short on page faults and backs off to unlocked copying for up
to 64 calls before probing locked copying again.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index a3156a4c43e11..7f722732d3e21 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -734,6 +734,58 @@ void pipe_wake_writers(struct pipe_inode_info *pipe)

[ ... ]

> +/* A copy to or from @iter with the pipe locked went through. */
> +static __always_inline void pipe_copy_hit(struct pipe_miss *miss,
> +					  const struct iov_iter *iter)
> +{
> +	/* A copy to or from kernel memory says nothing about the next call. */
> +	if (unlikely(miss->streak) && user_backed_iter(iter))
> +		miss->streak =3D 0;
> +}

[Severity: Medium]
Can pipe_copy_hit() leave miss->skip non-zero after zeroing miss->streak?

pipe_write_try_locked() bypasses write_miss.skip whenever pipe_is_full(pipe)
is true, even when merge is non-zero and anon_pipe_write_locked() still
copies user memory.  If that copy succeeds, pipe_copy_hit() clears streak
but leaves skip set, sending up to 64 warm-memory writes to the slow path.

If that full-pipe merge copy faults instead, anon_pipe_write_locked() calls
pipe_copy_missed() while already in backoff rather than going straight to
anon_pipe_write_unlocked().

On the read path under CONFIG_WATCH_QUEUE, anon_pipe_read() defers
pipe_copy_hit() until after the loop.  An unclaimed lock drop in
__anon_pipe_read_loss() can let another reader set read_miss.skip before
the stale hit clears only streak.

Clearing miss->skip in pipe_copy_hit(), limiting the pipe_is_full() bypass
to merge =3D=3D 0, and dropping hit across unclaimed lock drops would keep =
the
backoff state consistent.

[ ... ]

> @@ -1534,7 +1614,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter=
 *from)
>  	for (;;) {
>  		int error =3D 0;
> =20
> -		if (unlikely(!anon_pipe_write_locked(&wr, mbuf, merge)))
> +		if (unlikely(!pipe_write_try_locked(&wr) ||
> +			     !anon_pipe_write_locked(&wr, mbuf, merge)))
>  			error =3D anon_pipe_write_unlocked(&wr, merge);
>  		mbuf =3D NULL;
>  		merge =3D 0;

[Severity: Low]
Should pipe_write_try_locked() decrement write_miss.skip on writes larger
than PIPE_HOLD_BYTES?

anon_pipe_write_locked() always returns false when iov_iter_count(from)
exceeds PIPE_HOLD_BYTES and more than PIPE_HOLD_BYTES / PAGE_SIZE slots are
free.  Calling pipe_write_try_locked() first burns write_miss.skip on those
oversized writes, exhausting backoff early for subsequent smaller writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D70

