Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECB7F606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ge+lHhvy
Received: by kanga.kvack.org (Postfix)
	id A982B6B00EF; Tue, 22 Dec 2026 22:21:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F46C6B05B2; Tue, 22 Dec 2026 22:21:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90A5B6B05B3; Tue, 22 Dec 2026 22:21:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 602156B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:21:55 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B960F1C4758
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:54 +0000 (UTC)
X-FDA: 85573798548.21.E35F1E1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 2CB211A0002
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:52 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ge+lHhvy;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996112;
	b=K7r7TBQ4RohFsBa/g6vziX9QbdrQpT3DTWJITqFODwGXxWlayJ5v23QfsK4TXcU2BiJYLL
	kDMzhThv+dD96mrHI4Qx//pSDfemkuDVnNclMJGL/N+IWPSoIAG8tSf0MowvQICH4VqAi1
	9HSpGyWB6SVJsnMBLlGCNBT8hUjS/1o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996112;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HAgx3ZzOd8w4Fp073LDjiZlJ/6xBe+loarvlEO2REFk=;
	b=dTaePi0LemaRP90og47vrqXWuWOmJ7+spW441rSyFMAeifrilNbSipsUrqsYGqiqFqoxm6
	GhLdboFDG8j5VW/4uPYtvtyKwf7GfJvkbkrShaLiQfb6fYr3T3G2XahAUzKvVJNwDoBjZa
	AqLLmoeluNPIhnlURvlZw1UVMwDgEMA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ge+lHhvy;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 687746062E;
	Wed, 23 Dec 2026 03:21:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037841F000D9;
	Wed, 23 Dec 2026 03:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996111;
	bh=HAgx3ZzOd8w4Fp073LDjiZlJ/6xBe+loarvlEO2REFk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ge+lHhvyiNSufwJWjfur0rDqUvKSEbgHbUUcgdd57hV9HYdB2Iq1C6rCfqhbPPPfS
	 Tb7/3S1DoR+v5w4OV4rYWeonWZkCpdkjRxwQogbRzNj263/uNp1cUFzggAiPaMK49Z
	 r4zJUvG5hsreVcHbE+uieNqcNeTYX47bgr1CXJkZNRL2sr/F8jmW2AnA5/5EcS75T0
	 OHxyojzSJPnLbpFn/wvGC02XmH8ZQvfyBg2D1ca2slmy+FKsxZY4hW/yQK6cgNOwCu
	 GZEamo9hO4wsaDl+e8baAsEYj6WMRLvGet97wKifdt32ekFeFlTEGOdfluWFX0wRIW
	 gG/cF1Jc+qyqg==
