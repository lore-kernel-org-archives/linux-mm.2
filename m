Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58948606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 10:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJKS0tbY
Received: by kanga.kvack.org (Postfix)
	id 6D56E6B05B2; Tue, 22 Dec 2026 05:44:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6ABF36B05B3; Tue, 22 Dec 2026 05:44:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4AFF66B05B4; Tue, 22 Dec 2026 05:44:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2219C6B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:44:35 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5EA6F161754
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:44:34 +0000 (UTC)
X-FDA: 85571285268.21.CCCCF92
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id A86F520011
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:44:32 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GJKS0tbY;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797936272;
	b=UUARi5dnP/q5ROt9+d7OSvoNhv4bha2KEvAhs+45Mcx1nUyXe7d+Wt/G2C2HUa0P8jqC8z
	j8dMeqFMonQ13FPiIq5ckXfMv479V2bycNw3N3/qA9/S+5yBFlmHaqvVAHNAXO0034K3V/
	Yrv0JwrykmAc5kek+2uH3Y/h3bL7918=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797936272;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h/rdpGDV52ZLKmlmbWyae2wanELBz1mIO/5P/txuSsA=;
	b=PD7AwgQ9Y7tacsY/YVpEG53VgkG3PbPeiHbqTZ4BIdjmjIWjtOGnmHNhC8k2TJaws8OVj4
	x0HD3kCVR6Hq1XszwlgsblWRA+6w80VZhesfTFU6+WZNsw8v/49AlBFy3VLUWmJt7Z/WrS
	vRzntgspWELB8LBj6aPk2TyLQzV6ZSA=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GJKS0tbY;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B6F2862082;
	Tue, 22 Dec 2026 10:44:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2CA1F000D9;
	Tue, 22 Dec 2026 10:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936271;
	bh=h/rdpGDV52ZLKmlmbWyae2wanELBz1mIO/5P/txuSsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GJKS0tbYgFZ0EHJWv6pnhqpJvaAQsJy+lOlxOqvT/Vfy/MwvB3W6Rmh/X9qqJg9Ln
	 tnSNRPszVOZ2Rdk0h3lakRIyMoGfx2gZOU2x+Jn02fTCp9mXljVf8pwXW2r8jvpUyb
	 N/ku/Xe+AQ3XFSRFm34y+WTmjDN7KK4gn1W2R747CVE/A83+Ei3U9r+AX0SGjFyc4j
	 2U9/+pAglISaAxhQ3ya4w7GsOZJIctDdD4F9tP8r0qnTaW52Yi0H6XaTgJO2Veor+V
	 W+IKhr5uqBxZRDLL0L9uLG0CKfT82WNKIrZS2jdT0pzTOAxz+2TO+tWdQVrfLfIo1I
	 j73YF0P1ICZbw==
Message-ID: <sashiko-outbox-284166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] riscv: mm: treat PROT_NONE PUD entries as present
 in pud_present()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavee Zheng" <pavee.zheng@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>
Cc: "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "John Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>,
 =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "Guillaume
 Morin" <guillaume@morinfr.org>, "Anshuman Khandual" <anshuman.khandual@arm.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Huacai
 Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JP?=
 =?utf-8?b?VVAp?= <chleroy@kernel.org>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkg?=
 =?utf-8?b?KElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth Hegde" <sshegde@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Gerald Schaefer" <gerald.schaefer@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Martin
 Schwidefsky" <schwidefsky@de.ibm.com>, "Arnd Bergmann" <arnd@arndb.de>, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-4-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
 <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-4-ad2d165c88a4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 10:44:29 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A86F520011
