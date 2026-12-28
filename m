Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AC9B606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 02:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZcGrnINo
Received: by kanga.kvack.org (Postfix)
	id F09EA6B00EF; Sun, 27 Dec 2026 21:55:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB9D66B05B0; Sun, 27 Dec 2026 21:55:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D85866B05B2; Sun, 27 Dec 2026 21:55:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A0D4D6B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 21:55:49 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0B6EFA7C83
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:55:49 +0000 (UTC)
X-FDA: 85591876818.27.8315EC2
Received: from out-138.mta1.migadu.com (out-138.mta1.migadu.com [95.215.58.138])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6278DC0008
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:55:45 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZcGrnINo;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.138 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798426547;
	b=xOfr2DgPUmrIh7it+NGhV9XBLcwd50ZaOOh9omO3fdN97jMu8qfA1ljtpxjHN8qPgU0cP0
	fxlthKs7jxkr0e61/8UIeXhpmO0kXLaPFXEpI4HG/b2AgURuZx2Y+OOrivV4tbJ3NVf+94
	pHN/NZ5yOXoJ1Ylk11fjUjx4zqX/fgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798426547;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5ix1rYswSUKEgEupVx/I1n3Wynr0IMJKAjDGTC5v6lY=;
	b=q691CHKIOnA0x+fgiiRrBLZ4bcCLmsOvIi7XRgH32XMwszsccvW3Xb8UQfwrICgSBGLMuJ
	wivsDgOL1DsKiQdA4RQzqIN4JU0C3D0RKOLBxRXVJGDfOk0DHBw8sb+0R8Et+QHKy3uYKW
	Baryg8mdqtAGe7BfRqfVLYuHZIaA5pc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZcGrnINo;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.138 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=7mWL7r7dcXLQnJtJv5Un5xyjtpIMeVT104EEaJe6KlE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798426542; v=1; x=1799031342;
 b=ZcGrnINoe1tncd/iizL1HPZomNumVOpvvjxdZ/Np/3VKj2tDL2dRQHJJzXG8GanJ9O2RS0TK
 lZ4mSzA7w0G8apYK9BTtptkuTzED11MG1gzQMnkr3CQDJYA+X9AATa7BR3jvP18SCtOFyS1Of9V
 NGeE8LMCpHQTcwH0/c3lszSw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id efeff3d95529ebe8;
	Mon, 28 Dec 2026 02:55:37 +0000
X-Mizu-Trace-ID: efeff3d95529ebe8
X-Migadu-Flow: FLOW_OUT
Message-ID: <a96ea3cd-1d73-4da0-8fb3-d3c34059638f@linux.dev>
Date: Mon, 28 Dec 2026 10:55:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] module: load codetags before parsing parameters
To: desmitry@gmail.com
Cc: Kent Overstreet <kent.overstreet@linux.dev>, linux-mm@kvack.org,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Luis Chamberlain <mcgrof@kernel.org>,
 Petr Pavlu <petr.pavlu@suse.com>, Sami Tolvanen <samitolvanen@google.com>,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
References: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261227-module-codetag-params-v1-1-f1d036a153fc@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: rcofh8akkxedwe5xr5x8sa7iza5tkifk
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6278DC0008
X-Rspamd-Server: rspam07
X-HE-Tag: 1798426545-125008
X-HE-Meta: U2FsdGVkX18ESlj7bqyzbqdlYfy9w/rklHSVv/aT671HNVYEkMC9uzbP8uZMY1JRV4jE7nJfIH3HERt86sDHnb1+ssvTkSDh4RDcDgEV2nLk/jPT8LgbLueoLoJlRTVbHwXYX9coQXIMYjBZK33w5spRUIG2O83/xSPo929NTO0+UE9Onr6ZpfqmDIJWqOF7VzsrlyeFn+lyfLUk3gcZNIaK6I+AAtapAtnBg9SxuCQl8z2FK7zELWLcL76TUDOJgPFtLGRy6MCt4emIRmABMgWZZm2K30yfhPY3pbUw15S9Kz919rpyxU9UBBkCCz97fZcsYXr7mZe28PCqgoAi8kflcnhm4PIh6By+2WrfPh5HGIP5z/mkllGw1qXClSJ3PGVXKlHUcDRFXM/OQrDckqeRPelS60lgFz4lSPGk9Nh/SsUeK4+x1umPoTRaBcEnemPYd6ptkZd8EoQwfpOHXJ3n7tITqvDeFUFi1XCZMA/vfrydPgwpVZy5otOlUtAZT3FXcP1KXEmQxwQZkYANGn0vf2kVsWOcfyC5UaThaCBmAWHv/etZxH+Tt14STpOkqhNr9wfLQ1GxSE/Xatvrw/pmhWEo7LosIGquIM6Kzx4g5PpTltDM0UsW4zh6otj99Y1Rps5WXgRvrcwA4iR2uuAMqCFaVQF82DGUwL6gOIeKv3ngRvKIHoZdyshTHx63cZmmEYuUozq/FNUDwX2kmsUOeI88I3P9DsnedX4rxr8gQDgEUQQ/HFYoVylo6t8iioRH4ydy5C9DaNT5hKZDeHCUYGf2XVLYEtQ1GONolXb7G18z6j0oQnt4PWId5BIDSrmrNNJGPQcjtrlh1sXfHL2aEHIIVQdMYCXmRS4J8FbLkv/HfxTXbGlI3CrFHYVe29Fd2fft1BMZfB5ulHvKFnty2gJKgHn2ciR8eDctfwN2WlnXSG91gfTJ+VUM6NawaHhnhFY0RJhNhW4SC28
 pTDxPdD5
 lZqw6RNfEo7GRtK3DJBtmzH1hnGzj+3rjyourZ/K5zTAfRmXOzD1IFI+Zz7RbhlB+76obyKA7Tmqy4BAtwW7CuurQiPDVMIY/zLQo2wLn6xnkER4EeV+m6weZEyXq4dZco7wZfDym/BL3mVJpnpFPp40xXKkuHL8ETq2zlY+mryIyK+Cn15vgHqNd6pQ9sD26F3FwwZE/XFEXgte6K0fT2a2tEKzE/A7zZ52wz5LuhCiSaRxylaT6G7Lb4FZDA2zGIhdxcq9BAPADwtj5Y7UBMmqWEe6f1o88IQdq6pkXz77O9dqDE26ARG6XSbSwEJizvWem8vLFlKF437lhQSyoY7h3+IOZLFSjFdRqMFJFqEf6SpOnoS3HyPlAhHzqpMAi4QaSywgGN/pOAn8CZ1ru9GGr+JrHvUtuxoeihfhhxCLhAdPK2gH4FDuHyZKQIYbks8s6EyAbWf+ZcfQ+GeEIasvI5gQd/egbXy/Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/27 13:59, Dmitry Bakhmatov via B4 Relay wrote:
