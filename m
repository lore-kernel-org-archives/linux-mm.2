Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26E0F606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GT1GEZeP
Received: by kanga.kvack.org (Postfix)
	id 7DC9F6B05D4; Mon, 14 Dec 2026 22:05:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78B636B05D5; Mon, 14 Dec 2026 22:05:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C83F6B05D6; Mon, 14 Dec 2026 22:05:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 45B526B05D4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:05:47 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 90FB91A05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:05:46 +0000 (UTC)
X-FDA: 85544727492.17.7B2EEB0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id F04AC8000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:05:44 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GT1GEZeP;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303945;
	b=Iqx1caLpnoBcGGZoTH3YeZrSVwEtUmLHCQdYXAqI2o1pz4h+4SvW1QP6KUr/XdKYxDkYtc
	IPAoO3MxKQQSU3FLFRsR3d2ay5jW6S/OY42jyTAFmz4m0va/rZvaqdIp24hQDDJtn6jf/c
	mEWEYBoyA83AwQ12N1a4qcdFWmZbePY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303945;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z8EyBkndIEKxdd5RPQkW8+OPU9XTKa40iftOq9RaS8Q=;
	b=b6Xrt8EfueftAOYK79FiQgjU0VB0e+a6q0fsijRbmckwmOyMLyX2blssH156uDzDvqfh7k
	bzc9w37n5YfPqyuz6KbmAJ8GaDweVdQZpDfoj46qFRCelyY4jtLC82A3Mj6K+JFZZFKV8k
	pG8xntiWNjNII7CToEXoc4idF+We/6w=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GT1GEZeP;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D81361F70;
	Tue, 15 Dec 2026 03:05:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 682311F01569;
	Tue, 15 Dec 2026 03:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303944;
	bh=Z8EyBkndIEKxdd5RPQkW8+OPU9XTKa40iftOq9RaS8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GT1GEZePqZwDVjMKWSmmZkTKGrGr+dNpjjwIJgqy3GmlRuiDQmN/UpApGafekI3vw
	 C/qXjCrz19bdvm2tv6meHF/JDk03tifqQQOrYYKDuLLZMnAVUwS7EpHQgvuTEp1o2I
	 0kW42TNQIB0u1R9zkgyOAzeS54R8Mo9gJ0O7xQmMz5vi0Xp+CDkXHN7m3SVvFSxi/O
	 Gu5O/or7iZJfeN38+BDJRvDohDJS88HCgbU+WF7M8rNFKLsZ3niAQzzGSq02jqdPlU
	 6Kj4sOT8l6baLSZ0GE4ulleU7uDgENLrq9Yv5GPix7vW0xBpLAsk7DSUlAf1/KsGRB
	 FGSPltJ59t+Jw==
