Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9C65606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 21:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAuB28+8
Received: by kanga.kvack.org (Postfix)
	id 6F98C6B05B1; Sun, 29 Nov 2026 16:03:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A9DA6B05B2; Sun, 29 Nov 2026 16:03:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 598A26B05B3; Sun, 29 Nov 2026 16:03:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 383906B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:03:44 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BA0461A0834
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:03:43 +0000 (UTC)
X-FDA: 85489383126.13.9DDFF0E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1F150C0008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:03:41 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oAuB28+8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795986222;
	b=zPu+UJhja5NfMdwDEwOOPNyEtm1KKPZdBTeLSTtjsSanz375ikXKn5pnx579JnzZzQVAOd
	6Q4ZqVFBFTYD8khtNtvCwfqIjGU7LDFFneRPraDcFrA3Cw3XuqS/ItzRcVNHQ0UtszxiG1
	lWrEtqRmBzb7WRCG0RjR/JQ5+O9kZ8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795986222;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yhedn1nWVpk6eY0lQDFrQl+6Hy69xfRE8zIhQy/AQuM=;
	b=E7MVndNX4kDSw/f4ICioTPn4ML0A7xGXvFq3DfUj8EVLBcaa0qWCIjzOzgu6c5cHaDz0uz
	cpZCfB+bbhyMY3WqYpH2ke+mRi/nm02YJY5vCBwC92hk5JAUMraaQ2TMMWdex9DdRqV2kq
	dJqNixf6xKq0rmVtg613Gjtx6zjVpCM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oAuB28+8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F38A60E74;
	Sun, 29 Nov 2026 21:03:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 237881F000C1;
	Sun, 29 Nov 2026 21:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986221;
	bh=yhedn1nWVpk6eY0lQDFrQl+6Hy69xfRE8zIhQy/AQuM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oAuB28+8Q5GpcpOFuKof5huLl5X3PLEonNj4S9TK6YwPneBbO9mlfSJxJ7QQhYNq+
	 B0lzmBVYZA+Ct+SUIJFBDqsdWEqVo57avYjraX2kICl1L53IvmRx+Bkl/HkF4PfATm
	 O+VKXL+u4PI39srnYWN5kmypyMVrVi8eR/WjDVpM6Op0a/GoS8AhldzmOz81khJiWL
	 gDjz4MkRqCGajP+uwxf7ZUEtjwLl67PRM+/1+ulRx9IsYjEPNammz6cwHUpXpiMoM4
	 48Qv9D4TC60qIfhcMoS9ksHBsb7Oc26ISdk+9QhEt3c3TWpFNX+8jlJgAE12MUA4UI
	 jQTqiWIJmN9Vw==
Date: Sun, 29 Nov 2026 23:03:31 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/7] kho: Expose rejected handovers that look like
 cold boots
Message-ID: <awyTI8AFxYU2YF0D@kernel.org>
References: <cover.1795857773.git.chris@chrisdown.name>
 <3131fae711e7e2350689ebf4dbf5cb8209625cf5.1795857773.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3131fae711e7e2350689ebf4dbf5cb8209625cf5.1795857773.git.chris@chrisdown.name>
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 1F150C0008
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: x8fmkhpjip7opfyjpuygm4wo9qq5dqqy
X-HE-Tag: 1795986221-539984
X-HE-Meta: U2FsdGVkX185s0ATOKRT8BPqknZcxS4KLJor+GrgWq4hzD3HdHzIQ492klKYU5N2Uf98SKJtDpYm09gKldwCIkVADAOQi3vbEA/I4BVA6LPWlV0jKpl+nGer9wXvDdziQQ0ORvMdWYeSKAHobKkn3ym1nxqbJYZee14R+COihyyrcY+8HsEuF2TcakMBCNq/dDPVDvisjHBbGwZMoGIBsCsBDEysF16mk+GbLVW5zCm2wa0H4wbOBgtYLO9szWkNB6wfiPZJ4g6aJkAQtJD8I91ODH/nc2YfuIRXvzdT0tk8U4fdOlMoFinww7ZXE18HN9dyHNrv8DlrqsG6kzKT+zx1vTh14GzCbuqtGYn8Ys05tINOVC5s0nCi57iaE7+o33OL8sNskEZCKlbVbK+KW/VzB5GDZvii1RcZrB8wS1gG/sublW2qlQYeKbkDANalm8l6x356uELwtZuaSBQpyGYPZddJGWg+ZX+pJeRpiwsDRoT1sQYSvHzrrkCQNVmqI8GZ+acN30jp3zv1kk8TY9L85yfDLto1bCDI7t44Hx1LpVoeI87RxdRr6xsjcZ13k4AA/iDxZAfA4ChMT4FFqWir/UwxbNpgyXqlo1uXCC8fWtI0Ww/nLbnt94R0AZO4CDYrukRnJ0/r1Bf6Nfka0CIOsKrmFolcXGpPC4kOBWiK4k7A6TwXLzNuPIz/BUwv73KjMVhs8Rn5NEgPJDxzdkqcTAxeOTg2LvD1cq29QO0V2SHRxREOXZCOkk7B4ejucRjGx3+jhQ0OOWJZJcJQmI+J8njacAtA6vjZQ3a6y7ZBpPxgoy2+ThOZd2s7dLnThipLObZyqiMfGOo+bN2TQVHeyz33zcISHkAaViisl0+TPIsYM1x5FYrxABzujF1ZveP/r8ztgstbWdeOv9Fxmr/GRDVQ1ZKYXVzub7y3CUkwFAzUbXFw/irH/nthCLXqHQPS66F/nQLhK8ZEZnN
 9UpARouz
 kWRFaZzVmKrE2nwecATJzDMZ6MuTPlA8+HUP1jV0jhBSQvBR4rMIUcRVn6pzG9+R3L84m5nCse6jrVWzMS6Pxgx9XLN8zkoLH7V91rJPS8zea48YAGGu9N2LzctwXy8svzBI2KC9l6DZgj2DoEq94DcoYo/OID/JSZ2y/tZyuIneR0faNCynTlS8bQwsFM69ZEpTVDnNjGh8f298YRF7DI6RcT2FLjwbyGYUgDH9pczKzmOC7tVIDbeWHpiLgsWtmtx+d+iWMmL2lsWAYyHjoeJcLbGjUNhkfR9heK1dTlMrb5r71m8ZuWsDUZZXS28CNfcg6zJhYAipvxv4FJ93rqI8oQk7uWwqF8tXM/vBDu+fSRl/8VMNCKoZgMTjJEEY5wf8ViAUgRWLnQWDz2eQSvOSMcsnsy7de322K958V5ygr5CqNUadHWpXF+1Wp5wJbn6aHoVkSWWPaDZsBCYJ5Qp4wvXef3CVj3kXJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Sat, Nov 28, 2026 at 10:27:38AM -0800, Chris Down wrote:
