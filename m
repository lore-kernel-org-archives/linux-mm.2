Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDB58606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JIB6BsII
Received: by kanga.kvack.org (Postfix)
	id 213AF6B05FB; Fri, 11 Dec 2026 14:45:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16F9C6B05FE; Fri, 11 Dec 2026 14:45:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F03C76B05FF; Fri, 11 Dec 2026 14:45:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 87C446B05FB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:45:35 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A920C1C45DE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:45:34 +0000 (UTC)
X-FDA: 85532731788.18.6B2A3CD
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	by imf21.hostedemail.com (Postfix) with ESMTP id E2F2A1C0013
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:45:32 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JIB6BsII;
	spf=pass (imf21.hostedemail.com: domain of 321IcawUKCFI9D8C208805y.w86527EH-664Fuw4.8B0@flex--ptosi.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=321IcawUKCFI9D8C208805y.w86527EH-664Fuw4.8B0@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797018333;
	b=amIbMoRzlvEdIVioyYzdI2ysfs+zN0ZdxvwwIyJ6+WktBiMVHn14X/POdwtdpXwCoV1KEk
	707ZoNfsKnWmkj68ezyUF+tVNZz2nEEgK/FhZ41xrLwJmeJoiw2tG5eA1cCXz2TOMYFb+G
	BOALYwv/QRyf+V4+pJrE52h+qXPwQME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797018333;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NO1p0i5mkTSMW7XTRejeiBeemHlxMAd+0Zx3UqPcnWs=;
	b=t/0DzJ/nBq5nf29x8uCRj26rFPmbLVrzLw7QpB7j6/jmOFOf8CHj1A8VHJmgZ48F1fDyrI
	gWplh5+jFg+T+quZJGTM7DYLGfzn2Mk2tQ1HPCVPM1r/Jg4Q+e/HQ6fashFID58IxANktZ
	WsPx3n5rVgUdqq19PIBP8HxeaJtoMpE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=JIB6BsII;
	spf=pass (imf21.hostedemail.com: domain of 321IcawUKCFI9D8C208805y.w86527EH-664Fuw4.8B0@flex--ptosi.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=321IcawUKCFI9D8C208805y.w86527EH-664Fuw4.8B0@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c542cf1dd12so121518666b.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797018331; x=1797623131; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NO1p0i5mkTSMW7XTRejeiBeemHlxMAd+0Zx3UqPcnWs=;
        b=JIB6BsIIJv79/LvVIIoRmaoVnB6letcGrSYQ74vSmPw6X7VVkn2E1Aa3kLhSq9rCZh
         uPqHJwTGW8qBx8q37/xap/QVd5OhJQ3GdXnY08OsBKcqTyOZgBus0IfRoSqg2ejwpAeR
         YJ94QU0bFti1EmgBp9Zma0qQPj7ETtddlBIPRI6+WHPp8Bo1WhiTRC0ozwnBnhrXnOTY
         gvQd8aJx8qdxPcZ5tbIGR72TpzweccQsv8iOrTyXblU6J3KqDv6iEzdV/4cRf3IPl66N
         JEfBjB+BPGqcdqBsX06MUIB/X1G9DBxWvcEI3nO4pdLeOjhrP3oXvi4V0hHUizkZBRl+
         8M/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018331; x=1797623131;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NO1p0i5mkTSMW7XTRejeiBeemHlxMAd+0Zx3UqPcnWs=;
        b=g8HQXrYmawpN19LE90kv8D0/vXOQv9HiSpjR89uuiKQHs5/X+zuGCmcUdcLcuwbBRM
         f4kegW+IfRsyqiP3Iq9qXD5ryHH0o/apEev7LLbzC3p8eg2urhNuymvk2D9PEpa1OTQl
         ZNTkQajhun3+eNuFxvmnrdBhw7kq+XECCBe3/No3gP6Xz68q0iilySeb6tnmxehqktjL
         G7OfjL/iYxJrmycdScdRCzyhBuU+wkCa/xbe/sOWchJlZwQD86l7VBZ2Da9lqQsi2l8w
         d+PkiNmz4zVjCPbSjYigEXq/xgG+OKUHx6sygbYEoYtaDTTP6z7BetGktWWws2lzM9tw
         pi/A==
X-Forwarded-Encrypted: i=1; AL+hErHIBIyIsqAuWtdAJViv24xai++VHeyAV9p4Dk7catd5wkNvhXTaBw/eEothjMMVQOlcdtdC6DV9DQ==@kvack.org
X-Gm-Message-State: AB4q+uEg03nLtX7ynoWBssJrnwcS+SORom4GszFlMUaeIMNOywR/pxGc
	FVjvxJqXGzMTvr0xb39efuZGKdqXNMzUNSWafY6Hf4Lhw1sY3tzkCD+QfsTsrqzhZJ+Hy38ROF5
	QxQ==
X-Received: from ejbqt4.prod.google.com ([2002:a17:906:ece4:b0:c33:12e4:e7d0])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1b21:b0:c55:6e5d:5972
 with SMTP id a640c23a62f3a-c55d154ce00mr242573466b.44.1797018331300; Fri, 11
 Dec 2026 11:45:31 -0800 (PST)
Date: Fri, 11 Dec 2026 20:45:12 +0100
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-zero-thp-tags-with-data-v1-3-7503207c0d31@google.com>
Subject: [PATCH 3/4] mm: Zero tags along data on anon mTHP allocation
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
X-Stat-Signature: y616m36a46d4zdbigcxhdmx1waf8c8j4
X-Rspam-User:
X-Rspamd-Queue-Id: E2F2A1C0013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797018332-878801
X-HE-Meta: U2FsdGVkX1/KGsyir3pgwfLUXWsG3knfG4Q1eS75tZfg6pnvv0ZaeSam/Jp3Ejn1MS4sihl2wgZ+Ip09FWjgMJ1mSAC7q2YxF33CWuCnpksavkDAq7s2PdsqhYIi8b9uiV3FcJEde3HDF1UbHkT8WjS3r/p4TRn20HLAiUMWMfJko4z22yZV3ralbEWoKVMiSw9Jiy1cbrplvZBzKcJit5M3HLTMInVqY+aMYggJsofmH3KpMUEp27tSS0a9i5XYze9X6BXsxrgUjBEFsx94+r1HUSpU+IOPo7RNUzCi3wtc7jh/o7/pCdXKW49UtIkbmfgHL08auKRO1S5gHwsQTwJNGrTsLfydZg3edl2T5rzYUULVfTBedoFJmJNH+nHFvJq4XBENBcUB7b71JhF4uOoBDGQr1RFe5+MlS/10r33CgXFG+6/ipHWZXpB4pwzRkTZP8irV1eW3Aeq368oWy0o3ReNDaveSIV9vYJKZ5Yh2QaJwOT0MxecB6UyX5KI1/jFZPVn+DzQQRjBIyRNPSTg1d7KV4GRk1fQ4GTaPx3ewQKVolv8iyWVuur0nN8XeOfqPKog+gOzHMnu0/aXVn/TcwkOWrpIw4bG8zWiEv1ZkKQ7xN38lGxa42hC+4OrCK7zsS3Rg7RiJr82V5eWgx88dmstmNBWbE/boWsL3XF6EE2q5d5rWsapv2FsZeu38iVjagjc8B78YeeVf0/kpjWiAo//ZkhHWFY9MGg2s/RWCP7mn8m9WT3h88QOwOTB6/vg09LJ4dEulosSu+xD5GTcBk99M6ZDZWMKRF60S12J+RCxqRdlwFwkJEwQZH9J8gXAVURpueHsoWr1TF89uUVp9cy0z2EOZJOU89qo/HAqq5fVgRP1xo45emV4PDZtjVAUr7rnNl3DPrYWYI8o9MACuTiFuJHT1U9QAVwTjmbWY6TiuiNvVR+SvZldnKRIHWsOcaSyLDXmLft+4Co8
 qXZvDz7g
 rBGfECFjUTusNOD0FICtnS3NS9g/ZwQhRpAw2EU8TVfk4HIXGfyAT3G4P1YFvRC0FwaCfWbMBpN4lB/lgsgRPv7AL/z0kQQQF0Ng7P75rjMpbEq3OJO0GFehPWgvpuvithehy+x+bUX3C8oSwC6LBrx8IryPmmtDJTSknwStLMGT6EquRzwf9XUqdIb0qb0mnnvYeCmXW1GfDSJZFCjoVGPKyJ1kXvLyicl7p+fqIoNY1agUubt3wCuui4Je+fchONk/29k/6PTro+KNXstj8kjZniBlfR0ZAhTphjqKL1hUAohyMo3dwWoGzwy57Cbj3VzCgCU1SxJCD737Oo/wleko2fXbD3Jq3GWECqyYO25i33SoHz4HINe88ZRjKEw36VbyODejnajaHpLzb3wq9Hu2/SAi5GyeGc9mRr8nXYG19lABPvCAjnnVSSn/pBjggRdPUFYXqFXshsMrWif6J9L11bh3HZCGo3FFo8zEk/WbIMV1R7g2vW7x6VhlMCIN+oD31z9F5aQfz/8Oa2Ad11JTsloi9YxEtNHQ/Lj0ZPdzPDEn7z/IJZ/UR15REYyu3pp/6dFieTQ8oYWOZJ/ert0lkfu8dQjtYKa3JIEJ4ZqC2sf4P0TvxFFb3KAw/IoKMu6O3KKVE9ScJCx8jeR0Vm4jUb2ouiS/GvyNVa1SnkZiefKYDXwm7eq/gI7kivHS3Ub1GY4zg+fs4eb5ckglMr6xtscEMQIO0ck3ge7RimkNboEAVe5GigvftRukEh+3D74OYU0xfdPG7Rcd+XVp/KNm2HLtIrx6zhZf/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On arm64, new PROT_MTE mTHPs are first zeroed by folio_zero_user()
during alloc_anon_folio() (unless init_on_alloc=3D1 or init_on_free=3D1)
then have their tags cleared by mte_sync_tags() during set_ptes(). This
is wasteful and can be folded into a single pass.

To do so, use the newly-introduced vma_can_zero_tags() helper to detect
PROT_MTE folios and allocate them directly with __GFP_{ZERO,ZEROTAGS}
and skip folio_zero_user(), which has become unnecessary. This matches
the existing order-0 folio flow from vma_alloc_zeroed_movable_folio().

As post_alloc_hook() marks the pages as tagged after its single pass
clearing data and tags, mte_sync_tags() skips the second pass.

Note that the way folio_zero_user() carefully clears data such that the
faulting page is more likely to be warm in cache on user reentry is now
lost for PROT_MTE folios. However, it's unlikely that much of that
effort was left since mte_sync_tags() already traversed the whole folio
in address order.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/memory.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 19b689889455..0d1718006119 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5497,6 +5497,10 @@ static struct folio *alloc_anon_folio(struct vm_faul=
t *vmf)
=20
 	/* Try allocating the highest of the remaining orders. */
 	gfp =3D vma_thp_gfp_mask(vma);
+
+	if (vma_can_zero_tags(vma))
+		gfp |=3D __GFP_ZERO | __GFP_ZEROTAGS;
+
 	while (orders) {
 		addr =3D ALIGN_DOWN(vmf->address, PAGE_SIZE << order);
 		folio =3D vma_alloc_folio(gfp, order, vma, addr);

--=20
2.56.1.987.g2ec0ab4260-goog


