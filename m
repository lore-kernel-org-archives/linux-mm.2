Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7F4B606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NpYhtBLf
Received: by kanga.kvack.org (Postfix)
	id B7ECA6B00EF; Sun,  6 Dec 2026 09:24:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2FAF6B05B1; Sun,  6 Dec 2026 09:24:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4B0C6B05B2; Sun,  6 Dec 2026 09:24:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 784A66B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:24:58 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E739C120795
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:24:57 +0000 (UTC)
X-FDA: 85513779834.05.2A492F5
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0D2A8180011
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:24:55 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NpYhtBLf;
	spf=pass (imf16.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.41 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796567096;
	b=jMVjeDBShp8nrk4d6r0ABZacD1DnJ1kMVN9kEg/p1Z+s+eOIzQmOh3c6U46Y7TnXP5UEHD
	Vi4QfN7yATUtJg7Xb+M/ukjlvjdo7wg+DBGlIhL92OxwMnsaaAl3mXis8STvwEi2ns7ix2
	OAj4ag2DMOnE+lDaqfRz9QBRLaYWNf0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796567096;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fIulKB0kCT3zbwxhw3UCj4FSZBpwBNIwOlWa/2oGJAo=;
	b=A6iybe6k47iL5b/ej/jWG57CuhKWWY4mwugF7VqHs/UfsOTb/YDWEXCHlvY8hU+FklsdNX
	6VyZi1NAGlbcDy/7iCPJ1oIVnfXeqQXUPwwapJZgaWg4VjZI4k686BRAVgxnK70mVx+RPB
	Nzyep2qUFp9OmcIWVRBbzJ4lvUkZZUM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NpYhtBLf;
	spf=pass (imf16.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.41 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5551b16381so37639066b.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 06:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796567094; x=1797171894; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fIulKB0kCT3zbwxhw3UCj4FSZBpwBNIwOlWa/2oGJAo=;
        b=NpYhtBLfpmnj8xN3Rqc/SLWTZ3USE+O+zt17eXghRdo9pKz+evKmnK+WT678oValsO
         FdCTCPeL77YW8BOZpWFu0SXFm/8CJcc80jbhlLz8HAueiizRBpzto9RJ021pxWh/nteN
         HUqUm5YRIiSlDlqb7tNyuj7UFpVtyHm8sxuwfXAyoi3rusUL5joSaZmOP50bqO4I/2nV
         EYGY/E/7MGZUenelfHOwQ47f2h8ubk4Y3LKGOMT1hVPm9sKZt5mbNVOmfYe+JOPqk4uq
         OHTkLV1k7ibUKFmeosscmo8mYH3ORElN87zW4Tc3uMsJ1SWXGVTEYdFa4Wl9XDwO0JEU
         dMnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567094; x=1797171894;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fIulKB0kCT3zbwxhw3UCj4FSZBpwBNIwOlWa/2oGJAo=;
        b=DlrmvD5zLiwUGY3XIjRRCYteV42jYYYnmCBMMyBLSw3v5T9X2aUVIqGIFabX+8BnU8
         AfB56HTCrUZ9pRYqhysYsfzOenfDcFadCW/7YmgqTYxRYDDbcc76UM0ZQC1MLxYPxTPl
         ouic+JDoTC6e7MryMx+IYkXSBA/o2USCJsRfIAp5ZVwVQl1UfVB+Hs4n07TW2BP21F2M
         nMBBoV/AWidKGQdiY7DYQoxdRJNOJaQIt4U1cBozBHoZhd0wihrxLZNrEG+xQ+GzJhtL
         tfDKqERjyLP0FAVfSze+/BViCeGRO0uLB8xl0b5LziTysBvaRuABxgQsgeW3wBoBs6vm
         3XAg==
X-Forwarded-Encrypted: i=1; AL+hErHKitgp9DWMzOzRO/oXcRerDCAWqoi0is2wSOc0uNrw66UxhS2EGs2CNwbz4oBguJhm9yW8nuptpw==@kvack.org
X-Gm-Message-State: APuU4Z/8G1UqVatgIG5topBgurETajG7AsBwfPzZQaotQSgXlMWvLQoT
	a4lkHKsCxg+CnTxPXbtX/cJIEOm0cmG4cVBqgkvCE2EPbUKZ2CPFdw/n
X-Gm-Gg: AZFdTZfefxQVsMrMV5SofDIsTM/s/H/99idwm7iSi2ECqs+hHTXpLtrCwzUHVSC8nGB
	i+V3P+H3EI9oO05FwcRpWPDHlA0PAFeIQmUID5s6PJ+WahP7q1eSJWNVSl4+MGrqmQ4e7ymbxc5
	Z0dZdTgHaJfNAvArOO77gIY6rTekDBmKUnf8y6sxYm0bgiDLON7le4Cay1yQWYmjtN99NXU5dq1
	is9d8gDRcNB9fqPKyegXWDh1rro7zFHtLESbS6l9JHdsdweU8SCQ3j9zf0UCl9bbEMqTliL+Mll
	QBzFsKY47wK7Jjl++1lAt3E1JGYbf1v8icOzkBXw108TUCg8PU4kfmLBNFfXBKKRObfdOs/4Gjy
	ioRn4lysC/pZixjhEZKsA6TpCRPMKRnrKW10H8lLR1PTjc+UOM8qQu3z9BlfbnDYFgx1qUY3DDB
	36Fsp5tUpFj3/f36vcNpo4MNwVcTjrmEAU5sUgH//Aa06P8OUspXcSMtv0n7v8MmV6MPunlc6NS
	w/g9fRAN1kz94tv0yysWwdrquE1fX9yCsQcs8K4i4hNSYVyO8SkFxHO/1b2Ofgl+FAT
X-Received: by 2002:a17:907:96aa:b0:c55:5185:3a40 with SMTP id a640c23a62f3a-c55518543aamr69138666b.11.1796567094585;
        Sun, 06 Dec 2026 06:24:54 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm341212466b.42.2026.12.06.06.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:24:54 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Sun, 6 Dec 2026 15:24:52 +0100
To: Baoquan He <baoquan.he@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <axVwNK7amCufumCq@milan>
References: <20261201173727.90526-1-urezki@gmail.com>
 <aw-CGePR8R5CkNA9@fedora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw-CGePR8R5CkNA9@fedora>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0D2A8180011
X-Rspam-User:
X-Stat-Signature: 9u8makphjjpydi3t7tamo3su49x1wxxo
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796567095-338857
X-HE-Meta: U2FsdGVkX19qbpb/Zq9vzupzEhMKBfE6Ee4r7qoRmrvHHuAKWplo77XA7MVIVeDI0nFMQScVrA1zGRrpatTJ0tiTX1u4UArIeHjUDc6IO3M4ocl8Ep1KDFGYixnOEol30Vl1qfkrI+WRgoUI7G5U8nG09d7BpkzR9nAKy0XcKXZuSN2FzEEynmUkVrmyjVbYrNaB62ft4bBCQse9jTb8xmAisOOTL7R6B8Im1vIuW7VbqsppwaxdbpzbDm+aVKAEUuPKV+G6Q1l2ipdb9E+OTZt/ma1XRAWUFsUgPL/+bwK2PYrKXcAsttDhxueuZboiRB4Y5liuGGhN4NR3MUti24oUN6Tbe8m421DaKy53PqSVze7AWmTgPf5FlchC6du29qJbbikXYtE3Ioq/sU4xF+wrk0MO2VDGe48cwF/GiO9ocTwIK8mcvUx/W/WbjB/Bx3Vl4UY+ra0Dd7A5mc1Jwves9K6L2QAUnM+/YBnbsFLwWjV5Lw+BLe1gW+xoYIWBCWH+qUOkGUGm2Mx4nSVMYdlwXnoYtlPrG7NBs015ZpqvM+NO4RYm93C0CXxT9rkkxGhqIdGOGqmAiggzRnax9kgTzO98HmwmRaGtdNvugKCFlAHRV1FxLEy8bRSmqzRwVLQktPJucptDsigsC8mx8NJZmfRSM5ejkJAhBlyftTPMhFuln+ObJoKUzGmJfhEsjLRqJL2gSmUEpMwo/S81zJU3L9BZV09UNKHfW8hDc9vqmUBHeYolg/sdnr2WC+c2juULvYiaUNyQSRtxBSwSFYzukY9hXK/XK/poEZB7PXhjs/u218J/WjdpZwE6j0276NHaucbTbplTfPSp2iUdv2JDSrZdEUdBqf4RQ32i57Kye6mOa2dcLw1/Htv/HfLzYZzHTWiEVlk1JDKsKe2g7IFKDEm3vRp7btsCaiZeS59yAzFDyHKWiyqOivW3XqUzYkNo1QmGLZxLBVGXYyz
 Wfak4xya
 rL2rL+3O3l2mHoMxLtVfJhgeyQ7Zcaa6WWWe5dsUSX8DwBh6dBMdMzgQCTf69h/GMGoQhrazAtAW0I2HOGQsJsUUZR2pTS0uNIM+NFlnl8o8EI3hkQ8ImsHKBloHaKNeHxKM5N27t8e0UcfVRPaqymylPSlPOVIo4ixYIDxaR7/uegMG+l8lg1nPZx5bit5zFWUZ5s1OrkwtZTE2pao32FsWYorz/XmaK17M7q47RKVjpKuRxYbDHSlH3PkPyFHKGll9FnG0TgPpEvWb+BCiDQC/SoFKu4NBhdGhrGuq/lzQT1N7/AEVJc+qiGvAbl5oGdu+MqbEjVrstpIGn59VCLOvTIM/+EILYPErbVx97OY2Ri/2IZaWLvclVbjPP5jJCsve2zw6STiFUAnRQNOJezge9938gDf2tfCE2UtWEPnSf5wk7h7SNPYXuFhAf+unsK8DIS5rYmWrVIPpaOUkYmAyW/3DiGqzUIY806nTUGxGipaP3fWS3LGHVKoYVpLCfVYF3rQ9rwmebffkWZIjvzSGg+UT5IhnTMUTzRZHaQrlfhJoSjUDnAZH6E7BU9DV3YilCBoJngmmc1sFtjpBzlBag/mj2qUS8qiyIaV3UuKxkF7fX9axoSt4F/092QR7ZbCwlv+KghGBnijL6GysLHJrxGOug85MgEbDVhD+Vd/0lkHRU8HoqpiEQiNocn0iyxfUa2CxevbB90QY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:31:47AM +0800, Baoquan He wrote:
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
> > 
> > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > index a4c22c569b1d..fe5bdb4fde52 100644
> > --- a/mm/vmalloc.c
> > +++ b/mm/vmalloc.c
> > @@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
> >  	struct vm_struct *area;
> >  	unsigned long requested_size = size;
> >  
> > -	BUG_ON(in_nmi() || in_hardirq());
> > +	/*
> > +	 * Reject interrupt contexts, including BH-disabled task context.
> > +	 */
> > +	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
> > +		return NULL;
> 
> 
> Do we need bail out for irqs_disabled() case? I saw kvmalloc() made
> this:
> commit 693c2e04e3f1 ("mm: kvmalloc: Bail if called with soft or hard IRQs disabled")
> 
We can't just bail out if irq_disabled() because we will break the
Linux boot. There is a vmalloc() call during the boot where IRQs are
disabled.

This patch restores the original behaviour with one exception it does
not stop the kernel.

--
Uladzislau Rezki

