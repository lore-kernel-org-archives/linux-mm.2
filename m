Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0A27606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 11:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/SM6h4z
Received: by kanga.kvack.org (Postfix)
	id C29766B05B3; Sun, 13 Dec 2026 06:28:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF34C6B05B4; Sun, 13 Dec 2026 06:28:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9E1466B05B5; Sun, 13 Dec 2026 06:28:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 043016B05B3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:28:17 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 72434C0BD0
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:17 +0000 (UTC)
X-FDA: 85538736234.24.348E573
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id C4CAB20005
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:15 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="S/SM6h4z";
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797161295;
	b=CYKn5bUOkMVJJE4qay9vljR+Jzvy7rgloHG6pFCTX0c/BBrDiOM+T/RsUhJkZA83JGwOzX
	q2PuCyEDe9iDQd0uPnSwxALLEAqTCJgH43lO19aJPcbN3AF6cR7PerOJnmg359YUSrqXGF
	uAAzMqA+uvdHqP2tXa/IU6+2qZiEw2g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797161295;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jCIf3JIDK+7j0LQLmTx+Np/1H2a1UVlxu7B8QWbDTww=;
	b=eYdjFd2lm8s4zHgGDLUmsqLIsNw+UXokjCLgh2tXyKUK49syeN6IOI5NmSIwTqlpBvKzEh
	ULhmF/k0iyioB5c2/CqzQkO0KB+1qDe6SKDkvWLAKe97xCmYSvhbV0qQ1JR1eBvmdL8EM3
	DqcZ3gNY4FAa284v1fN+jo2gRmJEfSE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="S/SM6h4z";
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1EA26447A0;
	Sun, 13 Dec 2026 11:28:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6F01F01565;
	Sun, 13 Dec 2026 11:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161295;
	bh=jCIf3JIDK+7j0LQLmTx+Np/1H2a1UVlxu7B8QWbDTww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/SM6h4zoBIvIkEUFwnN/pup5Rc33qufS+X9T5rxi7ZY3cA2m2Ccqax/N1fFPXN2c
	 ldaribsfls1DC+3fHP/hfY+HjXrf04IsJbvQchtxRGXPJyfTuVUH+RhCPfG/wXLFdc
	 pvxiQT8hzLZ5/NawzT6uYFAbouQ/I8ZOoB+9iwUy6Wrc9HGJEj9HARhRs5Q/meXcw7
	 ZhEPOyrkglzhYH6z+g80QFZuaJfLyvG++g/ENzyS/xYYDqg0VUNcbmtvqB5mz+NYv4
	 NBHI63oRSXF2Io00Mtu/iXkyGumX09x8upAM/QndORaV+bKPUrfdFQjWlZYv6yovbh
	 CZ5wUnymZgjRA==
