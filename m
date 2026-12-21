Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB0FC606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TN3VBT6E
Received: by kanga.kvack.org (Postfix)
	id 8F20A6B05BD; Mon, 21 Dec 2026 16:42:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D6966B05BF; Mon, 21 Dec 2026 16:42:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E3036B05BD; Mon, 21 Dec 2026 16:42:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3A3C26B05BD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:42:19 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5E7D416163A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:42:18 +0000 (UTC)
X-FDA: 85569313956.14.42EE834
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id AF89D40012
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:42:16 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TN3VBT6E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797889336;
	b=TgMrKN/Bc5SNPD4pHl93Vrhb3jd8eD80PLLKsI2aTGC+IJ9urdqKuvJ68NlvYzobHZ+2Bd
	3NvCDr1u1QVpSevI9Nrc0UdumUVZ6bHG9vA55znWVj1EGJ73ah9YXz7huzd9aPipSXIZO0
	L2KWHU71XIcrK8HCn6oPSF326SCzaHw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797889336;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MvhZQuutWhlfa7KLGCdhOyTWC+4gq01eRTqfhgEQXTw=;
	b=EvVi/P8QScSMrkhijtq3kI+a0zBwh2rZKj/ySNuFMiH4nQF3iENiaOYTYJ/eJHC4hcDdA9
	kA2m1O5olxl74PY+USi+P8hc2azckz8tyl/5By1sFpFxIfwlqmPwVngRoVUszmrnRKQ1JK
	xWBI7sSTVmcX0mGGy0nVA9/VCGWRJJk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TN3VBT6E;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A94F605C5;
	Mon, 21 Dec 2026 21:42:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890EB1F000D9;
	Mon, 21 Dec 2026 21:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889336;
	bh=MvhZQuutWhlfa7KLGCdhOyTWC+4gq01eRTqfhgEQXTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TN3VBT6En993cCSX7ncv9lQe+ILwRUBkiwNXUPUnrppwGa6grgn3aam9jIv2AgHI6
	 hgAdA4yBV0BY/Ys6uCy4yRiFLCM10kOwOMlZpru/jjWJbXmlHk7QJ0luiB2DR2W4Ee
	 hcPFgosNOoYOtseOuS3DZascblCoYlWZ78bRURsrS8ccm1l10u0nCWFvn+nbwQWCq6
	 saJXfiPC/FA1gkdVB4iA1MK6qkc26ospyGaR2erZiJIGOYciLdDn7/ucub6O2AlLtW
	 6eaRqMDxODWLxshQPNOoZwQrcBP3infSo1Uygr8+ZB+KdtsQiNZqQePgA5suCsiqjV
	 BE0qX6Z0oB0DQ==
Message-ID: <sashiko-outbox-283358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/8] kho: expose handover status in sysfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Pasha Tatashin" <tatashin@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Baoquan He" <baoquan.he@linux.dev>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, linux-mm@kvack.org, kernel-team@meta.com, "Breno
 Leitao" <leitao@debian.org>
In-Reply-To: <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 21:42:15 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AF89D40012
X-Stat-Signature: 4bijpiya71uzfjmo1wsg73ueiatxhf61
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797889336-448652
X-HE-Meta: U2FsdGVkX19GighLTEXgrkFuWsi57DvB4mAoQy7rxbXxGXCIVTMkoOnLoz2yIn+A+YNnRQb/DSCt7x4/HAMk7hpj/7kR57rghbAxTet/5zemcz50BrqvPOrgSwnh9u4euPhMWasHPCwQkeYcQwe27nNh9TMmmtiOCD1uFtnfukmwfv6KLtT/f8Pjr2K66My3KrHCFDU8nZNt8wK51hpW9zDhcxoYvBxIgEMe90Jp7SdfBUNwD/sMjdmFYzLZrWipU3MEq1ePmxICy0fPZ2PKqHXMcbvLpwuN9C7OIHJouMYxPkRtl0UiAQ3d4laX4HG8pcf7uPE+P6hQ31QYhwL3s0MhoB3DbaaWLNx+iQFFD1czmsa4L2vLsX/ojC7Zkv68F9OoF4ky7TbhbK2WJ8Ukh4J1pXokR/cuTqAqiOAbBnwnXDYgyOBiy1Qz4VIiHogsywIvZ756re52nWE5JKOK/5tTKAiQ5j/7xhM+Upizjf14V1uK0LOsPFAqEEgviCLz9owq8TopZ8ogiT9gT8reZALLOnJgkkTtR/BoicDepp7f49p/z5T6GBBdy7cBYO6ufkaUaFA7zqAsxO/GZuyknjxWEUzYJnunJ8xpHZh+JAHhkYzrVS8TL6Xg7alS2M37dn+5YfDporeTN/CWwWeactdUKGefs1lu1Xu1EFguHT1GJhzsVgyqavoHAPgw+7Nrha9INA+lWp9a6SrJqdg8NIFHlVWTu4XKIlOyuVINrgiHuxaknkM1/xVrnL0T5upcs9VqSvf0uUM4rI0Rjf5IaNYRJJZ7JJVS0M5EY5eB+X4SZF1vu/p5ethFRTfU3e+P3KJqg2RYbLs7sn58sRj0dXz8GAmMxttg7pi83u2WpLUMuforZSsqKiVPmsCZhrEUVePesd7RQRkXcPfQydodD4TfjPm5z+5zC/qCMVZl2CqxVrrxOoJVeCizh/LOqhcezdK39TTkRui2A0Mc2SO
 bt8TqDLI
 5k1ChBgZhj8mbXT/28jpfQCniJ+8ZA113Ln1j9J5Ajj9T1Fvuh1/4LtM58VEqPiGuITw5D4E3zkpYlYMbEDmnAZqfcTKl7B66bSBWLXI694fv+54vRuWSJgmWXi3hwq5MTJdx/gxOlcuMzexF1Ym+H/LTe6/HBhnn/tXbFBDaJ5dC4Cp4d6W5SOERqgjTnbRcLWgQvPNEfJAO7lIOLo2loIJLYDlCMOaJpG1sTrTrURtnc8CVhDhbU3Ye1Pm7NLJgG1+zo+/nxi4DarbbiLDP3STMjxphzKIS4CtP74LipdoXRB05tyCuUyV2Qrq9WhCn17OrRQ+rm/XKbrb5C8IJaMQ93o+phQmFtv8LaLEf0E2aSVLdv1vZc1/sd5qt8tEcMNicPU+vYEWLW3adcTWP0qApzYX5Gf8WfXEXpE41vjQMEqvnHe48DZDb/ZFrEq1MxPUTqe9NcVBmgQDilOulwzlKe7ykddD6jSb4Sy7/1jEkaPX2AAlEEeC98vTl+laGBL+rhMKw7J/CUT5/00VX6a8wXWte7a1lqK+GOT8fWQp/JNTqBc/LS7Zkb8ZdRaK5xfb8C/n8IXMTkU95ZHEcSoX4pCH96RxeBwn7l/q0apajPENbKXQFXD3owPv6PePgw2cC8UbSgoJdQOekeD3AcFgQ/P+uff1xptquIZrcRIyBDH9zxtrAWbubSxPfSyA+Kpr3XC11EjU465sx5/nR7qr1AmS7wsNV00UL3nFo8PxJnClA5zzD5FRJ2g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kho: pre-kho_populate() rejections leave incoming state as
  none
