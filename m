Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2F1D606A690
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdsOgQVg
Received: by kanga.kvack.org (Postfix)
	id 7D0F06B0918; Thu, 10 Dec 2026 13:14:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 780F96B0919; Thu, 10 Dec 2026 13:14:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 622416B091A; Thu, 10 Dec 2026 13:14:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2C75B6B0918
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:14:00 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A93231A0180
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:13:59 +0000 (UTC)
X-FDA: 85528872198.25.F568C47
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id F177F160017
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:13:57 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GdsOgQVg;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796926438;
	b=jbu+JXT49+AX6jRK8yeS9a/wzNIxWmDDtEhxfr/uZLeU2MMQabN4EasC67CU4MT9sfqsFa
	DoBz9gYL4yLbVYDjcrgXXFWrr05MB6wqt/eUCMiMWaQVVEXmJoE66ogphZnWSDnixFTUfm
	khZxWK8ESlm6Sen6pPK4iGRXXBNwaTs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796926438;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m6u8H6nh+opL6nBHXh9tWVHn+2mYo9mANQ6CTiekCw4=;
	b=xGyo925iMHZByoHSpUucfUV5WUD0fgRGsIPkDJYuLoM6QbY19jGbvu1BbqX3t98G6hwrfr
	DvSlmIxcC5XfKl/2/Cf/jzL/d8vYmy3ZjajZJPf3TZ1YrFC9BBhWmS+xmfuv+3AGPxJKnb
	YoKpDMo2rdHFyJQrdZqFAI5uZ9ygtZE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GdsOgQVg;
	spf=pass (imf08.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D9FB611EB;
	Thu, 10 Dec 2026 18:13:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A32E91F0092B;
	Thu, 10 Dec 2026 18:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926436;
	bh=m6u8H6nh+opL6nBHXh9tWVHn+2mYo9mANQ6CTiekCw4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GdsOgQVgPTAFqRHsAsHgawVQG6ZC/nna5F+LvcknSfm36X9b9xr/nk/j/e9FchTfZ
	 NAiNxxMzPRQ1ja7gXE490ZX5XDYCf1owveZKNvyihKK0J8e3wU9T8HvZRSveaS/F/E
	 gVw2ECBhvjcRC9YXXAMB5DDjiDWHSGQ+lrCbcybD7FiYVQWxhvA5YgyUntYl6mgUnj
	 OL7qbA+jun5mVfraB13sh0q5uryY37ElBXndmyIVWr7x3bbQvSUkh+KSQKYxFFrjKi
	 hmS/8oHZgBcct3se6J/74j0bK6Y6D4A8TpQT5FizeFs9hUUrT6+VDpiyeDQKdZfetJ
	 u4n2rvK14gKtw==
Date: Thu, 10 Dec 2026 18:13:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <axrjE_5ZiEKI-twA@gremlin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
X-Stat-Signature: b898i75cxcjdeu8887ifm18q3ikiiyb5
X-Rspam-User:
X-Rspamd-Queue-Id: F177F160017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796926437-563628
X-HE-Meta: U2FsdGVkX1/ZAyjB9NBGmDt2pwQcGBt4kEQ8XcZkyXa0tUD0X/3LhyAAZmaz4iM1oiNZjXUE/8YOTz2+cmW1MaQTcDRvEE+m9rQzIFa1Smzf0htFXjwV3HOOOFEXV3v3A2hS3S0x6L0RsFreJXG3BP9cCxx2MWlmSl09sTjQt0F3uMqVNYKSNGukUo+jwK7yXGIVkLDpkN1Fi3wq/RDDzF8m5m5iTM2xyXzXo/c3fM6ufBzBfaqV4drpl1ocXqS7JAuUtjDM+44BtJPgjzEc165yiqQ7O8DgNr2jOdXierDg5OrabX+tuvUpDOn+dKTE+kVCzy0Sgc5eNvU1rlDUcjKFUqTNGZypd7ZFdc4rIP4mg8YI0E46KMt4HecHehPzYOWf0SZhmy2WM6G8orUCSi/aJX9lARt4JHNDbriTxs/gwZ6lVU653jn0aqMUY7/+iArTxiZnZZEFB5XBjsCZBrJWcmXdbS5zCW2tDdfQ7xWyV0UzMIfnsPfW4KTba+mKnKr92wEtsW3v9+exk3fxwCckTAs3GcmRjX3Lv5cvJBy430dU5M0x7aYrHSAP5oNnnP2e6TyencdmB3vM/AtibJ6wJgrqlcy995aU/twtoTwhpPIOP/fRF9xSFYN5x41miPFVU+G3cPFCroj2DetyHDUrSJlSF8dByGPxHV3KXtXRUldDaZOjWfWqQuClgElLkQeqmXWFCGrsHPkgaejTsSkI9YYsV0ihivRkpL7EJaDfiwpSAiAu4+P8HLiMmrUXk0knJLsewPINQHmAbak0fOvmjgVodPACVomHpfLHGhuHgVgngMxspXf0xnCA42Q9WE5KaW8HxjGDNSr7BDoRk7VvsLZC/dhvt7TP46eQdFbG7VORsMyd4GNrKwHkIKXntKtIMyn4ekUgrR/E0+O7EZq3UWsB9CrwbktCoqNyF8I/lLSx5ZQvUzYJMv1QLnrs6ODAadcyxF6LaegEfpo
 1UmLIqX5
 PXxVQi5wMsJNUPoixmwXtVpoda5qmhU/D8vDff7CQ5MI2j4S76yL+LnwXtjdfkBIlYVhx5l4BgU5d6WG4wvC9c/CgPJrj1hEyVjUO9I0CI5TUmVBwzWQpBJeIXdk3Fw/lVtUOZpd9j4Z8U3FbwvwFM36voNCLxMgTMvDi51J44fVjGAVy+EHSxT8dcp/ypPGM0TzXFlqvsfxEjdnBSC5VlITJBDRyoc1t2wReErFgUqgBhxwrfE9inRjtV0fx9czoXfPkwKtZ+pmZwDvnF0t8AArIO2TONprN+G5UNa4F1GY26t28m3EK1QRsmrGxTe17diIDVVTUDCnEXk8AoU3UABtx61kp8cnnzDz+zZWSbNBuS3rDyZr5aqKf6o7I6o8DtrCCsnsSCvTmzd4OTOOY7XTLFi75cBqs9f73AMRV628khEVdnlWDqyTjwcpuIu2aPOlT7tZosJrw2WpjGp43WcJ6qKTR41/V0fWD4gE+AHJOEAGezI3dUaaWpLFW8JM7xjSOl9hpqFRHBcOefHU+8L3iYG1IEx5pdFsNKAEpPwO8ZwT1puQzI1VHXVBMyPf8vHBubRN25BOrsO0yHEhlM0uJCpJJXWgTibhxNqYXYAWPVS6al6udpVj5VkCjp1WWHSFS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:32:59PM -0500, Chris Down wrote:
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
> kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=y, keep sealing on
> by default, and turn it off only on the hosts which need it. Kernels
> built without the option are unchanged.
>
> Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
> no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
> default and already documents that it breaks CRIU, so let's drop the
> dependency. For the same reason, the documentation no longer needs to
> say that it can't be enabled universally.
>
> Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html [0]
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
>  Documentation/userspace-api/mseal.rst           |  9 +++++----
>  mm/mseal.c                                      | 12 ++++++++++++
>  mm/vma.h                                        |  5 ++++-
>  security/Kconfig                                | 12 ++++++++----
>  5 files changed, 36 insertions(+), 9 deletions(-)
>
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index 62868c746143..95f6a2eaa840 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -4606,6 +4606,13 @@ Kernel parameters
>
>  	nomodule	Disable module load
>
> +	no_mseal_sys_mappings
> +			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
> +			seal system mappings such as the vDSO. Sealing them
> +			breaks software which moves, unmaps or modifies them,
> +			such as CHECKPOINT_RESTORE (CRIU), UML, gVisor and rr.
> +			See Documentation/userspace-api/mseal.rst.
> +
>  	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
>  			shutdown the other cpus.  Instead use the REBOOT_VECTOR
>  			irq.
> diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
> index 060c9829306b..0efdc5469085 100644
> --- a/Documentation/userspace-api/mseal.rst
> +++ b/Documentation/userspace-api/mseal.rst
> @@ -143,12 +143,13 @@ Use cases
>
>    If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
>    the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
> -  architecture.
> +  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
> +  turns this off.
>
>    WARNING: This feature breaks programs which rely on relocating
> -  or unmapping system mappings. Known broken software at the time
> -  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
> -  this config can't be enabled universally.
> +  or unmapping system mappings. Software known to break with it
> +  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
> +  and rr.
>
>  When not to use mseal
>  =====================
> diff --git a/mm/mseal.c b/mm/mseal.c
> index 7a8ac66dc215..271b44e628c5 100644
> --- a/mm/mseal.c
> +++ b/mm/mseal.c
> @@ -7,6 +7,7 @@
>   *  Author: Jeff Xu <jeffxu@chromium.org>
>   */
>
> +#include <linux/init.h>
>  #include <linux/mempolicy.h>
>  #include <linux/minmax.h>
>  #include <linux/mman.h>
> @@ -16,6 +17,17 @@
>  #include <linux/sched.h>
>  #include "internal.h"
>
> +#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
> +bool mseal_system_mappings_disabled __ro_after_init;
> +
> +static int __init early_no_mseal_sys_mappings(char *buf)
> +{
> +	mseal_system_mappings_disabled = true;
> +	return 0;
> +}
> +early_param("no_mseal_sys_mappings", early_no_mseal_sys_mappings);
> +#endif
> +
>  static bool range_contains_unmapped(unsigned long start, unsigned long end)
>  {
>  	VMA_ITERATOR(vmi, current->mm, start);
> diff --git a/mm/vma.h b/mm/vma.h
> index 5107c29e92e8..bcd7fa5e2b21 100644
> --- a/mm/vma.h
> +++ b/mm/vma.h
> @@ -799,9 +799,12 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
>  }
>  #endif
>
> +extern bool mseal_system_mappings_disabled;
> +
>  static inline bool mseal_system_mappings(void)
>  {
> -	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
> +	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS) &&
> +	       !mseal_system_mappings_disabled;
>  }
>
>  #if defined(CONFIG_STACK_GROWSUP)
> diff --git a/security/Kconfig b/security/Kconfig
> index a773985726a3..3af1b94665fb 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
>  	bool "mseal system mappings"
>  	depends on 64BIT
>  	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
> -	depends on !CHECKPOINT_RESTORE

