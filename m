Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23F03606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=c7fraKK8
Received: by kanga.kvack.org (Postfix)
	id 2F2C86B0636; Wed,  2 Dec 2026 14:53:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A3656B0643; Wed,  2 Dec 2026 14:53:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 193236B0647; Wed,  2 Dec 2026 14:53:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E0D426B0636
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:53:29 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 781701404A1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:53:29 +0000 (UTC)
X-FDA: 85500092538.03.9F6A2B4
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf21.hostedemail.com (Postfix) with ESMTP id 614CB1C0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:53:27 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=c7fraKK8;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf21.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796241207;
	b=r8IJ5yBBIkzChgYrr+X/oiOzkuReZeA2wk4irTtRcwVVyv/q2rCSgdX5INKcuGlHWbZ/yM
	cNYPqUnaI+JnBd5m4S9ThjbUXONs7UzhptKdBAMfNHyLNSvDXSenxGgi3scpJGYchKojX0
	6p2HW9meLzLm8b6FWd0Gn8InvFzo5fY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796241207;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PgGpEl50xqKVFFgEBNzC6+onsxL4SAv0T11x9VsS2C4=;
	b=o8t+mn9q+Q7W76O4Ti8rX7OHsgAPJ5896W/VfGrJiPU7Xau+68eg/02WMSOvD7lI6EbqeI
	x+qOBkbIEBlZd/BDCzA0I9Bbv97NyO1Iy+Xp1gadf8E4N/7g971Vpe7XSev+AR4IAcyHiN
	/wmMyUS+mFpIO8fxHnuHaAZtH2dyJZk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=c7fraKK8;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf21.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso137412485e9.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796241206; x=1796846006; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PgGpEl50xqKVFFgEBNzC6+onsxL4SAv0T11x9VsS2C4=;
        b=c7fraKK8fs4HBgmJ0A+QjZvKC0AZ815CNzrYUuiiTBsyGsb4Ilq6NqMdZWL4vKzTkw
         pGuZT4numQr6JIosNhBuSDO8upXT+8R9tPpYjS2oLvQ3ImthniSsbOeoR83WxFXDa8NB
         qrvEgV5GnmRl9Iewk2Pr1TzOs6fU4qmPw3PAz++owbmZa+Vp4/9cZhrVtZ7Q2Qz3HDVw
         ksbvJzu8rpXLegWjCQ/xylw7YHQEOBP967vlKqv5DP576PPnHAH26U+cS3YaEDZpUpgO
         jVN48LfsUx4iZZrDQ0rIyck2CUtWh012EkprQFF2sBXg3FJQpPuJLwCiWnyR7YxeU3/f
         u84Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241206; x=1796846006;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PgGpEl50xqKVFFgEBNzC6+onsxL4SAv0T11x9VsS2C4=;
        b=CXNbF73BG47kRtGTdN1bu1Eu0HMkfFLNpCVKXShTM8PLiTgrk41eCCN97+kAiDZ3CH
         mzLWJR6aGiCJh65G61eFZ3r39k++E0nZtz5tiJPRttjbAsSI2G//uky3wR45wvs9xMWD
         1xLFZfBxCPYjDujE0rSo3vbN8Y8d4yA5oFfvRmAgsW0pl1iSEu0xIfBaUraozJ1VRlGI
         4lmIJrTBswjtFr/406eo+FGp2jlem4E+R0TqkKXE5OFCSmIK25XelcGagnw3W+hiNYXH
         2in52sjBGcpM89vEN8U8KbR/9sEj1kRbCnu0zlkW8tVjl6kVGre8tZZ1pXO1Rgzglgf3
         dUdg==
