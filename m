Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56C05606A325
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fTudaD4Q
Received: by kanga.kvack.org (Postfix)
	id 965756B05B5; Sun, 20 Dec 2026 11:06:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 93D746B05B6; Sun, 20 Dec 2026 11:06:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8527A6B05B7; Sun, 20 Dec 2026 11:06:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 634C56B05B5
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:06:34 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C684B14120D
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:33 +0000 (UTC)
X-FDA: 85564839066.26.4CF4699
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf05.hostedemail.com (Postfix) with ESMTP id EA46310000A
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:31 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=fTudaD4Q;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797782792;
	b=ICOeqx2mooPIC7QwC05eujyoVFn1ydl91wXJDb07XtEJ/Qt4N3MN7jtGNjKXpmIPMLH3N9
	XiNkBlOiTyJp7RDmIP7lxLC0CVIWqtQi7QjmxS28c6vEZbVBdeS6VQx2Jqun0AoPTEuD15
	a1UptgaGKdFoUoiiI63s6vUSUF/NE/M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797782792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
	b=L0FcCAZhnA6kHjFhE2ug68OtFRhDRvuQJdZCwjS/KoAO+tjx3vYQwUi55B+PHMeRh3Ime7
	C+isHZbpGioo4w0PY7i0RwdknGKcWrH6aVglKm8Bft/qtVNlfcH2Q2jjJ7QlYHsB2EO5V+
	29wzFvUtW0If9XpaX+qyKRV7QpNe1FM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=fTudaD4Q;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so20753395e9.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782791; x=1798387591; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=fTudaD4QJzSxWwh/ijBeF5cN+jSTbPlZ9gKbMD5uip/iFbeMpHnbM7B6iiMaBFZ3j1
         cdrrKNCGcZuvKK9N1fui7z5CK1LsZmQ6v38u/6H9p7XU0SNTbl+0bXhcBP5oqHbOVDHw
         d9RNu0Qdst/RJ+4U9qnpVZIfuOOYvGr6vvZ6M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782791; x=1798387591;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MQ4qPm6QKP96+ivZm6BY6c6NEnFJ1Ac/l+N+FDkwCkY=;
        b=J6sPKxW59KxGOqSknDjssEKW9WVLyvmh8C2HPbz9rERsFg1+oXnwK4QnMyxZa5GpKx
         diUu0kUJQfVZc3QZF5MWTG+xs3llaeicFJl5TKr6CeSPYtmoo7WQVPa7yaTdKMywW9s5
         KoI8L7gLBPGvcpG6UEL9bR9MQqCCuGZ0WYLc9F4nmqwbeMtKKJKjdENTs4ukSrBUKFAe
         /FGlrpLx8cPTG4cyp+DCK3SASI4qBCmfHQIGEREBjaG4+Lo/dtFVlOSIbkDwmtxwPOWM
         tr1JGT0FD+cFCZbt7GiAeyy/UBxNlrN6Fy8i2JzajwBCE614D+Uqvrex5B9ducp8Egwy
         Yc1A==
X-Forwarded-Encrypted: i=1; AL+hErGyhCX17wJfchJTLfxqELhTqFDkLAbMCpS60LhBdGdJ2XSyjZZSSr3s/4edZ6cneOIvRb/LMb2NdA==@kvack.org
X-Gm-Message-State: AB4q+uHJnokN44AXJgIXitN/U+q5zqgCa9jUjok4tQ5zGaYwl4WrTEgP
	tCMKXXivyE41/ePN/ISvEYd9xIkzMCtfFu/yMFoLacl3wxjrPe5cS/V11QmBq1qZoCk=
