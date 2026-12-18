Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 889E0606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxcsVBjE
Received: by kanga.kvack.org (Postfix)
	id 4D8FF6B0664; Fri, 18 Dec 2026 14:41:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4893F6B0668; Fri, 18 Dec 2026 14:41:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39F366B066B; Fri, 18 Dec 2026 14:41:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EC0A56B0664
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:41:28 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 51881C09CB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:41:28 +0000 (UTC)
X-FDA: 85558123056.05.D08256B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 7FC484000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:41:26 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WxcsVBjE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622886;
	b=IAYmU72Wwwv6ERLMBuXUIl6xaEaG9rJ+nEVGkxE6kF1yxJxNJk104tznuU0/lubWapmJit
	BwhboEM8U+zp/J+QoFpv+a+PdU8kv3q6w94+nZ1JOJv9nbKBcx9wHFP7ZxC/8hGZ01ZSfJ
	0o+cukD0KsHVhjnUvCw9rYUY69CoAxk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622886;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5tPrl5Kka6I1/0Bo8ACVbMHuwLLZIbngZgoVYL5byFk=;
	b=52Y4jTgWR7Zv/KAwMl20WFfZ2R07GHLw7qZT9DVMI2ptrFWHv0wol5+k7WXih09n94C5bL
	vqpWg/KrfxoqLJEylZn9Vz6NhgqrvVvDiepesxqVZu6gBBT+WLJziho42RdVw194cxekCn
	nf7Abz7cPkXTOCVJSnvm6WhvQ8KmbxE=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WxcsVBjE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D191F42E89;
	Fri, 18 Dec 2026 19:41:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E1B1F000D9;
	Fri, 18 Dec 2026 19:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622885;
	bh=5tPrl5Kka6I1/0Bo8ACVbMHuwLLZIbngZgoVYL5byFk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WxcsVBjESEgmVW3x3dX5KwixCUmbCNebjp62mEhrPAweXBrJwloO6RAy/wqQ5cLu0
	 A0S1NRnj0h1RIl9q1WC78tScYQOcF6UwZE9/PRNiYLz6ja+YDtxSfuYHJzypyoTvcp
	 RM24rmuj1Y4yLO7W8CWJyum8LyUkpAAD77GphSst1CV1dbEybHsN1AIP7V3FjC+SpJ
	 xoHdgD5UQOMw5vRULy+Iuuh1toKFpMwMeE073delyMzzKv2nz8QLuCX3rjLXeEr07w
	 BXskXxWy2A2BbdbXWn8HVxCQZm3zJJ9M9pcE/1dkMpRjABwR/EkFvog+RAIoU2pZAC
	 qArTkXlgaqT9A==
