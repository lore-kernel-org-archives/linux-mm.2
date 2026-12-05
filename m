Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75D29606A333
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=BS9Q1pD/
Received: by kanga.kvack.org (Postfix)
	id EB30B6B00EF; Fri,  4 Dec 2026 22:26:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E63396B05B2; Fri,  4 Dec 2026 22:26:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7DB96B05B3; Fri,  4 Dec 2026 22:26:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D9416B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:26:53 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id ABDB61401B7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:26:52 +0000 (UTC)
X-FDA: 85508492664.02.BBA0134
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	by imf15.hostedemail.com (Postfix) with ESMTP id D6EE0A0007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:26:49 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="BS9Q1pD/";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf15.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796441210;
	b=EOF7pBnfBowM0O7fTe2DkTvZLP+UJZVKJ+aoa+xeh5owoQT8IaI254mgj48uZUTtgDSdhX
	gJawEPofNR+dJjo6wdMGo3zD4RFBJAY8EWjKI1d97xnyxKHg9I4n948F0w27aDc3wSP15n
	n+kSgkeBN2i6b6Dot/xOBYlDKzy+Fog=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796441210;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=QrtnfWaxQBcbM88dCwiPbWSGzluTIZgonWeFE3dWkcY=;
	b=iCP5/VOXjFnEp2HQgejdYDmov2mx22McGBvr3ba2lEBdV15H4XlOU8m1pdUtMEMMdBk34/
	Sumnqx+Z0CgGsQEiKNJ0JeLoki8k5iCioOj8OWaz3hGt8GLY8KhyludWNVLVlkHBfKcAUu
	TOn1DRRIqWu4VpHhljAbgrZtDd4HXHM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="BS9Q1pD/";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf15.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so821767a91.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 19:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796441208; x=1797046008; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QrtnfWaxQBcbM88dCwiPbWSGzluTIZgonWeFE3dWkcY=;
        b=BS9Q1pD/G34HmU1XPYioQuP3V1D31s2gcMJtf2J4Sp1mkzNQsDM+ssLLALJRR22K5Z
         jw1qdAPTu9/rT51c1sAEqqcv2OxMGGUSVhB1g1vy9a8IMYAZEwpO0jaG+30SKMzIBet/
         uNBQiyjA1ekT0x8uKzQObZRlnbxeXJwnLqM52K+QdVDjvcwVWlWNdFCzfby08QezY2T2
         NWItfYrUsqO+TGCGWDxr/MSky7nEzQwSWemFsaGB2bcDZYjibNnzuVL3tmwxod6Wb03w
         vbMYT/Imq+pJ7GJNHgljjxcorRr43tJC11Y5EhuG9AXgjcey77WfQv1jZEKvmj/zHrIP
         mUlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441208; x=1797046008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrtnfWaxQBcbM88dCwiPbWSGzluTIZgonWeFE3dWkcY=;
        b=k9V3kabM05Utskeaml0S56vkY8yvR6RNMXJQnOLtUfiH0XXlW91ldHBtqTeJe7lgux
         UvbT/EdE/b9Cidf1pz8+khp/zJ5ONuoYbIOVJYFsFZPqsMofwQrYmBBoo+4zKguhgRNO
         KKOoXtBr0sd+cm92D3grmnP22/Weimjo93RHG5gI3QolLEUjocNPojhP0uKU8u7QDucQ
         +qjUd4ugkF0fHwchgm6mdwrCenDub5okSis0DxaX/glGYoXhPpXjWSxTPXMQolEknZ/d
         ru2aglo/l60u00ezSyHdNeMIa6iGDN6ugviLOkP/pkATu6XfkhxJWEzW1FYJZ2wftHMj
         ntzQ==
X-Forwarded-Encrypted: i=1; AL+hErG7n+CM6AAn8ZmGzu98/yo39NHZngi91WZctiaSgYnOHrMX7IzvO+RC5y9H6lQdZr+252wHlsdOAg==@kvack.org
X-Gm-Message-State: AB4q+uFTu9gkIWEdMbAyeFjYe+1qM7SRFoD/AvuloFfJeO62z50IiP07
	uKp5wO19RS6yexzgHW91jjet3BdPNkKCrMvfdShK+6t7rwEYKSroV1+C4Gh/SJ2cA6s=