- [Low] kho: kobject leak in kho_sysfs_init() when CONFIG_SYSFS is
  disabled
--

commit 5d6bc32c4e5aca15d13152b854ba3d1491e70140
Author: Chris Down <chris@chrisdown.name>

kho: expose handover status in sysfs

This commit adds /sys/kernel/kho/incoming/state to expose whether an
incoming KHO handover was absent ("none"), accepted and revived
("revived"), or rejected ("failed").

> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 22e4d11052cc3..064ad54c8e919 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c

[ ... ]

> @@ -2058,6 +2068,12 @@ void __init kho_populate(phys_addr_t fdt_phys, u64=
 fdt_len,
>  	bool populated =3D false;
>  	int err;
> =20
> +	/*
> +	 * A handover was passed, so report it as failed until
> +	 * kho_memory_init() has reserved the preserved memory.
> +	 */
> +	kho_in.state =3D KHO_INCOMING_FAILED;
> +
>  	/* Validate the input FDT */
>  	fdt =3D early_memremap(fdt_phys, fdt_len);

[Severity: Medium]
Can /sys/kernel/kho/incoming/state still report "none" when a handover is
rejected before kho_populate() is called?

On DT systems, early_init_dt_check_kho() in drivers/of/fdt.c returns early
if "linux,kho-fdt" is present but "linux,kho-bootmem" is missing or
invalid, such as on a cross-version kexec from a kernel before commit
8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") that passes
"linux,kho-scratch" instead.  On x86, add_kho() in
arch/x86/kernel/setup.c similarly returns without calling kho_populate()
if early_memremap() fails on a SETUP_KEXEC_KHO entry.

In both cases kho_in.state stays KHO_INCOMING_NONE, making a rejected
handover indistinguishable from a cold boot.

[ ... ]

> diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
> new file mode 100644
> index 0000000000000..8b9a70f171af1
> --- /dev/null
> +++ b/kernel/liveupdate/kho_sysfs.c

[ ... ]

> +static int __init kho_sysfs_init(void)
> +{
> +	struct kobject *kho_kobj;
> +	int err;
> +
> +	kho_kobj =3D kobject_create_and_add("kho", kernel_kobj);
> +	if (!kho_kobj)
> +		return -ENOMEM;
> +
> +	err =3D sysfs_create_group(kho_kobj, &incoming_group);
> +	if (err)
> +		kobject_put(kho_kobj);
> +
> +	return err;
> +}
> +late_initcall(kho_sysfs_init);

[Severity: Low]
Does kho_sysfs_init() leak kho_kobj when CONFIG_SYSFS is disabled?

KEXEC_HANDOVER does not depend on or select SYSFS, and
kernel/liveupdate/Makefile builds kho_sysfs.o unconditionally via kho-y.
With CONFIG_SYSFS=3Dn, sysfs_create_dir_ns() and sysfs_create_group() are
stubs returning 0 without retaining a pointer to kho_kobj, so the
allocated kobject becomes unreachable when kho_sysfs_init() returns.

Building kho_sysfs.o via kho-$(CONFIG_SYSFS) in kernel/liveupdate/Makefile
would avoid the leak and the unused sysfs code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797802756.gi=
t.chris@chrisdown.name?part=3D5

