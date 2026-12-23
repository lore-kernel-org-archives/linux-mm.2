Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B9C0606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AR6kx9Ze
Received: by kanga.kvack.org (Postfix)
	id C65016B05B0; Tue, 22 Dec 2026 22:21:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C16B36B05B2; Tue, 22 Dec 2026 22:21:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B04ED6B05B4; Tue, 22 Dec 2026 22:21:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6EB8C6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:21:55 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B20F280568
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:54 +0000 (UTC)
X-FDA: 85573798548.26.581FAA9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 15F6140003
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:21:52 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AR6kx9Ze;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996113;
	b=mcg81xe1vaD6kb4hU3PawKO7KOAXN6GG3ywSn2Gsvzqd3mNIy9LmQBuWyFVjq7aTnVkr7M
	0qUDfBZ/2bx0DhhFwF0YPbV/GoyW6BmfEAnlDZ7p/DK9qM43yPG7AZD8oCkYMS7jDRuNaP
	w+rsmnYj/yvYnxDnYGB0Kyu8OUeFGRI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996113;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lOvk0uHIDF9QV7E1jhQl+8urNUELOGa62CUniww+6zI=;
	b=2foDfCit0FDM9hrQikjh27Y1/KobjWikYtDy9+53QwYD4k1utXJZRGKgv6fgSQPMCex41P
	9/yu3wwF/ocRG6RsmdHpAWmXZtw6e+kI86x9NX+tCd127SQAgQ1HwcwGaY98iKAk6DCQOd
	u7jOIUopjnzMMLIFxfiNTNCjC7N5fBs=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AR6kx9Ze;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 04F7D42451;
	Wed, 23 Dec 2026 03:21:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F0EC1F000D9;
	Wed, 23 Dec 2026 03:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996111;
	bh=lOvk0uHIDF9QV7E1jhQl+8urNUELOGa62CUniww+6zI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AR6kx9ZeoBTBJGtzvGomhBujtRdTTRssQ7OJ06muuHhDiXyp7KcnZCkmlP7ry6hUD
	 Dyz5r3X6rAfpFZflgAvpvaImO7WHZddekDT2dMQcz1OjuWoxDEt06mOBmxT9f5+F5s
	 DovM4Bj40gg80ykfEtslVUh3VhRVYTJ59jNilGSGumxVva3yoBrBDj7z6oyIMYSD7W
	 GkOeytC5pLelZg+uySiHja4phCgHmt6oP48jVGAk63XPJxon0auOHMfdTPWeRrWLIZ
	 paf+HYl4o0GHrUOlUnOOn9IjMrE28HDOJ5KaHBm4sBKJaEhH5Fx2OENtogrIMcYXCn
	 zNkt0k3XAu5GQ==
