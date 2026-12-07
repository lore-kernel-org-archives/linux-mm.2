Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 818A5606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLQ3FUth
Received: by kanga.kvack.org (Postfix)
	id 91D436B05F4; Mon,  7 Dec 2026 12:10:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F4EB6B05FE; Mon,  7 Dec 2026 12:10:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 832726B05FF; Mon,  7 Dec 2026 12:10:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1F9736B05F4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:10:46 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A68D7A0A10
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:10:45 +0000 (UTC)
X-FDA: 85517826450.13.301994F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id EB2CE1C001A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:10:43 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VLQ3FUth;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796663444;
	b=cc54bKWFl7cEoH/yOdjMczHsXb74eXof4HzeSUD4sj3mgg+m/+cfew1pMMF0U2+TGXLlum
	FTqve3aGwIfGo6cbqL+betW31KmmvyVumvuOhhCtm2Yj0ZJOYPQTXNxe+rAP4umWsa0hAi
	eYzpnplw1N3gwGm6vqRXjJSsKlnBZiw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796663444;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YVvE6DcSoyWjNn8ykkDBtXQeMT8452+b+1walkwfCVw=;
	b=cSaTD9LcaDPvkxYZnm4YyRXCDi0pFopFSL8fjldN86Gz7i6caDLm4C+Oi8xiwpDtcxKJR8
	7Fmhf//eT6qRDnZfqd+cZndiTF2tafpxMD3TK8qbbr3vRA/5cFYOXsoGitv6cXXA3hQH8/
	7+tK+5MmdZYbwhl5HTBb23Vxd1AOCPM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VLQ3FUth;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D25294138E;
	Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9814D1F00936;
	Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663442;
	bh=YVvE6DcSoyWjNn8ykkDBtXQeMT8452+b+1walkwfCVw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VLQ3FUthvEiWTf5q5p97Y62904E9pVoubqK7I0B5yqcpcUlWzU6bb4ZGhsQatxaVq
	 +BlO9KeNSALEbpHcHrk2cKsFDd1ZK3fANq5uq6mTOIOVWfH4sM8pC4uXbThWq1FI+4
	 WwGx6W7xXlk62Wn3BpP4WzzlAhO4olraBKa8/OMYiGbwShAiJgN5ooWMaEdEJKvkBQ
	 SMRlbcpKftVCP4YpiJXgLvuggRv208dmUPrHdL/sUBbT1fyLzlkGi9Ik/HujGfWokY
	 xcKI7OxIZ/k2eM8Umwvja91KCfhrMop2XBN8HRv8/j7JSkSxY78kT37RF5o6AEFj6r
	 UoUVee5JcZPtw==
Message-ID: <sashiko-outbox-254554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH mm-new v2 2/2] mm/damon/paddr: return pfns covered
 address from damon_pa_phys_addr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "SJ Park" <sj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261207153830.92070-3-sj@kernel.org>
References: <20261207153830.92070-1-sj@kernel.org>
 <20261207153830.92070-3-sj@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:10:42 +0000
