Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFC3B606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqlw/MX4
Received: by kanga.kvack.org (Postfix)
	id D4B1D6B0632; Wed,  2 Dec 2026 07:00:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D22056B0633; Wed,  2 Dec 2026 07:00:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C380D6B0634; Wed,  2 Dec 2026 07:00:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9FCA26B0632
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:00:20 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 24A6DC02E2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:00:20 +0000 (UTC)
X-FDA: 85498900200.12.91FEFC7
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	by imf17.hostedemail.com (Postfix) with ESMTP id 2429240017
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:00:17 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="lqlw/MX4";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796212818;
	b=XnS5fo8QtNjJRJOdyVVubMyYv2XJwbEFpIw26a7wMxx8FKH+h75Q1vJAiYR9tGyoN+AoF9
	ltPqAT985pTOVvNbReWnMRmgMRSCn+w0ZHg00VHj13ZCXOVwfdjbsQl5U49/hqFv26Qydm
	+iW7a4mqseSnp0MLOuU1s/cmkr8vKkE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796212818;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N7m7PdazUIRAtmFaQXT59UeT8xMXCDzn2yuIySzmzIM=;
	b=0sQbKdtiFMLIBRS8hZeT6Q8c081n9x/QwywLfAYkHTutrg0OqRCHHlhjxGDmguG4pHeRsz
	XHZd7AmeS1JpvIYAGgHcheKL0TH7AUg3FaYRgIeM6vK7FJ9X2UTvyNp+cX2Gd0xpCstu5X
	ao9+d/es2MPGoUZda9e/rOC58yXVA9c=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="lqlw/MX4";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso74350855ad.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 04:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796212817; x=1796817617; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N7m7PdazUIRAtmFaQXT59UeT8xMXCDzn2yuIySzmzIM=;
        b=lqlw/MX4dlV7K/WYwmVDVW7Wkhc78h4jYisP7Ac0pUOaalqC55t8DQYGzyh4m+7HHx
         /d3PLNTCkJxzglXz12rmNjKeEa62SUGeozEcm/NjLWjci021NC4jAgsw7PJihHdWPGJp
         bHukaouFA8dATvMz59xrsVzfSI5qZQSFFreijW2o/te/egFOiRNA6LiuQNVLy6OZ8SJX
         9y1jcKyb3resT4WXgeMvxSZB5ZXzkUGmZjQYFUJUJOHzoAB7+fUCtKIYU8b34IFqZqL+
         +Uec/SvafsJqS3SYXunt7Ju+qjql6D3L7Ji4OH5P2xyTZrbAV3h1GDtsPqZ+wIMHnn2M
         Z9kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212817; x=1796817617;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N7m7PdazUIRAtmFaQXT59UeT8xMXCDzn2yuIySzmzIM=;
        b=gDTH8kzMkC5sPZ2Gs7ibd5DT2MVX4dWpRd6vz9UL0dS8iToMQZLm/1ZXMYlk1abrE4
         bQnIGbCvo8FoeDK9H7nPNR5wwiJY6V63jBMrhEpR+WnjbH1jGbFB5ubTofoCU4l9NwqS
         sS2PU4FUCCVMQPkgv9ZXXwjOd5D+Hd8aQW7RI31WBGVwg20ZncyPwJ6njv0u3srOstBg
         VnHo+L4M/0DtktxIpAZM3Cm6KZIE4/1yFMZ9962i9PLJXzj3fHDXm+SirV7ZXQ/e2UxJ
         2gPiyHq6nRlLz7lv/xe0cKC8IO+Jb90zEmrjFMGqmcLy2O1mn76HmxtguzFNWXJnO+fw
         FcbA==
X-Forwarded-Encrypted: i=1; AL+hErHYlhpW/t8QTqEclWcASLbom7DWxWOSQamFjtNdNKbV06f/0S1FxxP/nLN+Uw2GinC6yyPafyIvfQ==@kvack.org
X-Gm-Message-State: APuU4Z9Rik7l+gz57huOTojHtopp40xBvbvLEmqSjZsCyLk1yJ+us36d
	7IYoivrt3o4KR839kwofcLMRV1r52kzsSFcgr2H0PgkXSdTZA+f2rAxz
