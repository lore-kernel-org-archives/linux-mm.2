Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5467E606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sc5B39Vx
Received: by kanga.kvack.org (Postfix)
	id C3AE76B05D1; Wed,  2 Dec 2026 09:36:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEBD96B05D2; Wed,  2 Dec 2026 09:36:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B28586B0647; Wed,  2 Dec 2026 09:36:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4E76A6B05D1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:36:46 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 50B7C80343
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:36:43 +0000 (UTC)
X-FDA: 85499294286.04.3A64526
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id B7837180003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:36:41 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Sc5B39Vx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796222201;
	b=lKrDEe12nX0ZhSOujbP3yd1k2n2TWKVKYKmr/hCcifpzmP72fDGvU1mvi5omcTtOe6SrII
	/U0RsYksuk3lwzTbbMBO7o3Qxblb/fyKjEgRwm2lRzQYbIoFKFd3b+JoGiaYNGAvOx/n9r
	ev03NFIEva9vLnFMu3ufrFwm2m+2Cz8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796222201;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hbP8xOjH909Ds3MB8tjFZ1cF9Mvb/p59AQV4rWQ6IqE=;
	b=ZnK2xlo3q4Pb83AFwqNZ8IRfeIP45gYyBnz+tdFE6ASfqks32ddj1beRjaRcPbv0YViXqh
	l6dQ6t7ZJN+rJ3rnL3VSKpasNzAM7mVKdWSXJnyjL2Xn7ZE5XcF1EHCenjMJhltP+ecbsz
	3lKimertubMRgERBh3jrur1dE+6VLiA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Sc5B39Vx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 55EAA628A0;
	Wed,  2 Dec 2026 14:36:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D25631F000C1;
	Wed,  2 Dec 2026 14:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222201;
	bh=hbP8xOjH909Ds3MB8tjFZ1cF9Mvb/p59AQV4rWQ6IqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sc5B39VxaRVjubb5Ji8h0Zyp6Usg+vNRSQTw+aK125IkQO6f9Yc2nTihtERi/i+p5
	 yYYZWgxOHDTawjKU93fl2j6XM73vGfy2pv8/BFofDLCsdES2sx0C+TJHU9HMCO+yfK
	 zdyQewti7h67/K4lLZa8eKTg5dAHSdeIjUjcL0pOCaFTvUUi4s525POJzd6c9GhhdX
	 fkdSgZTjpZbqKnTvcLXPXQA/wPUS7tAXMc8pMuxvXpDnQMPWEQ2plR1MPh41YCZk+1
	 H22NXINLE+e1GqYUKNMme0NdDoSlEZLmz7wZ+tibmIM7fCcI0lCflUMCOt45aY8FDe
	 7mYHYIEEsYGog==
Message-ID: <sashiko-outbox-245971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/8] fs: Defer reclaim of unlinked inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Kara" <jack@suse.cz>, "Christian Brauner" <brauner@kernel.org>
Cc: "Christoph Hellwig" <hch@infradead.org>, linux-mm@kvack.org, "Mikhail
 Rudenko" <xyzzy@yandex-team.ru>, "Andreas Gruenbacher" <agruenba@redhat.com>
In-Reply-To: <20261201143522.483168-13-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
 <20261201143522.483168-13-jack@suse.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:36:40 +0000
