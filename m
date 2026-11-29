Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D052606A326
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 07:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=dc78UcKS
Received: by kanga.kvack.org (Postfix)
	id 713936B05B0; Sun, 29 Nov 2026 02:41:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EB0F6B05B1; Sun, 29 Nov 2026 02:41:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 601266B05B2; Sun, 29 Nov 2026 02:41:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2CA5C6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:41:08 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 9560712025B
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 07:41:07 +0000 (UTC)
X-FDA: 85487360574.18.803871D
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	by imf02.hostedemail.com (Postfix) with ESMTP id 7C9C980004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 07:41:05 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=mailbox.org header.s=mail20150812 header.b=dc78UcKS;
	dmarc=pass (policy=reject) header.from=mailbox.org;
	spf=pass (imf02.hostedemail.com: domain of manuelebnerli@mailbox.org designates 80.241.56.171 as permitted sender) smtp.mailfrom=manuelebnerli@mailbox.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795938066;
	b=tAAJ5E5qBYdVAfxLxUc523brkmtBnBhSoerWilNtUi3A1cL20ePRlwD7aUz02jdnysqgH3
	znfIZzKFbj1L5WQNPs6gE5lGqaPm9WJzckLIomJWCkBIub31tAfp6q3R6F7IRfzhjZSZ0D
	NPzACn08ZzxDvLB0/IluPvp4ZZ54BNU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795938066;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7mQwl2XfIlq0By1RCby2Av24QwMSQKbAWNYqBypl6GU=;
	b=ci0n5pnHqZjyftMk4EJVQaEjAzllddKtmGV9+3Z5zuh7Ql6jyKoEOGZvBZhLh7Vaxk+CVb
	/aM3TQBbWi406Qnpy/V6yFaUj/KeFMAJGUMEIGqSNg7rfZ9IgNIyqtEd+wTCs7fq1IogSK
	T/aEiCxX6XrHBlZEHx8NcNKvdBJhx94=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=mailbox.org header.s=mail20150812 header.b=dc78UcKS;
	dmarc=pass (policy=reject) header.from=mailbox.org;
	spf=pass (imf02.hostedemail.com: domain of manuelebnerli@mailbox.org designates 80.241.56.171 as permitted sender) smtp.mailfrom=manuelebnerli@mailbox.org
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jcfGH5hwyzMlmW;
	Sun, 29 Nov 2026 08:40:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795938061;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7mQwl2XfIlq0By1RCby2Av24QwMSQKbAWNYqBypl6GU=;
	b=dc78UcKSbdcYbpkJz4dBdb7M3nUmjgT37L7fJ7HQaSxCYr/j1/k4g0PrsrGvD8nSYZle3E
	m6soAUpxPsgFctwR049zr75FmF9pil2HUSpWRKM1WmUEq9l5X1Tp3JmvIpUZYUQI1jQdiN
	NgaCO/XgMVnSOHqjJqx6kU5s5UFjo2po8TJm+K6ge7QTBr0yDWYVT/CzPZBCA9ofX/S+Zb
	lEd+kUrpQXajCtZ4IvI96mtr19+RP+1mv3CVWnVlAa36zvv4uEMAX1GWQ4JRRWxvNYMK90
	A1SY8lh8qYo9Qt2/GPfBSo1BJMvSeZ+lowOdtNjFlLNCANVjWDqCc3iI2oFoRA==
Message-ID: <64a9e601da9b44bd8f8b141023c5b214b89cc34e.camel@mailbox.org>
Subject: Re: [PATCH v2] slab: fix the kernel-doc of kmalloc_flex() on
 counter overflow
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: arina.kharlamova@mbzuai.ac.ae, Jonathan Corbet <corbet@lwn.net>, Shuah
 Khan	 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Kees Cook	 <kees@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo
 <harry@kernel.org>, Hao Li <hao.li@linux.dev>,  Christoph Lameter	
 <cl@gentwo.org>, David Rientjes <rientjes@google.com>, Roman Gushchin	
 <roman.gushchin@linux.dev>
Cc: workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
	linux-mm@kvack.org
