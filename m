Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A8F6606A335
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyqQdutP
Received: by kanga.kvack.org (Postfix)
	id B572E6B00EF; Thu,  3 Dec 2026 07:55:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B08166B05B1; Thu,  3 Dec 2026 07:55:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 932C46B05B3; Thu,  3 Dec 2026 07:55:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5CD676B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:55:01 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 032081C3E34
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:55:00 +0000 (UTC)
X-FDA: 85502666802.19.88E2FED
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id 0AB65180004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:54:58 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kyqQdutP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796302499;
	b=nFxa3dnKQLtkTltpAhPPHWa4q9Nw0XAkWAJKMs2jKjOWoDiB/WT6v4/CddXlpfYIiI64WJ
	xcVD/wI+lOCsnTldvlH4ZKEmEMIzs111qrlY4bj6x2IaPMqt6WEtS+mdGK+rgW7Ze54m8T
	aq2KcS9dSLlXJPLEpc8prq7kMZ+cXAo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796302499;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
	b=S6C/645U12GnKFfsbo+YRh/liH9LgqHJxFf38KCpVB/u2Mpci4mumRzjxVxmnopRROtCLw
	xgA6u4aUE+t7Y5weEb3ErwEmrihUNvThA/DqKqwNM9jFXy9BA+UFcw7uOB+ZEfRh/WJWHV
	6C8qLt0ys5VlMHqv3ORVuz9T9dDHZuY=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kyqQdutP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so8830098f8f.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 04:54:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302497; cv=none;
        d=google.com; s=arc-20260327;
        b=Aw8lFhCOKCQ0sTYnAjTQkNmMC4gh8+nkpGEYicg6isv+JIQ9FsuyPQrRzC6scg2fOZ
         LKJAujPehgsVxeGTFpZk9wQn2c8RDLJ4XxjOnJ8Z3cjqneZdvLo1VXicTOAlaOk8MB7J
         Btm8evN6KSrkg31yewNV7nckAuSzyq6ERAgi4SwXEiap2eAmotK8b17q+3b4wRwz/mkr
         wopmnBX7yl+gNvsO+8XN5yeBdlboYYnEs3xrKXq2Lih5kPaLK+25hQZcnSYmKyXKCLek
         KwNCbdSa7aOKYftNqua3GXUM/siKYVaG2b+Witp655rMjbDrKOcG8pfJJuT8yEgLVEmt
         kzCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
        fh=2YP2iUPeIT8whrPjxKyB8ZWbNbGjriVqiIJxwllb2GM=;
        b=FAzA6Chf0jvfmXKBYZa+dtLuYzT4Dy8oJxiT8mCCGQViADDDNDwn2oSxJvHTKXDt2k
         GC3ihcf1wdFZ50mNXSbhyg9zTdbMeETpBKnzewfjVWGsVG11PEtsBXETqy+9I8dAjcJe
         7RUSzRh0HdSFwCD5dxHyEang2Xzq5pMLXpvSm5y/vbPeirpGgRH1c6ISORecBz2u6+OJ
         sO9IvB6NDcSBhJFoZ639t6ismXou3T2BOUr2PRFJrMjbFESoreEs5SgrNQWg0sx8use7
         aed2iLiB6CW2BkVVfxEV06g28OYiWBdQV3ReoEgyk4HhoGExJsUFPEbZ6ntRkdHK++kZ
         A0JA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302497; x=1796907297; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
        b=kyqQdutPCtoaMSZNW785zv3wdEMkzl85XUjK7N4amKd/Ddcjj8IAvXga5jweLvZJsD
         0xQSdft3XBbgkbvv0NBXdeC/j8FokbsNCdPiTl3+VOmxwftxend4U/b1aqAe4WPfhwmG
         5klBpgVZEUCISZt1BQltlnElSLi3C6yh6al/RBsdHbnO96INFOEtg5bT5Q8SJlcpeVPi
         u/8lYq/iqBnN6Au3O5ORjODHdO+Ggffx5/GpDqZ6JyYlktVHr/HVQIoiO7rSPo82JJLX
         LfBO2jb1hEiZq8BClolWiOA8peTFhPHqEETXKBnv6g9cNNCRcpQZBeL11g+O54cbuHLk
         k58w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302497; x=1796907297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0YwPXhQ6l6BwEqkzWdquFi+/Ji4Kwt3kEMTWXW2h5DI=;
        b=nmlW6hK7DM3kImiaYtcYa9ns+UQMd19eQvqBxNPeqnv+dVFrDpYAQV2CDA6LWrugPm
         DWyLfWhMnvChNMCbAvq5p0jXgvy92a5B5BpGM3zQlFMvO/mCFGq2f92X1HHzqxdo1zn6
         IQJT2lNTz7hDJFWwoeTBVA+eyxZVfM3nQXbotEJ11asnKF1rKCCbETRqGM/6fpEm4F47
         GSMLcjCuQBZpY3MiLDD8qJMqrZ3ZiJW9yAOKcSR3ldR16AEOmcR22I54ilrgZbu2wnsw
         LMoFSCb5yjnYtk7w4wquRwU/aSpuaDOgv+kpxQ36hzrF/ig9bthyIV8mWunT0UyGyBNI
         iv+A==