X-Stat-Signature: 1bxodim4ru1oj5kpzrhtzbx55h943wxc
X-Rspam-User:
X-Rspamd-Queue-Id: B7837180003
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796222201-279554
X-HE-Meta: U2FsdGVkX1+z63TNwPDrvu4KLYs82kcbkKXal9nEMWgMjcIxjImn7DQbzDME6E8BD+z/Q/LdCAuqh1sMC8nKbm2azj1f6G7tPOKoA/ESIRu1vlERmyEqRE5B5QAsbkrlOvJi6Bj13544UFV+Ze+AMfEFSVcjYMmqWrnM05QIcKk12CHEV+k087YyXms702ASg798/aVXtZ2hCP+ZQEguzexwljfgMsT2QdYj2IpSnKhh7X3z6/Mjeuk9pva/p+/V5QN7wOL2WKj+g9i6twmFOAURjGamlo/4AlVfWuBEgpkX+2VomwZXSFA6Efz8vAyscZ64OOcR104xFiaKi1EOlls635kqMEyKCxCXoQl79DxGz2aqQjYSsdTEaKiyw868a3re8pXJsaeSbO3IgjFFQB+qssnMkWRymDZr2KiBHd6EFN19fd3OpKmPsqTwtH6PIZvNLQV/nwmuBtS251M7DVx75+4/zxaLSjXUIFmTDGsVe7m2V17Xlsg5pff/wDekIHkozZD7abPQyIBk4yp2QOfK67OkCIW9S3ap/tROCKbjFvtHflWHKXrmCB1HcAhk65oOeKEBNUtYQf8/kFqhnIv+SadaNWQLV4IWwPHlCDTUxnrCdIkiS2dtn9bmE900Bb42Q/U9dg/NCNjTxfexO5PGXi2gxlsqIdC5ql69YywH5xiTy0K8wOeqBgKoC17Q/l5ryqd5PpXghHqpVOClNDa+04B5wZ/HQ+5OtoQ0DanAPOn+julC6Z0qv7kEecXbkxeFiH/elKErgu5EOaarh2Yfli4OEDTheK/MP5+4OcycXc2Zh1vBOC+7I6O+a0wVYm6esiFQnc3EUZ9lDw6SyZJakG1H3dQnVWRfdN1gsG/ybSjqutp7IYqk9/Tpvf3MmebcpC86fz72ZgvrKKuTGJI7PljrlzVKfmRisZJQq51xNm40zcsnClx6Snhd+z/ZoRQDWxCqYlQYJFpi+CD
 xW+bjGss
 88a3/t3KPYA4aituIwqerUfjK6zXtGA0+65Rcd5MNSsuagNX8RddLbFgpy4HB3G1Ssa/vvnGa37jwVZx9ZXFpxFNyX6xz5fTCzaGZP63d3INZTUk/gqYI01Ez5liPJs/pNQOMJxFavXB+EWBbKW1owpk4SQoObevqnPkwrH5noY3ZBJLp2yZ18HxW7rJ0mTWQOvxRoSGkJ6go+2w9UgIXdMt2E1rDZahqgwc9Ut7dxPSL62YpSZCcNaZhwOxMz3qEQTSGnaDyUZzm+sLdhDRxOWMQM37Z/ZzCj6FXJN+D1ZYUFcbgLaqqT2qiC3C7h7YjV+U94q8wwZfjK/VHYdsiTtX60ydkd0iDLHhUYAcVjvV++Olsxp+o1IrGfQa3ZViS4EL+fQelSo0TpiqZv1+7164fYVFwGwLO018/RKgMuEvTqUE4tvsCRkX8Nap6IiC08vVW/2XPus2KbQ0mpok9pF1Q7BO02LIDqVZLjduoCm2CFSY7/Tx5tyQ83JYb/P85xW4sZqsNtdOs2jnaNJy4VFCXczU5EdoduWDSrb6fb/MMWE/4PPQkWCwxpeeeG8L/X4B3OnIVudVMw8MdGZi0z6cVZFOMXdkaSvRCzrCimUUi8oJAsRL2cUITAIk0/1HmCfnyO1GJwRZRCHSAZbJNidWDso4NmwBAnCgz3SCtLAniF3OoUZ+xlQiTdwzmK2ckUZVlDfaP+V1g7poE5kTQlfmBKTODzUfBtp5FJSCV2HmkvwdPzCuH0abHDYebTEstqWaB1BRADYQP7JfEpJfUWITuUA1setAB4i0g
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fs: deferred eviction of unlinked inodes blocks on frozen fs in
  WQ_FREEZABLE wq
--

commit c843e43a3dce9da35d7adae047df0c6b85fc0c3d
Author: Jan Kara <jack@suse.cz>

fs: Defer reclaim of unlinked inodes

This commit offloads eviction of unlinked inodes to the deferred reclaim
workqueue when the last reference is dropped from a memory reclaim path.

> diff --git a/fs/inode.c b/fs/inode.c
> index 1f2f31d0f055c..5dde1f9a9fb46 100644
> --- a/fs/inode.c
> +++ b/fs/inode.c
> @@ -2241,6 +2241,23 @@ static void iput_final(struct inode *inode)
>  	inode_lru_list_del(inode);
>  	spin_unlock(&inode->i_lock);
> =20
> +	/*
> +	 * Are we going to delete this inode while in reclaim path? Likely
> +	 * reclaim of some object (e.g. overlayfs inode) ended up dropping the
> +	 * last reference to an already deleted inode. Offload the eviction as
> +	 * it's likely to require memory allocations and block on IO. Since
> +	 * this eviction was triggered by a reclaim of unrelated object, the
> +	 * inode is already outliving the operation that originally deleted it
> +	 * (unlink, file close...). A slightly longer delay thus should not be
> +	 * observable by userspace.
> +	 */
> +	if (current->flags & PF_MEMALLOC && !inode->i_nlink) {
> +		LIST_HEAD(defer);
> +
> +		list_add(&inode->i_lru, &defer);
> +		queue_deferred_reclaim(sb, 1, &defer);
> +		return;
> +	}
>  	evict(inode);
>  }

[Severity: High]
Can queuing unlinked inodes to deferred_reclaim.wq stall a worker in
sb_start_intwrite() when the filesystem is frozen?

When inode_reclaim_deferred() calls evict() -> op->evict_inode() for an
unlinked inode, filesystems such as ext4, btrfs, and f2fs call
sb_start_intwrite(inode->i_sb), which blocks uninterruptibly once the
superblock reaches SB_FREEZE_FS.  Unlike XFS's per-mount m_inodegc_wq,
freeze_super() does not drain or stop deferred reclaim before advancing to
SB_FREEZE_FS, and iput_final() keeps queuing unlinked inodes while the
superblock is freezing or frozen.

Because deferred_reclaim.wq is allocated with WQ_FREEZABLE, an active work
item blocked in sb_start_intwrite() prevents freeze_workqueues_busy() from
completing and causes system suspend or hibernation to fail after the
20-second freezer timeout.  In addition, get_inode_reclaim_batch() pulls up
to 16 inodes across all queues onto a worker's private inode_batch list, so
blocking on one frozen superblock traps inodes from other superblocks in
that batch and can exhaust the global worker pool, hanging unmounts of
unrelated filesystems in deactivate_locked_super() while waiting on
s_deferred_reclaim_count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201105733.1899=
7-1-jack@suse.cz?part=3D5

