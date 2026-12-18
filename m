Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5BF9606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNnyKqrZ
Received: by kanga.kvack.org (Postfix)
	id 797FA6B0662; Fri, 18 Dec 2026 14:41:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 749966B0664; Fri, 18 Dec 2026 14:41:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6869C6B0666; Fri, 18 Dec 2026 14:41:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0140E6B0662
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:41:25 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 70A891608F3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:41:25 +0000 (UTC)
X-FDA: 85558122930.20.342BFEB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id B6B4A40017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:41:23 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GNnyKqrZ;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622883;
	b=1HTgk7UvarTpRUJp98JulYQAxZtEQ4P47nq+78OHulvDHkW1BYVuKNq5ZsL7T+3Xlo9LyS
	enWWwPWSiHqBMWt5BchBmiYySnn5rAfrB1Anu1J8+9spuaQYmz19cxh+0BJwq/rTd1dUu6
	lhW+cs2CH5REXntnyXZOH4Sh2cgVjnc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622883;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d5jSp3oGUx/cVQ0220XCnAYqjzpiK0/HspzwRRgCFNg=;
	b=NVGs/iZnsq9CRG9sMst3jDqtZuspWpA5idnRRVPlxvyp8KZpjpHP5T82mbYnxp/Xga44rd
	SCFzgWxPyVoQYvt9SAMSlKu7QCMFRMPBGkYJXlWixZVKRoWsqMdFXyEyQu77dUmiUiAui/
	t739I0bpDG+efNab+qWbr7HdFu08e/Y=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GNnyKqrZ;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E902640547;
	Fri, 18 Dec 2026 19:41:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F02621F000D9;
	Fri, 18 Dec 2026 19:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622882;
	bh=d5jSp3oGUx/cVQ0220XCnAYqjzpiK0/HspzwRRgCFNg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GNnyKqrZ/n0SX8TKJvzW3fVKs85BWeA536G3jssLekhED/peV/xfLO5PAHn7kAkq2
	 gjc3jYyrCHtuzCTBrDzwctVgagsddk82XK0tIG7fCNrji6YWYDGsYBGYaB5xHwsnmY
	 zYjhjysR6emFP+xdCuA3G+qHv/Eug3ehED/qmiwL6dvwkRr6hMuqTYCFFklVjTb7eL
	 CP2iiWCf5Xd6lw+y3vTEeKq1jVc+OSNpyOrG/01rr/cYZF1RMZnA8zYs4m9q+AwMoT
	 IRDWe/JdVCapk1Dgedjb+5kZUT16UYtTGLLPayaBss00nTuRoE6Hddg1WetUAEdOo9
	 pRMwomkKzHICA==
