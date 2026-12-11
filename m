Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8841F606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L6nHcey3
Received: by kanga.kvack.org (Postfix)
	id 0D4616B05FE; Fri, 11 Dec 2026 14:45:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 085096B0600; Fri, 11 Dec 2026 14:45:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E68316B0602; Fri, 11 Dec 2026 14:45:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8BFA46B05FE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:45:36 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B5B6EA8930
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:45:35 +0000 (UTC)
X-FDA: 85532731830.27.6A47984
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by imf31.hostedemail.com (Postfix) with ESMTP id ED9B72000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:45:33 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=L6nHcey3;
	spf=pass (imf31.hostedemail.com: domain of 33FIcawUKCFMAE9D319916z.x97638FI-775Gvx5.9C1@flex--ptosi.bounces.google.com designates 209.85.208.70 as permitted sender) smtp.mailfrom=33FIcawUKCFMAE9D319916z.x97638FI-775Gvx5.9C1@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797018334;
	b=ogo7d+AvgLSTrfsKYfkcJe293CPwdIvmDtCNFmb1KUlIhA3OfJlgNMGvEQsoq9pwBpTX+o
	a6rGjsgU+WTTtQjrbh8hDDJt2KGjFmbBKsuR8ON79wT3f2ov3jImiu+4SXObQsNPes9sQS
	MGKJRjAct1qegLDvSN0nrIZLfBi9GWw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797018334;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j7ugyVao8+HVZJovQREWNt1Cl5hl+XA5iFToY5TVMlM=;
	b=Lhuz5TmEeESIlYrg80A/qt4kpfWgjwTJKQ6Z93pGkFBM7L06aQkHOjkBsuA1aIKNJ2h+Dx
	FwokZB8qjqje8m48+1LYx1eFfPG8+fPMaULPQN4dAfjU9ktviU/q/z6roEnUwCVh9dl9L4
	lIa6ol5var9imPb5vkr3IZ4e/GqaRow=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=L6nHcey3;
	spf=pass (imf31.hostedemail.com: domain of 33FIcawUKCFMAE9D319916z.x97638FI-775Gvx5.9C1@flex--ptosi.bounces.google.com designates 209.85.208.70 as permitted sender) smtp.mailfrom=33FIcawUKCFMAE9D319916z.x97638FI-775Gvx5.9C1@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b879130a02so1198475a12.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018332; x=1797623132; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j7ugyVao8+HVZJovQREWNt1Cl5hl+XA5iFToY5TVMlM=;
        b=L6nHcey3N3TjGrNGh/AbH9FtP4Ak63HhUU1koym6iWDy2mawasjPezMpulRvfe/soB
         AWGv9n2VBTjDugm/ZAjR2WRdcJUA34gocmxR27k8Of0M8hGUeD4Rn2mlTop00Si2JewL
         /ssIbXwbnw42WBjq5a8/ibMRN/KoH3hngqzv4R+1ntDj1JrF3mvAk4MCbCsMoMOGQpyG
         uRsrZsGrREfINDkc9rZhvjCD23hs0Ls0qI39wIdkM+ROsZY9RsoCCorl2OmzTkPIGmsh
         b71c1rNu9tqo/JKYvqwpPElHaTloe1Cs7tibWhZUlsGLjSo0E/prRFHDENvz1BdVSJup
         VvgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018332; x=1797623132;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j7ugyVao8+HVZJovQREWNt1Cl5hl+XA5iFToY5TVMlM=;
        b=RYz12sT9wz215BMm7LoShGaY3ib1zKuQmB5d+QF64hsAQ7sCzvgVke5hfJvfORepIn
         tUtnqXctHc2CyBaGxoosmOmM+sEc/VvXCb/i5AlNkM8ouyvKj0ng2p0PsKnSDqQYDF7g
         t8a8Z5GUn8ZDh3Sd6PyzNwxNVdBNNiOXk1Y1llnGEzhuRKkWSA8GNTqgdwzpqABARYD6
         02wWHMsASQa0c5024uEbwfdO/CztbwdJPpOyZW70BfXjulIrOa0sj5QhHNYzOF6VIjbr
         6UMTLu71XDQBtx4bP1kX5ZHdxd1mzXeLCb/j/DBlgzx3fmcqlzVKobnlbSDrMK17aWaz
         OH3Q==
