Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1B34606A68F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XM1vSpx8
Received: by kanga.kvack.org (Postfix)
	id E3D996B05B0; Tue, 29 Dec 2026 01:20:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0E2E6B05B2; Tue, 29 Dec 2026 01:20:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4B716B05B4; Tue, 29 Dec 2026 01:20:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 723086B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:20:20 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D4639C08FC
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:20:19 +0000 (UTC)
X-FDA: 85596020958.10.5D72C93
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2C7EBC0005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:20:17 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XM1vSpx8;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798525218;
	b=RreqvCsgTRU7qZ5gkC+k1RwrLY23XM0zgtRCt0cebDwv1fXz0XbswjwroM+R5vzuroqKbh
	42asRIPkjZ6b15lda4UJNnUW3ObXOG1aws9drqG0wapefU5N2d+AUHFLAXK3re8n9zrUQw
	q35vUW58DPAUrFi7WF4ZGyLYcpqGNIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798525218;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5YmCl4Lju423mtGV+Ft39K8UP+fyvyyG/1FNu6QVPtE=;
	b=M6ScthSyLC42I9jfWKVVXhT+TttJdxtVeZH4xoSdMt6KkQJnD0fsdeolnJg3nDOV758ecC
	H9/8p4w4PXW/+OvLSEfnu4WaLMvlkDM75WdYJLfGye/+bOvRnJb4yWpwmLW6SZVosNWQkE
	it/10osB+ne8xKs3fqekZdQ0DdA3tm8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XM1vSpx8;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5236A43B6A;
	Tue, 29 Dec 2026 06:20:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1071D1F000D9;
	Tue, 29 Dec 2026 06:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798525217;
	bh=5YmCl4Lju423mtGV+Ft39K8UP+fyvyyG/1FNu6QVPtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XM1vSpx8TxfJAS+oBG2P/2kEzoYS9B6Qj12ZRUXF9ium7/oXSZfnpR5nRNhXTP0Sq
	 p8zOjBTxLDLpegvwOqPLSRVTQHteYMzHmgXkIp5ulm98U2dnc0aelAllv5WEl8lad7
	 zgXfp1wfatv292ZE0et0OZ7PtWSm1ww68lI8gacanIrzKOfztNEJcnM3gWfLYSH/eA
	 zsKXuF/HFl3H/BRVFltU0qv5rW9WDaLmmOETmYqSiGFjbzBxR+pnlebjbEZMkj9Kxe
	 EjopV+4IqGUd48Bh3u2yjUc0ktKYw1gsU7H/NYeEbSvOEvvdXSc9+hPHGfPNDHrpyj
	 TCbRvvTztm/3Q==
Message-ID: <sashiko-outbox-291203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] radix tree test suite: check that XArray nodes are
 unlinked before they are freed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Morton" <akpm@linux-foundation.org>, =?utf-8?b?Sm9uZ0h5dWsg?=
 =?utf-8?b?S2ltKE1hbEh5dWsp?= <malhyuk97@gmail.com>
