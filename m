Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F884606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 16:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noNJVWkl
Received: by kanga.kvack.org (Postfix)
	id 64FBA6B00EF; Wed, 23 Dec 2026 11:26:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 627A76B05B0; Wed, 23 Dec 2026 11:26:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 564D26B05B2; Wed, 23 Dec 2026 11:26:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DA7AD6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:26:17 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 64605A077A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:26:16 +0000 (UTC)
X-FDA: 85575775152.03.30113F3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1CC041A0017
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:26:13 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=noNJVWkl;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798043174;
	b=P8ObKkI2hk2NY68UxC9ZifWmcWMsBmX7vekXxgx/LO20ry3lb3aVqVRL1q8B8QAASN1I1b
	L6tv8rfqNlzOO+YYyfStifsM4L9RLIKICnL8GxTHq6EaW/qyL3qeg+8xPvQ4rOD3y7msUS
	XcBh1ABi6QK7+eclNiXU7Ikk0Y1SzXM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798043174;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FUOi+fvbj/qvzwA557qnT5UR6ejTa4NWt23T6MD3zeI=;
	b=S68tIlzunQ9sQDyv2cN4p9mtbOEkQswddmrPflnAuYZyw4Egmtb+cfQBjW0NISQ3KwoD9/
	78mVR6AZ+7bMsIT5igr9mFxNj6godkxWtugle05Y3nxugyhJ2W+ke+Ac+1HF7bCvBEJTfg
	UhpIl5nTNfEs3AujsmPq3+Q/hk0KWmo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=noNJVWkl;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9CFA1600F2;
	Wed, 23 Dec 2026 16:26:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3003F1F000D9;
	Wed, 23 Dec 2026 16:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043172;
	bh=FUOi+fvbj/qvzwA557qnT5UR6ejTa4NWt23T6MD3zeI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=noNJVWklJ6qvBzAPuHQo5fvpYcPHmlGRl0zCyQT1CiXExHDjWHm6qz4Vqex1fYR4G
	 vjN0UwZCdE5dYK821/2aaD/bSKkLFG7NCEIE0iUgCNHDDWNwKbyxgPsxTk7DbIFfk3
	 XdPWfrp3JvKaiBtb1ZDfTsrm98FSLdhoiw1yN3VCqf6KlSDr51fN+Ob60CNHvGLy+g
	 Nj2bIutOtSc6nfpzg5v/paPpjTxPXNiQGXFA1u0oC+oQm822oAlo+lsZroNEf/XfX6
	 S0iZXmZ7zD72mGzVKx8m8fLB+JVd0sM7iKNxGfPgUtC3rlLThe6ypWHwWUIYCTwesQ
	 DoRVioXeknDYw==
Message-ID: <sashiko-outbox-286398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 10/10] scripts/gdb: Decode compressed stack depot
 frames
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matt Fleming" <matt@readmodwrite.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Marco
 Elver" <elver@google.com>
Cc: "Alexander Potapenko" <glider@google.com>, "Andrey Konovalov" <andreyknvl@gmail.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Oscar Salvador" <osalvador@suse.de>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph
 Lameter" <cl@gentwo.org>, "David Rientjes" <rientjes@google.com>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Catalin Marinas" <catalin.marinas@arm.com>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>, "Thomas
 Zimmermann" <tzimmermann@suse.de>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Jani Nikula" <jani.nikula@intel.com>, "Jan
 Kiszka" <jan.kiszka@siemens.com>, "Kieran Bingham" <kbingham@kernel.org>, "Omar
 Sandoval" <osandov@osandov.com>, "Caleb Kan" <calebkan1106@gmail.com>, linux-mm@kvack.org, kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, kernel-team@cloudflare.com
In-Reply-To: <20261222162451.986282-11-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
 <20261222162451.986282-11-matt@readmodwrite.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:26:10 +0000
