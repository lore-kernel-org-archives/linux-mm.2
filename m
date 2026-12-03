Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB693606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=RW+JPjJH
Received: by kanga.kvack.org (Postfix)
	id 022896B05C5; Thu,  3 Dec 2026 10:38:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3C576B05C7; Thu,  3 Dec 2026 10:38:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2A826B05C8; Thu,  3 Dec 2026 10:38:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B75806B05C5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:38:02 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4B9104075B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:38:02 +0000 (UTC)
X-FDA: 85503077604.07.78EC81C
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	by imf19.hostedemail.com (Postfix) with ESMTP id 475B01A0012
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:37:58 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=zte.com.cn header.s=z202610 header.b=RW+JPjJH;
	dmarc=pass (policy=none) header.from=zte.com.cn;
	spf=pass (imf19.hostedemail.com: domain of hu.shengming@zte.com.cn designates 160.30.148.34 as permitted sender) smtp.mailfrom=hu.shengming@zte.com.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312280;
	b=A1iEnBwtsT3qaaY6fe7D4zXVJ8BuRKsKsyzRRNWjZOH56/SzWyuYtIZbixXlxCc3Nc7JFW
	4Zt1z7QXyKc4I52b1nQgh7zCh99qS3Z+TrvSlXYzf+DqO/ghl35yX/epc3VaHhIUUbIez0
	+40eUMdXHqsbyklCqHCa6vEp8fMZMnQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312280;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=192aK0hXughlTUF1E4rvNPsGuBDkdk9dVJaj26SKUBE=;
	b=QebnQ7fmBsj+qrGfI+MgG7SXFDCkYnJ8qxCOepqzg8p4xa+8Q2uNbbH1ZFiJOwngwa+tEv
	njGKLOyRDFRRUbmYd4bDI6PZ2N9cMu4DCX0O3SugubNJrsMSaX79biCrF0gMs/Iy7vMEE7
	PQmoAeFnhHUoAMS8/8dvfuk1wlMNE4k=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=zte.com.cn header.s=z202610 header.b=RW+JPjJH;
	dmarc=pass (policy=none) header.from=zte.com.cn;
	spf=pass (imf19.hostedemail.com: domain of hu.shengming@zte.com.cn designates 160.30.148.34 as permitted sender) smtp.mailfrom=hu.shengming@zte.com.cn
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgJfh6nKcz5BNS0;
	Thu, 03 Dec 2026 23:37:48 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796312268;
	bh=G/OxmI/NMETZFyi9bxijG6pctKd6d6TTp1qyA4sjw5M=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=RW+JPjJHZhzRCBf7MM62nPuXii00t2IYl29CerYRQb25g4ISn5y9lvxnWJUE3P5+v
	 J11qdWVhT/2hDTPdAHw/5BlzSnrhKY4S+EUAUsheFHl0fxHqdIzaq0+onDRIn+PpUf
	 31pEAnuzAyfng/b6towIuiy30lbpZOM9yTzT3li0hWkcRZvhP9eX1Lc6pegJaPCh3m
	 XM+ACXhJzTsSMOfTsgqCDsc5NR5d/YIIEIDZRjyZREinwHdQyBUemPd9Xapts8LrTx
	 +yGmXJlpa3jzjoo4mdLtYHOtjA7Z+7CS4RujxXjoHOyw7Fv5VscfnL0BAVfW9d4Vru
	 EPOaujRJgOGMg==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl2.zte.com.cn with SMTP id 6B3FbgRh076569;
	Thu, 3 Dec 2026 23:37:42 +0800 (+08)
	(envelope-from hu.shengming@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 23:37:46 +0800 (CST)
X-Zmail-TransId: 2afc6b118ccabf4-2571f
X-Mailer: Zmail v1.0
Message-ID: <202612032337460577xHiN4sP0VLnsUJRU7NbC@zte.com.cn>
In-Reply-To: <axF-wkau6VGK81Qh@fedora>
References: 20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn,axF-wkau6VGK81Qh@fedora
Date: Thu, 3 Dec 2026 23:37:46 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
From: <hu.shengming@zte.com.cn>
To: <baoquan.he@linux.dev>
Cc: <akpm@linux-foundation.org>, <urezki@gmail.com>, <linux-mm@kvack.org>,
        <zhang.run@zte.com.cn>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gbW0vdm1hbGxvYzogc2tpcCBjbGVhcmluZyBwYWdlIGFycmF5IGluIHZmcmVlKCk=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B3FbgRh076569
X-TLS: YES
X-ENVELOPE-SENDER: hu.shengming@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 23:37:49 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B118CCC.000/4jgJfh6nKcz5BNS0
X-Stat-Signature: wwmgxg4knjw4xwabay7nkr4j7gp75eqz
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 475B01A0012
X-HE-Tag: 1796312278-448132
X-HE-Meta: U2FsdGVkX19vnG8xjdXHbOaOpl92qEmeK564X9Czc4YWc26UmupKJ2792lGISh16bG7RevOSCqq5EIpwYLjtypa/jJgW23o9/L+uwHQhCEhDbsXbzqiX/gduZo9zn7gZvwKxnrL24StZrb2HtUhrZfstla6GO6Q9RT+f0xMpctF6BOMOJ1ssAQb992+xlqktPXRpDiLMdSaxgdf7qKOWWupQI/YY0bD8NT7qwQwCe2nkoZeyQXhdEVzLnAi+nhg9RTZdJ01jkoefXPnHdjAvRnd65oYaaCgp900PwY5wsfnqH6L6hAm4pItaIJ61R+y4xVYk3PWZoq9YhdqL+2Mf+sdlCkOpszlQQjq6dWCWvM3LJYkWUONT1Q48IrXSQpRzQmbzRBYKAPM2a56AK6YxQ5SvGuWYdP97viIrZcVLNg0zYbcUfROXh2auA5ayZTjZs+EbHuHMAszd0YgjmFTVA33o4ffRdyw/TMqlUZ1LmbRJ1GZWLgEA7mcWmn7BMhT3aMIC32RFH0CzbeVJGPSYl81j9+kUq9HxU8YjrjfdxK2fUN8xp65sfkJPtzuwbq6+/X/KX9gxIAIKa1Lx/iMBhDJNaZEvCTq0YEsbg4Xvd1+Fbnmwy3nXaW/WalbY2VLPI2Uy/HXCCS8H88d1f/y+gzguIEZmpSgcrdN0p6psut9zYfV/dBEpFyv+J/VjzESW5RSfqeWAsgp6du/uQviyqVxKgcDAG5L5NHZnA/SlL6QUBzjne+T3dnHQVbapMTzcuWEWOocFfyaxNoidbEqTglyLATm3/sKCH5ToisYFkZA27ubd1G5BgZ88TgGsZ1WxwJltfbFervcciYfQLjlR9ycYYUHzLG3LudlRidpBPABpZzsC6oAKmXVZ1lCN1jtys0p+Nzl2I4BeTMJVcc61/+KnNXQ2RKx4W2yQFmxPR6u7Uij9uaGAK4v6gKFyuReVYdjYs7F1oSf0vaC/tVU
 ApnQB2bX
 nNEjV2cI5KwC+ZCs1QctG9zEJe2Nk+vR/yLVvBAatYJNSQV9M58ZWFU4Nk3cKfNAI7+3KiyFHvJZ6YXYW12WJNP2FPTNnZrSExf2aMh0x15jtJxYVjbr9pw3k5ioK47DNGtOs3Vv31gUoaqyL5QeBj3yqd6xprc1XezNVgf1R0nIPlACqOSAej8sONCOvL89vBu9GA2y0R35ubWHmRBOpGA/LIptHwFEm9GP+NQIfBHwytXZ5eSQURI1gm5eDy02YpMIHpvUgnex0eZP9466AlWct9Ymv8ivgCWS/3367H9bkkXsUOHAv7wLMz/2kzEdaiqiQwaKWyGOLShtzqwL5G/bSKIJ20q8wjWhMtMXvcXT2HJJhiCgwHDR5hWDVGi7DexWrs+dOPBa6tjXdCq9vx4vXJJt2n6qJFgZ/xl55mrw/fS6FzyoUl5u8/1riNrjoLejfdwmyaM3hNnJ23VJLFVBcSZm8N0PUyQRD3RUAV1pk/xovbVg3bfd6H4rXgB1v3gMHIHDUHg1gnBF3PTy8xqD/ig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On 12/03/26 at 04:55pm, hu.shengming@zte.com.cn wrote:
> > From: Shengming Hu <hu.shengming@zte.com.cn>
> > 
> > vm_area_free_pages() clears freed entries in vm->pages[].
> > This is needed by vrealloc() shrink, which retains the array,
> > but not by vfree(), which immediately releases it with kvfree().
> > 
> > Add a clear_pages parameter to skip clearing when the page
> > array will be freed. Pass false from vfree() and true
> > from vrealloc() shrink.

> That's interesting, how did you find it? It's a very tiny gap, I guess
> it's reported by AI.

Yeah, we need more tokens! I spotted it while using AI
to help trace the vfree() path.

--
With Best Regards,
Shengming

> > On a 64-bit system with 4 KiB pages, this avoids 2 MiB of
> > unnecessary writes when freeing a 1 GiB vmalloc allocation.
> > 
> > Note that Baoquan He's ongoing VM_SPARSE series adds new
> > callers of this helper. These callers should pass true
> > to preserve the existing clearing behavior.
> > 
> > Link: https://lore-kernel.gnuweeb.org/linux-mm/20261129150755.191662-1-baoquan.he@linux.dev/
> > 
> > Signed-off-by: Shengming Hu <hu.shengming@zte.com.cn>
> > ---
> >  mm/vmalloc.c | 15 +++++++++------
> >  1 file changed, 9 insertions(+), 6 deletions(-)
> > 
> > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > index 320e981188c9..fa402bd38879 100644
> > --- a/mm/vmalloc.c
> > +++ b/mm/vmalloc.c
> > @@ -3541,14 +3541,15 @@ void vfree_atomic(const void *addr)
> >   * @vm: the vm_struct containing the pages
> >   * @start_idx: first page index to free (inclusive)
> >   * @end_idx: last page index to free (exclusive)
> > + * @clear_pages: whether to clear freed vm->pages[] entries
> >   *
> >   * Free pages [start_idx, end_idx) updating NR_VMALLOC stat accounting.
> > - * Freed vm->pages[] entries are set to NULL.
> > + * If @clear_pages is true, freed vm->pages[] entries are set to NULL.
> >   * Caller is responsible for unmapping (vunmap_range) and KASAN
> >   * poisoning before calling this.
> >   */
> >  static void vm_area_free_pages(struct vm_struct *vm, unsigned long start_idx,
> > -                   unsigned long end_idx)
> > +                   unsigned long end_idx, bool clear_pages)
> >  {
> >      unsigned long i;
> > 
> > @@ -3558,8 +3559,10 @@ static void vm_area_free_pages(struct vm_struct *vm, unsigned long start_idx,
> >      }
> >      free_pages_bulk(vm->pages + start_idx, end_idx - start_idx);
> > 
> > -    for (i = start_idx; i < end_idx; i++)
> > -        vm->pages[i] = NULL;
> > +    if (clear_pages) {
> > +        for (i = start_idx; i < end_idx; i++)
> > +            vm->pages[i] = NULL;
> > +    }
> >  }
> > 
> >  /**
> > @@ -3605,7 +3608,7 @@ void vfree(const void *addr)
> >      if (unlikely(vm->flags & VM_FLUSH_RESET_PERMS))
> >          vm_reset_perms(vm);
> > 
> > -    vm_area_free_pages(vm, 0, vm->nr_pages);
> > +    vm_area_free_pages(vm, 0, vm->nr_pages, false);
> >      kvfree(vm->pages);
> >      kfree(vm);
> >  }
> > @@ -4643,7 +4646,7 @@ void *vrealloc_node_align_noprof(const void *p, size_t size, unsigned long align
> >              vunmap_range(addr + (new_nr_pages << PAGE_SHIFT),
> >                       addr + (old_nr_pages << PAGE_SHIFT));
> > 
> > -            vm_area_free_pages(vm, new_nr_pages, old_nr_pages);
> > +            vm_area_free_pages(vm, new_nr_pages, old_nr_pages, true);
> >          }
> >          vm->requested_size = size;
> >          kasan_vrealloc(p, old_size, size);
> > -- 
> > 2.43.5

