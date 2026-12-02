Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AD70606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bfpccdDz
Received: by kanga.kvack.org (Postfix)
	id A7D3F6B05FA; Wed,  2 Dec 2026 03:43:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2E566B0612; Wed,  2 Dec 2026 03:43:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91D316B0619; Wed,  2 Dec 2026 03:43:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 693346B05FA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:43:32 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7167212021C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:43:31 +0000 (UTC)
X-FDA: 85498404222.14.98C4273
Received: from mta0.migadu.com (out-180.mta0.migadu.com [91.218.175.180])
	by imf13.hostedemail.com (Postfix) with ESMTP id 567B820007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:43:29 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bfpccdDz;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.180 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201009;
	b=c9ITVa7zDtJMD6+dJCNXXiwnuYgV9gTxUKoPIFM19QMTAkxVS2aFa4sSVpIjGnhhQqlNrv
	8EH/Ntx1kdY9PZTo2fvs26XJSGILXXAX4eSK0qLy+UfLfeZdphbPEf83Mshn9aQMrWyVq/
	pLQ7hcMhUYLczIGydJOi8g4CLqWYg5A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201009;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KqfyhvL0frzOtgrdr4PHVrEsAmjZWkuMsGQUV4lKZMQ=;
	b=CBKonVopnKTpjtC0wa2lNG6I1Y/w1aCp9b904w3C3vycLq4XYgb2KooLGOJH6JbXRyOvri
	TIzjSlDGnYXA917uIXpiiEgqAo0lIwQIwrawDl8VjckePlQEcaPqFyCLOdMy0ASEVQcc+I
	DopyT1bscmXTE1b1//V5ZQhVgcL01Cc=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=bfpccdDz;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf13.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.180 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=q/wGdl6F+bqTFdl6eBjxEAvxMbVwEvKTAsNktlbRT1M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796201007; v=1; x=1796805807;
 b=bfpccdDzIx3Zl2Y3TLLyaWz8c43lS4GcbggTRUHX0GNNFVhX/+7YrKORipzWZtA1RCMJMKNL
 y9BflYls+4m8JHHMcigOgicB/CKpn2246hI9IrfyL9F9XGcdNQqQHCczQwCL2kzj4e1SPIsaZgM
 ilKvzE0EHPDQr163HMT89HM4=
X-Envelope-To: linux-mm@kvack.org
Received: by mta10.migadu.com with ESMTPS id de434779f957fa03;
	Wed, 02 Dec 2026 08:43:27 +0000
X-Mizu-Trace-ID: de434779f957fa03
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 16:43:19 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, kasong@tencent.com,
	qi.zheng@linux.dev, shakeel.butt@linux.dev,
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org,
	mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Subject: Re: [PATCH 1/4] mm/mglru: use a common helper to check evictable type
Message-ID: <aw_aJ9wp4Nri-lzl@fedora>
References: <20261202061720.284064-1-baoquan.he@linux.dev>
 <20261202061720.284064-2-baoquan.he@linux.dev>
 <CAGsJ_4wSsE0iEJOA5sN_K2F18cGDA4yKZwhYzm0dy4ae3j28qw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4wSsE0iEJOA5sN_K2F18cGDA4yKZwhYzm0dy4ae3j28qw@mail.gmail.com>