X-Forwarded-Encrypted: i=1; AL+hErFU0PrjvpDwAiZom+c1EKA3lR7lgZjGkXLFHzHbDERgyw7Y0/FQ+/Is/tDxi8lWrx/OniNDBTmYEw==@kvack.org
X-Gm-Message-State: APuU4Z/DXWPo3FOmPsn5X23/uQ5i24o/LuDgvBtPIM42A25qLitMOteq
	ARGX7tMGX7Hu6T55GY9xDX+QvQxDne2mSPC8HX32JzwTTwBOMzeu+dz6jRewSJPotjw=
X-Gm-Gg: AZFdTZcwmewK2E0I915MxE5xK7udTk19Ing+svM9QWiYVj2NPXvk/H8bakaH2PyI1vR
	zj/23lm7VAC+xYf3PElXiOBfB8Q2mUkJZPqmNX5ZPWopaCogpHd0DJZB0maG911+Q9ApbgsWQuE
	Nj08EcxreQjLL2IzPgTbxFFgSPdpg7Sy+BTHNf0RgdH9eaJ17H1fyYoZVeNzURQgH0zq5qXHPro
	q+8+8+8FfHN48TF5l60M9TZy6KtzKou0kcn+SMWbkEr4v9WGbvsRKdXZDdf+xpehCWvSSV/tvH9
	tYcB688RGfvSlQnAhoLpYndSgiUXle+jBauB3PSy7Cvg3Twj8kdNPIXv5AQufaZagKlRjtZcpGS
	ZgUQG7n1zyJxRaCQgfoO384qLwpbCR/fNeuGkyItjkKAozcdTaKtBnalTSY2Wg6CAiuyX+kdGA3
	0iWf8foJcwUiv7UzAKxfgOhhyddXRKrRVpYz6kwkd1fiiMM+E3S0FZkT/MYx0A6KAQ7/H8QbOug
	a7x6rdpJVPthyxeetz/4Vos9/sRSFhaOSqWwcl69d1MNhZCCeDxPLfuxz2E4s2z6nAC/0IJoRr2
	4ozTI/VylW3r+nZ/qCOIOSTPEh9a4UACsjT3vmFDweRrNqJdxWoHkIIePL7z
X-Received: by 2002:a05:600c:3f07:b0:4bb:d92a:6db6 with SMTP id 5b1f17b1804b1-4bbd92a6fc3mr47119295e9.8.1796241205886;
        Wed, 02 Dec 2026 11:53:25 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm11534345e9.9.2026.12.02.11.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:53:25 -0800 (PST)
Date: Wed, 2 Dec 2026 20:53:24 +0100
From: Michal Hocko <mhocko@suse.com>
To: sashiko-reviews@lists.linux.dev
Cc: David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: Re: [PATCH 09/10] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <axB3NJ9PXVomY081@tiehlicka>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-10-mhocko@kernel.org>
 <sashiko-outbox-246219@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-246219@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 614CB1C0009