Message-ID: <sashiko-outbox-278552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 01/83] net/smc: don't look at the buffers of a
 connection that was freed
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-1-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-1-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:41:22 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7FC484000E
X-Stat-Signature: 39jntd68hm8r4tw8ajw1n6gg5tjuy51x
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797622886-872441
X-HE-Meta: U2FsdGVkX1/MdZy7F2pjASIZgyEERILQR9Qo3EgSK7+wR1qKzRhJgtFZT6+aOVLk+OER35xb/ZfW27/X0PYVB8iDcOKuWHY6/fz+HX3bmzcm+4liLLGg7bF9JI+mH5LtclsjfYb2RAPyAkLbPY+zYhcon/fHEICsUxdx8qpzRcpaFRw1exzYbQuJGsBMe7N9VMmYbOKAK2IkaAdbUNHVJDdAFJDnEibnaQFDH+o4+Prrd149OUDF1MbqCxTWv5m4kCdZUbj7M4sD0TAYVz+Dmo9cficzhiLn329+q8c9Z4zZOQLLdyr8q/jK8KS2lUb3WVzEQcJp4lzz4I1mlH2iYGSFr5CXgn0kstu37o9uIvMJVtOrxEG0dTDZDigQ4xqod9HV7RnW0MtvZyCSHWDiA/FcB/2pR0fI0lDzTcABAovzxP0xY4h15UqMQLcUQDSkLTRsZ3UKjB7/fbF6p5YLF/4w6sMoNTOTms3IYqghOGMufIbr1+aHxj7vDcNNNO0D39exVLiDZw3PmC18uwU39VHlYLNy7uo7wDWUX6PbxSVr1F6N7QVzh3t0AExg7NPQaOJXq6/QvD4hIbI7e0QUW2bOjgqtTEbJZBr7er4IvagCUAAg90XWp/R+4xKTcgejvQbKZwJN7HkwSxkYc7AEmoPuJlR7LVsRSI1j2Em1Zey4e/t+i2OmuXisgbbPQEySzUlWsBKQUtNsiKuIXgxhkuBQZzCYByc7jza9vwJZCsu1QSlj1EUo2FGyb31Sf59wXX9b1FxE3J55+OMcKjuoFC8Qj2UbYWMePNZhY3CDVS512YfoXn9ClD+Ya/NllzuYi/AkNZkwwf/f67cdW2v2iLih/ryhXLfkmcIIOIbILUnym/NakmqXvQLKE8L95c34G1TegSVDZEOfN/PD9k73wZHTEEitz4JjHFE4COHf4ZNR1eo4aKan4J/JVCIugGk7YMnCqW/BQVtc7yROEGT
 1z/PFYST
 yi0yq8bzVJdjGYjS3O2di+XejkDjjTIRKigcFxKTHctdmwyEqRcvZ87lQe/cRGgLwXWF4Hf9EVtnq/e3feKdWOiDlFTsZpXX3OpdVqQeEnjdfgd50795X/u8fV1F278mmBxQ0AEPrq7ROJEhystgFHw66Uf9s84IlkxTUJV5xgp5wQHQUcpcFESUTdHo+OYzAQuWELwy9vcgSuCm0/9AfHPpGMqcKRXXJlYGjLYTIukcGTfiaqe3sQ7GEGpUuL3XU8sPR3nqYme5vZ+2k46nzarPHEFhmV0n1NHKOUc/2SeFT2Jc1nadMcYnQNWw1VCkFq2g6ZqVivdaP6ju55GEf0MHN9jCIQzIdKLhGwtSgwOifAMKRAFx1cNn4R04JEMrkVaztlXsYIwOFAJV1SgoAldQTST3XTnfl5ocP6kEVcoddbs2PJCtImt/GeGAidbbCt252XzY5bJBtdzfHWrf1zTdbPTROijlLWS8akWXAbpknz4jRmZr/Kksb+fHgR38KbnKW2jFP863kJvOUy8ZmYHKh4TruLyfW9FdRe1LIa82LwXguuq4yeeW5Q7roGz1FFiYhEMzjll6VnEs99g2tDNTh5TAWYGCBvLddMOEIrI0qWLmRgmO70RXXqkmaudWkBCGKnRyjDVJ9Aky1gwJXaT5pF+IFgkcwJJon67qLVc+NpJ9ysNKt/otzkJSSg+qVrTYKUmti1K7o/rcEwcWOU8yc4wMBctbE2JgIBeuzLnZ5K67CDwh02i6WlNwIgLrO8Nd/vBLRnsteEZfqYQhMOjw3lKUhv8r12KKzWz44kVzPdIs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/smc: spin_lock_bh() under non-BH hash read_lock in
  __smc_diag_dump()
--

commit 951ecbb5bcf684fdcfa58d6ede4a68d4c42f7383
Author: Christian Brauner <brauner@kernel.org>

net/smc: don't look at the buffers of a connection that was freed

This commit sets conn->freed under sk->sk_lock.slock in smc_conn_free()
before releasing connection buffers, and checks conn->freed under the same
spinlock in smc_cdc_msg_recv() and __smc_diag_dump().

