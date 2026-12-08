Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED5D3606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 03:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=d/fptEpu
Received: by kanga.kvack.org (Postfix)
	id C30D36B00EF; Mon,  7 Dec 2026 22:44:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C08586B05B0; Mon,  7 Dec 2026 22:44:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AF77E6B05B1; Mon,  7 Dec 2026 22:44:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1EC716B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:44:51 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 06D53120B67
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:44:49 +0000 (UTC)
X-FDA: 85519424298.29.D1EE0E0
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	by imf02.hostedemail.com (Postfix) with ESMTP id 2EE028000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:44:45 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="d/fptEpu";
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796701487;
	b=G4QkNfR4GMSpbWSbeNT25c2wVRIPVJiMmHQDVW8tUubNJN8nYIPi11qHSDiyYgG9oXsv7t
	vEXhhJmn6zbrPPUM7wRCMX3KxxD61+T9abWguAvLem1Sa8uJmbTxv0Haq3Pav+uiRVKpAJ
	N9GzbRsiVPOv0Nl6UD1vwFgTJB6peJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796701487;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=xIOY1Vj5NNlLv+7E5+6FKq7wUc2wrqeXcxSk2wbPR/Y=;
	b=sEsDiK4wTUpb0q6mQBD1TJi62NtDM1ViOhrNxqIMLCN2of+FmARmkMCftdMFSbbGd1awcM
	rLdL/Uq/E5BFrNpExCgeHXPl4S74djgVntratA9A8cLbIHhfgB8Vz1kOur+gpxrAUAbECx
	4VzqCJSKLJtsrGeysr12TgD/Dd6Xl4s=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="d/fptEpu";
	spf=pass (imf02.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1083388b3a.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 19:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796701484; x=1797306284; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xIOY1Vj5NNlLv+7E5+6FKq7wUc2wrqeXcxSk2wbPR/Y=;
        b=d/fptEpuuX+PodMiLk/L4PVp6hveTzLx4+FkFLFLo+2BWo95eY6yNxt3FDhc4kAGHF
         v+j/hcCH03IxPNW9zFuRFVvuNAdUNzwOt1i2TfaRPD6U6MPpvKf3/tekUryGWi3W8xbh
         mwgVX9YPXVmH2aBxtHYrvsOIU7uWbHWhhFVYyOZYHztE5PzWzd04NaILAz5GBIY82nOe
         XQzHmEcANa3DmyikxAEHOtPQsAvG52JK7Vn22u9tK12rnqeETl8B08AT8HtDEfjexjAV
         lVi6B9BcG5nAlsfpSmBAY8wDeS/3JVsFmXxS+igams+aa/QYR0ucDhMINrIxBHSjmoM5
         eSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701484; x=1797306284;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xIOY1Vj5NNlLv+7E5+6FKq7wUc2wrqeXcxSk2wbPR/Y=;
        b=E1r28/MYvr7McUn12IuNbnBA00FAF6SOhcSVAhFe1gxWat+NeBPtoKbqT60YkMm37w
         EosMpqtMC26iGq5cnYHndonV/6ODhB4a9kpQLxYTi39428gJqnf1eC3/slwC0c/Fgef5
         mdDZO+F1qcvMzbyRuKD44w7xEhILIYj03kaK/KB74Ngr0EaXWz7I9EHY2PDRHl6OxkTg
         QSc965dizLALuobtKvWj6PbGxovX6Wzqy5JknUxsKpJBfyaqWT+YY4pMhRcCtFvUZYdK
         Vc23EkzpZESn1mdKcT8bwo6kPCoVwTTi95bqlpXmm9MEgAjPEsDdxquuTodUSpoHGxOP
         KP8A==
X-Forwarded-Encrypted: i=1; AL+hErGYykuITdMpoyPNmT1Ix2NxKsPMwRq/FELMpWyrMgljx29Jx/RbSwHqReXSa7md7Rn/0XH425pWkg==@kvack.org
X-Gm-Message-State: AB4q+uF4tw2iE9a8Vb/XdOlUS7ZHD0N4Hr+MPEXQ9M4PoJSG2v/aFF0G
	3XU4gMBZtctHRTrjxX4UKFr7VoBaN2CuWc2RKmstpdDGHYJ9d/+JEgKwDsDr7YjCinc=
X-Gm-Gg: AZFdTZeYHuXmciR+v6smjcLpqPx8UKMQdTMvIJpWzRN44R+d9nRztKAzYO8V2uaY4yH
	WsmGVVcTOhonPU+LZjSt4ESKbVwc17/6LFWb9EEzfxgaJwBHxxfNg47PWvyc95giDls3yMPfd3B
	r5FbDKz/WKgMTd13Z0iosvcysesOtfFFkAg0v531IULpDu+LZe3fuLJOVp7f8JAkdBh2ObrxZ3p
	Qm9zLeg/44mJFSIvEFP0yIblfyp4gVhG/prluSnQ2bYhE6d43P2yyfJ1FOK8DrYq6C9LOwRzt03
	1arD/pMYHCyJpCOmwYrI2gqaCS/FtFoffAghFvbtgzm8lgfodmLpdXcjKmhQTK2VkoUmYElMIho
	ygzooPYVi0zmHubkTAEvjIvl+04wFTQ59gjn/tAqN+bOffeH8rlLlurFImKlCVuVlYUTvFShn6w
	95a7QPX1Ok1VmnkCNeUrsvhozyzHaCb1MYsuQNcoCzRCnniI9YNZbEgZIJ+Smwm74MOyhv52Rss
	ccXiJowdtBiwGGznyzX0qI6oomJrA+B084I9h+lMsaNoEF6gObWiXAkE4DNAM32YdtRJyBdPbOG
	xNSVYPsOUE00MJ60KNqj0RC7xvux2HIjXXrY6MKzMLO/0WFU9vyz3Ja8b1RzxkVhIINp9qPo
X-Received: by 2002:a17:90b:590f:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b5e067ebfamr11483246a91.36.1796701483679;
        Mon, 07 Dec 2026 19:44:43 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.100])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca72sm1925646a91.4.2026.12.07.19.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:44:43 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org