Message-ID: <sashiko-outbox-266686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 18/23] nitro_enclaves: Free the CPU pool that
 ne_exit() does not see
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <96d1f6fe5c3d3760483cf3f189fff07c0241f96c.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <96d1f6fe5c3d3760483cf3f189fff07c0241f96c.1797067714.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:28:13 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: C4CAB20005
X-Rspamd-Server: rspam03
X-Stat-Signature: yi1hfjk1yo51r1bmwhi4tueph7a9pxo3
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797161295-535111
X-HE-Meta: U2FsdGVkX1+bOjFVa0kdOxzuHIgAT7yWzx7kt40kbDjE1ZFPc5pWcInLCIRe9RtvVWw/T59dfUaU+dEEUkk2EP78DnPnBd8lebiJVM6Dr1o99TMejzKb/TbqOs5atUEyVufp27fWNH4P3h1nR0mt6qcrFczLI5TZKBW2udG0qxfNWX3rSgjQn9SVP+FKqGQpmqKwyBP+HgUHm2OYVRYLB6/ZWsgGkzqYnLlPdXK157l1K1C9BqKfDQn5Ov/zmBYVoqICjzWn+hZC0efQWvBbdAFln3JcxM0Xu8lclVSThrfpUmc+8otZJziLsGEhxN5o0S35KTqUE/NgRoxeT4ZQPM7Zpv0G7l9s1fOb2Vra76azV8L/QkDQiinpuumzaS0jrgb/8I/80FKlviNdpNb1Y47cgqG/pXMpAJc+wBAA42jTUwYwROPW4EYE2Ze+pbcUoZmcY6qjNoH7kIjpQHcIt7jIncIHTBPnvifW0sbX0TtGOLIbMYBAzKf8qHK4yCLhVv7TzM64I2dqH+1jgoWwxUVXYWnMOeidEbQRR+ICqLoHQLDWE+psR2s7s8t3/m/guTdPM2xqawWgqBHXNs6Ttr3lyZQXSOWx5CLiTQp6VHoFWc2vZErhUrQP3hITkodwTOxijC8a+W09ELuFBpYONxgex+ZhbbH4SMSKedSASjf+uEdebtJXny7pkAFJcV3MYw8yQc7WENMfPqRlmmZDB9CPQOWpArzlghp2OkxuzpxhcatiwVHRPt5LdmCgDhXty9WpQ3Ht+c1MAQxp2Mz7JU+9u8w2CaQwuhIcgMAV8iZuOKrqp+SPfWcgchHRIUhSz0ozwcc+Hhriyqd/23pet0ENFQulsOn0hyiYV4tvdrckcEMszDcwUdA2tfKWDvzlmeMXnRFQc9+DvDSw6WKFxWPCIuJtiS3GRWkYmkFfM7HreAN9YfepM4F/7DFnyIxpLh2rgW0N+G+7ZeRuP3+
 I0+4WRqv
 oxxqAuuBolgoaSoUxI0mjgRN+yy138n4wn7eNO83+/HKnxlvQubyyHxB/QZdfW6+0a1CTvJyuWStK+8uioXpt1KRj4u4nzpZVWkZo+MX41vPg7rRjJVzIy0ZBl8cJoy+6e2jrLiT8iJhWPgZdDFlS+Y0dMMdkMTykJrWqCmuLDMsUXmoJE38d4yYG7fDF7RQ4macDwnmNIMi1hQ7VhYcw16VRmPQoDN/1ewy6x/NQRO15NZaW6NDR3r2GHFm3pZrI064iRbotdo+sRUJVUJbVa+owEWt5OFofbPI8mwQ3pYy3N2+kzM3yR0GwbDfDhTW4QDOF1bgKiOayDkeOWyg+eW6wfuvWgqXBN6NOf2D69JQoKBu2QtG2sTSh0z0Hc+foYankrpTRjxfRt847Nh51V3aWFsto2feFT6LC3Z+Ouv8jxkdRciQluanBT9MTbh/+zU2v4PMJOP0r+tWZTu5MKQy6ptovXmg+NDwlXcWhu68ylHRFjNykNExsS9MjNuSkz6A2cTDPJlQcHuCQCALeRfJ2nP0PvwacvYh64XCmXu9PVRh58M0OXCfp2a1OTUScFl/efOkh7sZZQh2+Y8ucg/J13qj0x0z/cbGHroZ0A9VnCnr2QP5AQCREQ0oJ0qIk4sYhP69uYgHf7M12m+sCwijf5yZ7TDyKDoai4wA+PBNkZaafj3mSt8vJrA25ZKTFnCwxAwTDpHcoPyokcv6rvymCjQUGllhQ4nSpTO0IP6k3hZOxmpReBJyhwemoSY2aML16SqEHHFVJMLBR5FNF929G0cIEv9t/WWlOAFNmnpH7q3yS+a8Hv+DfbfD78PfWUrh6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] nitro_enclaves: ne_free_kernel_param() runs module text in
  free_module()
--

commit e9c50c9cd5d9acfd334363a93151b880a79230e6
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Free the CPU pool that ne_exit() does not see

This commit adds a .free callback (ne_free_kernel_param()) to
ne_cpu_pool_ops that calls ne_teardown_cpu_pool() when module parameters
are destroyed on failed loads and module unload.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 46d7e912bd7b8..1c701fd859402 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
> @@ -86,10 +86,12 @@ struct ne_devs ne_devs =3D {
>   * a kernel parameter e.g. if multiple sysfs files needed.
>   */
>  static int ne_set_kernel_param(const char *val, const struct kernel_para=
m *kp);
> +static void ne_free_kernel_param(void *arg);
> =20
>  static const struct kernel_param_ops ne_cpu_pool_ops =3D {
>  	.get	=3D param_get_string,
>  	.set	=3D ne_set_kernel_param,
> +	.free	=3D ne_free_kernel_param,
>  };
> =20
>  static char ne_cpus[NE_CPUS_SIZE];
> @@ -591,6 +593,23 @@ static int ne_set_kernel_param(const char *val, cons=
t struct kernel_param *kp)
>  	return rc;
>  }
> =20
[ ... ]
> +static void ne_free_kernel_param(void *arg)
> +{
> +	ne_teardown_cpu_pool();
> +}

[Severity: High]
Is it safe to register a module-local function in ne_cpu_pool_ops.free and
execute module text from module_destroy_params()?

Unlike built-in callbacks such as param_free_charp(), ne_free_kernel_param()
lives in nitro_enclaves.ko text and runs late in free_module(), after
delete_module() has already invoked MODULE_STATE_GOING notifiers and
ftrace_release_mod().

If a kprobe is attached to ne_free_kernel_param() or ne_teardown_cpu_pool()
during rmmod (kprobes do not hold a module reference),
kprobes_module_callback() calls kill_kprobe() on MODULE_STATE_GOING, which
frees and NULLs the instruction slot while leaving the breakpoint armed.

When module_destroy_params() then calls ne_free_kernel_param(), hitting the
armed probe on x86_64 sets the instruction pointer to NULL with interrupts
disabled in setup_singlestep() or jumps into a freed optprobe slot, causing=
 a
kernel Oops or use-after-free.

ftrace_release_mod() similarly unlinks module ftrace records without patchi=
ng
call sites back to nops, so unregistering a dynamic ftrace trampoline before
module_destroy_params() leaves module text calling into freed trampoline
memory.

free_module() also runs codetag_unload_module() before
module_destroy_params(), so when ne_free_kernel_param() is what frees
threads_per_core, release_module_tags() reports a spurious leak and leaves
the module's alloc_tag range pinned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D18

