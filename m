Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 677F0606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaCIqqtG
Received: by kanga.kvack.org (Postfix)
	id 2EC9F6B00EF; Thu,  3 Dec 2026 09:18:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29C9F6B05B1; Thu,  3 Dec 2026 09:18:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B2F56B05B2; Thu,  3 Dec 2026 09:18:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E75946B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:18:13 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E80AAA80CD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:18:12 +0000 (UTC)
X-FDA: 85502876424.10.5743D5F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 4625E140013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:18:11 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SaCIqqtG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307491;
	b=Sr9JmRXZ9lBh2KjxWegFt/htzpCN4eSmgZFKSIOYxKRokxTXJYVRhqerKedqJm6vQuB6lb
	1W7Mq+/bv0Bswdma1QT2rlQZbjhIx7Ta50kkkJLAUEXvoII0okXHiNoLzizzmEsvq4oOi4
	wkW11L5elwGmtPoOFaWFTlHGK3y89Pg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307491;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/gog0zo0AVuh/UFTfrwJobjTdJQY5noIxhZ7qRzf/7I=;
	b=YEsQbRoGJXrHNWYsEdTXa9O/N46nkqZzle3uv69kaD4mFd0fO40KaED+xuTHyhAGzVu4zu
	aKc+IQbPrEfjKHtK4s/V/d72cpqQ/YnQzICQtcGwc8zlEa3cywNSVZbGoipEghE0nXU4oQ
	qSEzy2aHX5nM5emYJf4mF+dGpaCh1J8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SaCIqqtG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DF4B140F26;
	Thu,  3 Dec 2026 14:18:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0FC51F00A18;
	Thu,  3 Dec 2026 14:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307489;
	bh=/gog0zo0AVuh/UFTfrwJobjTdJQY5noIxhZ7qRzf/7I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SaCIqqtGzHgQHzLFWHWggX0T/j7wjAHMYt3ZH2LWUXd4wUoMLChYse1TTWnxSpbK6
	 45loDXkn6H3NctiY0sAY4J2A8CUW8r2LXhmpxnbkpqsZDVQlcWY3LXev+MeHRFFS4d
	 iwPU/8rG05mYZNGn5hVTCxLRVXVE3IxsImgrg+VsnkqyGDEHqCUxTX9PdXoeOzsA1a
	 EJExad5w1p2ij+dJMJGaZCkqamNiJcOhpSNFQRtLRXE3JoiicjLOi1e29LzRKSJvYA
	 azDRwtfKexqHSfmho0pJVq++PUa4mvBFjXbVsUq1pCQxRzHTaCwNNkY/0sm+oywDFc
	 ZXNm6JqQ7FgEA==
Message-ID: <sashiko-outbox-247942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 05/10] riscv: implement preemptible this_cpu void
 RMW operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, david.laight.linux@gmail.com, jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, nathan@kernel.org, nick.desaulniers+lkml@gma
 il.com, 
 morbo@google.com, justinstitt@google.com, qingfang.deng@siflower.com.cn, linux-mm@kvack.org, bpf@vger.kernel.org
In-Reply-To: <20261203135328.32990-6-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
 <20261203135328.32990-6-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:18:02 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 4625E140013
