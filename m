Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4BC4606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Si0bn3gz
Received: by kanga.kvack.org (Postfix)
	id CC4C76B05B8; Sun,  6 Dec 2026 22:13:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9A9B6B05C2; Sun,  6 Dec 2026 22:13:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD8A36B05C3; Sun,  6 Dec 2026 22:13:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 91E426B05B8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:13:37 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B6BB7A088F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:13:36 +0000 (UTC)
X-FDA: 85515716832.19.9AC7639
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2527B40005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:13:35 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=Si0bn3gz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796613215;
	b=3hrHzJ9rCLq5LWXLHdOuZ5KsPMp6a2HHlrknZmwTRXzDG/qAXavLg9R1A6HEH8lFjWgLcS
	jZuE303Jt+qlcJ5q90owK5M9xoSWXOpboXtV6d1CeT/tjwcc6PWon6cDnz7igWt39Q6rVB
	CuVZ8wWqGAduSnrScG4NomY41fWCzgY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796613215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WzM3DZwF24ObhlSLfemuaZp5gjcz6zJR2vYdAow4DSY=;
	b=iOH1WnCfAcqi/3OJwgwOS9spiqTLiLg28WPGEs4dJE05oig0WgVg3Xu7i+pTg7f6pplz8I
	PQNqPfBNkBjnZBO56xkSukZESnJ4tqoqM2ngLqP2sscvMuOfXllLnA4YtlYodZOLPWq/cY
	oxXyYBUeoO39FrFrzQGtYXII48hPqXA=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=Si0bn3gz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46BC944DE7;
	Mon,  7 Dec 2026 03:13:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4621F0093B;
	Mon,  7 Dec 2026 03:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613214;
	bh=WzM3DZwF24ObhlSLfemuaZp5gjcz6zJR2vYdAow4DSY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Si0bn3gz/26Yq0+EH57tpp4C2iMO03uUKxTRfbwkMkuBqON8c83+EBq6lk0wOVEpO
	 7qdyXmh5Mw9FSoH7v6H6664lPsFNsE0OXn4CgGYm1c1QfnMXo8wuRHMptSIHtghPzE
	 AofcvpvPiW9v8jUk0+kDyVVeSlxl+g9HJI9cD6BOL15cInWGs1tDggdFz7BdH8MmHG
	 n0bw96ZY8XRzkB/8cBRxP4KQtFIWQ91c21HP+lCUwKPOXL2cAZn5fFMfEjV2iyOstP
	 sQSqQ3cBPdBupdWrUJ4syI166HVK7ux6XPerBE+DuaPVhDkGIg35iLDQY7iXxiQ5jp
	 hktsmRR9pun9w==
Content-Type: multipart/mixed; boundary="===============5002509378178249333=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <a0e4739a2f8419f78aee9bf4ebe5f4c631bc5d47fb7c926f29e0af752153d8b8@mail.kernel.org>
In-Reply-To: <20261207023553.4591-4-cuiyunhui@bytedance.com>
References: <20261207023553.4591-4-cuiyunhui@bytedance.com>
Subject: Re: [PATCH v13 03/10] riscv: add common helpers for preemptible this_cpu operations
From: bot+bpf-ci@kernel.org
To: cuiyunhui@bytedance.com, pjw@kernel.org, palmer@dabbelt.com,
	aou@eecs.berkeley.edu, alex@ghiti.fr, dennis@kernel.org,
	tj@kernel.org, cl@gentwo.org, oleg@redhat.com, ast@kernel.org,
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com,
	puranjay@kernel.org, broonie@kernel.org, cuiyunhui@bytedance.com,
	dave@stgolabs.net, david.laight.linux@gmail.com, jszhang@kernel.org,
	tglx@kernel.org, conor.dooley@microchip.com, thuth@redhat.com,
	ajones@ventanamicro.com, ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com,
	zong.li@sifive.com, debug@rivosinc.com, seanwascoding@gmail.com,
	andybnac@gmail.com, menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn,
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de,
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com,
	justinstitt@google.c, om@kvack.org, qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 03:13:29 +0000 (UTC)