Message-ID: <sashiko-outbox-285339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/45] tools/testing/shared: take the word size from the
 compiler
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261222031645.121343-2-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-2-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:50 +0000
X-Stat-Signature: 7dkcz3s5zih66pk59rupe47q1p4zudqz
X-Rspam-User:
X-Rspamd-Queue-Id: 2CB211A0002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797996112-206536
X-HE-Meta: U2FsdGVkX1/V5Jg12tPjdbiPnPv4WKlFaJWltpJqhvR3mlRV/4n6X0cOJkhAQnMWsiX/MXFbzdpuH/tmeNjDmPsOHqthwiT2jf0bGVDPlQ5kNPmYHc8nF4B/phgvVShmxHZS/3GWghRmliQB7PB7mFivIFhzrc5Db4BKUgizm78ikXZlJBik2sDosO+ihysHLKbhg8gXUVCbbvCegUFSk++xW2EUprVTPPemBktDHqretA5IUCZOrlg1heU0RXCuqRiYoerxpdrq2WHwpvH5aNspSVYICczVBvTH0goBJNaGA1jz9PI1+ElAksKWpcXfMGK2zHT+dKU0j9BFh0IP+87MC080HcIFZivYYG3r9Io4O7TkD48g9w+TKBMIhtQb/fWNiDsI9qDeGvOiO0/tKDSeL4OeZ8ACPo40NVlRCJYHIEWj+iHwqYO7EzUYwhJ68Oq90Fw+vs4TqIb/Ei1gr3h+uxpOdAFMKqRf2VSDcoCiVX6YA0YiTVZNXF19MPlxXzKI0+CSQx7bw8G/LBK5+Y21f2RzBIqREK/UJtX2TElPlKsbfSR8Ny4sNmQRXN4e6zsOEcGpbNZoJ3EmKqKbybJKXvq+tQ+ACi37h0kRc4gbPpBclPUhgLoRKIJgz3322gEzeFsgStlWOUd3YkNoqNxHtIemU8DVsrnuewtu+zep6gdKUGpMDZFlA1CPMkhDeDoZQlZU72eJMtRz71TSxi5WWZhNiZPps2o90emNgA+XOmUZmfd8lWZvUMBEFP2HXfvJR37z6TD0q4R48wTvvbAuNBjhlFhb/5hYlYJnkEjpaXXLaAZhOHcP+dCy9Q/HWwn1nSeJOxtMIE2nJ2Sd+3ykkJ+K7bM4aGKD6kVVlq6NDDNaIeVjgXDz+pagawQtCFqOJ0I/Ua7cUU8eN0IXyV0GGqaODjcgUUm8BR5wmoZbOk6xSyKLI4+jpBVVbDYOSxMLqMdMPmnSHjfAfmf
 U/CGgyc4
 NrHBR86RTJrgRVSQjU0YyhMxdEd4NrrwWLakbm3c9DxJA+7JlKhuwNqW+FJo5pcCkgBhKDow391YPC3KF6okUet0vrl8vWl9qCKXPu9Uj4UuVx/0Bij6mgMvHYUuzgnj4Mn1+BzhcKIyVXpfcjLBTG+GVKf6Tr6xjna6V5BqRu6agtqwA3VkUbCYP4100XDh7d/2XcDjjNi56QOqvh1hmZ2ioYDgli06VKk/RIlpWo5GdbZUHFbReg05qYXFV96xbNUHTOJmeo2YGRwVlQezVprDmKBsSApKe3tED3Ws48Uu2VAX/0SWYEbDfBKSITIYqC1CVX8ipa/WVmvRk3xMFRe5Grnw5HDQqcTo8jT0tVDZTrC0/uGH0AVliGhODxCqUawjbxHBG6H1M2MUOZ3cMExIEPaAfKtXTVLNtnud/4/Nj2qkJTJG78jwvGkldfdTu2Ssp5HU6mXOsHrv57D3ZwDkFQ3BNndDwkTH0xXwbcVwiPBcLM2r2mT8+xELjC+ku/DVKcDmvJKzY9D5zxCpJ8d14jg7zi2MVVXS0BTtszkhVEQA+jJddTZJAlQjTzAVSphV6hU1rvnNkiQ54Wu8QVrmss+gcd1KFtxydxcknzwuFy56VATx627ES3Nhgv4J7JsXXvA7lbawfGsszOUs/e/9XoOvZ+zYfSIkz9/PEEC/dpxIniGoflddolBEjhaa9x3hVxWyf9u6ynjA446gu1CoDub+hgP1YYvmBmobTt6n9STOXAw1p98pSAzP/e8mT35DFtJ1QCO+AssGGIwQgoE1QIVQE5j021XMRHcs9Hw5WaEaPqYkzHPR5+f6SQ7IEaxJdoC1qndkGIeHpCTRqJKVFRg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] tools/testing/shared: parse-time LONG_BIT error breaks make
  clean without CC
- [Low] tools/testing/shared: missing Fixes tag for getconf LONG_BIT
  build failure
--

commit a9732ccac295389865c2f8038faa16ac15a53f3f
Author: Liam R. Howlett (Google) <liam@infradead.org>

> tools/testing/shared: take the word size from the compiler
>
> The harness defines CONFIG_64BIT or CONFIG_32BIT from LONG_BIT, which
> shared.mk reads from getconf when it is not set.  Where getconf is
> missing, the generated header says CONFIG_BIT and nothing selects a word
> size, so a 64-bit build takes the 32-bit slot counts with 8-byte pointers
> and every maple node comes out larger than 256 bytes.  The kernel test
> robot built the vma tests this way.
>
> Ask the compiler instead: __SIZEOF_LONG__ is what the objects are built
> with, and it already follows -m32 for BUILD=3D32.  Stop with an error when
> the word size still cannot be determined.
>
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

[Severity: Low]
This fixes a build failure introduced when getconf LONG_BIT was added for
generated/bit-length.h.  Should this include:

  Fixes: 120b116208a0 ("maple_tree: reorganize testing to restore module te=
sting")

> diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared=
.mk
> index 5bcdf26c8a9d5..4d3c530617856 100644
> --- a/tools/testing/shared/shared.mk
> +++ b/tools/testing/shared/shared.mk
> @@ -34,7 +34,12 @@ LONG_BIT :=3D 32
>  endif
>
>  ifndef LONG_BIT
> -LONG_BIT :=3D $(shell getconf LONG_BIT)
> +LONG_BIT :=3D $(shell $(CC) $(CFLAGS) -dM -E - </dev/null | \
> +		awk '/__SIZEOF_LONG__/ { print $$3 * 8 }')
> +endif
> +
> +ifeq ($(filter 32 64,$(LONG_BIT)),)
> +$(error cannot determine the word size; set LONG_BIT=3D32 or LONG_BIT=3D=
64)
>  endif
>
>  %.o: ../shared/%.c

[Severity: Low]
Does this parse-time $(error ...) break make clean when CC is unavailable?

tools/testing/vma, radix-tree, and rbtree Makefiles include shared.mk
unconditionally.  Running make clean without a default cc (for example,
after building with CC=3Dclang in a container without a cc symlink) now
aborts at parse time instead of removing build artifacts.

LONG_BIT is only used in the generated/bit-length.h recipe.  Deferring
the validation to that recipe would keep make clean working.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D1