X-Rspamd-Server: rspam12
X-Stat-Signature: 38wji3ohah8nac4kfdan5tk8w1run9ex
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796307491-202124
X-HE-Meta: U2FsdGVkX18WY2azkFerRonnJwzc7No1et0xVUChqfXBUPTe2luScv5jaMKVrzfm2POQy8b3CIZnkOHZg4/RNpauPO4V8pZZTUkciheDiTquZXlmV8j7kgvpVByEwb8JdG3Y0KEp1jV6zIIczAKiSTFNgIWSc5A4UTBLR8PTFYS3Sloi/McNrCN1bqOVG9N8rbgLhkrh6tkxGnGFttsMWr982VyG897LAHlatEyjxrwYzdUxsL2q5cpMrb34bO6Oc/Nlt4CsjHTVMW3Zl1qTST8l4K0BiyskX6ozGqqh+sFnN0nuMUR39FaI+G3MufEIAsqsZ4XDpsRTcnfv6is5EUjsqN4J5VShQgTP2T+7hDzxPNBQOhIjWHbVkwC+isZD+nHmTTkU/8HQc8ut67U7iEplFsF0IJKTlBwA+YdAYVfEIoy5ueV88jAU115prtM8ognfOFpJnuaVL/Eqz2Jl98AZ8jdP0ca5FHOQHXWg5DgT1+90MdD1PErT9NUb6aiRB/4gTxE6C6qYScc1ZqfuEIqIIp/I6HbV4IPcB8yIZha4fzN+ywTPv/RmgBVrUIeY/TFhrkL+8zdeddYDQTjYHW5A3PvluHqQY1OSxu7XIf5ilaAlbUSpQV5CRIJ4n1TS2cwETEkjzZ1emqCeb4FjRkl3+wC1W2xrKSV8wxSVJeEQy52u9gq6KDIvLNG2tHjP+zDVTTTRS/wrOdEBfEywvNaZOguILwfIRS6G2UiTlx9W0UBw6wT/hsKl7oneTpU6fyaPOj2B5QmakZWJEVRNVQSvJ+bM54MwTorpZqnuvwBCFd2CS6i4+HEaPyCoYZMPO6sKCgDY9aRM5Vdi+XNrsx84miErADgWjFmHElK1KK5cBiF50NNYYIwCCMw/kb5z7MO7GR8F57MKAIUAddLTKTxVQPBAN0DnU2HW8jESNDiUXuanuqmjEwoGz+nIYlcc8YSzAjx9lb+IF1tfAIm
 07AXt4FM
 XMRYZiL0Av6/UjeruPV80swp5HlWrLpTcV0Q6XCR/qCVctON+fW2M8N6F+oFCC+cqrdOUpaPGoIrqijq1Zjzy0N2kXBN9he7NXgA/SAoWyIFKqXn/IF94jFctSmNHdmH6eLKGyGY3pw9yyaZlaAtezRxHnM9hS7VzVgAJEERUAz8rYyYdhXUA4LKeLmUVyr24OWsBw2KylqvKhyU5u091TKzEkxvZtw8d5Y9sbH7wmazrY3ARFdMLmQ6RFl48tSTmVbc9d/z4PnoXE76kBZaw/pJGrdCpWNtXt4C9BtAWax8df0t49l4z/ss3AQIVipZNQH/0C18A3pwBum2GdwnAzNfItailnVoy4obQI2gBbu+ICHXbKMlPKuI/MujijODKZqOrh+NeAgoBgZfVr5TjleXG4QaPepG/GUozkC3+sDQm5nvxefZfM1ErML6vEc3w4nkdawVoOJgHUOj70/pyKXb06QyXapR/acAJwH1H4eMtqufcui3gnXeqRzlAS0DsM4n8IocozQuZiZxZC8WnikJjTRgE4DX5nEVWvqK0B7xDGsf/RoGSYp4M8ui5UjTRkHyBqGOXXhC9dge6eE7YtTRSx9yW8mdNh6pVKair9KHzqMaYA6HvXhJspv0bGrLCXLLU92HIrJ8/yGUm83tAi5zBYsm38BBewr/gjm04yoHwbLwvJZAYkRT2ntW5SIXLmf5h/TyM4TaOuLWP6wpPC2lAOFaXZ8CLbUIKIrHT5CQRZwA7Cm1kLGUr3OqRZBdDOIA4lbr8/qeEj7Zyuo5/bkItWHEfNtWOWHWJDMaX0rRKkF25P9rqEqLdqOg5LfK0neM906WhVRm7Y6t4P93WO7oeujiuxzscRAD0AVnxmoc6j2AthZq8KLpd8fzPhmuvxibVNarl4TjLbzKS5F4Jrttv+X6GGSjvPet9lxUspzSQ6EJeH+l9kadcwEcaBVlGvbmN/lX3IqU5eFPbk8CgfvHGunkA
 U11Jz5NW
 SQ+L6PSxvuk0ByYLILYCNw==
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
- [Low] riscv: shadowed local variables in __PERCPU_8_16_OP_CASE() macro
--

commit b17c7b8c85ff68f07d099aefa48ef38f45469f69
Author: Yunhui Cui <cuiyunhui@bytedance.com>

riscv: implement preemptible this_cpu void RMW operations

This commit instantiates the 8-, 16-, 32-, and 64-bit preemptible per-CPU
RMW helpers for addition and bitwise AND/OR, and wires up the void
this_cpu_add/and/or_*() macros to use them.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld

> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/per=
cpu.h
> index cd88618889494..e39210ddd5026 100644
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h
> @@ -221,6 +221,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
>  PERCPU_RW_OPS("lw", "sw", 32)
>  #endif
> =20
> +__PERCPU_AMO_OP_CASE(add, 32, .w, +)
> +__PERCPU_AMO_OP_CASE(and, 32, .w, &)
> +__PERCPU_AMO_OP_CASE(or, 32, .w, |)
> +
> +#ifdef CONFIG_64BIT
> +__PERCPU_AMO_OP_CASE(add, 64, .d, +)
> +__PERCPU_AMO_OP_CASE(and, 64, .d, &)
> +__PERCPU_AMO_OP_CASE(or, 64, .d, |)
> +#endif
> +
> +__PERCPU_8_16_OP_CASE(add, 8, .b, +)
> +__PERCPU_8_16_OP_CASE(add, 16, .h, +)
> +__PERCPU_8_16_OP_CASE(and, 8, .b, &)
> +__PERCPU_8_16_OP_CASE(and, 16, .h, &)
> +__PERCPU_8_16_OP_CASE(or, 8, .b, |)
> +__PERCPU_8_16_OP_CASE(or, 16, .h, |)

[Severity: Low]
Do these __PERCPU_8_16_OP_CASE() instantiations trigger -Wshadow warnings
on __ti, __off, and __addr under W=3D2 builds?

__PERCPU_8_16_OP_CASE() expands __PCPU_OP_CONTEXT() at function scope and
then calls __PERCPU_AMO() in the Zabha branch, which expands
__PCPU_OP_CONTEXT() again in a nested block.

Because asm/percpu.h is included widely, these six instantiations emit 18
-Wshadow warnings per translation unit regardless of
CONFIG_RISCV_ISA_ZABHA.  Moving __PCPU_OP_CONTEXT() in
__PERCPU_8_16_OP_CASE() after the Zabha early-return block avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203135328.3299=
0-1-cuiyunhui@bytedance.com?part=3D5