> Subject: [PATCH v2 4/7] kho: Expose rejected handovers that look like cold boots

Maybe

	expose handover status in sysfs

> At Meta, our rollout needs to stop if the new kernel rejects the KHO
> handover. For example, if it doesn't recognise the handover FDT's
> compatible string, it can boot normally with all the preserved state
> lost. LUO's incoming/state reads "none", as on a cold boot. We log
> "disabling KHO revival", but our fleet collector reads procfs and sysfs
> and can't rely on kernel logs from every host.
> 
> Let's add /sys/kernel/kho/incoming/state so the collector can tell a
> rejected handover from an ordinary boot. "revived" means the kernel
> accepted the handover and completed the preserved memory map walk. LUO
> reports the outcome of restoring sessions separately.
> 
> KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
> file, kho_sysfs.c. It is set up separately from kho_init(), because
> kho_init() returns early when KHO is disabled, and a rejected handover
> still needs to be reported then.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
>
> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c


> @@ -1744,6 +1745,7 @@ err:

/* static void __init kho_mem_retrieve(void) */

>  	 */
>  	kho_in.fdt_phys = 0;
>  	kho_in.radix_tree.root = NULL;
> +	kho_in.state = KHO_INCOMING_FAILED;
>  }
>  
>  static __init int kho_out_fdt_setup(void)
> @@ -1981,6 +1988,7 @@ err:
>  	 */
>  	kho_in.fdt_phys = 0;
>  	kho_in.bootmem_phys = 0;
> +	kho_in.state = KHO_INCOMING_FAILED;
>  }
>  
>  void __init kho_memory_init(void)
> @@ -2079,6 +2087,7 @@ unmap_bootmem:

/* void __init kho_populate(phys_addr_t fdt_phys, ...) */

>  unmap_fdt:
>  	early_memunmap(fdt, fdt_len);
>  report:
> +	kho_in.state = populated ? KHO_INCOMING_REVIVED : KHO_INCOMING_FAILED;

This is too early to say "REVIVED" here. 

Although the state stays REVIVED unless we overwrite later with FAILED if
something goes wrong, I think it's better to make it explicit there.

Maybe even start with FAILED unconditionally in kho_populate() and only
reset it to REVIVED in kho_memory_init().

That way the state starts with NONE, then if kho_populate() is called we
know that's a KHO boot, and from there it's FAILED until proven otherwise.

This way we won't need to chase the points that should reset REVIVED to
FAILED after kho_populate() or check the current state before changing it.

>  	if (!populated)
>  		pr_warn("disabling KHO revival\n");
>  }
> diff --git a/kernel/liveupdate/kexec_handover_internal.h b/kernel/liveupdate/kexec_handover_internal.h
> index e9685e1ef6d7..b559f5d43116 100644
> --- a/kernel/liveupdate/kexec_handover_internal.h
> +++ b/kernel/liveupdate/kexec_handover_internal.h
> @@ -22,6 +22,14 @@ struct kho_debugfs {};
>  extern struct kho_bootmem *kho_bootmem;
>  extern unsigned int kho_bootmem_cnt;
>  
> +enum kho_incoming_state {
> +	KHO_INCOMING_NONE,

This one is never set. Can we stick an explicit state = KHO_INCOMING_NONE
at the declaration of struct kho_in for clarity?

> +	KHO_INCOMING_REVIVED,
> +	KHO_INCOMING_FAILED,
> +};
> +
> +enum kho_incoming_state kho_in_state(void);
> +
>  #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
>  int kho_debugfs_init(void);
>  void kho_in_debugfs_init(struct kho_debugfs *dbg, const void *fdt);

-- 
Sincerely yours,
Mike.

