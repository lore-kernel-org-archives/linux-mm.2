Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C834606A685
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XFDumpe1
Received: by kanga.kvack.org (Postfix)
	id A0E826B05B4; Mon,  7 Dec 2026 13:23:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E5976B05B5; Mon,  7 Dec 2026 13:23:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FBAA6B05B7; Mon,  7 Dec 2026 13:23:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6CF166B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:23:11 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AFFF5160A4E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:23:10 +0000 (UTC)
X-FDA: 85518008940.09.053BD17
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id D49FA180005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:23:08 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=XFDumpe1;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667789;
	b=BW5B1jUPkugj9yP9vcQw2zfL34gm+JJ8ht/dqx1BsMvdO/K9juGuaG7jtT5ZTqvhYoX6m+
	lmKlAx1Rd6eOeDiQMdLFuvBMlIo22Ro6OCBQXIACxa8s1dx9ZpTXQ3LwTZsl3VupQ+0FvZ
	WJ6Wimm+VwSiLskn27Yl2Qa06bT+HqI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667789;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/JCtEvNtc3kKzWLbz0T6yxH7qpH1CY5aKuY64FLmUfU=;
	b=NI4yNOFLoE7H576R3m4+h0lZ3TaakPFdE1VH73dIRkteJBHp2clVOkbazd0MljFjg9RsJM
	xxQCH0SKhnoZFoTNhfXIachY0/pTd8ZtXK31XP07I3LUdYNa87wKlHs2DJReHwipAFrwPR
	UuZ/Q7vy1PQ8dzBu9GxEecrUcPrTukY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=XFDumpe1;
	spf=pass (imf16.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4BB886147D;
	Mon,  7 Dec 2026 18:23:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6F341F00936;
	Mon,  7 Dec 2026 18:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796667788;
	bh=/JCtEvNtc3kKzWLbz0T6yxH7qpH1CY5aKuY64FLmUfU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XFDumpe1fusE8DHgWD2e2g2mXYu6/3Z3WH4LSYFJQPzMu9ATVVgu2alWDEc3sdlYC
	 eLP7093yPnSOt0Z1Tb9CDP20wu+lP7ixZYE06nZ4+HwKKhLV+qgLaMyNKlyT6yVwuX
	 GnqveWVV4qXloXaoFbCm8RgfgMg8ijRLJyYpVwgQ=
Date: Mon, 7 Dec 2026 10:23:06 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: SJ Park <sj@kernel.org>
Cc: Aveline Noir <jm5905938@gmail.com>, Honggyu Kim <honggyu.kim@sk.com>,
 Hyeongtak Ji <hyeongtak.ji@sk.com>, Quanmin Yan <yanquanmin1@huawei.com>,
 damon@lists.linux.dev, linux-mm@kvack.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mm/damon/paddr: prevent address wrap in action
 walks
Message-Id: <20261207102306.cec65d5af9e4540cc0bef39a@linux-foundation.org>
In-Reply-To: <20261207152024.88566-1-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
	<20261207152024.88566-1-sj@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D49FA180005
X-Rspam-User:
X-Stat-Signature: n1s3x1gxxshy1a9hn69ugo5jka35m4x9
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796667788-414854
X-HE-Meta: U2FsdGVkX1/NHQ3XOrPLhgc8y/LdxNCeOwk8qO44sT32HrSEMsEuilp0daF9Sd/MPfKw099C+Cr4JuJyPWDQ8qrx5JlaU8FBQq5joO0Ko+FKterzwJ6+W4LMNH/xmJxytJZ0q4mdI57Gn0kNTlX/+k45wYjxY9WarUehIefHSVxqtbcyF787UZPRxb/ueUq15D226eSHxU1gdoy90XMt97lLit3Kp0udojZ1mDRYCY5TvphZKiB/TEkjDsmCR7JUNq0oqmioONxPfYrTbqs9WvFayuXoYOlCHZ9zug6Ir6tAQG5e9jtWw+XJovspGxVfPl4lW8d1M45G2lQC3CavcejdBT+ba9j+EVDhYUv/IHW2WOVTPapEkZKbNzpfrGUgnYcZelFYQ51bx5BdcixR0spLSXjVFypTARSRqq21wZLkJ4VR+WejDv3kXqHYhE7qqDhie7A36gLp3Z5NR1vnFK8bRGI4GRGHysS0a8g8HNzS/H3p2FgA/9wEa1bY8k1bvGRvn7eorpIub42QrJED49gKO4T4cKqJGuC0VnrM2ze1bLVf4v3LqUDvvKeZpeoxAZPtygqdC0Fsgguhjw7FRvxThgSC9fdabwOQTKu1pRwy+iqB9D40p4fOd0c3WQc2uCr5huVvx6sXpR2h3BsZdnJf8jpXGxWkuKc+KckR3ah2HlP49zsRB33b4Jj9bWsd1peD1lUEzDybbdadvHT4LMTR4BZWCU0x5iLsdxAMJ/kpqeqNR1kzNoUsZWiJGX/svzMqcipDEclA9vx83klv2dI9OiPvR4S0BOfPhiFSBHjbWgVQu61zlUsHR9ndhMvjzdXoyTgLCpdcHklwnANrtHeM4wYUCkIRD7PhSrJQGKc0kH33u2/I24BoEEgDEbx00e8N0d8xxwEK+8MEUUMqHlYO58BsnAV9ll+qUt6In76eUGIEcb1kKGC5K1e0QozCMkC/OiEt3xjqwnIXgQJ
 JLNnvZKI
 KxdujTMhEJ4wWWRT/+BMCKxj/vMRgXGV++79QKqJX3X6b9y2ZqKEtm9h7glR0VHDzMBw5DBpl3KSd87uHwE3ysjZihBsVyGDmFAC7AP27fnTc0f6mSC3VrpF0ousIYC0SgMFEM0OAZZzBYMVBkMlQdqn8QVWZLXyPxaoDCMdC74/XriV3Oz5GC3sJ/wH2cdfAChFscY2OU0dqhUKAlMt8MZCHWAmdLbsXkp8ilpJaN+APGYnM8ntuSEeF3GGgDBjr2HUwAZe7OCH5raAsWO5uDFNwAXR8qktC5p8VRM2HO0g9iwIe3I4tvurzBpZY2yIK5C4tQfs5mHue7o9/2gqB8urHX8vPI4vURCSzLBs2FobJSkZbM/JJJOpyL2Zm/7gBMfvTd704anWwzy6wTGoV3LTKMm2swSwQCqlndw3aPlBWviviN9/IBMOSOismX7UikJH5bdT+KIjdcmA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon,  7 Dec 2026 07:20:23 -0800 SJ Park <sj@kernel.org> wrote:

> Hello Andrew,
> 
> 
> Please ignore this.  I will repost tomorrow.
> 
> This is for a hotfix, so I based this on mm-hotfixes-unstable.  For the reason,
> this will cause merge conflict with a patch in mm-new.  I was thinking we could
> fix it after this series is merged into the mainline, by rebasing mm-new and
> mm-stable.  But, depending on the timeline, we might need to send mm-stable PR
> without such a rebase.  So, I think this series is better to be a part of
> mm-stable PR.  I will rebase this to mm-new and post tomorrow.  Sorry for the
> noise.
> 
> Please let me know if you have any different opinion.

that's an easy one ;)

"mm/damon/paddr: skip non-LRU folios as a whole in pageout"

threw this:

--- mm/damon/paddr.c~mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout
+++ mm/damon/paddr.c
@@ -268,7 +268,9 @@ static unsigned long damon_pa_pageout(st
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
 	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
-		folio = damon_get_folio(PHYS_PFN(addr));
+		folio = damon_get_monitor_folio(PHYS_PFN(addr));
+		if (folio && !folio_test_lru(folio))
+			goto put_folio;
 		if (damon_pa_invalid_damos_folio(folio, s)) {
 			addr += PAGE_SIZE;
 			continue;

for which I did this:

	while (addr < end) {
		folio = damon_get_monitor_folio(PHYS_PFN(addr));
		if (folio && !folio_test_lru(folio))
			goto put_folio;
		if (damon_pa_invalid_damos_folio(folio, s)) {
			size = PAGE_SIZE;
			addr = size < end - addr ? addr + size : end;
			continue;
		}


