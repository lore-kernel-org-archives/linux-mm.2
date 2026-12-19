Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4101A606A332
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 14:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tPXnq6N2
Received: by kanga.kvack.org (Postfix)
	id 263FB6B05B1; Sat, 19 Dec 2026 09:26:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23A4D6B05B2; Sat, 19 Dec 2026 09:26:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 104A76B05B5; Sat, 19 Dec 2026 09:26:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D8D196B05B1
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 09:26:45 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 56A2D80D36
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 14:26:45 +0000 (UTC)
X-FDA: 85560958770.05.AFE2B7D
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5BA081C0017
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 14:26:43 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tPXnq6N2;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf20.hostedemail.com: domain of avagin@gmail.com designates 209.85.160.52 as permitted sender) smtp.mailfrom=avagin@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797690403;
	b=8B4rFcwd352Sw0zN4jEC2J4IQQkH3z41cq4JqVbsqij6KfnruH5cclwbvZwokBQ3/Cl1eL
	YKxMRfX04QVgOXKft7ux14A0pXkjJx4jYr/H8dQ5n0zECWzM/Cs5c1FX/3kay8ISROA7ab
	GSLoiwFJQ3FpVFxsOry2yGwGmPuirMs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797690403;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
	b=7Qnk1YQN3M9WtlMbaTSxMkkcwhvY3dDdLK45/qzI8bnqqncUtUSVNNcDirpi0I4ls1/YPo
	QgQ+T36RE7gM6Dl7HS8LWnjYAK7dJccjNrZHl4uppel1fyiAxXwimaC/I3V+mN3I03zUll
	I65lWwtHpPD4qv55nGl1LLYrO5IqT+I=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=tPXnq6N2;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf20.hostedemail.com: domain of avagin@gmail.com designates 209.85.160.52 as permitted sender) smtp.mailfrom=avagin@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-48eee44b908so1787782fac.1
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 06:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797690402; cv=none;
        d=google.com; s=arc-20260327;
        b=jzuws1z/TeGmLYgVz8Zj79Bq84OVE4A2YxfZ0Ij50MNncaRi/St09XTzO29btKp4AU
         nRyHQnhi52lzXvmZtptSzvBIYy4MGsu2bvyxklImBhCQV480vrXjQk/hP3W42qHm9+1q
         rUTqoHKpSKs1G4OS5jN5MWN3Udp1B2PSqgWaD8iFt9HVaIeCF2p3ls5y7fCezLLHL3J1
         aIhwtLYcdkWdwHtQtIa2a+iMbd9tU3WDg2MMSDiH4HHO7aGJBLuTAQGwij7E4xYObCUg
         lXX0l+6Kc71VRKBY335Wl4Dh4XucWp7ZK/mJubjWDmn+bM4U2wjhUmiTedaOCzmPjCGx
         Vg/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        fh=GmiJjNf4GfEBOXIEs9t/agZBhvrXsw66LGF5FEf1TrU=;
        b=PdBHOUgY6a/ELPD0iInSm+iEG/y1y6h8ixX9k96E+vV+MOZ31jUltaE1Ev5PQcPMYb
         JefIBYFPBzteeIYUn/I+dDycn7GgONldJQWYbDCLKR6ij0soXKQTo6vFCnSVlbuVxPBY
         g/T7kRW9+Ynz8kVPL6Gt2p9qojG40BiGVPEb+Nz3tVwohEqZXnIMqjaV+AsNspIo+Dti
         Qq+Bzvgz/sRiOyPYvFuFG2+oX/JbaOtfoRfDyuLsFNpclnmIDMCQo9QhBRmXteN3ENPY
         bCX0xKkim3IldurWawct9Zl6URkVhFYYNBaXqIYMyPwPmm6nQG+uS22Ptw4O62bKNj+8
         NtMg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690402; x=1798295202; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=tPXnq6N2VXml6Sg+LNLtFFE/02v82IkiDm3lxKE8oQmOQAE59leks36N/n9LxCuI6o
         ZMnjqnyRxUeghlFS848W80+cBs+Wgd4lmiYIJpOjzUXDJI8ex3ICbDEK0mNnSd2MWnXH
         sZs28vJ6beMOpw13qsuCTz0zN4OqaMc33iif4NkrRTXoPLcGvWsV5W/BF8NqFNTQd7PB
         49e1IbKVzyXV/ZsAPnCpcUMyvliGXBjgfCxd5e8tIf3+NcSmbWR/Zs9HDinDIEQjpf7U
         8AVkDxkX533UiO0pZq/uqS5JdEd0F6/yxrQlWa4ohLGnv0dJ29qIVpxVjIYv0DFo7Wwt
         Exqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690402; x=1798295202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dspkqYpy8wmCATkWWqGCkc6VYPpNUqhTm/VuTTTILWY=;
        b=kh4iY1Ahs5Vq8b8a9VJMvnKRTaeEArOVv9j+YpDesrUn0XuzaY/jpgqEzHxaMyysE0
         OOcDyP9o2R9LMzmBEUPuNNV+Hh4qeriBuvEGBpnjlven7tT5BMkhA6fY+m8yRjyb1VH4
         uYnoYQr2B95CLoh5iqc38WeQofXDkjItonvbcvwbYOLxBmcV6MRensZgLKs2rnvKBniI
         oT0iYL0ngIijw+JZhF3C3K4jayqFQRIifD1wFtNoFRrgQ0W13woofuk48vI3yK2lP0+n
         ARhlEYRizZK3R5YqWrbOePPsMgmO+Joc6pcmMdZuusV4XNBnE8gg9PErFyU3c8t1BlVK
         3gmw==