Subject: [PATCH v4 0/4] mm: Track vmemmap optimization state in shared backing pages
Date: Tue,  8 Dec 2026 11:44:27 +0800
Message-ID: <20261208034431.2106799-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2EE028000C
X-Rspam-User:
X-Stat-Signature: ouxurzfqzpahe4tnktddyr9ip5tixkqs
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796701485-618967
X-HE-Meta: U2FsdGVkX1+bv9UH0VIgLmzY3g9WDzIxabV06Ijlw2OfA4rJK9VzeG6bOeY32ZiisGpnqbog0dBND8co6xQ6bcDgoOyHM0vgFDpaot8u8k4ZMjh+OeQ4wKNVipMbtGjnwGRhDSFPrYSGLi7XMDW7B+jIX0bIvopYTubmTKk/LWtKeunTkPyVdxSHdO0J3gSW4pl+b3HfyC453IEwhvknJ+eEeacy6UKar8z6PJh1NzJXGqwOVqSKKeRKuJKyCwWWLRVMm07OvQz/a/ndO1mrDnxRAncQJe+lRCfG1N976hWKypZlfv4Sy5RZhGzj/e2JbdTRB4zL5BGFkrV34/Riwp5pKpUdzlEdnST/aNS/m4jRIq0XUPpDwvjQyUfbjcPR8u6dsurK38PPEhFdVTQuTS+t1YH3WhmbC8KgUdDE8hrfBYwaJNJhN5IZuoI12MGuCnPmPl3cOfRfQV7pqIlm68SET21aoWzg3zhmOzKQK/viKz/EyemRQoZwfwNJO07RpKrXShvR2CGvXOE4DvZGyzDg+GRr5l86gCS9n6tQR/AoQLnxKkDyGzUgDRh7Vjd40FxUXpj9lCfX7NYs4KRlnmOzL5bXUa+2jmCUUryCV6vAyumis/cTYmuw8GUsQtnfv19TF6Z2SvKIgOy1jYtvXI++nNS/ZbfPRFrfIsN1FWrLKlArHyJpiUzTunTjJXWUI0juyzCfkmUd4ISmct1vMe/7skCruqo6xR3roNv4XcC4c9dfk6Gwz1o0IbQxQmsysg+rpkABzBjbcRUyPJdb9z/wDNekla1IFS/QkPbhhDWufyfEONeEWDBbmEZSKh6Gs5ci14Mw8y7KzEi6Mr06lD47+xVF0nULDJH9YfbgVwgl9JeFbSaHFYYRWEuzB4YEdlC8q+FJygxrWuVL5NDmCi/96oIj5kxGu1PbGqq9qERMRMCFGL+HV0TQNh/bnpzytVCEPMwYzGUKZbWuhsx
 TeDNke4Z
 RYCkUab1zCBXCZEIysu+CE93ondO0n4D5HI0QuV9XS/zRh6J2MJ4/fwPqjsn7ksjLZwrAui3eBnmxPSExZcWXYM/aj8fzojRE2d1vebfjnRZTMBzpUSMPyL1HRXtt+/v10VNdZWSTW+2Ke1J3zL8uIKsfGd3j0byzgxcXVR8aGLz91szEwgr6PvJx/vxm2l4MVAU+myCnB+mibHRONeqjBSmkBhjKGZPBz+tXEtrNW1bkvDr5vlPJrc27qu785lUAy3UMfJX436LyE+8ZHKABZVF4PACZdhiSbCmuySWjSrUbXv/KDKgSKuPm/FzQIcGAOTjsghavFLoEsLVhc4UVjHT7/NpipyhW5a+CldrRE1HRcoqVkSvH4GA/6pNA8YGt36JT1CMOxBXcc7nxGYepsnSptPd6NsLIYpRZOD2ln3Vzl1zVK+6FA7tRtWZDKLl+tXdIw822gYxUG5idpbKADoC1qTE7jJ86K2Wo2mwEb/hx/mu0hcTFz/CpSt3DfyK2Hfa5e46Xvoqn58y4hGZNBf1jwYHh+2xyti42JfeAyjgdxIofWVP7qhsUJA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Folio-based vmemmap optimization currently requires HugeTLB to maintain
HPG_vmemmap_optimized separately from the vmemmap mapping.  The runtime
update is counterintuitive: when TLB flushing is deferred, the flag must
be set before remapping so that it is copied to the replacement head
page, then cleared if optimization fails.  Boot-time HugeTLB setup also
needs an explicit transfer from section metadata into the flag.

The same representation is useful to future shared-vmemmap users [1].
The FS-DAX prototype currently determines whether a metadata page still
uses shared backing by looking up its vmemmap PTE and comparing the mapped
backing page with the shared template.  A future revision can instead
test the common flag directly through the vmemmap address, avoiding
page-table identity as the state representation for shared metadata.

Reuse PG_owner_priv_1 in the first struct page slot of each shared
backing page to record the optimization state, and provide
folio_test_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Patch 1 moves MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h, which lets
vmemmap-optimization.h include linux/mm.h.  Patch 2 makes
xen_page_foreign() reject compound pages, a prerequisite for reusing
PG_owner_priv_1.  Patch 3 introduces the generic state representation and
query.  Patch 4 switches HugeTLB to it and removes the private flag and
its explicit state updates.

[1] https://lore.kernel.org/20260903122128.12264-4-songmuchun@bytedance.com/
[2] https://lore.kernel.org/20261205121205.83068-1-songmuchun@bytedance.com/

v4:
- Patch 1: Collect Acked-by from David Hildenbrand
- Patch 2 is new.  It makes xen_page_foreign() reject compound pages,
  since PG_foreign aliases PG_owner_priv_1 (reported by sashiko-bot)
- Patch 3: Add the deferred TLB flush note to vmemmap_restore_folio()
  kernel-doc (suggested by sashiko-bot)

v3: https://lore.kernel.org/20261207060713.11094-1-songmuchun@bytedance.com/
- Patch 1: Drop the unused RISC-V vmemmap-optimization.h include and
  update the description (suggested by sashiko-bot)
- Patch 2: Replace PAGEFLAG() with page-only accessors to avoid exposing
  invalid folio accessors (suggested by sashiko-bot)
- Patch 2: Rename the common query to folio_test_vmemmap_optimized()
- Patch 3: Use the renamed folio_test_vmemmap_optimized() query

v2: https://lore.kernel.org/20261206081324.8274-1-songmuchun@bytedance.com/
- Patch 1 is new.  It moves MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h and
  drops the LoongArch include of vmemmap-optimization.h, fixing the
  circular include that broke the LoongArch build (reported by
  sashiko-bot and kernel test robot)
- Patch 2: Move PG_vmemmap_optimized to PG_owner_priv_1, since
  PG_owner_2 aliases PG_anon_exclusive on THP tail pages (reported by
  sashiko-bot)
- Patch 2: Document that folio_vmemmap_optimized() returns true only
  after the TLB flush has completed (suggested by sashiko-bot)
- Patch 3: No change.  The race between folio_vmemmap_optimized() and
  vmemmap_restore_folio() reported by sashiko-bot is fixed by [2].

v1: https://lore.kernel.org/20261204065009.1392156-1-songmuchun@bytedance.com/

Muchun Song (4):
  mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
  xen/grant-table: reject compound pages in xen_page_foreign
  mm/vmemmap-optimization: track optimization state in shared vmemmap
    pages
  mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized

 arch/loongarch/include/asm/pgtable.h |  1 -
 arch/riscv/mm/init.c                 |  1 -
 include/linux/hugetlb.h              |  3 --
 include/linux/mmzone.h               |  2 +
 include/linux/page-flags.h           |  3 ++
 include/linux/vmemmap-optimization.h | 21 ++++++-----
 include/xen/grant_table.h            |  2 +-
 mm/hugetlb.c                         | 15 +++-----
 mm/hugetlb_vmemmap.c                 | 55 +++++++++-------------------
 mm/memory-failure.c                  |  4 +-
 mm/sparse-vmemmap.c                  |  6 +++
 11 files changed, 48 insertions(+), 65 deletions(-)


base-commit: 322dd7b72d346339df1dbcb3fd48a9842b8fa2a0
-- 
2.54.0


