Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 045B5606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 06:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTGDhYER
Received: by kanga.kvack.org (Postfix)
	id 771CC6B070B; Thu, 10 Dec 2026 01:15:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 722C16B070E; Thu, 10 Dec 2026 01:15:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 618086B070F; Thu, 10 Dec 2026 01:15:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3B1036B070B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:15:54 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1BF2140632
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:15:53 +0000 (UTC)
X-FDA: 85527062586.25.C9DA6A6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 522FA140004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:15:51 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GTGDhYER;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796883351;
	b=o8pt4A01SoxwWSdaCNC1F8AWVJcC7erhl82yFuQsQPMRDu3GuCKeMaEfP2RqEX7IbzybGA
	xAVdqQIn80lJjUStz14BXqdT1vGnuvQFtkv9NtO+lmgFBX3A+/V7bPfP9mF1EASfBoveI8
	uoEZQ42pKbnnWqitP4PgOuWErpdgo5M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796883351;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1QhYavbvULJi+n5k+imujf7w8aOaaFCWxjPmjxJBmJ8=;
	b=javBXkZxftgApJGv7DlGwoEWXK6vY6JkxrPo91j1x/Qrw/WDKaokfKx6UUL1V+z4UK8Bck
	miSmUYK8QvO04wUq+wT1CFn350lInoE/j7LnxT3SU1Tr5X8pv0oKdYaZpywGJq6nZzLqX+
	Wy2UtksvNRoiqdhZs8ko3k6Fomq2OOc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GTGDhYER;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9CCF9600BA;
	Thu, 10 Dec 2026 06:15:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FDB51F0092B;
	Thu, 10 Dec 2026 06:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796883350;
	bh=1QhYavbvULJi+n5k+imujf7w8aOaaFCWxjPmjxJBmJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GTGDhYERUL2iG6aSbTNp18uNBQfGMaaX5pPzIgBRGu3rg8uJt874B1/lPv49/3UZy
	 41G1WQUOFHCPzt8V6SjtiR94GgwezxUkACHVHn6Eai5hkVyixi5ja7PgYRTImjm124
	 +YWA+jkEdP5YwCd7GdA+A5LZSS41dl6unKrEmtRTMpcsov1MVzlXtMdej6ejbrd4DX
	 9caD654b4cbdrdSPEFns0+wF19HxVayU+21w5qqPPEpUYrJ3/evNjUyfx5UuHknaTQ
	 q9pvPRrI/UJd6h8qE6dUBBiN4lP+Lm2xE7LjNtBWazsjRPdL/u0St+pkXYqy6hvizy
	 hpceckhmvgKhg==
Message-ID: <sashiko-outbox-260307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] rust: mm: add VmaRef range query helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, aliceryhl@google.com
Cc: liam@infradead.org, linux-mm@kvack.org, liujinlong <liujinlong@kylinos.cn>, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261209061459.361239-1-liujinlong176@163.com>
References: <20261209061459.361239-1-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:15:49 +0000
X-Stat-Signature: 3iwa8ghmu7sye9fdwgjkgtpkz7wgu7kk
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 522FA140004
X-Rspamd-Server: rspam07
X-HE-Tag: 1796883351-311529
X-HE-Meta: U2FsdGVkX19GHuwoW+61O76T/YIbirWQRED0vNllsd3kK3HaRJoXhVVbiLQQHi3kVxYyYdWIP4WJ+QLoAgLtUEdDu6n2DJDvEllEfBDxBCKWPXq4VJc67rswO+xI1ANKPg/xQ2KGai88j9dOv9sMLUKITajP2rHIcMdAWjwPrUgrrzGYt/MQxqTsllcv9WGRrRvsMSya7OVs1nIaMyJoWImZ1SVQgpVO54DvIZtfqiQisu/ufToioWP0VqErjHXbnLk6/dBIEaw79GLVmGN08CSGxh/u5vvkYriCQoZDgv8mjcU3F6f2YrV7pzzJWqgbbC68uOthKFS/HmTjaQe61dMaI0eydF8VIViDa7mUeFKdhD0NImWpyMDEkaRTWNmBJ7B1P3z1nKdRouv8Uz79Lc1sUJVUec3KSgHbJlyIkMCFuBXSfUnP+W093Pxk5Av1oZvoK3gRFVrDGIve+l4c85BepQpksYqtSqesgF6fOjkz2CI1F8aOEsZrLHaAPZCjDSXC4Gg+SEcyPm7njnErLcf9WW3c/nF7+cu+OljvJtUUlWIDYkStfCmew5P4OPN7X5lf140BP2Occair9VQ/Tw7xjtckvXMLs+CzwrEM635u4E7xU+z8LLK3/9S9E07pRAGhisKEy+RPDyCctmVQkuk4dvloD0wMJ0nZnpFYDaQLhct87RL4CP831JgQPpiIo6lCp2xCBkSDquOsHUuoSEvLa7TQoPgJ2FvQ8DILUe8Eq3MQ/Re7TFRTAyRx2OiTf2rC7UJoNNlmhR7QNlLhDmytTKuHuQtXhpUXO695aZy+D6+gJ8cE1RXCWI3cXQN1a3MfQuuZikMRl8r+dQ1Fsg9Vnt5lrab3coxI2b3UPN0vSpTOEfd49HjxvlSXcIc5kdzkdWgVCQ0dScNkdmagUTsMTnJWAPeoV1q/zhsDr+HBZvRgCnWzE3LSuZ9jG/+EoP/CikeIX/eWelsfmen
 FqTwCbc8
 KdQtg6EBi/gFiJxQDOhBSPDX0Cf4RYSKMG3Z7Jb8+d8OV5R+YcKjRvhEPG3s0tH6lo7X8zVMtVSS2Pkrz1f3ZHcoSvnRWCU5aI8nPFaARXFEeYrGyU2JvvoqJ4EzMD+w5tv8yt+i7G2dKcMYBtQuB5R0X8LEiEMTBi84ELUxTnf9fhHTPFRirSIboH76EJVYvfWDFx/+Ck/xMV1g8q8LWk23jRXb+nEkTETdI39v6ubK34muhAXBAwu9ooVVOsIK2oFY26AzGXsS7RmyULmk83WhQOZNIUNAZk7s6W6y6eG600pNjRZI2fJyglCZVPnZeCGnSmJLfEHfWheHb3T+irWLtgvjQO99opwJIG7GvWKnDamW+1CYmzREa9dveEqUKEO2raYxh+GqWDVNAbhPwSEJZGk8k/SJ1qpg2tjhg3rj6ry/sbvR2alhEkKJuH9oWkUALcQi95YRO6wCv2GZwzzZAaSUUy6rg0sYTgXbv8wrJDuIr5o17Dq4DL2hzcFSxmYHZt7C5M8kXs/+ZTe/NQxA1MKzrpadODCnKoMUXlJ0FToEPDVgCw7jvRsX47E6r6L6tFI32dOLulyXAPkpgSxYqptZhu2PZ5OF3gs/s+L+IKj2KwHOcD25BMlzljGtiVdeml8w04Hl7kdmuuyPTDJO4Cq4x0jU+E+Kto1F87YcbKm/MfJVQEoFKu3iT2eCq1qqIDFPIvY6/fnBxG7iEXQQRtFiWremdJu6d+9hI5hOe9682MQZF0voAuwp1gy5z66V6LbXoDMRMW8o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] rust: mm: unresolved rustdoc intra-doc link to Range in
  VmaRef::range()