X-Stat-Signature: qmmqz177ih51oxhcyptr6k9iq3tdnkmw
X-Rspam-User:
X-Rspamd-Queue-Id: 1CC041A0017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798043173-513381
X-HE-Meta: U2FsdGVkX18uF4T/5hG1HmEi6DqteltI25Q/9QDVRYrwaHSikjE5R66V0BdBpd9F6TfvMZ/iXk9JR9Bl+vR+/LYOQLZLnRrcIK0e27OXQWF11m2l5EFGkyONoElHO4MrlhC9e4/bQO/ewBVzEgpNjlxdspBqMSfB2qubNd2XdwIBgzxpCXzsaNHz6WE/3vabRoHeWHTz6hmfs4BgaR8AJlhYS88cbNRYR3iWfy7jIR0Ydhh0KoCqmD6GeFwg/5fEcii0jA8+SwIpiKL9i8q3S6Z16qasQ5s2oj9jdEetBzVwvqUcZQE44mlZsJBTeT6Ua6wGK9zZ88Dx5jtML6zIKMP0uOmQHhEWGinO/NYsWLUCUy379CRAs8KVdCDFcQO1CrcupyCxyNcq7M4RpppnAmWIXjsdBP+fxi2AokjsLPQmuTLfmt1mDN34Jgyi2tbHvMZNUr51jFYGRAdbFNirxKUGufkD2dKEMKRzf6ZfUIWaEKnwcZUnG26KPXRSUdqHxJZyQBeZJwXJag5TK1a4XY6PhXxA6hAq6a+QplFLH//EqNP5422vU1kjAnTU9EWaXY4VJQCoAGRlqCjSNVqywa3u0zVlvBmf42RSIVGSOBG/UTkLYLgv9YK4bqA6qS6mOqcvtxuBfQxSSF1SHva4yfdxNvt9UYDupLfiRTPIDQsq22uA2niw8GW4XEU4hh5rdZoDx7vTYUz8+M9J4Tm2rFjiFA4DD9TUJwKSXaDFsJmWsiv4NaUPS6gfn0SJU7UfFsYOux3yeUm0m9pugPufe1wAjOfIBbcXmnunkX+9/OU5ab1e2Uf+yrmPtBVUgWs7AiUgSzMLWrxMokw2/tZdh4mgQ1Ek8d62WTyxX7ixBzYgxx/975N8PHzVhtcLZENJFgaKuIETAT82yzKp9+Uqd8R7I0Rh9rNFbLD+dzueCWRmdnagOxhD7gciEA/FFs2EeLvoonF6t3xEdiA8Iuy
 i6R4YmjP
 Tg8ou1RMCzn4UiCwLdvdJB1lIL++Uj+ECHz08Tl7ff7B97ph40rcOlphQiZfggz+EtYXDeRvCAcB6VmrrNe0P8O6mq7LQgVSrKJcj85QlvkmwfvNz1CBaoSVm4+W/jVOTrY0kNhYpmOJ4LxH9pKwZcaay8SdznWUHT2ODJPdB2XbWzWqmZTsKfB6yqDIzKpQxTkoYOvaF2LYMgnxL8mRe4TsPqomL7pxNnyq4mH7iWRQNd5Cwv8EiMATMpRZzDyctWRBnOJEcLRtOlY79jHdzL7WlGe/zu1Wum4Dm+3BA5DDfMKPltfN5C0wRVsPhmyE6Xa4Fv1pGg5NinciC5F+6B804gQE4CczaWFBoiXzbMrl4+5DcVWWyhiTHZ85ZA2893JzgMcoBJT3antV9oVYYuZhjKUqalo3IRoJCwR4ALZ49sEvdtezwakxlCCdYjDt9tec4DPTISu/sHyA5Y2myt7yJNHlXvvAguu2lZjoMQSWx1rBsYsiOnNEzDAAZMqk7bhcM86GFsLSvCzYfKK0YGTJwX9A2KALY9srlVez5ZJEo8md5W6LaL8ucN/mOTPIv/qUHlK7WAB5tLX4db95rukwLaDJ5De+7qOvr1Pw8ZVd/uBkZkEUD4+SeXn1cKTdkvK0IF3vwjYumU+NG2fOmFLwUsp4Hc4dMyFyQZ5IKUgKckCWFpUyjxs35xd5fjWZmkaR2TRvpDz88r8BZQ+0doF1y/aNEiAkJ4ex4wermqCh7Cy9TavTypCLisXkRG7wdudM1picF/JdmenZ/pYKKq6aI/quWRDYsYmbxm7avYAzaNBjJQSkq2mYnX0vqblFrr37dudn5aEDNv69l5ZMpO82tCRWu2dXFwDCV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] scripts/gdb: per-frame flags read and _stext eval in
  stack_record_entry()
--

commit 64e8844239115d93094da79329ca9586c5ed07db
Author: Matt Fleming <mfleming@cloudflare.com>

scripts/gdb: Decode compressed stack depot frames

This commit exports STACK_RECORD_COMPRESSED to the GDB scripts and updates
stack_depot_fetch() to decompress compressed stack depot frames using
&_stext.

> diff --git a/scripts/gdb/linux/stackdepot.py b/scripts/gdb/linux/stackdep=
ot.py
> index aaa18af25cd12..49927f03baf47 100644
> --- a/scripts/gdb/linux/stackdepot.py
> +++ b/scripts/gdb/linux/stackdepot.py
> @@ -20,6 +20,17 @@ def help():
>      gdb.write("Unrecognized command\n")
>      raise gdb.GdbError(t)
> =20
> +def stack_record_entry(stack, i):
> +    if not int(stack['flags']) & constants.LX_STACK_RECORD_COMPRESSED:
> +        return int(stack['entries'][i])
> +
> +    # Mirror depot_frame_decompress().
> +    payload =3D int(stack['compressed_entries'][i])
> +    if payload & 0x80000000:
> +        payload -=3D 1 << 32
> +    stext =3D int(gdb.parse_and_eval("(unsigned long)&_stext"))
> +    return (stext + payload) & 0xffffffffffffffff
> +
>  def stack_depot_fetch(handle):

[ ... ]

> @@ -48,10 +59,10 @@ def stack_depot_fetch(handle):
>          pool =3D stack_pools[pool_index]
>          stack =3D (pool + gdb.Value(offset).cast(utils.get_size_t_type()=
)).cast(stack_record_type.get_type().pointer())
>          size =3D int(stack['size'].cast(utils.get_ulong_type()))
> -        return stack['entries'], size
> +        return [stack_record_entry(stack, i) for i in range(size)], size

[Severity: Low]
Can stack['flags'] and &_stext be evaluated once per record instead of on
every frame in stack_record_entry()?

stack['flags'] is constant for a stack_record and &_stext is invariant for
the kernel image, so reading flags from target memory and re-parsing &_stext
in the per-frame loop repeats that work for every entry.

Bulk callers such as lx-dump-page-owner invoke stack_depot_print() for every
allocated PFN, which amplifies the extra target reads and expression parses,
especially over remote kgdb or QEMU gdbstub links.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222162451.9862=
82-1-matt@readmodwrite.com?part=3D10

