Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6424606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjLAa3kf
Received: by kanga.kvack.org (Postfix)
	id 926106B00EF; Thu,  3 Dec 2026 05:46:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D59F6B05B1; Thu,  3 Dec 2026 05:46:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C4DE6B05B2; Thu,  3 Dec 2026 05:46:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5534C6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:46:26 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E7AD0A8054
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:46:25 +0000 (UTC)
X-FDA: 85502342730.16.826B958
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf30.hostedemail.com (Postfix) with ESMTP id 05D7080005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:46:23 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bjLAa3kf;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796294784;
	b=p8D3ktOsCfI2mzDWC8fdmecr0M2is6UIO9X+3g/QcLwzaYEfNH3HqYkLkPKt7/3jlZeEhT
	gIK/bVWHmpkhXUFLC3OGjXgeSEXoYwmRadfdyZTBNiL7nVKUxaWTgGUtKhHrqhVFJl0IDT
	fd4DxSTCqnuvT4Q3gxbrkDy6qGerIq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796294784;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=su1/ODI56zbEXAtcP0qgMTEmWaJ2D0m+NrbsO1uGMzQ=;
	b=7f6Z9dlCncxWF89B1nXfP+Xtw6ypiApvSiTYUyjUb8+6sI8c8t2b8IFWu2HTFNCoUN8duT
	OLQgP59n4I+C9FJSn+MFvt/yANRQ5Mcm6CHMfZPg/7UamouTWjgvp9eYV2Bl4RXq2NnBhW
	86qtDcZ0uKlNA/GP9t5tyUTQxandboM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bjLAa3kf;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dee593f18so13490451f8f.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 02:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294782; x=1796899582; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=su1/ODI56zbEXAtcP0qgMTEmWaJ2D0m+NrbsO1uGMzQ=;
        b=bjLAa3kfNP1H1TIzIy4soSJuraNZByiTGF2BMpuu2yykjVMyIYmKnL/8/0zTqCrUiW
         cfQKIP4gmEJOBuPn5tcrYlbJpXpF9/r188qCpVpDFxzt4wd4n2x6EAVuEAOlwXUCwMue
         Sl8BWg7OAgj4Gl5oXKNvfosE1MzXZxPI6YFUtS+ZtzxMv5lVH4e3UhG7d8LqBVzTdPFx
         uC36p8cV4qClDnZcOkgLq2naDeR4AFAdWOKDrkw9yp5IxokpPc4/DJxvg0Cgig8VAT0D
         8qsbGEq+liYHeZ2/2mz95hzAwfi9xJUBVm0cVsSvivWkbbHQ0JF5aJufahjPWuHbplHL
         Sy4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294782; x=1796899582;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=su1/ODI56zbEXAtcP0qgMTEmWaJ2D0m+NrbsO1uGMzQ=;
        b=1vfz8kB1n2noDdf5KCi36N8SheCI8xhYOX5rXWqbi2ZAVaUZbfJVp5qRo/T6F4xkSY
         i1lau1+fWS3qSrAKJtn6FT0RiaAd5xPwvhe2u5gacy7qwf8BQPUi10vlvBpkhWWgz1yO
         VTpi7CRMm1AQPHXRoEO/6WxEJOD0hVh3MHHv3z8V6S6uFKhbXNLppQZ53kgkiNNJzgio
         qf1xc/VVdfO58AO4o7dvmP/AONObULMz1QJetn+JAwJhxQItSoy5vxyckD5NxcFEkn8H
         NKH5WUyS94vOrqqspDn/RzQgGCmg7pwNhu5qdLEfaFlQz20YAmj5aCgyiHKAoU/cpc/J
         8iPg==
X-Forwarded-Encrypted: i=1; AL+hErHEAzGDHEERko8sCi9w6hHsXRGyp/KAy/wYfV2Hi8Bwt1KCBTJ7gXbLcJWQd7rJh3LL2Pq9F2jEdQ==@kvack.org
X-Gm-Message-State: APuU4Z/J7jTChQezo+uxec2oPHO7AmgiHg2uyBxhnE1MYuxQw6syR/6I
	R2GJtYNv+yhjAV+aiK8pwIS5eogtvOlGc6+QLCADSajhnBWLRG+wkLas
X-Gm-Gg: AZFdTZfQ1w5QVHfqEVlnye2HtujCT0xirZVu0prVGOI3C0TnxO+wm0BYGFFScuy36pI
	JBFKBDujcIonUjFXRFXsrnsDYxVrIqiLRoNNylXHxX4bZbn1JB3Tq9OORAdwAEug6ZBkVtdl/ey
	wsoswccbqL7A0UWj36fComeLMNiSaexSulcDBmT/mQafDZHfqfuCx2L2Q4nd7t2eJ8dqxIt88Bl
	oIkNGz77wSksCZ8NlLJfb9ikIaaQjZ0xOq5iLWpvttScizCc0AmM0vE2ykYWkIYHus48u5YF7C7
	CdDORO7XsnQGp8xnQnEtML77YEh9kmRNEBx6eBvuzgA4cBEEByaKbacCkH8jIAkxnUoXtVbHqVl
	4EEaZqtSE/swPPjRtn4Kz3HfXH+U4kcLPSb6/uPjUI4pUXx0KdY25F4eaVh7ZCVRJ5uPUOgqZ6b
	Fu3p0Ccc3Cw1/JiQ2qSUoeQfYEiD7CHQgXox8jL1YrGpn22ylRWT8v26bmWc06axFIPZZodkkPo
	kJ31/gLqQdzmTpNEa9tFPACeJeYYTMMmb3wYG9hX3p8HncokYOzrDNQZcHRWn7+TI6ucOnoHuTA
	9Rsndv1n6NzbN4CQ4Tq1Lk/7DAwqzhLNhz2A7NwE5Fh86VQlDQLf+v8=