- [Low] rust: mm: crate::page import does not follow vertical import
  style
- [Low] rust: mm: is_page_aligned() helpers misplaced on VmaRef and
  non-const
- [Low] rust: mm: unused VmaRef helpers added without in-tree callers
--

commit c5707c686556faa01838a60fc84def2010a7e534
Author: liujinlong <liujinlong@kylinos.cn>

rust: mm: add VmaRef range query helpers

This commit adds range(), contains_range(), is_page_aligned(), and
is_page_aligned_range() helpers to VmaRef in rust/kernel/mm/virt.rs.

> diff --git a/rust/kernel/mm/virt.rs b/rust/kernel/mm/virt.rs
> index 63eb730b0b055..c11fb4c089bd5 100644
> --- a/rust/kernel/mm/virt.rs
> +++ b/rust/kernel/mm/virt.rs
> @@ -18,7 +18,7 @@
>      bindings,
>      error::{code::EINVAL, to_result, Result},
>      mm::MmWithUser,
> -    page::Page,
> +    page::{Page, PAGE_SIZE},
>      types::Opaque,
>  };

[Severity: Low]
Should this import follow the vertical layout from
Documentation/rust/coding-guidelines.rst, with one item per line and a
trailing // comment inside the braces so rustfmt preserves the layout?

> @@ -92,6 +92,36 @@ pub fn end(&self) -> usize {
>          unsafe { (*self.as_ptr()).__bindgen_anon_1.__bindgen_anon_1.vm_e=
nd }
>      }
> =20
> +    /// Return the virtual address range `[vm_start, vm_end)` of this
> +    /// VMA as a [`Range<usize>`], giving callers access to all the
> +    /// standard range methods (`len()`, `contains()`, iteration, etc.).
> +    #[inline]
> +    pub fn range(&self) -> core::ops::Range<usize> {
> +        self.start()..self.end()
> +    }

[Severity: Low]
Does the Range<usize> intra-doc link break make rustdoc?

rust/kernel/mm/virt.rs only imports core::ops::Deref, so Range is not in
scope or in the core prelude.  That triggers broken_intra_doc_links, which
becomes a build error under CONFIG_WERROR=3Dy or W=3De.

Qualifying the link as core::ops::Range<usize> or importing
core::ops::Range would fix it.

[ ... ]

> +    /// True if `addr` is `PAGE_SIZE`-aligned.
> +    #[inline]
> +    pub fn is_page_aligned(addr: usize) -> bool {
> +        addr % PAGE_SIZE =3D=3D 0
> +    }
> +
> +    /// True if `addr` and `size` are both page-aligned.
> +    #[inline]
> +    pub fn is_page_aligned_range(addr: usize, size: usize) -> bool {
> +        Self::is_page_aligned(addr) && Self::is_page_aligned(size)
> +    }

[Severity: Low]
Should is_page_aligned() and is_page_aligned_range() live in kernel::page
as pub const fn instead of as associated functions on VmaRef?

rust/kernel/page.rs already holds PAGE_SIZE and pub const fn page_align()
for page-alignment helpers.  Because VmaNew, VmaMixedMap, and VmaReadGuard
only forward &self methods through Deref<Target =3D VmaRef>, associated
functions on VmaRef are not reachable through those types either.

Making them const fn in kernel::page, or using usize::is_multiple_of()
which rust/kernel/lib.rs already enables, would keep the API consistent.

[Severity: Low]
Are range(), is_page_aligned(), and is_page_aligned_range() used anywhere
in-tree?

While commit "rust: mm: refactor zap_vma_range() to use contains_range()"
adds a caller for contains_range(), these other three public helpers have
no callers or tests at the end of the series (is_page_aligned() is only
called by is_page_aligned_range()).

Because pub functions in the kernel crate do not trigger dead_code, this
adds unexercised public API surface that could wait until a caller exists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209061459.3612=
39-1-liujinlong176@163.com?part=3D1