X-Gm-Gg: AZFdTZdsUVPqoENp29Td7NPucHB9x8po9CnkGKDoQNxC+2UxY95/l+K95H7pSzKCEUI
	m/WdXAMDTgiekBqqVJAcpr8RO8x5VWfQfPoU7VidyWkGO+ygOE8Z36FIaz9G1nyrPqCN6UbS5r6
	kgAcV4Y6HiAlywuGpjFkNsQwZlC0Te1op/QhBkaBuKZRAVGHXl+CI+WJVcP83nz0YnQET24angH
	13JY8hBe07UJfQRAKQL/0IwY3+MSb74gbEZa7zWzXPh2WgCEKgqsAlKs5Pw7OAv+7veyGI/wscJ
	8P7nRWmnPuJSvGNknfUiSPTiCOVC2St+Q1+Bp8tDLGPzlphDaacE23UhuyWy6NQFng6Cqy9AcBK
	9nScfIqTX3mwIFy/bsvHWYVQJxAnT0ELqeCclrxvJ1/5BUh/ypHKcxbO/r2iR302RYgBsi5UQ92
	fmJszeZCAjYQpVuQWpYih7M7PFguJNMX8LmoR3MJgVtmc6/EjrFwzRi/JnG2xmbhvHjD6f9Lvg/
	A2RROZMIBm/0AbBIPkUUDJ9rUYf2MC1WbQpudiP5+ilKA3aYhrc6iJY7XZhJ71KxQPWd2ouNpas
	1KXU/lMAxXncnnIuzpaVcO8JQcZNaVgThKLbD4dk5VB/nBtS8a+xdj6gk45ewPJP42NovWvtWUA
	aQZFDaPlEJs5wa6iOu9vZWGs/VgI09v60gS1z7Ain0LWK9+qGvfzHp8XRk2NIZ+LjcVKFre4vzd
	/6nXtkJmM/nvLJsIYPYXpIu3OHZP8X1LcXUnwkji70icSS4SyLhQnZZj1gxNlpquSFiLJSN8SOj
	Wg3M8XLUcOSO/b2jt3JlC8KnFseoJOcJCaQwiEbtNw=
