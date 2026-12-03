Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF180606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 03:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiRslxrM
Received: by kanga.kvack.org (Postfix)
	id 92BA66B05B5; Wed,  2 Dec 2026 22:16:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8DD136B05B6; Wed,  2 Dec 2026 22:16:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CB396B05B7; Wed,  2 Dec 2026 22:16:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4D04D6B05B5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:16:52 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BCCA8A05AD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:16:51 +0000 (UTC)
X-FDA: 85501209822.11.7CA8366
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2D98E40005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:16:50 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eiRslxrM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796267810;
	b=rCy6cRoHIWOhPcDT+DXKU2Rl6oW4MvOb8c69Xn1EI8z41e+aOhcw8G1YzjVJkJ16QNjfhO
	Rqv0nVOG82W1dP48nmJiasG9oHFQOpsavImVCRWzWa9u30saYJ0LB9CZHI731vu5SGiPST
	osX+3bjwFiXTojX+oZyMIvmD8XmM7KY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796267810;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ktroy5CuilSPNxxHet6xQ5QZ1vdqdeXY0zFNvKWblXM=;
	b=100+c5EQ/pqG0R30BHASymre/irDIcRXaj3zER+NQeuEfYTV2f4t23U3dJasvc+iiDmDJy
	TVvswcEqadqJe6AWRiX+0KlZ6PPfQITNXdiEMJHCqzy0hPns+x2EYqs+uC3xtZSaji6J6T
	Vaz5a29U5RX2zhgjqPlwdghrjA4Xxr4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eiRslxrM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4F11F403CF;
	Thu,  3 Dec 2026 03:16:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8EAC1F00896;
	Thu,  3 Dec 2026 03:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267809;
	bh=ktroy5CuilSPNxxHet6xQ5QZ1vdqdeXY0zFNvKWblXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eiRslxrM09IJDlAcfmFLxOeAnhF91d85C+g6VbW9iu7y3OJfs0DxvuNXY47Q0HJ/b
	 RqSzYXlX8E7+/V262Hlq3P6hQqiFYvEuLrK+JD4aRqY5p1Cyx5BhhrD4mnd4g2nZHB
	 Kz0pdTHcoeXH+oxOIgIj7bO9yYiIrhxQphq4v6lBlf/dQXmKWn2rG3HLLagby5GeGP
	 hl4Rm6PoTOUsXxHDpoqb57aOyTWYTfec+UmmL3imB13GnMG7GD2h57t51o5xIPJiAn
	 DpTA/HzOCvTSD2c6MR3FJeQ94cJRIc701tVgiSTRbuf52tWcw+nUI+K0uMtgmqZEti
	 I6SxNzz833fcA==
Message-ID: <sashiko-outbox-247068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 21/22] coredump: Use PAGE_SIZE_MIN for the
 zero-fill buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: "Ryan Roberts" <ryan.roberts@arm.com>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Kees Cook" <kees@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261202031533.1665444-22-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
 <20261202031533.1665444-22-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:16:48 +0000
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 2D98E40005
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: jb7taspxrou4tddttaci45tqod8rt1oo
X-Rspam-User:
X-HE-Tag: 1796267810-965148
X-HE-Meta: U2FsdGVkX198IBCA67+T7+vGzxrwQ9RQl16T4q+rz0ShYhddiyXVquGlEkvAbApGhUbMW10ED4F2grgJ5cvY13Os29uUlMWAabjnxmVL1gqYh56svCamKDhHDGrunp2gFbT0LzhCMUeY/jRB2cy/DJxDa682HIAMuybGtz0DpTAz6fZETIxHQOCI5hG6owYqInqzp1l4U6Whnos1fLcZ+nslfPp3QWTsFZoCsy/OKbpoKAud1oPX9VrokwtUc/lI6wdC0Yjp6lDbIotr/YJp7Cr4lTj6jl/EB05xCCj6quY2YlTWRy7RxnXJ4ySK4dxwcT2ESmGokjr5AO8+R8R9bGQluLZ5pp/zrUx6kcpJ6cY4Xv5bSMtwdeTKwFjPUlNgjY02u03AYjWhbWsAqODMxAmEI5Ljz5SX9ecn21EevBph7KqbwVddLSVkbkSTqZ/cF/RQ4PYb2x5oKEufx3L9U7LS8sDOnP0UcK5XlSJQJ4WfNV+nbOA1NAaLz5ZpmJPRa/GuJm8W4TuN/4G/Elz3Cac7ofOrxHbe+qb/YOL6Jb8yT+AnyDLOHiLSVswE5LcBqVJfBnVa8YJqLvSQXDktXEo+RvjiTTg77xN+cH8kOZ+ynLpcd0yXifA/zzDzrh9Ps3ZG1EefQa5jhJ2q1qPyVGwnAURi/y3hvxrKxqkCYnqs+EBoeBYL3hCN5+2aUFtooKRMc5QQLt9jg/oR0XqTvSYwH9wpRLzRw7sKfKuksykqIaveKaDd1Jn6Dkib4qJawuvCSrGI7ObwofULqz0KPiF6/JhZIIfZo6uqkrCiu6SAQbxV8ON1YqueQH2fEQj1L899d6eA5Vj5Ak6cmB3dg96UYBRrP5KgCO7iWAY4RUhtZkJE3P1055NoY6aJyGKsNUAfTNT6rByFzPAJ5EtDNoROM2UT+0nBRH56j0YCpZoHrEm2WWr7VUjtcb6dFPc7BCW8rrQvSvsyk+yXFnb
 wEO+xxdF
 WLcD+6/o4rx/NK4GZaJESzk1YoeL0juoDx9FXegh20TJrKYBNUT0DoSl42HzdswwJpcGoaO2sC/3jwWjPYYJC/L0b34YQXa3HlPzJ7okpkNUgmuUkBmnii2qv4RzUL43TqjGRS++YBSQ9K9gXCsBkX9hpS6Pt/ejz9fvlALaaO9w6cIXv+K+50TTdEC0kRaw8p4i5sZvLxyf5Pal1USSdSJJIRmsAaAW7nftK+5q5arIHEH+bN1rELniy8Rj56g1u/qKBzBH0BbjcyOOz8P7+sIl0Rgplr78EdcrNQZT7tDT4cn7j6fqUS7Um3n3SR4L72nbj8VAQ/NuzCJdgo6DA8HO4d6gLUmbW5dljJcJ8ceMW1tcTN4fkl/jWgt1bRtmhnmkRkvbBmkhgusUE6+tmWaeVX5Lv9+W9znddH6eRH7ru+FCDp7SjBdWByyrrOHJ3fM7H2HgFgmDj/JkSoD9qFXL9W/MUG/LxngY8AbaVfWGUfHLLw/dMEEpwAaohIzkXYzbPMznObUB7k92X7g277cZUYpZBMr12DuVGkQAtNmMXP51SReFDjxZ9U2S+Qs4da/7DH1B5e/jGVcG2hsjMbfSsAPAtObHjOekdb1oxBMW7h9cE9TqeyjPnAno6CT5cl+fl5g8b0TtZwzYKNo6tcIIJwnIzjFyeeRX6yK2GkXdw17Up6y6ZR8uZwY8Q/AichmmsVUKNNqjPP7hlWyRmHE4HNPIG10dfOXgS+8t9seoNTxysEkfHpaDpOvGXeW+OV+w9MC7eGrfwn3vBkbrOAgy/ijFxaWoRD+v97mayJmHO22gtJqVfWhBJaUcfMl7n1gZ6l3XD0uhh8F39QwZyDAyjnCQAoxQ2NPPrK1b1/gsZyITSeMojDosoUPAVQml2lpfDC3f3WoB+TaZuU7XubDwoQs6HZQMhR2bl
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
- [High] coredump: undeclared PAGE_SIZE_MIN and
  DEFINE_GLOBAL_PAGE_SIZE_VAR break build
