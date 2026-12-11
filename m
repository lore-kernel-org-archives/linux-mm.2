Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37421606A698
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 22:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLlqhto8
Received: by kanga.kvack.org (Postfix)
	id 0C5A76B00EF; Fri, 11 Dec 2026 17:49:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09D516B05B1; Fri, 11 Dec 2026 17:49:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1C5F6B05B2; Fri, 11 Dec 2026 17:49:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C6EC46B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:49:46 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F20ADA0C0F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:49:45 +0000 (UTC)
X-FDA: 85533195930.27.0F1CFB8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 4A8E61C0003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:49:44 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SLlqhto8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of will@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=will@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797029384;
	b=tleC/+2voCl9tvzct0HqJYH/qYbuaCvF+h7m3c2w0GP/CneTPyes8DUUQVZB9Hrz2u9q7m
	EC2YbjaNOucL/WSi10hXF1USSXgDqQn2hQ8Y6dbZXzzsNVPT9Mr0t+tyTE0cguyxrPqzZX
	WaVDGc6fKbo4nHPRz8ojujo2qPf6J4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797029384;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=833i7kQ7517uTZ7AzXSvsXDBnH7OMbCf8+x73crfElg=;
	b=luYbb2LI0ae+EmBwNUtXk6P9ksXTVgsAGQWPi1gdnKNrOptapfrqCS5RJHJNsoJdjYZejs
	tnQM7FHIO7uXSK35WTjywx+m3/RV/BOeE+Yv/ug/peSLuG8YhcS1rYHtBokd1U2NJgjBcd
	yjqU1CyiRRXQSKUsnK2r8v3EBo6jJZY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SLlqhto8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of will@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=will@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7236A4394A;
	Fri, 11 Dec 2026 22:49:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635791F01562;
	Fri, 11 Dec 2026 22:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029383;
	bh=833i7kQ7517uTZ7AzXSvsXDBnH7OMbCf8+x73crfElg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SLlqhto8cbOyJl7GeNbHxVRWwVViqfDbWfMc/GO7+6h5eLOMH/YWnev5KkqfmErsJ
	 Ys8uEc7aUhOZ3Z5vZZ5H/mmvdaaPseN9jWTscSOUnLg3Pgj3edrs8iGctNZ2AOjGIp
	 ubt/j7DaZVEziUpnkrVS39c/cMm9T5yeBKomJeROT+oW/jtMsAQVsIEtn3ZstzUiRL
	 R1GpmGcUSwMoMq84OzxzzdlpNxnBeJ3WTEXqGqBnhWOiYIlx97oncFrDeepmypmSVy
	 gHHZMuDEviWT4g2/nKfDWLP33wk3h98z+vqAAniBDcElHP4/WXJXh7FrKuJf75hdpP
	 MZOvYBqe8S/SA==
Date: Fri, 11 Dec 2026 22:49:28 +0000
From: Will Deacon <will@kernel.org>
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
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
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
Subject: Re: [PATCH v4 3/4] mm/mseal: remove VM_SEALED_SYSMAP
Message-ID: <axx9-G3OGqIwTPWk@willie-the-truck>
References: <cover.1796862702.git.chris@chrisdown.name>
 <a3b06d7b21b13b61fad5d3e36079f4871842e8ed.1796862702.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a3b06d7b21b13b61fad5d3e36079f4871842e8ed.1796862702.git.chris@chrisdown.name>
