Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3505606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlkJuY8p
Received: by kanga.kvack.org (Postfix)
	id B74CE6B00EF; Thu,  3 Dec 2026 08:26:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B25226B05B1; Thu,  3 Dec 2026 08:26:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3AA86B05B2; Thu,  3 Dec 2026 08:26:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 839A06B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:26:18 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 18E8D1206A3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:26:18 +0000 (UTC)
X-FDA: 85502745636.20.EC3B99B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 76AEB100004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:26:16 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jlkJuY8p;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796304376;
	b=bhd+uYlEnkBzIhEyj48iTreqDe2+c1QLF0hyBD1KGI/8JsPa08/NDBR+8yyVMmD9Nfn2ia
	nbTb8gYuOlFUsfSJDLNMLnHR5oSE9M61jou8qvJVGpDXFLfW01mhn6URZpBAgSo/RLpzRQ
	ErxRk+WysrTOBgZBee+ldLNgHa3whSg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796304376;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jJrqTYAZJOEPrifZl4lLHVeyAsJf0z4Z52hfARlD6tE=;
	b=JE/XMxD0JbPNE+VA0ldFQXyM5i36tWJ3tZ3XQKb8m+i2WMpG4PmSyCcmbcYAmCO9vfkf50
	t9bDCh0HpBUTYFjVgcsJAkiwqM0PgXcYjsH9iBZmr6Pm3LzKs7eKdDOj8tABncYBn6gBf5
	aPrqUo+qDnuVHMAztzOVETxPGlkM78o=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jlkJuY8p;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 77F116230F;
	Thu,  3 Dec 2026 13:26:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0065B1F00893;
	Thu,  3 Dec 2026 13:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304375;
	bh=jJrqTYAZJOEPrifZl4lLHVeyAsJf0z4Z52hfARlD6tE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jlkJuY8p/kcm9rt7+6DjnAZZpsdqs54VAA4HO18ziej8TqZ3pHjkVXbjsf2lNBYPx
	 4z19pmqd14320O/h+BVmR1rBgtonmmdO50k1Kr2oR3fYmnbs1IRJSDON46xcAs2/6P
	 szWFL74/zboNdwQ2DxvuPpshM6CNdGOoruBctM+2YCY7UsR8qDLwwBuFTXPPx862Yy
	 cBm1PkOWCYrIAswLlqjk8e/cBxzMUE0LWk7qN6rhNYu2T47nbaV1gq0RafX8kIFupY
	 nIkVkhYEIB3GNSUqpfMkBgiVxfAmBaHlA5DAJ7pualTKcLjR90d0srJgSoplqyWv6i
	 vGcBOZWyhnmMw==
Message-ID: <sashiko-outbox-247856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/userfaultfd: validate context for range operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>, akpm@linux-foundation.org, rppt@kernel.org, peterx@redhat.com
Cc: linux-mm@kvack.org
In-Reply-To: <20261202131600.3164107-1-shawnq1@163.com>
References: <20261202131600.3164107-1-shawnq1@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 13:26:14 +0000
X-Rspamd-Queue-Id: 76AEB100004
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: i1gh9u33gx9fwtoxfpymy4h9hdy3d4zm
X-HE-Tag: 1796304376-972608
X-HE-Meta: U2FsdGVkX19MQUoRyjJyOefVdSAHB6GHbmwMnmZdpKsjvtFY5XKn4DVoCYn6eGgdeZLFwfOkRsgPrK/8nCEa91Z6SwlruGuWMwqNhcvVF2oxb6XzkthQtUR3wxmKM1+CU/rC1DClAiCpiS4BZq1lKwdWHDRWQEtbUUyhfVvWqprZQbyYHB2H7Q2PCAigdevNVEV+n0fqolsSA8u8fuZGJKhOdDNpYOa9fUfaovMn/bxmI7S87SAWhtVIc/D3dkWS8R0w1l2PihA5cJxxicy5c3HSGKVI5EFOVZMIG7faFxKD4aXoyfcbX/ENsgQgkxakTodzWatwpKztyczGUtpxxoLionGA8XXne7/yJwOrSdJW01BkJS8Tc5fcKb60tzwHTYIXe6CWm+aggOPq/qMMECMk4f4I/9cnlAnFWyvmUjyVYJf2zwmRf2PgbnxXSECtBADW68H33ndSMY9m0KSJFfAmsrl0xJBFpc5j3jFsKbqVfrhN9KDlkSlS42wvwdlNYvnhhSDsRQe679gvbrWAhrWmf2oZGFll4nL73iKSq5ri+8z9m0il5XksVqrNMUV+oShUM0trU53Wfu0qpOn8v/oEvUJtntabKmfAmHopFoMS+vC8Unu5jf0ykBG/vF0MJ58nBjmnR9Dvx+A/5z7p1CFc/baO5uQeoaVfR3jp+7X9o1Zf7nnaaDa07kubqDXsR+VVTirntHuNz7VlE0pNhukWYHY85As9yelswgoYtDE1S0rn0A9sRZzDLCnbUL7gfFakNMfEHXMjzynwCXbRs25RygzQpb2ObgP53PPgS6raARrl88SjpEbbWyAUEHrPKw/km/vQjJITr1qP0BYQYCsnRMaJde3Z5mjI7e4BRhMOrNxpVGo+g4hB2+CrL3WEDkad5eIVOZ0ZCPITKqSV687DqzWr9/lrjPU4gUHISZNUeZCCMGBk9V7jO7hJ5ljV6ogI8Wq0xUJWmei67LQ
 0sIHt+kp
 zSIt6H6yDxfdcYm8NHO4hxYDakm6pf5rc1rGjL686B1LTYLAp8pqXsuoVeafSYJpm7zduppepjiJTCl/76B3FxJfZFSuMOljbZd0qZlbZsRtuVThhQs2IjDPDng8RpBxqCDvHknjWJICYeIVzeCaqBRJoAEzfoU3fDZAnF+7U16+zWWTRdo9wNlE/G95GkU0lc869gzolHRlGDwUHlN7fOZXdEYOsxSGDBQGyoG5ZQV2GGWg/TqfpOon302FF4quOElZf72umF8F1kdu0wa6DKtqKU3wYtGH9zeCLM+OSRt/Ffw+nczGSkWR2FoXnq2CSIzEKDQFa7fmAr3r6RzX6fIKaDPWSQ86D2SwUK+cveQLkWSQLSBV6Sj6MbusoamB+ONM5TfU1ogZm8+91WVxEMEW/aTtJdmrvdUUBosvzrbqjVfZ5pr39YmwPvDBXqPSa1XQe5Exf2NGnW7j22vAW4NxTBraS8dAJk1oqnHDnKaYVx9LkPHn5uuziC6fZ+ssGQ8Q9NWYPcpVeUyRavmu1kG26BUrtI+tDOc3iowYOKSbPdAjyopWZG4unjghZgGfQJ8u9u1J0kjr3jHvIl40w3x77OmudoO/2XP9TCM+1eVwTtf02cVofLA+89pduYkzy6JoVziO4R6eL4Y2E7PNX0ZBUadFlaMheHYbP4eNdwgfSpiqVjIPgoMjD422sf8YWUUhukK/Oxi9QLYTKfSKMLl/D9X8ePcbTHXzsVDtZMYwCoHv94r0REJ3Zk2i+DotbK5HISe5Ki6hXhI/D/s5btPaXoAnbevi301pmRB3tDFgV0NGVtHHVq46rdw==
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
- [Low] mm/userfaultfd: inaccurate Fixes trailer for validate_dst_vma()
  fill check
