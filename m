Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64ADD606A330
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PBuPTJUA
Received: by kanga.kvack.org (Postfix)
	id 2B7D26B00EF; Mon,  7 Dec 2026 13:21:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2414B6B05B0; Mon,  7 Dec 2026 13:21:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12FA46B05B4; Mon,  7 Dec 2026 13:21:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DC0726B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:21:22 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 671341A04A8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:21:22 +0000 (UTC)
X-FDA: 85518004404.01.2F71AAE
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5DAE820007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:21:20 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PBuPTJUA;
	spf=pass (imf31.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.41 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667680;
	b=NP8jxfZY5Xu2xg0DhuIfOQqW6bpgdMqhDmehZWaQR+5k8VkwVtYO//M9FudEE2165BtOq8
	mmjYpaZDayLTbD0DDtcAft1dbTo/7XpwC/JC0YfHCfV5Eogjfs4UPtP2F81SO1pM8xjQhe
	mQYz1Ktwn1ZfYckWy74KeTLnhTKdKUs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667680;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4O3OJA0nBbUKA5hCJahsNBVisrpjyt6TeSG9T6BscEY=;
	b=HH1u21ck3ZJAklqUwJ2iLnNjeU61j+qVrmzWBlqyiA4X0G5F68LoY5ihXUOOFwYYcgqF3r
	6Rglhdz0wDlFNXdw8FYQo3hOb0bzi3gklh6DpH3IJ507BffJNsc6HQ+25ebdw1EBaa/Fgz
	4u58/kYfxkx9KN1Z+32vSpqcn6hIZQY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PBuPTJUA;
	spf=pass (imf31.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.41 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so4564151a12.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 10:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667679; x=1797272479; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4O3OJA0nBbUKA5hCJahsNBVisrpjyt6TeSG9T6BscEY=;
        b=PBuPTJUAgVIGl+W2zMQuupVywHlF9QWfBWu0ZPb8jujFudD+XBblOx1dHvAVmM/OBk
         YMDiv3t/ozObpYFU+qdARrgrHZYlm8vFS8vhI8rgxdYSzkiG7NO7qz7A+zBcJxxyTycx
         /nzhW150/WhgeOnhZtD8Hu7RZr1cwjhPgYM17Ni9f+b5KYQYR+92JfbB2L/X5cMnjWDa
         7MweSIpt7BnOQFXcOmPv6g1my+Xhf0/Uk4B04uOi6OwDX1ZNhq7XDfatMQYzKaiWEGwY
         AqidV2N6685nNxvlFYxufrwIaqEIFOmLRpB4UlNMssQUjm6/O8LAsJe3iKQLqw1RB4f6
         qXPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667679; x=1797272479;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4O3OJA0nBbUKA5hCJahsNBVisrpjyt6TeSG9T6BscEY=;
        b=HlVKxyAYhFq6wGEGVOWuKTuJHuyoo2pApv1+gU6jQ9cXrP33N0YgnPlsNmdOG5+TAS
         WUKB0Tacqif4g1yw8hhkMqIbNoDZmP7ZB1qPcNglhU9fsa2e7GEes8QuTpaYQkfBKDug
         B97LG2PT/sxaHNum8ItNRHClAIw1Ls5qCS/s+X6qBHFuM38LLtMmOOc6NZ1rEyI+Z4MK
         fQtnrACfHvlGlA5LL0HrYkG4kntSlJcGdyaRXc+4oGq4HtTWQgbe0HPCBraLfhL5DP4Y
         5PE1MGTTMnrewbxA3GnZEaRnWY9XOzEQdR4QCZ9pRJVSFdNV3PQW38zjI5q3HKXKp8n4
         vpzg==
X-Forwarded-Encrypted: i=1; AL+hErGYUJUksmfrQHNTRWSy6OnBYzQm0Sppmc+/pojC3dUEUIjVX5iADQZgcuQpardFmNAowOqm07vQpA==@kvack.org
X-Gm-Message-State: AB4q+uHsTR91KjPykEZyi68+s7zPvWWmw2WOCDtvZs+s0vDaHbaSHMHj
	vDG2QfZafgymuvKwfEMdMO83N9jnsKE2bR61uTh9LqxDoF0CKGr6TqLv
X-Gm-Gg: AZFdTZeFL7PJ7R4i0pX/anun3sGbJ9DHL42z1brQ8vKx6G4/LxB5lY40f/h3Ir3PUd7
	+/dtDuQEy037zH15Lt8HYL9H/z6+Dvr2chGeykRr4mDddR7OHZvePQLOs4fYSkDXqZ8IHtHqpNX
	kqKA5lHweQiqbcF8j6vGmhEzgx5WVarYtdoYhrme0jQuYl4BuvwarElQS1Myq060aMIN9WHXflE
	T5xBGMIzBiD/yCq7jFCDODDI4t0TFhrmUBEuzw+iJwtct69HakCvZVdSan5zTlMGyMt1iLjyymJ
	1Loge9mU9qy1gARVrJXSQbIqfgIGxeu1oC1NaRITJJILuJna885kG/VdNpoEKQk1fU7FzVqLp2W
	mJS4YNMC7SP2lw1q1sgYxy8dEzUxC5beTHSR0B1dv+nI5lKNGZnm+BXG9swDvHsIVxXG3wWlx2O
	od9/eaIiwj6/SzwfEUOFuvytzRz4NQMCSm5KsOresLmfDmVd9kYJKqenDxftWDHiiV8Zhj/EuN4
	zycNM2OIJct7Wa+/JcbXAIaOXcHrO0JgpCekmtosxZsrTYnc5FuyTUEl7SvkjSvCExqu0mtp2kN
	o4T0lF3ZtwL1+g==
X-Received: by 2002:a05:6402:4506:b0:6ba:b340:4d1 with SMTP id 4fb4d7f45d1cf-6bcc115d117mr6807696a12.21.1796667678780;
        Mon, 07 Dec 2026 10:21:18 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4461sm3565077a12.3.2026.12.07.10.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:21:18 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Mon, 7 Dec 2026 19:21:15 +0100
To: Baoquan He <baoquan.he@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <axb5G37Z7B0L57mi@milan>
References: <20261201173727.90526-1-urezki@gmail.com>
 <axYhGg6Op8nFoO9q@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axYhGg6Op8nFoO9q@fedora>
X-Stat-Signature: ugnskcdsg49qnxqeksa5jp7c7ndqmyxe
X-Rspam-User:
X-Rspamd-Queue-Id: 5DAE820007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796667680-539744
X-HE-Meta: U2FsdGVkX18r3qa8kGiEgUZ8pfR+DGQQVBgrmL3k2m9SMDpUwWVhvIlCih41bUWiy9SpWXymaW1+C+B3KHayQ9SrXp10pYfaCWvju7SO/CE8baHzwoPUoo2pByyCl7iQeijjotv0euygI4olFJYHtgAKdBUEh+txStZI/nvTr3wZRe7iaL/nDzYcLvBnm5Je699teqXjPj3wjNDr9M9xBUrdaM7ZhrxZicbSlIjgfMQy7Er4qc6cfN2Jwo5frNkFbvZUso2W5wlHbSj9FXZEVaFqaOmJ9wkZi9vyVnkARNnFwHCx76v/c6En/IBOC5pHBAVmPEXv/WMEUKST27WEYTuBKBC71Tbk7nXQH43PYyKeUaCmg/S/r9oieFify2ZS9EyQgzs/cnSdYjHyazO//IY2Lwz06iZ0YfvrofenhtIQT/6+n45PUMfPmSvOojFzlvyqQ71fECYkIljt6pgTV28mdykT2vImzKc+WAVgzRoZ3Rb9xBJ96C8BUI/mtxSkfNBhKOJeBeTI0/ACCdZBcqSWpJQT64acZUKDWuFL631U5FPqsoQoXkSi9GXgDUwy/cTpRps3KlpDlHH3Cm3HWpwJLbmW1ibLbpCuFOAGAimG7h8KnAbcs2jVEPffTAY88ahJ18Id1mp2khhtUFmFlI3UdugXjVAvOZFgdrOq9ZpW4wEfPun6bnhZeCF8ggtQVQIiWYQFMVSkAM60RR0ARYu4HHr9N+PX0TPjtqWIEDm6OFXfhreohgWLt11tp9Anx5X1W0i9DxFdUtzSODdT3jCeGx+uHPNBEkok+jdjYn/hF0RMIln+HJnzGjqtklSTxkuWleUdRRDCn48bEs+3i5wtig01lCgnzqbkoJiYSsgbmFPkFg/HnFx3nR+mA4dY5lIJ1DgyR1/cgcGs1zM7KJ8B0KgWPl8TfkNLMSoCVPmeFFD1aIqQwZ0Upeh7KKCZDNd7q6+1W6Py3j84DHi
 AV9nHuKC
 gHGhQPxS+t5qpo3mAdQejOMLrlscLiK7guq1FKg77BwhXRB6+zG0ut2Do6ZHEVywzowtk+7yRL/SeTVsxILUtzBrHnBmsGmoJJnJEk6sOo7Mj+15ta2nAgyu3I7m5/DRzaylHU9QVRLCQN42xLt3YiZubI2+mGhJNxXvrOsccUZS/bezpQarh/H3QAq2Qt9GuSBe5RALTNv6xuZp5xGO91OuywHDd/zNAa9SK9TKcX7Sf/3ZSPKBm6qf0ZUJf93jXuxWN8cAaRBxZ0D2WViEYd/TtdG0498pEAE1pz+A8Xd3wKNdoEyvElZ5rcftwB+bUFKVwfW4LCltDO7222uFERPoC/aCq6hSuGcZ9AEH5qJ1O5uydn06WjUoxwr9LUgF3s90k9J+9J853tT7Vd0b/egdDFLsbtnF2BmNnnBhcENfR/VZf3YNP2dTLDG9xRTEG0KUh+WbwDFYvuX8yylbB6idp9DyP9jQYcTiIhZLyfqoLpDDU95GXhxdRc2d1PdWl8iVcTB/9PwZ3x5ZS9ZjlwIQEl/LrPpUu3W5ex4RpCAv9ozLKuBcJ+Opw2X67ALf+yPP7d+Kt0hPW3Bz3CgPjY8EQ41QR4ugwd76fNMK3bYRsx0ncgj/kHwwKiPDCQpOh2Zh9EjYUwYhg5jjw8031Ks5qn9qvXWjYIMPnN+lk3CwCtLc2LwXeex/yTfwKzP99h5YZz9bJbWob3pk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:59:38AM +0800, Baoquan He wrote:
> On 12/01/26 at 06:37pm, Uladzislau Rezki (Sony) wrote:
> > vmalloc() is not allowed to be invoked from the NMI,
> > hard-irq and softirq contexts because doing so may
> > deadlock on internal locks.
> > 
> > Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG()
> > on BH disabled context") replaced the deprecated in_interrupt()
> > macro with explicit in_nmi() and in_hardirq() checks, but
> > unintentionally dropped the softirq context check.
> > 
> > Example:
> > 
> > <snip>
> > vzalloc() in a task
> >  spin_lock(&vn->busy.lock)
> >   <------ Hard irq
> >    irq_exit()
> >     process softirq on the same CPU
> >      vmalloc()
> >       spin_lock(&vn->busy.lock)
> >        spins forever
> > <snip>
> > 
> > Restore the original context restriction including BH-disabled
> > task context.
> > 
> > Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so
> > invalid callers are reported without triggering a BUG.
> > 
> > Cc: David Hildenbrand (Arm) <david@kernel.org>
> > Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
> > Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> > ---
> >  mm/vmalloc.c | 7 ++++++-
> >  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> Reviewed-by: Baoquan He <baoquan.he@linux.dev>
> 
Thank you!

--
Uladzislau Rezki