X-Forwarded-Encrypted: i=1; AL+hErHohm1pKXxqNRnxptUDXnjOCbe5l/F5MBuqZ60dgQ4DwIyl2fsTZ5bgWG4HHfFyV88le77M4wP4TA==@kvack.org
X-Gm-Message-State: APuU4Z/WNFZgANajHGYNoqOPCtVehrCBXm0fG3kWtBPiSTLUoKLfsTCu
	0s9AZUxI9WA15mv7P/cASDueKUmP8cDlmJhleMxAAeNtatEbOV8uSr7sxs80s8WmHBsKsmGBaU/
	cDJVLZYJciEel+AJk0VkpQByKcQVQ2oc=
X-Gm-Gg: AZFdTZc0H4SMw9E6MKtTLsM16WA4F7A1R3VejpHEH6fpWSrwvKZt4j1l20qbSljIZk6
	2eN2jaQ73bx9wQdImq+J6i5byPkDGC67toYM1ca7wGV4XcX7I+3Pqd3by2xJ0mXJe9wUNBswscP
	rLufK7JH9Duu4WA7F1NW9l18NjVYuWCSZj9zsCkeC9K9RyDasVJd99Ce5grEq36GPiRwB1Sluel
	KAEHIuJMb03g4Gq47yCKxlA7By6xC5Vm5jiS37Oh1jF+07BgPxVyxSDZdx+IOiMs2D1WXQ2SW4/
	fmnujeitAjNqVsDrJpu7aZfByYMl+YksI25ATi0f2s8x3oOLt7dsB4/Z3dy5fXYFS2QvUpIQKO0
	jgRTi6AycOliElv5z13nF5VuEX8s3jrkEMJMAig==
X-Received: by 2002:a05:6000:2dc6:b0:4b4:55f3:a7d2 with SMTP id
 ffacd0b85a97d-4b455f3ae70mr82871478f8f.54.1796302497373; Thu, 03 Dec 2026
 04:54:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
 <20261202091212.363755-3-jiangwenxiaomi@gmail.com> <sashiko-outbox-247456@kernel.org>
In-Reply-To: <sashiko-outbox-247456@kernel.org>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Thu, 3 Dec 2026 20:54:45 +0800
X-Gm-Features: Aa3M54rakUljxorJ6yQT1Oyx-igYylgZ1oIsYR6rOOL65jA_9_u-eSpiBN-1Ytk
Message-ID: <CAHKocdHKmBkypsMW-D72YhZ7pdQTb6ZS8s0UbxicPUwarb7qXg@mail.gmail.com>
Subject: Re: [RFC PATCH 2/4] mm/vmalloc: add VM_HAS_HUGE_VMAP
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org, 
	Barry Song <baohua@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, David Hildenbrand <david@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Leo Yan <leo.yan@arm.com>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, kexec@lists.infradead.org, 
	Wen Jiang <jiangwen6@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 0AB65180004
