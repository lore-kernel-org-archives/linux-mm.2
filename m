Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7407A606A332
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq+tLLQ1
Received: by kanga.kvack.org (Postfix)
	id 462276B06B0; Fri, 18 Dec 2026 14:57:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 439B66B06B2; Fri, 18 Dec 2026 14:57:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 376886B06B3; Fri, 18 Dec 2026 14:57:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BDFAE6B06B0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:57:34 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4CD9F8098B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:57:34 +0000 (UTC)
X-FDA: 85558163628.11.8B98C31
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 944A32000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:57:32 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hq+tLLQ1;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623852;
	b=d9QciCUeax/ljiD03JX9bQGAsKupBG9sg3cRGL4cmN+Jiub6oRDLJAagu2yth9L7Syaz7Q
	g5ynD+dDbt/mvbxbOGywzNY+xTpuqFnmfcPI5FVBuFSr9tVt8Q2Fm+n0oCjRM9pBfarcWF
	Ed4kJWqZNFFtzFe/d4lPyir0h+hvFHQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623852;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+91Nx3oScJPdpbvY2exGXW4eRAh8GEuBCTyg0YsVV3c=;
	b=fTE1zo9sqM2rUb+h2Bz6rQ4nVM6rq2kKjnDiiJbYw90VO9JcBM5zjlU+igXdO+lwAmp/Nq
	dOs3gOJsy8Rv/T5UWivmhc9aI1dZ9NqSVT/sXBQAEFkmC9m3VDYAy29Cyhkld94dnFgofd
	Pa73Wd+QJoLgvwjpSF+jWgAj6n7OK24=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hq+tLLQ1;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E2A8E44890;
	Fri, 18 Dec 2026 19:57:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC61A1F000D9;
	Fri, 18 Dec 2026 19:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623851;
	bh=+91Nx3oScJPdpbvY2exGXW4eRAh8GEuBCTyg0YsVV3c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hq+tLLQ1oZw6gX7ojggJd4La+nJRAtsCNbn21gXDRGEiIw/a68YpfDX/vvqlr+MUE
	 LZew2uJTiKbueqOijAHLmRxNeJazuZoY4lRLoyI+1OZm7J9I1FwSJzY57zR4sHpeLS
	 kw4K7+0PFs006kwvBxUEou3GGVOek8tCorMktl70xxKg6UAbcpzPaHhIazpkmFYFqw
	 9T+ySvTcFZ7P5/kZMeY9sSEzS+NR77h1cOFODJz/5HDrOWuwzwUXAVyt58fDs0Rert
	 T/L3N4jzYnCfzYTf5IdPZq0lrIBPECSPh2DNK1EZWXOmXxW5pTr2/11W0OUUrzNHFT
	 /1SstaY/uhZPQ==
Message-ID: <sashiko-outbox-278599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across
 ->write_iter()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:57:30 +0000
