Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBBD3606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 05:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PCPyNWh5
Received: by kanga.kvack.org (Postfix)
	id 9F4CD6B06BB; Fri, 18 Dec 2026 00:52:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9CD416B06BC; Fri, 18 Dec 2026 00:52:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E1FA6B06BE; Fri, 18 Dec 2026 00:52:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1C94A6B06BB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:52:13 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7AA4F1205D1
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:52:12 +0000 (UTC)
X-FDA: 85556033304.14.0B0C2A0
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf29.hostedemail.com (Postfix) with ESMTP id 054AA120012
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:52:09 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=PCPyNWh5;
	spf=pass (imf29.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797573130;
	b=0BGvxbVj0jb/S6DvUyX2LYQmima9+M94TrHGmFLuW518FpAQmh7XsEYnJCy+UBB2XiVt8Y
	4Cq2qo6h0gNIo563TxCOkEzOY2kwcA4hovPh1nFS7K8qzVVX+qi9v/IlgztcMuAsgFo77G
	y806wKAAUd8UGtsgbfKnEsDcyhTeOMo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797573130;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aY7qOmxt1qVzdiQ7d58xUvsSfjnAxAdtfKXRxacfoFQ=;
	b=S6hJHKdfkzUfCxNApvCZPiJvJwOQN5LO1svuP3Xw3w/I/kHoMlRfY5L3fWeIb9kVH29C8P
	YdS0A4cpvUpHCNIk6RSZcg+a5SM1xYKpZ6fS+dZWRuVoA9vFvedP4Trm1rkxL4aIiQM7cP
	APG5Q6ZfvSeZtuH5bRhvG3VFzvuk7fE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=PCPyNWh5;
	spf=pass (imf29.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797573129;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aY7qOmxt1qVzdiQ7d58xUvsSfjnAxAdtfKXRxacfoFQ=;
	b=PCPyNWh5S6Xem7zOIhOLaOCsmXpfErKRqYA2c9itHPnf2vAawZTAYRQshSKmNLDXHisVUo
	TKzPtLsh8O+/o0sywUO978Wgk7I2s58c2OQG3uuQcCcAzAxWF3Kj5Gho1MjsRcXIm4iRQd
	89WGODVDWSj8B7shpqhubuhxThXTlT4=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-436-CGbLBvGNNdabXSskQZyudQ-1; Fri, 18 Dec 2026 05:52:07 +0000
X-MC-Unique: CGbLBvGNNdabXSskQZyudQ-1
X-Mimecast-MFC-AGG-ID: CGbLBvGNNdabXSskQZyudQ_1797573126
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c553785f7aso764553e87.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:52:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573126; x=1798177926;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aY7qOmxt1qVzdiQ7d58xUvsSfjnAxAdtfKXRxacfoFQ=;
        b=qoJuoMzYcCFmzBdXmEU8nC7QC4ehHxp//A0NGvOE9WUFYj6h6aphht1U3yIhvaIEKV
         rTamM/fXEm0Il0320sFiHFwlS++t3z7iqkzbRPxkvWzSwcrlX4e5cJKwQ5n82h3CA+rR
         lPU2MobS3m6MneI9t7F0jTz8PhjNVbPyhWun7NhcQ+K/E7P79NCQ19YBbeNcxO0UJBy2
         81A5OkLpKbpaEvQrOq+wuEYxh3dbs3JbwXwzXXwhHoeAiBmsZqMSnjf4b9013+3ee3Ud
         XnnyAN+j/3SVlkyEQ582zgS3HjOztzUXrPM9t/e5K+kKShI/wLUoMVHk0kb/sK+3Ucd6
         2Hng==
X-Forwarded-Encrypted: i=1; AL+hErHO2yGG4JBKJWo4iOXpzCrQkjW1dyzVm5hxIaat5vbY4I67SGXEUXlINFHttjzsQkq1SclMDtd1HQ==@kvack.org
X-Gm-Message-State: AB4q+uFOtltBa7KetesATXpy5zyg7CURjp85zAzAhWfsFQBEmz3Nf9Ki
	SCnckJmZfzl92N3pwNz0R5QTKgr9qj9h59s9BEExwR+ZmZPpxQsw5/0CZ6lUbupmdH6SkIZREyv
	3lz+5avYtG9XRdExHeqHt3h34qvvGpUm4ztmgIFT+fuREFHqUIIY=
X-Gm-Gg: AZFdTZc4iwuPs5hqq2lypdI7yy1I6BTdOlELPnXQMzmwS4YtFipkvBzgjqSqNPRxyLi
	XddKxuYdAzqmg6w8UrLPMOQytFwIQCyCsUY0AwpJANNyrrqm+JKx3hHf2oD3tePnVmgLAilkpn+
	SZ0yuLjZcERoNAN1FCFbrjTEqziV7rxUVmAmKJk9cqJZtwXOJ7T3OjXzEzcBlFgiqg6VQUy6iRI
	Tgzt7xxOmTdC9LzeeHdffOFULdk/VM3hE+7ipw0QzDFXmoCUNrAo5oukdfX9FhdSR8u5HS99+fG
	5jN/9ivir70XuWTaWvCX7+Z8dCeNAAADGnqxr4zTksRkRhfed7YhBQptU/+O1mrEkzMVrparwVT
	Q2/ELdHMzGxJrJiw0IErimVw9GV9J63fkJ8FQRcasAH3XAoZ9GbRpSOKmM2wHb0tEhtMOu1xYOl
	r0lvEHMF2Uu52HFp0=
X-Received: by 2002:ac2:4f12:0:b0:5c5:4c0c:3e4b with SMTP id 2adb3069b0e04-5c55aec2447mr1148414e87.53.1797573126382;
        Thu, 17 Dec 2026 21:52:06 -0800 (PST)
X-Received: by 2002:ac2:4f12:0:b0:5c5:4c0c:3e4b with SMTP id 2adb3069b0e04-5c55aec2447mr1148406e87.53.1797573125958;
        Thu, 17 Dec 2026 21:52:05 -0800 (PST)
Received: from [192.168.1.86] (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm17486601fa.14.2026.12.17.21.52.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:05 -0800 (PST)
Message-ID: <9e62b07d-2816-4aef-a56f-c14a2839e7fa@redhat.com>
Date: Fri, 18 Dec 2026 07:52:04 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 19/19] drm/nouveau/svm: add support for migrate on
 fault
To: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
 <20261217044208.3464597-20-mpenttil@redhat.com>
 <sashiko-outbox-276731@kernel.org>
From: =?UTF-8?Q?Mika_Penttil=C3=A4?= <mpenttil@redhat.com>
In-Reply-To: <sashiko-outbox-276731@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gy3yixLb35qFA9EaDtNYGDaYWQrEb3S4LR-OXOzyNv0_1797573126
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 054AA120012
X-Rspamd-Server: rspam03
X-Stat-Signature: fybcos1wy94us9yu4pw9mtb4c4n8rzsh
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797573129-33671
X-HE-Meta: U2FsdGVkX1/8KHjroOpHPFdigP7OnEzd05645OryX64wwOEChojRxejRrWnwqFX5hquBMH/7U0JMKAU0qZ19rCrvKn6Ydf1GOL641Tb9H35Um5iQImSVvbZgdNLgsS+2jFh7mYL8aRhNsH7yLbsz/fy53f/ujROiRtRVUFIAwCJN7LinYIPcrx/SMgf7X44BLJPyAWf5oG0/GCoHXkn/q2LwSNaefmr7FK1gZXe+iR5NO3ZHQO8no9Yg4e5oZQ1Su+1S3HreYth/ovu4scD8urFq8iEyYoTh737mZsuvXSxWeo7oEnlXCv0BkutTASUX5D8hpiqqw22/hTbwX+3qNqRnzsVQAtCwjc7yCVV8n9Bl3Dw6BTIhTmRyY8/xCLXZPuLzMH/XfHkceBkcykiMPZD8zCTvL4AjRl4TvAhcvzw0a7CYKpXkFe7MB9NUF7TDF2HwXK2+fcQm9kUSnYJ0unkuzrJhGH1N0wc1suirBqInO7fh0yL9bUNezq1qpP4RmzRO8WaKMs8jfp6mJyNBKZPLFdiqCYeBqDlmPSKQkfAPEquWvVZx9dmBc/R3HtrgeJ3ZyQmIChRoUgcE1a09X2B9377BxdHxy78sx21OJ1WUPD1s/anAuI9Ejnaoo+ZSygZajpDJRsAsJkKWSXygiQYOUs1R1Arer1UjKK2d9R/KJoerJ4YawmiCUGbrRTaA3+R54H51LpkmLS0LLA9MNr31WRSlCZRuqk/rluQzxMMIA7fKzZgtWExDD5RoQzPFQgK/i3GkVv81ch6qE++033yJ7s2ynmjF/GqLcQu5rnvHWuNXz31NbrR2kV8EejABeZ1T4O2eb+dts2u6s48+e1qRG81CaNFZos2QDmLyqsmIJ35de6xvyKNmeO530nYfq9epyb+dp1D6erY76wZptMxsMwA8DxkXxot1HvgrPGJr7le/5y8tONrLAEuT/AZf5hKEdPxHcv2O4pW9cnE
 /FSN/JG2
 B6SQuEoVH7XNV7yYPuig91X71r5h6ouw7nD6Xt75O2MRivBpO9MXQ2WCiq6kc2ZH0D0eKO8mrjNX7KnsBpG10np3W94pLwsQ7m6P4aUVGNgFOdq1O/j44ry+YAgOWawtMpMdMMc809IB6RCkcRGS9j7Gnz4F0tdh00XZ0pSB/PWI/DcvwYwgIA9fHiXX5BwRC6ZmMpO9GplEI3fjtllZeVOziJNOZsJgSUcrNmlw2AzSuDJAVLDuF6nADOsboUES4aZkcLygx3+IzWwJrR30Kh2yh6qfPf2JVKImtJ3E9R7bCbACVnwNJ+dGnYjANO/df8LknvHIlpvsj+nTLdzGnE6IY0d8rZX0kYy9wW4/87hZ3F3tlNtX/WoF8W1R2+h/UCcKjr5+/czNyGPM2tyLnJTIrOxcYAEIrbCWHHUnooaxXZQ8vHLcWUs0I87r7ftnD3btlppEAOadKGAgRX9H44LoB2B0h3Fq4o5gtjRj8GpF9UGytRTTM8JidLe21KmRm7UGx1UEoTYBaUvpmENemD9frZ/Umvle9c8Jykd8pZr/EO3QHTiALGdYeCENprV7YvAl9G6fzh86HKxRr9CMaX/PV6gSHcwqeBa98klV8Sx/PXvgHpblyCmtbz/XUDb07jDkL388xhYex0HMwY1AbeytKU+K2HFe6mA7I
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 06:44, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/nouveau/dmem: aborted fault migration hangs teardown and
>   frees chunk BO
> --
> 
> commit 3e588e5bd892baebe9cb8daef626fee46a787809
> Author: Mika Penttilä <mpenttil@redhat.com>
> 
> drm/nouveau/svm: add support for migrate on fault
> 
> This commit adds opt-in lazy migration on GPU page faults for Nouveau
> SVM, gated by the svm_migrate_on_fault module parameter.  It uses
> HMM_PFN_REQ_MIGRATE in nouveau_dmem_migrate_fault() to fault and migrate
> system memory pages to VRAM in a single walk.
> 
>> diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> index 2b92f9f896634..9f5c7f0ff06c9 100644
>> --- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
>> +++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
> 
> [ ... ]
> 
>> @@ -973,11 +1145,367 @@ static void nouveau_dmem_migrate_chunk(struct nouveau_drm *drm,
> 
> [ ... ]
> 
>> +int
>> +nouveau_dmem_migrate_fault(struct nouveau_drm *drm, struct nouveau_svmm *svmm,
> 
> [ ... ]
> 
>> +		/*
>> +		 * Commit the migration only once the copy is confirmed. On abort
>> +		 * the DMA mappings stay, and here they map the sources: keep a
>> +		 * reference on each copied source folio, so a source restored by
>> +		 * finalize can't be freed while the engine may still read it.
>> +		 * The destination VRAM folios stay referenced as well, as the
>> +		 * engine may still write them: their chunk can't be torn down
>> +		 * then, so unbinding the device warns and waits. Migrate on fault
>> +		 * is turned off after this.
>> +		 */
>> +		if (fret) {
>> +			for (i = 0; i < npages; i++) {
>> +				struct page *spage = migrate_pfn_to_page(migrate.src[i]);
>> +
>> +				if (migrate.dst[i] && spage)
>> +					folio_get(page_folio(spage));
>> +			}
>> +			nouveau_dmem_migrate_abort(drm, &migrate);
>> +		}
>> +		migrate_vma_pages(&migrate);
> 
> [Severity: Medium]
> Can aborting a fault migration here free chunk->bo while the copy engine
> may still write to it, and permanently hang driver teardown?

Yes, the comment understates it. This can only happen after a fault
copy that was never confirmed, i.e. a stuck copy engine, which has
never been hit in testing; migrate on fault turns itself off after
that, and it is off by default.


> 
> When a fault migration copy cannot be confirmed (for example, a fence
> timeout), nouveau_dmem_migrate_abort() unlocks the destination VRAM folio
> and zeroes migrate.dst[i] without dropping its allocation reference.
> Because the folio is never mapped into a process page table,
> chunk->callocated and chunk->pagemap.ref stay permanently elevated.
> 
> On driver teardown or PCI unbind, nouveau_dmem_fini() calls
> nouveau_dmem_evict_chunk(), which cannot evict the unmapped folio
> (migrate_device_range() -> folio_migrate_mapping() fails with -EAGAIN due
> to the leaked reference).  nouveau_dmem_fini() then unconditionally calls
> nouveau_bo_unpin_del(&chunk->bo), releasing the backing VRAM BO despite
> the leaked destination folio, fires WARN_ON(chunk->callocated), and
> blocks forever in memunmap_pages(&chunk->pagemap) ->
> wait_for_completion(&pgmap->done).
> 
> The comment above notes that unbinding warns and waits, but
> memunmap_pages() never completes once the device-private reference is
> leaked, and chunk->bo is still unpinned and freed beforehand.
> 