Cc: linux-mm@kvack.org, "Matthew Wilcox" <willy@infradead.org>
In-Reply-To: <503805ea3c6d40ad98477e440b5cb446.1@linux-foundation.org>
References: <503805ea3c6d40ad98477e440b5cb446.1@linux-foundation.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 06:20:16 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2C7EBC0005
X-Stat-Signature: wd6r3eqjuttpc76tsmbawfhditdkj9ns
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798525217-795328
X-HE-Meta: U2FsdGVkX1+FHX4JPSSP1WvSRvJm8/bOzf6Ecai9hPLA8ATnlWiK4HpHwRf8+FNyO0UQu9oKT+JaLHnn5jGijgys7tMpxRFzDZsE/gj8Q/k48cU0DFbHCZNq+5Itk6NTPGbQyPORjfXrEE+Qylcajru+MT2arehzLG5BjtE1tiWEdYO+lNF7ayULqn3+csd2zJYmI7imQCzhjfuIPt/1YQ93q/n/hYkIhcTVMt2qT7KjUmuw8UWZf6nHosNDSqfLRUvlCG2Hxh3sWje7xECHcBMLqGPhA9iVaPEAEIyqWvSaNvkW92SnI9nyUQ/VYTdv86KRqmZvoCUV8rHkk3241De1O5Qzsl5s0wt2uppTPY4+4CgxsCLDbiGZbcylEJ7uBg+fURzqTYKy6Tp3Dy3qRxr5+QjhI7CdR6Y9LQ2POJTwWDKl05QbOszU8G9+bgqbKrxMdDy1wqBd+BHIv76gd+XrdwA8ATWqtz2AsyZIv8jIMtcvP3eWmkhCET9rm+00XK4XKcZExpK1qpooJ6FTFmUAKjw56m+o3QmlUEnLgKsJmxnMfIOchL4LupCOHfKcktI1q+44p3Bp67NRPubPI1UhVTnyUcaDV1Au85tS2k0PB5mdUZA4X2RkuDiSW4N0HpRt12sTF7byy4uhB5/utSlWWQWPWo72AvYiFPO/Rijo5XrrkwfUErbklyQxeBTvuIteqjLVnlJnATuYjFdQOt1Nl00ox84Ze+JxrMM0uKLdOfOxUsMFCw2yWgQ6jSQtmnkjDrILy0rOYy0ptF6csdMEeU8gpd93BQ76d8PSU02oIsnGi4m42I5916107tSfKU4l52WsDdChugkDdSU6KqVLXdY3TgXvQk83IMEcwrnLaThbz3IoADyyUKHBoKOQfETGXmk2xhb0jVxFUWimSmfpFYnbbIkrWObpxi+6hhN8g3yJoHoe0yPpO27osguOXhgE0Ae0hiH3PFODDYc
 aGCZrKTc
 36gSYi++X52m4cE43b7N6ZuaJov7cLGp53keEg6EynxM1WVKPjJtL1rRmKG4dTEY5uoNraiVsVTGiUE+CQ8jT10pPNxuqmOmCacnYFQFU1YYuZqBgm4Bay+Wz/WVuZxd/WZDwqMhIyKcP3A2m45JHKMCUEK4ulnRxW38PDg4cbz3KYLr2J1b2PxqRGE1rhyAX4ZgZ8wbe1txsoE39H82tux2h72CGml6uGKEKwb7Kv09LWZ1wTJdbUw2Q3CWWn/RCORqXEBe/ekPOteGHDIZ52mzFkV09TQqEwK5MyXtLGHaatKuNeoikswpzIgWI7I6JXLz80+pk7s2+4/34OiJq3p8hO4sUwwlUsicoEjZAxTLnd0l0wV0Zar7393//R9aQr3w7cE9knhsz99TDHvObHc12nNFTqtIXxKKqbjrcpuW47JCgYzhJo244HkrgREVk88Oqtb2zr5ED90dF4UUDu3nTUg/AEGH8ZADfbqQ8u+Qq9FNeoPwhJnO9Xn/ZdUsEwJ54OWklnDwFuInp8Wu6I7EOBR2ylpQi2q4dwb7OpKD/7PQOx8qzyPodIWMpup+iaDWYNr+bBzHYbLcz97xnDgkIhtxpVbRpgWsz7ds8pCmEjxSo2Q7lL/PLMLGyz85w45+aVkkQw+YDM2sNzgj/r/ZKO5DGVzOjVuIGsXifdMHiossL/WoEDq8P5lERAa2LYHfH3UlJmFNYwn4QSFmYy7903dMIY1rYaod6+5pKWJv3bpEyqdZBkqzPVYjd0RymiVkncQ+ipo0OpIVH+wqQdCbRA7wnvFRvIiMgqFffN5R1HbxBu92ciRzhTH4WDPcF++5rlU+47onJzYTq06R2edFMSg8cdkRUTnxF1U1O5wey/vhgdiobpbtcPpvEs5tEW6iR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tools/testing/radix-tree: check_free_unlinked() aborts before
  xarray fix
--

commit 51bfa784792bd6f39a5f5cbb8f968f2027e28b73
Author: Andrew Morton <akpm@linux-foundation.org>

radix tree test suite: check that XArray nodes are unlinked before they are=
 freed

This commit adds a userspace regression test in the radix tree test
suite that intercepts call_rcu() in lib/xarray.c and checks that nodes
are unlinked from their parent slot and xa_head before being queued for
freeing.

Link: https://lore.kernel.org/20261212150802.177832-1-malhyuk97@gmail.com

> diff --git a/tools/testing/radix-tree/xarray.c b/tools/testing/radix-tree=
/xarray.c
> index 253208a8541b4..7ff289269a114 100644
> --- a/tools/testing/radix-tree/xarray.c
> +++ b/tools/testing/radix-tree/xarray.c
> @@ -10,8 +10,25 @@
>  #undef XA_DEBUG
>  #include "../../../lib/test_xarray.c"
> =20
> +/*
> + * Erasing the only entry frees a leaf node and then the root node; both
> + * must be unlinked before they are freed.
> + */
> +static void check_free_unlinked(void)
> +{
> +	DEFINE_XARRAY(xa);
> +
> +	xa_store(&xa, XA_CHUNK_SIZE, xa_mk_value(0), GFP_KERNEL);
> +	xa_linked_frees =3D 0;
> +	xa_check_unlinked =3D &xa;
> +	xa_erase(&xa, XA_CHUNK_SIZE);
> +	xa_check_unlinked =3D NULL;
> +	XA_BUG_ON(&xa, xa_linked_frees);
> +}
> +
>  void xarray_tests(void)
>  {
> +	check_free_unlinked();
>  	xarray_checks();
>  	xarray_exit();
>  }

[Severity: Medium]
Does ordering this test ahead of the XArray fix break git bisect for the
radix-tree test suite?

At this commit, xas_delete_node() still calls xa_node_free() before
clearing xa_head and parent->slots[], so XA_BUG_ON() aborts via
assert(0).  Because check_free_unlinked() runs first in xarray_tests(),
both ./xarray and ./main abort before any other tests execute.

This is fixed later in the series by commit "xarray: clear the parent
slot before freeing the node"; ordering that fix before this test commit
would keep bisectability intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/503805ea3c6d40ad984=
77e440b5cb446.1@linux-foundation.org?part=3D1

