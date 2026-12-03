Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1180606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 00:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdcASKXf
Received: by kanga.kvack.org (Postfix)
	id C38EE6B05B2; Wed,  2 Dec 2026 19:28:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C102B6B05B3; Wed,  2 Dec 2026 19:28:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B4D216B05B4; Wed,  2 Dec 2026 19:28:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 91F656B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:28:08 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 331FF120544
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:28:03 +0000 (UTC)
X-FDA: 85500784446.20.B5ABC7F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8196940004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:28:01 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cdcASKXf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796257681;
	b=hWNHGRBTeiewkHWd6A7g7Zc1cArZmmE8MvrHrVlovYrHeN2jLJ/7tpLPjxH4mTW38k/KvR
	QrPRi+QxW8dQWb/mOBVuluhzWewpswjl5u850GS8deb+lvj1sS//k3Acw3dI1ehN7cstJ6
	rAbn/eWMjFO+QClimD77p+buKiBy1Ew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796257681;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uxarG5S1yuAFRT3Ftna1/DvMRgA6+8J2AubwQumUCx4=;
	b=Zj2I/EIFHtpWOqXzCTsoafistFSD5royrjtFF1cs2USQyph5xv5eyp9RmmHaET6cvs82xg
	QXcOrVmZg5ib740CsO6HgyAkX/VtOkU3AoU68lG3jUEO1im0CUsBOdLG4AnPh/YZZYEU74
	XGxO+fxiDrf/urh73KuNcI6C1tYz5Vo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cdcASKXf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE2CA402C2;
	Thu,  3 Dec 2026 00:28:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E1631F000C1;
	Thu,  3 Dec 2026 00:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796257680;
	bh=uxarG5S1yuAFRT3Ftna1/DvMRgA6+8J2AubwQumUCx4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cdcASKXf3jwf/0zSlZwXRn/0Jf+kvVJHjkxDTQaSCPeKA6T6LBWAiACiyOxLmfgnp
	 k4Du4jYe9YfG5EdHWExgER3q+5SGla1KpLavwjrHSXkDL0oo+AeFKH81aUwIiF3005
	 Q4bFg4uRg4/ayedjaeL/XaVmHkhi351i5g4ej7bQ1NQGvkbPuUiPXm6zgPH/xsbg9K
	 WOAXvMzmwV1WkDao0vY/lJvKFFDGuFQ/hYQDWg+2rDbFXkcFBTW/eTCj3ToxecGuqy
	 LYXDuM3PR5DeLdaatQp5uuJziiTEoU/VQoIrhE1OMEfczM7nqyvmlJa4BCBJO6ULAv
	 mU7dgCW8wb/WQ==
Message-ID: <sashiko-outbox-246848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 11/11] mm/extmem: preserve carved regions across KHO
 kexec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suseendran Bhaskaran" <suseendranb@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Dan Williams" <djbw@kernel.org>, "David
 Hildenbrand" <david@kernel.org>
Cc: "Alexander Graf" <graf@amazon.com>, "Alison Schofield" <alison.schofield@intel.com>, "Andy
 Lutomirski" <luto@kernel.org>, "Borislav Petkov" <bp@alien8.de>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Changyuan Lyu" <changyuanl@google.com>, "Dave
 Hansen" <dave.hansen@linux.intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "David
 Rientjes" <rientjes@google.com>, "Frank van der Linden" <fvdl@google.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Ingo Molnar" <mingo@redhat.com>, "Ira Weiny" <iweiny@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Michal Hocko" <mhocko@suse.com>, "Oscar
 Salvador" <osalvador@suse.de>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Shuah Khan" <skhan@linuxfoundation.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Vishal Verma" <vishal.l.verma@intel.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Will Deacon" <will@kernel.org>, kexec@lists.infradead.org, linux-cxl@vger.kernel.org, linux-mm@kvack.org, nvdimm@lists.linux.dev, x86@kernel.org
