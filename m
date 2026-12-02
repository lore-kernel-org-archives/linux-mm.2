Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88312606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=om0k5xNR
Received: by kanga.kvack.org (Postfix)
	id ADB826B05CB; Wed,  2 Dec 2026 09:36:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB28F6B0641; Wed,  2 Dec 2026 09:36:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CF416B0642; Wed,  2 Dec 2026 09:36:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7DD696B05CB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:36:42 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0A0B640353
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:36:42 +0000 (UTC)
X-FDA: 85499294244.08.3AE7D84
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 568FF10000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:36:40 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=om0k5xNR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796222200;
	b=m19kyFnuOAryIbMWMg6mxcGDdwca352Fi6Iu6auWM1N7AzmbfHuZ2dPOYKBA2BKtu8NPCn
	Z/SiEPTzcdS20sj4htaDxyIUcRzsqt1wp/4QR6osyaC4uq55ynQFVorV0iYFNGlq7nfC4f
	C+uCfXhBM9TZWG3hPo6Hht3qDC88AL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796222200;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ja2wqX8gfrDCvQrklIzyqaMFrkdLD7yk1+ak5GFn5gk=;
	b=7AJibnvMQJhyDVqM/V7XHZFHIn8dpab5Aw1GS3FvSinZCBHefo4Zoi+2JPRqLDb3PWyB77
	Wh9ineMhtQtrzSpCe5rxIr9PDTJihXc9Iyx8+o7TKYGoju6V0c7fINAJ6goIbSNim854zE
	tEfXtD+GuUKtEQ6/8ZQPobOCEQ9Lyy8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=om0k5xNR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 80492624CF;
	Wed,  2 Dec 2026 14:36:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075711F00893;
	Wed,  2 Dec 2026 14:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222199;
	bh=ja2wqX8gfrDCvQrklIzyqaMFrkdLD7yk1+ak5GFn5gk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=om0k5xNR574nF0hdgLVxkpLQ7vVKl3Q25VxDq6hDcFlEaYYJINDrWm067+D5Nac1p
	 Kwps76HsdX+udntKr8QIsc2Q7hXfp4ECi0avcYZqqB6NSRnMqk0c93eY1ep8Yhn+2X
	 N/yBueo0/r6LQU63NKl4142fZlRSZvO7yoKFlzhIuLTMxg6PAjG2qe6GxBCxg8sYkL
	 MbVbRhI4atmWPpIaG2xp2dHtXHJKd2P8hhfRI9J6SI1ujqwBrlVT9FvHPwxBcoT1sS
	 ogEftmfCkqAURGm8u9WF1mXoM76hnSdRANGw8gYBgMZ2KmTwi8CxRIQs+qZ8QyMzIk
	 QwkCPW2PhqLSA==
Message-ID: <sashiko-outbox-245968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/8] fs: Fix inode writeback list placement for
 switched and redirtied inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Kara" <jack@suse.cz>, "Christian Brauner" <brauner@kernel.org>
Cc: "Christoph Hellwig" <hch@infradead.org>, linux-mm@kvack.org, "Mikhail
 Rudenko" <xyzzy@yandex-team.ru>, "Andreas Gruenbacher" <agruenba@redhat.com>