Message-ID: <sashiko-outbox-278551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 02/83] net/smc: don't reuse a receive buffer that a
 pipe still points into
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-2-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-2-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:41:21 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: B6B4A40017
X-Rspamd-Server: rspam03
X-Stat-Signature: rfbkyy4nckoqdkgr5w3shi5znjhb8j19
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797622883-337480
X-HE-Meta: U2FsdGVkX18TTUvtkb8xViAV64rOtpYzLolotestVGxOMLCw6XF/6LFkcfjtp600a2L6aw4qWZA9l7NxHXMTQ8tq6y7Bd6ByPUixyWlgd7qiWqL2yc/aYsaLoqvND2hWm/g42de+/MDC1NRZ2ZAj9afuBPzsoC+u39Zhj37VseiBy8wHcMtOmouJHqgLF2Q63r29A9eicy3HigGG1iIv8Oo9b2GjSfFO2a+8Jp0g4HnidBXxxxLj1KTS5dFbKIZnhkPhOZvTIUM+le0em4wpBB17aO7pprSwV/ow4k1HKRVlW5ooQVp2eIGdtKse3DMaVsdTij4NIhs9fBX1WrwCviXBrw/hqUrsRS2N3Ilb3szgVrEO5CFyWWnpJx79Zf4AU6y+0gshof/a4ezqDUhJ59wjxM1Fxz4N/syfWcqp2RXhiZU8YNdY40oyeUHHdgPRW22QlL8qOXTJ68vsFXBi9Uf7S5aFd3dDoG3zsSc6/Je39Yz7JUZ/Lo5KFdmxhNELV8mqQOA8P2DOgst1GnBBqCKaveTCgR3K6ljy3l2hRYZ33BFaZXWosFurPdyxT8Aoz/gWqDC1mGbCkGUAlSWfbR3jnbWMOQZb8/NmT3b77VLLaTdLlNmErU9sYgry4k1+8T0ShiFbZWGTPxJObngNMW/63rgUMT0B2Smg0NJ9lPg67at3SNPTCjYgSUceo2yrFKXIKE5PThNrPBmT07RJG1kjP0bpQJUkLqpt9YIAcMUuOX0izPGT4MqqiEz5ntV8aWePbgQ/AA19hsm80lFmo8c0DJlTIvy0Bwo+Sx7v2R/uU+/lwXnscbI3T5r/RRExQ7Z8ZohMgmD8+foHCz6XxhmnbJZaJijzicbj32qMdHJ/sIZ7ZdFO/hCaFkr+o6N/J/kLsN/sLFudN8o+Zczzo8goPWRW4/dXbrSAXkE6I44TmKMU1d+jxz20xJuLbIeAV4w+aAJQnY6v5hR9YXa
 79dCdFBd
 UQV+5pizoEgJAHjM0/JgD0tuSr+YaMqhRGxYPK4Zea8mpUErd8XgJbkNjAYC8MQed95m2qpM94RL17NgiGDwHUhEAnm/ty9B9Sif2CZnsOant87ktZblWDlGxhAth/KhOT43Jt7HreXinA0UvkjKlmqPaMCboJHMW+sBhKKt+UZM3dbE/jn8giS0Xk3O8yLh70u/roYURvRIBrilBij44oQplsQisgl78n2eW/c4Toku6+j1w0AtmfquGtg0O/oFbW1k3rjINKwDXjQYXxU8kwGNe47XvF3S+QUpaSaJLIfmXOa0o8JpVFqpRKa49nO6S3ALR7wVYa5XWRKC1ACyiOTEoRBiyJNj6/vCg5ot+YAUJ0Rc62RUVhawMa0fZhGZ07uvrDXRuaprNxnRdIIlGnNg7RymwwjiORumEU6Rlop0xfR2+kbuZ3Aq1aUKnmNzOCqChvYqJSA4wSdPU6lK19n1ztH23wcKmw524aU09MSq7Wp2l8t5JjuiHKH7601DI+qd/5kSEYrnxEyOeejiMO22csh96fFoWhBzGPvHNaz0Rjd8F+w10FGx5T9BU98EQtuu5RAhMZyIrDeASo9o3XnQlkWOYJBojSj7WhEiUGmBVqj8uWb+MPQZmIJUkp3pzbW34ESbtoV+h0N+g5ijEfkLN7WCWXT0SAlCkr+pHjt1Visu6jNGbHCF+sJApZzxm94SmACm8CJKZUQajg3e4tSEbIa7+IdZHWLp9K94J0QBETYFmldxpfppuouxxncRZ0R6jZmbTlzbmxpTctTc0xi1bkw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/smc: unlocked smc_buf_discard() races with
  smcr_link_clear()
- [High] net/smc: smc_buf_discard() allows unprivileged un-accounted RMB
  folio pinning
--

commit 2563f7966b8df13659af1a3fec84501b7c96b077
Author: Christian Brauner <brauner@kernel.org>

net/smc: don't reuse a receive buffer that a pipe still points into

This commit changes smc_buf_unuse() to unlink and free an RMB via a new
smc_buf_discard() helper instead of zeroing and returning it to the link
group when conn->splice_pending is non-zero.

> diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
> index ce2d96d7bdefb..feeae4323f1c6 100644
> --- a/net/smc/smc_core.c
> +++ b/net/smc/smc_core.c
> @@ -1192,10 +1192,24 @@ struct smc_link *smc_switch_conns(struct smc_link=
_group *lgr,
>  	return NULL;
>  }
> =20
> -static void smcr_buf_unuse(struct smc_buf_desc *buf_desc, bool is_rmb,
> -			   struct smc_link_group *lgr)
> +/* take a buffer that can't be reused off its list and free it */
> +static void smc_buf_discard(struct smc_link_group *lgr, bool is_rmb,
> +			    struct smc_buf_desc *buf_desc)
>  {
>  	struct rw_semaphore *lock;	/* lock buffer list */
> +
> +	lock =3D is_rmb ? &lgr->rmbs_lock :
> +			&lgr->sndbufs_lock;
> +	down_write(lock);
> +	smc_lgr_buf_list_del(lgr, is_rmb, buf_desc);
> +	up_write(lock);
> +
> +	smc_buf_free(lgr, is_rmb, buf_desc);
> +}
> +
> +static void smcr_buf_unuse(struct smc_buf_desc *buf_desc, bool is_rmb,
> +			   struct smc_link_group *lgr, bool reuse)
> +{
>  	int rc;
> =20
>  	if (is_rmb && buf_desc->is_conf_rkey && !list_empty(&lgr->list)) {
> @@ -1211,15 +1225,11 @@ static void smcr_buf_unuse(struct smc_buf_desc *b=
uf_desc, bool is_rmb,
>  		}
>  	}
> =20
> -	if (buf_desc->is_reg_err) {
> -		/* buf registration failed, reuse not possible */
> -		lock =3D is_rmb ? &lgr->rmbs_lock :
> -				&lgr->sndbufs_lock;
> -		down_write(lock);
> -		smc_lgr_buf_list_del(lgr, is_rmb, buf_desc);
> -		up_write(lock);
> -
> -		smc_buf_free(lgr, is_rmb, buf_desc);
> +	if (buf_desc->is_reg_err || !reuse) {
> +		/* buf registration failed or a pipe still points into the
> +		 * buf, reuse not possible
> +		 */
> +		smc_buf_discard(lgr, is_rmb, buf_desc);
>  	} else {
>  		/* memzero_explicit provides potential memory barrier semantics */
>  		memzero_explicit(buf_desc->cpu_addr, buf_desc->len);

[Severity: High]
Can smc_buf_discard() race with smcr_link_clear() and cause an RDMA
protection domain use-after-free or NULL pointer dereference?

smcr_buf_unuse() drops lgr->llc_conf_mutex before calling smc_buf_discard().
smc_buf_discard() removes buf_desc from lgr->rmbs[] and drops rmbs_lock, th=
en
calls smc_buf_free() -> smcr_buf_free() -> smcr_buf_unmap_link() across
lgr->lnk[] without holding lgr->llc_conf_mutex:

CPU0                              CPU1
smcr_buf_unuse()
  up_read(&lgr->llc_conf_mutex)
  smc_buf_discard()
    smc_lgr_buf_list_del()
                                  down_write(&lgr->llc_conf_mutex)
                                  smcr_link_clear(lnk, ...)
                                    smcr_buf_unmap_lgr(lnk)
                                    smc_ib_dealloc_protection_domain()
                                    smcr_link_put(lnk)
                                      __smcr_link_clear(lnk)
    smc_buf_free()
      smcr_buf_unmap_link()
        ib_dereg_mr()             <-- use-after-free on freed PD
        smc_ib_buf_unmap_sg()     <-- NULL deref on lnk->smcibdev

On a multi-link SMC-R link group, closing a socket with pending spliced data
while a link-down or link deletion event runs can hit this window.  Because
buf_desc is already off lgr->rmbs[], smcr_buf_unmap_lgr() skips it,
smcr_link_clear() frees lnk->roce_pd and zeroes struct smc_link, and
smcr_buf_free() then deregisters MRs against the freed PD and dereferences a
NULL lnk->smcibdev.

Holding down_read(&lgr->llc_conf_mutex) across smcr_buf_free() would
serialize buffer unmapping against link teardown.

[ ... ]

> @@ -1261,9 +1271,19 @@ static void smc_buf_unuse(struct smc_connection *c=
onn,
>  		SMC_STAT_RMB_SIZE(smc, is_smcd, false, false, bufsize);
>  	}
>  	if (conn->rmb_desc) {
> +		/*
> +		 * A pipe that still holds spliced data points into the rmb so
> +		 * it must not be cleared or handed to the next connection. Free
> +		 * it instead. The pipe has a reference to its pages.
> +		 */
> +		bool reuse =3D !atomic_read(&conn->splice_pending);
> +
>  		bufsize =3D conn->rmb_desc->len;
>  		if (!is_smcd) {
> -			smcr_buf_unuse(conn->rmb_desc, true, lgr);
> +			smcr_buf_unuse(conn->rmb_desc, true, lgr, reuse);
> +		} else if (!reuse) {
> +			bufsize +=3D sizeof(struct smcd_cdc_msg);
> +			smc_buf_discard(lgr, true, conn->rmb_desc);
>  		} else {
>  			bufsize +=3D sizeof(struct smcd_cdc_msg);
>  			memzero_explicit(conn->rmb_desc->cpu_addr, bufsize);

[Severity: High]
Can smc_buf_discard() let an unprivileged user pin unbounded un-accounted R=
MB
folios until host OOM?

Before this patch, closing a spliced connection returned its RMB to
lgr->rmbs[], bounding total RMB memory by RLIMIT_NOFILE, lgr->max_conns, and
DMB slot limits.  With smc_buf_discard(), closing a connection after splici=
ng
1 byte unlinks the RMB, decrements lgr->alloc_rmbs, and frees the DMB slot
and socket fd while the pipe retains a reference to the entire multi-page
compound folio.

Because smc_rx_splice() places the full compound folio into a single
pipe_buffer slot (charged as one page in fs/pipe.c) and RMB allocations in
dibs_lo_register_dmb(), ism_alloc_dmb(), and smcr_new_buf_create() omit
__GFP_ACCOUNT, a repeated 1-byte splice-and-close loop can pin non-swappable
kernel memory at 16x to 256x amplification on SMC-D (up to 1 MiB per slot v=
ia
per-netns net.smc.rmem, or up to 4 MiB on physically contiguous SMC-R),
bypassing memcg and pipe limits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D2

