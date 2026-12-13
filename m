Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA9C6606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 11:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzRvN7yr
Received: by kanga.kvack.org (Postfix)
	id F13A96B05B4; Sun, 13 Dec 2026 06:28:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9C166B05B5; Sun, 13 Dec 2026 06:28:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D3C8C6B05B6; Sun, 13 Dec 2026 06:28:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7182C6B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:28:19 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D58D1140650
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:18 +0000 (UTC)
X-FDA: 85538736276.20.AA6973A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 3AFD3120005
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:28:17 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CzRvN7yr;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797161297;
	b=2SSNHy+xsMuKZqmJpQKSmiJHA3WQyIj2UpUho/Vf3Ot04Qt9F5IIILf4NVGzcXWucQIgUb
	6s7EDCcM3WXr3jMiO5XLgYL0/P56H7DNq03HKvD4IZAc7bhC5dlK0Uiz6bOsta9ATmvqMP
	eazo4IzRBQmn4AlX2X/Qs6IbG3Fxgdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797161297;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HA2NKpgKyz+lXRgVJvZRV+jtPC2HJEQ4eSM6m9jclwg=;
	b=E1iQfi3yFj/fhWDdwaZaBCjALFBZ3eIWjN+8S2aozG6VOhphKA0rQ3UfLNO7O5NI0Ler+L
	mSAmCWgjlQ8D8akEepkXwXrcUyJ/HT7nANs3DZaxVf+y8qb8FggF7/BvBgbvxxYmy6wwEA
	DYGLvwki6LAuv3hZ+Dhpq5pea5Cd6ck=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CzRvN7yr;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 956DD44DFA;
	Sun, 13 Dec 2026 11:28:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7700D1F01568;
	Sun, 13 Dec 2026 11:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161296;
	bh=HA2NKpgKyz+lXRgVJvZRV+jtPC2HJEQ4eSM6m9jclwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CzRvN7yrMtIF8FF9QDvg85jjExS60OXYTVlbaFDed2myveqVO8Zlv7GmtRvogjsYz
	 T1zQLpVKTMXJOwRDCUPuAXi4qJR/ywUVkX1oDxl/Ct3ZrFP1jtw6YaOlBYt90I3MvS
	 F7CZT4K8Qd8Y/0wG0zEkcwsXHf79wGyrU/wun+wsRNPYQ1Dwp/kcNt4GjIX+luhZxI
	 mQQKnjz0IQ04lRWzA8ItSLaf4I9QjCcr8ZXO17ZNo8cJxChe+24DabCvn9qyxZ2OoX
	 o1jMFbi/5wow8Ot7SuRXTDXkHv1pIboWPNUO4Ab4ueF6xQCoj3Nc7BXWGlLWyvJH26
	 0eeknP2NQGD7g==
