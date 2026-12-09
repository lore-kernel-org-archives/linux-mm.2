Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F918606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jK5EaM06
Received: by kanga.kvack.org (Postfix)
	id 5411B6B05B6; Wed,  9 Dec 2026 12:25:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 518886B05B7; Wed,  9 Dec 2026 12:25:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 406E26B05B9; Wed,  9 Dec 2026 12:25:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 15C236B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:25:54 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9DC2214048A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:25:53 +0000 (UTC)
X-FDA: 85525122186.09.8B8550B
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	by imf07.hostedemail.com (Postfix) with ESMTP id A860240013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:25:51 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jK5EaM06;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of glider@google.com designates 74.125.82.53 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796837151;
	b=0OQ/6LTfQIgbdt0Z4e3Bkc53+tYmov4pdJN2kwJ31AS5e/vFD597dLYFVGOWaxIEWd91iB
	HsheNadqHqmKi/FdfMOofYCnbHFDs7vD11Cg1CDojVzECsP+PeWyRy/Vg0nIKuQ4AaG9Fh
	6iZGJPYCfUXuaaEDUgaF9kj1MBwwBkI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796837151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AR0bqWkGDZdWuz9dqah062E/5pkx9k+ZbGYeqb+ioqE=;
	b=moCosqyvD+6HTFcMgyoLXfzXUhscVyKXh1usVHJzb0KrPwtNW2JLhOInI4H/7H9c759Hkh
	o8R57Nn/+yIUoqba7O0WqXVbcoTrH6QeM6QIMr4Inx0fmrbDPfwJiYVGu4whtwNbFCseVA
	Fd97l6ugFElmPF6x8Bzk+XG6GzUjUBc=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jK5EaM06;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of glider@google.com designates 74.125.82.53 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5df1f13so966005c88.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 09:25:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796837150; cv=none;
        d=google.com; s=arc-20260327;
        b=F9/Aa5Wfcf76tK+pE/CEMjFPzrFNf3+HpQ2RiCprPbu5LDirx8Cx6ZGSoTzCEQAz2V
         cBgLhZkG/Rcx8oq1KsKKWjAKOkO0y2vKuNDjUxFICOemnyiYwKWtwwjqnISrPFrvSW2n
         Av6v9haRhQ7NUHoHWWWSQ591lMXgcL1DJJ4bgaOCpoLHuyPLMBp3loFT0mEpxZkfo51y
         lSlp0cXZeOuaCyNuiUe2+vvR6lqXAL9500vEHpLUU77MXnHNzmPdi+xlEs0kEnv/4+Ph
         XCSNgmFD5LPgYwoVNPiNPGN4n7dXalJ5iyfiPGqYzRt9BZK6OoXZy/z/leS155e95KeG
         crOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AR0bqWkGDZdWuz9dqah062E/5pkx9k+ZbGYeqb+ioqE=;
        fh=yPRJNTqjN6xtQU+9dHCUkicbFSI7ir0LDeL6I98MQQM=;
        b=VA9LbtpThrE/vZ5xB/DICjodiPiso19bsyKpBMShE6UsoqQNzM3sqWPL+hNRQu/+FG
         BEajOlwCI58OwM39ow9Bdq/ssWBETmlrqWPofe8tOqlgBCFmdTLUvOQyg7BlG7Xx6HJd
         3fd23F888vDJlaO9/j1lhEzJ+7l/x2zhDXsgzNqKJwTw4GpsXQknuUTnmBfxh04CjoRP
         yevplaLfKfxaON5XvM5PPcxVpslLSCf1SOvi1XGQ8XoU90VCPoWU0w9EogVelHLkiX47
         5+2kWTekFaJ/XqL/HXvlT1xTD7BagICGEIDbFGT5W1tDL/PtGPW/IsYiIZg1BBL5BUor
         euwA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796837150; x=1797441950; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AR0bqWkGDZdWuz9dqah062E/5pkx9k+ZbGYeqb+ioqE=;
        b=jK5EaM06Jayz62VJspUAbNQ8LDLTuh2ap9cmMq9vSJmsGIDcedZ8d/Mgdwywz1dL1k
         FcQa4uEecYs0PFQ4NOmJDv5ITYHEiO5eFxz8oz1xFEBFOSnHsTOKNCNpqbblyrZGldy2
         t/LMgn04iUXeZdlEgOjpGQYyKsiQBvtsdjB3dcU65rtavk5axi3mXSloZ4eAL3bRU3lq
         iCyFRucLpSI0T85+1nAqgnFCJsfIhj14Q5FnEEzqljb+xKTF2s7s2ulL88+ZbLzJoMTt
         uTh4iISB2jJJnSQY9KkQxvXxaCDMzP20HJ9iP+ra8/rCgeExXhRWXGeeJOSYgOK5QL/s
         M1hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837150; x=1797441950;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AR0bqWkGDZdWuz9dqah062E/5pkx9k+ZbGYeqb+ioqE=;
        b=Xn06dAvuTyPMO2AiMrABeHouH+x+kmXrPhG0dnmrdjKqj7ZVUNen6KR6JGB2muV5tg
         P8ALuxT88vc0tG3t2HydMXbonTrydMPtH/YJ8/jKOJAVEA8viu7ChM639z1ZeIEpGvZ0
         bdVr2tSDb91txjNmg7TJuU0XoERzkLoHVA7Czbj1tjheBYUoyGEuWcc8jKr5iapw15aK
         yHHiP3yyaI+tflsL/vW98ouLKZIUJ+q16foAZ4dAFljNuQAcbGR1+vAvJBmFlRxaX87z
         +fHRvup7eae3Dfv0HppXyUJIFHfQcIkvMb6U/vxF601DBfVvwqs60dG6uGi3L+Y/NaB5
         eRzA==