Message-ID: <sashiko-outbox-269889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sourav Panda" <souravpanda@google.com>, djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261214030448.2826328-6-souravpanda@google.com>
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-6-souravpanda@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:05:43 +0000
X-Stat-Signature: wh6g1wiqeqkdwzerq5pqozueuxwqh8mu
X-Rspam-User:
X-Rspamd-Queue-Id: F04AC8000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797303944-713755
X-HE-Meta: U2FsdGVkX18RHWYUNarCWkol4lK9n16X6gpd+xqrUtBIpE+REx0jHV0ZYl+Bz7XQoqAisg+hfmbh931kgxfSFP6SpvWnI9adQ8w8b+8sOlfwZuLUpCvgY4p7NXRbWjdJUq0XCF55iv+cS4Gb3R40BVZiLJSE9gBlW8gCesNTt+6mKoPhSilM/kl2MeaLSswlDG9KQE2KhgoHLoY+qiGl1F52Qrxng0rgtMFyljj9ifPEwHfgRrMlS7GE2kIxIufdfHPDLBGcGcO62c1N6xHY3yjkHtJ23s5pjWQrFYOJTG37MK0eSHFwP5YKUp5fbvuSOzYnKN50QKZTX5dmb+ztHUlrrti5fQBUgKAR2h+pzB6XxgLJwPJGOFs2Pvt6o58ZMf6+AtomqRDoVkCXCEh6G1/BD/N1+H7q6M0XEqNnoXPlQlJt6HHzCClKysBLgOd+hap0RkR+Eqempzf1KsFR0PK89O7LBhRrOrHYpVFd6hKo1H/Q60Cn2/S7avrbJIVJoddoOJeZ5IjQaCDiVhDfd/tRGri13ylnJB5nHfZV7aYxr1mArx2soRrEZS8jXAXg3eFn4CMiNoLvZDV8CAVg6SXHQpBY3E3jgHy2PDT+slPJmaMd9qayLIYXiyENvuzmtuPitaF9TLuBX4Z9kw5QlWJ52zOqXmXrHErM/RFM6Z5WpbVs2mjfcZqiF9tdM3t9hkkKmvrY3Btm9CcxmMjfdrAjJ6h6r51hJ2/m0G3XavcqJuxdUWUrg6O5tofKmwu97kNdYzloHSnZ76iTyfLPIWyzNbGldIPP/guCrAomjx2P30My1P1QpQ6dy/5ZknIi3za5Y0VXKDowkuqIfsj57FxgtnXZ6LSnWYd8Wvsm3WIZnljRcMpvFFxj8FJgu+qG0Q9veGz3GKE6Jg8SHtjI+Wqn4t4VR2yHO8EpMsfCyn1h+qr4eqaUPIaSRDYoBpbD9GvOTv8gQ4P5laTneb9
 GYUYEQSL
 fMW/RsmK9G4T4ivSaccyNOzHAsPb2FC4TwMdPxl84zZ55snMhpFE48If41qoMkzY5xui8TguMRzhTbuv5C8S6CTDBbEZEaGdFSVKRMjZ7NBeZoa8AvrZ15DUnjZET4tgRC8N5Z/4K3J5rHtRSVHGdrGy/jE1m152ccJ+fkkw9cksCv3YOFcirJ5fjGt7YeJ4822oiGci3bL/f58XCA9BaOZ9TcoMkyBSLYkUPNs033wvd08ri2Q5wHIJoJ7iUIaA78h2gfkcmD58bsAYXAm63TmK+ny4BlfVsIYhUhQXrUg+WxIVyM4n4pS1ChFSOv/rvaRoBRT15jhpSFuZfUVYcWFR/aHfRtkjtdQ+XGoMhKX0m95Ok3XjBgsB7W56qC/EqIuavLRimTZNOPRzPsMTIkD0TyIBRY4M7fxgelRVrlQu5UzAha6xpPFoz2F5VUFllU93cRcblemuiUHeHaDqPQD1LH+pp9b07R73t8ADTSH6aafVaUmgrWaG4qzTG+E9uXDX2/h4VS+0Hb4Wf5XAr54K/gil7IBq4LsB2Jcove5VJSLFqYnwwHXwlkFKemeHVq8+IIbhMI/BazFPzg6Az9+6zP3s0cedB+TdBXVmHqb7ERA/u3ng+peVGs5jkYb5V6lX2OFi5ef+jMkzBV7SyS6WHThfDeXsynKzywi5ecJBm4aZGI4p/lR9CCcZNKQh50mCgWw7agPwYqLsINO0OtvuZ8bLQY2n7iTQ6a/VCP6LZrBP9hW7DUJvJSCZ3kt34pjviXQu2KggDKiLE/ZIQpwvFZwXW5y7JTfdIRxvOD/FwjkCGxF9DTm3lXA+90KvuyTPvHMJjxXLIu07H46fEvX1mKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] vfs: vfs_fallocate() enforces hosting fs s_maxbytes on
  character devices
--

commit 6d13bf4529f92542a200a3e47ccb0d1a3df67cb7
Author: Sourav Panda <souravpanda@google.com>

vfs: allow fallocate() on character devices

This commit allows character devices to pass the file type check in
vfs_fallocate() so drivers such as device-dax can implement ->fallocate().

> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..95ae2d2c1f075 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t=
 offset, loff_t len)
>  	if (S_ISDIR(inode->i_mode))
>  		return -EISDIR;
> =20
> -	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +	    !S_ISCHR(inode->i_mode))
>  		return -ENODEV;
> =20
>  	/* Check for wraparound */

[Severity: Medium]
Should vfs_fallocate() enforce inode->i_sb->s_maxbytes on character
devices?

Right after this check, vfs_fallocate() rejects requests where offset + len
exceeds inode->i_sb->s_maxbytes with -EFBIG.  For a character device node,
file_inode(file)->i_sb is the hosting filesystem's superblock rather than
the device itself, even in drivers like dax_open() that redirect f_mapping.

If a device-dax node lives on a filesystem with a smaller s_maxbytes (such
as 1 KiB-block ext2), mmap() still allows mapping above that limit via
file_mmap_size_max(), but madvise(MADV_REMOVE) or fallocate() on those
ranges will fail with -EFBIG before reaching the driver.

Character devices without ->fallocate() will also return -EFBIG instead of
-EOPNOTSUPP for offsets past the hosting filesystem's s_maxbytes.

Restricting the s_maxbytes check to regular files would leave device
capacity checks to the driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214030448.2826=
328-1-souravpanda@google.com?part=3D5

