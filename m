Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AE11606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 18:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNBz3913
Received: by kanga.kvack.org (Postfix)
	id 32E196B05BF; Sat, 19 Dec 2026 13:10:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D2076B05C4; Sat, 19 Dec 2026 13:10:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FB7E6B05C2; Sat, 19 Dec 2026 13:10:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DA8426B05C1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:32 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5366640E03
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 18:10:32 +0000 (UTC)
X-FDA: 85561522704.13.7E71B55
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id A1017A000B
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 18:10:30 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jNBz3913;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797703830;
	b=OqZ9Xmy2SFXMiiRuJPXYIO8E/QrjME8fsnqz0fDmCLbdG4jxUX6Mh6aIUFqvDHFLwuYpLu
	PGZVAZusmSqs9cYg3WlZglqLs3SVjA7eLq5ayNQZKNbHeDsHH5yObcboJM538mLDtQ+tJ1
	Wqtp6laMwYVdX8LtaOpS27aGSdxMYrM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797703830;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dalHwAGS+uSWhbxVd56p5p6jQqgtHfMzjN3Dg20PQe4=;
	b=uWUZDTfJuJ6kUT/hkDDkJu4hd0w3AuD/LnAIIW2N9jqAD5IjYNP9wzmAAiz6/q11dnb1Gw
	jiYU5hxDyczvU4ROZr9dcB2M3jBXc9awtQcGTnkgir1tqyLa7e8iRS1Vq03Tx9VweTvgS/
	GVDLZ67N0r2bTDQdilC4Cnx2VnicYB8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jNBz3913;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1EAB24074E;
	Sat, 19 Dec 2026 18:10:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B55D1F000DA;
	Sat, 19 Dec 2026 18:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703829;
	bh=dalHwAGS+uSWhbxVd56p5p6jQqgtHfMzjN3Dg20PQe4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jNBz3913LDft/cO0mJSZZsVp7MkdXNQFuJqr0e7TT84SpG8v64/ai9H89Muac4/O6
	 eEbrMxvYErTJOe3rqdwVzoPgZc2Vlo0KY8KYjH2SMWoRuCdaQgUZBaSdjMxzC4drBm
	 2yPT3GhQguyHNlLUsJURgvoZ34bsuSE451Mz5zTrtXri1mW4RoA3Mo0QFuF/ZqOh+q
	 rIC402/dxS3AQgkAZf7Jc7MT/e1+Tt73hGUAruh/sg4OGsDFWOo7fDkuVIMz7Dv1JP
	 6fz0oG/YbTtL8JdfFlV+gOqI7r/4a/bk85U66s9b62LNKrwKBlBx6ywJelKSuL+6o+
	 HTIXDcYbpbyeQ==
