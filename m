Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25A8E606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+Hs/JGQ
Received: by kanga.kvack.org (Postfix)
	id E6F806B05BA; Thu, 24 Dec 2026 07:15:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E478B6B05BB; Thu, 24 Dec 2026 07:15:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0ED06B05BC; Thu, 24 Dec 2026 07:15:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A5F956B05BA
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:30 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1B86CA0C3A
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:30 +0000 (UTC)
X-FDA: 85578772020.27.18956D2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 254B44000E
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:28 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="I+Hs/JGQ";
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114528;
	b=l3qhHzA3jgS+86Zj5gvBip48ho7kjq3+lJdzAtTasGbod79kfyou4oi61DE0UxZvInaZVO
	sD88zWSSjRiXWQ5+ExF2uMyVp0wxvbEy712mGWrUHxyIgt/tiEtfGn+Y0lfC1qL5deMSPc
	28gZpHt3e3kaDEShd+nur9B1V8dcc8Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114528;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IPpyInDgiTb72Ix/iHIo55+DZL34e95uFO7A88fqZrg=;
	b=3NfNeUNbeRUvxQ/3NvaMgzRGQnJful3tPoHYazUtHYkr5JqWZBN7ROt/coayw+cPyJKXt1
	FUQKadHlrbbRvXG+K15PkxCpULgwT6+eWNNYy4zVmRI6ov4XKazm/xOSxhB+lS5o0fXgko
	hF39kdFAJ0YGYzLXztN9IjEntH1UBIo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="I+Hs/JGQ";
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B8BE561405;
	Thu, 24 Dec 2026 12:15:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755521F000D9;
	Thu, 24 Dec 2026 12:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114527;
	bh=IPpyInDgiTb72Ix/iHIo55+DZL34e95uFO7A88fqZrg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I+Hs/JGQYnjcvJEoUMFSylxhkGPHP5F/Ybj7xQVfN1P2HnR4/X8Madr8KcjiklKIy
	 zSJQ+ofYI4cyM7jdiE2S+RLdnlU45LV33DuH5B1dd4JVG7GQ17PyPJfxvXNat5Ac2y
	 zVNaz/mXJR8LHMHCuL9fMiXwnypFzaWNcsZdIE/baKaJBCdqJNGX7IuJTclfSrQHNf
	 1JTTvLik8VDUdwYGTZX3/gZN85RQ3+dGBB04p/UKB5FZ7iKo89C2Bvv26jctSvkB0y
	 edk6TZKmuPvWtqzgyaan3Ga14tGi/D14nPxMaJTpqRiJc7NTaP2mbd9mNEuKkenSTR
	 LzVY8Yiq9Elbg==
Message-ID: <sashiko-outbox-287292@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 11/12] quota: wait for thaw for Q_SYNC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye Bin" <yebin@huaweicloud.com>, "Jan Kara" <jack@suse.cz>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Chao
 Yu" <chao@kernel.org>, "Mark Fasheh" <mark@fasheh.com>, "Joseph Qi" <joseph.qi@linux.alibaba.com>, "Dave
 Kleikamp" <shaggy@kernel.org>, "Hugh Dickins" <hughd@google.com>
Cc: "Ritesh Harjani" <ritesh.list@gmail.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Christoph Hellwig" <hch@infradead.org>, ocfs2-devel@lists.linux.dev, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>, "Heming
 Zhao" <heming.zhao@suse.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-ext4@vger.kernel.org, "Joel
 Becker" <jlbec@evilplan.org>
