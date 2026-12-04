Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F5FC606A680
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 20:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jkLEPhWj
Received: by kanga.kvack.org (Postfix)
	id D61B76B05B2; Fri,  4 Dec 2026 15:19:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D115D6B05B3; Fri,  4 Dec 2026 15:19:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C26ED6B05B4; Fri,  4 Dec 2026 15:19:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8C0476B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:19:46 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 25C3740514
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:19:46 +0000 (UTC)
X-FDA: 85507416372.01.0FC9E56
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	by imf24.hostedemail.com (Postfix) with ESMTP id 27C37180005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 20:19:44 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jkLEPhWj;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.131 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796415584;
	b=p3x83FLkocJZ45TTAVKbjB+2/X2oQ0B4LRnsLrxu6fhSVamvHwlnZuKOJcYJ5RQTh7ANW7
	LlffWUlRQDimEuUVWOUBUDWnmnJXDL5CIlI1yGy/253FuJ88em3RWtqAnqRwPANxo5XvIz
	ICKcBbuhADIfNX3JiNTwrnmAGHa1V10=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796415584;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w7ZUG4Zjdh7CYhPlx+AD79yJp4e0pZFEl3ZERG4+rOU=;
	b=JFOh2P1W33bsyS57x1OwHbvqFefStg/uYWfNpvk6xBh1MqJRXUjKcOpeLKFpRz8LdRmoPZ
	092AZRJH3pXKW7kWTXHjAMRjI982xlSSGzLWu7DZAaCkDuSRrGXQn3b7moctOPXMbbAoRQ
	F8XRQxr/JLR0LYQ/epz8cCbJZrKjjnA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jkLEPhWj;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.131 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8a72cead747so3400417b3.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 12:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796415583; x=1797020383; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w7ZUG4Zjdh7CYhPlx+AD79yJp4e0pZFEl3ZERG4+rOU=;
        b=jkLEPhWj8Ldmnq8gXrRLAiltnkK4JM1wW7xFiG2dtUp74NHNk8UzbQU2RV02otxq+9
         zyyvWAf4oGJCPoDV/FOQvgOa12Pv0xlyeUfMhVoJ+72UCmt/SJ5hY2HX0/g9W/CXIBzJ
         ARLsDHnEDQv3J4T/6bPKs5WRtRkjtPAeeXSE0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415583; x=1797020383;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w7ZUG4Zjdh7CYhPlx+AD79yJp4e0pZFEl3ZERG4+rOU=;
        b=O5mU3PcI/WF70AXkio91LvWFMqmG+GNFc9HQ1/mcvp+i3MXHgYgTknqYEl7qNUdz6i
         g6aCP35K1yaCGKmaK5nWftk6N0Po+AhONpHUSRiUM9bNVWvZNmXW3xrp8xciJ47tvE5o
         ptnO+yQFS6pDmUuHhoKra2+1bOnQmA17YCqGBA2lzylIYiLJ4U79/4Q2zRAUDjjj0+ip
         vsmdia8rCpOF8CwSOlLzCp1lteGIN3MYzcY8wH871ButkcG8VlvXIVwjvX5F+v0BG/GC
         mCzx/PS3yzcEgxDm7yfUOAm+WgDOXBLlWgda0IWeC1i8C+XQQnWC3FuUt7friExKZCHC
         IVpg==
X-Forwarded-Encrypted: i=1; AL+hErEPf12KDFSWTDFzgAIO8ZzrjBXdCxgJhpdIfaFz3Y93IKwVVnJgedpLEi43pogO/Jw/NQA3GHMDAQ==@kvack.org
X-Gm-Message-State: AB4q+uG5AiSBiOGFUqFduNXzRDukr5QJovqKkiON1sOntdRj32zPNJC5
	IPyXVWgYvmdOScizlzZJjR2CAXJgZXw29YvzNE3vsUnxwmxWKbn59SZMu/6k66FwFP8=
