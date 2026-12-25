Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07F0D606A6A1
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 09:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWmchAtT
Received: by kanga.kvack.org (Postfix)
	id 7D2776B00EF; Fri, 25 Dec 2026 04:48:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 781C76B05B0; Fri, 25 Dec 2026 04:48:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6709B6B05B2; Fri, 25 Dec 2026 04:48:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 378776B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 04:48:49 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AD309140D13
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 09:48:48 +0000 (UTC)
X-FDA: 85582031136.07.BDA7A19
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 02460A0007
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 09:48:46 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aWmchAtT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798192127;
	b=ly4OUXl6utAc1gwJXwZEQ2C31qgn8smKgHxINJuoSs+1UnWc9QKBsmE3P7pPcONsXFUKtW
	uJ/OMaqki6Il3+p/P720F+4+TcJXjoG9Jr7iDCaib7fFr6Nc28254XzOk3WXw2XnpfVJhX
	PujVaIExIHA+tW3bCMwUwjSuqhab/GE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798192127;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wV/S8fLh9r6age9Xjx9KW9ek/sitJOc3Nqte5YHQTfU=;
	b=b4KXG8yhxyfidjf76HZLP3ZSQPfg+7AelM9l6X6zI6Vw6lQ5DU8olI2ii1tzs3ADrZnFvl
	0PbSH1qptxU+aCEoF/bGzumW2gFcteedmj/DAQiomKdNRc0BIFjZ1o0TAenKchunmhnhMV
	Y+uXaorEru67twmnzrAbarkuT41TW/c=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aWmchAtT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1973E60D10;
	Fri, 25 Dec 2026 09:48:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCBA11F000D9;
	Fri, 25 Dec 2026 09:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798192125;
	bh=wV/S8fLh9r6age9Xjx9KW9ek/sitJOc3Nqte5YHQTfU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aWmchAtTAwQX3aUpJ49eCDyUlSnxfoj6KOC8lOltWVyY5pZfCBbPDYQhXJEiq/xoU
	 fMvVAq/GJQpuUIC97xPm8XdgXaTdUFxWsf/P7Gd3y87+eP3u6z6pwKGT5EoW7EDSmg
	 DKclGgFn2lYWay+YhZGjetBr7DkbNumNCpFucKbFjEianwvMcSfGgkijgpQbeXDElv
	 HnFgi3R95wdkyoJ1hQRYmKHhszJ0AyNHa9o9irBrxJMt6au1yZ63Gj5Eq0OmQDPQWQ
	 wY33l+vOoop2A3PAltRBv+mZwDpJVbrcem74nxahymurpjz7FLjS2xcapbFN91m0qD
	 uYX97/CJ0U10A==