Message-ID: <sashiko-outbox-285340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/45] tools/testing: build maple-shim and tests for the
 host's word size
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Lorenzo Stoakes" <ljs@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "David Hildenbrand" <david@kernel.org>
In-Reply-To: <20261222031645.121343-3-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-3-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:51 +0000
X-Stat-Signature: 85yw377wgjpo5txh6dy549siwkinxn4u
X-Rspam-User:
X-Rspamd-Queue-Id: 15F6140003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797996112-463958
X-HE-Meta: U2FsdGVkX1+eU5bxwQcfyVU+3eoTkIur2m701wpFmvgLXaLHFma32L8+iyJm95F3BfGJgoqaQJYP+7VQCfC7l78dIGVXueap3mwpMDxf5BXX+KU7A5M7krSgulh1f6qrT3Q5oLNie62+z9I60n19TZjhCpBibWrJ+HCHdObmHCtQ7kyJFqotRYB2R5GxfvTWYe7OsbiLXiBu4XWKIuZehBerF9gGSoZO3b+Ca337/Fy0oIlLahI8hNSTV/BWmbUUGAzoCHSVuhNaJPph1+lqQoHay8imIAmJlO1+eMk7/jT0NwgiA2Jwia/l+zUuIYAdbE5eks0NSnsRyLkQSH/+D6T5g3doYoExlDOqf6r7p+JDshxyVOkmBfxdxv+FXsY4EAh2XB+waWu1aVe54YfaktIzPgb0t+ziHdq17YrfNDm9QSeOdxCfjovNBZ2usMRQJfsQCaqeaiD4y8uAjgxU4tL49AMvBvodWF6TqA6eMTPwvIfknOVpwROE8rcMjhzUWh/Q70x/ISzuuA4kZrHdzkWCePOT3T8/EWZHS2jc6d8sp6BwPRXNysgh3Lgua7UGjueQQ3rsuT3B3g+DmPYF8I8ALdW+DjG83K0IxYypWSIzAPvX5admxUxFpbs/t6cR20DaexuIaBIwiSw1fABlSduR0cwB87cgjkSDfP9BMxDyXBcYA3QI/YkrDCUKMbG6o5qColsS4PWEeX80s7yqurICVil5ijjqLB6M4V7TA8M3JEluanHxC+PmVCWUw6/jgTVRsI5d3xeFgyLlqPSg2CeL6R2N6XwpkCIgJINBumR6P8o7QILm3eQYq/HmKI73diViVab+ZcEiG2Rmd7rntjMnzYr6FtoOw23jxdPmBR9V6oect3nj8xc6M7HNy7AobIq3b2FH2372EKZgGAfBZZqsg1WtBqWTQonY599aOHOvxmrAVQEraOLzfm4cWD1AYQ/Rzyh1dvRTo9xVxJV
 6WGwWA7B
 YOG4+9LBkHh+f+3FVc4ZKawlbN36sZTMQzV3XwiiNrpJJQfj70FPGuez/5rtP/u+d2+P0QqJhZd2rtzGgvZxV282cEQ35WFg8pZ7BSFypkRPBq9RiNXAl+2wpCno/1cdtn/TRHZW16XTNWL6QLq4C+5RZnJDjEQcUz5g6myh1AppQFg5ziRCe/J7YAItP0ZBTBY7Hk61SESyeSW7TCqasbhXaetdyQt2AKqFvWqa13e7A8MR5aV+4u+KZS4sM+Ce5WHsn5dbGcwClor4d2jO/aCvbKjaVMoAk6cSH6g3iknJsD/6NuVYuglw3ImpT1tGM1ntADYmBqb4rfJllfcSqxG5xdTNAylZyoRYYynqg6TZyhVyIvYJhc3UE/8BZKoFq59e1Y0LwRppRNf1ON2nP1E7ycvoeCTS9dopLCcKtNJKUIM2wnRbO9DAtX6FNKKMkcGO8NQqq5Ieo8hebPEBaYn1eYWjyiq32oqr6uGLdNPENeLd7RogAUirdQvjKHEe/FFDFTk4pI6qwU6i73ZLs7YIFT3rChbR1wBrAGff9D2YdKqz/HYSCWKOPOeuDZrJrW1URYCOmN2NzSaW9cLptz48/Lz3gz8mx8ii7sLGxMSJDzHOLd4y4VodDqBSNFBdaIVw59OO/oue5bboTowjw7SoEDfoZZkRWeShpF/JvBdSNLrhQrgg09Q7j3IfhzZSJ/+PWSq85PSyU/VdL25VgDCRanWtGgFrOK5JJRJY+gNn4OcI/r4UJRI83VPlP6CnBCs2PosNZtFnjY/ms5fS6G2BQoQi6Z4PQDzIosLtGztQDGNXuXbLEketq3g2hbNmBg2LUvX76GFqQCXno63rCk7vpXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tools/testing: missing Fixes trailer for maple-shim word-size
  bug fix
--

commit 07451435beb771c5cf5788a19122b4fc0ee4bfec
Author: Liam R. Howlett (Google) <liam@infradead.org>

> tools/testing: build maple-shim and tests for the host's word size
>
> maple-shim includes lib/maple_tree.c, which needs bit-length.h set to
> create the right size nodes.  Without including bit-length.h, the 32bit
> nodes will use 8 byte pointers and cause the nodes to be 512B, which
> will disagree with objects that do include the generated header.
>
> Include generated/bit-length.h in maple-shared.h and share the
> maple-shim.o rule in shared.mk so both tools/testing/vma and
> tools/testing/rbtree build with the host word size and depend on the
> generated headers.
>
> Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>

[Severity: Low]
This fixes a bug introduced when maple-shared.h and the shared build
rules were split out without including generated/bit-length.h or
defining a maple-shim.o rule.  Should this include:

  Fixes: 74579d8dab47 ("tools: separate out shared radix-tree components")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D2