X-Gm-Gg: AZFdTZdyahtUq+lv23n0PeFasC+K4tfxDdtPhJ06WZlt51iz9GQq4aYeS1Vd5vQL55e
	YRgS8WgfFCqvtLf9ilogj1G0r87DivZXoVShqx9RBHfzC1Dbc3wbOudoWPpV+Lcu5uMy7gqNH30
	ygXi19E6BkSG2VvlhduFVaZTNU621usHEIgxb89812x0HXT9t68pUQ32EwqoM0fRfnzQ8wmYkYO
	+FiGoc8qvPRFLTShifMehxgOCtjQE7tYowmUb/yet+B1UPprcQdPJymVkFLJ2PkLmF0W5iBLYA5
	gup2HHUsY+nZ+EC906X9S6grhMNErTxzZFw3AtkmvOHF+/y/6E6ppsEyYsLDAjSa47SetwQr99E
	5KHnfDBl02SpGlBCtuPCz2tDT6B0yWgTJnoi528GG7vXN/PirbuhrttPZ3LmVWmLXpVGmKNGDdz
	qTYOE6Ggnqt38m9HSPxwzeXoFQUFj4of6wdi8AfQMQ3LC+i7DqMCHpLgQr8w/CHTSIhu0vrnG/S
	xBEwJ6NwYaTzTdNm9trsLsi3zxD0CmqcRTxAix2h/MEjzjvkVR/893dYgSFDtNwQy/W3Qaqgcko
	ToOUcZ+cGA0vtKvHiPbIw50AIpt1isoChm/6qZ8KFsZmEetV2gsR5s0KHFmhf2gkt5Ov4hWco3Y
	ALz0PiwjtJOzbhHZUiJXaHXmvHhiSx4b3e853di6xpYHIGs493WAOqu4p/rTDm7v16C7psW+I+L
	S9ZsiEFApLXVWJPBph0z6jiwJSSRG1bmjq/YhWMYIA3/5w1HQcC9IpgaKMr1LM10WmGW88yte1i
	pGn2QycObmtMltWvNRuWsQ=
X-Received: by 2002:a05:690c:698c:b0:8b4:c1ef:7a62 with SMTP id 00721157ae682-8b660d910eamr14381187b3.49.1796415583109;
        Fri, 04 Dec 2026 12:19:43 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e12321sm13869297b3.44.2026.12.04.12.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:19:42 -0800 (PST)
Date: Fri, 04 Dec 2026 12:19:40 -0800
From: Chris Down <chris@chrisdown.name>
To: Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Dan Williams <djbw@kernel.org>,
	David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Changyuan Lyu <changyuanl@google.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>,
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>,
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>,
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Peter Zijlstra <peterz@infradead.org>, Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
	linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, nvdimm@lists.linux.dev,
	x86@kernel.org
Subject: Re: [RFC PATCH 01/11] mm/cma: clamp multi-range search to 4G and
	honor memblock flags
In-Reply-To: <20261202001946.1226273-2-suseendranb@google.com>
References: <20261202001946.1226273-1-suseendranb@google.com>
	<20261202001946.1226273-2-suseendranb@google.com>
