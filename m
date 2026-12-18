Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F35B8606A33A
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3WFjUke
Received: by kanga.kvack.org (Postfix)
	id DF74B6B05BF; Fri, 18 Dec 2026 14:37:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCF196B05C3; Fri, 18 Dec 2026 14:37:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE4EE6B05C4; Fri, 18 Dec 2026 14:37:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ACDB86B05BF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:37:06 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2F180A8703
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:37:06 +0000 (UTC)
X-FDA: 85558112052.23.3052A93
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 7C381C000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:37:04 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y3WFjUke;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622624;
	b=vOBqWngjbskm97V2ecTbqZD8qQ0kz5zkjmu+75t47B+ePqNz/eNHb7JaloRrpXUOHwaJyo
	0J8iz5bpD3yBzVJ1MgNyHv6HCQM71Bnkxi34/eKIdJznWwiuSz/17KE1uY0iBdrY5xzIvQ
	mMtSGR9Ncqr6Bp0vBQT4XxwNbX+weTA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622624;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6878yhs/Zd9hp/1S+cmqrkW2aPBj1XQJkbWM2xlk3sU=;
	b=jbsO5XHdOhaRKD2FeOx0LQS3YxybrSex9iV5pxEmZ2IcL5fs66M8J+DTkyyZl9DbtIelzw
	k7oO+uTzszyLkZZqFD8WPoFpKNj4gI36PpzCKv5StAaiKyN0wRukxQuTSFtuhnL6qTLIiV
	RUeSwEuFJro/bhg1BsRgxO85jxHFquc=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y3WFjUke;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C45E40ACE;
	Fri, 18 Dec 2026 19:37:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2CDC1F000D9;
	Fri, 18 Dec 2026 19:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622623;
	bh=6878yhs/Zd9hp/1S+cmqrkW2aPBj1XQJkbWM2xlk3sU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y3WFjUke60HpPrPj5hQqQxiU7JIutsgr5z9oqy4RehaSBBOfddah0jwPQgaZLUqhX
	 JxjIEJG87MU/sYXEe9QIfS82MQVLopaWH+eTs7sqtBdY9T+125fa1+Ae8ZSUn3nX9F
	 mNkCUvEFOo3fV7nPrcLVKgMjPh5BAFCMBsQNYguigdMP76W/bDByMbDmxc3NYtxVXk
	 94pFnp0qIyKtOHQIgkbFioN0cf6B2abJvebDqLfUE4eTCsxV/+aIrldW5JUjV9hz8u
	 pS+UkqWfQ6ynULHTXOjfMk+NF0KKdpdytccRpI4PcQOvj1RXgA38ybA5r5RJ7aaXK1
	 Xx566HNtCdQWw==
