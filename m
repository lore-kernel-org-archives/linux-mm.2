Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56714606A331
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJslmpLW
Received: by kanga.kvack.org (Postfix)
	id 412F76B06AE; Fri, 18 Dec 2026 14:57:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 39D1B6B06B0; Fri, 18 Dec 2026 14:57:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28B5E6B06B1; Fri, 18 Dec 2026 14:57:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 08D616B06AE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:57:16 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 88DEC1C4392
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:57:15 +0000 (UTC)
X-FDA: 85558162830.06.D6E7C28
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id D08224001C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:57:13 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DJslmpLW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623833;
	b=GsTXyGU6n8EW8pW/CKZI+nrYN5DN+7K1HL/lGqNDOYSluWjP6tOoxyzNrZYKiKuAixEgT6
	iZkOH/bZTm2lGHCI1rL3K5l0r6EmP+IywoTKQezjlgL3rFb7CsokoEamvTF+i+XLn5tynz
	ogloW2Z8OniTyhWvbBLgw+G3KD4rn6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623833;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gXp3uixcPlwzeIKnj1wfe0qaU249B5ovSpaleWtuIqE=;
	b=J+ByhEx4sChAAfjnmikiVs7/w8CYUtXqF6Xz36tyeIuHUBbZ5LeGvwsVARZIDz865RICwX
	KtqTErFtrMvkwiF6mfP8ked3XDlBmB5uRo5EkyIzvQJJP2WTHUYpiY1IRbgewNbiZSAAYp
	6KqS5o1Fqecs9ROek0HwqeXXnReVe50=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DJslmpLW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D43F60E2C;
	Fri, 18 Dec 2026 19:57:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DE361F000D9;
	Fri, 18 Dec 2026 19:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623833;
	bh=gXp3uixcPlwzeIKnj1wfe0qaU249B5ovSpaleWtuIqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DJslmpLWvZhS5xJCuN92/qV8Ng6X4CKngHEpIN/g4sf1hQNEVZ3y33BQv10B63bZh
	 K6oGy6T3qV266C8syII2PrQ+tkB7Heq0EzJbphQ7UyBBRPi0QTuA2laPLN4GldE9iO
	 JPscXQD3GemKRuagVJRmuClCRVBbsMNAo6yhJdNJk7WHmxAYE0+J1oQh5ip+Q+fK84
	 hkbPn/IKA6Hzf1milfUn9KAcSOvVMCt4uY7T0cCpvuxh2GjVSBb5BSXrU7STPE+hSj
	 nxQNd7plEbCDzwXftfqvOlfPlTy6h73KUD7VSKfGxg3pLdzKF1IKaGE1IIveC38UgM
	 hUkwd26n1N1hg==