X-Rspam-User:
X-Stat-Signature: ktotg3mb9wt97aehyfguxyhj81gqcaab
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796241207-128612
X-HE-Meta: U2FsdGVkX1/uy2amahCIATC6ERBCTMIVS8sJvz8PUwXzBmqFX8qO8nq6SfmfeOFhblnsqEJjvYbtpfGWEIUHWQit7qbCTBpwz73jb0RaHpyT8anhUKGb305d0YzL68kySDRsyINSsclRMNxvsl1WbTO+jOLaFkUrVm0WUCZSZuxIBIQuyazRsFqLWqvITzaLZQdKlMBzvFk9uXsvJI9uDAwtGBnGDJnCRbHtRMNzJHs1L3EjBksa0JFyEJoP+XmVxlO93YpE/MbRfV0rP3eRfHJRml+MlflccHoCu43O1dJGNLvbUam078PtFdUVBoBTgaCE3fXITmgm6dVI+TH+Oz1wWKZ2UDrfusZXZ/BCr6Lb1TV9TY4MZZwt7hocbKiqQM4MdpXX+3UkV87bpSck+ol/4p5mt+mS0ey5XyV/6Ratpl71u3/XqlcZcJyczpRL0QujAyQ2dY3ugnbFs5g56kRXvF/qS3LmO4fw/vkXSwUVl2jTVBtubz8361WthybFN0UbDVy9HT55qDeRQGqxlVDxMiqg5V31AI24yReAzkxN3pAcExlLN0YgEkHLZnCgkzweQpDmxZDZKOw+ls/Iv3Z7RsY7LKV1s1GS0b6x09robsI8A9noDa6mqFBZuGjlD1Qb9xxLNbEzyAp8psJuhjobilJCV9gm9m29KCf5pokEGmKoPflE6zhUPD77g/K+efZgl8pNPbr6n3m1ap1qDQEjSp7UkHQH+Y0BstlPiizkH0c0JYK8LKK+6KNOqA+U9EU7eBuwnrQ7kr+8oIcznyWRa3PqktFV5vAVlP8nr3kbcLPS0359YznsI0WwKkKN/spXvz46kgOQ9wnRaZxgkQ2vJBRsGhP9lBnrompuRPTUTxYKKMNnped37CQznYadiAtNs7J0ZLSKe3oKIR37PZslegFTZyA0GOORn1xwH+qpttD2/aTJfy8QkRDfnEvB3I97zX+5BQCWzSHmdgb
 5+rTHxsi
 UtmyTn//Cimx4tGRSeTrBYyQ9QFV8iKN/wUW3wN1CW+NtBNrOY8xD3nUOh+oaPOqjJXL5mNiOjpNq4iTcmwjdgJ9xzysnGW3TTznpxUKAb3s9pfdU/JgaGW8Z2HdyL7/RmFkSan/ZUgM1Ejt3bUk9yTEI7tng6vKAZPjaFz+1gSO8RhEBdZ8Yfa5voo07hhsuIuvWRDTdG8sDA/GVz/beka8M7T5QSecZfhqZ2GN+Hsgjqcl4zPihFk+Tw14ko4XpFtPkz7vSNC6zUgkdfEE15MHlh+FAM7TQgBbm8pHi2tZyPJv6Bpo5U69sv/4ixXh2+GrtM7hJuDONfrpDm8XkEAAEBNDNzdS76tpiOR6/qjwUaslmgzggMwygNqkHeCLwctZLjhLJlhJZ7ltUmpH0F244gZYUI5IAgvk17HlC4rOwmZco4Xm0Gki+qjkwKkngafZF8KNyYjgHPwPChtKorn0DHhKFk5lyaRyQngEepHG25Tunn+k++KdXMPWCONE7oY3Bhfzh3O0WuQ6HBwPFiQR/UJnt/VIta7/RszOOty1TuQZ+qzziyTglddPI0UrWnTFgiOh4i3KrIufHm/jkUEPrmDa6O/lli8LGQ4/AD3f9hoGmF35xCkDJzn2SNXYnr5DTtzDGWpy0SUF5nwclh8k8l4eU9MQnw7xc3e3RKB8NykwAL3OYH88mnKdghYw/n6gKg0trQbZ2y3U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Forgot to CC Lorenzo, sorry about that.