> From: Dmitry Bakhmatov <desmitry@gmail.com>
> 
> The callback of a module parameter may allocate memory. With memory
> allocation profiling enabled, the allocation is accounted to a tag of the
> module, but load_module() calls parse_args() before codetag_load_module()
> allocates the per-CPU counters of the tags. The kernel then writes through
> a NULL per-CPU pointer:
> 
>   BUG: unable to handle page fault for address: ffff88809db24008
>   RIP: 0010:__alloc_tagging_slab_alloc_hook+0xf7/0x130
>   Call Trace:
>    __kmalloc_noprof+0x17c/0x190
>    quirks_param_set+0xd7/0x340 [nvme]
>    parse_args+0x12c/0x260
>    load_module+0x168a/0x1890
> 
> This one is nvme.quirks= with nvme built as a module. When it happens in
> the initramfs, the machine doesn't find its root disk.
> 
> Load the codetags right before parse_args(). Unload them when one of the
> steps that follow fails; that wasn't needed as long as
> codetag_load_module() came last.
> 
> Fixes: 12ca42c23775 ("alloc_tag: allocate percpu counters for module tags dynamically")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Dmitry Bakhmatov <desmitry@gmail.com>

Reviewed-by: Hao Ge <hao.ge@linux.dev>

> ---
> Tested with 7.4.0 in QEMU, before and after: nvme.quirks=, and a small
> module with a parameter that allocates. Loading, a bad second parameter,
> a failing init function, loading again and unloading all work now.
> 
> A callback that frees its memory in .free is still reported as "has N
> allocated at module unload", because free_module() unloads the codetags
> before it calls module_destroy_params(). The same happens today when such a
> parameter is written through sysfs, so I left that alone.
> 
> Found when a laptop didn't boot with nvme.quirks=. Investigated and written
> with the help of Claude Code (Opus 5.6 Max).
> ---
>  kernel/module/main.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/kernel/module/main.c b/kernel/module/main.c
> index 3fda27a55a..367f4a75fd 100644
> --- a/kernel/module/main.c
> +++ b/kernel/module/main.c
> @@ -3616,6 +3616,11 @@ static int load_module(struct load_info *info, const char __user *uargs,
>  	if (err)
>  		goto bug_cleanup;
>  
> +	/* Parsing args may allocate memory in the module, so do this first. */
> +	err = codetag_load_module(mod);
> +	if (err)
> +		goto coming_cleanup;
> +
>  	mod->async_probe_requested = async_probe;
>  
>  	/* Module is ready to execute: parsing args may do that. */
> @@ -3643,10 +3648,6 @@ static int load_module(struct load_info *info, const char __user *uargs,
>  			goto sysfs_cleanup;
>  	}
>  
> -	err = codetag_load_module(mod);
> -	if (err)
> -		goto livepatch_cleanup;
> -
>  	/* Get rid of temporary copy. */
>  	free_copy(info, flags);
>  
> @@ -3655,14 +3656,12 @@ static int load_module(struct load_info *info, const char __user *uargs,
>  
>  	return do_init_module(mod);
>  
> - livepatch_cleanup:
> -	if (is_livepatch_module(mod))
> -		free_module_elf(mod);
>   sysfs_cleanup:
>  	mod_sysfs_teardown(mod);
>   coming_cleanup:
>  	mod->state = MODULE_STATE_GOING;
>  	module_destroy_params(mod->kp, mod->num_kp);
> +	codetag_unload_module(mod);
>  	blocking_notifier_call_chain(&module_notify_list,
>  				     MODULE_STATE_GOING, mod);
>  	klp_module_going(mod);
> 
> ---
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> change-id: 20261227-module-codetag-params-4a629572dccb
> 
> Best regards,
> --  
> Dmitry Bakhmatov <desmitry@gmail.com>
> 
> 