Message-ID: <axMgXKkaFfD7OKoG@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: gsghy9mzf7dxk7ycb4x1p3aicjkgaznt
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 27C37180005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796415584-725647
X-HE-Meta: U2FsdGVkX1+uONAwiLvkl95hT6rLHZpcJtQRhUivr4k7jkVsuZ4j94VZDQLhKCwPQXAh9xicqZvylcRIixpXwFO7mNc4PZkeHMvskpB01TzRvKvsq+viuG1TjD2d7W8y0wq6BjJdNooK4U75pAlJcouP2P/cN05b57pYb3k9qTvuzfAx0RtBYqTFFnD8WxcnXAFJQoh0t1VFPTMVoo41aYJ8qS1euA2JxyW3gjwikJ+ipc3uksye2cQeGjjNcPs7Ws8pRLpbNsskRmgqP1MXlyq8vqo1PvFqV3STeVkrmtew7aQtYwt2bzh+rGyORznAEaYlu3ezhp5h5wFhsDwjir+czUonZcZMQue5SY8HNu/FbWVoozoiv20/4Er0ymp9JevfTyFF3TNBUw+FW1sAsVo2VHuPGyzil6czBrzBkt99IIHyLmxBuRVy9s2s1SM1zf0DypXulHsPi2i3oR8laFDr6N5e6VO0K8gpYs7m9aMEFnX+r2/40LuDaZzlFrhdprr+499sylz2I4WONkX91t9szTJwDrJQs5cdQLgBkFdgIlYuLs8lOXpSwkGuxkk44gkfiHS8SiJagBMD+3lh+JqEgAxSZRkWOuIS2od/34C0F5dZ7SVJXyMPRMUSqfXWvCRAGVKwVjmUZuPVN+ZU7quH166Oc1rkjpFZefq4W6MaDjnoUuyy7HciVf0sHd57wPUvE1VcryVwgMr+F3iK30tMycrVth7wh6qHX2RejVbS+Nm6CEI2iTdQSy+5IAEoSw3l1/mfJN/VJF5FgZcfBxF9pX8guzW8XGSn1rF33G5zquc3Vquipg7Kqq+gnxslq1VH2Th3LVR6o1UMS1r/uN9Hl3jkf8I+6g85Tr+VDaq500nePMRMtZxS+6PqL3MefTflxIMneOH1mW2Zfy79DBG33HdI3W+9fdD82RUPywlps2+mOxhGpK3gwZQNEbwqU7cbrk/6cZRhmzD6LVN
 /rNcV0AV
 ee0NuoPEdZ0xsvjbi5b+fTQqla7UOpN9C/8PccsPDx1G5giRC1Fd+iPokPed5b1qGChjzdLx9p2FpfCPDKj7OJiFkwKrCowpcYqqF6MRRGT3Qx4Hfhg4Hc7TlzQTeMMVR1XZxlhmXx0THx+lnYB3MZQABwKWQJWBoR4LmpchI3Y449IUNI1v1n6dFCj/Zqzb+O5QOCVtyjQoNTvsz/58wivKNqnsInDVIzHfOLyPobLTZrJR6/ZZKsloW4Zqs0272vzaXzj6sU/jhVTZsFyBc0ZJq24qm5miqTXcoknUVaIzPn/ZIi8HcgthQRgBSEGvsXDlse+0ACBW9+ymqOYQqJrN88VnWDF1wB80j52mYcz4RZcsRSZUPSR8sdtolChJg/K5Zyd6NKWixeEfbXAcUchAbRFOObtRactBWfY6JLZOyFcuZHi0HrR7FNI2sr6wNv5pUEbfcnM+ShN7jJpgcHX+GbZd7mKHeu8Gb1Dkx0IuTDVAl/rAmawSO6nj0OXpalsFuFzWieYUtGG7q8PBz0uh+W/3OlUjFh33I57LBVyhuL7nBzdukGC/D9SvkNbamnx2S6yryWOGBiHASjw96UU/QJUBo/ytIcffOq25BY5zAnWQHzks32TgJsjTndfzJ0xI/7fbUpaWda3lOaMq5zlana5eYsUnj6vOL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Suseendran,

Suseendran Bhaskaran writes:
>It also passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
>choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
>mm_core_init_early() while kho_noprsrv_only is active and before
>kho_memory_init() reserves preserved pages in memblock.reserved, so
>ignoring choose_memblock_flags() can place multi-range CMA areas directly
>over KHO preserved memory.

This looks great, and I tested and the behaviour is much better,
thanks. As an aside, I'm about to post an RFC series which allocates
the hugetlb_cma area the same way as boot-time HugeTLB pages, so that
KHO doesn't count it when sizing bootmem. A side effect is that if
the next kernel can't fit the area in a single range outside bootmem,
it goes to the multi-range fallback instead of taking a range inside
bootmem. So that series makes this walk easier to hit after a KHO kexec,
and it can't go in without this fixed.

>Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
>Fixes: d59f43b57480 ("memblock: add support for scratch memory")

The 4 GiB part of this has since been fixed by Mike's "mm/cma: fix
handling of free ranges that cross 4G for multi-range areas" [0], which
is in mm-new now, so this patch no longer applies there. That also did
the #ifdef CONFIG_PHYS_ADDR_T_64BIT change, so what's left is the
memblock flags and the wraparound check below. With the 4 GiB part gone,
c009da4258f9 is no longer what's being fixed. The flags part goes back
to d59f43b57480, since the multi-range walk already used MEMBLOCK_NONE
before free memory in memblock could hold preserved pages.

>+		orig_start = max_t(phys_addr_t, start, SZ_4G);
>+		start = ALIGN(orig_start, align);
>+		if (start < orig_start || start >= end)

I don't think the wraparound can happen. For ALIGN() to wrap, a free
range would have to start within align of the top of phys_addr_t, and
memblock memory is nowhere near there. __memblock_find_range_bottom_up()
does the same round_up() without such a check, so I'd just drop it.

Perhaps you could send the flags fix by itself as a separate patch as
you offered in the cover letter? That would selfishly make my life a
lot easier, since then I can base my series on that.

Thanks!

Chris

[0]: https://lore.kernel.org/r/20261202113910.1412130-1-rppt@kernel.org