X-Stat-Signature: 4iart76thrdkwg9hp5tia97ubbf7shxt
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 944A32000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797623852-933368
X-HE-Meta: U2FsdGVkX1+CIhUdM8Mg/uXGqwiRpe6BsZ6l/7MZKq8gQKRBz6qvfcc/ghe3RBE5rwbrIwHiOmCALJzjGXpKvCATD6Y3WoVidSC7Esy36LcO9ne3m3t6aesiTlKe8LiEeRN0jG/TgG/zxK5HC5bKO/7cYih+BJ77qFODNYFelwSOag2VHWON08dVCdeeWKOsuz7OPtHrZJcMGlm14BYkZgdkOnocKT5z6VkLx+GAj/X4cJ8aVYofveBxXzQsicMJUcPL10E5GMagqCPCHYPZsCx4HjPYa2/Vyi85ofIroI541GGFonz4g1At7MymdN0PniDW0hFUhOE8nnMLrVnUsES9lBPSQ8BVcma0rlVM+M4i56NPNqEoIKKWQzdyHCkUVuxdjRmcqsZEGPrWAT6LF4ne5Tb+M59Z1vjhRmbrVHrM0k2yC6TpGgYNWXbQoww9UMytYRx3AQ1dXgp44q6PWWSx9Ommvd5a5/TF8bU0dBLdqmW6UEickXl3sSxw3tVk8tea4gyyD2FAnYvc7W/7pd4ung4Cr0P/NwT2WIq1tZROnYVq87PK8FueM/wRpGzh23e+yzdPeQvhtJDstT17SCk7N15/Nal5SSFdnwLxKK9TSKGMktZ8sO5q4ltM9Z8zLjMkRzRehN7Xv1w+K+o9izfiqydUOXYdMim1OGQ+M/zKc4K5mVKENYgw+njA8ckdPQeAK9t+s60LXnvJqae9DklhhYZ8c3uYh++rFanqA+h7vFeWA30di3aZnTwOfhERr7NG543IIdP+w5s982mhqgqvE8IIRTCYraSCNiL5JnJnU/nLxXwxjynEk/EYvK79R9P+z/KCXbwrc5/77O3f6at1m801ItWMP8hWcbg/yOe9GmuO1/neK/LoohwrRYd8lZQEr3ZUopcJOmsE4Uk52uUg/KN2UIrJyAQJs5NkG8trPXksBA5jZYPBoPLb/WM9GEEl4aiDNZQ6XLgLNcz
 kwTODluz
 DLEMk0UcffZWWhJdSOz55zG92ca65l50lKCVaGVD7wT+pJSs4ofoOv2ZxlGicpZLhytGOSFkCSli7/Tud3JP7lelyGYfftu8ghaN1ayHSLMicYczi3tCmGC44/1IpMHAhBP8O9iBnNLQM2UQuFChWNYD9aX1xTbKicVMNJ7B/fP/y39SvICnnqWbxs4bX36nLU6JYrhAZB5xb4EwpDZBL5NJlwkMzE1OftiEW11bDb9CfOLe6ugh7ShqDMTkho+XvFmpobPweDb1kAiC/GVkRVD1WS5jhtAbUqAuO8LewE/7UqtgJPlxyFpXd74tPiuMW52HSqp/1mh7Iv4QrFTzTXssuFSqwTGvfkc/+yGUioIfpEkmCWOdTrZtn8Wst5bXEdlfW1EY0jERSiJDp7zihuhCRdF4e+ZapB3uXA2X+sGX7l7jmSWB9upcbDtirgV8FYy/XM7aH9m7qp3DYDEAx2YRU2CcuBHkP69VAJ2VEyJtC7vsQITMmjiLRzm7fhEgcyUxyd9aVc1Q7rg0QAcl57fdmRh+S7F/s7FVV+DVYnxI+Y9rAVH2+Zv8LFLQVfSC6ceiuZxcpOxXI3DFWE7575IZn6UR5EE6izhN6BxHGDLfp7W7Le7xWOxG4yBAVB11WuxIej84fL4V+X/+obYQK3wfcvgwobTcYuAgsfGe95fqpm+dxzBMeYXJe0XJopPeYG/g54Ag47qLtBlaYQrSknnaa3aT/tu1NX8zuYHIQPBdbQlgLF62NE4zhBvuuNtISPr+d6qORE44hmm2XWygj0kreMVXQ7nj7AIPpJqeqCa0OBk/QIzsTwpizAmEsaKEyCyW06i2t8DqAdVyTF/MqzY6xAZyQ1gucxyQBFNT06HIv4ehnhEQrg8DyrgmtsgfFgEmsnH0qK/s4CaTvTg8SnFufsGR0kDrUq2FhnzNNbrcRzf6vGXiHAUewBan/6ugdCCnCxOJVTwpvrtA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pipe: 16-bit index wraparound aliasing in pipe_end() on 32-bit
--

commit fec4009a2c3d58ca1586b08f59c2eb45479ca216
Author: Christian Brauner <brauner@kernel.org>

splice: don't hold the pipe lock across ->write_iter()

This commit drops the pipe lock across ->write_iter() in
iter_file_splice_write() by claiming the buffers being written and
recording the initial pipe head in sd->end, adding pipe_end() to stop
multi-iteration splices at that snapshot.

> diff --git a/fs/pipe.h b/fs/pipe.h
> index d04068436bc1a..007fe521b988c 100644
> --- a/fs/pipe.h
> +++ b/fs/pipe.h
> @@ -39,6 +39,26 @@ static inline bool pipe_has_data(struct pipe_inode_inf=
o *pipe)
>  	return !pipe_is_empty_lockless(pipe) && !pipe_claimed(pipe);
>  }
> =20
> +/*
> + * A consumer that drops the lock of @pipe only takes what the pipe held=
 when it
> + * started to take. It remembers the head at that point as @end and ends=
 there.
> + * Head and tail only count up so that is still the same place later. Re=
turns it
> + * for @pipe, which is locked, or the tail if another task took what was=
 left
> + * while the pipe wasn't locked.
> + */
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +				    unsigned int end)
> +{
> +	/*
> +	 * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +	 */
> +	unsigned int head =3D READ_ONCE(pipe->head), tail =3D pipe->tail;
> +
> +	if (pipe_occupancy(end, tail) > pipe_occupancy(head, tail))
> +		return tail;
> +	return end;
> +}

[Severity: Low]
Can pipe_end() alias a stale end on 32-bit kernels when the pipe lock is
dropped without pipe_claim()?

On !CONFIG_64BIT, pipe_index_t is unsigned short, so pipe_occupancy() wraps
every 65536 buffers.  If a consumer drops pipe_lock without claiming the
tail, concurrent tasks can cycle 65536 buffers while it is unlocked so the
saved end lands back inside (tail, head] modulo 65536.

This happens later in the series in commit "pipe: bound how many buffers
one lock hold walks", where splice_from_pipe_feed() unlocks without
claiming.  pipe_end() then returns the stale end instead of tail, so the
consumer keeps taking newer buffers instead of stopping at its snapshot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D38

