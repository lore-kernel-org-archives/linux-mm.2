Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E517606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 13:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NW0/Wvds
Received: by kanga.kvack.org (Postfix)
	id 9FD7C6B05B2; Sun, 13 Dec 2026 08:58:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9AE016B05B3; Sun, 13 Dec 2026 08:58:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C37F6B05B4; Sun, 13 Dec 2026 08:58:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 63A586B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:58:28 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CF3BF120D94
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:58:27 +0000 (UTC)
X-FDA: 85539114654.13.B8695D9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2CF3D4000A
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:58:26 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NW0/Wvds";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797170306;
	b=v61q5g+/IhnGGFfxbfWyLF1B8+N62DE/+EnftWhe/uLOthu3rKN+OzBI+/uEFIqV+WWuPi
	cpnlLvUEBI4H3T53kzCHwUhtIVypH0C5ohdxoc0omIEg8asUR/RuwofV9variPSY2KjDAf
	ZE31cVdmE7D5kXqrlYwa9rAJHBb3VAc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797170306;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R+Mhss49pz+/RkvXf+8V4s8eKglUhhzkOMzEUdburrY=;
	b=0eytiTnF7xAeoWXHpK1jFO5OFYelANKyvk1qSLECOawNc3VihJSQdkloiNMhVr4F2ssaMK
	/OrXX9Hsrx/3cDyBMgh/ejbcS4rQR4VgdQz//8MXe++Ad18843DHcn98bOn1tDF52RWYuf
	omZOMfkNYfXXsXaXBD4YhE11bbg5ME4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="NW0/Wvds";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6241343ADB;
	Sun, 13 Dec 2026 13:58:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C341F00936;
	Sun, 13 Dec 2026 13:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170305;
	bh=R+Mhss49pz+/RkvXf+8V4s8eKglUhhzkOMzEUdburrY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NW0/WvdshxhQCxC4a06Zd2N/Mnf4VR6X3y3fKX9KgFZaJfxbr6y+McKpnnm2BE7ao
	 7XFRopwZUHzwVut8hT8oU/FpITiDev4bvMiuzjHJTGLg/s3V99qPTAsQIm3FUYuSKg
	 50isyjDBjsCdtiAtvOcORFdpBFjISFHeEb+qDF/8cU9AmtDNrL2TaET3KngJaduQ+p
	 6s8Mw9DFgP3bW+LaRwACThB4Q6/0AOq6fQv7GYJuUO3O6ya633nvFZ1xfVY5syYsBa
	 oKMzfaqrKQ/eVAsafi8BARQ8VsyWm62O+GXHmwKy9nlA4W11nHemBJbX26niSORO5u
	 eciQPMPVWLvAg==
Message-ID: <sashiko-outbox-266836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 2/3] ntfs3, ntfs: extend the initialized size
 with iomap_zero_range_killable()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>, "Christian Brauner" <brauner@kernel.org>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul
 Lee" <hyc.lee@gmail.com>, "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>
Cc: "Christoph Hellwig" <hch@infradead.org>, "Michal Hocko" <mhocko@suse.com>, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, "Baokun Li" <libaokun@linux.alibaba.com>, "Jan
 Kara" <jack@suse.cz>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Zhang Yi" <yi.zhang@huawei.com>, "Carlos
 Maiolino" <cem@kernel.org>, "Andreas Gruenbacher" <agruenba@redhat.com>, "Sungjong
 Seo" <sj1557.seo@samsung.com>, "Yuezhang Mo" <yuezhang.mo@sony.com>, "Zhan
 Xusheng" <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs@lists.linux.dev, exfat@lists.linux.dev
