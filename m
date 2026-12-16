Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B2C2606A324
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=riS7LiRv
Received: by kanga.kvack.org (Postfix)
	id 4DF336B05B5; Wed, 16 Dec 2026 06:01:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4BC6F6B05B6; Wed, 16 Dec 2026 06:01:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A57C6B05B7; Wed, 16 Dec 2026 06:01:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 00A0A6B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:01:57 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 432C61A0EA3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:01:57 +0000 (UTC)
X-FDA: 85549556274.23.06F49D9
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	by imf09.hostedemail.com (Postfix) with ESMTP id 398C0140006
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:01:55 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=riS7LiRv;
	spf=pass (imf09.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797418915;
	b=kX6JJAi/yfUrXnRaNu1fYscgi1HTSVoFS6Cd5i3MDG9JOZtuK8D5qCPfHSbILMCkJYeCKP
	BrypLdVRGV6isEmlVuxHm8sd8NkTIRIgdaTOhYtHRQwWUhUXlFuEiQ+JqJv74QqyJQAteM
	GnQDj8wN9Gx8lwGkGWU9DvbOSaEiyCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797418915;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OPtM5b14VE9eG3JOwYWyfRrFtwd5cNbYkNpK75lFHrQ=;
	b=XtkWfNhYBODgntgfX4wrCohAxeTmhrSFJAy0PEvHBiop0c2Em47aZRXZim1MuFokAqBNaQ
	xwMdGa9pwLIuvz8iU5q0rUR16MNWGX95NmfgHFH/Tjad428UreY24XC+l6OGB5MX9kzxeP
	mFJOqyIrEGXikiVNBp9uZQQv1bw+HCg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=riS7LiRv;
	spf=pass (imf09.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.44 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921cf98f9e4so9822676d6.3
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418914; x=1798023714; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OPtM5b14VE9eG3JOwYWyfRrFtwd5cNbYkNpK75lFHrQ=;
        b=riS7LiRvKFu0do5M7P/isBODuujsMEyhG42FxjSdenuntsf64zRnHGmGAVMosc12ZI
         qGljpFy3qfhUa8oOiX5+BTMciIIrLYakkB/55OhUYC4pSMrxm48BUvYwNRhi20itSKro
         OFqyVAl2SuTiCsUUmSQtKMYjCdCh6nROUIihjfJA0XzuifWS5/5f4WXimsxEad7XPPdX
         IiJq0UsvoAtlo54+vIFcDpcw3qCCb/M+w+Lus+xRo8ghtQSq743B2bMqZ/QlqZe2KZ1U
         L18SsLcBJxtJ11cJf4nwoQvyCzCdGvMU4c60Vk/Lzy95grYyWT+gnPF3QnqPKn6yUOoP
         Ap8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418914; x=1798023714;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OPtM5b14VE9eG3JOwYWyfRrFtwd5cNbYkNpK75lFHrQ=;
        b=n5zgDfFZAPg8brCeqYSlxrx4cR1FQ1lexYHpqzdbmKAhlDPjb2XdisLWlQ7voZPwAE
         RQTLmxeqkdfQ/r+OAw08zrGY1pLlbNe/kxHecbESkFxdU1BUpH9FjC1r+84vLUkQqmVN
         fxXR6V2BZ4KcBOgp1jARwgzBxmjowkyGXW9hQd4jang8KWb6cpZ4Iw1d14eNcSkuTmXb
         2c/9wsJXKLq+9GeO12V3T874j8RtBE+3ViJi5a44CgkfJ2NEryY4JbC4c2eQ9p9qJ95H
         epUt4H9kLw5iNu6SymO98f5HXqaY21hMiZgDfyVYO7vaNDtFmOLAcSLxpIOT7qaWgVkU
         1+Gw==
X-Forwarded-Encrypted: i=1; AL+hErG0j3FOed4RWP/AMG1LPKzieFy5Fczk5NqfVcPPzgHOzmf0e39VRVZYkb9xHMHlnVy/FjhVJNZZ2w==@kvack.org
X-Gm-Message-State: AB4q+uFzF/7YKLl5ZYRemEMs8etOQ6MveX0oP15Fa3UJWAzr5SAD05pf
	Eo4+LnAh2SY2ifAqnl6QI7UtSyanyHhP6XdAQyZCX4N974kb7iHcOE2t
X-Gm-Gg: AZFdTZdM27XD38ZW1JJoqvJimSOgpmqU8ORdj4JHeCdaoRV1sL46Z4suRdfPE7vGzvV
	6CAY7Vd59mQSZENR0mAZn7MtfXZEJBP1lKI3lUODGI1f9MXlC+UvfSNXQYt6RafJFk6xzi0LJFL
	wSETophhyzZjTwmPTHvxcpYqSMp7KvPjE2jRMO7JBycpX1MT2Up16F7oStBD25fjH8JgwfTtGAc
	DIVCH57nBxeQ9egF5aRUiFZQHSKixryj17POGYDasZhUV7GKHz38GOeKnNZZ6++IBInLIs9rWI+
	u8JdpJhvF/B/g8EntlBIMz00bF+CZwpxzaY5tU+VpoxsfJaG8Fc+4FD16YaSdMFiqyy3SHOBJMQ
	XL+OzVOWfiT+Ykah+JqNeVQTi07EotNIwO7rvb8tzo8zophYTEpWayaSJzw7S71o20A21acvg/S
	iKBk6uMl3vVGhHc54788Emm7CFTPWMaCwbxXsBxbvaus520SXtDC/qSOK4ranhcxZoHiTf0+CWx
	ulZTZqOHUa2NEf9B9SKeg2AInBbWl6UkynPa2ySVtt8LrspRuOeVHK9Gsj34K5xqRYGx7mSzuYR
	LiYIZnQFqhzY/7DssQucZH7xD9cNhzsAhIhvJK7ww7zSs73Ykn9UmicBwKAgRBdRNS3WLf9xbQq
	3Vhevlw==
X-Received: by 2002:a05:6214:1c4d:b0:921:6e9e:2fe6 with SMTP id 6a1803df08f44-92436676040mr35294746d6.19.1797418914026;
        Wed, 16 Dec 2026 03:01:54 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm16277066d6.5.2026.12.16.03.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:01:53 -0800 (PST)
Date: Wed, 16 Dec 2026 03:01:52 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <20261216110057.500509-6-joshua.hahnjy@gmail.com>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
 <ayJggLuYCea3ONGi@KASONG-MC4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayJggLuYCea3ONGi@KASONG-MC4>
X-Stat-Signature: emtbubo9x65gxg9111q7h5k79rrkfrei
X-Rspam-User:
X-Rspamd-Queue-Id: 398C0140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797418915-749511
X-HE-Meta: U2FsdGVkX19f9hJ2LKwwRJPmkReCtdrqINhB4uxesfAm96vnAG5pElMifTWkkTsakyBdwzY/0uORIhRMTF7X0dAsDQkUdmXS5nL/l23hHMG5K8hNscmocuYJ4ONGNM3UhWwd0i/2XdncDatWcRxIJYaoWB+07we1LLD/er5MXO+KBMBtOmaFu0+BrcXGNjvpjE97x0VcvKQrdtgcfiqhp/yJB0BsQzYOOCmQ4bMKws6oQVufk4N1oPilNXclki2i71BwyxP+mAMW4K2Jj5EqtvurPxjUKmKQtXgMXQq2TvQ6hqsDvio/yD7FJYEk0ddlzQJeAgtoK9txM1LSuVvGn9s+4YWC+57r7KqrMqmWmp3mfCwGxhA4WLzIgglK1Oy4BeNXD4rUmLdXZ430P7BHL7eZpkTwKloyJG/azvaWKt2QByjYFx0NHnRob1iJUhnChWoIlKhyb0NxOnjsNDdnhsRNrc/Qi8qdf71ZTK0KzTr1DEk6X0aCXsFyzl3qlAWSOXQrD88IlTt841Yh91a67JgtHkhSI8h3HFCRJMdIUPwgjO1vZ8ZyM1+zQe1VSqqHavcMLqfLz5I9rTiCxZhG4W1/DU2nx63ZMPa3d6KbYlARoDHyp6SIcwTfDjVNsdrrFJnfJdgbNl5Wp7w27ImntfWc/ZmoO9CQxp5Z175VK8OSofftYOV6O/5t5nQFB8CST9+20tKXLMz1IlJtusTaNR/dLD2cAj6mC9ZeOQYafAVcXZM6Xd+Pw74/Wty+R7yHmCMqvocD6Tdp7C56ZYTW2EfXvb2LJcImYl+H/hWlVF9FfMfmFEEaJQqUqXFyTfcr3fBboFKxgRHTpWb63QVtTM4v9uFQAu2ZY3Scg4PZxRytIS7dlGuWgegK2KiCeia/ZIvlwaKdQbYiAXbsD4Ooglp/4pcVjra298ZhCtvTcJXqB+d1oa3yJsdN7CK8M6HbI5Vxy07JRid03xCPtdq
 slMsEIPI
 XtArcxYzYky2wym3R//kx/0DeOlW1iGdBkcx06PMOzhXPvDVS5TOPvklP6VU4REsi7VyZsMLPCNQ3BYO4ZYcvl534PNT3yfRx97t3wuMHLc7s3BCFMUFEoX3cmIM1oraV7mB700OybRcaKx+PyyY5m0Yw89OTPkWXsIT0SLt/KpvTJZwUHjiqlTBvVi+W9wiJptZObguoDYxrmZ8BtuytKR4NA5WzE8J46DunpNb20j5DRyXPhFHbBxX719N1az+AKOefPLAZj8De5+T4oQLk4/1TQ4kX0kTh4K9TDGSvXkFm0/vc9cZufkFicAkfDjX9YBLf+LzQQuijVkG/yl5yZhvtSaC3uzF3WBNVhCyLuHCGQmjiBLhQYPfBDdFU2f2Gm+VeWqhLbJO+1jtrd0GtRwfWvfXZtv9u5fRgspq4cGKI+hpIxXQSkwBUIDiRxLye4KfQfyp8to5qYcgx85U480N2n8pAkw+c2HjTPZyUT+fDD1ZBJlnsAKJKGnHF2UAT+ODOxDf9ht07fMysC4k/N+udEZOm8rwa88lekVC2XHvyvAd+uV6Mj7BdAMtwpnOdQP2i9TFPVjdAN7ZLPYg6tMElLKKguaVwriT6GSav0HVtugKIiWMOqV+GppVZhBtULhbcxSoYNZQakXIcD5kp4v9lLkjCCzBNnspemeE7Kkh1QPPF90WfkQkRcT7MEhzwp5RJxsM81pT7wyZ/bm9paLtJT7Wt3KXewSGVvoAr7CepugeX7gMQN6GfYRQ688kyr6TgqdnSyjJkCxA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 06:05:09PM +0800, Kairui Song wrote:
> On Mon, Dec 14, 2026 at 06:17:28AM +0800, Joshua Hahn wrote:
> > When swap_cluster_populate() can't allocate a swap table atomically, it
> > drops the cluster locks and retries with GFP_KERNEL. Every caller of
> > shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> > apart from waking kswapd, the retry can't do better than the atomic
> > attempt:
> > - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
> >   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> > - __alloc_pages_slowpath() gives up before direct reclaim and compaction
> >   when PF_MEMALLOC is set, to avoid reclaim recursion.
> > 
> > In theory, another task (e.g. kswapd) can free pages in the meantime,
> > which would let the second attempt succeed. But in a VM with
> > vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
> > succeeded.
> > 
> > Skip the retry under PF_MEMALLOC and put the cluster back on the free
> > list, as the existing failure path does. Callers outside of reclaim are
> > left unchanged and keep the fallback.
> > 
> > Previously, the futile second attempt was made without __GFP_NOWARN,
> > and at Meta this led to O(100k) warnings per day across the fleet.
> > 
> > Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> > ---
> >  mm/swapfile.c | 12 +++++++++++-
> >  1 file changed, 11 insertions(+), 1 deletion(-)
>  
> Hi Joshua,
> 
> Thanks for the patch!

Hey Kairui, thanks a lot for taking a look!

> > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > index bad1e45878cc6..759bb5746aa11 100644
> > --- a/mm/swapfile.c
> > +++ b/mm/swapfile.c
> > @@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
> >  
> >  /*
> >   * Allocate swap table for one cluster. Attempt an atomic allocation first,
> > - * then fallback to sleeping allocation.
> > + * then fallback to sleeping allocation outside of reclaim.
> >   */
> >  static struct swap_cluster_info *
> >  swap_cluster_populate(struct swap_info_struct *si,
> > @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
> >  					      __GFP_NOWARN, true))
> >  		return ci;
> >  
> > +	/*
> > +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> > +	 * watermark as the atomic attempt, so it is unlikely to do better.
> > +	 */
> 
> I was reworking on a mempool for the allocation here to make it
> more stable and hopefully get rid of the sleep allocation completely.
> Too many things piled up, so it's not ready yet :P, we used to have
> more NOWARN at related places.

I will be looking forward to the work : -) Hopefully this change doesn't
interfere too much with that work.

> > +	if (current->flags & PF_MEMALLOC) {
> > +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> > +		spin_unlock(&ci->lock);
> > +		return NULL;
> > +	}
> > +
> 
> This looks good to me but as other comments pointed out, maybe the
> first allocation can be made with GFP_ATOMIC while you are at it,
> especially for the defrag mode, right?

Yup, I'll include that change in a v2 (I'll send it out soon-ish).
Thanks again for taking a look, I hope you have a great day!
Joshua