X-Stat-Signature: o61crcefjg697ic6bxodurddw8zryoat
X-Rspam-User:
X-Rspamd-Queue-Id: EB2CE1C001A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796663443-284222
X-HE-Meta: U2FsdGVkX1+UALie690azA+gc3k5gJQaaOXfFr4y+yZ4WBe3SWKn7njcOpJPoGqinNcpFrkshX4d7aWxJ/2Dx9h6dJ5a+oeoAyLcGVFeLot66pFZxJCGJE0RRfmZm/a1OOgj+KfUCoNDnS+qh+AsDX+DehZn0sXYrhfm7QsuFuFzytSHA1cW+rTAfHztk+tAvkHEyRBTtJ0yBsXkmTLV9RataXdD3sFEv1yL0gfQVlht4+dMSXObq6YIRWb1PWsdI9ealGWqu4Wri8QnHilfb764YLlriyvuer9MAyYplQLsWvI586Lq05Q5xpcv/sb4gUy2BeoElSnSSnygYvqcpD8hu3I3Nx3PxtpRTef6hrm06gY9AsIJhXD2w8eRe83kDJxSXk3zlzLMfsieXIM6Z7+PHP3BeOg4FRupDFJAQfysxILKg24VdDzTTM8VTybVKtQB3WTGzg3P3oqK8kLxfUMkn5JhR72vXtkW+CRDaCVIo70wBXvNi0AJ3EhvZ8Lmeb3NHK0PUuHu1BTAryAoC1cV/e6ML9ENLdxP/dP2DxnCBjyMGO9uOwBd5WVhUzv/iEClQ6SwrFAHhwaSvHSovTKectMQP3V2CgpRJUxO6x2lYIH6cXdNTbc5C6pChajw/Fy/C30veYnsWcbng7M10pAg5ieKaNb+O2qGaDtCdKi7zeJK/iwTBkc6AVfwMXggfUQbtg9YzbxJ5I9qe+mX7KKQ0EoZXfK7MHhRL2bAQR6o+do8v/IISU3UBYkD1Wr5IDfxiFaKChsayW3sBCV8XfITAg3we3SamNEJZe0jt7hz20qAeyGyrfZee1QWyArGqwDbptq3AiKbk/ZbzXISzp9IzURFQWNJPcho9X9gDbRsE2i4S+VQwMkErfEgCgoVJVqEEkQAruWz4l2oKWHGSeFHAJhfE7w89x2xAp1TJ41AIRxsAmrXi2UPjNfMdF3QnN/w9udAynCTFIY+3SV
 7k1Z8fKC
 LmZsFCW3akZS1SedInZO55rZ0eK5wce9wMibiIcvOIKKPzbZyx3cJwXkg//RRB8cha7iOj6TY2cNvSwVXic2mizCNHJy09SSiOMBxlzyfdkFW/kQrf9PxjV/g1YYjdH0OuGzBfKjdjpoDCcW/XQL0rOk3uzgrlZn5Mzvppg63D5zmHWPWZymuG7qDnqz3h99jSGhYrABLpcckSEdLgyHXaLasXIAKPkeJV4QDBd8gbdfgr32nxbXmBXiTumu+n54gMfC/WWjpKi//BOPKm7aDtvOX098BFA2EKwlGg9vRhytosKysRYNwg3AtUwwnxgibzeoi7d77Lv38rjGvVrbovXrimJ68y9vqC9ASMoLQZJZlr1omGFoxzk1vUqAe1MiOcZX0DWKpLhSsPPJu7eO0lh+6rjvYFEALOJ7PdyD/dsnaINgFRtfd4VrGk/VE1McIa6NcHKPd2gmnNTrCqh8WKXxMPP0OCLthad5uCIoz5UMdeI3ueiBrsYacnjLpzQRmKJc4UsyUNmMuvrSk6MBWm2skUu38TqMnbdExHKvNBx/3Nib9w4Ai4VFDfaM4uZo6BEswqmOGhCnD39zhrpcsvdVRZ7kYGA04t5aWzPorayevNxxUQXrh1tUHMNYn8ttsrHIS36gg1yLhjEK3pLRp0cvPC9wOi5+4i4liGM0e5q+G+QCPs3NpuEXRQtxysJWkkaZtNhCzJ8zOiPKTlp7JCBIHEIE3qYv/gqFFr8gWuBvbxWEv7tP4mZWYij7h2yf7Df0a6cbYlM26nFplY3iQKUkEneQwElo6w9BYSqf53ts9gJwd5alkriZ8poyqJ/DV7aOwkrF7WTOmbv46zS/qxClX8/lW/8Ydfy9h58KwWZFlXN0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] mm/damon/paddr: unused memblock.h include and stray
  paddr-kunit.h edits
- [Low] mm/damon/paddr: damon_pa_phys_addr() duplicates
  damon_phys_addr() in core.c
- [Low] mm/damon: incomplete Fixes trailer omits commit 1613ac9edf38
--

commit 6631e0a70e1804eccdb8b79dcad1822c84cf5559
Author: SJ Park <sj@kernel.org>

> mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
>
> DAMOS action handling functions for the physical address space, such as
> damon_pa_pageout(), walks folios of the given region.  The walk start
> and end addresses are calculated entirely in the phys_addr_t.  To
> retrieve the folio in the loop, it converts the current walking address
> to pfn.  To advance to the next folio, the pfn is again converted to the
> physical address.
>
> In some systems, phys_addr_t and pfn may have different types.  For
> example, in 32bit systems having Physical Address Extension, phys_addr_t
> is 64 bits while pfns use 32bits (unsigned long).  In such systems,
> converting a high physical address to pfn may lose some information. The
> physical address that is converted back from the information-loss pfn
> could be lower than the original address.
>
> As a result, the walk loop can continue infinitely.  The user impact is
> bad.  From the user's perspective, DAMON stops doing the expected work.
> The kdamond fully consumes the assigned CPU.  The kdamond does not
> respond to any user request.  Users cannot stop the infinite loop, until
> the system is rebooted.  The issue is not likely to happen on real
> usages. The real users would not set such extremely high address
> regions, and test their setup before deploying to the production.
>
> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.
>
> Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4=
f5b
> Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
> Cc: <stable@vger.kernel.org> # 7.4.x
> Signed-off-by: SJ Park <sj@kernel.org>

[Severity: Low]
Commit ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
only changed damon_pa_stat().  The same PFN-based address advancement in
damon_pa_pageout(), damon_pa_de_activate(), and damon_pa_migrate() was
introduced by commit 1613ac9edf38 ("mm/damon/paddr: respect folio end for
DAMOS actions except STAT").  Should this also include:

  Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions=
 except STAT")

> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index 4104b8eb76f63..26d29b6c82071 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c
> @@ -5,6 +5,7 @@
> =20
>  #define pr_fmt(fmt) "damon-pa: " fmt
> =20
> +#include <linux/memblock.h>
>  #include <linux/mmu_notifier.h>
>  #include <linux/page_idle.h>
>  #include <linux/pagemap.h>
> @@ -19,7 +20,12 @@
>  static phys_addr_t damon_pa_phys_addr(
>  		unsigned long addr, unsigned long addr_unit)
>  {
> -	return (phys_addr_t)addr * addr_unit;
> +	phys_addr_t pa;
> +
> +	pa =3D (phys_addr_t)addr * addr_unit;
> +	if (sizeof(phys_addr_t) !=3D sizeof(unsigned long))
> +		pa =3D min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
> +	return pa;
>  }

[Severity: Low]
This isn't a bug, but damon_pa_phys_addr() now duplicates damon_phys_addr()
added in mm/damon/core.c by commit "mm/damon/core: use pfns covered physical
addresses for eligible_mem_bp".

Both files already include mm/damon/ops-common.h.  Could a single shared
helper live there instead of keeping two copies, unless they are kept
separate for independent stable backports?

> diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
> index 547e1b3c989fb..4ebb896608546 100644
> --- a/mm/damon/tests/paddr-kunit.h
> +++ b/mm/damon/tests/paddr-kunit.h
> @@ -13,7 +13,7 @@
>  static void damon_test_pa_phys_addr(struct kunit *test)
>  {
>  	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x1000, 1), 0x1000);
> -	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x1000), 0x40000000);
> +	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(0x40000, 0x100), 0x4000000);
>  }
> =20
>  static void damon_test_pa_core_addr(struct kunit *test)
> @@ -33,6 +33,7 @@ static void damon_test_pa_addr_over_4g(struct kunit *te=
st)
> =20
>  	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(addr, addr_unit), pa);
>  	KUNIT_EXPECT_EQ(test, damon_pa_core_addr(pa, addr_unit), addr);
> +
>  #else
>  	kunit_skip(test, "phys_addr_t is 32-bit");
>  #endif

[Severity: Low]
Are the #include <linux/memblock.h> addition in mm/damon/paddr.c and these
mm/damon/tests/paddr-kunit.h edits unintended leftovers?

Neither file references any memblock symbol.  In damon_test_pa_phys_addr(),
changing 0x40000 * 0x1000 to 0x40000 * 0x100 shrinks the test expectation
without explanation, and damon_test_pa_addr_over_4g() only adds a stray
blank line without adding a test case for the new upper-bound clamp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207153830.9207=
0-1-sj@kernel.org?part=3D2