X-Forwarded-Encrypted: i=1; AL+hErFWLj5i5c8p9lYgMbypbPtnIIrzSfBSTmlkc18GH/F2IxHX8Vs52HkOmHuOTNcIBWr3E5n27B15Vg==@kvack.org
X-Gm-Message-State: APuU4Z/7wLrL0br6nE/aWWmfe4U2esDEcRCBE4QVoJsppm+ClObMfOZr
	lJ9LdlmQ0KPTMEybXQvGwKe+asDTkFWgi2jKhL+LTLbwECZRXUzkUrBYjNsapjfxgKQuC4FqAbW
	2G3x8+ktqCn2qNAB4kz1S4RaCVPYVUqQBEItRdepe
X-Gm-Gg: AZFdTZds05ESdAs+j0N2z5BjMon+4QZoJFcGZOHkpSEQBZcs5JVHBuknDUBFXXzHeiU
	gO6RcYKHKAH99QOCVyhmJrmCfZqnEpf8ycdO8RkfybuQ7QZVW44UDwGWw05TKkf9anG9L766taI
	UyoS2huzokWNfUfvA8D0iKvLlbXMg5F3OPuLtW+cyKsc/yrBgVzYKk2k+2JUNmjFvD16Cdj9Diz
	ma6tNAvnLsEjKFBRk+rmsV46sozquIUH5YlMaEO48Nu/3wXU195CiYJfw/opj+zTNWc20CWbiVx
	ZYwlVxAoz7mZg7WsSRTHSQxL4lFhuUmy8gI2NX7uYBEj9JMxRQycjecc9kwoW2pGdDRs4934042
	J4cSvatVWuJdZ3wFXIV7mPhwL39tXj0jjreeDfEEYaw/GeFTN0Xa9lzd7+NXKP9/u/Raq/2yPq3
	HUVdsxMm99cVHFiU/5
X-Received: by 2002:a05:701b:4188:20b0:185:fd0c:4585 with SMTP id
 a92af1059eb24-1b5fe883318mr2670861c88.33.1796837149372; Wed, 09 Dec 2026
 09:25:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-9-hao.ge@linux.dev>