Date: Sun, 29 Nov 2026 08:40:44 +0100
In-Reply-To: <20261129-slab-doc-v2-1-666aeac2fcc3@mbzuai.ac.ae>
References: <20261129-slab-doc-v2-1-666aeac2fcc3@mbzuai.ac.ae>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MBO-RS-ID: 56d5ac669de922cbc2b
X-MBO-RS-META: b69k6u3kbq11k6j7quksn1sm15d5snb7
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 7C9C980004
X-Stat-Signature: xkjhsnxq5rxk1nu4rcziaj9wrd1ra4zo
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795938065-314785
X-HE-Meta: U2FsdGVkX1+s4R0RS8sCGr7CtaojnqF/7rqO8qgKwECspWLRb61WkQeLC2VgV+HuUNwd69lXjZt5jZbjknvnGCbNIcbqYv7y1DLkukCY4+e1a3d8JUmzK+rqO2nf8D+z8v/7C/mLv3prsXTSDvK87bvuHryGVWD5atEFT+/06PJ6p9nzEvztC4rpfkFILf6VwK7JfwsTJRYsl3vBh05MTqkrCX93d+ZkY848lCvQIfH4v8Ut+7qrpjMWsrkI1cNfem8Gg4Lo5t6uMlLQUGmfEfAUiJbZ7JZYa9RLmh8UtqwigGQFssr2o/bTeYnFMWF3IGkYwdALOpZGVbpbsZYrw5wvOv8h3klrb10aGw8SdedvdqumEux+fq4FWVEHm6/UwHD3svMfSxnvTbwsJ6VrS9k/KAhgsFegDjn/adakHgymbVKY1X6FKxM29VyPNhMsPvAy/mC3eSHIPweQcfZYvcfj7Sp8KwAUo8JISTT8SM9OTnWKaemIkdDD6LNN7pWk46+l1hWA90KRfOaTlbfy0GMIhmz3ZYW4m+HG5N4fvBEB8XKqCAdMA9rjYTqwd076lFgJ/Le9ZlXOUndxOlZmzFHqwum3Yvhd9JUr7CzH5IPlu6PXalPX626ubpFS+v8WPT+TtWkJgwCF8JqKZ9hIubOxuyXeT3w43HRpmuQYsKqigcfzef4M6od48ALSGpjfjK4JvihYrKozTAlYBRKXNewMijd+Wm0R4wgczCnMU+67q97a5TBvKrRulF7QFvTzlmjmrFR1bVv+cSosNdPJ78tEfu+beHA7G3wniZWdaDDH2J11MHJNURXX1JfomQYFD95LYJEcK/CxcpnPrKqqameyLDJmIfuwMvyr1S4LcLcRNc9MLUL09TGQozbZJZ11RAXsqfz+Ud9XkJOoVYv1ObyHtIrjP3uLAvzRQkPaOjSQwXr10HsAEtn9Cm+GKxeRJfu9gtJE+wpLeS6QGq8
 Lk2ZBh4k
 BcvqpstWzxphAgYSAKvFwIvZKsc05g+zVbJl1V9tpLBCoW1gtnL3qOJr/D1SZSWVYYK4foZFTN36A20H7ctsW+VRPi745Cv6y39b5HuVmwhcc1x9f0gdxmNBNAg1yQymZ0qIHJPrv76RVsl5WBfXI4Pu6yWI3ego7H6LzsaGwOKQKRPSHiW5iRIfScQlkq3BM1vDIg7Pev45ln9TdRIk4fSBI8dVCNgAWgwmcImc7m90NfwtGmxvBpfbMgFDGOaCuweqMqcp4Yx1DJhRk2Jbh2Z1VlCUNNBJoJlTWxYZYeTKIPGnp50W+Cfp89Wm4OjTsATImmr/x7n8FetZHKc9QXo1G1XJ4fGc26QeJKoUaVqfy058B/65QNCO23u/cxLhCVR5J05WUjkvL+cqt2YiXLrZzU9Du/q4fo8XTnBm8NB4avJMFSE/eo/JROCsKqN37EhvrWIM9CQvulPQCQFP7i2dAyZ78sMXa4ahgMwhu2o75MFHj00hjj4p2wPmTgx+xFHg3Ot1q6XuaQgmaLKGrZyJhk+sLSnT72cc/h/qkUMV5JZ/aWFi66vt58JtfgQXiAvOZOCZza3nIowUJfFQdXUyV1Ucupb+QxFVapjuFeEIBUF+X6pBwOQ7WIbHsy2D9A8/ydvphJN2dixRgHRQ4MizH9uyZHRh0kY+ekwJLV2r8GQeTbDrmTzO5Bw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arina,

On Sun, 2026-11-29 at 10:04 +0400, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
> Commit fa5c82f4d2bb ("slab.h: disable completely broken overflow handling
> in flex allocations") removed the counter overflow check from
> __alloc_flex(), but the kernel-doc and deprecated.rst still say that the
> allocation fails if COUNT does not fit in the __counted_by() counter.
>=20
> Update them to match the code. While at it, fix the Returns: line of
> overflows_flex_counter_type(), where true and false are swapped.
>=20
> Fixes: fa5c82f4d2bb ("slab.h: disable completely broken overflow handling=
 in flex allocations")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---
> Changes in v2:
> - Shorten the changelog and the comments (Harry Yoo)
> - Rebase on slab/for-next
> - Link to v1: https://patch.msgid.link/20261124-slab-doc-v1-1-9f14dfce47c=
8@mbzuai.ac.ae
> ---
> =C2=A0Documentation/process/deprecated.rst |=C2=A0 7 +++----
> =C2=A0include/linux/overflow.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 5 +++--
> =C2=A0include/linux/slab.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 10 ++++------
> =C2=A03 files changed, 10 insertions(+), 12 deletions(-)
>=20
> diff --git a/Documentation/process/deprecated.rst b/Documentation/process=
/deprecated.rst
> index 22a5e62c92ea..ea392cf36fb8 100644
> --- a/Documentation/process/deprecated.rst
> +++ b/Documentation/process/deprecated.rst
> @@ -405,7 +405,6 @@ become, respectively::
> =C2=A0=09__auto_type ptr =3D kmalloc_obj(struct foo [, gfp] );
> =C2=A0
> =C2=A0The argument gfp is optional, the default value is GFP_KERNEL.

could you add this diff in you patch?
https://lore.kernel.org/all/20260909141255.1367539-2-manuelebnerli@mailbox.=
org/

Else looks good to me.
Reviewed-by: Manuel Ebner <manuelebnerli@mailbox.org>

Thanks
 Manuel

> -If `ptr->flex_member` is annotated with __counted_by(), the allocation
> -will automatically fail if `count` is larger than the maximum
> -representable value that can be stored in the counter member associated
> -with `flex_member`.
> +If `ptr->flex_member` is annotated with __counted_by(), the caller must
> +make sure that `count` fits in the counter member associated with
> +`flex_member`.
> diff --git a/include/linux/overflow.h b/include/linux/overflow.h
>=20
> [...]
>=20
> Best regards,
> --=C2=A0=20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20

