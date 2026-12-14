Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E883A606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 09:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnwpNcAE
Received: by kanga.kvack.org (Postfix)
	id EB3256B00EF; Mon, 14 Dec 2026 04:40:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E643A6B05B1; Mon, 14 Dec 2026 04:40:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D04E06B05B2; Mon, 14 Dec 2026 04:40:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A3A3F6B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:40:19 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 090EC1402C3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:40:19 +0000 (UTC)
X-FDA: 85542092958.14.8BF6123
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf16.hostedemail.com (Postfix) with ESMTP id 24348180005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:40:17 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rnwpNcAE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=olsajiri@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797241217;
	b=XDTNHlgWK3EimlzzFB9aw7z/OEb1QEW0xbueiUBU5ZCfusW4SwF8Z2pr1OwOwaF3nFd1gf
	K/q09doCqMEcOUsXcGbScEmv4kghpCQydDpqR3EvoGwHbvnKlib7I8pfSKzMHHiXkS+HLM
	lNCeYK2s4k1ovsmrjxAy7RKELTnTN+Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797241217;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
	b=AnU8kycxIfuiVUQSGtqwOzCs31qGz+TLjStaS7ODZFY6+muIIUhQwPztVYOHg7wb23O6XH
	iKduvpMn7Zxb8nFFLLJPiQzk580M9xx5Kd7hVgV0rWM7+/5CM90VbYpk4sOx/XAjhjfeua
	pyfJH4MEz7J0+rNAwh4iV3+tRXQis4M=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rnwpNcAE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=olsajiri@gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so1863417f8f.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241216; x=1797846016; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
        b=rnwpNcAExEarBVJHzQWUWaLCAqSv558I/vg15lwghgyIGwUKg/AQNQOowLpAJ1QTjs
         39jlIfI1OqFLQip3AfJ8VrkzbDZcP2i/cTM4o6Wyfgcp/2ZTkI5n5OvmCIZEC3tzA4x6
         Q3QvKH3vFHX109snEXh7iUai3sxXQddwzBjiaFYtdmQp5zpiiZWanrkpZtlJRddy6CiU
         YMtv6hmSJJCGrwvppDHbhZp0ppTgT9TDoD8hnYx+iyhZzYxQGiQhSDwf6JQk1nwDGKCQ
         mFZl4fr9wdkWjWN5mpCM5KqESBuFa7Mn6MInbVJqw2AEib+iTbTi91VjFU2xD8I3BrT0
         XuQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241216; x=1797846016;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
        b=b06gDEqBf785HIkp6XcvbZsjj1J3b9KDeLSAY1sCoIjHYGJs6/vcRsCfcr6C5V9MPx
         MGNyQCt2fZMGBNRTW6zQLo2o6qEUM2dTUsmigxZDWEiqngAixkCFUBA8O6HhH26Hui2Z
         cV8X+sQn2fel+HcIgaMkFkKR+/cOQ6UgJFh8yxEdOz2Ak+Ojl+ntOHTPah1+txCjm5T/
         F/A5/VbnaZ5kGR97Je5H7H9vV5JrqB9dIq76ClblLLkMywvIWzkzRWg64ZjE/0SDTX8z
         MWAaB8M1tibLv16SAUSll14VkWiF0Hli1IaW41ABahMopSqS9P3ntAWTZE8BBLCab81v
         ml/Q==
X-Forwarded-Encrypted: i=1; AL+hErHCZk8+nfyuqbVIEbSjJf2jq59F3LLftH7OzZ+JRq+oWZ38FT3V9Zr/DZg9PrSzVB9liybZ6ML6MA==@kvack.org
X-Gm-Message-State: AB4q+uHPe7NPgjPQ/qUqAme+1K/90KUB6YmtHv779IW5U8RXFpmpr9cN
	Vm3rasOQ+z3r34NgGXD6RZySLjSzOywpmlPuk6XYyRJOGTB3FEg8mnsE