Message-ID: <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
Date: Fri, 25 Dec 2026 10:48:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
To: Jiri Olsa <jolsa@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Lorenzo Stoakes
 <ljs@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Federico Di Pierro <nierro92@gmail.com>,
 Christian Brauner <brauner@kernel.org>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Chris Down <chris@chrisdown.name>, "kees@kernel.org" <kees@kernel.org>,
 Jann Horn <jannh@google.com>, adrian.ratiu@collabora.com
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261105102343.311331-3-jolsa@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: j8iixys5jocuww5fnnc8nzaeg1i6jfi1
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 02460A0007
X-Rspamd-Server: rspam07
X-HE-Tag: 1798192126-885263
X-HE-Meta: U2FsdGVkX1+D3rehYRTnsFxLOxR432lb+xdlcsdpO46I1uQ5M6ptmuhRiyAw2MfbmAb3jW0aoDUgu4bOmanbhcGmoHyhILQBof4RFZdqncki+lZY72rZlxpI5mA035OWBnpCAKbhunlIEnoT2UHPY9PUp9YmnzPWjovlO5/Qwynz/WOjTO8zIcTzuAIvx8uJ4x0eGnD7krH3iWrp9AyTCPPF4dGGcB5XXpPy1UA8UBc2mp9Gws8g2d66UxhMWu3OS6GZDRGtuwjjS+G3adSWmfIXEBV5NmqvZcvhme6d9Qx8GcFG812yJ6iOXitUpTNR/Zi44Lf5PEcLuL/he6gV7Z3zAcpkNiG7H2YPSa12OfmmLlfhE84aBCRDF4lDCDQg6COyjoR9iB8aRhmXqSFA6io4lJWS8A2uPxT/IHZsCHGnTrsBvzeATBKXIJtGLnxf7EKfae8LA9rxUbCjNPq9Ff5/jccPewPJvs+UKnztPf83mpA+hrWF3jFhFPx5QipRyUZ/08A7aI4uXeu+BX1PCVetAHw4zT/3a64pwOUIRywCpZ/qa0h52BY7vVyzGUd4X9EuXLyAwJ4/H0V96aYdKfG2TCKX13EWFa4MDryWb5CR/+A0xymDJjyrucqK4b8R2F/w2eHa4wtfOmuP8avEAhefIA4zxqSHIwVaZENR/uNhpuKH3yXYzO1N0ISElKZcYp99rFpH0ahXelX18jgWBB6CiJ3lI5lhuSHZiJ7t2jj2vYdHlJ7PqYczAATv2dWR4Ya93hAcdfSrl/R8IJECkMc5tpLUURtmoTMtQ1zqFjCqKOCDGBl0ln2JxUkeVTTG2ApdMaWvMYGFCpATUpI4qMkZD5njssC0bKxlOV4JwTbLIUVO6cECj9V6LyY+90WhJ/RkSK214LldmjNdJpZTRJeWmeSugdvA24GtjT79SKjDdD4ljVDos8779eo0AH2iuUBdwl9J3CMgzVXMRgS
 nEV3GbOR
 KALCoQdMHSqc3XJ+8aIzR9/niJZQWOzQGpEA96sC/BM/w/Vdcnq8rF0r4naVbj0JsAqUDMkkl63gnRzs6lDcqgm7gOrtTnbZnv6g+N2j9UcQZHIKgciAKU4VBJAJzeB36XBPmL10NSEiBjoRtBToB4KDfz6qtGc3J+yf6/tSDQGlppmrLDwhHnm3SW9YvAyYkp7tj9vcswR1SLbZSSmCDZSUInGVJjCiyYOMrzKGou+O7jetWS3FA9gn3Y7I2kim3JO4ZE2/1o6bI5Eaxn6GbOVLE4XD6gZUXg8Bwat7o368NhCz6OPw9hcqxTTMzdNb1DCgKdXnDmUh2ALKXLibxRMUbb0UWjdo55YiR6NoY9KxgB7DIrpZoLO45W71H0TPhs9xN7VD0VRePYlSsOua8DzQ4GZN6dSVPWNiBF3UGlfixNJDnrv6NZr+/TTt5sTg6iIDcD6cLMw94VGZFHtE6ktZMNpgou+jbY4bLpO9ZdYWXrIw56d6/zBLcGjL1CVYQw9P4W41mno9GWeS0CaAhA8WdYt9YkLCRQuHJZdfbTLoSFNQ9aMcJQqAP/Ba31MI69Nxo89sd9vhJuKlC+c5tNvokDe9a5+d4ss+pYL6Za5RESWd8jPMBDsrnsASZD9dMX+SEWKevL8BzSXs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/5/26 11:23, Jiri Olsa wrote:

Hi,

Merry Christmas.

Unfortunately Vlasta just flagged this patch to me. Next time when you mess with
GUP stuff, CC the GUP maintainer directly please. I don't have time to scan
linux-mm nowadays.

CCing Christian and Linus + a couple of other folks.