Message-ID: <sashiko-outbox-266687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 19/23] nitro_enclaves: Build the boot-time CPU pool
 once the CPUs are online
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
In-Reply-To: <a1ec35a8542a56ada49384016db5904b20323973.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <a1ec35a8542a56ada49384016db5904b20323973.1797067714.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:28:15 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 3AFD3120005
X-Rspamd-Server: rspam03
X-Stat-Signature: 77gmu9ocih86p3b8rha9i65yxb6itgtm
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797161297-853292
X-HE-Meta: U2FsdGVkX19g/gIzItGK1hPha+sM01+aDrjYIdatvNYmntjU3Wk85OYs6EmQ7p0WImFBneY+MauiBS9JhE9s1KgL43g55cN4Pu+hEkZVlNtp0gSz1ZcqbBEkR1rKBJzklWYqWT//hwO+BKVPnWep9LmN/0YV0eua7kueUIK+Kv4M5DoNu1wfEbOO2hMD5Wz2vunbF5JJF7lCtYTpkV126Sp13IoK+UWHIDcffQGqZ3Y6dTdW8qzeJncOUvPadrX7yxuM8TJRv0NjpHaACpoJJf2Md5u6CDJ2utqzhCGpACJbSSakAcWx2RZzY6D+A6G25pLW45WvxFvUItnGitzL8PJvPi6QLCNbdvompwszAzSeqExAWJEmaOFR54DfWyHWRIGoh2dA33+TEpO2Adlt8A0zl+TuT7rsY22/z7DDR5o8zw7GmbyijIXza11i0jDHcDPCpTxsQN4Vzz6aPLoQkdc3JlbtrVCVCzEMeD0XZ8GdhGHm5XLfmAuXzK7EfNXrR1ueZnY7NU3a4k40Otrx1Z/yT79p7Rc5TDpbdK+oZ2FSs8TDJZnWw9ZoMLVN5M7vAPvONcnPuoJRVuN/7vWuWQPCzIQI9ZHnPxuFmEW7x7P1KBuVghsgU+hkpGy9uBRPZD4in6yLT+vz8zAr+ER+SYaMENK8UUJjy+haosgIifBKErZMv0FqGiwrG8Y00VNPnv54GDfH2sxjlTrhDCQe8sLXKY3V7l8kPuEM3hw1Kj3uWFZY1c9a1Rv/nK3IIOuTGNNsJWrZlczLu6RXWa8UVDrkDG0WbCn8H0Ul+bk+wSReY1mjrTNf9W3XW+B9NpbecJhj65Ci6RsM0EMOQQWDKOWqOhDe98tN1lrXtARCv7yQDPyOyKGBIyezxIXvKcwW6K7ZuB6qiR+6F7SuyC8Ugai5dmnI5yXHiaQqPiSmerK6oyIm4xCucFdXxu9hatU3OOfryVzLrrUKSyKQcww
 WSLQkgKC
 qRMuoLN8Q8juaYYi8qnPMAOoG0L87m+7eqgsFm8xPN713mAwRVexn3QqxJUNjCPC9oDnQTvbOv0UaTL+yLuDJwvMJVWfV1wX/h+jsqy/XCcWlMv94iBd+izfoFvLU9TSwmuegah3Ye5pw0XbZgE2xn+D2AjSjcaldtHWKwavseagmCJLjSWarolfBRoUx8Q5CB4wacmitYWfjJiI7TM1UitSrqF7YP5l32dqq8KrJtZqBigxUSH0jNudliXdNeB7/T8Kp7UlXHyxJJ3/9ReRO5wRMgMuQESm6JDFSBYzuT5uYZqt5Rbd1CGYPkxv8HLhV6rnqyRPWZhBVk//0hFGG9jQT+pfCBiKkUgR0EcpI3uDxp+nEj6XJLCCeymtayNb5Oua/8WeZUOn/DvIj0PydsXeZnPCLppMMBIkgxxjx926udmvoJYWITCdm+UnHZUY6aTQgXcSAhPOHOEo50G1rzM15fq4lwqePi5Y5Z5sNf3dqNpYyyGZESUu0EO0UEEA5JH4I1g/nHLZpQ+cQ9Vc3b+Hb3CfUCTQjMy39TmDW5EbFUX7sThN7zs7XnwRID8ZknFzNHpdmILq6W4s7A+gq39ngJ6wSI/O4M4C/ypqQwPqOA8T8lPncL9HbLQkiGEQj2GFhtO8wG2yeLZyJLYDdzTa5P2i8eE6WQ/hDZWEiUADqnFAyLCPoAppBTEMS/ZvQOc9BZCT9ECl6s1Zfgs8DRv5rPGEuH8jFBCZe8f2fOQSSWneOQwBc1WxfbmlD8SDDztkMouU7c7jzeW9RNeIZPJy5U/dLyKcl7EQSBdrtbV/G3om5ebHUoz00/baMQg8mAK9m
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] nitro_enclaves: boot-time ne_cpus deferral duplicates
  device_param_cb()
- [Low] nitro_enclaves: ne_init() leaves stale ne_cpus on PCI
  registration failure
- [Low] nitro_enclaves: ne_init() silently ignores empty boot-time
  ne_cpus parameter
--

commit 6b9536c6de7c21b42da138bef5088bc09db58e51
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Build the boot-time CPU pool once the CPUs are online