In-Reply-To: <20261202001946.1226273-12-suseendranb@google.com>
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-12-suseendranb@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 00:27:59 +0000
X-Stat-Signature: 5qnuorrumzy3beidnczfek6wm5785tfe
X-Rspamd-Queue-Id: 8196940004
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796257681-864151
X-HE-Meta: U2FsdGVkX19gGRhU+MtJnbbQbI7vxgwn9D6gSLQZtyeGy3CXXhsfnBXGZkmhflFgaJUHknnOIovkaZETXjCpSDM2fW5FL2AZ22mTYsghFsAQ8Fk5RBuFM+TSDhvK3HBYjJQzgroTYfNQVnTcuHAo+IWU0z0NMlDkVvBrwkBRJN/yl/+shrmReKK6bIunVQWdqBOYG40R4FLQT2L+3ii7ZRMgrFm3FVWKk4FcA0o8W3R41JcYaF/7JgqN1FY5lOrqwZX2UL3QcH5BveqkMiosqqYd8EEMHZHbyvy0zjzWbj/2O3yxuf/MXIz0wsDL42/xw1X5VgzCgRABo5df2aOk/1pAdHkRL4pXPZawTFJodXMZJjFqguCPfS0WrXWB07GUZnNUVhy7dxBGZDqx05p0HaV2ugV1i5ZMsMCBeedzVsi8VjQ+/Ccv/Ftl4qHbIQse2iPEtGvTAmWibQyr+48mJz1b1m71IDKWyVkkCSN6s1BREh+sK91HqM1sDpHskNEr/9bGRjCaQeZko/f5PphPIHkrcxklbfz2vdeSV/Teyt3bSAZ1foCS2enPT3XNACT3/KLgDpNmcTYCDQPF+oQP8TN8fHUpabG0e+2/hZf/FZTXpzHBMVsApciSaIkmUaKTjbBDKsB6AWvgNuYfZjp5FQd2KWKU9kV6Fqzmvz2adEcfwG3wI8LVnugln1OHRLivUPXlvSnYMhSoaJNay+sFS3OSn+LdJEY77827M2R8bi2BzNvezPQuq6PcPNw9ywHaOUL5clwnN3u0PFrm+hCCRJzXRPDEA804ba3LEeC48mERDb4SpQ0hOzwbSC6FHttpl68qn+zccIIpU1Uts/jXvb+JdurlBZXKV2mSxGvkDXdim/KL4MPerz0ouy3jFg1TzX2BoQRqg4HbvDAw/bz4UcIBAeHRZ2vLNxMPV9aS3Xa3cNPGBhG+3KxL5njYPrR1Hw8xWYMFeTKXxiLrVj1
 5v5i42Fn
 hBwvxAchOtRHUQ1K36SaenIsrRJxBndexJC0nvg8VVQ0SGfn5wja/hlOPrThH3/FEQ4UJlOmAm4RUQ780irt+CNlJngXiuyPYNg1h32Fhu1d8wIVRGUV6RvIAGDhf49ROItYTaqHYakRU4JifoW58SnQoxhim+nd/bo1UBSq02lKxr2hbJx5n3+5Su7JBl+E+SQ36OGVsa+lk97z5apSlWccC+yzavT/hSWkRwuk6f4I6cCyLTcDA0nBzf4ztzmTTD5EM+MBEZL4Us3KyplKYediQtGNd4Mm0ShKvQm8MU2pEwgBFB2ofL4EEkZpHmbCEchk/pt5FxDpjEvbV2QItXM5goeFZWe5IYW08az8V69+vtJNML+6pDYRa8VUBPk8//Ig3rTfCLUO3aPmWxioF580N+x1X1w51xsQZo3XugDKpD8gSGQiaXCou+eptw+h5JuN4Eu6UEB/pxqC8+ZK1KxeMXGvWgx/uOFX982GqeUxi658zFtzPOzBJ8YtqxiWy0LMn07+ZWsiiqM1eAuc2Lxf7xCdobaEC3C8x3BGhuygsOU/x+1zYQ2AEWm+ZU+EwpG+lLQZoz8qhZo5EbbfyOPvnwhoPJDfhJTZBXNB/21FYbmeU5uhM670igaIfB6Cx1+KbLXiThf7Za3d6arMW/ZowoHfXqrwayYHO7WvVUWYeeVhM2aS7fqiXR3N+33e54Ud6m7nXrGW7qoxxv0RD6fM35MFoCFmxcRs6LEd4DMCbeF860gUhndEVN6jiaWgsBz1fvT99qcD8cFpC/ibVfRpozBMogPt87DrY5xlVmiIbzghWyllwiw/pRFIilG80zMJY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/extmem: use-after-free in debugfs after kho_restore_free()
