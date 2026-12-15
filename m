Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26C4C606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=dUeS2Fhl
Received: by kanga.kvack.org (Postfix)
	id D9CAF6B00EF; Tue, 15 Dec 2026 16:34:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D73BC6B05B1; Tue, 15 Dec 2026 16:34:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C64646B05B2; Tue, 15 Dec 2026 16:34:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9FB0F6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:34:05 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3DF45A08A2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:34:05 +0000 (UTC)
X-FDA: 85547520450.25.07BAA1B
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	by imf24.hostedemail.com (Postfix) with ESMTP id 4A881180014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:34:03 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=dUeS2Fhl;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.171 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797370443;
	b=K2WHpDLgLubJGKhHYoPmOxlypl9v0aHzflk0ky5t3FZAZn/hUaWH8WSeVq71StGmCdS67J
	XHLluPFPPg1/L3mo+lplhvuXUjrLRDMN+EJ2Vrj6pXBpdLKkmEbvWAQCC7D6uLfczzRbgI
	U29pMrlL28Hf48232uFgkmrNrUDULwo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797370443;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RJPaJZNCsbwJjJdVz2mYRFp2oZcfw1763rmqjBDmHVg=;
	b=Y8M9RHPcwb+Mk9LAeZIAmfaNiVAFZp5R3mjOygzBJhqQGQ8gAnRp+dc2zJ7x8JqK7YKfZ6
	AsKNcfpi3urj0RbDc393v8OwetsGhYEmZY3fH/MTEcfeOa+TxQlgCsu9Gn5BgytNKs5Nmi
	ZOWHUIbFU0VvhXYP71diGotzREF10uY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=dUeS2Fhl;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.171 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94cb337e59fso114836985a.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797370442; x=1797975242; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RJPaJZNCsbwJjJdVz2mYRFp2oZcfw1763rmqjBDmHVg=;
        b=dUeS2Fhlz9XdoO6lhuerDwTsbLU6bGlzyewZX1q9EYJjeAPCAAmOpiQAYdfjihWoeU
         caff3Jw12fs/Cvr0FPtQuvGqfpB0wk1DkGLykS+nUGiGyosaWmcVqHWuzfk4PJxfr48E
         C2aWuHq+jjdi1soOW24YAmBwKMhHCcVQ9n+MlmUwx+k7FQ+FHpi1JPvulWud91sc0tPe
         /PM6FiwJmN00KrvfB1CB0UtKh71nAC16KG0ubcygr4PPsQ+bLO201nzpUf0dr6gIuqEF
         HbFPXBDpALa1KSq+iwXbwEnxatJTrWRlayuxAYeu5fgbrIpWKSuFdLQhKzXbhlhEMABm
         1JuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370442; x=1797975242;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJPaJZNCsbwJjJdVz2mYRFp2oZcfw1763rmqjBDmHVg=;
        b=ooRGInjddL85EZ2a6gYI35g2taGgw38gTB84Yez6Eib8MFTklf3dtTkgVFok0nNeir
         IYdpUje2vgbih+/iY1n4RBRvcDaCqmdkWCMf2E9dvq9NsWR9XdHXtf4T0n04ItUyWghL
         fWF0ERNaFeB4XGiJbgTt59JqFt8i9WwRmbjRNK+bmVrZUXHQk1zvZfhr7gf88iJXutMp
         cRuYAQQNxgTpJGXSd7C27cNf/lriMv8Ajfvaxzulf96oY8LpyzpKGPsp+uWfOaEHVUOe
         GGjsC3bQ16gwEP8x5MEPUVVYRXqctH8rTRHLJ5BifyQIdCuaSecWf0ZymvTSVNUo4dME
         Etmg==
X-Forwarded-Encrypted: i=1; AL+hErHbJabh3/eeP7VsLfMcSOD4ESRpT4Y17VBrynUIb59rd/gs0ujQkR2qO235T3/+ESTuQ5D05DeJEg==@kvack.org
X-Gm-Message-State: AB4q+uEWKT35cWU/LWTVgza6+z5s1MqAaCo/A7eBYzrlm9qlYkTatPld
	++XmrboEHeOux1r8fgv4i1kxsF5Zgia1z330v64e5ZXy6ixZRo5bZfms/dFCZyi5vqo=