X-Rspam-User:
X-Stat-Signature: wctbp7sn48hnog3xwawhmik9687g8c5o
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797936272-185179
X-HE-Meta: U2FsdGVkX1+O3Z0FWPDRgvYlkG3vOBe8OdcSKlhbZThnpnAv64tSfauJrD5hQpfI99Cf/EZQkMKinxrP3rX5s0f9g+SxxN4n21hFZTDrA5nmaoMndeMgaYqciMpQlHkF7eLJUiYGJMc8f8qpzzZ1eS4l0+QyMJc/+xGOsagRIG9Bg5M2Mqn9CIoJ+HRlHS+6enaIbE5OyQHh/Z223tCPXJSctEtedrkYImaL5FMMOx/wvl2ejgJGZJnOy1pwaVG2lA5ECjzxY6Ldvv5lYfjmWTCPRkZh5pQH/kzr9g+lROUIJd9YBDNaatxjoH7wSTR8WgpMJzTYB3Fz0nGK6Txs1lsDQ+YVhFVDtSjLITIqsDEImfVWNJd8dBPfWQlm4Gswk64DfLQAAq4oD4oJgb8NHer+SzsybxGKrs8IPCiaTstQlIg3/ktxDK4sIzkiQxFkoUDkPPJoVAu9ySm6rn9kdPTt2t3BOrW7CfsEHt2mu3G8yTZ/2p7dV5Txie3E4lP/3qWEJSTWwawpKlI5ly1G+asPiSPxaWaEupUAae7tRQPVpBm9MWHos6BRHQ7ciecHkVKOV1D9pKzT3ORh6x/GQNjOXSu/1asFKV35SreqmUK6SvPD0U8RJnOdc/8i6tudEJO7fQ8ncxtRrDdl/YkT4FKHiv/DGX4BTJPFr+C04pZrHabIgUivJ6oIkE25EQ/gd5cjSzBJVRGW8TA3nze+SKvH3bz00zi9wAz46XNaqwjmn7vCUdNBQyY9mcBax89ves+q71HqKGv8TZ9Xq7IZCXTXLrJq/qkpDM9rj8ccFguRf5jt6ip6UE7lH2x/7wmoSY2B6LwY81wwcc+hw72ap/SE/KKjbEJIJkZNNEUTTXtoc4l4Dqn4rqdvnQPgcK5ZnK4Ldlu+5aZsm2TNDj5NRTDWQgX80otwdMivfFNln6YYwXuoT7WjzjE+RbfsY8QeLORt4ng9j2px9gCRl8z
 7BryUCpR
 ODDCMu3fW+IqvKkDLI86jkOIrx5QPKrCPl3zXjO3LMqyKua8qiE5HyDgWUHSn9XGKjKE9Y03xQUfmZt2HFUm9YXl5w0205H4T9Lg4YYW1x+t7aE7S1iTlhES2Z/WaQ5Vp9jh0M2SrCFYsaUQC7FkZ64yGD8qEWT7MlngKboJ++n/4skZUgtT2sFrMeMyeHESAGhpMFAgYNWujzPcRaUpJVvz7onah002aAqp0Rin8Vf2U9/SH3n0O4D8SIruNSfMMWmwsaY4UVE4ZaAyAAULa9BI77xt3we/h39hO9fxZ91R2iGQCAiwO3iU5VpuHl7q23+i5TSu/5ajC0As5lyybYwfNXBduMIygU/pjNihONUcjbZx2FbdHplMB0a+cZ1uwKisoKvK4cYv//7iBtTU8JshRMqO/BwFpoZ3TW59/YMHVe2UFXc5O0kdUlvw913J/Y3zMy5jfgz2nQ1yxNUWnofUAvCtrPGZqNRunx0FJ0P1hgVM6mz9OVF10j2PslHD9oqhegxZueo+WpEk2Km0wYh/Eeykj7JMo1z4CMkdrkta3RKfw27VwlCyEBpIbLvtqXnMHTjuKBlLTo8KAgGoB4arsUA0iuo8O33AmYTd3tLy0Gq5/7rg5M5eeIz9YUdlpmUNTdHGevv49i6FVpCJkB9/01eOdc3YWg43eWCljjauFhTlrt24ePi6RnhNdk/XYYVNtxwEaDVSgEG84d6zN1/5zpRWqYktqRZOWVbXJgYA4vwjgEzJZemo/r55bp8WeaqOkViMHZ1kZid9l0he+Hfmcvcs4cQ4b/tGL+aJDiV4Iotxj3bd7lTOHiF+0DGEiHoj4/Fv5QZE8TCpEas3biMl6+TQsqTJgGntFy1Rbqf0KU0hbXFDSOfg1xoS0/7ITVY3RYi61dphTO0xdJyF7xRW/fOt7YH0QShH5/j+KDgo7/xMeKtn4GiRg3w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm: follow_pfnmap_start() bypasses PROT_NONE on 1 GiB PUD
  leaves
--

commit 13491171cc9c66252ef938a6b301254bd411d257
Author: Pavee Zheng <pavee.zheng@gmail.com>

riscv: mm: treat PROT_NONE PUD entries as present in pud_present()

This patch includes _PAGE_PROT_NONE in riscv64's pud_present() so that
PROT_NONE 1 GiB HugeTLB and huge PUD leaf entries are treated as present.

> diff --git a/arch/riscv/include/asm/pgtable-64.h b/arch/riscv/include/asm=
/pgtable-64.h
> index eb7708e35cf92..7b8ea0b6a79f5 100644
> --- a/arch/riscv/include/asm/pgtable-64.h
> +++ b/arch/riscv/include/asm/pgtable-64.h
> @@ -210,7 +210,7 @@ static inline u64 riscv_page_io(void)
> =20
>  static inline int pud_present(pud_t pud)
>  {
> -	return (pud_val(pud) & _PAGE_PRESENT);
> +	return (pud_val(pud) & (_PAGE_PRESENT | _PAGE_PROT_NONE));
>  }
> =20
>  static inline int pud_none(pud_t pud)

[Severity: High]
Does making pud_present() return true for _PAGE_PROT_NONE cause
follow_pfnmap_start() to bypass PROT_NONE on 1 GiB VM_PFNMAP PUD leaves?

In mm/memory.c:follow_pfnmap_start(), the pud_leaf() branch never checks
pud_protnone().  Previously on riscv64, pud_present() returned 0 for
PAGE_NONE, so follow_pfnmap_start() failed and callers fell back to
fixup_user_fault(), which rejected the PROT_NONE VMA.

Now follow_pfnmap_start() succeeds on a 1 GiB MMIO BAR revoked with
mprotect(PROT_NONE) and returns its PFN with a PAGE_NONE pgprot.  Because
hva_to_pfn() -> hva_to_pfn_remapped() skips VM_READ checks on VM_PFNMAP
VMAs, a KVM guest read fault can map the revoked 1 GiB BAR as readable.

In addition, generic_access_phys() passes the non-present PAGE_NONE pgprot
to ioremap_prot() and faults in memcpy_fromio().  Should
follow_pfnmap_start() reject pud_protnone(pud) before setting up the
pfnmap args?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-patch-fix-=
mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com?part=3D4