- [Low] mm/extmem: preserved folio leak on header error in
  extmem_kho_revive()
--

commit 9f04f9db25ca8f17e991389629e8f29959226fb9
Author: Suseendran Bhaskaran <suseendranb@google.com>

mm/extmem: preserve carved regions across KHO kexec

This commit preserves boot-carved extmem physical memory regions and their
alignments across a Kexec HandOver (KHO) kexec using an "extmem" KHO
subtree descriptor table.

> diff --git a/mm/extmem_kho.c b/mm/extmem_kho.c
> new file mode 100644
> index 0000000000000..53d83fd8b84c5
> --- /dev/null
> +++ b/mm/extmem_kho.c
> @@ -0,0 +1,188 @@
[ ... ]
> +int __init extmem_kho_revive(void)
> +{
> +	const struct kho_extmem_ser *ser;
> +	phys_addr_t ser_phys;
> +	size_t blob_size;
> +	unsigned int i;
> +	int err;
> +
> +	err =3D kho_retrieve_subtree(EXTMEM_KHO_ENTRY_NAME, &ser_phys,
> +				   &blob_size);
> +	if (err =3D=3D -ENOENT)
> +		return -ENOENT;
> +	if (err) {
> +		pr_warn_once("failed to retrieve KHO subtree: %pe\n",
> +			     ERR_PTR(err));
> +		return err;
> +	}
> +
> +	if (!ser_phys || !PAGE_ALIGNED(ser_phys) || blob_size < sizeof(*ser) ||
> +	    blob_size > struct_size(ser, regions, EXTMEM_MAX_REGIONS) ||
> +	    !extmem_kho_is_ram(ser_phys, PAGE_SIZE)) {
> +		err =3D -EINVAL;
> +		goto err_warn;
> +	}
> +
> +	ser =3D phys_to_virt(ser_phys);
> +	if (ser->version !=3D KHO_EXTMEM_VERSION || !ser->nr_regions ||
> +	    blob_size !=3D struct_size(ser, regions, ser->nr_regions)) {
> +		err =3D -EINVAL;
> +		goto err_warn;
> +	}
> +
> +	extmem_kho_in_ser_phys =3D ser_phys;

[Severity: Low]
Does this leak the preserved folio at ser_phys if the header validation
fails (for example, on a KHO_EXTMEM_VERSION mismatch)?  Jumping to
err_warn before setting extmem_kho_in_ser_phys leaves it zero, so
extmem_kho_init() never reclaims the folio that kho_mem_retrieve()
reserves.

[ ... ]

> +static int __init extmem_kho_init(void)
> +{
> +	struct kho_extmem_ser *ser;
> +	unsigned int i;
> +	size_t size;
> +	int err;
> +
> +	if (extmem_kho_in_ser_phys && is_kho_boot())
> +		kho_restore_free(phys_to_virt(extmem_kho_in_ser_phys));

[Severity: Medium]
Does freeing extmem_kho_in_ser_phys here cause a use-after-free when
/sys/kernel/debug/kho/in/sub_fdts/extmem is read?

kho_init() runs earlier at fs_initcall and registers a debugfs blob for
every incoming KHO subnode pointing directly to phys_to_virt(*blob_phys):

kernel/liveupdate/kexec_handover_debugfs.c:kho_in_debugfs_init() {
    ...
		blob =3D phys_to_virt(*blob_phys);
		err =3D __kho_debugfs_blob_add(&dbg->fdt_list, sub_fdt_dir, name,
					     blob, *blob_size);
    ...
}

When extmem_kho_init() runs at late_initcall and calls kho_restore_free(),
the folio is returned to the page allocator while the debugfs entry keeps
the dangling pointer for the lifetime of the kernel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202001946.1226=
273-1-suseendranb@google.com?part=3D11

