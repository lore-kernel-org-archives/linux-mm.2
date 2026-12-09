Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C4D7606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLV0CaNo
Received: by kanga.kvack.org (Postfix)
	id 15E8A6B05B5; Tue,  8 Dec 2026 21:52:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 137CF6B05B7; Tue,  8 Dec 2026 21:52:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F193B6B05B8; Tue,  8 Dec 2026 21:52:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 665306B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:52:22 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D7732402B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:16 +0000 (UTC)
X-FDA: 85522920672.27.18F1356
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 441724000A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:52:15 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MLV0CaNo;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796784735;
	b=Fg3vpaxoP98TwzhAmOSMG9QwsGcKhwMrpV9cg8Hi+Y5WTtOjgi/ceZOeer5+RHeW0bNd8w
	FqSPiavXruGc+dFJpFlwh/emKSyoGANkdVO1FNlVDD1wA8zQo47e8QEDr7yI/8VFCeVnuu
	F9CdymZ0XX3ODVXdwjsxFWJyD1/9ZDw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796784735;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VaH9KfD/h95izB7XSgxvpEs7uyRgzWj8JK8+wOOwc1Y=;
	b=oH4gr6lVOnIQLFhOAyTcKvAcGwWKV+k5HKcVr3xCKjVvzvJyByrQiPKD/VzBiJ9N0yCMQd
	fOU9UE8MhNO5GG9rrXfW+/5rBeS1HaErrSIRuSVDphGGZKrjIVJN15fdmluAHr9UN9g8I6
	wMewvYYxmBYAzzJgc9U3LZ7N6j27hjU=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MLV0CaNo;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D2C22618ED;
	Wed,  9 Dec 2026 02:52:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87D3E1F00A13;
	Wed,  9 Dec 2026 02:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784734;
	bh=VaH9KfD/h95izB7XSgxvpEs7uyRgzWj8JK8+wOOwc1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MLV0CaNojHkB3pqsOpN7tLJCwJr0q5nlhNRvujmUqAgMQYhmmTf/AlitJxNLYZY+T
	 yhkM1NmZBsxiVsPliqkEGdQCj+DSjON6s8K6QGMm+VqlIaXo2OduQ15cQsgwTDbrAE
	 i4EFwpq1aLodtlmBHEktC69FGpE/E4xXkCxwPb4XaKcBRBoqlpMi2siU9uap9kJV8e
	 GV9tfoJqxysTsKFtVEqQnWOhwpv5X2njKLmLW2pAR1EK+na1YVRZ4c3n7lxsfuTxKQ
	 6mPKUGHMbxnaBiH01ZHK/PVfPnzx2monzoCM7LEv2fMuQFD9LdQJ20JJCH0Bo+PyC9
	 vE/+TgDRCHYJA==
Message-ID: <sashiko-outbox-257917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 4/8] crash_core: replace for_each_mem_range() with
 for_each_mem_region()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-5-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-5-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:10 +0000