> diff --git a/net/smc/smc_diag.c b/net/smc/smc_diag.c
> index 15485a08d9a05..8203cde0dba11 100644
> --- a/net/smc/smc_diag.c
> +++ b/net/smc/smc_diag.c

[ ... ]

> @@ -143,6 +140,16 @@ static int __smc_diag_dump(struct sock *sk, struct s=
k_buff *skb,
>  			.tx_fin.count =3D conn->tx_curs_fin.count,
>  		};
> =20
> +		/* smc_conn_free() gives the buffers back or frees them */
> +		spin_lock_bh(&sk->sk_lock.slock);
> +		if (!conn->freed) {
> +			if (conn->sndbuf_desc)
> +				cinfo.sndbuf_size =3D conn->sndbuf_desc->len;
> +			if (conn->rmb_desc)
> +				cinfo.rmbe_size =3D conn->rmb_desc->len;
> +		}
> +		spin_unlock_bh(&sk->sk_lock.slock);
> +
>  		if (nla_put(skb, SMC_DIAG_CONNINFO, sizeof(cinfo), &cinfo) < 0)
>  			goto errout;
>  	}
> @@ -181,7 +188,10 @@ static int __smc_diag_dump(struct sock *sk, struct s=
k_buff *skb,
>  		copy_to_smcdgid(&smcd_gid, &smcd->dibs->gid);
>  		dinfo.my_gid =3D smcd_gid.gid;
>  		dinfo.my_gid_ext =3D smcd_gid.gid_ext;
> -		dinfo.token =3D conn->rmb_desc->token;
> +		spin_lock_bh(&sk->sk_lock.slock);
> +		if (!conn->freed)
> +			dinfo.token =3D conn->rmb_desc->token;
> +		spin_unlock_bh(&sk->sk_lock.slock);
>  		dinfo.peer_token =3D conn->peer_token;
> =20
>  		if (nla_put(skb, SMC_DIAG_DMBINFO, sizeof(dinfo), &dinfo) < 0)

[Severity: High]
Can calling spin_lock_bh(&sk->sk_lock.slock) inside __smc_diag_dump()
deadlock on CONFIG_PREEMPT_RT and run softirqs under the global hash read
lock on non-RT kernels?

smc_diag_dump_proto() holds read_lock(&prot->h.smc_hash->lock) without
disabling bottom halves, while smc_hash_sk() and smc_unhash_sk() take
write_lock_bh(&h->lock).  On CONFIG_PREEMPT_RT, this inverts the lock order
between h->lock and per-CPU softirq_ctrl.lock:

smc_diag_dump_proto()
  read_lock(&h->lock)
  <preempted on same CPU>
    smc_unhash_sk()
      write_lock_bh(&h->lock)
        local_lock(&softirq_ctrl.lock)
        rt_write_lock(&h->lock)        <-- blocks on reader
  <resumed>
  __smc_diag_dump()
    spin_lock_bh(&sk->sk_lock.slock)
      local_lock(&softirq_ctrl.lock)   <-- deadlock

Any unprivileged local user can trigger this via NETLINK_SOCK_DIAG when
active non-fallback SMC connections exist.

On non-RT kernels, each spin_unlock_bh() drops the softirq count to zero
and runs do_softirq() inline while read_lock(&prot->h.smc_hash->lock) is
still held, stalling concurrent hash writers across the socket dump.
Locking sk->sk_lock.slock twice per SMC-D socket also adds unnecessary
contention with smc_cdc_msg_recv().

Note that commit d7900fa51642 ("net/smc: fix lgr/lnk lifetime vs diag
reader race") already unhashes sockets before smc_conn_free() on mainline.
If sk->sk_lock.slock is still needed here (for example for stable
backports), smc_diag_dump_proto() should use read_lock_bh() /
read_unlock_bh() and __smc_diag_dump() should use a single bh_lock_sock() /
bh_unlock_sock() section per socket.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D1

