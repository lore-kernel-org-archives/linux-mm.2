Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82A63606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNQGhy/L
Received: by kanga.kvack.org (Postfix)
	id A86EC6B05BA; Thu, 17 Dec 2026 08:32:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A31506B05BB; Thu, 17 Dec 2026 08:32:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96D8E6B05BC; Thu, 17 Dec 2026 08:32:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 79EFF6B05BA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:32:30 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EBFF4802C5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:32:29 +0000 (UTC)
X-FDA: 85553564418.03.33F6723
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 466D940014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:32:28 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KNQGhy/L";
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797514348;
	b=inTKxusk1Gun1BCpEWYss7yKMM3XSfmlWER3EN9D9Bx4U3AVoJM3YHSH8zxZacXH5V40yA
	cF9UijHiZPScW8lj0UuYxr0FTYY/ONjRoHC22c+UG32FWe7ZHandl+WEI2u55Y8iv8yw2n
	0fXZWeDapYUX+ksnALdGFBIOTAAnkgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797514348;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cozcPeIzHDVu1yn75XBTMgezAxPg88t39jnUch75yoE=;
	b=ax81sy7Tf75ROs+1ZB1GGWFGik0k6KHujLRpWIW9WmXCvKQlwRk1sjeaJVz5h6nzJ5LedG
	9737BXJKRXbUbxIW2zgh/Tj7mMNNsZ9DyNSNp+lHEMFF/ne3QWFq1SYaCybHdNnmUxUhCL
	66cYbNyCC6LRkgklMFGWZbKz60s17I4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="KNQGhy/L";
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B4B3461141;
	Thu, 17 Dec 2026 13:32:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44F671F01564;
	Thu, 17 Dec 2026 13:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514347;
	bh=cozcPeIzHDVu1yn75XBTMgezAxPg88t39jnUch75yoE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KNQGhy/L2rYEnD3ouDYghHaqMtO7LFTMJnSoTmnwlCIGG8qOj5NlH5GaNVb3ei8hh
	 vOJAykMYp6uHbty/ZdGPZoMUsU5C856JFaY4tlqsIkQkfndeCB8nQkGzc/rKMe/jv/
	 GpRL3bjBIWK5wtW1mtNzhuSapji3QEkXoL2hInCg3Y5RGwOR1nVWWzaSlDqCr3wfAT
	 t5r2+uz5TmnsVcgWoKr1NvmtGzSTYFP1QwNcKNZoRWnpMb3iY0ensCAZjnmauCDcHL
	 q61RBHoeKqSLHzVsH4j8eyaUQAl7uzxvS1uVuXwLb/qAqbDLGaTc7OS+SDgHjgWmoU
	 jMivTaaZ+VY8g==
Message-ID: <sashiko-outbox-275367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] selftests/mm: adjust kmemleak verbose dedup test
 to match expected output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>, "Catalin Marinas" <catalin.marinas@arm.com>
Cc: "Breno Leitao" <leitao@debian.org>, linux-mm@kvack.org
In-Reply-To: <20261216133148.213897-2-dmantipov@yandex.ru>
References: <20261216133148.213897-1-dmantipov@yandex.ru>
 <20261216133148.213897-2-dmantipov@yandex.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:32:26 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 466D940014