Message-ID: <sashiko-outbox-279756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] qnx6: fix 32-bit directory page offset arithmetic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, "Jan Kara" <jack@suse.cz>, "Ryusuke
 Konishi" <konishi.ryusuke@gmail.com>, "Christian Brauner" <brauner@kernel.org>, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Matthew Wilcox" <willy@infradead.org>
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261218180946.77-6-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-6-ndokutovich@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 18:10:28 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: A1017A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: gzqr8haera6g47oupt1bihtgta8a3u9a
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797703830-627476
X-HE-Meta: U2FsdGVkX18zrhfwdzxAzeHlICjbeJmiRMsEdIJ3oulaiOg+h7wZGzBhGdJO5Sq2+lBo1nW+6q6LzeSr1ceBnylAXkdppTrBsH4zFq83oOZaLgpHMj07taWoDa7DOH1bYtRXCNXb8MG+25wzCJYAa7Awf4KRXbvWHybOn8HykSx7B2N9gBCs/Jqw/wPkgpGRbS5pEq5bUtVs+LWLdh28rQwbqk4aWgDweo3dUDgxjGdCYrQz9a14JGAQmDev+T+829p+cPhCNSdbVhtK5IXvCjVs/PhR0TrnCCP/QzRuKY2FVZ1tq/SMjgKcX7R4vfxX+Xj9RN3VWz/dvgD9lWAUaQQZyl7OTepiuhDy1cbcy8/NEzw8zNtIE6bAL9N2CNJ2LHFkjD634E5ep/UGUcwFK6HqC/b9snCzACEN7RCDemdWbBpTL5C34Qa6d1yeclH9ctRcn5CYNRQYoR4AZ4tOwjftDC7VJ8uggXU4b6PAocSkHCLFcbOV8VZR+jkRs4rv+RpFWxOy+DFD4iUw56fdIH0Ccdf0yMLXTQDpYr+Xd5Zsdzf6ZGlBwCQt9NJkZ9ki2Wn9qCq2NBM75bkA0dYJM1kr3XVgm0rJSH09DiYN16FGVuk5tJ/EojY1uf39zK3N3VRoxY0MBRVChazaL5kyNdikUbBx0BbAnmlfNl3F6n3QtZ73iI2cjo6n4sSHpIKIP7LFi4I9I0fcQPqqFNh2Un6QljWBh5ShHb1Q5G7/3m3MJRs8GKx+7u3JAj76mEbkEIBcCFLMxhl5KaL0SqjR6uiT9OZQQbrYCLHnbRJfeQGrb6va90/eSBTZeoiJ9tmnK7ZJBkTxRTA2y0CciN5vCJ+d5+E84CWN3Mmo6Da4/eVH97eyXJuVtDvOfq1sb67Jb/O47CqO2JHasDDGoKqb5xwwkVzwUokUW6zTREbBeRjwfT4RcK0K5qsjENVsgQcnceww0rpvaXSwO0CsY1D
 Ge7PtZmL
 y5Mt6F0MbczCgQILCtMrlh53eEYoc+CYP6hIZHFxB6wfjz+4lnpx77VrFNAj48+QoGDW+iUgl4Td05CFTVkZdQ/6GxfWNkOMkNdnng94O1yxUTTuYkE+yeId85OKo+7D2rEC45bapkddTuTSX8USlr+jqtDwsNyd0fsWQUD7zu0qsFQNgKqFqZ9BgRYuhdcdghbC4cKvgCM6ejh358aX5A3JaKxNRoX0BkCd2n/xOAqEzGamEHc9uU07qc4Ylj4dZqQdmxmzVORfixSsjWE04nBhj3aygLppLMY8To2kEfyPfTA2XcplClk6ui0F1cDI0/W+9SEUqxZeNo0BAEdmGQQDPkrUY7lQF4mO26o5sAF1mcG0tvqGTr8oxISHtCY+xyTNzuX2vTrc53Fyd5RI0i/xTLq8l3gDxO02iRRrV0JrhDE765t9HoAKSNe4DlRs2KbcaqFjNkxAmKBG2IHqhjc2svg7nG34gIJ11CfYw5g15+EELTibHytsvpCrit9b7HS/NpqGPbfSlj9G2d/8QacBt7Qoxwt/Ty3b60MBs0CBhrrPwJ985DwGQo2VhuiJEnxBpYApF7iZ3xZc/BniIym0Doiji6PwHIZ95WOzwSuGuasRyjz7o/fXoUm+W2lVtZ1ROgjLpe6BtEW/tunU6UgyuV8RnIo1nrv5o2+MS9VWZrW2D9AEu1exSOWxSZ91zp/umU55ZgVPW9/VOdy6lzDdJa2sfskqpHk8o9ZRhRQRAVpLju/OqbiOlbxIkWcCc5brE+YEHKDIkZOxaEwDYVCJMQmBsOCj9Ye84pvXz6LGKp2eFWMG8pUH4nP7gzw+3Lq787UgP1Puy/Ulk1OF4Fk1cYQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] qnx6: signed 64-bit underflow in last_entry() for negative
  inode->i_size
--

commit c74506b7b70db7b7d48c87cce8a0188d04db0b53
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

qnx6: fix 32-bit directory page offset arithmetic

This commit switches last_entry() from unsigned long to loff_t with a
64-bit page offset and casts n to loff_t before shifting ctx->pos in
qnx6_readdir().

> diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
> index 56bbaffe4b444..165a41351d558 100644
> --- a/fs/qnx6/dir.c
> +++ b/fs/qnx6/dir.c
> @@ -38,8 +38,11 @@ static void *qnx6_get_folio(struct inode *dir, unsigne=
d long n,
> =20
>  static unsigned last_entry(struct inode *inode, unsigned long page_nr)
>  {
> -	unsigned long last_byte =3D inode->i_size;
> -	last_byte -=3D page_nr << PAGE_SHIFT;
> +	loff_t last_byte =3D inode->i_size;
> +
> +	last_byte -=3D (loff_t)page_nr << PAGE_SHIFT;
> +	if (last_byte <=3D 0)
> +		return 0;
>  	if (last_byte > PAGE_SIZE)
>  		last_byte =3D PAGE_SIZE;
>  	return last_byte / QNX6_DIR_ENTRY_SIZE;

[Severity: Medium]
Can this subtraction underflow last_byte when inode->i_size is negative?

qnx6_iget() assigns the unsigned 64-bit on-disk di_size directly to
inode->i_size without rejecting negative values.  Unlike qnx6_readdir(),
qnx6_find_ino() does not check dir->i_size <=3D 0 before iterating up to
dir_pages(dir).

On a 64-bit kernel with di_size set to S64_MIN, iteration n =3D 1 gets a
zeroed hole folio from qnx6_get_folio() and computes S64_MIN - PAGE_SIZE
in last_entry().

That triggers signed 64-bit underflow, trapping under
CONFIG_UBSAN_SIGNED_WRAP, and wraps positive so last_byte <=3D 0 is
bypassed and last_entry() returns PAGE_SIZE / QNX6_DIR_ENTRY_SIZE
instead of 0.

Similarly, (loff_t)page_nr << PAGE_SHIFT can hit signed left-shift
overflow if page_nr reaches 1UL << (63 - PAGE_SHIFT).  Checking
inode->i_size <=3D 0 and bounding page_nr before shifting and subtracting
(or rejecting negative di_size in qnx6_iget()) would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218180946.77-1=
-ndokutovich@gmail.com?part=3D5