X-Received: by 2002:a05:6000:27c9:10b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4abb30b85e2mr62399777f8f.30.1796294782314;
        Thu, 03 Dec 2026 02:46:22 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm85571553f8f.16.2026.12.03.02.46.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:46:21 -0800 (PST)
Message-ID: <b8314367-a53e-4d2e-ae1f-03fc70ecd063@gmail.com>
Date: Thu, 3 Dec 2026 11:46:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org
References: <20261202221938.32846-1-azpijr@gmail.com>
 <58f4b1fc-1a99-4a30-b9b7-347475a2cf4e@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <58f4b1fc-1a99-4a30-b9b7-347475a2cf4e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: u3mjteqa4znthzdtb4hkamdc6srot3ph
X-Rspamd-Queue-Id: 05D7080005
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796294783-769806
X-HE-Meta: U2FsdGVkX18GfYgd8DKMaz4FLHpq6W7b2sCXZRbamDXR2PMS/5LyEImqPUZWXtznu3V4x3Abl2eOOIrfrFo7Yc+ug6KzifzU1PQEcjSTFZZmO9ATAhu6vZv9PQqpJUPGNr50QwRLB5xXt2KfdEHxQDp/NLD+oVsHkl74EKRyL5LkQm9yZ+/A06XypTd/fUF3SF9mxgd3mhO42LVPbvzcgUT2o0xPlaRueFSQ0SiSvjPf5K7PLHA4GK/9+uGcy5trT+GYhYjvs0KiXuRLVrhqeSs4s4Q8iktKa5aTi1uBofeHFjE4JY3AKh6iFYqCV+rJpnyYZgbdMJTNweBZVstCu0++BPfZ7MLa66kFul6fb7GX97bxAh6Rnsw8kjdL3j6c00hhlPU23CYZ4wiBIjmvyVhGaZsHGTBMNlGQX/82ZYGAQ0M2sxVMF2D/9UjtAUKeL7DNH9fwEzM3ozDxCAnjy+S9sdqET2uC4vnoCphbGwNTWT+ql3m9RUe/94pegVadSFkctsJnRq9SWxhhD0W0lI11VMYSBbTlysezGqa6I1h0+VfYcWFdzpHZmklLUB0Z+SKZ1wwRcG8qnu2wFWlXw/jaRac8hvDkvYxNtSA0WLz5xpNSYFR4O4UABPFeLwnzzos7XAmP54VPF767hGAQVD9Fsn2E+rsYq+3C4f0q86niaQeDSPFgcAC1zs5FbW21tSW6HrO6bNw3nZvswkaGjj2IQxx5GbG0Mtj0K7m9Gt1umMSs3DLzFrXMXyy+GWlNuupZ8jjKfSg7zUDMe9Q3SZzcg3KleTVSkp33aEuYaaCi34rCmCg2lIMsaBKymR8M1svKV/9iHc/wmmdRXW7UqtznedtBM7GKzLUlVtlRc+9AkPAYjnbRBmaM7CLmlJCn1LxODEBu3ZpJsibOJ58ALqlW1cmT8cSzLDusFdymQM8B9tZVBwS8TBE9F25sDwDJkkVhUxklH3Xp0Rue1j3
 Ye9b5rvn
 zuWoifBy4hG9Z7GvHQ5otzeFmm+zrqkBPdbEPozWQYCDcOKpgXlmQjzpqCgJ8sEMc/fjt97gPDPl6PmO8nhgJCIZNO+kxFz4mKsVd+F9lIbkXoLbzo9S8iSvn6RGIPXQsQqWdtEib+/BqitAFCd0ohOEQPUByrjagVBoMotHmr/o69QYix8VtQVTinI7npkSJiWurgGudR3Cc/xaQnSHJC/1Yz9zBS7i9m57ayXJMRXSNZ/Lviz5s6WJKbOL9l8XSjqBaHDVKDaEQyxrQVzPpW57fzrhSem5agxgo63badz2E5FN+NjDk4DsT78wzRjmAlQI+GY1IDVxK3KPhkwdN2qp44iOx3rv8Qd2oU4k/2aD9Tk+t/GOu8dDlPV/ab5Grc3AIlsgeMCLAdl9TGd/csh9cjsE39W6YuHDxsJBdQC2xLMhf9dddP/9QyVANfcBuLVjtki4aDMjCagPxgO+5wDovBsY1g1ltFBSRzHPRAUC03SVoQ1zLQxelKFnApWNEZswloo7YNSjkhMos5UL2T8BQjWTw0341ukAAArGlh5yqniH9o4RSSLLDfxwFr2iOoZNJJVW8qAGijmzWXF56r9QHr5ltV3L1yuVQVgVtN2Sfhrm8ieBgxzeW1Ztz+fCL8ZqW1nqnohrHYJIrf3/BnoqFOQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 9:39 AM, David Hildenbrand (Arm) wrote:
>> @@ -2636,6 +2639,9 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>>  		index = round_down(index, nr_pages);
>>  	}
>>  
>> +	if (shmem_should_replace_folio(folio, gfp))
> 
> Can we cache the result and reuse below?
> 

sure, will do in v3.

> Or even better, check for "new" below instead of shmem_should_replace_folio(). I
> think that then nicely matches the "new = NULL;"
> 
> That means we would move the
> 
> 	if (!new)
> 		return -ENOMEM;
> 
> out of shmem_replace_folio() here.
> 
> Is there something that would prevent that?
> 
> Would look cleaner to me.
> 
> 

yes, that's the early -ENOMEM from v1, it skips the swap entry checks
Baolin pointed out..

-- 
cheers,
jose a. p-a