X-Forwarded-Encrypted: i=1; AL+hErG1vxK6nSlYPhQMY43KV0Y1UIA9adXR6e0GY7wtj0QmG/Qir75/wrRyUj1869PbfifwyC7iEt/wVA==@kvack.org
X-Gm-Message-State: AB4q+uFYwV3IMiiwwsxUWq2oGTWOOHLaQ6JOOJDYDoWtDdn/eWaHtYKz
	vr0C7s+lLI0JaDz93PEXeP7180cPPP7nOtT7ZNI0am6yEDjMlsAMIxZ1AKrzjVhQ1RjV1ZO94aC
	qtQ==
X-Received: from edcpr5.prod.google.com ([2002:a05:6402:c1c5:b0:6c3:6a2:5776])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:239b:b0:6ba:7be9:ad85
 with SMTP id 4fb4d7f45d1cf-6c16c7bd1ebmr1654169a12.29.1797018332410; Fri, 11
 Dec 2026 11:45:32 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:13 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-4-7503207c0d31@google.com>
Subject: [PATCH 4/4] mm: Zero tags along data on anon PMD THP alloc
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Mark Rutland <mark.rutland@arm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Samridh <samridh@modal.com>, linux-mm@kvack.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: uatcrm11aadzy7kzr3dmkfinxkf6iuhb
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: ED9B72000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797018333-882492
X-HE-Meta: U2FsdGVkX19/hKrtaMy+HCD0gH1QH7VgAcA/J8kehF6yGk5IfHj/4Efj2ywCtrWC2Am+ShDnBI8hMqH9C2HR3A5eslsY5nGvfSMz8uUvZ9X3BUE0ETvjgi7mh+Metvy0io7FXzAHUz5xhJcRZK0/9dw6GKQ57TwzHwUu0E8SBfJ58Mqg3hQZf76wCy3kSmYD902d+4jFITQOGZVzmBWIMneecywgwW4eRBgQ544t2r/0AgL9GmRMeECg5BCTY22gLSc1uOMBIsQPdg0WrRR5+kyaWzs6pZTDlT4OYLKlV4CNYuq4U8HSyGU+fY9GwqkMFTKwBXbI9voSV0X/Pg2chCMJb/zeyzaA0bxBTHQsPKP4V78HuRczuWj/A5mWXKqZpZYtIRl4Cvz6T4vegqOJtq3hiRsNm9OnGGj6RZW0eSGMYSmXomOKdrlQThTIm0MJE8F8DMtC6Emp2ptMbFUo8e2CB1RmzoWsXjeUdXYzgcHOTaZH8skvRoO9iimzyj5q+K+ruwAA/3DuDUA3jN44V5Q9cef9PIw0dVOIoiFiv22+8OfAbkKbx+OgaCov9ow6SKdqaDEJSlrM/SPIzArpEMDaPn0Xpl99O36QxLJwET2B4naSB9ogSFbnBKDceM8dXGkXWv0V9x8SCQvleXF8L9s2PcxBgrRJ5TSaDIiiwCvJJf4ry4iKq28ffWaT6vPm4rUAhV7L5YMCJjKhJn4l+G8gtbRFoB75fTncTkmojECeudDv3iKDzWTzBAuQY/Sf7a3JrEX3t1eKM8vD6VBiHGCzoxTRlV2CIdbkLf2elFoBg6qgqVTjRKeTLv5H0I3jB3uDcDwoU3YFrEGwZnaP6yY4uxCgtP7224jE/8Kx4u0xY9PqFQotxnFRNdv858XOqRHrzNK6OEjN+GKp2SgebUDN5lk0eKxta67+gErDaVk3VZMIQFlEQwYeJEvgmnZ2RIFwh3YEZB0BKw59CEI
 OCBjEf+J
 sEkd1jsY+Bg0ZhxxPkpa5HXznu6D2CzpNMajh4CCyrFIz1MlGNqMX7s+yG9FNkgN4aBdV4NopFoTcUGezRIn/0vNbCy3bny0pfbluyhpYawM6lVC+yWNAWjwRJWUDHw0Zi4cx57/g2Z63WhA2sdYR7aPnH8UbsaItOFT09Tao/Rsaqfw/1Xkoy03PbnMKFST7tDumuSHdNpL1fho/wlvpKPahek565fTMY4pTpuDuZV4VwJ9SPaTn/9C3nvrYTrj8DUOgOxDjjxrLBFMOE02U8vZ07RRqIx5nG+eHPHcKEw+O6R0oiUxr5XR1YjeGogQou0LbNqJfnCRnNtNRd9kxE/SXVxkVAtJqOysceFiIWLVtrElJdih+XNmC3IV2/TDqVgb+C0wibn8UxxYxGe8pn+DzPPvoYzlh9jhLuQnKaO+/EUwlXZrx4ac7CeM3VCe93Iw5zTBZmgZrdV4sAHiCUPcRn4ZrDF2UVicag1ZWj3po/M/6zIjj/BHsxwJVXnPiEQIUo0CkjETGzgo+isoaDHcQs4+lWWgZch3qZBcfZtQKDZ9joCf2442TQBOCMNb0D2X7I8xqUi0xn/uh8jm1UleyiCfTQIvEb4Lpqa8cZcw0i37OY62okXXkwIHkq8akw6q6+wi0lM0g/KSYRp2yEmtD+HUOWYNeMzVBMbL48POcKoLKaYQuKG7rirrTWUT24uOgjYgijxpRCS2wmFEeKKkv54pOMHOZ+CtG2y+YzH5UrFNQjioS2eLtWkfMUm85IviElnROm247zlP4palDDX7VkOmkC2OUI9sW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, vma_alloc_anon_folio_pmd() deals with VMAs with PROT_MTE by