In-Reply-To: <20261223115636.275396-12-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-12-yebin@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:15:26 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 254B44000E
X-Stat-Signature: d8ujrpxp7ekxumfmatmqyhnssewck36x
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798114528-701128
X-HE-Meta: U2FsdGVkX1/DPoxzBbLyZj3wDMEHYz2hVrbI05f9pcbCVMCyKsleB2XjeMH6LpFiqvhm5quiAnv0aPNHyrsznhV3emYNbw4DMHUx8t7ibDeObKNn4qMrGCabmgYjmOB7K/OE56C9qfQIXiLxiQZj9XMs2GdeqhdhcY8YgLyBIpmS6FJEo+5awcbg5148wBkp2hFjE8IUT3hD/dVB/7UVm1jCZE23paJ4RI4enpIXEh8C1PF+i7HZRf9OZ9rEZVAX2I9E2XV2gmSZd6ox/k7HGXSMBzPNV0su9K+Zc+9TLrt3D+5PoyT5j72XswIqWNOZsRK3Tk3B7nfF54uXBgmsebQwoIAkp+dqFqBhgVOpNFP/33mHdOoMGZCBInmrh4luzGJDWgJsIp/B+SkZp6CdTOLsXVKE5qqBtDFHvld2tmwqEnthjskFljJ0Eao+iP/49/B9W00SAf9m4ePv1EIr7TiLTYQC6iyXeKnNiNcNRQYdg+9waZJkM0C1mBzKDDHIDRHgeXXHgHfmsY4/IZmfabYGNQ9H33nqhg9uIaCrY4jjjm4vApxFUNBSyvdK56K6Z3Qw8kXqPOFTxWsCRfR7xJcly7J2QulkST7JIaurBnCrmf+xjhf5nxZFWAG9XouQruKtVX0ysIBByyr6hQHlB94VgNor6iODSTxdL5p0fyq881MQjYD//z9+vfJgXphegYLhohXJc01vpLs1PuUDpip2BGQUJTQja1jx6mitz7u3I/XoeM0rulxhwMjFy6iEwA6ykDuGnFfvb99o2yP3M5LaE4glq2TPXzOHPpjHoWR0f8GdrwLN6rpuD2lCfnDpRHAA6DAsB2J6ESN8/25saTnpyizH0woUwKpwZukTKdiomBwLvv42oiG3yfqSNthGeJJpw2prXGayLyS28vEYh6fUKbEIr0XvYS8aQYDsdLd+M5OmZzLntJHzoYimDlADAR6/u9uh7Om4LiUrbUA
 DKOjod0A
 5lCmILg96qkXPLuo7JL42gbGYfYifIRooYX2qteUYUkMqwvk1sgY4QbRG1+KXUbJxtH8+d+ykZxwIieZlUj9XhPsYbLbtiVfs/uKLAgSO2UdAaHgz8gj7RHBjns9+aXDFUAvxSWxCSx429nNO2R+LLbAarWxKmRdyUH4TWQI20Igg6pF3vfw174Y4g7SEvb7fKWuWKTQ0Rt9EvV8mX5rDHxrlxZOnRpOPuJgb/cOH+AOYU+An7WMiDs2lzVucAaXCCLawyPVHOICamw8JzJy/ZmCZDxshQUDYnrM0JLKafDBIntRRt9WAQvBwg6l3LMHXrmsKW9egt+V4aE2Dr0AejpDMe+T6nhlmuWWrdvw9x6GtmP9QZZRQj5Fo4UFvuOek4LUxbjhFRvn1LgSTlfKT3ho8UmCCnpHx/uupSr9e+8HRYfd4/Iv96JYgen0L2b5cBTYzqXNhO0TP5PNAXbAzNMwUHRUkyFyDQeQapQe/TFjCk7UDEKqPc6t3KwiqGiWC7xDYgJIV5mONV8dXlsH81BmBp5sEX35fOzPWGHazI7gjf7Hhj4HJ+tsKOlObr1U7uukrjxfJ71FGp24fGKyc3REkodI/A7P1cjnuqUHmDaACENdM/dwdZ+WHG9xHzHpj1mPRPmwewAvkSoYjgZge9hlorgRRJ+C7h50gyo2HgG6u8DM7G6WfT+rKi8900t25IGSgoSMvlSE7+9pyAEg1LcTb6P6Awvgz+FNh0+FJ0WRIZaQ73G6xkbO+5l8Pouezst8BS5KMGH2Rw0zBULmg5+9BWV7pTFHDmO7ZDXTHYpNV+BqXB1HlovK98HxElep9oXGxWBWcl0xYBvZu/5CPAxjGh5ixgItn2zoN2B/wtgC4iw1MYXLbMOWP2xZJ1Eb1cDVjy+kzeRBU2r3JxjnE+688aOZC0xcfhjHPh9DWHrOPTowVQLVeiPzjya0TlAzd6pXXkfV6CjklRMc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] quota: quotactl_fd(Q_SYNC) fails -EROFS on RO mounts and
  sleeps unkillably