This commit defers building the Nitro Enclaves CPU pool from a
command-line nitro_enclaves.ne_cpus=3D value until ne_init() runs, so
built-in drivers have the page allocator and secondary CPUs available.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 1c701fd859402..b132abda3aaa1 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -593,6 +598,39 @@ static int ne_set_kernel_param(const char *val, cons=
t struct kernel_param *kp)
>  	return rc;
>  }
> =20
> +/**
> + * ne_set_kernel_param() - Set the NE CPU pool value via the NE kernel p=
arameter.
> + * @val:	NE CPU pool string value.
> + * @kp :	NE kernel parameter associated with the NE CPU pool.
> + *
> + * Context: Process context.
> + * Return:
> + * * 0 on success.
> + * * Negative return value on failure.
> + */
> +static int ne_set_kernel_param(const char *val, const struct kernel_para=
m *kp)
> +{
> +	if (!capable(CAP_SYS_ADMIN))
> +		return -EPERM;
> +
> +	/*
> +	 * A value on the kernel command line reaches this from the parse_args()
> +	 * call in start_kernel(), which runs before mm_core_init() has brought
> +	 * up the allocator a cpumask comes from and long before smp_init() has
> +	 * brought online the CPUs a pool is built out of. Keep the value and
> +	 * leave the pool to ne_init(), which runs from do_basic_setup() with
> +	 * both of those behind it. A value from modprobe or from sysfs arrives
> +	 * with the system already up and is applied here.
> +	 */
> +	if (system_state =3D=3D SYSTEM_BOOTING) {
> +		ne_cpus_kp =3D kp;
> +
> +		return param_set_copystring(val, kp);
> +	}
> +
> +	return ne_replace_cpu_pool(val, kp);
> +}

[Severity: Low]
Could ne_cpus use device_param_cb() instead of deferring boot-time parsing
manually?

device_param_cb() registers the parameter at initcall level 6, so
do_initcall_level() evaluates it after memory and SMP initialization and
right before ne_init(), while load_module() still parses it normally for
modular builds.

That would drop ne_cpus_kp, the SYSTEM_BOOTING branch, and the replay in
ne_init(), while running the boot-time setter under kernel_param_lock()
and avoiding a stale ne_cpus string if ne_init() is skipped.

[ ... ]

> @@ -2020,8 +2058,27 @@ static long ne_ioctl(struct file *file, unsigned i=
nt cmd, unsigned long arg)
> =20
>  static int __init ne_init(void)
>  {
> +	static char cpu_list[NE_CPUS_SIZE] __initdata;
>  	int rc;
> =20
> +	/*
> +	 * Build the pool of a CPU list that came from the kernel command line,
> +	 * which the setter only kept. The value is taken out of the parameter
> +	 * string first, because building the pool writes that string. A list
> +	 * the build rejects is taken out of the parameter too, so ne_cpus does
> +	 * not name a pool that was never built.
> +	 */
> +	if (ne_cpus_kp && ne_cpus[0]) {
> +		memcpy(cpu_list, ne_cpus, sizeof(cpu_list));
> +
> +		if (ne_replace_cpu_pool(cpu_list, ne_cpus_kp) < 0) {
> +			param_set_copystring("", ne_cpus_kp);
> +
> +			pr_err("%s: No CPU pool from nitro_enclaves.ne_cpus=3D%s\n",
> +			       ne_misc_dev.name, cpu_list);
> +		}
> +	}

[Severity: Low]
Does the ne_cpus[0] check cause ne_init() to silently ignore an empty
nitro_enclaves.ne_cpus=3D parameter?

With nitro_enclaves.ne_cpus=3D on the command line, ne_set_kernel_param()
sets ne_cpus_kp and stores "" in ne_cpus, so ne_init() skips
ne_replace_cpu_pool() without logging an error.  By contrast, modprobe and
sysfs writes of "" fail in ne_setup_cpu_pool() with -EINVAL and log why.

> =20
>  	rc =3D pci_register_driver(&ne_pci_driver);
>  	if (rc < 0)
>  		ne_teardown_cpu_pool();

[Severity: Low]
Does this error path leave ne_cpus naming a CPU pool that
ne_teardown_cpu_pool() just tore down?

For a built-in driver, param_sysfs_builtin_init() still exposes
/sys/module/nitro_enclaves/parameters/ne_cpus when ne_init() fails.  If
pci_register_driver() fails after ne_replace_cpu_pool() succeeds,
ne_teardown_cpu_pool() frees the pool without clearing ne_cpus.

Clearing ne_cpus here when ne_cpus_kp is set (or registering the PCI
driver before building the pool) would keep the parameter consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D19