As noted on 2/4, if you do this you break x86 if this feature is enabled.

It's because of our friend the prctl()

prctl_map_vdso()
  -> map_vdso_once()
    -> map_vdso()
      -> < _install_special_mapping() fails >

Which is gated on CONFIG_CHECKPOINT_RESTORE:

#ifdef CONFIG_CHECKPOINT_RESTORE
static long prctl_map_vdso(const struct vdso_image *image, unsigned long addr)
{
	int ret;

	ret = map_vdso_once(image, addr);
	if (ret)
		return ret;

	return (long)image->size;
}
#endif

It's one thing breaking the assumptions of userland software (which already
makes the feature dubious as a whole), but this makes kernel code
do-the-wrong-thing.

Obviously the unconditional munmap is already kind of problematic anyway :(

So can we retain it, please :)

Also there's another issue - allmodconfig and allyesconfig would enable this and
break userspace unexpectedly for people, so without the !CHECKPOINT_RESTORE
dependency you'd need a !COMPILE_TEST to fix that.

But you really do need to reinstate !CHECKPOINT_RESTORE + those configs set
CHECKPOINT_RESTORE=y anyway so you avoid it there.

You might want to also set !COMPILE_TEST to be explicit about this, though.

>  	help
>  	  Apply mseal on system mappings.
>  	  The system mappings includes vdso, vvar, vvar_vclock,
> @@ -64,13 +63,18 @@ config MSEAL_SYSTEM_MAPPINGS
>  	  No specific hardware features from the CPU are needed.
>
>  	  WARNING: This feature breaks programs which rely on relocating
> -	  or unmapping system mappings. Known broken software at the time
> -	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
> -	  this config can't be enabled universally.
> +	  or unmapping system mappings. Software known to break with it
> +	  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
> +	  and rr.
> +
> +	  With this configuration option set, the feature can be disabled
> +	  with the no_mseal_sys_mappings boot parameter.
>
>  	  For complete descriptions of memory sealing, please see
>  	  Documentation/userspace-api/mseal.rst
>
> +	  If unsure, say N.
> +
>  config SECURITY
>  	bool "Enable different security models"
>  	depends on SYSFS
> --
> 2.56.1
>

--
Cheers, Lorenzo