- [Low] quota: quota_sync_one() skips SB_FREEZE_WRITE superblocks before
  sync
--

commit 11acb7aa87118acc1b1b3e7dd845865af5469113
Author: Ye Bin <yebin10@huawei.com>

quota: wait for thaw for Q_SYNC

This commit classifies Q_SYNC as a write command in quotactl_cmd_write()
so quotactl() and quotactl_fd() wait for frozen filesystems to thaw, and
skips frozen superblocks in quota_sync_one() for Q_SYNC without a device.

> diff --git a/fs/quota/quota.c b/fs/quota/quota.c
> index 791cb0f766d38..60c8476e5f688 100644
> --- a/fs/quota/quota.c
> +++ b/fs/quota/quota.c
> @@ -55,6 +55,13 @@ static void quota_sync_one(struct super_block *sb, voi=
d *arg)
>  {
>  	int type =3D *(int *)arg;
> =20
> +	/*
> +	 * A frozen filesystem was already synced before freezing and must not
> +	 * be written to.  There is no way to wait for thaw while iterating
> +	 * superblocks with s_umount held for reading.
> +	 */
> +	if (sb->s_writers.frozen !=3D SB_UNFROZEN)
> +		return;
>  	if (sb->s_qcop && sb->s_qcop->quota_sync &&
>  	    (sb->s_quota_types & (1 << type)))
>  		sb->s_qcop->quota_sync(sb, type);

[Severity: Low]
Can this skip syncing a superblock that has not been synced yet?

In freeze_super(), s_umount is dropped after setting SB_FREEZE_WRITE to
wait for active writers, before sync_filesystem() runs:

CPU0                              CPU1
freeze_super()
  sb->s_writers.frozen =3D SB_FREEZE_WRITE
  super_unlock_excl(sb)
  sb_wait_write(sb, SB_FREEZE_WRITE)
                                  quotactl(Q_SYNC, NULL)
                                    quota_sync_one()
                                      return;  <-- skips before sync
  __super_lock_excl(sb)
  ...
  sync_filesystem(sb)

During that window, quotactl(Q_SYNC, NULL) returns 0 before dirty dquots
are flushed, or without syncing at all if freeze_super() later fails and
rolls back to SB_UNFROZEN.  Since freeze_super() holds s_umount
exclusively through SB_FREEZE_PAGEFAULT and SB_FREEZE_FS until
SB_FREEZE_COMPLETE, checking sb->s_writers.frozen =3D=3D SB_FREEZE_COMPLETE
would only skip superblocks that have already synced and frozen.

> @@ -776,7 +783,6 @@ static int quotactl_cmd_write(int cmd)
>  	case Q_GETINFO:
>  	case Q_GETQUOTA:
>  	case Q_GETNEXTQUOTA:
> -	case Q_SYNC:
>  	case Q_XGETQSTAT:
>  	case Q_XGETQSTATV:
>  	case Q_XGETQUOTA:

[Severity: Medium]
Does removing Q_SYNC here cause quotactl_fd(Q_SYNC) to regress on
read-only mounts?

In quotactl_fd(), quotactl_cmd_write() gates mnt_want_write(), which
returns -EROFS for both MNT_READONLY bind mounts of read-write
filesystems and normal SB_RDONLY superblocks before do_quotactl() runs.
Previously, quotactl_fd(Q_SYNC) returned 0 on those mounts (and -ENOSYS
or -EINVAL on non-quota filesystems), matching quotactl(Q_SYNC, special)
and syncfs(2), which only return -EROFS for sb_emergency_ro().

Separately, on a frozen read-write filesystem (including filesystems
without quota support), quotactl_fd(Q_SYNC) now waits unkillably in
mnt_want_write() -> sb_start_write() instead of waiting killably as
quotactl_block() does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D11