X-Gm-Gg: AZFdTZdkfSFs5Ptd1fwkUgB+HRE6yksRit3P3pEsHx7NJJcTeqs4jLDXmpgsIN5FZKg
	59utsbPfZH7u7j9MgXzBmUuEln4W71/82okuO6g64nbwtGwX1HJc817lbC5utZuCW2w/oVPA0c5
	bbhaHIvCQltEuqj3zuvSiZgeXq3PU7ZekeoGVxrCsl5EheaYc5JKs5uArEXvTh8OqwOLrRIx87L
	G8cTvEKLJz2sjdCnety7Hjo6ypnH1+Rj8dZAhqlT8iuh/10AM5O4z7Y9/Fl6yx9eVmFilBKElsC
	wiADkQNtZdufXjIYBoRJWV5ET2IGbWJ5BBpK5cpsQk1ALdwizOpqnCH7/ZbnRWqrd1YX7eCKDRF
	Wb7cp4/Btc7ISvX4gxQkgqreo89v/mP/xiv6e7RVRLj5TOhHbvsZKnTTXmO8Y0peK2zYv1A2vtA
	vCN9Kqh5FSOhYPt3IkjjhrTzURYFDvUQvlqd9Lu/aSbXg+oErElYBdglydXvWs26v4bE+2heNb4
	ajT8vImmm9WEH4O7tBXeUK1nyByYukaoaY+Ls/Y6R2WSQuRwnffCdhQDbm0utKnQhOlvWRCDoJO
	XDQp4rNtYya7r/Dun/zGQKj9nJkK/4/xPpmTvn530bLAsOUeoBgR3KGK0khofYJXh/8vBFcA4IM
	uyIeZ9w==
X-Received: by 2002:a05:620a:4609:b0:949:698f:8beb with SMTP id af79cd13be357-94d42f17114mr99354485a.5.1797370442122;
        Tue, 15 Dec 2026 13:34:02 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e5553d2sm39299185a.19.2026.12.15.13.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:34:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-mm@kvack.org, linux-doc@vger.kernel.org