X-Gm-Gg: AZFdTZd0m8jzRJrAnxfznZAQLkbKiye3fPCOAZ+GUlURoCylpjhGNeTKWgHylczMenS
	LLDmYRKB9k51+ztCt39xz2VguRrO3xlfoDIb2tvV6B5gK7vI79fIRiHoTZn662NV+tisa2eTCJX
	OvD54kH1et/IaryZkOAaOkOScaeSt9jy2gcc1/XTL1Hjrvg8PGZARI72+/2ASUIg9JeF8SbM+mx
	lunCCrH3tvThBSSQXuBhSeRhrkNS328u3RjEHD7zhj9yVrjDYphjIaCJZ2RWQBXupPJooaYVmGf
	P3FnZUeEOVopvVRLB0A6OnTRO4uI5uQQsey/UwH4WLKkIKS4iA+oXBz8ycY09T7vXGSgmdMqyUW
	PTWmJquqoiyuICYaK/0U/F1MBsIHrgMDNGAnet2yuzILI4TCy2pEz9dfrFsQBQBaEoHSg6Dam7i
	GiqrWIYaAx5zmSX5pEiZan3LLJ3jrxNS6ofh/f4YropMW2JVSAzh04yEedqEsGReIFrJnXQMftk
	crhaYoyGqyMei1O+6jtyKmnqMVYcP5hRihnMJpDkN9PVyUl2m6+Yvdcoq+10CUYjSCGzXMIzHKw
	plQaqf1MmTBW/r8Siqjg9xVrQLo+PU0lMSkcKs1j2chbiPM16kAZNXTOloFb1LDeVYIBYJVu4db
	b
X-Received: by 2002:a17:90b:3807:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b5e0657961mr3697382a91.17.1796441208292;
        Fri, 04 Dec 2026 19:26:48 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:bdaf:c63b:725e:ac60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm12774893a91.3.2026.12.04.19.26.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 19:26:47 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	Muchun Song <songmuchun@bytedance.com>,
	Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
Date: Sat,  5 Dec 2026 11:26:20 +0800
Message-ID: <20261205032627.4745-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ji9i3q85otukzwcxsdsd1cjxh5nhomac
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: D6EE0A0007
X-Rspamd-Server: rspam07
X-HE-Tag: 1796441209-400124
X-HE-Meta: U2FsdGVkX19nLZtnt1xm+kACzlcg+C0wJ+YqqQlH1WsbIHF4qClPAG8ogy5yzDGE6C5O024vfKpN4Bi8x9z3IH63bkwl07fZri8VuaaOMU5moND/CQfziyGgmpCN1N3o/OGEULp6f5Vo9xp5srpDZ31elKayChPqczetTCVBCZqWAg/Eq77L+nVk6R3HhrhuXn+xc0RyLs8OTZf5irlIO+pNOM1bDIChFXUSuv+cI6PSZLWTQO7Z9MCvM2tFvisFfNWUHbsntni25TX/DSAE5bCdnRbetKWLgSNC0b6tcmPw1AOYoK/NBq92Ai9qWjCS0DeN1kmq11zgk8imNqImd0tYOK+wNOpOtpTxsxoOjmMTNI/WSmmoPdF4/Cxvjg2NJYf5UHDcNzbTHSoU/IOVyGou24g0EsP+N3V/bNMmMJqIbXnK3DtDimVobgcm3Zw333p4uMSm3rMY+q5QkVQ3+TU8yzLM/MO/409Q3Vue3ft1BnCly4H+V+7qfPprQXrpKeEV4FaV+MIngPvEQcIAJ4UDxAQnZgXG6IYU1eEuKAwNpk0UknjYGINeRlmz2yBA8hf1QppKHFf0xf5dzbaOqWlJa+qgorSWKbI3WzhL8CKYMD/HIwMdyBajVBB1Yu5gNL1ULy1rxo6NHRVCEz2f3VXIyqUuKFxWfrRWaqpTszK3PPrNO1bdlWBTc+k6elm9u7g6DRKverXom0e7eTt2CZ0jQguzqxYc6Ms/Eu9nXbvxG/tnyKsbvDvREhB4T/QWUTdy4ImO3/CpeITBMgK+dWk9ltWd4snr332s5FcnUAsAsgTRS5nVrTmw1rlWBTTWJaPut03uqDguqRKmpzuKCZOdMLs6Nj5kPtgOCyGTL/zgELAJ7WVAB0JgrJHTybdO+ksKHYee3NP1ngOC11yOksbUQOBXYkdQR4GGYJoFKj4z3Ibi5cfe0gi94HZE+lKTOSgDkfYisJBPOeVCTpv
 D+yfKIxy
 R2S+X9GMCD23XFpsRIg0TbzgQ9JvWeg335NFtonXLx/HpM3mhuj85gIaQ/4UXR1QB1kXY86CdvfscGx1Dr1deKuWfWnSwmQ47DARUWgPpDols6L/ba4h5vAuOnjKboo/tMm7y5txkojZROvW8Vjju6bJzItd2siwAloGPHbdLNYF/lwQzZNQxfvHARX6sRFQJ1n+4VXh55nvvJ2nJKUY2N0j/d4v13p4X9fkR4WjHjf2fsP4cI7QGNESjxIhoqxJ4fgYDmepYRWNrtWTrfwOIzFiAMfWejzOzd40nisNsYdn/gyC+CCfLr0oIdP4peM7pgotCZsaDNq23tnv5AKlT11UxTtzkyJWHAqOqjwiJtFkSAiIP22y/ue8bhvQ3QprD4tHLHb/gaoU9Ggk0DHNxXFmjWyYO8n3gMBFmks5oFT6+VWLZsa+twwJ8dmQJIdEZy7WDKfQZEBtEohWTnXbzZaO2p1XAVAQHoG2lvOwu6Tgsb9FCat5XrSBfgFzF3S6Ufosfjah3KyRWT1/glZSN+8jtL+Gknn0akH5Ug61W2nSoMa3JgYEWgg3XwQa6O+L30Kw1lEz4wLWG+BDJI11UOnxs9tObewOOpJFrXbp4xjnXuA9Nu+iKRJmql7jRXSjpU/yzTKSRYwSSEZs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC radix currently uses a private HVO vmemmap population path because