X-Gm-Gg: AZFdTZeOFsIeJuCDnb3aNaaxkJcy5lUVTic50Rt/kdhxjIirdDTNa3ccQFSj0sPqcuu
	jzNlzoPu9bWcuJtOlE8qmayQL+DvMifYV3GBsC45JYlQCQo5Cf0PJhwnV/RJWJ1o+AKlYJkOe1D
	3t2+BjM9oAtdAP2cMvcuA/WQThYAT/12wsqA58/znloKr031aSh8I/6wySZHTjZc8u19gTO1XPl
	zNWlDEeLP95boCL9O0lm0exEQolI6YGiWkzeX0Yfnr6D3U8b2RtAa9JpwKnBLY3P6D9Qy2a+MHz
	b3bhuZyyLn0ZKEFfn+OuTTWbH+ruWZMBSXsI6hM6QfHaO/q+TZcStUdjG5TIH8yL4iA5/gesFlo
	Hm71jbuNgR47AmjW6Bxkx5Ipiovb7ftW4UqWDQCvX3s2mvMiK4n1FhcPZq3CIeLz3C7/7rXK/sZ
	WVIPWYvml7D/jX187n0QP1qS+DFpfTvT4lNSq8iEmyOrsfcleOS1Oy78xUUog1uQV8/Hfd1+9ZG
	WHOA45F/uoyctTTrOrDl2pFoy6EYg5v0Kp97Of1VxXh1rHt1/4K95VSSag+lIvw0DzcN1n96FFs
	jevK3fJVUA2HpxnmbNZEo/7bD6ZsD5tKO8BjncYXccp+1wcmdo9VfFZlfGDZwX7H3EPxvpzrgkZ
	a73kYT4NL9E1yJpHv0geWoYJKxv1gl7ciwCn7aMQwGj/krawhWr7sGzYgSxrn1Bv8ElwOUwJ25S
	uaufSbKVLe3zrGpQIF
X-Received: by 2002:a17:903:1a68:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f042008709mr404711515ad.7.1796212816661;
        Wed, 02 Dec 2026 04:00:16 -0800 (PST)
Received: from [172.31.101.86] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f070a12491sm177260325ad.8.2026.12.02.04.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:00:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/hugetlb: serialize subpool release with folio
 reserve restoration
From: Aveline Noir <jm5905938@gmail.com>
Date: Wed, 02 Dec 2026 22:58:28 +1100
Message-Id: <179621270883.6.14446690906228625535.b4-reply@b4>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, 
 Mike Kravetz <mike.kravetz@oracle.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Mike Rapoport <rppt@kernel.org>
In-Reply-To: <20261201180029.203aac3aba254186d1a3b9f6@linux-foundation.org>
References: <20261125-hugetlb-subpool-release-v1-1-7398c24d09b0@gmail.com>
 <20261201180029.203aac3aba254186d1a3b9f6@linux-foundation.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: f3wkjtnutpzh49doa1qgcw4uocewjbr9
