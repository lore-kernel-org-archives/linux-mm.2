Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66918606A325
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 22:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BPoXR687
Received: by kanga.kvack.org (Postfix)
	id 8EAB66B05B2; Wed,  9 Dec 2026 17:20:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 89B676B05B3; Wed,  9 Dec 2026 17:20:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 789FA6B05B4; Wed,  9 Dec 2026 17:20:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 158626B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:20:10 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9D7E81605A5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:20:09 +0000 (UTC)
X-FDA: 85525863738.11.30EDAFE
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	by imf12.hostedemail.com (Postfix) with ESMTP id CCF574000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:20:07 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BPoXR687;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=olsajiri@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796854807;
	b=3DSx0Jvme7lFTTV6OlHlNzk5S7Q0A1haPku0dm+xb+73rUQ8dRopWN8e5HJpglYkXGKmXz
	p+WNoWIhnNCEq8OFQfcWYMlDa+Z9i6C+51S+PetFLkTzi6YWw8kd0PGQfpFPT8WK8C6sy/
	J5a1Xj2b6U3qlTJrB/UJUgDOy+JnswM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796854807;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
	b=R/qP2tE3NowGP2pUiCMgORADz2k9dPBJ1n96tBxmBF/Am8BjtqgKddPbJwCXHkKjI0QTw/
	rmGh/76V35DT4RNkdCeSfDuqd9z7BXIozuulv5mLucTzZKZ9ADGh4SgtE2rzdBEfsS9yU0
	s6042wqrxDnnvPdMgTViHyF9YtK43k0=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BPoXR687;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.221.44 as permitted sender) smtp.mailfrom=olsajiri@gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1208643f8f.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854806; x=1797459606; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=BPoXR6871KAqHnlsh1j2vXJVIlCki5LktHhxOnnsbj96mdUAB4zg/ANkG8K+Rx3OA+
         Apw6pD2vWSSrkaTPxF3fhLYzkuTqRDyJGmki4QzaWHSppVnmoFIl+n0otDKfkHl/bJu5
         fHt9Hsg1nI2cowoJ4SVrzfdA9J8wBTKgo7UiK3zQOsciCTxSL+bRfYSEvGQHG7Z+7fJz
         R6KCvQI9gSMqi6fmRLA7nRJlpGrKFlRXYkjUfvl4qOKL1NO41HAvXutBc2RQV6T2Rx4O
         SZ3/SZ32TIK3yp3Pu/d5yj6UcEgiodj/vC2f+ek+72rL4cKV2Z9shRuHEVag5b+/jaoh
         yQnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854806; x=1797459606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=ho1RT+RCu2mcdSpJAUQZAk3IoUaA0ejWBIUA4dHtTWNIbuPvvbSwKnD+dWgOFW9cSY
         4XqWQMFTE8CnIZYfSBFUq/F56R3D3twhlxHLKLAJ0ofi+L0wutjTm92zXsdQbogSt7ix
         siNMQEFjd67Xqzy1aHzT58aodkm8Y/UYnh38HsiCuCrk7VodDbFrswiSo0eVD5siZcuU
         NQ7n1dBWjFEjwb3tRpCh0me9TbUARMVQsj9qUu3V/CHTObxCBiPDlz3079IEVEdwxh19
         bjIz7p7mNaK/Vu5DIX4xTZgTmjgi3SQ0ov6N4oWltZEJ9mQkXekWnXmthIuT3ZSuzZKu
         dZ1g==
X-Forwarded-Encrypted: i=1; AL+hErHhDAsNCSROAfuDHu5X2f7ZLfLE6Fji8J0FnuSQiqXtzirpV+XK/pGFwxUZjp8vsb3vb5y35jdeJg==@kvack.org
X-Gm-Message-State: AB4q+uFZQRr2fEs/T7K28wsJ1jJ+wbKDA7Lz0G/dpXnW3/MaKz4Vs0HU
	/cuGYpH/BwsqI6nCBsoxqvCk/JQ+9/5CQBj+7yT16IfbyjIJuQ/Qm2pg