the generic path lacks several properties it requires. This duplicates the
generic sparse-vmemmap page-table walk even though the HVO layout itself
does not require architecture-specific handling.

First, PowerPC uses the regular page-table allocators for runtime vmemmap
tables, while the generic path uses vmemmap_alloc_block() for intermediate
tables, bypassing the normal page-table constructor and destructor
lifecycle.

Second, with 64 KiB base pages, multiple sparsemem sections can share one
vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
the expected shared tail page.

Third, a PMD-sized vmemmap mapping can also span multiple sections. An
HVO-capable section can therefore encounter an ordinary mapping created
for a neighboring section. The generic path rejects it instead of reusing
it and disabling HVO for the current section.

Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
ptesync once they are set. Its radix__vmemmap_pte_populate() issued one
for every PTE, while the generic vmemmap_pte_populate() did not. The
generic path now calls flush_cache_vmap() after population, which is a
ptesync on PowerPC, so the per-PTE ptesync can be removed.

This series removes these restrictions. Patches 1 and 2 address the first
issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.

Patch 6 is a standalone fix posted earlier but not yet merged:

  https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.com/

Since the final conversion removes the affected PowerPC code, carrying the
fix here preserves it as a distinct commit that can be backported to
kernels using the old implementation.

Patch 7 then removes the PowerPC HVO page-table walk and switches radix
to the generic path.

v2:
- Swap patches 5 and 6
- Patch 1: use memblock_alloc_try_nid() instead of an explicit memset()
  (suggested by Lance Yang)
- Patch 3: warn once when an existing PTE maps a page other than the
  expected shared tail page (suggested by Chris Down)
- Patch 5: note the removal of the per-PTE ptesync in the commit message
  (suggested by Lance Yang)
- Collect Reviewed-by from Chris Down for the series
- Collect Reviewed-by from Lance Yang and Tested-by from Chris Down

v1: https://lore.kernel.org/20261201115651.3400202-1-songmuchun@bytedance.com/

Muchun Song (7):
  mm/sparse-vmemmap: use page-table constructors for runtime tables
  mm/sparse-vmemmap: align page-table helpers with core MM
  mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
  mm/sparse-vmemmap: support PMD mappings spanning sections
  powerpc/mm: remove radix-specific vmemmap PMD overrides
  powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
  powerpc/mm: reuse generic HVO vmemmap population

 arch/powerpc/mm/book3s64/radix_pgtable.c | 167 ++---------------
 mm/sparse-vmemmap.c                      | 218 ++++++++++++++---------
 2 files changed, 147 insertions(+), 238 deletions(-)


base-commit: d0d65ff2e433e741c23715e8359c4a248d432179
-- 
2.54.0


