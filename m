Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BFB3606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMK38jar
Received: by kanga.kvack.org (Postfix)
	id B5BF66B05B4; Thu, 17 Dec 2026 11:19:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2D976B05B5; Thu, 17 Dec 2026 11:19:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A45D26B05B6; Thu, 17 Dec 2026 11:19:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4778A6B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:19:36 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E745DA0183
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:19:35 +0000 (UTC)
X-FDA: 85553985510.24.36E4BBB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 30CBF180004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:19:34 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OMK38jar;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797524374;
	b=FBnKH2kEh5FsKNmocPwLBhFQMqQSOPJPbYkhj6EMYCmHUlyopTp4jAr1ivEa9hxXjcsstU
	FAuX2fNXqWneH2JHjrl4MOkqEnVykPdkqT174E7qjxFs6U47kUqIxT6aCvUzvmpvvS7Ei8
	Jy2NMEm7s8oAsXm/X2JFP1uSQ6bFBk0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524374;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C4/I/E9wAXnFgA/WI4Vq3+2Mnzpfa2ZYQwhcxwoUiv8=;
	b=7Lx5WCBk1euv8x9m5Jq1Quxqe6pd2pKJFPWU3Bq0Qt6zNvwctWvb7eerVmbwc5YDdigRTj
	zAAft3K9nxV4YquZ/4WAX0/K20RvKyG1O/LBmwhjm+CNX164LATtHTvn8shWdkYtPI/kvG
	/xiEpSco15gCvSTJoYRntddo4qJV2iA=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OMK38jar;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF9BF601B7;
	Thu, 17 Dec 2026 16:19:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE56E1F000DA;
	Thu, 17 Dec 2026 16:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524373;
	bh=C4/I/E9wAXnFgA/WI4Vq3+2Mnzpfa2ZYQwhcxwoUiv8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OMK38jarlAR4qg8w3sNuICmSYZOD9NAssXChNi0YyG9pSkn1ndhyRQwSeBUdAHBAh
	 SViaGBeo0WupNK2qKMIhC1/K+dgYDYb+xNZFfS8Z95lvwgl0weuoW/lz3v76NfyGg1
	 3Msd3nHtozWOt4y4K+vHMYzPduKsv5nSDkgK7nJVkgFPq6fcBYCqE7mBJfxemxW/r+
	 XQ1TaztiDqE59qH6rKLvyIs+cOv8whzG4tSFM7AFJm9LRZMTzXELz5kDZHjJFdtsN+
	 34tWkNP85yIyK5aM840fmVzwAhEAYUdh8kMWBCB/qboioO1a+1jp81QE8r1tgnWZHy
	 ZjOB7yn1v3row==
Message-ID: <sashiko-outbox-275637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 1/4] mm/slab: provide a krealloc() variant that
 doesn't free the old object
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Harry
 Yoo" <harry@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johan
 Hovold" <johan@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Andy
 Shevchenko" <andriy.shevchenko@linux.intel.com>
Cc: "Hao Li" <hao.li@linux.dev>, "Christoph Lameter" <cl@gentwo.org>, "David
 Rientjes" <rientjes@google.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261216-devm-krealloc-gfp-zero-v2-1-a0d88554d3ef@oss.qualcomm.com>
References: <20261216-devm-krealloc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com>
 <20261216-devm-krealloc-gfp-zero-v2-1-a0d88554d3ef@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 16:19:32 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 30CBF180004
X-Stat-Signature: nqunpxgnuohmi7g7fqkh8xkx1zajtkjr
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797524374-72277
X-HE-Meta: U2FsdGVkX1/JMdVBOIjiiEkNyPoPqq1X86CNKBVfiSPpY5KARDwy3snVenqqxb3+PfWFyJz7ew3oCYUpK3Rdb7EJjoe0KX/ts6g3Kdl04Ds/82s/XCpYBZkTgCmz2bVHoHYRRlmmieg0RDv/OfqoFXi8ifEid7/lbHSy0ntnFDsfptFUDLZXDkVlZ3PvwQR9SUlCnay7gQwJjDepLwK4vVXFam1x7BWmyagSk1PyxDro2B336zU1546M8E09X13/cdaS0FQPtwEzYfaZ+nWuIg6Fj8TbKjNkE8JsQR47wG8MC8ravbe8aPDhdSU6RBny8XjQ0Q+WyMbpG5ZzmrtFXtz6+1okPwWlYJPhUU5S47XSOSJI6il58ua1rbPzsW0/P6i7KXsD6nx5OkMkaJmbS3TeE/G8mykyAeoBaGlq0XKLPDA6wiN3qjvEjX5aSJU2wqHPjXanS4Zw8HWSI8NQVEe1lAC0bWL1QcDnYQdiki5fdQXHSBUdgSABssy7SSj+O0X9+sZalBQOU28TRXlFq+3L3x5b0wzJiQ2tJPgfolaVCdSIOujlZbsapT3KvLEejpFWe5XSJKIFqo+uTIFPyEg10Qk13elREDsqpsIguvyE1ztzNZ7ghBmZ8Mcr3xQHdhCaT7BrNsaOeK8eRpkhWtXDGGAjHHvbpd0eSZF6gDmRstYhH6khS09BrgpjEzdZOldQ+a18Jne71wV+La4dtIdbt8gVQjk+MTGVMs2IrdHBEF8QuDh2O9D4I2A20hGxXWs7f4BJddmYQmI1qGqul+EqvP9z+hqlc8Bpup2cNQo67nsTec9TiZI6yGbVEcxOoV87ywnplRH5tZPBkGNiI+s+fpP/GtC7TuI/ed+fCMt7RPN1nRKuD4otZjR0MvYBOKznxOyR6ql2Q8NbsaLhxc45D82rdIG3MAlWTDLeJ2OFoJYhvUC3kb4+zB4SgJ4kBkWeUq/sMifaq1cNOMi
 ttpgi285
 ET+Dk7eZYntuULHvG9y6AWe7gmnJXulcqoH8whxmUY3qwQG6a3ThZ7fSCMoldxeMC1s94O7jCZAPYQiDWpGS4XZspHYZOIzRPK/ZTEoEay0BJS3rOrIHf2XvbxOv/9fQ1aOdYhZLUg+HMZMyt0rq4z2Pa/z+5/rr75mfbKLeeLquKSLEsEP9nRO5R9RadnDBxerTi/lP5xa31oeBfhQyMwvYgUO0UUp/x7zVKYU0xMpVrg8U5ueFyqmQ8Z5M+AmhbnfPAwZ+PARk6IKnP0ypIbim8JIB8oB/y5WU2wsJGzlgItWVaefQsdhC5N7ryEK3jB014MRHVduv/np2chZ04Sqz/eli5PGeux46kpRWNpSFl4046Jpu9S65cKrse9A/WLL0WRvhlOWU5Y94v8M1o9zLFZly59lDfmh8fNK1Az8cLVcxLL5FI3AEg3ppcrZxwB5TXestFJxluuzcMFrAkxF7M1IDD2u2gK8lFQ0GRH8Bn/SST27ekvm4JWREPNO82RDRIEPz+0EvN5II3mSAI15B1SsJ/pfy+OhLFwiyajatxUCU4UE63OVNb70/LGCIY1gKo10rB83/EJF9QEqS7yF3ljYsguFwzTDXaJG+zBuGs6phN2ayJpil2PBlwep5Tbp9WgSg8Ff6sc4cf+oyUtBKQQbJZ+CiI2CLhO39/0yzcNuVW5ylQb6R2sEsIo6j5JYV8UTlFJbx36EIDajNF974gLc9Bbvfz1YblCQ4K97HZnvH6YQxB/GtnQDyJw9IN/9fVKwzQL/7lOyg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: __krealloc_node_track_caller() missing ownership and
  zero-size docs
