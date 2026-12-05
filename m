Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3831F606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 10:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=foh87/Tk
Received: by kanga.kvack.org (Postfix)
	id D005F6B05B2; Sat,  5 Dec 2026 05:37:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB0186B05B3; Sat,  5 Dec 2026 05:37:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA0A16B05B4; Sat,  5 Dec 2026 05:37:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8D1236B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 05:37:10 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F09F61A05BA
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:37:09 +0000 (UTC)
X-FDA: 85509576978.24.9B5BF85
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf17.hostedemail.com (Postfix) with ESMTP id EAFD440007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 10:37:07 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="foh87/Tk";
	spf=pass (imf17.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796467028;
	b=kTQv6YL5mM5Ftf8XIGwhG/8XXq40CsVn3XUZvB/Hv9qmqmqrZGc407hiV5c1Wz8xXn23nV
	udwXCn8MIOXslMYd8N+Zuc83A5KH0lBsSvgJOVEVm5fPG+rtH+XYHR2udI1+4YCSIk9Rbg
	W85Sj0O/tHbeX3/e8f9OwlVoDPxyOLE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796467028;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oqOzWccYEJUkVJPM+uDePveevJARUGiy8wcbpYpixwg=;
	b=CTS5IwRPn4qEgg7KdA1nc6M9h7l3ykwEjaupOEqZioeeK7yrmmb46USN3XvWE6oxnwBngA
	aXLhn63mCTvaUst5WkTsQXrLUDeXAC6d/uFCbiklelu2vyLTWJiDL0U+1TMP9L2kQQmFzF
	dZIjE111SzXR6LopIwT7Kmi897qkWZ0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="foh87/Tk";
	spf=pass (imf17.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DBD771655;
	Sat,  5 Dec 2026 02:37:03 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 892E13F632;
	Sat,  5 Dec 2026 02:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796467026; bh=UzwyR95Rn9YiFY7FSEZQbxk9hs+9gT4Me7nFIR4YzM0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=foh87/TkJaIGJF2Hit64iBQqMOyTbouL1hMsysTVYOWzMuBg0Uj5n41tvxHyHzZaY
	 bcY5DTUUyeZB9xIyi44ycFzGdK2OlQy5UP0jAtsH5Apla7Hs7uXrSVOt4fI5L9b85Y
	 ggKqOUD/Yr+aGckTCNg/KUnSV4Rf/KZJ3qKWMKGE=
Date: Sat, 5 Dec 2026 10:37:02 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org
Subject: Re: [PATCH 1/3] mm: kmemleak: take kmemleak_lock in the disable-time
 object cleanup
Message-ID: <axPpToUdk5qt-1ax@arm.com>
References: <20261203152515.2270778-1-catalin.marinas@arm.com>
 <20261203152515.2270778-2-catalin.marinas@arm.com>
 <sashiko-outbox-250094@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-250094@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: EAFD440007
X-Rspam-User:
X-Stat-Signature: drw3xhthu35gzg7q8c4hctjkaz4uc118
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796467027-946428
X-HE-Meta: U2FsdGVkX1+PffGVYyGzJPa/dUoymT403ICIPft4r4jUsklf/4bGWXQar8dVt6gaoveVsssQsIl32AFKjt4atXwygkWB6YV3/FKewXYbbvN3r6h2aaza1yW9HeadwX1oYUjeKChM9ae7Eih4qXzXNEbYs55NUL9tI2IdQQm+FaC5dLN1S480Zxv7NiiTqgfFEn3tQYA3gyhrtv6Nx7XCnUdC+hctRIkdgo7uVLc2cn2IAbka8zCIon2OnaGodqs6NM6DFVNGpr8ZXMK3oms0m3nmDlEJrXA5jXmocpDGdQ0ImO1dXbw2iQa09zmDb2cC6NB6qRwD4r2JMtxlOmj8Z52Q0f+o8PUWjx5l20pM+GQlh5MwYASRZCI3nkPgkphDqi1tMrtesUF7HwJYN1HFmUsk+LVA0reelIh2M2LFBcjjPP9H4OxDv8PINUn7Y0EM2A/EbNPJyl7rA5MZsx3guI4EoR/3L0/ES8YAyip9sSCOXlPkBKBdqOAr5Aa+dw/0jfqddVZD1Qp5KVZH62XobtGcwdJz/x0o+CYYnnsbFZV7pWHnR7i4/ri2o4pbPoS7H1mJqhndSd5SFrseF2yDXvkQausbHiiBr+3gj4mD4eeF637Fc+NWaYWbOXORTpY53xmqxGlvf5CH0YKQRzYUhN8OcJDdUHKnVKuWBy30Ymh91CfRT0GQXC5LDc3iWmrT9hPpCTJJ9K6O+s9+p/mXpiX7CrOKvjpKHJykBK986VvdFkLtlFzf/hRZCoG5gLyTWnX+cxpEOKkm/a37wF/0Ur6GhewPScyeCpiq0/QW4nZLytgiLdjxSajeAQaoctS10RoRVGlibUVVlsONHuW4LKRM/sQzetZI987qgWr8hyYtsd9iYeJ3nC8YQuWE2QxOBKOdcBXQceisB4/syNvKHfjl16v0Ws9Y2VcEBEjXB2wAVHaOc6uKmNo5AqpcfalaAjt27RRFUpeEXWJsijH
 zB3fd7Ns
 3fPHcKwo8V+PBgMrValM88J4OmGg4sZ9WieZhYodCOxUW6Ah8R5E4TgBjUpXLEwFIIxWmE11PLpwbiKGZ3Of453A9nZEWrzpqslsN8SVFNQv+Daug41pHhp0yt8uzQBdHXB1A8tVMrObbOtP2ZE6rLD4ShlSle73NcTYVhu2TYjAd9XBv9MRoTTJKSQ6zviL0GEJigvlFNYh0Ip8eLA8I4hsMXoLfVtXKY98CB7pSFMw9h80NMn+3eJLU+4bgyx/+Ri9gg7jeii8i38Qk0j1233/TlVq8jZv7uB24wRabw1C+tMl4TfALjELbH8ema9U24EPfg3GKblpRAgzC2CF5zOc+TaZbo51ExwhAf/MqDGgklKfHFTpUof5+I3CdSRe05YP4LOex3KwwMdqLsA89rYPDVO9DVGvmD5QzJ2yfACZa0YN9KSF5t4eCyCU6yQPjXNbv6B1xVBozdwBLXdwU+85nc/O2Z6RQ3POLjC1WSynNOV5FwY6ZbDHh0JWFLCcPu0wS/yY+ifygJNWrE2Uo5xVwurT+6wJHgQgzoGTSljf8Q8eyDGdQYXGYIUlhUOVcxoZA9zHp/VhKLUjaiy5d1TyCDRTsJWg7TkQa+FP9sGubt6E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 03:25:49PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: kmemleak: double remove and UAF in
>   __kmemleak_do_cleanup()
> --
> 
> commit 48955aa5e1c8f3cd5cbd6cee7646e58ca94dc439
> Author: Catalin Marinas <catalin.marinas@arm.com>
> 
> mm: kmemleak: take kmemleak_lock in the disable-time object cleanup
> 
> This commit takes kmemleak_lock around removing each object from
> object_list in __kmemleak_do_cleanup() by repeatedly popping the first
> entry instead of traversing the list unlocked with
> list_for_each_entry_safe().
> 
> Link: https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com
> 
> > diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> > index 20c0eb41c8730..9c2d01fd41134 100644
> > --- a/mm/kmemleak.c
> > +++ b/mm/kmemleak.c
> 
> [ ... ]
> 
> > @@ -2473,15 +2473,25 @@ static const struct file_operations kmemleak_fops = {
> >  
> >  static void __kmemleak_do_cleanup(void)
> >  {
> > -	struct kmemleak_object *object, *tmp;
> > +	struct kmemleak_object *object;
> > +	unsigned long flags;
> >  	unsigned int cnt = 0;
> >  
> >  	/*
> > -	 * Kmemleak has already been disabled, no need for RCU list traversal
> > -	 * or kmemleak_lock held.
> > +	 * Callbacks that passed their enabled checks before kmemleak was
> > +	 * disabled may still be adding or removing objects.
> >  	 */
> > -	list_for_each_entry_safe(object, tmp, &object_list, object_list) {
> > -		__remove_object(object);
> > +	while (true) {
> > +		raw_spin_lock_irqsave(&kmemleak_lock, flags);
> > +		object = list_first_entry_or_null(&object_list,
> > +						  struct kmemleak_object,
> > +						  object_list);
> > +		if (object)
> > +			__remove_object(object);
> > +		raw_spin_unlock_irqrestore(&kmemleak_lock, flags);
> > +
> > +		if (!object)
> > +			break;
> >  		__delete_object(object);
> 
> [Severity: Medium]
> Can this loop remove and delete the same kmemleak_object twice when
> DELSTATE_NO_DELETE is set?
> 
> __remove_object() skips list_del_rcu(&object->object_list) when
> DELSTATE_NO_DELETE is set, leaving the object at the head of object_list
> while still erasing its rb_node and setting DELSTATE_REMOVED.

Thanks. I'm aware of this one (already saw the report on sashiko.dev).
I'll post a fix next week (life was simpler pre-AI, I thought all this
code was race-free ;)).

The race isn't new and Weilin's patch ("mm: kmemleak: serialize
disable-time cleanup"; now dropped) would have hidden this specific
report since the cleanup held scan_mutex and the restarted scan thread
had to wait. However, while digging (with Claude's help), I found two
more races in this area between the scan thread start/stop and kmemleak
disabling.

There's also an unrelated, pre-existing deadlock between "scan=off" and
the scan thread waiting on scan_mutex. I'll post it together with the
above.

Andrew, do you have a preference whether you want the fixes on top of
this series or just re-spin a v2 of 5 patches?

-- 
Catalin