X-Stat-Signature: 49i7k4gj7wcqdretqfrow1q78d1obiif
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 441724000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1796784735-886948
X-HE-Meta: U2FsdGVkX1/wWbH+th60qMtm8NlcsnFILdV9BC3wIfRjkANHme96+ZI2rq1KfKRYoELSxIzjNpYmOCcNvjuikWIaV8amzFABEyeJEXIwAXeMiWYrdy7KW9YyXaQieluqH0aS7xc6db1crb1roMYwJI9EL6VIxgNB7cDxrgJsWPdqnOtrYQVQMiWDCjmBUC32Ha6iMBi/Eg422dkqcTMHvszkAP6BrPKgfroD+ArnNqBwgaSGKm5Mg0mnB7cedkjfkMBSsl71Zo5OcIj4RtFZGrrpoxT5ookkm4CYVOXG8yJbjXMF5MjmoeS30Tvp6HUQLPfshVjC4TwxmJQyCC5xT3Ra7wieEEagIhmoE0vwNtbgJxHR3iFU8I1sM5HLY26N52VetbFqp0lBIzNeP1afY+9YREmnbRdZcbLhQ5j8OwQpNQmu5Vd5Xo7i8VF4id5ldtZhAEzA6B38cheTv6calZYQEser3gZQV4yhvKvPZoKD2F5e+1Tty4bEMq42Kf+zYSj9VxWWkd5TK57QL6EWlSoaeAGdXBUQ+ZzfCGZS/gVqxvOQlrqMaJD40WqX3L50gUf7iC4arOgkudaa+HaGgUjscfOKCqcDPn2Lroc9A1aDkID2zqS7MoVeaEvdFwM7msGd0veqJdI4sSYBtD7NHBWaz1MpKA+cAq4rvcbJNFc1jnnjwibVwWNaNjRyxNUvvbRZ5GKFqLgtxShCyzkSrq2bN03qigLT1GWiJRffbUJHTwONMgdLKI9m6/co5EVTEwADtcxNFORQZjRQtVVh9v1OISKJkqiWaDuoWsQ7pAL6fB797F90j0rXEKZkhRbEQR81wCDm+RKIX4KEFLGfVX9FAMjidaibusuFgzFhy0FvetT6zJJwFSEiMy5/Vq3pVyzGnquEXIvTQan7btn/1dkiV5CK4m5wsraqK4Im0vM3Wzu+3nBxE/dOl7yaaif6Fty3a9Ex2+qKTo8S3p/
 kraToEAW
 wVSvbu+jDcg4NOvLk8j6Qxu8yLLkjP9COG7LSPDBweUp8FeuFD5avbTrl1HGRmJD4zmnEBmv4K6cHc3Foga+Kody4s34PN7iXYJ5oBtYAYMoL0zobQrVtanb8YS0eqgwrNDBgtbJZfK5bwgfqJdqrf90rmdZz/MiGKcRZDVGgee7sag4pnrX0guqv7fAql7QIiXxummJiIODfJKQpkayJlBHjSrIolQRTdXc7thXYBGk18EMzx8urjVVg3drAyMo/LA7GJABXWeG4Wo6C/p8aoKLHGEaIXrtV9l3I8d65t75f3hWD3a1S1dOcd9zsIFKaexL+2lHqtKD7Q2V5tc/7uI0YkWllcMLADlnK0ucWadHpkzm5KDc80pfM20YoINDLCH3pQIUk4iICzIuEjFkf6kWTO5+I+x1rnBJnLinZxDHrZ64aErpmPGNx7q+MQPkrkNSKfT2kYnV9ivcdrbPfzUNvGmawzNqjkvu8lqQHoI983ckPiEtQvit91zHBYu3sPklkoufM7WWd4HfF2lBVmHbPicaKE4k1bArN47Wd/ae5o1iXlCgSw1ZlUqS/VgGPRsCAzPjJ+xeTUw/rfFAizpzxcqn3YfiGjZQA04znfQDEnTAwyrIz8cd9tNJOp9Bs4w1wQILmuGA4JgJOITU9F2bOyLmHs62UKi/XD70RAuTJR1tihKZahLTtd02eqZSS/TKBl+kJIinFVoanY1fN0LPNbpoeg1TT+cIbXKFoGXrbjcNM+OMfWy3/r4PFvzuz56L1IUvNQ9tc58coZrYY8uHN7LNO17ImgSmb3FMV3OBhqmyBfk6Fl8rPNOALza0dahgD1UcfraVCw61+0Wunu+qUWtB9QIpv3QvojumajulaIeKB0au6ImmvDcM+P9DuiHfXkt3zW4ffSSxOVbw0WZIwwrNCfRiFcp7PzapDvsBRN25UPD1HPiNgrZxdKQwtPj6k3NoUzOed7nCJatXs6G7XSyGp
 JbeUsE8D
 8jf1xYGHYnM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] crash_core: for_each_mem_region() races with memremap_pages()
  on arm64