X-Gm-Gg: AZFdTZd+ywNhy12G659vbsPm9MVKRpXybHTwO01nIdndqqLwK5U7aqKlQqGIe/gRjJM
	RUkZEfaWqLgDxU4Hlu+cIe63uXhz1v9AphR5T8N2iJ1+2my5YXK7mmCk8SJUC/9Mw428NIhCt99
	oOV9bo3q6E2hgGmh7DdaiqS5ysHF2iUWYvnXGwvVcGXiS+Klxs0r87HkSvFPQ/99i343pHnpUz7
	iKL9aEYSuSmNypAmd8DQjt2QPGcxFvY6EpWfJYnVNGsdBtuEkNHj6x89x9P0sMfk87rv7p+NRH6
	ZgIqmdzhDMpDkTrmWV6kwTC/uWhHxEPhC9rP62APkESiEs/JJcrIDbQGL4MtAcQShkvhVoZpVQE
	ICpm6r5h3akp+T88d9+cadDNQtBowOrBl2RCY2M4WLzIRa468SEKvyBKmkZ/28I3ie0qpMtXpiY
	eQkcWriTDi89ZP2ybPjvc8j4EodXUx6osHsQBXO1k2HV24/FXPmPSradL3/l6fZKd+BTAy3ELK7
	4kxezM3LI9zlU4lbRvViqiGlUFTPlV7yLDKVc9iSNBV4fWU1E5hFreZfRZghEXgB4nDln3hvl5t
	YJr6xGbgc/pYxpY=
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr7144730f8f.39.1796854806134;
        Wed, 09 Dec 2026 14:20:06 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm9583218f8f.46.2026.12.09.14.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:20:05 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 9 Dec 2026 23:20:02 +0100
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axnUEjw0j4mLts1a@krava>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
X-Stat-Signature: m1apbq8pqqxtaiqpbz6h6rwpmn7po9qt
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CCF574000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1796854807-429414
X-HE-Meta: U2FsdGVkX19IFLN1piaN6B1CKTE35xP/OXpSRbG0LSr0mjDKJtYdYXUQNR48He7SBHAVvxlXsRP5AA9fQt2BEz41qL2+f1iePoOWBjH63T5xq7Q5I44WFzOJcOc1ouONZbm1UStPzCSG3mb0MoYDCLT4s5SpdCh4RP751y5cL8z3UvJAWUARDKOSaqwp8Ws4k8vGibpVF9isUv42P6SliWUeg6f+D07uBkXRhO+6a/1KVHYTnJkyUSKPYxWtO5Koe4acAu+tNoQjgF7RoRJ42UrTD5jk1ew/oA86QH0iDJvhW810r6erQclWR/Pka5UohNk8JYxQuoMDcymye2D9F9DMeaA4sLj2asZRx7wFF93IlKH/+jBRrXne5sFHJSovwKxCPKHzz8YSUDmDTwzZIm7B21J3uoY4hWSRT0U5FTFwreEw9HAqdZ1UHQH86RxqOTGohIxTmRzqSlN16Poec3BrXWhFV4rNqcuTLe0WcNujrm1nrTx3S137OZ6+Wdt+o/bcV9cyk/qDV3ji9GEo/h4NCBTpWiP+ZEhNJZohp7FhsdWbRN3zIopA5b79biKEDORUC4YZ9lpYxILno6k3b8kQ/A8FET8JruU5jQUCnT08VWmWtNmbLNRn+Wv5jzgWZN+TFVfRpsthZ5XpyZiAfvcilTjIi2Uq839t7N1WBUXXrtrerDeTfXCfCU2NpLnwTzOZ5BIOYkP0hwKiio6uCO0oJMXY87df7Jx7QZ4qORmssmnd4kOJlgoj/oMG84vXfmkG2OElz4fpaBshy2FQUPgBovl57QsZSqNnjSsu2ZcHwbPy+ThCw/Xy+b0mXZayyrZx4NZi7q6C/4NoDikMT2hBLJnzeWN4cGIMcx67hTkO4DGQjKXL2l96zSqX9Me8v88IwmdaBRRxflpzTYogOQEgal1nd8nR/Bzrjs+vVvFB0va2vSLuqRnkHzrBD+8czKZ2drCavq+1Vd2i1hB
 FVezjOzl
 tDlGLulUAUIL/3A5Jk5OQr+HYZM9FmbJswin2cX1tS7pvHo5NKBzdmseayesj2J0nW6ZepmoEgJWIKcm9/nSCrK3nMJPhopoFIw5JYcdPCUeFHFktkF5/vs8YME+spy1SHyKQ1vm6ONRvtdU7f9Gw7QR9KzsHlGIOXWm5pPS8twIdIXtMi3COonKQ2cAXJv2hlHW5+05vX+qdu6NVJ5rYI1XLunSo2mmL0/X8bmbxEio8JlQs9XBDUh3kltsBbBbGlGPxn977oXdiMRV0RCcAn0eYMwaJOmTJIvfjYpCCGxoLaaOAQCiF5lW3Ghbs0tx+eU0uRasIi2wq3C1/++0XOBdYy+HviXk0N/Xv6lRN80wmFtQXi+QHjLpU8r4KcOpBfeQN4t24wh4MU4/xqWJziizpzNjHBzz73FL4T60k1tbiOsLmuzSddByus+1vmI1wpsGDsJeg5KNlyPEJDG3DJ+4zuVxeukuxh727hZsOW3l6EQiznMbXWUYtu0dVNl28W1YNJYrH/Rwm7zp30/41WjHOmpAXwmfBQRoz89cckjTssmr+DPwO/9qOHjmWyEu0nOmHFsfrJdrGB2cdWc+IWKqmO3/Meay7y1zYI4yvwaOxs4LCmY/+oJ4fPMZBxpIBwbrWgnCJVjwQA1qbkmTnhfPkxQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:25:26PM +0100, Oleg Nesterov wrote:
> On 12/07, Chris Down wrote:
> >
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> 
> Well, lets remove the 2nd WARN_ON() then? Rather than add a
> not-immediately-clear VMA_SEALED_BIT check.

+1 the 2nd warn seems useless anyway

thanks,
jirka

> 
> Oleg.
> 
> --- x/arch/x86/kernel/uprobes.c
> +++ x/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
> 		return PTR_ERR(tramp);
> 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> 	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> 	return ret;
>  }
> 
> 