--

commit 43228c9ac2ba9eef695cbebd4847d45be3edba16
Author: Shawn Shao <shawnq1@163.com>

> mm/userfaultfd: validate context for range operations
>
> Hello,
>
> userfaultfd range operations locate destination VMAs through ctx->mm, but
> they do not consistently verify that the VMA is registered through the
> context issuing the operation. A fill or protection operation can therefo=
re
> cross the VMA's context boundary and can route a fault wakeup through a
> different context.
>
> Require an exact context match in the shared fill validation and in the
> write-protect and read-write-protect range walks. Keep the same validation
> on the hugetlb fill retry path.
>
> HEAD commit:    693c2e04e3f1d4c59af236e1211b7b8cb165a790
> git tree:       c2ddff65ad678839e4004d5e4f7f5d28aadd0e80
> source version: Linux 7.4.0-rc5
> architecture:   x86-64
> compiler:       gcc 11.4.0, GNU ld 2.38
>
> The issue reproduces on Linux 7.4.0-rc4 at commit
> 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046, with git tree
> 194227446ae61b4971eea1b7bed06856fe3cc477. The affected code is present in
> the HEAD revision above. The patch was built and tested on that revision.
>
> A source reproducer and positive/control results are available for private
> review.
>
> Fixes: 86039bd3b4e6 ("userfaultfd: add new syscall to provide memory exte=
rnalization")
> Fixes: ffd05793963a ("userfaultfd: wp: support write protection for userf=
ault vma range")
> Fixes: 6eab8f2cc646 ("userfaultfd: add UFFDIO_REGISTER_MODE_RWP and UFFDI=
O_RWPROTECT plumbing")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
86039bd3b4e6 ("userfaultfd: add new syscall to provide memory
externalization") only introduced fs/userfaultfd.c without mm/userfaultfd.c
or any fill operations.  The !dst_vma->vm_userfaultfd_ctx.ctx fill check in
mm/userfaultfd.c was introduced in c1a4de99fada ("userfaultfd:
mcopy_atomic|mfill_zeropage: UFFDIO_COPY|UFFDIO_ZEROPAGE preparation") and
exposed to userspace in ad465cae96b4 ("userfaultfd: UFFDIO_COPY and
UFFDIO_ZEROPAGE").

Should the first Fixes: tag reference c1a4de99fada ("userfaultfd:
mcopy_atomic|mfill_zeropage: UFFDIO_COPY|UFFDIO_ZEROPAGE preparation") (or
ad465cae96b4 ("userfaultfd: UFFDIO_COPY and UFFDIO_ZEROPAGE")) instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202131600.3164=
107-1-shawnq1@163.com?part=3D1