> Add sleepable kfuncs to copy data into a task's address space and to map
> or unmap private anonymous memory in the current process.
> 
> Require a usable user mm for mmap and munmap. Register the kfuncs for
> KPROBE programs and gate them on CAP_SYS_ADMIN BPF token capability and
> the BPF_WRITE_USER lockdown check.
> 
> Use FOLL_FORCE | FOLL_WRITE for task memory copies and return -EFAULT
> when a copy is incomplete.
> 
> Rename the syscall info-copy helper to bpf_copy_to_user_buf to avoid
> the name collision.
> 
> Assisted-by: Codex:GPT-6
> Signed-off-by: Jiri Olsa <jolsa@kernel.org>
> ---
>  Documentation/bpf/kfuncs.rst |  17 ++++++
>  kernel/bpf/helpers.c         | 107 +++++++++++++++++++++++++++++++++++
>  kernel/bpf/syscall.c         |  10 ++--
>  3 files changed, 129 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/bpf/kfuncs.rst b/Documentation/bpf/kfuncs.rst
> index 4f8dd7c1d785..81686d556f58 100644
> --- a/Documentation/bpf/kfuncs.rst
> +++ b/Documentation/bpf/kfuncs.rst
> @@ -976,3 +976,20 @@ the verifier. bpf_cgroup_ancestor() can be used as follows:
>  BPF provides a set of kfuncs that can be used to query, allocate, mutate, and
>  destroy struct cpumask * objects. Please refer to :ref:`cpumasks-header-label`
>  for more details.
> +
> +4.4 User memory kfuncs
> +----------------------
> +
> +The user memory kfuncs operate on the current process's address space.
> +``bpf_copy_to_user()`` writes to this address space, including private mappings
> +that are not writable. A partial copy is not rolled back if it faults.
> +
> +``bpf_user_anon_mmap()`` and ``bpf_user_munmap()`` create and remove mappings
> +by calling the kernel's mapping functions directly rather than issuing
> +``mmap(2)`` or ``munmap(2)`` syscalls. As a result, seccomp filters do not
> +mediate these mapping operations. A seccomp filter can still allow or deny the
> +syscall that triggers a BPF program, but it cannot separately filter the
> +mapping performed by these kfuncs.
> +
> +.. kernel-doc:: kernel/bpf/helpers.c
> +   :identifiers: bpf_copy_to_user bpf_user_anon_mmap bpf_user_munmap
> diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> index 6788489a2608..937a0d7d6839 100644
> --- a/kernel/bpf/helpers.c
> +++ b/kernel/bpf/helpers.c
> @@ -29,6 +29,9 @@
>  #include <linux/task_work.h>
>  #include <linux/irq_work.h>
>  #include <linux/buildid.h>
> +#include <linux/mm.h>
> +#include <linux/mman.h>
> +#include <linux/limits.h>
>  
>  #include "../../lib/kstrtox.h"
>  
> @@ -3768,6 +3771,88 @@ __bpf_kfunc int bpf_copy_from_user_mm(void *dst, u32 dst__sz,
>  	return ret;
>  }
>  
> +/**
> + * bpf_copy_to_user() - Copy data to the current task's address space
> + * @unsafe_ptr__ign: Destination address in the current task's address space
> + * @src:     Source address, in kernel space
> + * @src__sz: Number of bytes to copy
> + * @flags:   Reserved for future use; must be zero
> + *
> + * Faults in the destination and writes the way ptrace(PTRACE_POKETEXT) does:
> + * a private mapping doesn't have to be writable. A partial copy is not undone,
> + * the bytes before the fault stay written.
> + *
> + * The caller must coordinate with other threads so they do not execute the
> + * destination range while it is being modified, and ensure execution begins
> + * only after the copy completes.
> + *
> + * Return: 0 on success, -EINVAL if @flags is non-zero, or -EFAULT if the copy
> + * fails or is partial.
> + */
> +__bpf_kfunc int bpf_copy_to_user(void __user *unsafe_ptr__ign, const void *src,
> +				 u32 src__sz, u64 flags)
> +{
> +	int ret;
> +
> +	if (unlikely(flags))
> +		return -EINVAL;
> +	if (unlikely(src__sz > S32_MAX))
> +		return -EINVAL;
> +	if (unlikely(!src__sz))
> +		return 0;
> +	ret = access_process_vm(current, (unsigned long)unsafe_ptr__ign, (void *)src,
> +				src__sz, FOLL_FORCE | FOLL_WRITE);

We really have to be careful with FOLL_FORCE, as it is for ptrace or other
similar valid core mechanisms (uprobe, dumping, population) only. Now you add a
similar ptrace-like access mechanisms, which is not ok.

I discussed that a while ago [1] with Linus, where I proposed to call it
FOLL_PTRACE, but we couldn't rename it back then because we had other users
remaining. Fortunately some of them are gone:

cd57e443831d8 exec: Remove FOLL_FORCE for stack setup
667866c2ec72f mm/util: drop FOLL_FORCE from get_cmdline()

The latter went in just now.

We have two offenders left in the tree (besides the new bpf stuff that got
merged without an MM ack):

arch/mips/math-emu/dsemul.c
security/tomoyo/domain.c

Chris has a patch to remove the latter pending. I don't quite care about MIPS.

NAK to the usage here, please send a patch to remove FOLL_FORCE usage for 7.5.

There is very good reason why we added the CONFIG_PROC_MEM_FORCE_*,
proc_mem.force_override=, and security_mem_foll_force machinery that you just
bypass entirely.

[1] https://lore.kernel.org/all/20221116102659.70287-21-david@redhat.com/

-- 
Cheers,

David

