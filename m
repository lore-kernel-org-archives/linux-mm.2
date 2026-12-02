Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5545606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPcoU+qp
Received: by kanga.kvack.org (Postfix)
	id DCEF06B064B; Wed,  2 Dec 2026 12:37:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA6D96B0652; Wed,  2 Dec 2026 12:37:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE2BE6B0658; Wed,  2 Dec 2026 12:37:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ABCE26B064B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:37:49 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 52C2AA7F6C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:37:49 +0000 (UTC)
X-FDA: 85499750658.07.68DE418
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8CB0B10000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:37:47 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IPcoU+qp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796233067;
	b=GKzmzXIUQf3eU12Ea180W0wWJIjmsvo+4Dq97OzuMmajUJzhcjav7ydgtlg+OHNrJJPKcP
	g/fnZgV5b/jf+zu4fn5Ue5srO5va41ZvuxRXoe6a94IRMAdeUcqB89u7FDcSe6smAeyOKs
	kndJm4zTTI94OaRK3jdc1E+UxvKrXpc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796233067;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RSCtqRqPfhNmB1v85SgwvREOMgVBZG6UxkHX/190S3s=;
	b=Wd0A11bmn1dT0J95SZURAh2dhkJSryvbYbSAmFJhT3g6hLz+rgr5zP8zusCkRNbe6e/fS7
	zETuiYHSH3rxlZ+g1yPVpKRwz54w++KUaq1ZFWmpT7tE8Xl5vTQqlAcjG1OxIABarBS/2x
	jKHz1U1IFmFnmLWtYEvwOi6cmPqm53s=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IPcoU+qp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4AE06291A;
	Wed,  2 Dec 2026 17:37:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15AB51F00896;
	Wed,  2 Dec 2026 17:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233066;
	bh=RSCtqRqPfhNmB1v85SgwvREOMgVBZG6UxkHX/190S3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IPcoU+qpN9A/gGjocdoGcn649ueaZGPsB8jBze2lt4BD2WArGpRcd4so/+nl41fWD
	 SVOGFMic3NveIqZRdcjCi9hPi4+4C6QG4wOh0w7ymfp+7IX/EyVFtRzBenCw+W30Fr
	 90/+Lz67Khs2j4T/vuzLmNb7rO42/oQ/eELLO5/hMNiqnP6nrnl8WhMD3Mi7VGN9Lc
	 RccPb8aRvkcIXTxShpR9lYgiwUaEfv9NxLbgvnGdptLK1B31xR7Op1Iayuc6CRuKFS
	 F+X8ylyPhIx+ymCGrFGd89ka6HGAaVs2NShAb8gjXaJQF4ovehfLOYsN7lVB1A0N+p
	 Bb+lsMphmM9pw==
Message-ID: <sashiko-outbox-246347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VWxhZHppc2xhdSBSZXpraSAoU29ueSk=?= <urezki@gmail.com>, linux-mm@kvack.org, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Baoquan He" <baoquan.he@linux.dev>, =?utf-8?b?RGF2aWQgSGlsZGVuYnJh?=
 =?utf-8?b?bmQgKEFybSk=?= <david@kernel.org>