In-Reply-To: <20261201143522.483168-10-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
 <20261201143522.483168-10-jack@suse.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:36:38 +0000
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 568FF10000F
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: xq5tje4qrh43swebdid1y6nenjkwi6u4
X-HE-Tag: 1796222200-71944
X-HE-Meta: U2FsdGVkX1+TbFStvf1Gr/rWlp/b3PeDRF+Fel/0Euy+zZZX+dxzBB4Qp3hQAcLAaDv6gyODwPcGOoG9hOxI3Q7rHDnsDQaSCVz6gN5yJ7WSidi4X2XWLXN2BUBqdaP+TenMCpQEKnooDgWqTsJLeX5/L3m7soGW//QGdY89rZ0MpP1yQQNpv/ZM6xxde+/jfF7lSD/2Cp2R/m3mQ4hzWHKyc1mQH7Vt0Tm+9JnwE8zk8YkZM7E4+Pubow6hzzcJEST7zb/XheuxiXQoufebPqWSHNlQeGttWenKRjICsneQJYvMouSVFnE7IcobxUkztAltWhZhw2j4jNtzhTHTPAxbHANKn/U26Septqln+j0UiJEyLK4Ej6ElTLbSKZjh/IqWTaSozlkuTPbeGABZGm9siIF5qiWGFdbGQG5a1209MOmBX8bqbBoHXu4fiFkGoGQrNJBVsvFbjp1h/jsGBnZaBsJaSAMpFIi6M9LIF5WIoOUqC8gwKWyBASlXTXmAHL6K35ayj00MrPwd4MECHPzPoPCm0g4vMDEOU8dBX3soz47VluKEDM7xBQFUG0L8HwQiBN4XfF0JKi6/NDNoxQcnJThq23Cv1O2vzTlr3TA51G6MjGbqQYynmsMPIcxyFZydb1bHd8J/SfXzF6YhAkrjUG6Y20CddpO6VbaroRiCeukUDB9T4Xy6ZumcSYofI8rVRKCNLElpTsKP9kZK56Wtrk2HoUyUn9UrRwcHK+WXyf/6uDudagt4mFmM4SI5aZaTQWQsGk8CO7xlCgoaDpmThXz6uHwsALvvaHY6JoLyG3K9Bcbqp01lOfB33gQwBsO1wqqZ3UUWIoclV+azTNiglh+B14rPCOpmX5ltQnFkABLhyr43R1SGLDVBqLUIZV7DUwDASEJo55knAWVIMoOFmSUWcHmQlTrktp64ChNhDoiUIFYrPWMchvlEcepHMz8Eb4X0amdLxp7GC2D
 TSJEanAX
 rvh3m6rRiFOnLkk6HliS3NTUkm52NfRQRDldDg4SsOYf6I7Lbxr2f2gw3Y0l3+w8PYRJv6Ul5+kUZ1CEdUFAx3tAs32ODZ3VqUmnPnXo7asMG6FBzb2YkMZJPA+/u/x4tdkqpg5SfTh/NHpVhg9/HKbMW2s5d8wdOl0LOi2shsSSTd/scx7eEkMyFS9swdi7DpOGJEOaSIQCqisL/kybCK/9WxBNhdjjfD0jaM3drAh/dw+SePcQkmFnvnO6aEMvCWL57UzOZGGok5X/hBo6OYoRZtlkuK6nmPWvsnVq/gX9tAWdhUzcJeRerphC+XvdJvO8uy5seKwXqAk/jcsrxA+L3lfhnBGyPyTdgYTOBRUOFuyTcLX8Znc9QBtRhawEicjuYZO+WU/QLVpFfn2FPSkQ+kaqFBN+pPbeRnG3Tx6l+/Rgv8R2tBLeawkYwJe0XHBMnA66ljef/roMhWsNMIf8DH2vrHLjOD60iJERQfPivlIzh7NhBi3M/C7/rL1wB9Eqt88Lwil4OcjMro0ZQitZHNLIRi/qZUiy9tzKi1RYTZFze+gmCO+j1sbOZ7tZO7l0M22StyX69eGIYc3VgY/Lbk3Dft167M7vBBlyqkGffkK/amt8bDvMa9tXVqC5gKtQI65iru4sUWPVFQiVzfpR2k/AmGK2NSormWfq96WjHXgJPbfQaQPpuwI9p+5f3pOaKvAEQoYG9a46kEK/A/Ja4iKpNnXzQN919HW1zJ7dnBu/uqlFma50QAb9Bva0mJevFAXNaFT4xr+AetrxKiLaMP8JlDeMt8VcV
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
- [High] fs: undeclared inode_add_dirtytime_head() call in
  move_to_dirtytime_locked()
--

commit 3ef967660439f9f374de899cfcacafdd5ea2e364
Author: Jan Kara <jack@suse.cz>

fs: Fix inode writeback list placement for switched and redirtied inodes

This commit updates redirty_tail_locked() and inode_do_switch_wbs() so that
inodes with only dirty timestamps are placed on b_dirty_time instead of
b_dirty.

> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 65b1af2879e87..ec65ec6e48e7d 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c

[ ... ]

> @@ -1542,9 +1541,28 @@ void sb_clear_inode_writeback(struct inode *inode)
>  	}
>  }
> =20
> +static void move_to_dirtytime_locked(struct inode *inode,
> +				     struct bdi_writeback *wb)
> +{
> +	/* If the inode is used, move it to the tail of b_dirty_time list */
> +	if (icount_read(inode)) {
> +		inode->dirtied_when =3D jiffies;
> +		inode_io_list_move_locked(inode, wb, &wb->b_dirty_time);
> +		return;
> +	}
> +
> +	/*
> +	 * Inode is not used. Expedite writeback by moving it to the head
> +	 * of b_dirty_time list so that it can enter LRU and be evicted.
> +	 */
> +	inode_add_dirtytime_head(inode, wb);
> +	wb_io_lists_depopulated(wb);
> +}

[Severity: High]
Does this break the build at this point in the series by calling
inode_add_dirtytime_head() before it is defined?
inode_add_dirtytime_head() is only introduced in the next patch in the
series, commit "fs: Avoid inode dirtying on last iput", so compiling at
this commit fails with an implicit function declaration error and breaks
bisection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201105733.1899=
7-1-jack@suse.cz?part=3D2