Message-ID: <sashiko-outbox-278598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 63/83] pipe: don't allow ->release() to sleep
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-63-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-63-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:57:11 +0000
X-Stat-Signature: ggyoag4x3cjb6naxphizybbsmniie1jq
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D08224001C
X-HE-Tag: 1797623833-912779
X-HE-Meta: U2FsdGVkX1+OxDeypzVA8VQ09Tm1VYvt7bccnL+hC59W2jrp4JeObSJGs3bO2JiDjzoenLOkLH0X5cMjEa/n9k2wonpUAQ3qxlnRbc8gDeaq2KWor6BYa5KsFgVtjcN4IeWYvsnWu6mxyTI3t1cPEsx8NQVCh+pK9a9kJRNeVINCOxGstlceZ0jUIkb3M2Gn7+a5BKD8EwkWAwMThcZEugbhPBbHXQycFUAlj6HzMxzqL5tAoItO/FaZyVXMOl/g7s2Fml0BcCo8YXgjkRo0I2mqsYRUKGgts3KjkbF1vET2grwXc5rsOF1AQTXuWpmLLFb9nZplar+OeuZ5aszyRYBPVxEikhLkJ4ZrSKr2/5azUr3QsqKHzhGEzw/gXe3AoKf+epS3RG2f/ogJsqOKKALVm3xaTKzUhsyC8zaihq6GT8jei8Iq9zm5819/YRvPc3o3BKx3DAUOpkidvnxRUSHgdKOZOCQdGBMhNvabAUSkVcMY73XdDfpqHk1E+kzuMZ0nYk3KHGB5AbQiDQUbfccQfDDMi65bVWpEr7E44Tx+vkeWBWaCCU4q1ZHBnAmNVLm9iDX/WYqu1UZZqxiFqJyfWQ8siJbFAYjla1NngDYIfx0ZvV8FMF9uQIxberpNSAoX9bJgZ7888qNkAazhpkZmOIWGA2yW9yxnmCB+dw0H9OZgTs4ITPaHngs7dBjU4HYx9bp3PFXY3TK/OhDKWCXhY4Q1ElO4XcbiblTB5qXk+BEeBXcNn3pJtgThLWxzMaEYDNxkRr5Vmx1yD22Z2SKaAUxnopFqAsSyGv7Vsi9lVWQmrGObsIdQ8Yp3g3LCvBtxf4Whc6kuQ1p4eK/FUvdiYqUL2b4NPs/2hb1k/8lixmYexK1IsSjkP2vKgBjnzf3gxgbTa++5F2jAEXWs+3r1tL6BOd5Vveh3q9daI5D9sfknULMTVjj1H7OhbA+dZ0YPNNfuXftlHmOZUIh
 o/b80QiE
 tud7nLyGzM+pELaO56R0mqDSMbHekm4tpV/zymCi+oX/RQAu7uJqgJAZZI3WQUZwHqs4WmMSWa6LHYIkltS+oLL0/PnqyjuLmBph4cPDsbqfb77dAYHA7CXmiTb9w3eMdxKiSslG//RtoSxqJvMNWtrwcxthCPF7ZMg0Av1BpBknZVS6KDnXNHH6LaitD3ubqt1QNOJ3t/rM9OAR8NtLQrT0NUhXKalfKQDkmdvvsl+4vLbuMm2s1OkvaOViVypRAbrlFW8r0a7jDoxYhV09DldH+GAVknXmSK2hDTvZRLNb4dVn3CewUeKXAwSxBwWYZ+i+cbPlEn91j2iVMsyzUQjoy0OmgDkwQAyoDWDajJCxBImApxEYW4/WCCavpMHawwLGRuePR1QNGFSn/n2dXIazD6Lr6i1IbvyGa+9Szmezx6xq0q33KiwCWi4P8YabhFo6T/HtezKFAkdwe5J45kFZmLpj+tOqdo7f9V1KhtzLq0nPgEgi9m7nE/X7uBQwltwBnh6rkHHOo20k0ecWTj0pdULGbti5zGAJ0EWG6bgyDBTjh46OPjtqIH88vdApgVDg9xaqNGIir0/cLFxBw8YahEorsSflau6O+z44AH5jfUe5oKo4DSezm9TqSctBGBjETE+/tJsK/pFXyBjaFR4ZzqkA1d0s3BfhoZmlMgB0FxeGIxlqdsZ0tHLv8LgfgppNjjh4yV2THRH1sgjzHvg4aSeBJoPbUAAkqcHH9IR3SJXn5YIEgBjPyGVffUCya6o0Mnv3mWD+cxpQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: non_block_start() in __pipe_buf_release_nosleep()
  breaks PREEMPT_RT
--

commit 9f6173d179e058f57d224ae7c51baf09bbca4f00
Author: Christian Brauner <brauner@kernel.org>

pipe: don't allow ->release() to sleep

This commit documents that pipe_buf_operations->release() must not sleep
and wraps its invocation in non_block_start()/non_block_end() when
CONFIG_DEBUG_ATOMIC_SLEEP is enabled.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index e91b27c1dc2b1..e5758b750c61b 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -329,6 +329,19 @@ void generic_pipe_buf_release(struct pipe_inode_info=
 *pipe,
>  }
>  EXPORT_SYMBOL(generic_pipe_buf_release);
> =20
> +#ifdef CONFIG_DEBUG_ATOMIC_SLEEP
> +/* What pipe_buf_release() calls to check that ->release() doesn't sleep=
. */
> +void __pipe_buf_release_nosleep(struct pipe_inode_info *pipe,
> +				struct pipe_buffer *buf,
> +				const struct pipe_buf_operations *ops)
> +{
> +	non_block_start();
> +	ops->release(pipe, buf);
> +	non_block_end();
> +}
> +EXPORT_SYMBOL_GPL(__pipe_buf_release_nosleep);
> +#endif

[Severity: Medium]
Does calling non_block_start() around ops->release() break CONFIG_PREEMPT_RT
kernels with CONFIG_DEBUG_ATOMIC_SLEEP enabled?

On CONFIG_PREEMPT_RT, regular spinlock_t acquisitions call
rtlock_might_resched() -> __might_resched(), which rejects a non-zero
current->non_block_count even for RTLOCK_RESCHED_OFFSETS.

Routine ->release() paths take spinlock_t locks when freeing pages, such as
anon_pipe_buf_release() -> put_page() -> __folio_put() ->
free_frozen_pages() -> free_pcppages_bulk() acquiring zone->lock.

Every such release logs "BUG: sleeping function called from invalid context"
and taints the kernel even when uncontended, and logs "BUG: scheduling in a
non-blocking section" if contended.  Skipping the non_block_start() check on
CONFIG_PREEMPT_RT would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D63