Message-ID: <sashiko-outbox-278536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 08/83] pipe: add pipe_is_{empty,full}_lockless()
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-8-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-8-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:37:02 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7C381C000D
X-Rspam-User:
X-Stat-Signature: d1pie9uazkccifffhgtgnf153pu3dtjf
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797622624-835175
X-HE-Meta: U2FsdGVkX1/z+AulV0ttJ3xS3TITgP/+ECIdcnfK96uNl0ewQm4KOUXfTY65y60dRgkpN7mqec1cwLk4cl2WK+Cst2TogeXh89xCwC6mHr5Kd+G5aCUB+WHDTuzxctzzmY5BTLP2TBcBGz3OF4qvdSBHuMyUUTYKmQ14Gr8RRHL9T1DeYtGRorsK40z5r4OFLldClpIcmJ4MSFu23WJKU0cRU+xu9zq2AM3BbxHbS11Qe4LeDOGY6kT2VXHSc81upXKNmn3BHRz2O5B8ojVwx4p2tf30lV61I1/sq+6C5JeWuuxufGwSiV4y7wKrPjqXMl4fccyHvBssvBqxANz9a9CmydiExBsZmGwySK6ttV6fpB7ACVgB/zaQ6qrKn5qg33/butOTEIa0K3mAiaJMSOKqJkieguVeCBsrNin08/MBaskl+79eK91X7WYeoOW6FTQKqDpbOXHqFrKdxAKtlNilwbEyIWMban9xhJsIprvvfw8uw0Pcm+VrYvwSO1M3vnB+QtVi1ovGbyhkJPsoHFe0gkbky6Ca37RwjCj/SPExPypmDZjd/PNsDgS+uwMmV5lRCz1evtUQBc9/ShW4TQ5uD/fQHryffnnhS25UCNQlMFICxekn/7Waas+3gut+GkPjfMgRk5pFodiy0EWS46dC1xINuiAfyKp8IrCjpaGuvMCsKsIYT0YealI2PZL24xnIbYTagwuL7+CAEwKhbu4yEjGDk6XnEXEP1vldr3iysnmqh+bYhxFEm7PIzah/cVcZgjv7e5FONsu3RUeYjSgyuBrGlsJBFEAO1TtnLvlzZkZtxFoJX/63wkIS1HIoBANAC3aUILPAaVs4LK37Nz3oCmzGbjj1qZIsMZKMpT5gAKYx/xRaVZ2EI1BGRFJx5AwH2xmykIBQeKbn3iTayxhpug4VEElYFbxV3ij/M9SfzyaXn58znkswmI3v9mfo9VPBN7cQKt52PuZor20
 bNexzhaH
 cyGXF3VmMW84eSnrmfM9ACgxYXLriQr8nqVp8QTj+tn+H+3azIbbNI7MHGALKtuMKtfQ/BpNtTJPHh4tWizGYODYsgLr7FA9WafJMaLopAFEplJWz73OyGdxtVhhto4pMd4KfcwvgI+u4p+aI+Wu1bzBDd18YBHTKBfSFG907aJ+rNdE6fGyJq+b1W6iFxHCvr6vMFCf9J6K0bpUqt/cZUZt9/saPqHujGslXCl5+hkmE2WjlvNSxHIBRu5tnFTylTrG98POGrt3311jWJkrZracS+tMO6e8dcvi+mp1ylnuc7luL1WtPpisp1Hz3JP9P09C97sYmxWHS7rxbjFPvtupBcNSsaj8LJB+UFALAB//EwtWMs0TpMa8WBAyjaemwJbzSLcp1VLZkupRxZ2rIENYmJgJE6cn36gVmA1Pjq7eey6R+s51e6BmwMqozKNEKZbQKece1jZakXjYKlbmyMTZ59XXv8sVVpLfwPLGF8LyZI+LpMIPS6uqt74NrL0DsXj7mgMGvTi8A+UflhfaPY60CA+kuTU/c+rNyi2gCH1P2kESkmVn77SbiRV3E/yWfezLf9KYa8zK4uy7/mlIZ42QitH2ZQcD8GFKIfQHmdyimObtqvibMYgndl2ZiEPD3gHmCZ3Bz2UZbyH7V7j9vIeyxI0iBD58FOvmmhKQEHuRB2E9TNoyQoRobNUFnUrzIg/rgh5C38dbAPzGtnPE5rW8JgXsCuElnVod46cUbx15HdAlPZgd3sdQ34kU4b+a5EwM4PXuW967PauEtF8FFnZuHv+izJt2O//ds9rimrc8rZQPx4HKPr8+lX+pLowjGjhA8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pipe: pipe_readable() and pipe_writable() duplicate new lockless
  helpers
--

commit 5514917e790634511e6b96bb9aa4c418f4cc26b6
Author: Christian Brauner <brauner@kernel.org>

pipe: add pipe_is_{empty,full}_lockless()

This commit adds pipe_is_empty_lockless() and pipe_is_full_lockless() to
atomically read pipe head and tail without holding the pipe lock, and
uses them in ipipe_prep() and opipe_prep().

> diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
> index 95f6236c5c5b9..e56d8f264c15d 100644
> --- a/include/linux/pipe_fs_i.h
> +++ b/include/linux/pipe_fs_i.h
> @@ -213,6 +213,32 @@ static inline bool pipe_is_empty(const struct pipe_i=
node_info *pipe)
>  	return pipe_empty(pipe->head, pipe->tail);
>  }
> =20
> +/**
> + * pipe_is_empty_lockless - Check if the pipe is empty without the pipe =
lock
> + * @pipe: the pipe
> + *
> + * Head and tail are read in one go. The answer may be stale.
> + */
> +static inline bool pipe_is_empty_lockless(const struct pipe_inode_info *=
pipe)
> +{
> +	union pipe_index idx =3D { .head_tail =3D READ_ONCE(pipe->head_tail) };
> +
> +	return pipe_empty(idx.head, idx.tail);
> +}
> +
> +/**
> + * pipe_is_full_lockless - Check if the pipe is full without the pipe lo=
ck
> + * @pipe: the pipe
> + *
> + * See pipe_is_empty_lockless().
> + */
> +static inline bool pipe_is_full_lockless(const struct pipe_inode_info *p=
ipe)
> +{
> +	union pipe_index idx =3D { .head_tail =3D READ_ONCE(pipe->head_tail) };
> +
> +	return pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage));
> +}

[Severity: Low]
Can pipe_readable() and pipe_writable() in fs/pipe.c be converted to use
pipe_is_empty_lockless() and pipe_is_full_lockless()?

Both currently open-code the same READ_ONCE(pipe->head_tail) and
pipe_empty()/pipe_full() checks.  A later patch in this series, commit
"pipe: let a splice reserve slots in a pipe", converts pipe_writable() to
pipe_is_full_lockless(), while pipe_readable() remains open-coded even
though it can call !pipe_is_empty_lockless(pipe) ||
!READ_ONCE(pipe->writers) directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D8