X-Received: by 2002:a05:600c:6290:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bdb28c28e4mr82823415e9.22.1797782790704;
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm11897858f8f.26.2026.12.20.08.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:30 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:27 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrei Vagin <avagin@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9A_FuQW7nn3Lc@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: arwjdmxy7owob9djz1rsfz36ak8rdo48
X-Rspamd-Queue-Id: EA46310000A
X-HE-Tag: 1797782791-114149
X-HE-Meta: U2FsdGVkX1+AaEogD4Ft8muzMdy60EJEkgpJ0W6WlBripLuxS4uZU6e/V2WmiMuSODxWOVzVtnB9wlyPiIfnWNeHmmWc9PYJ1GgjdfleuYJ1STO137nAeOrZc69os9wBFm/5mUXbR8nLX1xGc6ZkxXa9Mc0JS42o6gLA60gplrZK/HeWMkkxljLHLAavL3ifQMHkN5CPQfAK1YeRvBc7mfxaoEvAFDVaEmGo9XtVE6hvlsJUrT3Dez60ytM9I4oweMtaFs0Akt+clwToSYkwhjpx/JKLcUE9Isbb9P/fY/78F4A/BeoM2p7PwPwpp05H5QsvPceFquDDaRf5171QnNnTIDDihzMDiwuIg6/+y98z8UV2ctwjYAdP+O6PUT1dJwGR3EVSSIHGyEe6o6Q06y8qSVGjPM1+jsgAGJH8X+1n2w3GF6vAnhSTvZfYDerz1m0UZTmDX+Sd06cS5/0nhQ2D3uRUBJ5yAix3qV/lw8MZ3/JkaQxXvl3HjqoMYpbRdq74QtpOTzhhstZhjDqDF4w9wQ5WY74lYqP/8gsfYqK6Bii2t6m2J0qbFNG44Traa502lej98XNYPux15LmHRaZbg85bpdzZ5M6ALwILpBL7DOrGPcnpYZKxFCB3zRrwknqhF/eM66RLXIh3RYZTKms8fwRyYUahFBooM2L5OyG5e4pVKmii9mD5rpJpyYSljMGanmQghL81CJK0BHZLqBUHLU5yKKV6kYthFSs5oNbEBsCllt+dyMPyRvRiMGPuQgW0OGx/vPbdu9C8iAdfR/wU1Va6AkezT1U6o2dDbjgbrSOA5muVtqcWt2eQuzolleXahFWW0l5mIeZvvdBDsXFXnh9f0n3OA5m5Sw6OSTYo2Zrj9uJMkGACWq1y9k17nh6PUTiH+I7AGpQayJWGzOLbk+lMxmS8Gq6tDU7bhbB7ROAz0MxQrEiVY/OVzzJXC+w6/qFvlFcTgtjT7vA
 g8DrEMyW
 rBBRBX3q8Oa/C4BF2uRP5/bkFb8M1veKx//ubffSu4dlkx7Uv3jx5ADj0NHdtyd/uCc745xhPHvqXAsrw9X6/TaqVmuT8RhW0GxO2bjsiBGwKNpjzw5kumCAr+aJLJdVwziwf8Gc6cV6rStmGhllyrP0crGRUayv6Ou8qdFAbueDUQVVZf7EmM9i62o11An341KFTbwCIeIDsApciSv61MWiqRisa6ZrxnpbZCC+0X/yK8sbbabcYx9J9S76a3Vqo5BopPz7c4jdUHFp3jrD/gkUNXXbEptmMrtEir6G7kpsge8VwtJS5yfT0Y408easRpYEmX6A4V56R0B2i/OTHYcDXBAXeh23gAoOsygl5fxP3JzartzFITkG1RavfE4oZ26D6LlrubLugLvWTF3gchPrNc5qraMsDPJUD05WEnFzm5U+JeQPjrS2Dy/qFqOXuwhnqMetJSUkQKI7MQn75GrqKbftISRxYG520eKW8Tk2pVU8sjBd4U17CJI1nVSaISLwrN74LLbdfdrunaK71ENag1vza4wRlcPiWJK5Dsof47ZBcojEU9ew0O15CLooiFiGNU2Bq9AFczIgsuRLDgTeCrOo1DlWicBJdRshR0XhcYgSDheBrGp7wbv/TqOjLKc2v3rpYIed+p7Jz7RGmMBjSiD8X5Rr5ppY9IvzsRRCBVcOZlDUowHSfKPR8vmfpW9n4lUppFC9bsy4OsnmVqNcrfA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrei,

Andrei Vagin writes:
>If CONFIG_MSEAL_SYSTEM_MAPPINGS=y defaults to enabled at boot (with only
>an opt-out via no_mseal_sys_mappings), major distributions will not be
>able to enable it in their kernels, because they can't break existing
>userspace tools (CRIU, gVisor, UML, rr, etc.).

The last paragraph of that commit message (dropping !CHECKPOINT_RESTORE)
will be gone in v5 per Lorenzo's mail [0].

>I think you need to add another config option to specify whether sysmap
>sealing is enabled or disabled by default. The default value of this
>option should be 'n'. In that case, we could even change the default for
>CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.
>
>no_mseal_sys_mapping should be converted to a boolean option
>mseal_sys_mapping=[yn].

That's more or less what v1 had, with mseal_system_mappings= and
MSEAL_SYSTEM_MAPPINGS_DEFAULT_ON [1]. Lorenzo found the second option too
complex [2] and asked for the parameter to be negated [3]. An opt-out is
enough for what we need, so the series has had that since v2.

I agree that the series doesn't get a distro kernel any closer to turning
sealing on. But for that, sealing has to be allowed with
CHECKPOINT_RESTORE=y first, which means fixing the map_vdso() unwind, so I
let's please look at that separately instead of as part of this series.

Thanks!

Chris

[0]: https://lore.kernel.org/r/axrjE_5ZiEKI-twA@gremlin
[1]: https://lore.kernel.org/r/7ff59c2ab6c234ca4d799f862eb7c3f22d671f99.1793094611.git.chris@chrisdown.name
[2]: https://lore.kernel.org/r/auC7SFhV_qj-agQp@gremlin
[3]: https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin

