Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A5D4606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmDTQzNR
Received: by kanga.kvack.org (Postfix)
	id 622E26B00EF; Thu,  3 Dec 2026 05:16:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D2956B05BE; Thu,  3 Dec 2026 05:16:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C16C6B05BF; Thu,  3 Dec 2026 05:16:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1C61C6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:16:10 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9AF40C0659
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:16:09 +0000 (UTC)
X-FDA: 85502266458.20.D9485F9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id E32331C000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:16:07 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cmDTQzNR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292968;
	b=beqxVxZf48NNxw0iZxroFfIjD3xa10DhG0nKJ+DSk3LJt7DLdud/g6Ax/fCm2o/nVgxOs5
	e4sYMj/6cawQPN//gezPFWiYYs7gNMuxOurmEbs9tsWosPdT0uv5tlqC5tTsrOTI+kY3Zh
	7Y/vlf6U21D/CD10PkvCMjOmi94WVOo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292968;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jv6czP0Aj1q3f968acMSQG2oya7xCN/Zgu4f4CgkDHo=;
	b=Ikq0GW0Gtggg5kZDUXtYwtas4uDgoIO5RnXgzX+Npf/s533AdzorH6BE+866oTFkr6V97g
	2f9+yafDYZcJST4pEEpAD12wUUprBQjRc6RBo5xR8OUTKm+eOvWJeTNT+u7J4nPHv9PoBK
	8fpf0NyRIfVoYMCFXcYoMwKeI2x2TBg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cmDTQzNR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CD7DA4148A;
	Thu,  3 Dec 2026 10:16:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66BCA1F00899;
	Thu,  3 Dec 2026 10:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292966;
	bh=jv6czP0Aj1q3f968acMSQG2oya7xCN/Zgu4f4CgkDHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cmDTQzNROjReoxYWuuK8WCMlS93QvTkKksJaiexlDr7IHnLft8fiwroPMFcV+32R5
	 jexUbGWk3apUi6mAlQ4OwSZJLvHmji4n3OpaeSIaKY72VIiY0jZRahfRw884hyZc0x
	 rKaEB6cd01T4PkbvCfvEz2oiiHM/2Ci1hXWhVExNcwECUvBi5hAbOQjsKOn4r99N0N
	 +87ThCjFFOwYHik1+1k+TgFlIpSuYkZ1GmdqVHQDbbxzjkhh+G8CC5bCqPNNm68Rnc
	 3xIqoyx9V8NgJCpDDvXKZMFo51Vl1tXV6+ZWFiyAI3R9QlP82j1276eUKLT6yyLkN8
	 3JVpjD2z2C2tg==
Message-ID: <sashiko-outbox-247546@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 14/23] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261202095446.2029567-15-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-15-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:16:05 +0000
X-Stat-Signature: iojoydq91wmascuxsfo1gq8nng5939uu
X-Rspamd-Queue-Id: E32331C000B
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796292967-57547
X-HE-Meta: U2FsdGVkX18pw6AnAMIaQ7daWY/xuzFbFDw8p5841EZuOWswZ2qr5w41+rAfg7RV+mcNjURhyaMi/tu8JBt6UIaim8eBsn9cbOyA6OaLLAXEMlrNmJcnF6grzywQ+yfcLkeq1kf/k8/edp/5pX4mH0FkkUy6NVIr9mIWYPsJTr2LJruU/fWTVDETMRdYnip9XnCPfSFYoHNT36pXbHY/zdAEX6AnIQO+x6TZIHk8lHpyexwAmd+rbkQO87GkLCqKJaNiSd7RTi7vIMr8Z1HZJA8Y//37fvHUVL/V7zWUtqHa9J1ceXhcFI/JfXnUhf/KfREySKn31IVMXhQEztgf7eA9CjHKm75f7V65sTcgXRsMsBC8Q9ONXms4vps9Pu7cRvhyagb+LDiLe04Bz7reCpJJTRP41XEWDorLPtVwSVa/+QrbLJPZyHsvjGS9dLGzsde0bJHo3p+f+Swjv7ueYFJ5I/16kASLL/DGAI06SdIroAdpx4RsWCj5jyhZ+u6ZKWwEG6PaZdUw9c9F+9Yw8YrhwmuVIUkSHnu6CcL3wpGWqFqp2kDhQ/yLj6kJA96W76p7KxskfcdITe1Bf/kiYB55kUqvSeMdRu+mEmYigvHTla9E0FnfeDhNyAgi8y0VliMv0IZLg2W25hJAzKy+PJpvwLYBK11zKcGZzVe8vXDVNAR8LPUiUT/Kh5yoeOwgT9YWDmt7W6T7ZCcwwP51ca45kUOLWhxCO7IgvIHBEaxZ4KP+2lKJ9fW/ci1frch3pfYwqvZbRqG/NAHqdlZMlMwPFFFxGAWO4Y38l9djrQ0H50VFaX2OX3Nj6DHyRQQciQzzUXS4ot29P89iJ5QppZ6W8RVhm4vcF/FICT90BseS2OIMEHaTdeBAf6ABTNp/3Plyuh4PCNNU469MgN2DJpApBl4sBAcrdIuHIARoc0nWYS5f6jR//FTKwCIYL85AbeoEhFuo2fQZ7Rjs8xz
 HysQiOet
 twkL7gaknlK/1CwNAwLY7/0BHSXivMxZ4Y1KxPhR+xae5F3f1DsmsCFu7ndnM1r6KDFfeK6iL7xk84p3Nx93EuzzwH6XJUIVesmWsJFwOqVawIx5rsYvdirj5BWX8MXJSUc01thmdK5zMjAzNAgWBlmsFpOTlMmiM8BIkwFoyzMO3qlnfCOn6Md5U2O6gDWgaznNUO4r4xaSzTkcMSgBgw11w+5bw6jeHu+ZgG7yFGb3pXCu8QJiSZdHA5utHnhP+7ILkQ4MF5b/h67rPSEBnhgsVa0aH5bsgq6nRyO/yk0X2HdBJhbPYFVzrrSHodKvtk/sqC4P5brDK3YwlpRt3syFXFDp2H7k51BvcdDOsEcEGISPwTMYu4w4LKS8jSo/q5ywPB8hvHOUjiKNhdjVVDBwBK5EJ6gG0U00HRr6fOhlj2ZYlsTn8DSOojSqPRUoWCpWjEc/fh/cgcqoaOHtP6oKvFA8D9PZ0PJdK/XZV7igYaTU4hCNURf5HvzezpuPporMpnuHK0WBDpLI4he1rcFmH16OdnRBd6LYmb2KSkDrLHCl8tgGvuuf7fhDNc++m30vOWU0kxzW9NrU0noqwtqaQX+PUPTSOaO28rEvZ8+HBjJNmyzFmxvHp4oEnDeTCpVIbjeEBmTa4YcCZK8Lw2xQJIaJEk/2a6N9zdVTS39YGwgbSngu6G9rnyVAQ23NsM97TwcYNdGCJdV6aIh4R+eaZOK0KsXA9Ud7Wr2Xu8kp8QahNE/7WI2gm0eVFSw0C4MYFzr2OvSqP1mNQ6webNY6ZlD9enFr6Qq8suhD4V8A1fsfe/mjQsIyBsw/zYgRIaijxHvvaiV3//T8YsP6Vf+zNmfa3nzqNONAG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] irqchip/gic-v3-its: sleepable alloc_cc_shared_node() called in
  atomic context
--

commit 7bc078950f204b97107cefaed10cb60658f98e21
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

irqchip/gic-v3-its: Allocate shared tables using CoCo shared memory allocat=
or

This commit converts GICv3 ITS table and command queue allocations from
alloc_pages_node() and set_memory_decrypted() to alloc_cc_shared_node() and
free_cc_shared().

> diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v=
3-its.c
> index ada5c30af41ea..cc64384109def 100644
> --- a/drivers/irqchip/irq-gic-v3-its.c
> +++ b/drivers/irqchip/irq-gic-v3-its.c

[ ... ]

> @@ -213,47 +212,18 @@ static DEFINE_IDA(its_vpeid_ida);
> =20
>  static gfp_t gfp_flags_quirk;
> =20
> -static struct page *its_alloc_pages_node(int node, gfp_t gfp,
> -					 unsigned int order)
> +static void *its_alloc_node(int node, gfp_t gfp, unsigned int order)
>  {
> -	struct page *page;
> -	int ret =3D 0;
> -
>  	if (node =3D=3D NUMA_NO_NODE)
>  		node =3D numa_mem_id();
> =20
> -	page =3D alloc_pages_node(node, gfp | gfp_flags_quirk, order);
> -
> -	if (!page)
> -		return NULL;
> -
> -	ret =3D set_memory_decrypted((unsigned long)page_address(page),
> -				   1 << order);
> -	/*
> -	 * If set_memory_decrypted() fails then we don't know what state the
> -	 * page is in, so we can't free it. Instead we leak it.
> -	 * set_memory_decrypted() will already have WARNed.
> -	 */
> -	if (ret)
> -		return NULL;
> -
> -	return page;
> -}
> -
> -static struct page *its_alloc_pages(gfp_t gfp, unsigned int order)
> -{
> -	return its_alloc_pages_node(NUMA_NO_NODE, gfp, order);
> +	return alloc_cc_shared_node(node, gfp | gfp_flags_quirk,
> +				    PAGE_SIZE << order);
>  }
> =20
> -static void its_free_pages(void *addr, unsigned int order)
> +static void *its_alloc(gfp_t gfp, unsigned int order)
>  {
> -	/*
> -	 * If the memory cannot be encrypted again then we must leak the pages.
> -	 * set_memory_encrypted() will already have WARNed.
> -	 */
> -	if (set_memory_encrypted((unsigned long)addr, 1 << order))
> -		return;
> -	free_pages((unsigned long)addr, order);
> +	return its_alloc_node(NUMA_NO_NODE, gfp, order);
>  }

[ ... ]

> @@ -3000,12 +2970,12 @@ static int allocate_vpe_l1_table(void)
> =20
>  	pr_debug("np =3D %d, npg =3D %lld, psz =3D %d, epp =3D %d, esz =3D %d\n=
",
>  		 np, npg, psz, epp, esz);
> -	page =3D its_alloc_pages(GFP_ATOMIC | __GFP_ZERO, get_order(np * PAGE_S=
IZE));
> -	if (!page)
> +	table_base =3D its_alloc(GFP_ATOMIC | __GFP_ZERO, get_order(np * PAGE_S=
IZE));
> +	if (!table_base)
>  		return -ENOMEM;

[Severity: High]
Does routing its_alloc(GFP_ATOMIC | __GFP_ZERO, ...) through
alloc_cc_shared_node() call might_sleep() in atomic context?

allocate_vpe_l1_table() is called from the CPUHP_AP_IRQ_GIC_STARTING
hotplug callback (gic_starting_cpu() -> its_cpu_init() ->
its_cpu_init_lpis()) with interrupts and preemption disabled, as noted in
d1bd7e0ba533 ("irqchip/gic-v4.1: Use GFP_ATOMIC flag in
allocate_vpe_l1_table()").  Unlike set_memory_decrypted(), which returned
early without calling might_sleep() when memory encryption was inactive,
alloc_cc_shared_node() unconditionally calls might_sleep() at entry before
checking gfp flags or CC_ATTR_MEM_ENCRYPT.  On GICv4.1 systems with
multiple CommonLPIAff groups where a secondary CPU allocates a new VPE L1
table, this triggers a sleep-in-atomic-context splat even on non-CoCo
systems (and sleeps in atomic context if CC_ATTR_MEM_ENCRYPT is active).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202095446.2029=
567-1-aneesh.kumar@kernel.org?part=3D14