X-Forwarded-Encrypted: i=1; AL+hErHK0PDn9PUjPTyLO1b7AeJiAxWIB3kzB7CEyssV98w2Zpr1VK48KZlCGgdFEaiS0Gj2hv94UhvOKQ==@kvack.org
X-Gm-Message-State: AB4q+uEmkW8RLJsrlZX4z0m0W8jZt98buZ4CMJ4xV6ocNPuwIknvwpK8
	aHjHTD4q/mgtqLZruh+zR3sw1zsc4DbfPZPGucsbwQ+Gu3AR3Gp09h4V8T7yHWHVGs5emw8P2+x
	MoNw0RVXexiegHWNo3q86++ExgPsbZuI=
X-Gm-Gg: AZFdTZdl7+9skrKlNWzpJqmjY5iWngKZf8rrKwNk+21O1PhdtBoVBtPArYF+6o4lCae
	nuRCMv4Pc6OVYhU4+NqIGqSYg0aQO+k/6ejCfPnOOlIWOBrCLO6qQraVsuS/t4Qr2wNqnr3MAow
	3uq5jxi0cK3qTRv2gc3ZS+NGFx6qrY8Epb1FquVTQPObrl52ZIuQkx9q+F9yVJB9FnliIxVMO1E
	HAywdcNV9crB6+mpfoiM5hmpY8iGBQ9ApTrJvLarGin3Vg1sxjH3Ib6rYLVLzsrXgPdMBXueVmB
	/qH/H9Y+yRZk6NqT3EjQgA8Wd9DD3gs5dtnRsX0m8fUZ1bUIr37y6C0xSxvCUtv8Qn2ktUeekI+
	yBXLu6USwNhmJkOnM8sRUPqGZdnleD8e7ZzHGqkDDZJYG057LbZzdV41SKqxt
X-Received: by 2002:a05:6809:20c:20b0:57e:78df:c210 with SMTP id
 5614622812f47-585429f24b7mr1014810b6e.29.1797690402145; Sat, 19 Dec 2026
 06:26:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1796862702.git.chris@chrisdown.name> <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
