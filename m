Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89B23606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEXLqZDd
Received: by kanga.kvack.org (Postfix)
	id 926C46B05B1; Tue, 15 Dec 2026 04:18:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D7766B05B2; Tue, 15 Dec 2026 04:18:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C6D26B05B3; Tue, 15 Dec 2026 04:18:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 51A336B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:18:49 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A7ACDA068D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:18:48 +0000 (UTC)
X-FDA: 85545667536.22.0141F59
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id DE1E220015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:18:46 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WEXLqZDd;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797326327;
	b=LMAdqVwgY1GO6POIZPNEjPIPUEElHf4lHEi8RKanQBFMCK/+Xyg0mDybVbz0lC/vgjea43
	P0GB84XGJIWTHKidqBsL/2xUnzj466gSBNtYHoReJzTg9jHDQ1QJWVK5fByTmzNo7uVd0M
	hP4q5sDnhXaeNU9Ow2RG5Xt1wRoBit4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797326327;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i5zshbVF0/S6ZbjvhGRL3LYIK3nCohSq4iDQXDfGSUs=;
	b=mLnauh3PBeXkLwQ79Ou6Ph6WsBDBZqaqs6THsy2GQmfECX7i2/rJkvG0NSmcXIsn699j98
	INsnIaGCcK/iQ4VnfzZ0Iw8ZCTM6y44EL15RiG0iu8ailM96WIUl86/KagL3pJLf7bOt3O
	9o2jJUFxYZoGQj37sd6XapnTjGCj2fk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WEXLqZDd;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B30640A9D;
	Tue, 15 Dec 2026 09:18:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D4E1F00936;
	Tue, 15 Dec 2026 09:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326326;
	bh=i5zshbVF0/S6ZbjvhGRL3LYIK3nCohSq4iDQXDfGSUs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WEXLqZDdQQeMEXqiKPamv9jUy+GoIFDJGjYKz6nNoDbgjbyrGPUWWlpz8UJGkqKaC
	 NkVLknLSOeNMSwrZGYVwPnTnmAVR6WT6TAwjdktWAEPgQ3OTJiZiYv2EjSs/JshiUN
	 YGYXqAn+NnMke7uu3AbZyKI47CQiAqdL1b68I2qr+zOAFDTAEB404Nx1QY9gvd50jz
	 Cd/ZoPh0Mp+OuwDdSI7hLLdenjvcOXtMY5HHiFzomjTgqkdn7Fk/50LsEDDKYJM75u
	 QkW58HlZRPQjkXEVhoFOap79CO0jj2W6I0ok34xXdtabwbyvryw/Iw3KE8f544CJCg
	 6sFI3m1lGXanQ==
Message-ID: <sashiko-outbox-270288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] block: move FMODE_HAS_METADATA to fop_flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Christoph Hellwig" <hch@lst.de>, "Jan Kara" <jack@suse.cz>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Amir Goldstein" <amir73il@gmail.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Chuck Lever" <cel@kernel.org>, linux-mm@kvack.org, "Linus
 Torvalds" <torvalds@linux-foundation.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261214-work-fmode-cleanups-v1-4-5ca8e0129dc6@kernel.org>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-4-5ca8e0129dc6@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:18:45 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: DE1E220015