X-Stat-Signature: u3qfgexezitxsorzu9sxr61oy9ebozir
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796302498-790207
X-HE-Meta: U2FsdGVkX1/izpytdE6ZoBiO2u/6IDg2ifoRitZfKtqcMwzSlYJ+QKy6mX4SkmSQZT24COL5Ks0TmtiGPOZCgckzMVmOSkBf84FJrycZcor8a5KFAQP0erShhJgW+RdNIeWI6i28KCOA1KmbPhPQ5e14QG7iVK5S5BERWYpSqD/EfhsmqMHUfq+qmPqe9nc433Dwzzof94uXsy9abJiSA6Y44iNRzaC3ROXbHMzQ3vPdskH46b/kUFc5LZhaWitQTt+MdF4YRXaJDWOAEDBPUjFt3b4hg46I4OR8p44ZXklRX9DyUeCy3RauZG0Jhl5LWewDysY7USoZHDXfdkiN4JVp5606XwakHAji65Rz3yv5xH1LO3uepygIlEVwtl9HdkNJm4Uao83zkBrcVTbiSUcY0LFChw1xSPBkWA+OOkwk5HPxkOzC4cvhjNUPbXCbEAILpiE9vycSoMf+pgE7cfx1n5KLjVnk/gStu8C6bE6WOvQcPu03k9yJK2Q/SlVeFl1neE7EzCFLxhiE8b1+IPw6HS1Stfebz1dS58dcqq7Jyrm/E8q2ddTVN8q1I6iv76dHo10z7W0/S9qxpYbdwtgk/NZdw1bCfPsOFqi4MCQ+4xeLals1X9hjkKqWG2RpVjz86DNKlUqqrusv8VnePxo3u0+T6p857VfRbbYLNFC36KGF62aB/u+hh9S4vtQANItc8wL6KLTBhoCGFPQK/H3MivL2CUnXnEuozbK2o7pWoD5958vrqE7AN+4X+8wRnh5Ja6XWudv9/xsS9H9vuAxpnrJqCxp8LZ1QJjbQ5X+1fSKhdwu5zZVtNYI8g+DfvqpIoenwz8vCl9T1pJwDoQYaLY9xRbwkExmsNwq5ui8euUEdOZB436Hbn4AK35cMH+H8tnd4az/78/THmcfKUlR6TihIYTFfZaC4QOh2QJT2BYIbeuauWaExFjWdEzAtsmnXcRM3mlLT3RjSjXr
 JkqOxoIn
 dsN2YmA1+HvK//WrLupcbdq2Rpg9PLTpHRnO3ILODpnzZJ9F9HZfrTiGV0Z2YN8GzK71yogSbhfLxnhK1cqhBZYly2n0ORuDDa/em+2xvzdBDTKQaWEGodyjfkweoOhIQE8VFJsOsz0kkzcUsVwHidulOBvh30HEHxwEb59yugRjj1cKFElso+FdAiqv70uuB4Yw5rKfNgKFh9rVbhg+rI6QQVBIXnqGyw/aLpKc7Ewo/Zp7IWOkM2wEgAjs0AEFeROByCkaWSTYPfzhv6Cp693OZIqFEtutN6XfBgudtRpYsqrKOHWcTi3Pue4hZAsLK73CJ5fRpKixbl+7BSnfDOrzC9zQRWZjkgBxHCk1Rd/yXMFnhA6epX1iKCDz+nQUDhJk5WK6qpzlazO/mp2GM2kotI+lPa2NRX3xC7P9YwgzN+RXWf1Dfp4tUMrlZcNZqrdlAVFsV9LI39gcdsWEzA1g2op2dm/AtopJTUnLjHbOP5idYJETDROhF9gw6LyLrSkKos95+pRt6NSXIh+CN1hykztGmmydSXXRtiCFxeMFBPW423RlTp+H53K6Cf4yaqmTq8ru23JnjK+gUbpF4U4Qac4JEAM6xtPouiCF8ScYSTlSuo3Hz2f1zGQYxqgabRb/OqlYlFRhhtF5sI2CHGzG76/FQ9l7BulX+CG9HPaO31TZIqis+IRh0ZPjuuTWxVQIq1i4U/z0lwDytMR2FBHAeZDrLj0FO2f7cdyJEs+T9MG05VBkXGx3dYFWG0X+5siCHkobPCxTQmOaqNSgrkxg/hZ4kS/14D1ovNtPIIlZIJVaZkvSTaVDttmW+AWOKY2vgnMb7+GNSlPbt3McPf32hPOqZipsSYDjqK4kK4w1IOQ8H3XzfQFbkQw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 17:26, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] kho: missing VM_HAS_HUGE_VMAP and page_order in