From: Andrei Vagin <avagin@gmail.com>
Date: Sat, 19 Dec 2026 06:26:27 -0800
X-Gm-Features: Aa3M54oF53VOT94qogUKbY8b1PyMaclSa4TflS0HHn0lBwsuB_TVCv24L1K6SAs
Message-ID: <CANaxB-wLb6LLNz6rhTRVdr6bSVCNX6uxfyzsydOqyQ_MA-jLMA@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Kees Cook <kees@kernel.org>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-mm@kvack.org, linux-hardening@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 3618qszms8b945dazsd7qgtmsk8fm1ux
X-Rspam-User:
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5BA081C0017
X-Rspamd-Server: rspam01
X-HE-Tag: 1797690403-263544
X-HE-Meta: U2FsdGVkX1/6q8yQA6NCifsztMbm/PxENMCPqV1lnmeDcFeM0dStoX/CgYYCyRE974sd9ecatuArNxtPUOjQUNm7Nu1AseIwxIaGQG9kAGVPqpepPg6hmowIOkUeuwVgDqh0uwRUffdG/DOpOYV++WIP5hryYh/Z9uIL/y10GccpIEdxdyWRNL9TzU5nU6cneBLB0xEkdjt6BpBpLhmee6mTW9hlMsqVYFC+UY50a0DXUKewvLtHgTvduQhm3wyla9xLCN0+5o1p1kixceEjpyqkQIb0086Be5S6ua6zfTDR8stytczZOcayWSvXnUOCRClfzXdwWG1GVHkqZ5+tMQSqz1IdbIwvv6OW6gctgHmVP6cIR+gAP9LSuFiyB7ZrpXd6afUuJfBelQvyMd/HOy17W+7G7IY4B/VJCYfogImjAfEEtaRj4tY2ZQGs0MH/yKX4vkcvnBlva8PY8vHBktOTlLMGfftFsTgm5/3lHZIuU9pxxRSpZGii7VcBMFBg29tV/0jf3Jv70p5glSHFWEbgn3FVONggAK7ByKPAl8wdA9eQoe75yr32R8xNxG9J7j02Z7aj4J/+wQ1YHke959Z65o61dvPvuKowqWHni3Hn+4dARrP0rVKMolSVw4YnxYWByudIMUnTqC1eoT5R7Ldl15Zis8gTed+3yQeYFH2N76ecvOPxoFRzRcnLfM+YZah1YianquLNiKNBf0DCilbdq1u+4QTsDW/QBHx6rvagwaGlw0hcYgXTna6rRRe4Srh269MWY6vF4n+YYBZEPTwMrZixn2EmqNHcmLdi5adZEYyfx3AS8AwuFxKsUYLi0DJ2Rj8JrApgKyggWiaC/8Hc1+H2hyxsmwQgYpu1SLF2vrj0+qr3XXIGDbcp6r+S/XAhARjGym/Wg9NUAkT21UlREOB3SQ4p4L9siCN0Ch5N/gLywKolZ8pUzJ9tOHpJTCdO0L/PADZIzyc0FfF
 eOuDXI5L
 WnIgVqQpY0DuvprIFyoKvNDxuWS1ewqTTFix4Tm1Sr9rpNPqai6givG16/6vjr2fq0sjY4BHVABfOsnRYKinSLm9pbe4UfsMQPNF45sMRftAskZ4oF+8LgTje0+k9MXOvHCtlv/3lKNH8kwTj+U7MbM5g6QWcUJFrad2IbiG8FgPXga76lWD6SOKzUKzSYsXDt3VXFr5vRE80Wb9l6/cWQSi+BbOUNB0yF2ulU3lhtrhVr7D1wAfs5DqZsgXDIL9dmAPML+DfQTyNjznVBHeBF/rV/tuDM111DhjfnQfXIKQmnnGzrjJnWGMssEvXoOUvE2qq7SDwwhMey9jCAPIgVrfFJyosLs0eTJ2jut+bz0TwO45e7mP+TMlc5wubppBvYe0LV2or9DSh9p2QBzde0I9zLhYC1lvaLuIqHFe38zyCSOfwafSPFTwSXvPQuWeMKzV5BbbHSNeR1lcS3k4ozZDbcivX+sGP78bDpDG56bfGnv9Rq1g6Br6V/AXnM7s3rHPjekuYbTgCAPNrvhbNw4GMbKB7GP9xI57nwxivDvlprUeC/Uy3p+FfGtCqxJzHlCfCkQy9RBE8bC0QcOmOYY7eLlafDVd8vSmbTH9eDa6Y3HZQvIRQ70/AC2UhLN5VT11iFQakGHQOBk1OeZ3ttq0riNM+rJK4CHp6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 4:33=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
> as the vDSO, when they are created. These are read-only or execute-only
> mappings which every process trusts, so sealing them means that a memory
> corruption bug which can pass a bad pointer to mprotect(), mremap() or
> munmap() can't be used to make them writable, or to move or replace
> them.
>
> However, sealing can only be chosen at build time, and it breaks
> software which moves or modifies these mappings. This is not ideal,
> since hosts which want sealing and hosts which run such software then
> can't share a kernel.
>
> For example, at Meta, we build sealing into the kernel for our VM hosts,
> and we'd like it on as much of the rest of the fleet as possible. The
> problem is that the rest of the fleet also runs things which it breaks.
> As one example among many, Reverie (which our deterministic execution
> tool, Hermit, is built on) patches the vDSO of the processes it traces
> by injecting an mprotect() [0]. So right now the hosts which want
> sealing need their own kernel image, and this option is one of the
> things which forces that.
>
> So, to improve this, let's add no_mseal_sys_mappings. That way one
> kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy, keep sealing o=
n
> by default, and turn it off only on the hosts which need it. Kernels
> built without the option are unchanged.
>
> Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
> no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
> default and already documents that it breaks CRIU, so let's drop the
> dependency. For the same reason, the documentation no longer needs to
> say that it can't be enabled universally.

If CONFIG_MSEAL_SYSTEM_MAPPINGS=3Dy defaults to enabled at boot (with only
an opt-out via no_mseal_sys_mappings), major distributions will not be
able to enable it in their kernels, because they can't break existing
userspace tools (CRIU, gVisor, UML, rr, etc.).

I think you need to add another config option to specify whether sysmap
sealing is enabled or disabled by default. The default value of this
option should be 'n'. In that case, we could even change the default for
CONFIG_MSEAL_SYSTEM_MAPPINGS to y or remove it completely.

no_mseal_sys_mapping should be converted to a boolean option
mseal_sys_mapping=3D[yn].

Thanks,
Andrei

