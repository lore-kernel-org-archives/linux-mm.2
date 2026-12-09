Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57B1F606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 22:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=RX1iQLWK
Received: by kanga.kvack.org (Postfix)
	id 52E536B05B6; Wed,  9 Dec 2026 17:47:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B7366B05B7; Wed,  9 Dec 2026 17:47:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 359406B05B8; Wed,  9 Dec 2026 17:47:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0300C6B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:47:10 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 83F9B1C3E54
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:47:09 +0000 (UTC)
X-FDA: 85525931778.15.34C1377
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	by imf24.hostedemail.com (Postfix) with ESMTP id 97913180012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:47:07 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=RX1iQLWK;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.46 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796856427;
	b=HDptSw0Q+EwsWQsXknePPL02o9V5T6eR9o7s8uhLl/PyYFFbsWBCamixOddnEuS3ue2PXZ
	4Z2IvpIzsxD2OhgaXIxT5JItuvqwUrMhzTpEt9RkPucixwrqmzZp5C7Gyx4HsHVghDWvCM
	NTFv8Gb6R5lE9A0Fqxzs5MEXez3bd0Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796856427;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
	b=4opJhomfcIfV7bBjehZsW8dc4suyG4vNhv1Je896vTps+YCfSXXiGUaIwXn0VfAR8e5xyC
	eXQF4+adiVn8Qwg6GHvky7p3hpT5Jj9n4JH1hFsa6eJi+sVbkpVG9iyyriUf1JcO9wQelx
	wPAxdjB4GaAlVttqnamO6yvrcm10Fu0=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=RX1iQLWK;
	dmarc=none;
	spf=pass (imf24.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.46 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9213f004a14so51396d6.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 14:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796856427; x=1797461227; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
        b=RX1iQLWKkrgT+ETinFalNHDquv38oJXW8YG/pbOrcuepgdKJq06PPPEtlO9dRIvu2G
         YKFJ/DdhcQAlP51bhyZrYImsuITaF0/NvdZNbJOlQqGwa2cxQwYVx7BrYLnaLaxj5lQx
         YSBn0mYHaUBhtz6dNLev2Y9UhnSXN9KRvlnSBoXeFlZxQR+QVYAPiJXjJA2EZE19xDfP
         ja1STeA39Xx2MMsCJDJQo8Z7dYb9wUmP2Aj87D/YDRVZrsJ/xW3tXceYa3YpUnr4XQnk
         sbAjzDWsIc9K37YP8bR0QbNX4bdIw5i1Da2vRSqfcZMAzZj8hDWNo9SMWyuD8uN7+mWq
         zi2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856427; x=1797461227;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AVXrm4BYHmPCTtgAc5gH9M8i3tyzjYHXrOXXUlN0rGg=;
        b=qruGpclhXEqQUaqDN2CLnaMSi6n6zAL3TqIPpK2z0YSOVpsbFd3se4ThM3h9B/Vkpu
         Bqtd/PT1m6wbAAlfEjrySh1zXPeqTyPtl2MPS9Ukv6dzrhIe3KYla7//5Wl5UAA2yBgI
         ZxzQTetKm5z+mJ1Faw7U4YANeZ1OzADQ5gz68t+nzWaOxt7fOi0lMi6hBNR74FEIh103
         FfJzxwgnljwHX0NhCRYxq30OLZkLgmiwoavV1RE5Lsc3t76JScNCYDjdWUcFTfL8/h8N
         IoW4leOSey1zJVQ1yo7FNSMlei/V36zRgt1uQvBd5x4y1r/litMfHRPytMBxW2tt9cmE
         Xp5Q==
X-Forwarded-Encrypted: i=1; AL+hErFOuORtXaLEOXGF10R21GhuGWXudmFkxmu8dQjuYVmXMzCr7eY6UfGC26A4HyoqbkZlw6GreOD06Q==@kvack.org
X-Gm-Message-State: AB4q+uGwAIlqgxD209/plWZ4Lu1/AbvzqHzqNzpXUczmNO9derEMHHLT
	RCfIKHW4VIAut/RFZAsMIPsy3wkapSU2IUPcV5tHzTcTCZmNhlijqvh12y7200cAEk0=
X-Gm-Gg: AZFdTZd7LuV3OG5D71qp2wNoGFDwIh2fa7u9yOf/bfu7aZgyxDfR7r1uStmWFTYtQpW
	IqTHwxTjmMaIgD7WFApgVUjeg8lct/amiz19ovISOGhTXefSGMfxyeRw4n2pRYfCdyc20W4cKW2
	NP0hXQCKUEJmdjy47Lm58D5qVdefQhZTnSoiKd7tsTtDu15HbOXOyclBblsA4zxb108vepBzufd
	4POvyvnfBbRpHvb8/TWpY9xaY5ItXtO3SsLMcrXpNV5R+0Nk8vW9hrGG9rqzmkklvdVlNHSvPwB
	ycSMiLBRK1pDdEZ9FXTLbHKIoSvcb0n041q0lUra1WZxflc5wO+IUVRdEeYRpHZGsamsfZLHwWY
	e/5CdFcGxVPLXpmngOnongWGuIP19BmW+P682/HGgOmDUNhMYGsWB4JbouR3TMtPYvMoVM+rjta
	Z+ro6r3F167G9zaMF1PoDgKY7gbLaLesAJuwVayiItWeaIjeJck40MDCdWNPf+s2Bwa6KhzUZ84
	XMpeGyBCpkjIZwSdmAI1gTv+fH2GajJrvQjdj8JXXUW1QiFZLkr4ZGvAFNG4ZXqmpc0pJC0CP2G
	xdU9yDUugSnImVUO6GYwMsnLUqRCS1IrXyamN6NUKgo4LETMsz12tozM6xha9tAbZRRk8FnyHD0
	iTeCWWS8=
X-Received: by 2002:a05:6214:e85:b0:91e:b488:5e30 with SMTP id 6a1803df08f44-923c372c17bmr65199096d6.58.1796856426858;
        Wed, 09 Dec 2026 14:47:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c30284e0sm28358026d6.2.2026.12.09.14.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:47:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/4] mm/memremap: call set_page_refcounted() after
 preparing the new page
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org
In-Reply-To: <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-4-9608eebc4f7d@kernel.org>
Date: Wed, 09 Dec 2026 17:47:05 -0500
Message-Id: <179685642577.3270528.12627206932626352559.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: izhptduk6ttw5f6dqck8rztn1cab9jz3
X-Rspamd-Queue-Id: 97913180012
X-HE-Tag: 1796856427-951332
X-HE-Meta: U2FsdGVkX1+JCL2qlwKaRQGgpsth/FKRje7h6XMIy0aIF6UqT7BGX9u69p7mM1K9muWVC56oX68lEbDjI2Dtva6sHE7gv1IiTSuHfyx9S+bOL+Jx5X+iL1mVK+g9GoEcBgIRp+7/4T8zoEZxVvjMHh6AyJuzq14G9A4mKi33HjIt/ozxi6+VsZQI7MpDF15w5xKCMoJunwMy49sT6B53J7xOeCkdn76g4tsbWd2dxT1CFN93aP5/pLsmL4czkFds7fHPH6FKmtTsgydw556xSOtWxGlUdKrW5251XAY+fp/+kBPhSa1fbGyGjnPV4iMdnffSGvzwwILS8eWZW8Nq76Q5SKmBpQVXhURPN2gAs6MmgxF6G3xjRJqGbJXcstZP+7VFOwiaTmwpueSZtvpr2NGXy7sGsfDzDCDgse7G1g/dL/Zk04dU/JSVnwbCzfeZzZEcFtkclRVkjPZMcls9Slmsb6jF5wX+szlqkkd2ZSX5df8pMhJFSOyxeVk8TLEI5SjbTTSqrG70UxLbRqjgxfaQUNDmz0V0ODJVM6ial3jRFdW0pp2liDuDbzjLj+7qfGVKVftMyuAJrHG2MnCy0UTXXs+XMw05vr/LWPzOJZei3juELE31/jHc/W2eXi5M1Dcr+Z8i/AknOz7xLAK03UMBB8PPLD4+iDNmoUV73Ax0Yb6hbgPLvQSVTIE9NLFYDqErLggVse80NSrEajZEqTZ1sPVTgb6eTDc/mi8vvknQbOE9/KVyLZQZSvSF2xrbgzRijvQS8ZiZIZJ7N7mczfAB9t8RQnhhSjBDGVJIgZjawsLKCeAf5T43rocFQCuRAJJsX7ff7jkqnXjTZWWt2cijtG4lcNYDK6v/t4yxoKtlF/ycbvAsC5GpZ+vMos+vV/y+PXWNa1ZMMjqvsy5yDaT9RpISZbYeblE+qEtnszltQdW4hJLygbkckTd9TD1pynLJe2Am0/zfoq/j8cy
 h826HyDn
 VhUX/r6+Qup3dowwlOXmJHoJ2Jv7clHIGIOS71+UmuO77+QhrXx2jkSfzJMxXOHmNDipGVtx74zomez3EmcoYBvG8T+0vfHb7M4Frv2MJPZ+/KooVxAXwWm7LsNof7QE0MlHHuWo68f5u5sC4nL9/GXfAI5uInmPCjlT2cORG0S9jA7irQY/GOgC4n4UOzeP581il6d5EbCDrWoVyx8qlIggb2TMS9iLZ9XXbMkzhh+z/EcRpHcuxqsveRhhxi3dRRZ/8Ye1JBsET1SDX+mmya3HGx/YhCIaOdFfL1VxGwa9q25FIemlHVthekUijIs4o5ZzE1t/1zGlywAWE0X2OijeIvtfF5WWu2xyyXGm4zRPIlWgEG/LdPKPl+PX/pIvDt13vbZVCOYXPz/RQTg4NFoo96IMc/rk/N4JCAVpxBYa+G8Te36L102K+0AebnyAngC1FCVqGfy2RveiTdJ8hAY12njnU57Vkfu504jqKfBZlMVuJGHrr60RrrA7yYXJi1iVBML5UAU/vuCTE6df2yA238W/DpnySJAVqHLh2v/juEUXa6omVTWsxmoRVPVrTF/xe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 21:20 +0100, David Hildenbrand (Arm) wrote:
> Let's just be consistent and prepare the pages before exposing them
> to speculative refcount users like GUP-fast. Nothing should be
> broken right now, so this is not a fix.
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


