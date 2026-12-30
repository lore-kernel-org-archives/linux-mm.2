Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BB8C606A690
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD5CwhXE
Received: by kanga.kvack.org (Postfix)
	id 614856B05B6; Wed, 30 Dec 2026 03:03:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5EC116B05B7; Wed, 30 Dec 2026 03:03:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 501896B05B8; Wed, 30 Dec 2026 03:03:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 32B0F6B05B6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:03:03 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B59E9140AE4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:03:02 +0000 (UTC)
X-FDA: 85599908604.09.A82E296
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0D214120014
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:03:00 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mD5CwhXE;
	spf=pass (imf29.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798617781;
	b=HW2kbbrZqpvwqoaWWA/nnCf4bUyUnoF/bOdbWKrZomgizy+35hO3sJa+vQ5KX+Th+5tFFe
	Cks0KqgUDuUrpdn7a+cjRYuRgSEi6gerQg66DEEqT14yxVGKfN27vFrzhCj88pcZgTIH3H
	cz8JAjueW2nmc69TU1mA5S/AW7VKUpE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798617781;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dPm1/7/6WDOhayfUObZewtdb7oUBEZZqv4q7jmkLK3Q=;
	b=kgqu8WryLBh+QIfGdADBJctVwKb4EnAHPonlJT6t/wF7OCbW4uqV7AG7lXkpHs7PWVMeVo
	UYBQ07wMYrrrFgkCmICqDpKAMJdmTrT1vnReVfnowbvyOs3iQp+t+z3qoTrbDCiwu8gt7t
	Ljqw91xB46BeRqy83VjqhcWzpZ0hXm8=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mD5CwhXE;
	spf=pass (imf29.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4884A40416;
	Wed, 30 Dec 2026 08:03:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF6A1F008B5;
	Wed, 30 Dec 2026 08:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617780;
	bh=dPm1/7/6WDOhayfUObZewtdb7oUBEZZqv4q7jmkLK3Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mD5CwhXEKFjRrwlQAi25qooPKm4E73rBkMMgyDQ8NYXwxHJqkRupU75qXttG5iU3u
	 Zlsc9JnXKmREXCmcka2uECBa7IoEo93wsAYs6ZZO1QHhPvYP0eBVWX7EcCoOB3vFqJ
	 ZcjedTyVBfUjW9C7eR2a7MogdHF5BdVYMRAhfcXsjeRBzbkgV23hskz4wsZsu0ok4+
	 2X+X9aRwkiCWTgPxfie5gSPwloMELoHTMH7h1RnO/Vdf3eM0XN8c2uCW0dAjd1EQQm
	 jEGvK89FBoL9nsVhKSow1GiOJfU9sk+wK8DnsmC3V8IDYsiid70urpwVcCGU/lnO9e
	 nA9itaA/EyEIA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 3/7] x86/boot: skip huge page arguments without a
 value
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de, 
 dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com, 
 pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <20261224202839.438231-4-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-4-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.15821874751270080741.b4-review@b4>
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: 5hsoyd5yuox8snze1td5iy7w5pzzmt8e
X-Rspam-User:
X-Rspamd-Queue-Id: 0D214120014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798617780-156145
X-HE-Meta: U2FsdGVkX1/WfPwuNrkM5ktTzX10EB2l/G+OZfxNCrISsIFKjaXTT8Me3TfRz90knB1wQdBpVRu8MA9xiQJiuGLFP60ptCwGzaFLtCciaoegXm/xTQxr47azNUWKYrezmfGuq4q4R136uzpmVG72yJiV+ZZP17H93xV7yU0C4cCrnqejWFxQPo7RuhCNT6992Agjg25Um3HH0WElv3T+ogMIVZZVxs/y+KFoZhOJNBZl9Jvo2fDcy6+rjgb9Ofk96qheUT3dkeZjhXLw1ds/KgeJcrg4EPWTbxRth1efYn8SPh3fAWs6Oi/JdZXh3cTIv8SG64sHISf3B/enqMU/pXGyd3j5ERm3oI2Fvx2xLvzngry/BCppKNgqK3FmnPugrVEWNOqUS1myxQum3EiTNVdxAZNr7CVzTh8kRDcpNBrzovLPjfUE1gv17vKasbqW3qCxQXPNwlLGYdS2DCumo9+Y3ou2AXMRmqcIA8ppeND6KL/lA2vnIhT34KH2LeBFhK1tDhYz8oYbFe5TWFce+gi1MSX8+J4rZ61dykWGkG2pdRyhwVyK0ynho+xKrr++vqjS44f/Pi001O7y423HU7lVayEH4uubxO5xLSxGaribrSOTeTOdHqHTrYCxPcbRCpb8toelcdiYttOoMPr/PNeXUYBgtBuBCfcT7DGY83Z24KkLqreu7ZhVwR7TgSRZYxAN3onmmofNgz9yG3dpenXhX6r94vF+mbK1CWTrmup6QvbDWT5bj9U9hBrUoBpKpNIh39JTNaVK4QY1MtvyAxXd2dP191yj3ZiSCovMfoGc2zZie8F9tUv5diD8iO9EPCPJWCIczbchgP2DEbTq4i0dUpiklYuF7sVBiSjgaHU20EMqzrjVPzTkWF8jiaLxcuKFU3IdACEgqq5RZsnlz5wFGNLKt72EdjtiWKpxrVTMRe7xidsgYApTvbx8HbBPeSE39vKF0GPXiAM4/G1
 DcTkxcPI
 yhPk/bYGYEkaWLia+maQWf9TBRwrqLymq22Sg73p3KzGjmuiC8sXEwuzSBR/K77FrLjGVGb+nKGK6KRyc7tptrAjnwrgdJs9AZoPGORl/CT747TGi9XU3e6+bYdbE1v0lh7QCS6aEfnG4sA0FMrKK8F17Ru1TkLljAm1H0dSW+EFoG7Nrf55wt6hGHVqRsMKIuLMfiBc8VIa+ogUp1mHCpZDgTPJp5eGmCKimnjXa5gNbWTTlTRPr2cLQgv332Qbwy7JN6M9bH59iHJygeS+OD+lDamzgMAeIz1HnBQsYvQkxVBFOU6TrjYy6zU7E9fmzJtO/B8J8l6CvrVMaVA/4p9mDkWjmf9JHN8NlN+/jaOKG8sq2kNemADFtfNXqDG/qLToCGkzmgKy1tEKG/S64wq1Nb5oSqfpWeZTBrU7wnfFPCQxAR8ULLsVjTG52HXj34SW5te28zhn2OUoxZIYBNgX3uQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

> A bare hugepagesz or a bare hugepages after hugepagesz=1G causes a
> NULL pointer dereference in the x86-64 decompressor when KASLR is enabled.
> 
> Without an '=' sign, next_arg() sets val to NULL. parse_gb_huge_pages()
> passes it to memparse() or boot_kstrtoul(). Since the decompressor can
> identity-map address zero, the parser may read unrelated memory as the
> option value instead of faulting.
> 
> Skip these options as the kernel does and continue scanning for memory
> limits.
> 
> Fixes: 747ff6265db4 ("x86/boot/KASLR: Skip specified number of 1GB huge pages when doing physical randomization (KASLR)")
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  arch/x86/boot/compressed/kaslr.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

I believe this should go via the tip tree, it has nothing to do with
KHO/liveupdate.

-- 
Sincerely yours,
Mike.