In-Reply-To: <20261201173727.90526-1-urezki@gmail.com>
References: <20261201173727.90526-1-urezki@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:37:45 +0000
X-Stat-Signature: n3gnzm4c4yxthyq4go9q3h1kiegtok9c
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8CB0B10000C
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796233067-961214
X-HE-Meta: U2FsdGVkX1/lE+uF3cO8UG6Bpa9knW4E3kObtIgdXrNTJKU/KGLMpp763KSGo+DAGvuBFnrrWJn03FFS/MaNmQXjuppqJzkbaGhVkM4YIJmz94L4Zkvry8ZnMmR7G2m+Y087WyXUMikg9RV5KtNcsmUgtcZz1/hO1oC57H0gFxG6iv9u1S6NBaoJSPfe3Vu0Bwf1+Z79b8y/gWIF19FQxmn1veFwwG76BD0x0lRRwzKpyPoQGG6eNHURMwGyA+xj1XWsquVSG6JZv2c+y3FncFGJ0ZjTiFQWtD47493GZO05PtqvwxeOR3O1bkj54225GI9fLpCw3LuQu7mLMLft4wJivFarQny9xYnk3j8KTZ6rNij/EalXZx92Cdc0qLwqYko3VCwc9pbXrsx8Ru+aIs72N72iEDtu3N6gEpWrUI1+dz65uOmD8gxZqrY355E1UvTrfZ+AqqtlfQ8MHqehOZPHxvFq9AuTGXEOLAbu/EUHLndQQLWCPECV7PUcMLqVrBlfHe3a0Jzf5tIxmcC8BLeeO6VC+2Z8rFV6iS5eSdfeeymS/ARZuoflkkSeceNAwJWxKNLEMp0ZrKu9huCitXigvxLqyPHeovV6GnefSw3hAFZoCL3EJcS3lwpwcIS2dY0mE63iZYo+qb6ovie9MCGk1CxABFjTUfC9u187hVtXlM5tnqvAkGhdwAedisvPDyClsATPhkgVo8jL4R6pqUynEdZr6Eo4lX/y/HI0fm5cOnd/vYHSDoUuTCW/qDvt3Yyq0pcTLJxyCBWnS1BruaJPS1JUiGdbsM9StHMbYFXn2pojZV3UNMDuxr3ulm4gbI1t6NdD8Z/K5Ks6icE/dR+AsrwzmVv0/7Z9IHz05s3ZAD955IA4QBYYgck+7k8oLmMlqlHN36cF7n98CD2B0jFHdqkRqYeaJEfTzyj+D3ifsOuJbUFS8cojRIYx+noyR9Fp1bWWi8Jjq1xfYjW
 niBio8+5
 d487j6apZj1slj8/2Vwp7Alzky22J7yYgCXM0wSOIBY5aBzlb30lGBh1uVcQrEC6HwkvLASS2HtFS4lJpdJ/mJ6d480kAJh3bDMR4xZv5Qht26MbjmFnyZAauyqQ5mO9O8NniSyKp5QRqckKEBVVSTCFG4sD60uAgbjz+4L/hnpyam+B+BjVBrfacK8SCZubiMPWkujhV5Sj9mLXy+hwtSb1ORIBVpoVtQhL4s1bf3YrKAYi+ceXSKPZ5okmEGwhl5KCbARvLBcujYzzjuurIrUPlY889mZdQhYVltBdaQi4FQeppKObmKKMGQiIZxGC8rBG/DyEdWnbP80yB9MIiYNot7W1J6pyKqibURbX4w8krg0/218tbZb1Iad/ckZDtHaxqIDhw3et3UqD10iHN04DASBZ5GZd08Ia6p/cjLF3XCorVPmT2brTq8yhqylAZ2e/9EjVj2YtoHhSXwx9GVSJ4iPg1CBdK8HlM1MbQ+CvLZ7hx9JbAMXrs9mbp1LfQnQ1wDA0IXZb13jE8QNr0REq9rFxIw2Qq6PVXAtNIRmHkq9R7eNSj6wKZHbYGCP+JaKH0eauXxKc3Ugx8Kzj1RvQMXD6yKxjBp76A/CDN3G9dWR669O/jtdA6F0+ducHesyr9JfFnVkPPNipXFzzJy1H6k0Fjwl8J1oEhgJjDOZ3gt/G03DEyDfELPKqC9VFyAK57WSJmlz02+lg+shCJtusXff56PRMcXIegwvEPuL6waKIyMiByTU8UCFiKAUom5zV9lYMUpY06cQzfE6ghh/LCSnTtiwxuIIcPqA80VAWIDqyvJrp6bIGbIoR8SNMjRywE4kdlZLMVCeBhftrSBTkeGo5THl820MI1VAkqlUoNo6ffTc3zEt1xq2KrcPnwFLAH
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
- [Medium] mm/vmalloc: WARN_ON_ONCE in __get_vm_area_node() on atomic
  kvmalloc()
--

commit b5a4024f17bff0a7c18243c940b773dd42c4d2f1
Author: Uladzislau Rezki (Sony) <urezki@gmail.com>

mm/vmalloc: Bail out if in softirq context

This commit replaces the BUG_ON(in_nmi() || in_hardirq()) check in
__get_vm_area_node() with a WARN_ON_ONCE() check that also rejects softirq
and BH-disabled contexts and returns NULL.

> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index a4c22c569b1de..fe5bdb4fde52b 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long=
 size,
>  	struct vm_struct *area;
>  	unsigned long requested_size =3D size;
> =20
> -	BUG_ON(in_nmi() || in_hardirq());
> +	/*
> +	 * Reject interrupt contexts, including BH-disabled task context.
> +	 */
> +	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
> +		return NULL;

[Severity: Medium]
Can this trigger a WARN_ON_ONCE() splat on valid atomic kvmalloc() calls in
softirq or BH-disabled context?

Since commit c6307674ed82 ("mm: kvmalloc: add non-blocking support for
vmalloc"), __kvmalloc_node_noprof() falls back to
__vmalloc_node_range_noprof() whenever a multi-page __do_kmalloc_node()
attempt fails, even for GFP_ATOMIC callers:

mm/slub.c:__kvmalloc_node_noprof() {
    ...
	ret =3D __do_kmalloc_node(size, kmalloc_gfp_adjust(flags, size), node,
				_RET_IP_);
	if (ret || size <=3D PAGE_SIZE)
		return ret;
    ...
	return __vmalloc_node_range_noprof(size, align, VMALLOC_START, VMALLOC_END,
			flags, PAGE_KERNEL, allow_block ? VM_ALLOW_HUGE_VMAP:0,
			node, __builtin_return_address(0));
}

Callers such as br_fdb_add_local() (holding spin_lock_bh(&br->hash_lock))
and br_fdb_update() (in softirq) call rhashtable_lookup_insert_fast() ->
rhashtable_insert_rehash() -> bucket_table_alloc() with GFP_ATOMIC |
__GFP_NOWARN, expecting kvmalloc() to return NULL silently on failure so
bucket_table_alloc() can fall back to nested_bucket_table_alloc().  When the
initial kmalloc attempt fails, falling through to __get_vm_area_node() hits
this WARN_ON_ONCE() (and crashes systems with panic_on_warn enabled, such as
syzbot, on the same BH-disabled path that commit 04aa71da5f35 ("mm/vmalloc:
do not trigger BUG() on BH disabled context") addressed).  If an atomic
caller does not pass __GFP_NOWARN, __vmalloc_node_range_noprof() also emits
a warn_alloc() splat when __get_vm_area_node() returns NULL because
kmalloc_gfp_adjust() only applies __GFP_NOWARN to __do_kmalloc_node().

Should __kvmalloc_node_noprof() avoid the vmalloc fallback when
in_interrupt() is true?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201173727.9052=
6-1-urezki@gmail.com?part=3D1