X-Stat-Signature: 3zuuw31m9f8dn6yaqigttbd3o8tumxpy
X-Rspam-User:
X-Rspamd-Queue-Id: 567B820007
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796201009-125568
X-HE-Meta: U2FsdGVkX1/XZaSV5Al7Ez+PqYJYygBKQ7JKOLI6HIt9KZQ3hRO9Jj/1UWU/VsSauwg+hSwPUqBeC7gzx1jy/cSwdzsPTsDvvMOrDxnVfHvprO6Gv7QpFw7VuuZNqDLJoZi1atJlj8bIqVic8DxWuedPKEc7/kXyC5DczN6DmfkO37uzh+ok9aBFFtFi9fk7w7QZXWJcKZw4V6NW5hPKp6RpWrogvAGb2nn9mYjUt9eTOGeMAACtKNxe8lfp9cz+fsGoqHfgo9UqCrdXPU96bhEbG6IPNKFy1rIP4inbDXnbKoxEccZv8fVan329L1OGNRNWpoYYQgGsSnGFraB4OlN85vKoK4p5c2jQn2s0smuTk22Ya10LWmRWqi3TCCdzwroV/sC6P+i/yXzk8OTl1g6L6U6mIKjgDgbcKIJLlKL2C3SmBLu/x0wmJ2QKPNU29UTeAoC2a5cINQaFBb+JBoKeVqbWNR3D2g9j6sneoIAlPKLhByWkgkdmmnWb3CclfAtVydTsaiiixqpnmPe43pkAwX3zlbQkHxac1H6tRQFTsN7SSDrgkQn+fM2r9yWyM6ZDPoufA0NiAf5cqOuLrU6Y2jXSR8+IIe7rUqrHaT5ms52dgaH22C0UJWFsxRXAsX83ozcG7C2I8hqML3oiPIoa5pJjMW0pBgPd2USakiit3ajIRGJrzz2CmFXUH37mB7F4hukYtfoB0IdmMFK+MTASY82zSy8Ea+01j96yrzbAUAhf1OyN+ehpA29X+ncrNg1X5Cs0xjcdorRKukUN/dZI2G3il/wtgZxPQQpWrOQKKUwEL7XtljWeye5xMXYrW62o5HSvkUcOdmHgNFO8W0Tjsp6pF4dU0w1xCV2yCrok07/8UEnMmfB2dF2RCOIYja/Dpwv23bgiPFfFQHFEzdtY6HDTB8saIJ0004w20SBo4UvGk7Z9fdrORm6PfuOWSZ21d/QrYFEZykZVrIo
 4mmVftB9
 G9ltDWESq1L3m0kPJXOBK1HT2bTqFs3s9JopZQuT/QgbpF548lg4RAm80uLMsWrCL0tlF0FLx/AaYtye/byTuEGM1sVEN8G7B7k49NAzZt82KoeY5ZrRpleLvY+ffGPiJDAHEnrSksHDN3qt7o0nwOf0UZ01kxNThQhPBB2ozOxtgR24fjrRJtfJOoh3+VyfloQjPMM/cMqOyiXo+PBP1ke1ohS2QEzqVSmBmPQVFYsH49pBmhVbVaN/Vx6/3dmko9Agjry9HgBZKW7dok0sqFn0/siZZbylsxl4WkTXS6OLXediWriS8LOduTQOU7P5tsOuDDfgbUdn7xoZQ8mOQ5zz5X3ETMkmRTFDbeWOfaEnK+RYa8Z0Grutsn1OfgEMEl7jOc2wrRMYmaBjzqebnQYf8rkUVZBRZEEXZNiZlRyik7EEHZ7GX7LoftD9r5OysLALecwhcm4Snr8O010li8mLgrH8gTnty1NeT1Mb7XmvQ0UNlDQrMKFSgEe9bzP/IQEsS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/02/26 at 02:41pm, Barry Song wrote:
> On Wed, Dec 2, 2026 at 2:17 PM Baoquan He <baoquan.he@linux.dev> wrote:
> >
> > From: Baoquan He <hebaoquan@kylinos.cn>
> >
> > inc_min_seq() open-codes the evictable type check that
> > for_each_evictable_type() already expresses through min_type() and
> > max_type(). Use a shared is_type_evictable() helper so the two cannot
> > drift apart, and rename the done label to advance to make it clear that
> > a skipped rotation still advances min_seq.
> >
> > No functional change.
> >
> > Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
> > ---
> >  mm/vmscan.c | 17 +++++++++--------
> >  1 file changed, 9 insertions(+), 8 deletions(-)
> >
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index be89bc2528a9..257305fe1cce 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -2785,6 +2785,11 @@ static bool should_clear_pmd_young(void)
> >  #define min_type(swappiness) (!(swappiness))
> >  #define max_type(swappiness) ((swappiness) < SWAPPINESS_ANON_ONLY)
> >
> > +static inline bool is_type_evictable(int type, int swappiness)
> > +{
> > +       return type >= min_type(swappiness) && type <= max_type(swappiness);
> > +}
> > +
> 
> To be honest, I find this quite hard to follow. Can't we just say
> something more explicit, like this?

LOL, I know people must complain about this. It's truly logically
twisted so that mglru expert need think a while to make it clear, 
I like it a bit though, it's correct and neat. I will update it as
you suggested. Thanks for careful reviewing, and sorry for the code,
Barry.

> 
> is_type_unevictable:
> 
> ((type == LRU_GEN_FILE) && (swappiness == SWAPPINESS_ANON_ONLY))
> ||
> ((type == LRU_GEN_ANON) && !swappiness)
> 
> 
> Thanks,
> Barry