X-Rspamd-Queue-Id: 2527B40005
X-Stat-Signature: iqm4f7m11kykqh7mw1stc557syytegt4
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796613214-464978
X-HE-Meta: U2FsdGVkX19rbLqFgoOxvrco/bvRdqY6J3zHmMcLQVER2kzXml9+zppaTeMCAfQJJTjY6Xs9cyRXQG78IZkdt7T0UdMfQxq7DHlHzoKzLV4pOlN5TVy+F2CsJ+DD2BOMYDhviqdKYuPaTdqlRWh9pj8RkMozUW/IIGQ1RLcm6myzRTBnjnn3/2Gu+Jd9uOR1BBP8T+cT444EbMrc5tXzR1++Kez/LMSHWtVsHiwIo4sx+oSJvYLYDxyMVrIJaOGI2rCaCXp8kjI3pP3BmpayzJM8uZ7426qXkpIPYzofpFs6yxVghi5lcX7B1tWoDyNH3yOrVF+c7hc54yt+9Re3CgOrcaq6BOGuF2qeUapuD0Y023xb3g8K+5Ooh1VBID4owpiwiwFPAhjqML9/ZwjSk53n2fHCiz5gwRDznrYMSt+NcJJaToIW1ETYWXUOpZh7BusbXSCwn5h6KjsShI3VOyFtAb0elxpth69BZQazqFUO4SlyljFQ2YQpNtSm8PwB+WRM4O7uR3Xyxjo8wwKyfiqHiAnKu4ggEFOWOKBEQc6IQkzN6/1DL/VIi5q1GvSr4LuV8nPsyUXoPx9iXqvJeyMYFKqZYWmmOH+nFZ1X8BLZVRb+0JXM+p67kf7tTV61KPxH4zdSFVOefU7Mh5kc0viDwSij99zraUxqAmb39iq7BkM4JfxCmjf3kj6mKFB0zNCz8oO5A9eYjNL2V5WiQkwZ37HAF9zHFLntk+12LCcxcJfIBtUkZrihqdDguSby+TWt+SwbgUY86MIvdQdb6i0kqTn3mHu7ISljmNA9p28z5jCSaRSR6ZlXKLtRfbMpd/DUF+D7MkX8WJHRBaol9hlyu1rt1YrmrUCR443NnEHCxpIQoBjptThN5dA3ao32v4gC7Q10wJgUgM21poCwPFm59sDTHrj5UggZKIlRcqA1i4eoUZ/+ca7lUNPYYrCGKZDFk1+TysD6pIy7Zb0
 L/H+OmlS
 bZ35nZGC6fibR34sL5Ja2wGWGljAhhSUaIs1smsVBvG6MN7YaK9oxaOjm0Ghq63fo0eaM5v6TLKyx/9fzOGB17VXSRXTtEoGdgKxaS4CZ0QuXa+7vcBjitPdd1XUOAKwO5rKxEOiUpMTHlD/0mem2p+94TtiLgIUpvrcELI53hVSFEewUk5oBPOZg5W5Q89AvL0ulu1TLlAFTrJ1d1S5aF6rnSOiNPn7BdSlStNmQVrK6P50o18NvHo0228FiNhxdLOTjAANVKxA5RM3CekwAROomMle7d+tXmslhzRBhF9eaCZaAhVsQIyImvKrMDFORNb5/8ZO4usnc4GgOCTNTYUFpHenM2xovI8bMzLatleruC/KWEj2tNHXiqHr/ZdNbIP6493fZ1mdI5pre/zqRn/oR/COw3TqivkxP7yCWFBpnUosn0jcgfHIReioAvct1PcduU2ST5E8dmWvcBo9EwG8wOb+XBeYziewk6lPOAeV9OWGPFYye1YwT9l03+Mp95Dg7t2b3J9VYGj7PIL1VGuWbZn9ilDykwNoOPVePkRCErFLdF7fDZe1MQDPHwIp0ZAtDEESjvuxbFyjEx61kwGWc8qfc9T1xBgIjiAcurtYscN+18OlVK9RO9xAul1T83o3ktONboQNoWqqI0F9qM5IhSpj5jwknCkWCe+gmjNckqXsvcm5hgk+R9JDwkNVL0HthOpxprjHRfO0DwgaVPE6OU169XekBX4jdhiyE2yg9w9wlzqgGg2+WAi1Adt9tD3cdPMAXPCnkLMrVEpZc1fHTjw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5002509378178249333==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> riscv: add common helpers for preemptible this_cpu operations

TL;DR: Not a bug, but the '.option arch, +a' wrapper in the new riscv percpu
AMO helpers may be unnecessary; only the Zabha callers might need an option
string.

> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h

[ ... ]

> +#ifdef CONFIG_AS_HAS_OPTION_ARCH
> +#define __PCPU_AMO_OPTION(isa)					\
> +	".option arch, +" isa "\n"
> +#else
> +#define __PCPU_AMO_OPTION(isa)
> +#endif

[ ... ]

> +#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
> +static __always_inline unsigned long					\
> +__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
> +{									\
> +	u##sz tmp;							\
> +									\
> +	__PERCPU_AMO("amo" #name #sfx, "a", tmp, pcp, (u##sz)val);	\

This isn't a bug, but is the '.option arch, +a' wrapper needed here, along
with the CONFIG_AS_HAS_OPTION_ARCH #else branch that exists to support it?

arch/riscv/Makefile always builds with -march=rv32ima or rv64ima, so '+a'
does not change anything for these native width AMOs.

The Zabha users are already under IS_ENABLED(CONFIG_RISCV_ISA_ZABHA),
which depends on TOOLCHAIN_HAS_ZABHA and so on AS_HAS_OPTION_ARCH.
Neighbouring code in cmpxchg.h emits a plain amoswap in __arch_xchg() and
writes '.option arch, +zabha' inline in __arch_xchg_masked().

Could __PERCPU_AMO take an optional option string so that only the Zabha
callers emit '.option arch, +zabha'?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47737943077
--===============5002509378178249333==--

