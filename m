Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72120606A337
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mmr6dhpQ
Received: by kanga.kvack.org (Postfix)
	id 419B86B05C8; Fri, 18 Dec 2026 14:42:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CAE66B060E; Fri, 18 Dec 2026 14:42:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3072F6B0610; Fri, 18 Dec 2026 14:42:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F8D56B05C8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:42:56 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1C9E58092A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:42:56 +0000 (UTC)
X-FDA: 85558126752.25.175D347
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 62A8D4000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:42:54 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mmr6dhpQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622974;
	b=iMLlJpz4n7ftK8Ayfo+VIXG4aTjHx7RB3gdgvuIdZlvUKhrGdk8mu9WmH4DKB7xKW2v2ID
	8dtlEbCGnhdOboBmgozYTeXqJzEww1af6ErfktsvLdp3lducHzaIiZZLsZIh6jix8NDm2f
	/WTV2WOYrw0My3yukLaHrIc0lJ4mFso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622974;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=akoYwIlKhnsq/nTZm6u7XO7xW9VRXpeK2iOCzOR1L50=;
	b=AkCiLHJOPtXaVK+4jhNgmpLKEchIPZVNry08B7nOnywJ6JI/Ej5JHO8LhcDXQQiQpzMMtJ
	PNbJp+HlOXXPVc79taa3WuFxdkBXk+ys9AzMQvwfovBaGFIxkPod/V9o2Vu0ny2gfNucYj
	JY2i6l4UM7JZ17wpkm2HjHQMinxXJjU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mmr6dhpQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C134460DFE;
	Fri, 18 Dec 2026 19:42:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2121F000D9;
	Fri, 18 Dec 2026 19:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622973;
	bh=akoYwIlKhnsq/nTZm6u7XO7xW9VRXpeK2iOCzOR1L50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mmr6dhpQmsWVWxObPP+W98HfREn7OjiqmThTsnXrTJngM6unyspsAmqLDiL96U1TT
	 x0bFbhxYLpGeMqM6PyWyvVoN7DOl1+2zkB4oP6m0AlM/3hBAEJjrm83a/5xfM4JY9x
	 jg+eWINkRqGimW00I0Cls5yEu3G69YtmEo2r30Eq27Gmwb8iIg8fT2QCzpA1DpGrVh
	 9n/gac2h0IkIe+QENvO5HV6iTZXTo+TyrWPwauPLuE6Ye6Fif2/tkUmlkatpp/AxwQ
	 km6DdQEbLEUAPY4UQUtUdmqzF7CnRzmFFaY2y5eBtGM+f/7Srecmwk7V9lJwzONBcN
	 QsYFYlWBwLv6A==
Message-ID: <sashiko-outbox-278560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 05/83] net/smc: handle spliced data that is released
 out of order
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-5-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-5-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:42:52 +0000
X-Rspamd-Queue-Id: 62A8D4000A
X-Stat-Signature: mjx4e4e3h4xkckz1fdnmzztwk6g8nad6
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797622974-269294
X-HE-Meta: U2FsdGVkX19pX21EebWI8fVVMtuOrHfyk0/Bpb/3W/ZkPs3Wh4XU3eYOQlGFsdZG+8Zwo2Pa0l4gM104Mzdhwrgew5cNjZSdiMoUExzi0lCZq4/789JVUSn8gpI0PGq9BKNUtYJOpkEmmpT6ckea2WsjZqzQjPX+i3cHOh2lF4OpwkDPLtKBwEDD+NBL+ShFUcaDXBZnYQRrA0Tw1Cw18hg/QErHGa45mFGybRphzXT+sfpiVdpr3o24i7n/glZa3n6X+9M7t7mvtbf8ntw5tjLLjGXenH4+wHG9vvL6wyNziB5TPa/74qb9RcijzxfLLYCDjDdsfrqG+1qB6cvY8vCDbdYx72FUuTwZZ1FRjZSu9IKL++Vb1Ac5rc8PApwZBE6UaegxPAprdFOyLKC18knVLrxEhjYlqBZvSVt313hHWyi1UiGBz2zyr9dkzd38Jbj/bKoaT80OUirS7CKLQI3NaJIxmsEME1UUv8t+Z/Xq52nghQmPiZuqqYIN69YUsWFm5Ba/WFVbUSxHFDLu3Yh8MQ4atxXqDyQg5/bdYZL0Yo5U1Zi9NGOxeCfwF/K8kfYMH0wJNCnXYqZ/lt+2kCI1DROChclxLqLOYGyoBZx/aMwtPXJKdUwmMa2ebKSNZUcV/1RMQlzwn8rA13gISh2UvoZXYizZGyjrvFmAMfcPBK4qHKqCGeW6ouo5sO41T50BQe2l2W0WRz7X95xbynKP9tSY3ktfXhgkqqenMZ6cU/WPWBkEbDBhS2eW2J3eb/qR7T0JIaehN3jYRSx8Bt7bmddZsIhBRdOT1JhxGOkYOACY/tc3aIeW6iePmKKH+HCXQFiZ5HCT9f+MORhNnqmb/CQmaHc2LsRRYRDUmdYLwVOpNA+srxnsZZ3gTE6bEpEU5lH3M8hUKu7WFk9dnKDPDgQqX4sIwf2VpJMjbEawGV533QLnby4px9EKzwA002hkQprLEfga5wdD1oQ
 9n0lYjSe
 k/8zks+GnYwQebGtRxLmlJNDMbvN1OIbpRaBQ1gBL2q6bCWMKAiYUDNaKLtfnZx+TWMl/wCwaMWpaHB3WJ4yv3oeUnBQ+Xm/CL/k2SsXAevZjmWkj1u+hGtt3D/nsAfSYBZhLkNe/QsdAvzvpxpnkOQznRi44DdP09uKqt37bu/tsCKxmZ1fknU5hzxhLVdu1Iq5bhyISTX3Dk+0FoHFc6shieS9airwuX44Ez3i5VCX+Sfn/ZxJYII0Yg7cLeYHy9ueqdDOen70cr57fyo9PbO2H28oEQOeoFkDX1qR9slSjgx0ab89dHYBNW1fAHmWSRdGRJUjaElL3GME2UsAlB/WzcEMXjMktTspwe9BRaHzFZ3LLU7Ct6ovUviyHwIq1t4QVa1zLpf58HvJ3QbOTFY005Bj7pNq8a/pC0Lo8C/F00t0tiBYd4eLlU+qY5+71NPPb3djNcYChxwQXeBIfpGXJYGThV3dEaS3U3KjbZHnAaL5eIkqg5K18qRjjxOC7nq15uXSKatVhnioYvRPO7KcBF+ClBtyDG0LU0q3pT+Rwjw2Cr57zKGgbkohFYK7VI4YIYYVysLO/BKnWM99A2J4NDllAXJB6qgconiGc/f+MPXj2uAKHG0NwOXVivLWJ6l7GwPqYMuGaCJxkqmP6timz8P+eganUw9MRsdfEbM+Kxrc9EKm85mx1rxqxsJ4Zw/xTRCDe0cWhkTgHfKEr6B/NQUFSu+97kMDdEPffFBvfpLRO/mSSxbRmyasU2iBa4Qd8YzVxnlDK8EM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/smc: uncoalesced splice_list entries allow uncharged slab
  exhaustion
