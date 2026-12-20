Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E675A606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 22:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1MpFD94
Received: by kanga.kvack.org (Postfix)
	id 612166B05B0; Sun, 20 Dec 2026 17:49:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C9876B05B1; Sun, 20 Dec 2026 17:49:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D8CD6B05B2; Sun, 20 Dec 2026 17:49:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0DEE46B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 17:49:04 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3C273A118B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:49:04 +0000 (UTC)
X-FDA: 85565853408.07.EDE6195
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 4828B20006
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:49:02 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j1MpFD94;
	spf=pass (imf13.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797806942;
	b=gOcVpFSsbKbTPDNA3Zr9Tro06uG1sPgx41fVYZsYgemxF2au4mK4+XBz1KmgrUwi8UhhYh
	zpUQHSAzf5mGCNYETrYsleq/7mX/jftqi/f8XMI5renLFW/TAuZIXSpRXnzwmSkiH0v08S
	N+WF/zfvHbgadXCnpX1CMNRtNqw33Y4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797806942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hHwMacgKJVjeNesVJ5bjOyktIWUDOnX/2fP+h9e7CMg=;
	b=qg+RXNTRcnJTh/UF/1rg+dRdovabRnLposnlBP9CETPgw08RssSIGUk4Gx4VszSS8WSl3x
	JESFlLOVag6kTivexY6A6zex3vsGOQ0emduLf0MQrRfLWigAlJ5vOVKEnpUKfXWBghylfz
	R58WQPQi3v1i+lQpQ541qFhGOihRpG4=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j1MpFD94;
	spf=pass (imf13.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 310FF448F1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF4451F000DA
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797806941;
	bh=hHwMacgKJVjeNesVJ5bjOyktIWUDOnX/2fP+h9e7CMg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=j1MpFD948CR+89UXw4GtUBoLFGedxsCN27/8HOt/BQUaHWwBBBPvNcQrjZaWkUxtJ
	 5r9zeN3WqA6CbhDraIVesGTNOkb17UjkrJghmAo7nXSzN6TW/snbxdqKDkoa9+hMl6
	 e4kzZYvMmPDWlLMxDLE+7EHKnrjXjiffTgQyBoKbKWz6uOMSHK4vIgpjrJIVuPwm9V
	 uxM2vHKPOtpPUFYe8XKDF3agZapUiL1nc/qP0MYf/j1s99zwqhYjtm6ZtHJQJ1tpnI
	 6GDbnKEcfixGrs5L+4STkppqhRHrSFuqTPfIGK9VdPLYvVZ9R0QdpZ96ub/UyAGsLp
	 wgDF+jUuXpRbA==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-95275a6db79so125564685a.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:49:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGcnPCdzDy84whZWKGSBzDCCbC3ypwIGCZKMMv2EL+MiLzxqm4d1T5Fa84Hdqta827v1naqQY4dgA==@kvack.org
X-Gm-Message-State: AB4q+uEYmHqZOjyYQGaHQFLvrx5H0KuBctsZfBHeMjFXygUgkxvHClos
	mAfccgcfySOSANQfNNg1YL3nRVRU2xm8seJFueU8ARte3vaJC16+CHED25rpiG2xtoY0e5kD5M9
	xypUPnZ/9mH+QAOWuSN087LTdPLWdhL0=
X-Received: by 2002:a05:620a:2a09:b0:93e:6c4f:bdf1 with SMTP id
 af79cd13be357-951dc72b435mr1032530985a.17.1797806940401; Sun, 20 Dec 2026
 14:49:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com>
In-Reply-To: <20261220064108.9457-1-wujianyue000@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 06:48:48 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
X-Gm-Features: Aa3M54q6TuXw9dKnLW5eRhRPjznLdQ7LS30hVfB_1xivtdwgr_7rzrz8axFWQ20
Message-ID: <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: acmytagudqp1e614czbbok471ufy4thb
X-Rspam-User:
X-Rspamd-Queue-Id: 4828B20006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797806942-658169
X-HE-Meta: U2FsdGVkX1/rKUaOqA9soFEYwh6CBvBBzTgNYwGzXD2Fl+IFdj3aPYyNVTwHrM5QArGK6NwdUdEYTEKhDecOVxVFhCKE4K1zMYocCyRbHq9SXNNb6qeW0WEVZ/2n5e3cOjq66dzKCPfvOEP7tZI57uW7W30+en6Z30voA1yqSbjlkbntAKMEo1KSTRM3b+p1roFCSGmA6dHLOnKbw/I/WNK5ytcE8FIvX+y+CjtoXhoGGd1YyL1CIsmWlUJRC2bJh2kjWhmEBuuqXanSzgWfmEwYtcfRvBJdldatzSxJadyCN0jjiPTbkO71f4kvbLF6RFvQc32p6Y286z04LMHnAGzaVDexBixmZWbKmSrMlqbhGgq5PNACKrr4Mz4+4+9BlZEElBTZ+My9JzEpYf0wtf78hGI2n3uLP5XcxXDbvB+RO7ySL6/5j01pTwVAAdwvK4W+X6ZHI6/eFgGp+Ys7FIZQYG+SAVz4LWo3z41hZtrmAonRhiatn3CkDUTMJFbzWNk+yRVm+Lpc21+30jHpcOgYVX400UTZk0J8fhEyAtrgOX5yWPeNthZDrhlkH/QIvT8kl70LSCWz9hQ3AMIXC3CRR9nwD417LzOjkjxoW66kbogEwFKS/YLqC8/5Q7H90ObjdxY4+B69cyB0iHcvZlW21Utl9B8NOk4lCeV4CfhKiAlZlkTHCqewPkS1fxzNT3D/jPD8iHu0oPdwNG6+kl0jCkL3eSimIkk5CKfcH4xSJOyL+CTEx55cZYCYOlxgIdDy8JlhJgU99ZI9NeNyTekhto6pHVEJZNx5j45IS9J0Hgh75Jjz6UdbI/dwYjGlAp8HWQA8zAXiEY7wb9pIMNBRTzjQkpdgw23lF8jt7QHMeYdxS9eokUSP8RthlYZjpF1E8LUxgpyQJVnh7MN1AD/lUDAOZiwInZURajN+d+vlwxdvSQkZVzeUVzCXOIL9Gpg/zBuY5VIWVgqVO3I
 nDwyhNxD
 b4cGBLPIWc6MHD8H0qiYTFn6LlkGDfiRxhs9D1GeBIbpwz4OoS8Dg6wsrSV9I5tkihyUjx1zeBkniDI/mEj2Uv5f2tIpBInr2dZ7fGOJuY1jx7N++NJ6FX89SOvQ+smSoogqJwu363pUzodCvQ0Sri7GNZ/wsY78kJawgA7eepBKcme9Klt57GalmamYv0G3z9iX7YDlkqKfjAnuO5zfDw+ryE1kNfoPpZsKzfnguMsdY4SNsZ32ZNrkwXk5D4X2KSNijXFZzjfZrSRRdhZFfIZVLgVmShjM+BO71xYKpsJSk3Eg1rVo/TrudNtGAJ4sy48CnDJMq5+Sggrn0ehvGdMwpum5pJ1sVJ9veoYK72is7Mf1KNV2Wlm9A5c9e7Q+YI9CMoktGj5fQvmO2vets/cof1NQ+ocQm8nk2ncYfLYTuevETYy8ipAqdYvgZl7LlGB3zU1g9jhz7bKOlor81IELGcNFabCQcSSa8WQTWLTxha1724TD+YrK2K9M4W8LS1lJgbYtaXLObaQr6urkQ2zP0FG0SYVaFofe3cB7xfq7FqXIXSdwMm2RwFg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 2:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.com>=
 wrote:
>
> Attempting to hibernate a system with an active swapfile on a network
> filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> dereference.
>
> Network-backed swapfiles have no underlying block device, so
> claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> kernel, automatic hibernation crashes in find_first_swap() and
> SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> the NFS swapfile precedes a valid block swap device:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:find_first_swap+0x64/0x80
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
>
> Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helpers.
> Regular swapfiles on block-backed filesystems remain eligible because
> their sis->bdev is non-NULL.
>
> Verified with an in-kernel loopback NFSv4 swapfile:
> - NFS swapfile only: automatic test_resume returns -ENODEV without oops.
> - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
>   /dev/vda, and automatic test_resume skips the NFS swapfile and complete=
s
>   snapshot write and restore on /dev/vda.
>
> Fixes: 21bd900572f3 ("mm: split swap_type_of")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>

I'm also curious what would happen if the hibernation device were
zram, which is a block device but not persistent storage.