>   kho_restore_vmalloc()
> --
>
> commit d2fc3c17bc7bc213d515a16185a8e014dcf7b7c0
> Author: Wen Jiang <jiangwen6@xiaomi.com>
>
> mm/vmalloc: add VM_HAS_HUGE_VMAP
>
> This commit introduces the VM_HAS_HUGE_VMAP flag to indicate that at leas=
t
> part of a vmalloc area has huge page table mappings, and updates
> is_vm_area_hugepages(), vrealloc(), and KHO to use it.
>
> > diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kex=
ec_handover.c
> > index 42c6609a1766a..c2d5823b498a3 100644
> > --- a/kernel/liveupdate/kexec_handover.c
> > +++ b/kernel/liveupdate/kexec_handover.c
> > @@ -1288,7 +1288,8 @@ void kho_unpreserve_pages(struct page *page, unsi=
gned long nr_pages)
> >  EXPORT_SYMBOL_GPL(kho_unpreserve_pages);
> >
> >  /* vmalloc flags KHO supports */
> > -#define KHO_VMALLOC_SUPPORTED_FLAGS  (VM_ALLOC | VM_ALLOW_HUGE_VMAP)
> > +#define KHO_VMALLOC_SUPPORTED_FLAGS  (VM_ALLOC | VM_ALLOW_HUGE_VMAP | =
\
> > +                                      VM_HAS_HUGE_VMAP)
> >
> >  /* KHO internal flags for vmalloc preservations */
> >  #define KHO_VMALLOC_ALLOC    0x0001
>
> [Severity: Medium]
> Should kho_restore_vmalloc() also set VM_HAS_HUGE_VMAP and area->page_ord=
er
> when restoring an area with order > 0?
>
> kho_restore_vmalloc() maps the restored range with vmap_pages_range(...,
> PAGE_SHIFT + order), creating huge page table entries when order > 0, but
> never sets VM_HAS_HUGE_VMAP in area->flags or restores area->page_order.
> After restore, is_vm_area_hugepages() returns false and shrinking the are=
a
> with vrealloc() attempts to unmap tail base pages inside a huge mapping,
> triggering a warning in the vunmap path and clearing the entire huge entr=
y.
>

Sashiko raised the same point on my local run before I posted, and I
left it alone on purpose.

As the comment says, kho_restore_vmalloc() recreates an area from
memory preserved by kho_preserve_vmalloc(), and maps it with the order
recorded there, which is the page_order of the original area:

  kho_preserve_vmalloc(ptr, preservation)
    preservation->order =3D get_vm_area_page_order(vm)

  kho_restore_vmalloc(preservation)
    shift =3D PAGE_SHIFT + preservation->order
    vmap_pages_range(addr, addr + size, PAGE_KERNEL, pages, shift)

So block mappings only appear if the previous kernel preserved a huge
area. None of the in-tree users does:

  memfd_luo_preserve()
    memfd_luo_preserve_folios()
      vcalloc()
        __vmalloc_array_noprof()
          __vmalloc_noprof()
            __vmalloc_node_noprof()
              __vmalloc_node_range_noprof(..., vm_flags =3D 0, ...)
      kho_preserve_vmalloc(folios_ser, &ser->folios)

  kho_test_preserve_data()
    vmalloc_array()
      __vmalloc_array_noprof()
        ... same path, vm_flags =3D 0
    kho_preserve_vmalloc(folios_info, ...)

Without VM_ALLOW_HUGE_VMAP the area is mapped at PAGE_SHIFT and
page_order stays 0, so preservation->order is 0 and the restored area
is mapped with PTEs only, which is what page_order 0 without
VM_HAS_HUGE_VMAP describes.

> Exposing and calling set_vm_area_page_order(area, order) in
> kho_restore_vmalloc() would restore both fields.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202091212.36=
3755-1-jiangwenxiaomi@gmail.com?part=3D2