X-Stat-Signature: ch6s79m4t59cdrc455nuos96u6q4i7om
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797514348-749555
X-HE-Meta: U2FsdGVkX18+fCvDwkwtCJqymu24HN8upgXU9WxUEYxHK+5Ny/FepdR8yNsZoBrUOA16nC028fmvZeMLDqwVF11CV/q7uYs2tVMfMts0KIhWgGZojnrzepcfvMvRu+P9LkPdk5WhcEEfTnJGAb2Xh46Sw+UhDdzgh++UOTX6hn9EULGyT2rZLpovREtSkJSSZY6Lt4K7O/ZqlQFCpHwYGSckZBMSRkFcTeozOv2FGseC8bSLZSYVB3OtcBoRAv9KrU0UG0YRRBO22ldLy1fDVUber7GT9lKW71ce29ipS//WZVZ6nM5PGHuMX0R002iXgeep8+1+I9+DSKGFnrev4NLQulY9YvZ4uh9AX9OrUYloe168zOPkjuNS5eNpel3ZjWZLOQQazp0vySWIb7gUy2+9VA4QUs9t48m/25naQctoF6Hw5bGq66ocJqd+KACdp+XUU8kt4/MonaTrwxuWP9tmaHOFYrdxHOMfG9krSVaarY9pAKltbTQ5NE5KSrgiZfxV/bSQGHxxk3aEsACiq/06emwqWuHLR4o6XWlewlzoDnAPMHGCqos232tNNBVnuS4VC/6x7v+UAkd0OTMttNLBOw0O5zwfWH/yKNihW4sSk9rW+VfpmRpkyz6LfeOOGLjhBIbiiSGMYz73RbtMSU3kOawd1WT+O5IgPn4TTS+RQsQRoaj0Xds3OtgWnbx1208l/ZlfZllIBP2Dn2PZe9u02lgqs6h+E3tpq1XRtCTmfF4dCvRu+if+MGxTybJ0eKXJdvcs/cD8ns9mRWYZzaVh+GqLjBRtkyn7HiUPD50BxVhBSo3gFJ6cFAGgdw44xhv+Wp+CZWeO37bRzfW0HVeTdUelBQ4rLS92rBKzpzKfAEXiy+eIEtTK+g0XPmntnV0B586+eEnVi8YN7jprnwUkBY+y0iE6gjAv8x8WQ6vdMHTclcyCcE9KjrUfS7pzgEflDuiIj/DxlIUVi8H
 z1218K+P
 0tgB25AZgLzd3lGmGyGJvjlQgw4UexkSeP21+5+2cL1fEbhoDJCqkVJNyZop13c/OMfaRiM3uw4jziWxHTqC+6YX8a4I/+QfeQLJ5aZ68U+1cRUWy98NGeGnhp+iUTBEfNvnHZj2OZ5Si9LKCl0UrpBrKwGEIW5AEUDdJqA+2Ck2uI22FQubeCGf86QibftCGKRooPcqstRknwpQlfFft8EsJtYGA//ZmSRaQXOzkNICdOIjBV+5ym97KcTnwfnLPQAn8RDip4EMSdMSYyjGHVvV+hzrRzDmgnBA+JIIqv1wmZAx8r86/Ds4JCA+TxthZg6KW+ZwTeEx8J3+8bR3YpwlBQBwbkaIHKGx+yC7t8iv6RneXNKQUIW1o1/YqRu6e/wYzlfMhWPP2wVn9PedNl1CFvnBjflURFnARf7W264cT9EowlO4M3lJAXGfdWUOYaWZB4SeD0FotVqGynu/4kEgbMFboC5ztQkM4g9QrLBzKfGoIHXk3tgofiIBTaI7cU9yqjD6M8v9hHrf4O+pDELbc+FetJW+12LXEAkeZ4zySN+9pj21dUyf4Nm1zUdFJaxff+r/2tk/nu33nKAIU9DUtsin4aMFWCoqATZG5tmhPs2lBnfGQ4EMKCBMaD4Kt4Xb7tZrIEQ9ci+CGjl0s3x6e4vP1Y4BR/TNpMw+5K1LYVDO7mLcvA7cO6FUhaI6/2dQIJc3jg84Fus8e2q4lraarL93Z1l+OtsXrJihI8B2HE8Ru2aAa+tDmksWUA7XvdNN+VopilVmgZO0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/mm: splitting kmemleak test update breaks
  bisectability
--

commit a03eb03d736121e09f8ed56f35541526fadee754
Author: Dmitry Antipov <dmantipov@yandex.ru>

selftests/mm: adjust kmemleak verbose dedup test to match expected output

This commit updates the kmemleak verbose dedup selftest to match the
pluralized scan-summary and dedup-summary messages.

> diff --git a/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh b/tools/te=
sting/selftests/mm/ksft_kmemleak_dedup.sh
> index d019502444901..a7d9f4d3ef43b 100755
> --- a/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh
> +++ b/tools/testing/selftests/mm/ksft_kmemleak_dedup.sh
> @@ -174,7 +174,7 @@ violations=3D$(echo "$log" | awk '
>  		delete seen
>  	}
>  	# Scan boundary: the per-scan summary line.
> -	/kmemleak: [0-9]+ new suspected memory leaks/ {
> +	/kmemleak: [0-9]+ new suspected memory leaks?/ {
>  		flush_block()
>  		check_and_reset()
>  		next
> @@ -213,7 +213,7 @@ fi
> =20
>  # Count the dedup summary lines so the report distinguishes "dedup
>  # actually fired" from "no same-backtrace leaks turned up to dedup".
> -dedup_lines=3D$(echo "$log" | grep -c 'more object(s) with the same back=
trace')
> +dedup_lines=3D$(echo "$log" | grep -cE 'more objects? with the same back=
trace')
> =20
>  if [ "$dedup_lines" -gt 0 ]; then
>  	pass "no dedup violations across $SCAN_COUNT scans; dedup fired ($dedup=
_lines summary line(s) observed)"

[Severity: Low]
Does splitting this update after commit "mm: kmemleak: pluralize messages
in dedup_flush() and kmemleak_scan()" break bisectability for
ksft_kmemleak_dedup.sh?

At that commit, kmemleak_scan() already emits "1 new suspected memory
leak".  Any single-leak scan then misses the awk scan-boundary match and
merges consecutive scans into seen[], causing a spurious failure if a
later scan reports the same backtrace, while dedup_lines always reads 0.

Additionally, "more objects?" misses the dedup summary count on older
kernels that print "more object(s)".  Folding this into the preceding
commit, or ordering it first with 'more object(\(s\)|s?) with the same
backtrace', keeps bisect working and preserves older-kernel support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216133148.2138=
97-1-dmantipov@yandex.ru?part=3D2