--

commit b76b1c53f7ca232ef0f9a4ffaffcc5ea273d5e0e
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

mm/slab: provide a krealloc() variant that doesn't free the old object

This commit exposes __do_krealloc() as __krealloc_node_track_caller() so
callers can reallocate an object without automatically freeing the old
pointer and can pass an explicit caller address.

> diff --git a/include/linux/slab.h b/include/linux/slab.h
> index ad645967a3eea..bf8255ff1991e 100644
> --- a/include/linux/slab.h
> +++ b/include/linux/slab.h
> @@ -587,6 +587,14 @@ void *krealloc_node_align(const void *p, size_t new_=
size, unsigned long align, g
>  #define krealloc_node_align(p, new_size, align, flags, nid) \
>  	alloc_hooks(krealloc_node_align_noprof(p, PASS_TOKEN_PARAMS(new_size, _=
_kmalloc_token(new_size)), align, flags, nid))
>  #define krealloc_node(_o, _s, _f, _n)	krealloc_node_align(_o, _s, 1, _f,=
 _n)
> +
> +void * __must_check __krealloc_node_track_caller_noprof(const void *p,
> +				DECL_TOKEN_PARAMS(new_size, token), gfp_t flags,
> +				int nid, unsigned long caller) __realloc_size(2);
> +#define __krealloc_node_track_caller(_p, _size, _flags, _node)		\
> +	alloc_hooks(__krealloc_node_track_caller_noprof(_p,		\
> +		PASS_TOKEN_PARAMS(_size, __kmalloc_token(_size)),	\
> +		_flags, _node, _RET_IP_))
>  #define krealloc(...)			krealloc_node(__VA_ARGS__, NUMA_NO_NODE)
> =20
>  void kfree(const void *objp);
> diff --git a/mm/slub.c b/mm/slub.c
> index b7ed6a8d172fc..3cb720e1b312b 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c

[ ... ]

> @@ -7165,6 +7167,18 @@ void *krealloc_node_align_noprof(const void *p, DE=
CL_TOKEN_PARAMS(new_size, toke
>  }
>  EXPORT_SYMBOL(krealloc_node_align_noprof);
> =20
> +void *__krealloc_node_track_caller_noprof(const void *p,
> +					  DECL_TOKEN_PARAMS(new_size, token),
> +					  gfp_t flags, int nid,
> +					  unsigned long caller)
> +{
> +	if (WARN_ON_ONCE(!new_size))
> +		return NULL;
> +
> +	return __do_krealloc(p, new_size, 1, flags, nid,
> +			     PASS_TOKEN_PARAM(token), caller);
> +}
> +
>  static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
>  {
>  	/*

[Severity: Low]
Should __krealloc_node_track_caller() document its ownership and zero-size
semantics with kernel-doc or a comment, as krealloc_node_align() does?

Unlike krealloc(), it never frees p on move, so callers must check
ret && kasan_reset_tag(p) !=3D kasan_reset_tag(ret) and free p only when it
moved.  Passing new_size =3D=3D 0 also triggers WARN_ON_ONCE() and returns =
NULL
without freeing p, instead of freeing p and returning ZERO_SIZE_PTR.

Because the name mirrors __kmalloc_node_track_caller(), where the leading
underscores only mark the track_caller entry point, leaving these
differences undocumented risks leaks, double frees, or use-after-free bugs
in future callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-devm-kreal=
loc-gfp-zero-v2-0-a0d88554d3ef@oss.qualcomm.com?part=3D1