X-Stat-Signature: tg8hkjb3ba4fts3mth6bi4yxrtue5jto
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797326326-168911
X-HE-Meta: U2FsdGVkX18GFib4pbhJ+lWIRnjnGHK/rZR3zTaxO8dbKyr0bVn9EDut0u6AXNobgD3bMwQST/WmuysbJl/bYdPYH5nTdIvJJUoM1QHiigE3UWH4Qrxpt1KEyT6pRtTU8zE06GUmGlL9dWOJoOrB+2hbCci61J/v2D8wsvB5NoJZ6LK7TLB5Th1yCUnWmkwDEAh0EltKl3SIvlFl1Nz9WW78XOA1V6coliipQTjY9fbq33nT9Y+KBJnRDUIYKkbMklBnzFX65VOO4WPzGoBHZ3dIEIvzNpsAVIWcaN3W4TgJpegZ0xDrYfalYsOBU9pg2Wd/Yoa3hNk29bGWJAcifHG8SAXGnP9yl0wY2sj3NZLExBt7vI22BCQ0ZFvKzKJVfxfROPPP8wXeclyVw/fDgt/8dSJAa/82Bobtn8KV3exEnDVNH5W5xS0rUBZTZr3oCz2P23be1sHeN1k/sHnax6LMDmOpV985h++QD6hA8AzN5DCR0oRIeuOzcZvBMcxcUlKRA6LZmzAgsKjxY9nKH7y740blCvDPZ2grODGbcH7B/01WTcf/oYT64zoXFTNZzrY9tYFUti+gLto0g8dxwtwxsulgmP1cbySrQifLeIw4XPtKJnlTbbEyzX1ypZzFLbp0a57C0vKtXOutA/ghA+7Z28Dq0OvVFxKxlIGDJpVAqW5gH+LLPqdvPaYWYsyF6kwb/gR9sWtzrNnF7QGT7t0Oy0nYBLKRv8zckHVM520y4xblNL4nKAoSorTNdLZlT2avupR/oBISaa6ZwK6FkZU28cxw87N4ALQ+eaGmpwDgF7nhnJwHCKArsvCes5/fs6S6uJQNY5CWfhlzMdeXTseGLDNEe9icBTcxiZnNuphkk+CEWXIRnCjw5WIN6c2Xxc0403GcLqzC44/O4YzW/trvlWMXW/yoz6dYnRybLhcF7SWLQw9G8OAh7u9HvfvEE3531+q6yqmpl5lbLG4
 VbqCJ8T8
 LUXcapmJSb5AyXqb466poFYO+FDPps+o3W3cthde3ybWvJ4QOpadrYsfcI2J67TJh+jOZQQQYj7JeNd1H6RW0ldgFN53q2MW0hgwxPtGt+ZCSqf3IIC6EAAm5Mbb5IW+ya3k6PN+xndGQFJw4R6fc2XW8D/R+gE7M0PDKUNZfFgjEdsd4cPNyDOV4FXlWDRTd0Wa/RHF/Wl/26fPlwBNyvmkwDxTA5rAOGx0gkMYs1oRcwJ4PHFW+nahZzOF3qj2gyVMlE33N7yyD5zelVbsWPLNuwnUbi5sFIT6BD43d0Ym8MeVDXP8NjKD7URmcH80vezXDiqkhdtZdUAZGkBXOBtwQMuE2eT66y4NrQ/Uthqo8DkNzsvFT55hbW+PHidnh9PwAUD6IR5dABJ44/BvtIQgYh+vpW3KAyeoFpmRJQuna9ZRI75CNEtD+8rzEGeuFpxMAuAmtQ0kTX6TywXjzAXDaYFvmcVRdH8XGIyn0qhKFWIapjOk6IO286IgddoeCCMkUl+ADzq/epxKgwoNJBxRrriCIg08S/2dZuHjsvYJu5jDIKkJzCVdKQUNRLk0yxw+JhTKEp4slXHS/hadwfmtJ5i4LYosdyqgjx4kSiOqDozl0Co9/TPEi2hqD6WCKdSVE2IvG+MFU8OvtTOsBh4AaiZPXPdv6pT/3kG0TlozAhY+PuuCb0kGy1PYsjy5WSWlhUpM7fYKEBhjngdck9YXIXXJGmskJwWNYsqFyApjbSa91sBQbOiqkhTkQZl0MV1fuQP49h4pqKqs/TRWrtW4XxXPv25htnDOwcer8PL9MDQAMPbkpfJq+z5BsaeAhQbHr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] block: unlocked integrity reads race with
  queue_limits_commit_update()
--

commit 4482e660fddd81f1fdf496d4ac57f9a5a3b4001c
Author: Christian Brauner <brauner@kernel.org>

block: move FMODE_HAS_METADATA to fop_flags

This commit replaces FMODE_HAS_METADATA with FOP_HAS_METADATA on
def_blk_fops and moves the per-disk integrity profile check from
blkdev_open() to blkdev_read_iter() and blkdev_write_iter().

> diff --git a/block/fops.c b/block/fops.c
> index 0843797784139..1fb25c873aae8 100644
> --- a/block/fops.c
> +++ b/block/fops.c

[ ... ]

> @@ -756,6 +754,9 @@ static ssize_t blkdev_write_iter(struct kiocb *iocb, =
struct iov_iter *from)
>  	bool need_sync =3D false;
>  	ssize_t ret;
> =20
> +	if ((iocb->ki_flags & IOCB_HAS_METADATA) && !bdev_get_integrity(bdev))
> +		return -EINVAL;
> +
>  	if (bdev_read_only(bdev))
>  		return -EPERM;
> =20
> @@ -842,6 +843,9 @@ static ssize_t blkdev_read_iter(struct kiocb *iocb, s=
truct iov_iter *to)
>  	ssize_t ret =3D 0;
>  	size_t count;
> =20
> +	if ((iocb->ki_flags & IOCB_HAS_METADATA) && !bdev_get_integrity(bdev))
> +		return -EINVAL;
> +
>  	if (unlikely(pos + iov_iter_count(to) > size)) {
>  		if (pos >=3D size)
>  			return 0;

[Severity: Medium]
Can these unlocked bdev_get_integrity() checks race with
queue_limits_commit_update() when a disk dynamically gains an integrity
profile?

With the open-time FMODE_HAS_METADATA gate removed, an fd opened on a disk
without an integrity profile can now submit IOCB_HAS_METADATA I/O while a
reconfiguration such as NVMe namespace revalidation installs one:

CPU0                                  CPU1
----                                  ----
                                      nvme_update_ns_info_block()
                                        queue_limits_commit_update()
                                          q->limits =3D *lim;
                                            /* writes metadata_size */
blkdev_write_iter()
  bdev_get_integrity(bdev)
    /* sees metadata_size !=3D 0 */
  ...
    bio_integrity_map_iter()
      bio_integrity_bytes()
        bio_integrity_intervals()
          sectors >> (0 - 9)          <-- torn read: interval_exp =3D=3D 0
                                            /* writes interval_exp */

queue_limits_commit_update() copies q->limits under q->limits_lock and a
queue freeze, which only gates I/O at bio_queue_enter() inside
submit_bio().  It does not exclude blkdev_write_iter(), blkdev_read_iter(),
or bio_integrity_map_iter().

Because metadata_size and interval_exp are written by a plain struct copy
and read unlocked, a torn read seeing non-zero metadata_size with
interval_exp still 0 causes an out-of-bounds shift (sectors >> (0 - 9)) in
bio_integrity_intervals() and corrupts integrity_bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-fmode=
-cleanups-v1-0-5ca8e0129dc6@kernel.org?part=3D4

