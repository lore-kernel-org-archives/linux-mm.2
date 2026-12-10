Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E677D606A32F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hy0c52d
Received: by kanga.kvack.org (Postfix)
	id 1DD346B0825; Thu, 10 Dec 2026 08:02:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 18D776B0827; Thu, 10 Dec 2026 08:02:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0552C6B0828; Thu, 10 Dec 2026 08:02:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D39026B0825
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:02:05 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 02AD1A8316
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:02:04 +0000 (UTC)
X-FDA: 85528086210.22.D9D94BD
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	by imf05.hostedemail.com (Postfix) with ESMTP id 1C61F100004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:02:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0hy0c52d;
	spf=pass (imf05.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=olsajiri@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796907723;
	b=GO8PFqbZ/ee4kJP2IpAy8do+RnkZDTBa5b6hxpT6aLoy3+4iI9YyeRQg0ueZarEXlMgbxX
	NRGBl3+QmH99cikYhOn0I6cfq6JMsDjWjhjtxdunGc4fock5oRZVtLgyjImPL15CWDZJHr
	p6MXu0yX6NH2e6lLz5LA8F20Fp2Iun4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796907723;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
	b=pXeZld7Ux4pQlbswlFZP2D0epIxUfbIYBZfkinfRP1XMDUhUCpFZqP5MCsBAendbnCkWxV
	0sGwyjQnU9W9kZ5jcEjq9I2ie1hj6p8MzLhtjmbON6WJArt3kUSdqQKokdkiTP2NNxpTJ2
	cbeNGbvlGpD60QYO/MSWu229yNqDVcE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0hy0c52d;
	spf=pass (imf05.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.128.48 as permitted sender) smtp.mailfrom=olsajiri@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc20334795so5496475e9.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907721; x=1797512521; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
        b=0hy0c52dXtjDVEQBlwFMTEzkPfi2PHh9f4+VHHvI5z7isU/+Wi/P+mEML30HcNLLdg
         WXF2rvy9xgyrKh1HLuSBKCWDtzY6HLJjfrgfAcM0qY7/apV281q4gPBbWeXYdOFh5UOE
         jaCXFq7AuCHaGRFpbGxf7dXa2Ad2RIhSarPH3qVhE8vBgiZGlfWnZkq5HPi4ao/ZHtqM
         xEVcMIGithtaeHSBL77OAPxsiuq+sAY59cyyZlcnF0BafOH3PtACe8l8bayMHVLQ+shE
         KZm3d+b1uo4mSt8yXYDnogeHyYso3B6hw9GSkbv1pGDQCOdWIahXqEDL/4R+bFr2OjZG
         FPtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907722; x=1797512522;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6N/EuCmc6slBbeOdCdpkvaBPt3wmFtoFfUUQyxF8ybU=;
        b=z4Scwv1CmrrHfwG8GHM95kSnn1rXRq3hcFQzppsGmJNAkJa2ag4WjWMb2GNW8b4Cq3
         ZYZGmGJqGUmz2/xG7ru5Vl4YyIO+oE1hN0X/6pce4Oul4xhJzYiBC588/4ns/41uRnP/
         JRFHBMvkxf4OtQtExLpi6/rUOaV9TzCz/FaBlZ8MOCdC+n8kg0/sizdGNnnoxXYZDD9C
         StYulexk6KQHctluRT1o+n0BNygqx6iQCErl/0fuf+36qCZhGUmz9v0HgKMVvC9GlWcm
         UjuI8BV4kCu4Unz/VJ7igw0wlwBiqWRtFcL0XWGr0dRwvclOBdugUrOsGByA9SQz7g52
         vc4w==
X-Forwarded-Encrypted: i=1; AL+hErFf6PVTo6RlQBxrAZw76eQSefB1DSDZiSPh1XA6Eqg+eR/GnG33+IlmweVu96Jr4z13lObAaZ+Ypg==@kvack.org
X-Gm-Message-State: APuU4Z/CbceUflKmW4mo7vVO/zFqLcSXyf7tS0yY+0vQm5DktDK3ietP
	0if4gLhPDukHHrcS3nAC/E/3L+KuK4QmvL4QokFNByshpD++nGY9okFm
X-Gm-Gg: AZFdTZesQ9x7p/RtF/My8tKpPwnhJaaSzIxvWR78jt1hDiLiEcIpUyN7br3Gqr8by/a
	XcC8evGd3p0JMkqghh5HKv7PJT1bHnVRZX84irf9FzpjXV6iNZ595Ij68YB5cGPxcQiX39aocBn
	4A0iWXoYCmUq2q20a6OLg3Zj5u4AUAD/8iMpDCH9LJ3QPfD7WreaPluZMJKfLaGXPPEmM+TLb6U
	bIgAkuTEK04TZx00/EhZdj9juohk2cIFlDi60vOsRydBRZZ0Zc8gNb6Xo1CaxHu+xWy6MNmagnz
	sA+f+xTssXQND94PIUXB30lvhQpKys3rRvWA6EuE/kLaF8jdJ9dw+5DbyHoOMPc3aAZxW9kK1vr
	4JJ/A0CnB+Uccls7UdUbwUxBpC+FNr1ZVbLcvuVniNGNc1SzaN6727wesTakAqAbkeCBg48ahCP
	n9iUiqO6k4srDbZR6YUgQJoIhTl0/Mv+Iu5EO1HqGXDi5z8KElQOYX7Xdo3FK8fnc2YrKktND1z
	4secb5d7oF1jer1qiuwqr7WyUB0fZzGoBqGDe36dJbnTQxADYd3niFB667XYzNqQMXrmO3ExvSM
	rwN9XOy6hGuzqvWkcKFSnMU=
X-Received: by 2002:a05:600c:4514:b0:4bc:1d27:6912 with SMTP id 5b1f17b1804b1-4bc1d2769a3mr32977505e9.34.1796907721325;
        Thu, 10 Dec 2026 05:02:01 -0800 (PST)
Received: from krava ([2a00:102a:506c:e195:4fed:efc3:8a2b:e871])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02567esm58921815e9.9.2026.12.10.05.01.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:02:00 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 10 Dec 2026 14:01:55 +0100
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <axqiwxCKHKxgT8ns@krava>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
X-Stat-Signature: x1h8633uuxfesrjpqzf6wxgx41jtpsuc
X-Rspam-User:
X-Rspamd-Queue-Id: 1C61F100004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796907722-519653
X-HE-Meta: U2FsdGVkX1/UxsoYaLoy9YgNnnlTRlzYKbCVQHeRKbjirEpWyPq2WicJQAaj6WwTH35gE8GjdQQ80WoREzXGWPKzKZ+38+6WApulbkSyGh6WEb4755veDLcWNSNutq3K2Mww1OC7JTAPXNNn0qofay5Y/vR7koUWOSEkAOasrdma+JdvECr+3i+D3KzMOUBHjGX5t8wolaYAFr4sMe6fMlP5cptTknSEeyQvxc7FI4XFCezBxeKyEiUY1zYdGN73kyUeg6QDlUJjxPf0E4xBDGvlrBuoaDumQJzffKkXzOYwja+W/Q0OZlsrp38F0sk/vS3wIf4Ar9jbye6m1I2BRZiSU7LF+mK9lFxwsE3fJBO4/C7R973s52CfTC7ltDxqxCNwp79TWWcSMPgAKYgmovSf7pTAB1KxeZSLWQsz3atnOM1uQ9y1DEN55K8uOJLYzpb/27MRIvuDCGqfWXe5/LhZyLoLVt1z2jrW11L34Lku8cX7lhM3UAVnln5p9n69eFqETSiHNh9xl+mBx0IJlBbo1432eQIxqBrMTnNw2o5yWfKtllk+pldPhIYl1wAzqE2l3A0D89S89lA+4h+g63ij4e2NNYcR7LYaYu3JbHVLXZAczKF4iTcvLDZdq/1J14BRGO+T/EEYZwYQZjyhCTH45m6psR99QPuhDitFgcTCsgaw0YAj19vQ/HFWQBc9efA3sgqGrn43aDMzYJn5PdX0cMQRm6EO9wjtUKH+B/MkJWOoqDMhJyajDJPo9suBi88YFfIhHGJRnSqZNSdud4mhFgDIBrrj/7wM6GNL359N4EBZENUJp97O9LYkHYusEDWdfR6HX3xJRP2CIeMUaEOCSzqWcBQqw8I9Bv40ZnQzLlDGPJ0okCGWWcKmsZdQB17iP98K5SPKLR05KvFkBdZMmhPO4u1VmeoLgWIlOiotEOp8api61k7S9oYnlLsIUzL8MmjrxzF/IHbEALo
 Q/pr0xRe
 vK6DqxAZbfEh7ayoCFqLEPbj8KVlvcgR3g2d+0ddqP8nZy+OcCgxtmEf+lig8JYSTHt2gpk12QAs0IsW6w4lTcXD1B6AYMIqdGicHad1JmFaWDuMxY+2JIR4DgM0rmpEyDN4xbJ8CzyVhJXFj5XVQbiS6L9l2kUkDhdSwA7WagOAlG2RIaL6WbHmy9v9Wz/KgwvWQIJ4HqYPoSzrQ4LJnmgIVSvWKCugIdAatVnGf53irrNsbR9BArKPP1lZFMMB6CNqhA2jDIE3EQGoW43VLulxMQiV3HQOzEB9r85/LO2QpHtMtPGYcVCdkdQ/6Ui3rrRWPPFyunTj2VdfmKALPSCO/zBvfIzPPqJ5OVJkSFT948GxtERw/aAS8sveCblLU4ZVr1fkZ/rlPYqj5PVtMP9NCMpyiVLzX2mVtFTPubFkCTedl0oZ3+K67u8fIe1uLjl9BQc0woMtBsVLwLzUDsRt/00bW8T5V0Fh6m+P1vtNjtU3oNvbiM89AinPmptXsfuSjTLyl7umyjpJw69mBXskNSwaLfVrLMm/mljZYM1M6stSAuTKFFuhOkx0Bd7IwlixqzQRZpaPRC1QW2F3WuwH/O4lwcMK9pbkbLsSMub41J7WLVfWoQNBXC3cg+fe9bppQAsHTPJ8GnbF29aJJezqqzuvD/WFXk1D2aEeR/JYsdfmiwOpTHBS8UUyt8ZV67Y6jxhHEOdmuBWcZG2FaoYw0yzH+vCNnN3cDz1YJmNzSe9E5cdpF0Rxt/A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> trampoline it has just created. The next patch seals all special
> mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> uprobe trampolines, and then this do_munmap() would fail with -EPERM
> and warn a second time.
> 
> Nothing is really leaked if the trampoline stays mapped, since
> get_uprobe_trampoline() reuses any existing trampoline which is in
> reach of the probe. The failed optimisation has already warned as
> well, so let's just drop the warning on do_munmap().
> 
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Jiri Olsa <jolsa@kernel.org>

thanks,
jirka


> ---
>  arch/x86/kernel/uprobes.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> index fc07bcd0f462..f3e99ec2c635 100644
> --- a/arch/x86/kernel/uprobes.c
> +++ b/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
>  		return PTR_ERR(tramp);
>  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
>  	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
>  	return ret;
>  }
>  
> -- 
> 2.56.1
> 