In-Reply-To: <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
Date: Tue, 15 Dec 2026 16:34:00 -0500
Message-Id: <179737044096.1830275.8311621630636361233.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8ecsy4nqd1g65bcxcn6i1s6mfazf1w4f
X-Rspamd-Queue-Id: 4A881180014
X-HE-Tag: 1797370443-150528
X-HE-Meta: U2FsdGVkX1/0ekpn5jn1hgCZ1bTSTn3lon5df2WV7kl6TJBPkLi+O7GLR2ixgTqwWksDqjpd6UDn4F4gTZBU7176B0vfrGl8Dmu5xkXkrPYlyr3XcDmmlisoSqI5w0UvHR03GObVEk7NcIb8gsT7QGH21zqYZ9TrqhbTx2MWpBDg8262I6yF4VgJkE9y4zhQAFVEijApUi0YgIPvaqOzNsccZmGC1u1DE9vNlU/XnLpadMgijOOEWyLnbIueCe3iVG7oYdDRqMAWPCfao9SeVp0Z4AlmtEHS6JrW55+2mjnbQoC/4n8dqkvO/wqBDfCiy3OpyNneVqXQukWTHv8I2C6tKaMFU7mhUBFVlo/PHybbCvp0gQ5smt0pV1sgx9Vv2J4N+cUjegOImHt1zfKfEPThmF+Q6OQq9saZ5AxQAKxyRAosDoYvqrgqyQslXrnUmKgA6lOgCBOoKsgFMTlMo0usZXSvpWtK8/KP3AM3+Q2jR3s91eSjbmk5Itg3HNjSCyvjMyD1VIP6JRYsbQzdOEsdzsk4UciyEBnDayBdkWptkEJvjG1C4Arkioql+1ATgMrg/fJqRQEcHjBC/O6cOauE6e+zQ8wTlFJ5xFtlPrENdlJk6dS4ksjRrpHLXDu0eYzaf3yuqCVtBHr6qpiAZa7R9dtiFh1CqkKbZKPW++eYDRxStnIXIYFno/X8Id8i24pZHUyxZOx3ZNwocr6Ss1HaW7W1fMjYw3oCLx2a/6axCUBY98anC3w1/xjrA6FIE8NPGExF0XsUpr9UQe4/hUrsEUJaBJI2dXzLYLGyaU/cTDJuD3FCWWta3skQKEfOEdLczycAUG1D6gg3EAZ5xidFwZaxymlsD1Frha8nyr5NIC1AKoqx9ASRPEZaoOx+fCs9I3toMagX7weROE7JStEHCnwk90vlAfb5ZWXpDfOMSESnM1kf2nw5L+f6AMsQCehYtfBz6qQV479KxOi
 xLMd2nO0
 ZzYp0nXnFo9ewaYvZMWFz1w97SQt72TBhp4i6nlCv2leGwl0IkwYmf6a9VlHBCvPxGBTPfZAJQ/xaf15T5aum9pHRA5tZNfnNEvUmz3yPIfSppYlvMONuzjfj01ZeeohTglC+FWiiKgOElWUyeEwENpbQ9TuspeIodnwLP9udjnJMT+N1TizNjdFsxciXYZTyy5yhHHHxEOCniizUYnNFiQsKTVuc/VwbNcJunP/CAr2fSA9LHR5OtKlNRF4dT/c9J37gLAPX88n4uVkF3xcjPL1LE1Rv9/X0s8bbpWCM+FkqmZdY/2u6IcT5EPaExERO/e9hAZgySpFUWlyQnz+BhghFxcgH6RWC1NsMWyfyNTUaGwxraf1zXz4qgG83IV8PVR5DPYI9u/xH7jkBZyTmIum5nPRUltoDDTzSWYhk4yGfCIrMghpoij//Ij8ZHIZ0Bg9wlfujTZW0vYVICOyZL9ZFZw69T8nYcQwnrkXgCY1kLRvQuCr1+dnkZ2J4ZH+W8IQLdgCcHlQpNDmU00kCajerDgWvH/6IucUtL/ND/o+tcSUnHnf4ceIIpUIc/jeJvr1s
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 15:47 +0000, Lorenzo Stoakes (ARM) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
> for both mlock() and munlock(), but mlock_vma_folio() only checks
> VMA_LOCKED_BIT.
> 
> So when a folio in an mlocked VMA is migrated to device memory,
> remove_migration_pte() mlocks the device folio via rmap and nothing ever
> munlocks it, leaving NR_MLOCK too high.
> 
> Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.
> 
> Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ ljs: drop documentation change, trim commit message ]
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  mm/internal.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/internal.h b/mm/internal.h
> index 7f360bb2b6ab..823b35ab638c 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -1008,7 +1008,8 @@ void mlock_folio(struct folio *folio);
>  static inline void mlock_vma_folio(struct folio *folio,
>  				struct vm_area_struct *vma)
>  {
> -	if (vma_test(vma, VMA_LOCKED_BIT))
> +	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
> +	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
>  		mlock_folio(folio);
>  }
>  

clanker test said we need a matching check in munlock_vma_folio because
of this nonsnese:

When an order-0 MEMORY_DEVICE_PRIVATE or COHERENT folio is unmapped from
a VLOCKED VMA:
  zap_nonpresent_ptes()
    folio_remove_rmap_pte()
      munlock_vma_folio()
        munlock_folio()
          folio_get() -- +1
          queues it into current CPUs per-CPU mlock_fbatch

Subsequent folio_put() in zap_nonpresent_ptes drops refcount to 1 rather
than 0, and free_zone_device_folio() never runs. pgmap stays pinned.

seems like we just need matching check in munlock_vma_folio?

it generate a reproducer for this so it's legit.

-- 
Gregory Price (Meta) <gourry@gourry.net>