On Wed 02-12-26 16:31:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] mm: exit_mmap() delays tlb flush and MMF_OOM_SKIP across
>   free_pgtables()
> --
> 
> commit 1c8250a513b4c920254c3d354feba98a795ac23c
> Author: Michal Hocko <mhocko@suse.com>
> 
> mm, oom: add rcu_barrier before hiding victim from the oom killer
> 
> This commit adds rcu_barrier() before setting MMF_OOM_SKIP in
> oom_reap_task() and exit_mmap(), and moves the MMF_OOM_SKIP update in
> exit_mmap() after free_pgtables() and tlb_finish_mmu().
> 
> > diff --git a/mm/mmap.c b/mm/mmap.c
> > index ec55ccbb88055..8974405faf490 100644
> > --- a/mm/mmap.c
> > +++ b/mm/mmap.c
> > @@ -1317,20 +1317,8 @@ void exit_mmap(struct mm_struct *mm)
> >  	/* update_hiwater_rss(mm) here? but nobody should be looking */
> >  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
> >  	unmap_vmas(&tlb, &unmap);
> > -
> > -	/*
> > -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > -	 * killer will only skip this mm if it's already freed all it can.
> > -	 */
> > -	if (mm_is_oom_victim(mm))
> > -		tlb_flush_mmu(&tlb);
> >  	mmap_read_unlock(mm);
> >  
> > -	/*
> > -	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
> > -	 * because the memory has been already unmapped.
> > -	 */
> > -	mm_flags_set(MMF_OOM_SKIP, mm);
> >  	mmap_write_lock(mm);
> >  	unmap.mm_wr_locked = true;
> >  	mt_clear_in_rcu(&mm->mm_mt);
> > @@ -1338,6 +1326,15 @@ void exit_mmap(struct mm_struct *mm)
> >  	free_pgtables(&tlb, &unmap);
> >  	tlb_finish_mmu(&tlb);
> >  
> > +	/*
> > +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> > +	 * killer will only skip this mm if it's already freed all it can.
> > +	 */
> > +	if (mm_is_oom_victim(mm)) {
> > +		rcu_barrier();
> > +		mm_flags_set(MMF_OOM_SKIP, mm);
> > +	}
> 
> [Severity: High]
> Does removing tlb_flush_mmu(&tlb) after unmap_vmas() and delaying
> MMF_OOM_SKIP across free_pgtables() leave gathered data folios unfreed
> while blocking the OOM reaper on mmap_write_lock(mm)?
> 
> unmap_vmas() clears the PTEs and leaves up to MAX_GATHER_BATCH_COUNT
> batches of unmapped data pages queued in exit_mmap()'s on-stack
> struct mmu_gather tlb until tlb_finish_mmu().  Once the PTEs are cleared,
> a concurrent oom_reap_task_mm() cannot reclaim those pages from the page
> tables either.
> 
> free_pgtables() then runs under mmap_write_lock(mm) and takes sleeping VMA
> and rmap locks (vma_start_write(), anon_vma->root->rwsem in
> unlink_anon_vmas(), and mapping->i_mmap_rwsem in
> unlink_file_vma_batch_final()), followed by rcu_barrier() still under
> mmap_write_lock(mm).
> 
> While exit_mmap() is blocked in free_pgtables() or rcu_barrier() holding
> mmap_write_lock(mm), oom_reap_task_mm() fails mmap_read_trylock(mm).  After
> MAX_OOM_REAP_RETRIES, oom_reap_task() sees MMF_OOM_SKIP still clear, emits
> false "oom_reaper: unable to reap pid" warnings and lock dumps (regressing
> 97b1255cb27c ("mm,oom_reaper: check for MMF_OOM_SKIP before complaining")),
> and sets MMF_OOM_SKIP while the gathered data pages in tlb are still
> unfreed (regressing a35b6312255d ("mm/mmap: free gathered pages before
> MMF_OOM_SKIP")).

OK, my primary intention was to delay MMF_OOM_SKIP primarily. But
dropping tlb_flush_mmu seems just pointless (well, just to save one
branch in the exit hot path) and it can actually do more bad than good.
I will fold this in

diff --git a/mm/mmap.c b/mm/mmap.c
index 87b081f85370..0b19c720473a 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1313,6 +1313,10 @@ void exit_mmap(struct mm_struct *mm)
 	/* update_hiwater_rss(mm) here? but nobody should be looking */
 	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
 	unmap_vmas(&tlb, &unmap);
+
+	/* Free batched pages during unmap_vmas ASAP for oom victims */
+	if (mm_is_oom_victim(mm))
+		tlb_flush_mmu(&tlb);
 	mmap_read_unlock(mm);
 
 	mmap_write_lock(mm);
-- 
Michal Hocko
SUSE Labs