- [Medium] net/smc: smc_rx_consume_spliced() updates consumer cursor per
  entry
--

commit 3f22b8d74b26af0567b32ac460b42d3ad0d6440e
Author: Christian Brauner <brauner@kernel.org>

net/smc: handle spliced data that is released out of order

This commit tracks spliced receive buffer entries on conn->splice_list in
splice order so the consumer cursor and conn->splice_pending only advance
over contiguous released entries at the head of the list.

> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index 55cb224b9058b..788535872fb2a 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c
> @@ -109,8 +109,59 @@ static void smc_rx_update_cons(struct smc_sock *smc,=
 size_t len)

[ ... ]

> +static bool smc_rx_consume_spliced(struct smc_sock *smc)
> +{
> +	struct smc_connection *conn =3D &smc->conn;
> +	struct smc_spd_priv *priv, *next;
> +	size_t len =3D 0;
> +
> +	list_for_each_entry_safe(priv, next, &conn->splice_list, list) {
> +		if (!priv->released)
> +			break;
> +		smc_rx_update_cons(smc, priv->len);
> +		len +=3D priv->len;
> +		list_del(&priv->list);
> +		kfree(priv);
> +	}
> +	/*
> +	 * smc_rx_recvmsg() adds splice_pending to the cursor to find where the
> +	 * next splice starts so the two have to change under the same lock
> +	 * hold.
> +	 */
> +	return len && atomic_sub_and_test(len, &conn->splice_pending);
> +}

[Severity: Medium]
Could smc_rx_update_cons() be called once after the loop with the accumulat=
ed
len instead of on every entry?

Calling smc_rx_update_cons() per entry under lock_sock(sk) triggers
smc_tx_consumer_update() repeatedly as the drained prefix crosses
conn->rmbe_update_limit (10% of the RMB size), sending redundant CDC updates
instead of one batched update.

If smc_cdc_get_slot_and_msg_send() fails without advancing rx_curs_confirme=
d,
every remaining entry in the loop retries CDC transmission (which on SMC-R
can wait on link->wr_tx_wait for up to SMC_WR_TX_WAIT_FREE_SLOT_TIME) while
holding the socket lock.

[ ... ]

> @@ -122,21 +173,18 @@ static void smc_rx_pipe_buf_release(struct pipe_ino=
de_info *pipe,

[ ... ]

> +	priv->released =3D true;
> +	wake =3D smc_rx_consume_spliced(smc);
>  	release_sock(sk);

[Severity: High]
Does leaving released entries uncoalesced on conn->splice_list allow an
unprivileged user to exhaust uncharged slab memory?

If a user splices 1 byte into one pipe without reading it, then repeatedly
splices 1 byte into a second pipe and reads it, the second pipe frees its
slot on each read while the unreleased head entry stops
smc_rx_consume_spliced() from freeing the trailing entries.

Because smc_rx_splice() allocates struct smc_spd_priv with plain GFP_KERNEL,
this bypasses pipe-user-pages, socket, and memcg limits and pins one
kmalloc-64 object per byte of the receive buffer (4 MiB per socket at defau=
lt
net.smc.rmem, or up to 64 MiB per 1 MiB SMC-D socket via per-netns rmem).

When the head entry is finally released or the connection closes,
smc_rx_consume_spliced() or smc_rx_forget_spliced() also walks all
accumulated entries under lock_sock(sk) without yielding.

Coalescing adjacent released entries on conn->splice_list in
smc_rx_pipe_buf_release() would bound the list to at most twice the number =
of
live pipe buffers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D5