first zeroing them with folio_zero_user() (unless init_on_alloc=3D1 or
init_on_free=3D1), and then relying on set_pmd_at() calling
mte_sync_tags() to zero the tags in a second pass.

Instead, follow what vma_alloc_zeroed_movable_folio() does for order-0
by allocating the folio with (__GFP_ZERO | __GFP_ZEROTAGS) and letting
user_alloc_needs_zeroing() skip folio_zero_user(), since both tags and
data were zeroed in a single pass during allocation. The tag-only pass
is later skipped during set_pmd_at() because the folio was marked as
already tagged.

This also covers huge zero folio CoW, through do_huge_zero_wp_pmd().

Note that the way folio_zero_user() carefully clears data such that the
faulting page is more likely to be warm in cache on user reentry is now
lost for PROT_MTE folios. However, it's unlikely that much of that
effort was left since mte_sync_tags() already traversed the whole folio
in address order.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/huge_memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 5d3abfbbaa27..78a65e5fc485 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1352,6 +1352,9 @@ static struct folio *vma_alloc_anon_folio_pmd(struct =
vm_area_struct *vma,
 	const int order =3D HPAGE_PMD_ORDER;
 	struct folio *folio;
=20
+	if (vma_can_zero_tags(vma))
+		gfp |=3D __GFP_ZERO | __GFP_ZEROTAGS;
+
 	folio =3D vma_alloc_folio(gfp, order, vma, addr & HPAGE_PMD_MASK);
=20
 	if (unlikely(!folio)) {

--=20
2.56.1.987.g2ec0ab4260-goog