X-Gm-Gg: AZFdTZdZJpVKFlICioBIrFKxIrwhVzYzKXzB2kFzFZIjzaxmZiBPLZA+kDO7nlL+lct
	bu2DGU2WgcnaLKkj8keJgg8cBVm0UpDAqMdYmKi0ff0nvNMmgC8myzTzpWrSvvwsseyY2aZrRsG
	fNyYjeBpjfsY//Rt167QtgjX1kLree1kdC0vysUr1PwL9HOaQ79l1XU6v/EbF9wCwkqbiSl53iX
	Q2f80Y4xmqqdRwf6u8OPZSld0MmkPJov486MLuP8z4+AOLJCdNXICv8e2TZrZAO/H16PrYoIlmd
	VqQ0Sk00k8Xsgcs5oiJs1A+8RSHtAOvpyJVlZGzx43zmtveLY58Bm7ZJ8hM0WFfPusbsH3K3sYt
	ACdVPXS0qzygbgSPDT2w5z6acGZU1RVe/Cu9kU3CWgXvUJgxIzwWpUPPmcFV0mFmVQCBEWjYsie
	YUNn7likZrN2KwOZdlEBBuWmTRPpJhlQOAqjhJubokRoKVqH8XgNTWV0OoLQtKC0s12GAV4ulJu
	Uuc6XD1bbkBYsoTF8NRG/f4sKnRaTxL2I3LXKCaAnoy6AZqwWKwzuGtWhvnBc+N/L+bB+yRAis0
	4g==
X-Received: by 2002:a5d:5c81:0:b0:492:20e0:f200 with SMTP id ffacd0b85a97d-4e4e472a57fmr9512794f8f.14.1797241215436;
        Mon, 14 Dec 2026 01:40:15 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm9237747f8f.51.2026.12.14.01.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:40:15 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Mon, 14 Dec 2026 10:40:11 +0100
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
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
Message-ID: <ax-5e60hEViZVZSn@krava>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 1qhrfppotpf1s556ib8349u16yn85jrk
X-Rspamd-Queue-Id: 24348180005
X-HE-Tag: 1797241217-614762
X-HE-Meta: U2FsdGVkX1+tBdng1VTj31maHc2sEKU0rViZGMZUiFbt+j0A3Y1rmNdcdPkYyGKr5qGFKdtnzmNQ+EXCeav3PgwNb6dHm4w0j0fxHX1K8uje7EV3Mz8QZy1tMErA7ukWfjPY2b+PEh/g34lISRNgw2g87+vkTm9J7yt8TxvliX2ZgTFvZjmFyXIHSSnzMrwlU4MA8+TzOiIpJC0PVibMSn02nIc/wo+qNM0tRCgsECpAWQ+uEBOREvuROz1ItPMntUlnqMv7spdrf082Ws984TVj2XM8E1Fo55GnwpRe5eefahN215nv0JRQLpNJenTgNfQT+zgFHrKkxiikJbAXb9IM56jsrg7hUgNZG44jrmNCuGrBEHDhRP/aAvUtHYANNznTUV4qG4fml9gofB0RQ+NoG1l0Oz8FIftmcYgvvQBkR46sfSku/jRVkN6pUCLZkiTfW/WNthVRHmHHPmGn9HGZ/WlFvbMu49JHVYD9SBZYBbWzCgW/5pw1W43hyYnaqhsdnQJlD499wTPNa7LbxFCA+hmILu4MkWG9CrqWq4hTZcTcqhNOlG64/poB4Pkrm8R+NIw6qbB/3Ehw0MkUJdNvkwHqUP39/N4XXvmHQwI/KGVh8wn53qeHda3IYygGqD8jZabW2rHHe+rEbdeXiD6GVt9wl+QWfICEWhjBa3RT0tgJqiWeuTP7IjJiQ62Tqb+GidR9OFdZpfFdOXS79kftdNfMLNsC1hvlvWmGxstRbQYDv1G4Tr7IQNZmMFXPzLp4id3lkAkxfB//tQZ7I9lvQlWYeKvELt4mIL0NAcdxEqnE7Igpg+5PaqvTtRWDcJjaKGJuuNjcsdg1W3lSz4eHoLoJBi8cALlWjaI2LgTXVlBk3R7LXwlrwhCMr9VOW3Hzvovxk1n5Kcu0d/oBo+JoVnIDyLn6f49T+PD2RcQwSGIaz/u5gWTK98ewbq89QUF1xXb2/4xpMiaBhV3
 KtXqVJxy
 He6/HNMer5MIY5gnxwJaEd+tVlRG2u0rLrTmn6hwFIfb6CzJ59W0m9vbn2VcAnocrJynVOSgX1OmocXeXeVaUYLPlQcLUH3z/p74CO4jaJoh1VHWmBSxp4GnuBE5kHCwgm9Mz/FygRfa4AB5uEvz600mKrzytkY4HFjSfLAyihh0RkFFz/0xBA+eKbkI82JGUBohY+oE2HlJMdKE6Omnl+fxgrUOZ964Q1wUyZzcfb5+kc6x7+Gmae79v9tdWl4/yc/syNNNRigA2jBUXD/TFYM9XFnurkKrm1omHjbZ0sX2HOsrnihMQLRbvXKF/3wypAb+FvISsTDX8DTWPpZu0yjCjKVc5JMDKrvIQVgPmAiCksd4uSLDub8fVHMRh949dcc/JvCB0e5zs+1MlvjuJIbnsNoMMiJQwqmHDYX4wwrQ1SL1Co9M6HHBRSZljhqUI5dCaiOPy8XN5mTpg36hPx99q4bkSsQX4C7vmEgVRRCnSqd2yuI8zb3XNiWPdEZRMNFaTO47KGWox6Q1uJZh7Pvf+mzTsRMCsI5tMgcszhZaJUeQI8gdZp3B6NVccURaMOmnOxKaBuqnLgHN2A2EYveCH1K5YO/hKrXD6edBdI5BwvopePHT95i+OVqOcnA/89r+VKpqeHXTR2EC36SN27OY9Ce69B/x/daoVNBNKi7iGuFh2eaFSpq6K1yFscWGwgRzrJFRHLx2g1iHkIEHySJ4sMw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 06:39:47PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> >