In-Reply-To: <20261212-b4-ext4-eintr-v4-2-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-2-08bf52277046@northecho.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:58:23 +0000
X-Stat-Signature: 1opsz4z4q18bhhe71y4udzyc4hq15771
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2CF3D4000A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797170306-785119
X-HE-Meta: U2FsdGVkX1/KltIVQ4BbYHAaweFsTYsy6hPUCQpTt+EDaXU/AE4PygEBbkJ17PlsqUIarCEOxGpcxRH8wSt3Fgc0jA9OY5qYUT1v+nGmGIkqdnhqCUQZxny+ejUfgV7zNNiv3+Fn1i2LSNkfniy+PnYoZ9KRgQV/4m9BsLcL8eBJNcix5T2D15i2EYLZgKfVKxvlRFNKUTfpN4LyuVgn7kO9owz/I2FyJVG0g69HzsW2p9CgIg4a1tsj+Jooh7ImuacIAuiGr2CsrQeyKW1F13AUml4xyap4IGssuidkpFHds0NllCXrGXgow+9CZXWXJbYnqajKIudHo2INP+ZRoMyXAqSeGD7rkyDxs9DmBxJGIeXwkwfe70dOah4kaB6PRW09f3r2illnC1kyl4kPpHTEfeGE8jh3AG4HCnx/upiPTF1Lsr6YD9FhPMM38LSNf77oqFGUeYaMUWtvGPy6/Jmju6sYhjGbldgSathxHainSOCRhdf+1OhNeUI0BjJ/Wc0d0wql+Z7psFM07zT/5UQ1Uw8qd7N/b2I1l1W0TUoeqyVq/+IncVuND6FF8C0eIM5ptYsengzaB/CCg8cl+7Qd1v0UNyrRAwp4dVGW2GzzD3pBkRs/Mvksctrch+Ad5UkhILWNO+fGeJn7mVi9seh+ohKjj0POSriY+pdPULUHo1pQvVtc9wc8y9JxjeUXD+Xc5xXuKMwlmN1NU9kjiV/of+mM8GNrQnoigkfMHsusZr5hUG2lrx7ib6K4AKnyFg7o5VfMPm5sM2m9pbhskNf0jTPpo/ouIZVTsCyo11OR3qIrSAZ0ejkQVPDv4KbGiT/m8rnOquTT/H8khf0g9K62RFc5q0lPy/hEXefvEilxCzu3GTh38kqhRlgSz9qtuSfybyUm9u5JcYDY74YR5UwxqSRv5Dx21/y+WWKwJR9axamjz/C/2YdLlAybTFzFgNGoJABph19XqJ6/t01
 8T9I3xv1
 rMhqQd/bKn3zdGu2cynoXAXF3gPl8+kTEQjjChT7U19w0B0RsbyWCGeIyl9X61V+VRE8puJnilsWtya5KYsnk2rpShk3DLekQC+RE7L8T6vl5OnCzMg7/70+KNodrYX6QDB31bTWBrYst9Le0xqwxUdmQiX5QMX588ILmIjoweunHnnCUYFjnRmX0sbu1c9Jzf7NdXk+pEsKfgGIq48JRxuY2Sn1rD7ZJ1kqA35NxZeFOHXbgwJYX4j3DJZbyTsPNl7Co+Lu6fj7F9Bo275OQsCSF+TQbZjnBaBspdwsSjgRV8zRZLSy8FpfQw5aZssdTG1b/5/cbxtKOZ8nY5QK1DpDZ/AorO1uu5SIHVzMQa6FFS0e/hPp7HyXuNWbBMiGtpgID8cu9tr86Wet7w6j+x0uStCgJMs5hsOwPmEBuRHHuqmsfJNGDKgE2I5ylUiPNyqFia8Ho7527yyAJhDUDHlyfeHjgX9NTA2AX6Eue6RFy/KjRu8X6iVhTAmHUSmoGKnds+BtUODXoqkPGgKO3B49H5ZidZAWaSd/4t8jWIH2+4GG1XmMCq+PD96w/46cn4qCebrtpUNe+Kag05YcQKw55vduBmS++KNpx4F2Q6d299sBNPRdDh60sa5aebsWVdVXmCGgx3uThzWANuJ2lWpt0uNDTW/Hs/rQO+MUxaH+0A8RHQyBZdAD+Rjq9JwOKlaFdH06TMe2TsmdTKgLC4DvJG+6VoAeD7AYXU6YgsR+xWwroBuomqQp0XurnACikO9EElAm7ahcfVSsWBVjHFRa5bz6yN5AC0EdwTYCxv6+2tpkVHd1IVpCD8T3W9abg8aNUp46+oiE+/91XEtIEvBYCV4h+5P6bUxjKDmPfxbJwH4jWolRweuRKDyF295B01RbNLWQzrfn238o7iGnLJdfyOs3yPWdhl2Ba3RE21HJzySSdXWTS4MKMddS4sshHeLin
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs3: ntfs_fallocate() punch-hole head zeroing not converted
  to killable
--

commit 3255ccb34f33f73537fb2394b60bb4e19a51203a
Author: Christopher Lusk <clusk@northecho.dev>

ntfs3, ntfs: extend the initialized size with iomap_zero_range_killable()

This commit converts ntfs_extend_initialized_size() in ntfs3 and
__ntfs_extend_initialized_size() in ntfs from iomap_zero_range() to
iomap_zero_range_killable() so zeroing past the initialized size remains
interruptible by fatal signals.

> diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
> index 6c84a3e1c7fea..9866c2e1b055b 100644
> --- a/fs/ntfs3/file.c
> +++ b/fs/ntfs3/file.c
> @@ -318,8 +318,9 @@ static int ntfs_extend_initialized_size(struct file *=
file,
>  		return 0;
>  	}
> =20
> -	err =3D iomap_zero_range(inode, valid, new_valid - valid, NULL,
> -			       ntfs_iomap_next, &ntfs_iomap_folio_ops, NULL);
> +	err =3D iomap_zero_range_killable(inode, valid, new_valid - valid, NULL,
> +					ntfs_iomap_next, &ntfs_iomap_folio_ops,
> +					NULL);
>  	if (err) {
>  		ni->i_valid =3D valid;
>  		ntfs_inode_warn(inode,

[Severity: Medium]
Should the head-zeroing call in ntfs_fallocate() also be converted to
iomap_zero_range_killable()?

fs/ntfs3/file.c:ntfs_fallocate() {
    ...
		tmp =3D min(vbo_a, end);
		from =3D min_t(loff_t, ni->i_valid, vbo);
		/* Zero head of punch. */
		if (tmp > from) {
			err =3D iomap_zero_range(inode, from, tmp - from, NULL,
					       ntfs_iomap_next,
					       &ntfs_iomap_folio_ops, NULL);
			if (err)
				goto out;
		}
    ...
}

On a sparse file, fallocate(fd, 0, 0, N) allocates clusters while leaving
ni->i_valid at 0.  A subsequent unaligned FALLOC_FL_PUNCH_HOLE near the end
of the file zeroes from ni->i_valid up to min(vbo_a, end), advancing
ni->i_valid across the entire range via ntfs_iomap_end().

After commit "iomap: don't stop zeroing for a fatal signal", this path will
no longer stop for a fatal signal while zeroing an arbitrarily large range
under inode_lock() and filemap_invalidate_lock(), blocking process
termination and stalling other waiters on the inode until zeroing finishes.

Because no clusters have been punched yet at this point, returning -EINTR
via goto out backs out cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-ext4-ei=
ntr-v4-0-08bf52277046@northecho.dev?part=3D2