X-Rspamd-Queue-Id: 4A8E61C0003
X-Stat-Signature: kgxs7rkfbhny5ggyta6aeqc44yxf4kzj
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797029384-52614
X-HE-Meta: U2FsdGVkX197nVAj09PjGnQX30j4FZsBvRpg/oSpt4V6UEQS9pojjaArSNO1JeLz8ytRLy+/CFBbYd44hOrRCadCQndTgO2/OFlBkTZy1rdHecpc9o5pAWWbRAmjM/T/7tFWluwAMbno+QaAJXqMZM67UOpe5SwcGGDtdXOTQ0WIUQlmrzvc6zM9eB7Y6qgxA9EfrZXck+aBoMoZuAlrEgzao2U08qtIqsyHC7wfWgPbAX8MmYP7CW3Z9SLnNuPzQamBRTj0V7tfqRGTi4gHjiDk2R+i+2IkXJNHGAYC4f0TcBTYU5YvPbu2dYqd9N7J0V1VWDqS9j0+qgx+GofEP+5GImdHBgBSyZIFi5TYVoytjVajrNKohjczYytoQjlU9Rq0isAa91oV+PFylNn4Se16J0AoK/j9e8mYsivrQ5mYft2B1uRcfqiIUzz+SRUQ7hxYwaevfRJqGFAEZ4+VNVzNI2JxMbE0ebU3gjYBVf41ygEiijclYNnIUIVU2+QQBZE3ippmT6f1v/rMI0uE+jklPoscy70eeSwyX2XIdAKnlwO7WjSDL0LHeAjDOwb3vhm8ViOnG+EU6lcx2OlasOcrO9C0SDUNuyq2H/DhC4c4dRMV1NHV2RAfsgvd6mo4tKnW6uStZiNvfvBPPqp/kMDbPCSs3huEt+ngOkXqLy6e2STKyQoCCqk3LnUcUP5B2guRzmm7kI7i7x5nXYV+crKs5RYNenPfD7/Ioo6KrgFbwuARiVX9g976ww/YX80dJB9B8aJUXFzzkuIHfY2etGi04a1JYxDmWSwbHNMAoGzp1D/bz9GM4ZU+/CJpJQbHm06yLkd6R0+/tAOWNumGuhTlQ6i2MztEJB5KguLEwmWoFdB4X1dvEJT2vnb9umIvHHJ30bvALdYSCkQArrXlNESdsHDbpT8J5ySGce0efZbMj4aViQYJAcOJwNaqBWtGg1rvvvO6dixviE9qV4d
 NuhEi+by
 R3kRkAKcx9ScvchEVZ/A6zJ+lvYCg7AqLxD9rw3kLQ3Lk9808szgomwQD695HrucU9Ygco7f//OQh8a2z0vn4CIfrAQKhM6K4+wnAozHa9R8MMfi/hR0LKXIGgxx5OJ+1vnjInCemWAEbPw4oCbtuRwBqXk4WPNrJer8J22vK4BuFdpB9LPDME+ENmdoYpZAwjIQU/P2MDGx/2ovbbkjdhbs+fJ7Sii2wdFoc/OqRmrwfcnrYCAZDJJbAWwp1r8DkK16XTf2ez3xcV7wwLWRpkBZVlaIP78cazJzKWQ0lBiN8FeY28Y6dIJXiURpU5t2Au+1U/cKTgLF7JWT7g3uM9d6pZ1jYVQ7p/lwLbirHPix9rnJ8KqCCvej00w+/G89vGxVWHdTQ8Hn/oM2brbvz1VXVRvlOMLziD2dAV7QI1MWh9sJK7MZnHxDxcwa46DTqODmPvDnJmpCTKoAb0JcT15oiuMMZebk56AZBQhrTm9peYlYtx4/OMa1kTvcbUKQMYlqYEmm6irm5cNsbzfZliFMCEVtl3vLB9Y2ku0ArrFiugShyR4NZT4Jcy0dL9Vv/v6P/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:32:57PM -0500, Chris Down wrote:
> __install_special_mapping() now seals system mappings itself, so
> passing VM_SEALED_SYSMAP to _install_special_mapping() no longer does
> anything. Let's remove it from the callers, and remove its definition.
> 
> No functional change.
> 
> Reviewed-by: Jeff Xu <jeffxu@google.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  arch/arm64/kernel/vdso.c     | 9 +++------
>  arch/loongarch/kernel/vdso.c | 3 +--
>  arch/riscv/kernel/vdso.c     | 2 +-
>  arch/s390/kernel/vdso.c      | 2 +-
>  arch/x86/entry/vdso/vma.c    | 5 ++---
>  include/linux/mm.h           | 6 ------
>  kernel/events/uprobes.c      | 2 +-
>  lib/vdso/datastore.c         | 2 +-
>  8 files changed, 10 insertions(+), 21 deletions(-)
> 
> diff --git a/arch/arm64/kernel/vdso.c b/arch/arm64/kernel/vdso.c
> index 50596dab23f9..542adc47cd02 100644
> --- a/arch/arm64/kernel/vdso.c
> +++ b/arch/arm64/kernel/vdso.c
> @@ -127,8 +127,7 @@ static int __setup_additional_pages(enum vdso_abi abi,
>  	mm->context.vdso = (void *)vdso_base;
>  	ret = _install_special_mapping(mm, vdso_base, vdso_text_len,
>  				       VM_READ|VM_EXEC|gp_flags|
> -				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC|
> -				       VM_SEALED_SYSMAP,
> +				       VM_MAYREAD|VM_MAYWRITE|VM_MAYEXEC,
>  				       vdso_info[abi].cm);
>  	if (IS_ERR(ret))
>  		goto up_fail;
> @@ -254,8 +253,7 @@ static int aarch32_kuser_helpers_setup(struct mm_struct *mm)
>  	 */
>  	ret = _install_special_mapping(mm, AARCH32_VECTORS_BASE, PAGE_SIZE,
>  				       VM_READ | VM_EXEC |
> -				       VM_MAYREAD | VM_MAYEXEC |
> -				       VM_SEALED_SYSMAP,
> +				       VM_MAYREAD | VM_MAYEXEC,
>  				       &aarch32_vdso_maps[AA32_MAP_VECTORS]);
>  
>  	return PTR_ERR_OR_ZERO(ret);
> @@ -278,8 +276,7 @@ static int aarch32_sigreturn_setup(struct mm_struct *mm)
>  	 */
>  	ret = _install_special_mapping(mm, addr, PAGE_SIZE,
>  				       VM_READ | VM_EXEC | VM_MAYREAD |
> -				       VM_MAYWRITE | VM_MAYEXEC |
> -				       VM_SEALED_SYSMAP,
> +				       VM_MAYWRITE | VM_MAYEXEC,
>  				       &aarch32_vdso_maps[AA32_MAP_SIGPAGE]);
>  	if (IS_ERR(ret))
>  		goto out;

arm64 part is fine, thanks:

Acked-by: Will Deacon <will@kernel.org> # arm64

Will