> > Nothing is really leaked if the trampoline stays mapped, since
> 
> Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
> ("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
> whose whole raison d'etre was to eliminate a leak.
> 
> And this seems contradictory to the documented requirement of mseal sysmap (even
> though it's already incorrect in practice) that you're not allowed to remap or
> unmap special mappings over their lifetime, but here you now are in fact doing
> that and just hiding the error?
> 
> That seems broken?
> 
> > get_uprobe_trampoline() reuses any existing trampoline which is in
> > reach of the probe. The failed optimisation has already warned as
> > well, so let's just drop the warning on do_munmap().
> 
> But the warning is now a direct product of this not being sealed?
> 
> This feels like a lazy fix - honestly I think the series must actually establish
> the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
> to unmap if you really want something sealed, or if it's sensible to unmap, then
> don't seal.

ok, I think it's better to keep unmapping the trampoline when the
optimization fails.. is there a way we could seal the mapping only
after the optimization succeeds? from that point on it needs to
stay mapped anyway

jirka


> 
> >
> > Reviewed-by: Jeff Xu <jeffxu@google.com>
> > Signed-off-by: Chris Down <chris@chrisdown.name>
> > ---
> >  arch/x86/kernel/uprobes.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> > index fc07bcd0f462..f3e99ec2c635 100644
> > --- a/arch/x86/kernel/uprobes.c
> > +++ b/arch/x86/kernel/uprobes.c
> > @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
> >  		return PTR_ERR(tramp);
> >  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> >  	if (WARN_ON_ONCE(ret) && new_mapping)
> > -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> > +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> >  	return ret;
> >  }
> >
> > --
> > 2.56.1
> >
> 
> --
> Cheers, Lorenzo