In-Reply-To: <20261203092728.157806-9-hao.ge@linux.dev>
From: Alexander Potapenko <glider@google.com>
Date: Wed, 9 Dec 2026 18:25:12 +0100
X-Gm-Features: Aa3M54rx_f3nLcEj7wz2vGq4Sue7t6CpqIy0F6eJDPCFsEm4aXPX-_mwtlj5TIk
Message-ID: <CAG_fn=WO1dwYeK64y3Y+w+4h_PaVBpnaJXARvmiyi7_u_ZunUA@mail.gmail.com>
Subject: Re: [PATCH v6 08/10] mm/vmalloc: undo what a failed
 __vmap_pages_range_noflush() installed
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 8bixtix4b7u55qxkm7t43ytr7cb4wjtn
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A860240013
X-HE-Tag: 1796837151-754329
X-HE-Meta: U2FsdGVkX18QI8UOUvnHlBmOz6EqK2BQMXEyRs4c+XmPxp9R5TaKYEEjuPwYqem9ooCCx/oKGu8Be2drPGjDYyGVY2RlBwBQ/AA1fGcKSgvbZSeL7DT5TRkJMeby0sC4F4EVHZT2kTjzQJ2UIV18Vq/lb9MvXhzMaU7nGU3IbnUcehY4azedIRCM6zEIZfocTS8HTdeQ2CRfKlpJ4OjjeW1R+A4A3ldEooppteP4VPfNk2N9ybfgq+Sei9TWFWk4fi4NWwzlXcLkOeYduImDAqfpTQbDVhK+Qpz72K/J4148sfUZLq4q6bpXhNIldJz87qqotaTExWWIY4f0PWtSD0Tyc0sYrXtHor8m9a7+kIOdHH3TcziFlZ/TrAojczkKErQpO2Tj7H2jxFKJKBh9AQX0cFmwnQs+ZBvUKn3+0aLWQqHstffS5N5d14FFZGfQZhieiQ2FTIS0e+k6N/B0fJ9KB7Lv3uxpNEUFeLygSZ6C73MLDXR22zx4bEdiqdUXtCHyA1orXHoXxGwyQfU8zPSPAlaz/yL25hrZKwBl+nssFV+rHk7yTZ5zBUOr2NZoIssNgBJQnBhFwO8ZABim/qXutFtDY1ehhyRY97jRCzYzch5nGR2Rju0yIxrLIWZjdOVBiYImbDyX8+glL2MMyPWOst3d2YF2lycm2i+9c5RP29friuYu0Sw5v8Db2DjheTk6KqrZ23dxI1xZcJ+Ycj+Yufj6epcgIr5y3xSEPojA5aJWwG1e1b6EahfT43sUNNIR16zPKU19aanlTv+87weH6NU3dNVgac8hAQI3WPH3iuKggwmC1WsW5FDOQXLxOe0pje2N371mUC6aRBZDZtk71A1DWUr/8/90HBtHlFeZhmkL5JWYqCaQ4K4ruICuD64fcb4bszAlR7XVxlqIHU6vobb+S1T55+tZp0f6TJlhzCPjDSvcL22FnkhCpVow6zkgxpmPFltZ1VkPnBr
 DtYeTL/x
 3CmAFVp5U6HBoBzc6H1x7I/EzLKp3rib873z7e1gdSwR0QKM7OLcoY2OEXNF2F1/lfC51z9ISl3DalBDQW78pEMYlBZYFTnWjfObmUIh4BreGt0Eioig9BU9NT9Gu7cjFC7OOs0mi0QmM35fWqxaAZ4Fq+/9sRxmfjLoWx3lBdnT2uPxhlVGavzVpn9r4o0b92hn6IRzsANcF7CcVZ95qrMKIvsvfmRSvUWTbuQt/+AjXVj69FmIL7A4evzEDJ79I4P2AVIWjII1311UahDslXt2BOcigjmsi/4YvC9bQ6VLboCKkpxFoghwBjzhx9eFvqBRjS+7K0pCnaxEIM3MXWuY6UGm2dRIUAaq7TkeUi7r9QAiBafrvZ8XwHAm+HoLMlEFDR29ObsjxusX51t12UQz1aUsepWhBQM+/AtkcCu/UFGKNTQt8GZWgyVvRNxomszlkn9B84oVAbzeEJp7L4oNoHPVb0WY2ggxiR+vie5W3ERKu7+0KMufenQ1v6lLBy0QuD9Isqm6s407IUMOEFF4n8Cxhzjatr0TyD1SkhhSAToLrev9vpf+Fr0+P3lBe6LD6zPgxVVmLWp8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 10:28=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> A page array is mapped into a contiguous virtual range by
> __vmap_pages_range_noflush(), which serves vmap_pages_range() and
> the vmalloc paths, and by vmap_pages_range_batched(), which serves
> vmap(). The walk may fail halfway, and the PTEs installed so far
> stay behind.
>
> The callers do not agree on who cleans it up. pcpu_map_pages() and
> kmsan_ioremap_page_range() roll back what they mapped, while
> vm_module_tags_populate() and the __GFP_NOFAIL retry loop in
> __vmalloc_area_node() expect a clean range from the mapping function.
> For them the leftovers stay mapped, and the next attempt to map the
> same range trips the WARN_ON(!pte_none()) in vmap_pages_pte_range().
>
> Both __vmap_pages_range_noflush() and vmap_pages_range_batched()
> now undo what they installed, up to the point where the walk
> failed. vmap_pages_range_noflush_walk() reports how many pages it
> mapped through its index into the pages array, and the batched path
> uses the end of the last installed batch.
>
> Going further would clear PTEs that are not ours.
> vmap_pages_pte_range() fails with -EBUSY instead of installing over
> a PTE that is already set, so a PTE below the failure point can
> only be ours, and a PTE above it belongs to somebody else, for
> example when the caller's range overlaps an existing mapping.
>
> The flush_cache_vmap() now only runs when the mapping succeeded,
> as flushing a half-installed mapping is pointless. The undo flushes
> the cache and the TLB itself with vunmap_range_nokmsan(), which
> leaves the KMSAN metadata alone.
>
> The KMSAN metadata is set up for the whole range before the mapping
> starts, so the undo tears it down as a whole and flushes its TLB
> right away, since the undo paths do not go through the lazy purge
> and vmap() may retry the range right after. The undo may run with
> a non-blocking gfp mask, so it passes gfpflags_allow_blocking() as
> can_resched.
>
> The undo calls a new kmsan_vunmap_range(), which tears the
> metadata down and flushes its TLB in one go.

Can we call kmsan_vunmap_range_noflush() directly in
vmap_pages_range_noflush() and vmap_pages_range_batched()?
Nobody will touch the shadow/origin metadata after a failed mapping
until the VA is vmapped again, and the next call to
kmsan_vmap_pages_range_noflush() flushes both metadata TLBs normally
(despite the _noflush suffix).
Using kmsan_vunmap_range_noflush() also matches normal
vunmap_range_noflush() and avoids issuing two TLB flush IPIs from the
non-blocking error path.