--

commit 814f39fe7ab34dd716c7efe55a610f159148a21b
Author: Ryan Roberts <ryan.roberts@arm.com>

coredump: Use PAGE_SIZE_MIN for the zero-fill buffer

This commit reworks ELF_MIN_ALIGN, elf_format, and the __dump_skip()
zero-fill buffer to avoid relying on PAGE_SIZE as a compile-time constant.

> diff --git a/fs/binfmt_elf.c b/fs/binfmt_elf.c
> index bf7f8f47548d3..9adec104a2113 100644
> --- a/fs/binfmt_elf.c
> +++ b/fs/binfmt_elf.c
[ ... ]
> @@ -93,14 +90,14 @@ static bool elf_core_dump(struct coredump_params *cpr=
m);
>  #define ELF_PAGEOFFSET(_v) ((_v) & (ELF_MIN_ALIGN-1))
>  #define ELF_PAGEALIGN(_v) (((_v) + ELF_MIN_ALIGN - 1) & ~(ELF_MIN_ALIGN =
- 1))
> =20
> -static struct linux_binfmt elf_format =3D {
> +static DEFINE_GLOBAL_PAGE_SIZE_VAR(struct linux_binfmt, elf_format, {
>  	.module		=3D THIS_MODULE,
>  	.load_binary	=3D load_elf_binary,
>  #ifdef CONFIG_COREDUMP
>  	.core_dump	=3D elf_core_dump,
>  	.min_coredump	=3D ELF_EXEC_PAGESIZE,
>  #endif
> -};
> +});
> =20
>  #define BAD_ADDR(x) (unlikely((unsigned long)(x) >=3D TASK_SIZE))
> =20
> diff --git a/fs/coredump.c b/fs/coredump.c
> index 82ef9d115999a..e9658771c2173 100644
> --- a/fs/coredump.c
> +++ b/fs/coredump.c
> @@ -1442,7 +1442,7 @@ static void dump_end_record(struct coredump_params =
*cprm)
> =20
>  static bool __dump_skip(struct coredump_params *cprm, size_t nr)
>  {
> -	static char zeroes[PAGE_SIZE];
> +	static char zeroes[PAGE_SIZE_MIN];
>  	struct file *file =3D cprm->file;
> =20
>  	if (dump_sparse(cprm)) {
> @@ -1460,7 +1460,7 @@ static bool __dump_skip(struct coredump_params *cpr=
m, size_t nr)
>  	}
> =20
>  	while (nr) {
> -		size_t chunk =3D min_t(size_t, nr, PAGE_SIZE);
> +		size_t chunk =3D min_t(size_t, nr, PAGE_SIZE_MIN);
> =20
>  		if (!__dump_emit(cprm, zeroes, chunk))
>  			return false;

[Severity: High]
Are the definitions for DEFINE_GLOBAL_PAGE_SIZE_VAR and PAGE_SIZE_MIN
missing from this tree?  Neither symbol is defined in include/vdso/page.h
or any other header, so fs/binfmt_elf.c, fs/compat_binfmt_elf.c, and
fs/coredump.c fail to compile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202031533.1665=
444-1-ericcurtin17@gmail.com?part=3D21