X-Rspam-User:
X-Rspamd-Queue-Id: 2429240017
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796212817-450817
X-HE-Meta: U2FsdGVkX1/AcTFJQcen5xfVLlcSIaltrw009yObVJsfsswowQhpIN5u4O3TW7iPfLR6xeMDWvLhW1ks8VNV2gnCPTTqDKU5GwkYDy3UQfdcs77ESPoy9q9aFQ3KMIUlByX2WlTR7Tt1h7YMA1FhnsisW1yY6p6v1DzqfbhN+7UATbDTxe6BcqDOIdTh/RxI5KP++InzMGjEewPpYMnGItw9my1gQ6o3Wd17HXKd3heEe+6sKk8vy0312FvcF7gWMZQt6fW4aYqoCKBVkxdAD3Kub13cfLDMSDAM2ePM/3MLyDUSGV7tr/iIXIqnilPTAod7Akqcjcy1r1wJ6uAWrVsOoftau4/bndLiS0m/QojWYoQO8kkUuX+8ahhJww6LuPi6wWUsCDW/BeapAVzGu8KRUM0uzaQrlbKkuvepvLxhOfDmlAPbPHRLrsqowUFRvNxdJqFFu9wx1biHtkZ66MyC8t4NDx0c+qh9B3CE4l6TV7+USha3q+YzJ/giojvICM7VtDFVg61jHlG6AWZXRcFGZd1kWzpgnRGo5UmvQ0X073Zt73JEr4xhCr5J2YlqfXJAIQzXsTdnRI7df5MBs/ipT3s8dXzc8qlIqHdCt/ECii0ZGczkYcynIHeE9pLI/G2JmWm1xOmDUlnsfYv6qv0TdWvmjz/ZPC09YhM5Raxq0/MsfcK0LM5okyxHf6PygS018o+bXtj/UFcez59LaZS6MV0uhn+5rCSFwWzI1TIjjvN1LigK6e0QdianDs18gMWsokS2GllSPVLse5lp6eix4+9GdtG+ciuHis0gv5KxyGsutbtxMs6FZbJMCGPoOhiwHsEulCHeeW92Vsv+/AZsF1vjCZR7tU7lLYEc7YwhxNQ6A6TCjRGgtqRx9kUjuOnis3b/W1bF0DEFWgGMVJu3jHm5HPYlO3CAmCF8ZGM/WG7/oa0eNQTuH3idoV0/izb1gv0MtwGFNl0yaMB
 UWPaX6A4
 93rd+LYMB48Fgp3ZnbIi9MVvwlvWA5Pfm0gJmK9rdjOXD8dVjGOZ90ay58d0hdscQOBER7oJuYsCy+gJ6bBm/QJ3yApP9qzduXiHQvvtcduNN6roQVpieOLOhyjfFDJYH/rn3waB2695mY7vcKVTcDkc+FeCW4yfRlAW0Dz/K+yWPMvEJvyKhTUKWQ1TqUL1zyR/FuZFEsUcWLjd/YOV4FTxyUl2bLGWS6fmGUFWFbFpVf9ZAha/TVd8mbJMGYD4NgziXiVsOMH6mZoYKprPKma0fk9r29z9O4SlI+6USBJrmhNAGVHjSNrhgi9QMEi6lQ/Hu81hDcX2PeS/Y5ptYvCK3kOva2WzSPWEIVw0zPNWg7oaaR+GY5c75+iUKOteKDIde/tY0ILU6XKbUPHeZlLCW+08V6qlRDhWaj+ZHbxm0YwSR8gPvEQxESag51tnfcMRTI18G4HiVSFfR9IvfI3G6RXEbUXkCWBUamU2nKA7Uhx5Ddux7adA/znB+6iH9BE54LZ8N3XBHkhkKJeuwNL1SGci2FDwN5Op/Ig2PSygNfW4/dy16Lc5uI85jTwk9+LIibTb75BrY6TDiS8h6Wm+Dd0b+kimSzGCY+TtbB071bRzNp9wX77jDe6gTRVfm5coO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

On Tue, 1 Dec 2026 18:00:29 -0800 Andrew Morton wrote:

> On Wed, 25 Nov 2026 19:28:49 +1100 Aveline Noir <jm5905938@gmail.com> wrote:
>
> > Freeing the last folio of an unmounted min_size subpool can invoke
> > hugetlb_acct_memory() from atomic folio_put() context, where its IRQ
> > and bulk-freeing paths may enable interrupts, reschedule, or allocate
> > vmemmap pages.
>
> Well that's not ideal.  Is this actually reproducible?  The Fixes:
> target was 11 years ago!
>
> Seems this happens when a few very rare things are done at the same
> time, one of which is hugetlbfs unmount, which nobody is going to do
> while there's a huge amount of traffic in flight?

I reproduced it in KVM with a folio pinned across unmount. With IRQs
forced off for the final folio_put(), it returned with IRQs enabled.
Indeed, the setup is pretty specific.

> That isn't fatal - it's well within the watchdog timeouts.  But it
> isn't good!  On big iron a lot of resources may be piled up on
> hugetlb_lock.

Yep, I agree.

> I'm not seeing a good solution.  There's always our usual cop-out: give
> up and punt it to a workqueue.  The problem I have with this practice
> is that it permits unlimited resource windup - we punt more and more
> stuff over to the worker (because we couldn't figure out the locking)
> while permitting resource usage to go up and up and up.  If <things>
> cause the worker to fail to keep up then boom: out of resources.
>
> IOW, if we have resources to release then we should do it right now,
> right here synchronously in this thread, ASAP.  But not by doing N*M
> operations under local_irq_disable()!  And that number is just going to
> increase as machines get larger.

Hmm, I don't have a good solution for now either... Probably I'll look into it
some more and if I find a suitable idea, I'd be happy to share it.

> Ho hum, Your patch replaces awful buggy behavior with undesirable
> corner-case behavior so that's an improvement.

At least we're making progress, aren't we? :) I believe we can finally
make it.

Thanks,
Aveline Noir