--

commit 77135aa827e198c9d8b990d5e2a0243d1477756a
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: replace for_each_mem_range() with for_each_mem_region()

This commit replaces for_each_mem_range() with for_each_mem_region() in
the weak arch_get_system_nr_ranges() and arch_crash_populate_cmem()
defaults and filters MEMBLOCK_NOMAP regions explicitly through a new
crash_should_skip_region() helper.

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index 43c0bb0ddc8f9..394a0bbcd01e8 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -283,25 +283,34 @@ static struct crash_mem *alloc_cmem(unsigned int nr=
_ranges)
>  }
> =20
>  #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
> +/* Exclude NOMAP regions from the vmcore. */
> +static bool crash_should_skip_region(struct memblock_region *reg)
> +{
> +	return memblock_is_nomap(reg);
> +}
> +
>  unsigned int __weak arch_get_system_nr_ranges(void)
>  {
>  	unsigned int nr_ranges =3D 2 + crashk_cma_cnt; /* crashk_res + crashk_l=
ow_res, +CMA splits */
> -	phys_addr_t start, end;
> -	u64 i;
> +	struct memblock_region *reg;
> =20
> -	for_each_mem_range(i, &start, &end)
> +	for_each_mem_region(reg) {
> +		if (crash_should_skip_region(reg))
> +			continue;
>  		nr_ranges++;
> +	}
>  	return nr_ranges;
>  }
> =20
>  int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
>  {
> -	phys_addr_t start, end;
> -	u64 i;
> +	struct memblock_region *reg;
> =20
> -	for_each_mem_range(i, &start, &end) {
> -		cmem->ranges[cmem->nr_ranges].start =3D start;
> -		cmem->ranges[cmem->nr_ranges].end =3D end - 1;
> +	for_each_mem_region(reg) {
> +		if (crash_should_skip_region(reg))
> +			continue;
> +		cmem->ranges[cmem->nr_ranges].start =3D reg->base;
> +		cmem->ranges[cmem->nr_ranges].end =3D reg->base + reg->size - 1;
>  		cmem->nr_ranges++;
>  	}
>  	return 0;

[Severity: Medium]
Can for_each_mem_region() race with memblock_double_array() here and
dereference a freed memblock.memory.regions array or overflow
cmem->ranges[]?

crash_prepare_headers() holds device_hotplug_lock, not mem_hotplug_lock.
On arm64, pagemap_range() takes only mem_hotplug_begin() and calls
arch_add_memory() -> memblock_clear_nomap() -> memblock_isolate_range(),
which resizes memblock.memory.regions whenever cnt + 2 > max.

CPU0                                CPU1
crash_prepare_headers()
  lock_device_hotplug()
  arch_crash_populate_cmem()
    reg =3D memblock.memory.regions
                                    pagemap_range()
                                      mem_hotplug_begin()
                                      arch_add_memory()
                                        memblock_clear_nomap()
                                          memblock_double_array()
                                            memblock.memory.regions =3D new
                                            kfree(old)
    reg < memblock.memory.regions + cnt  <-- cross-allocation compare
    reg->base                            <-- use-after-free

Unlike index-based for_each_mem_range(), for_each_mem_region() holds a
raw pointer reg into the old array and checks it against the live
memblock.memory.regions + memblock.memory.cnt each iteration.  Writes
through cmem stop the compiler from hoisting memblock.memory.regions.

After the swap, comparing reg against the new allocation either marches
past the old array and overflows cmem->ranges[], or stops early and
truncates the vmcore map.  When the old array was dynamically allocated,
dereferencing reg is also a use-after-free.

Acquiring get_online_mems()/put_online_mems() inside
crash_prepare_headers() (nested inside lock_device_hotplug()) would
serialize against pagemap_range().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D4

